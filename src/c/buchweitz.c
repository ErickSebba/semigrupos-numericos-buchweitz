/*
 * buchweitz.c — verificação da condição de Buchweitz sem guardar semigrupos na memória.
 *
 * Condição de Buchweitz: se S é de Weierstrass, com gênero g >= 2 e lacunas L,
 * então #nL <= (2n-1)(g-1) para todo n >= 2  (nL = somas de n lacunas, com repetição).
 *
 * Três modos:
 *
 *   buchweitz arvore <G> <N> [threads] [arquivo_violadores]
 *       Percorre a árvore de TODOS os semigrupos numéricos até o gênero G
 *       (filhos de S: S \ {x}, x gerador mínimo de S com x > Frobenius(S)).
 *       Para cada gênero g imprime: n_g, quantos violam com n = 2, quantos violam
 *       para algum n em [2..N], quantos violam em cada n, e o tempo.
 *       Memória O(G) por thread: nenhum semigrupo é guardado.
 *       Se arquivo_violadores for dado, grava "g m | lacunas | ns" de cada violador
 *       que NÃO falha em n = 2 (os que falham em n = 2 são só contados).
 *
 *   buchweitz exato <G> [threads]
 *       Mesma árvore, mas testa TODOS os n >= 2 (não só n <= N), usando o Teorema 1
 *       de Granville e Walker (2021): para n >= F - g + 1, #nL é afim em n.
 *       Ver registra_exato() e docs/extras/D-verificacao-exata.md.
 *
 *   Nos modos arvore e exato, a variável de ambiente BUCH_KAPPA=<arquivo> grava a
 *   tabela "g k quantidade" de gapsets de gênero g com maior salto k entre lacunas
 *   consecutivas (#G_k(g), pure k-sparse gapsets; Almeida Filho e Bernardini 2022).
 *
 *   buchweitz lacunas <N>
 *       Lê da entrada padrão uma lista de lacunas por linha ("1 2 3 7") e imprime
 *       "#1L #2L ... #NL | ns_que_violam". Usado pelo GAP (src/ponte_c.g).
 *
 * #nL é calculado com vetores de bits: kL = (k-1)L + L, ou seja,
 *   B_k = OU_{l em L} (B_{k-1} << l).
 * Como L contém [1, m-1] (m = multiplicidade), os deslocamentos por 1..m-1 são
 * feitos por "dobramento" em O(log m) passos; só as lacunas > m são deslocadas
 * uma a uma.
 *
 * Compilar:  gcc -O3 -mpopcnt -fopenmp -static -o buchweitz.exe buchweitz.c
 *            (sem -march=native: com AVX o GCC/Windows desalinha a pilha nas tarefas OpenMP)
 *
 * Autor: Erick G. B. Sebba (2026), continuação da IC VIC/UFMT 2024-2025.
 */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#ifdef _OPENMP
#include <omp.h>
#endif
#ifdef _WIN32
#include <windows.h>   /* SetThreadExecutionState: não deixar o Windows suspender */
#endif

#define GMAX 80               /* gênero máximo suportado pela árvore          */
#define CMAX (2 * GMAX + 2)   /* condutor <= 2g                                */
#define NMAX 64               /* maior n testado                               */
#define WMAX ((NMAX * CMAX) / 64 + 4)  /* palavras de 64 bits do vetor de somas */

typedef uint64_t u64;

/* ---------------- vetor de bits ---------------- */

static inline void bs_zero(u64 *a, int w) { memset(a, 0, (size_t)w * sizeof(u64)); }

/* dst |= src << s   (w palavras) */
static inline void bs_or_shift(u64 *dst, const u64 *src, int w, int s) {
    int q = s >> 6, r = s & 63;
    if (r == 0) {
        for (int i = w - 1; i >= q; i--) dst[i] |= src[i - q];
    } else {
        for (int i = w - 1; i > q; i--)
            dst[i] |= (src[i - q] << r) | (src[i - q - 1] >> (64 - r));
        dst[q] |= src[0] << r;
    }
}

static inline int bs_count(const u64 *a, int w) {
    int c = 0;
    for (int i = 0; i < w; i++) c += __builtin_popcountll(a[i]);
    return c;
}

/*
 * cardinalidades: card[k] = #kL para k = 1..N.
 * gaps[0..g-1] em ordem crescente; m = multiplicidade (gaps contém 1..m-1).
 */
static void cardinalidades(const int *gaps, int g, int m, int N, int *card) {
    u64 A[WMAX], B[WMAX], T[WMAX];
    int F = gaps[g - 1];
    int w = (N * F) / 64 + 2;
    bs_zero(A, w);
    for (int i = 0; i < g; i++) A[gaps[i] >> 6] |= 1ULL << (gaps[i] & 63);
    card[1] = g;
    for (int k = 2; k <= N; k++) {
        bs_zero(B, w);
        /* deslocamentos por 1..m-1: T cobre [1, p], dobrando p */
        int run = m - 1;          /* lacunas 1..m-1 */
        if (run >= 1) {
            memcpy(T, A, (size_t)w * sizeof(u64));
            bs_zero(B, w);
            bs_or_shift(B, T, w, 1);            /* B = A<<1, cobre [1,1] */
            int p = 1;
            while (2 * p <= run) {              /* B cobre [1,2p] */
                memcpy(T, B, (size_t)w * sizeof(u64));
                bs_or_shift(B, T, w, p);
                p *= 2;
            }
            if (p < run) {                      /* completa até run */
                memcpy(T, B, (size_t)w * sizeof(u64));
                bs_or_shift(B, T, w, run - p);
            }
        }
        for (int i = (m - 1); i < g; i++)       /* lacunas maiores que m */
            bs_or_shift(B, A, w, gaps[i]);
        memcpy(A, B, (size_t)w * sizeof(u64));
        card[k] = bs_count(A, w);
    }
}

/* Devolve a máscara (bit n) dos n em [2..N] que violam; preenche card se != NULL. */
static u64 testa(const int *gaps, int g, int m, int N, int *card_out) {
    int card[NMAX + 1];
    u64 viol = 0;
    if (g < 2) return 0;
    cardinalidades(gaps, g, m, N, card);
    for (int n = 2; n <= N; n++)
        if ((long)card[n] > (long)(2 * n - 1) * (g - 1)) viol |= 1ULL << n;
    if (card_out) memcpy(card_out, card, sizeof(int) * (N + 1));
    return viol;
}

/* ---------------- árvore de semigrupos ---------------- */

typedef struct {
    unsigned char lac[CMAX + GMAX + 2]; /* lac[x]=1 se x é lacuna */
    int g, F, m;
    int k;                              /* maior salto entre lacunas consecutivas */
} Sgp;

typedef struct {
    long long ng[GMAX + 1], nb2[GMAX + 1], nbate[GMAX + 1];
    long long porN[GMAX + 1][NMAX + 1];
    long long kap[GMAX + 1][GMAX + 3];  /* kap[g][k] = gapsets de gênero g com maior salto k */
    long long vkap[GMAX + 1][GMAX + 3]; /* violadores de gênero g com maior salto k      */
    /* modo exato */
    long long alem[GMAX + 1];        /* violações encontradas pela reta (n > n0+1)          */
    long long falha_afim[GMAX + 1];  /* incremento != F-1 depois de n0 (não deve acontecer) */
    long long infinito[GMAX + 1];    /* inclinação 0 com beta >= 1 (não deve acontecer)     */
    int maxn[GMAX + 1];              /* maior n violado no gênero                           */
    long long nq[GMAX + 1][2 * GMAX + 3];  /* semigrupos por (g, profundidade q = ceil(c/m)) */
    long long vq[GMAX + 1][2 * GMAX + 3];  /* violadores por (g, q)                          */
} Contagens;

static int G_alvo, N_alvo;
static int modo_exato = 0;
static FILE *fviol = NULL;

/*
 * Verificação EXATA (todos os n >= 2) de um semigrupo com g >= 3 e m >= 3.
 * Granville & Walker (2021, Teorema 1), aplicado a A = L - 1 (0 e 1 em A, b = F-1,
 * |A| = g): para n >= n0 = F - g + 1, nA = [0, bn] \ (bn - E(b - A)), pois E(A) = {}.
 * Logo #nL = (F-1)n + const e beta(n) = #nL - (2n-1)(g-1) é linear com inclinação
 * F - 2g + 1 <= 0. Basta calcular #nL até n0 + 1 e usar a reta depois disso.
 * Para m = 2, Buch(S) = {} (Eliahou et al. 2023, prova do Teorema 3.3).
 */
static void registra_exato(const Sgp *S, Contagens *C, const int *gaps, int g) {
    if (g < 3 || S->m < 3) return;
    int n0 = S->F - g + 1;
    int Nl = n0 + 1 < 3 ? 3 : n0 + 1;
    int card[NMAX + 1];
    cardinalidades(gaps, g, S->m, Nl, card);
    int viol = 0, n2 = 0, maxn = 0;
    for (int n = 2; n <= Nl; n++) {
        long beta = (long)card[n] - (long)(2 * n - 1) * (g - 1);
        if (beta >= 1) { viol = 1; C->porN[g][n]++; maxn = n; if (n == 2) n2 = 1; }
    }
    if (Nl - 1 >= n0 && card[Nl] - card[Nl - 1] != S->F - 1) C->falha_afim[g]++;
    long s = S->F - 2L * g + 1;
    long bN = (long)card[Nl] - (long)(2 * Nl - 1) * (g - 1);
    if (bN >= 1) {
        if (s >= 0) C->infinito[g]++;
        else {
            long c = bN - s * Nl;              /* beta(n) = s n + c para n >= n0 */
            long nend = (c - 1) / (-s);        /* maior n com s n + c >= 1       */
            if (nend > Nl) {
                C->alem[g]++;
                for (long n = Nl + 1; n <= nend && n <= NMAX; n++) C->porN[g][n]++;
                if (nend > maxn) maxn = (int)nend;
            }
        }
    }
    if (viol || maxn) {
        C->nbate[g]++;
        if (n2) C->nb2[g]++;
        if (maxn > C->maxn[g]) C->maxn[g] = maxn;
        C->vq[g][(S->F + S->m) / S->m]++;   /* q = ceil((F+1)/m) */
        C->vkap[g][S->k]++;
    }
}

/* ---------------- modo dados (extra E) ----------------
 * Uma linha CSV por semigrupo selecionado: TODOS os violadores e uma amostra fixa
 * dos não violadores (fração BUCH_AMOSTRA, padrão 0,01), escolhida por um hash das
 * lacunas -> a mesma amostra em qualquer execução, com qualquer número de threads.
 * Rótulos exatos (todo n >= 2), pela mesma lógica de registra_exato().
 */
static FILE *fdados = NULL;
static double taxa_amostra = 0.01;

/* conjunto exato de n violados (bits até 63) e o maior n violado */
static u64 exato_mascara(const int *gaps, int g, int m, int F, int *maxn) {
    *maxn = 0;
    if (g < 3 || m < 3) return 0;
    int n0 = F - g + 1, Nl = n0 + 1 < 3 ? 3 : n0 + 1;
    int card[NMAX + 1];
    cardinalidades(gaps, g, m, Nl, card);
    u64 v = 0;
    for (int n = 2; n <= Nl; n++)
        if ((long)card[n] - (long)(2 * n - 1) * (g - 1) >= 1) { v |= 1ULL << n; *maxn = n; }
    long s = F - 2L * g + 1, bN = (long)card[Nl] - (long)(2 * Nl - 1) * (g - 1);
    if (bN >= 1 && s < 0) {
        long c = bN - s * Nl, nend = (c - 1) / (-s);
        for (long n = Nl + 1; n <= nend && n <= 63; n++) v |= 1ULL << n;
        if (nend > *maxn) *maxn = (int)nend;
    }
    return v;
}

static u64 hash_lacunas(const int *gaps, int g) {       /* FNV-1a */
    u64 h = 1469598103934665603ULL;
    for (int i = 0; i < g; i++) { h ^= (u64)gaps[i]; h *= 1099511628211ULL; }
    return h;
}

static void registra_dados(const Sgp *S, const int *gaps, int g) {
    int maxn;
    u64 v = exato_mascara(gaps, g, S->m, S->F, &maxn);
    u64 h = hash_lacunas(gaps, g);
    if (!v && (double)(h % 1000000007ULL) / 1000000007.0 >= taxa_amostra) return;
    /* características (fase 1: baratas) */
    int c = S->F + 1, q = (c + S->m - 1) / S->m, acima = 0;
    for (int i = 0; i < g; i++) if (gaps[i] > S->m) acima++;
    int e = 0;                                   /* geradores mínimos: todos <= F + m */
    for (int s = S->m; s <= S->F + S->m; s++) {
        if (s <= S->F && S->lac[s]) continue;
        int min = 1;
        for (int a = S->m; a <= s / 2 && min; a++)
            if (!(a <= S->F && S->lac[a]) && !((s - a) <= S->F && S->lac[s - a])) min = 0;
        e += min;
    }
    /* características (fase 2): partição canônica G_i = L ∩ ]im, (i+1)m[ (Almeida Filho e
       Bernardini 2022) e tipo t = número de pseudo-Frobenius (x lacuna com x + s em S para
       todo s em S \ {0}; basta testar s em S ∩ [m, F - x]) */
    int c1 = 0, c2 = 0, c3 = 0, t = 0;
    for (int i = 0; i < g; i++) {
        int camada = gaps[i] / S->m;          /* gaps[i] em ]camada*m, (camada+1)*m[ */
        if (camada == 1) c1++; else if (camada == 2) c2++; else if (camada >= 3) c3++;
        int x = gaps[i], pf = 1;
        for (int s = S->m; s <= S->F - x && pf; s++)
            if (!S->lac[s] && S->lac[x + s]) pf = 0;
        t += pf;
    }
    char linha[2048]; int p = 0;
    p += snprintf(linha + p, sizeof linha - p, "%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%d,%llu,%d,%d,%d,%d,\"",
                  g, S->m, S->F, c, q, acima, S->k, e, (2 * S->m > S->F), c1, c2, c3, t,
                  (unsigned long long)h, v ? 1 : 0, (v & 4ULL) ? 1 : 0, (v && !(v & 4ULL)) ? 1 : 0, maxn);
    for (int n = 2; n <= 63; n++) if (v >> n & 1ULL) p += snprintf(linha + p, sizeof linha - p, "%s%d", (p && linha[p-1] != '"') ? " " : "", n);
    p += snprintf(linha + p, sizeof linha - p, "\",\"");
    if (v) { int pri = 1; for (int i = 0; i < g; i++) if (gaps[i] > S->m) { p += snprintf(linha + p, sizeof linha - p, pri ? "%d" : " %d", gaps[i]); pri = 0; } }
    p += snprintf(linha + p, sizeof linha - p, "\"\n");
#pragma omp critical
    fputs(linha, fdados);
}

static void registra(const Sgp *S, Contagens *C) {
    int gaps[GMAX], g = 0;
    for (int x = 1; x <= S->F; x++) if (S->lac[x]) gaps[g++] = x;
    C->ng[S->g]++;
    if (S->g >= 1) C->nq[S->g][(S->F + S->m) / S->m]++;   /* q = ceil(c/m), c = F+1 */
    C->kap[S->g][S->k]++;
    if (fdados) { registra_dados(S, gaps, g); return; }
    if (modo_exato) { registra_exato(S, C, gaps, g); return; }
    u64 v = testa(gaps, g, S->m, N_alvo, NULL);
    if (v) {
        C->nbate[S->g]++;
        C->vq[S->g][(S->F + S->m) / S->m]++;
        C->vkap[S->g][S->k]++;
        if (v & 4ULL) C->nb2[S->g]++;
        for (int n = 2; n <= N_alvo; n++) if (v >> n & 1ULL) C->porN[S->g][n]++;
        /* grava só os violadores que PASSAM em n = 2 (os que falham em n = 2 são
           muitos, ~10^6 em g = 36, e já aparecem nas contagens) */
        if (fviol && !(v & 4ULL)) {
#pragma omp critical
            {
                fprintf(fviol, "%d %d |", S->g, S->m);
                for (int i = 0; i < g; i++) fprintf(fviol, " %d", gaps[i]);
                fprintf(fviol, " |");
                for (int n = 2; n <= N_alvo; n++) if (v >> n & 1ULL) fprintf(fviol, " %d", n);
                fprintf(fviol, "\n");
            }
        }
    }
}

/* x (> F) é gerador mínimo de S se não é soma de dois elementos não nulos de S */
static int eh_gerador(const Sgp *S, int x) {
    for (int a = S->m; a <= x / 2; a++)
        if (!S->lac[a] && !S->lac[x - a]) return 0;
    return 1;
}

static void filhos(const Sgp *S, Contagens *C);

static void visita(const Sgp *S, Contagens *C) {
    registra(S, C);
    if (S->g < G_alvo) filhos(S, C);
}

static void filhos(const Sgp *S, Contagens *C) {
    /* geradores mínimos maiores que F estão em [F+1, F+m] */
    for (int x = S->F + 1; x <= S->F + S->m; x++) {
        if (!eh_gerador(S, x)) continue;
        Sgp T = *S;
        T.lac[x] = 1;
        T.g = S->g + 1;
        T.F = x;
        T.m = (x == S->m) ? S->m + 1 : S->m;
        T.k = (x - S->F > S->k) ? x - S->F : S->k;
        visita(&T, C);
    }
}

/*
 * Paralelismo: a árvore é muito desbalanceada (quase todos os semigrupos descendem
 * de poucos nós, perto do semigrupo ordinário). Por isso NÃO basta dividir os nós
 * de um gênero fixo entre as threads: cada filho de um nó com gênero < corte vira
 * uma tarefa OpenMP; abaixo do corte, a recursão é sequencial.
 * Cada thread soma nas suas próprias contagens (sem disputa).
 */
static int corte_tarefas;
static Contagens *por_thread;

static void visita_tarefas(Sgp S) {
    int t = 0;
#ifdef _OPENMP
    t = omp_get_thread_num();
#endif
    registra(&S, &por_thread[t]);
    if (S.g >= G_alvo) return;
    for (int x = S.F + 1; x <= S.F + S.m; x++) {
        if (!eh_gerador(&S, x)) continue;
        Sgp T = S;
        T.lac[x] = 1; T.g = S.g + 1; T.F = x;
        T.m = (x == S.m) ? S.m + 1 : S.m;
        T.k = (x - S.F > S.k) ? x - S.F : S.k;
        if (T.g < corte_tarefas) {
#pragma omp task firstprivate(T)
            visita_tarefas(T);
        } else {
            int t2 = 0;
#ifdef _OPENMP
            t2 = omp_get_thread_num();
#endif
            visita(&T, &por_thread[t2]);
        }
    }
}

static int modo_arvore(int G, int N, int threads, const char *arq) {
    if (G > GMAX || N > NMAX || N < 2) {
        fprintf(stderr, "limites: G <= %d, 2 <= N <= %d\n", GMAX, NMAX);
        return 2;
    }
    G_alvo = G; N_alvo = N;
#ifdef _WIN32
    /* corridas longas (horas): pede ao Windows para não suspender enquanto o programa roda */
    SetThreadExecutionState(ES_CONTINUOUS | ES_SYSTEM_REQUIRED);
#endif
    if (arq) { fviol = fopen(arq, "w"); if (!fviol) { perror(arq); return 2; } }
#ifdef _OPENMP
    if (threads > 0) omp_set_num_threads(threads);
#endif
    Contagens *total = calloc(1, sizeof(Contagens));
    Sgp raiz; memset(&raiz, 0, sizeof raiz);
    raiz.g = 0; raiz.F = -1; raiz.m = 1;   /* N0 = <1> */
    /* N0: geradores > F=-1 em [0, 0]? tratamos à parte: filho único <2,3> etc. */
    /* A partir de N0, o único gerador mínimo é 1 -> filho {lacunas {1}} = <2,3>. */
    struct timespec t0, t1;
    clock_gettime(CLOCK_MONOTONIC, &t0);
    total->ng[0] = 1;
    total->kap[0][0] = 1;   /* o conjunto vazio é pure 0-sparse (convenção) */
    if (G >= 1) {
        Sgp s1; memset(&s1, 0, sizeof s1);
        s1.lac[1] = 1; s1.g = 1; s1.F = 1; s1.m = 2;
        s1.k = 1;   /* convenção de Almeida Filho e Bernardini: {1} é pure 1-sparse */
        /* gêneros < corte geram tarefas; padrão G-4 (medido em logs/fase4/21_threads:
           G=32, 16 threads: folga 14 -> 40 s, 10 -> 17 s, 6 -> 6,8 s, 4 -> 6,0 s, 2 -> 6,1 s),
           ajustável com a variável de ambiente BUCH_CORTE = G - corte */
        int folga = getenv("BUCH_CORTE") ? atoi(getenv("BUCH_CORTE")) : 4;
        corte_tarefas = G - folga > 2 ? G - folga : 2;
        int nt = 1;
#ifdef _OPENMP
        nt = omp_get_max_threads();
#endif
        Contagens *loc = calloc((size_t)nt, sizeof(Contagens));
        por_thread = loc;
#pragma omp parallel
#pragma omp single
        visita_tarefas(s1);
        for (int t = 0; t < nt; t++)
            for (int g = 0; g <= G; g++) {
                total->ng[g] += loc[t].ng[g];
                total->nb2[g] += loc[t].nb2[g];
                total->nbate[g] += loc[t].nbate[g];
                for (int n = 0; n <= N; n++) total->porN[g][n] += loc[t].porN[g][n];
                for (int k = 0; k <= GMAX + 2; k++) { total->kap[g][k] += loc[t].kap[g][k]; total->vkap[g][k] += loc[t].vkap[g][k]; }
                total->alem[g] += loc[t].alem[g];
                total->falha_afim[g] += loc[t].falha_afim[g];
                total->infinito[g] += loc[t].infinito[g];
                if (loc[t].maxn[g] > total->maxn[g]) total->maxn[g] = loc[t].maxn[g];
                for (int q = 0; q < 2 * GMAX + 3; q++) { total->nq[g][q] += loc[t].nq[g][q]; total->vq[g][q] += loc[t].vq[g][q]; }
            }
        free(loc);
    }
    clock_gettime(CLOCK_MONOTONIC, &t1);
    double seg = (double)(t1.tv_sec - t0.tv_sec) + 1e-9 * (double)(t1.tv_nsec - t0.tv_nsec);
    printf("# G=%d N=%d threads=%d tempo_total_s=%.3f\n", G, N,
#ifdef _OPENMP
           omp_get_max_threads(),
#else
           1,
#endif
           seg);
    if (modo_exato) {
        printf("# modo exato: todos os n >= 2 (Granville-Walker 2021, Teo. 1; m = 2 por Eliahou et al. 2023)\n");
        printf("# genero n_g falham_n2 falham_algum_n maior_n alem_de_n0+1 falha_afim infinito");
        for (int n = 2; n <= N; n++) printf(" n=%d", n);
        printf("\n");
        for (int g = 0; g <= G; g++) {
            printf("%d %lld %lld %lld %d %lld %lld %lld", g, total->ng[g], total->nb2[g],
                   total->nbate[g], total->maxn[g], total->alem[g], total->falha_afim[g],
                   total->infinito[g]);
            for (int n = 2; n <= N; n++) printf(" %lld", total->porN[g][n]);
            printf("\n");
        }
    } else {
    printf("# genero n_g falham_n2 falham_algum_n<=N");
    for (int n = 2; n <= N; n++) printf(" n=%d", n);
    printf("\n");
    for (int g = 0; g <= G; g++) {
        printf("%d %lld %lld %lld", g, total->ng[g], total->nb2[g], total->nbate[g]);
        for (int n = 2; n <= N; n++) printf(" %lld", total->porN[g][n]);
        printf("\n");
    }
    }
    /* Tabela #G_k(g) (pure k-sparse gapsets, Almeida Filho e Bernardini 2022), se pedida:
       variável de ambiente BUCH_KAPPA = arquivo de saída, linhas "g k quantidade". */
    /* Tabela por profundidade (extra E, Q5): BUCH_PROF = arquivo, linhas "g q semigrupos violadores" */
    if (getenv("BUCH_PROF")) {
        FILE *fp = fopen(getenv("BUCH_PROF"), "w");
        if (!fp) { perror(getenv("BUCH_PROF")); return 2; }
        fprintf(fp, "# genero profundidade semigrupos violadores  (G=%d, %s)\n", G,
                modo_exato ? "exato: todo n" : "n <= N");
        for (int g = 1; g <= G; g++)
            for (int q = 0; q < 2 * GMAX + 3; q++)
                if (total->nq[g][q])
                    fprintf(fp, "%d %d %lld %lld\n", g, q, total->nq[g][q], total->vq[g][q]);
        fclose(fp);
    }
    if (getenv("BUCH_KAPPA")) {
        FILE *fk = fopen(getenv("BUCH_KAPPA"), "w");
        if (!fk) { perror(getenv("BUCH_KAPPA")); return 2; }
        fprintf(fk, "# genero maior_salto quantidade violadores  (G=%d)\n", G);
        for (int g = 0; g <= G; g++)
            for (int k = 0; k <= GMAX + 2; k++)
                if (total->kap[g][k])
                    fprintf(fk, "%d %d %lld %lld\n", g, k, total->kap[g][k], total->vkap[g][k]);
        fclose(fk);
    }
    if (fviol) fclose(fviol);
    free(total);
    return 0;
}

static int modo_lacunas(int N) {
    char linha[1 << 16];
    if (N < 1 || N > NMAX) { fprintf(stderr, "1 <= N <= %d\n", NMAX); return 2; }
    while (fgets(linha, sizeof linha, stdin)) {
        int gaps[CMAX], g = 0, card[NMAX + 1];
        char *p = linha, *e;
        for (;;) {
            long x = strtol(p, &e, 10);
            if (e == p) break;
            if (g >= CMAX || x < 1 || x > CMAX) { fprintf(stderr, "lacuna fora do limite\n"); return 2; }
            gaps[g++] = (int)x; p = e;
        }
        if (g == 0) { printf("|\n"); continue; }
        /* ordena (insertion sort) e calcula a multiplicidade */
        for (int i = 1; i < g; i++) { int t = gaps[i], j = i - 1; while (j >= 0 && gaps[j] > t) { gaps[j + 1] = gaps[j]; j--; } gaps[j + 1] = t; }
        int m = 1; while (m <= g && gaps[m - 1] == m) m++;
        u64 v = testa(gaps, g, m, N, card);
        if (g < 2) { card[1] = g; for (int k = 2; k <= N; k++) card[k] = (g == 1) ? 1 : 0; }
        for (int k = 1; k <= N; k++) printf("%d ", card[k]);
        printf("|");
        for (int n = 2; n <= N; n++) if (v >> n & 1ULL) printf(" %d", n);
        printf("\n");
    }
    return 0;
}

int main(int argc, char **argv) {
    if (argc >= 4 && strcmp(argv[1], "arvore") == 0)
        return modo_arvore(atoi(argv[2]), atoi(argv[3]),
                           argc >= 5 ? atoi(argv[4]) : 0, argc >= 6 ? argv[5] : NULL);
    if (argc >= 3 && strcmp(argv[1], "exato") == 0) {
        int G = atoi(argv[2]);
        if (G > 60) { fprintf(stderr, "modo exato: G <= 60\n"); return 2; }
        modo_exato = 1;
        /* N = 20 só define quantas colunas n=2..20 são impressas; o cálculo é exato */
        return modo_arvore(G, 20, argc >= 4 ? atoi(argv[3]) : 0, NULL);
    }
    if (argc >= 4 && strcmp(argv[1], "dados") == 0) {
        int G = atoi(argv[2]);
        if (G > 60) { fprintf(stderr, "modo dados: G <= 60\n"); return 2; }
        if (getenv("BUCH_AMOSTRA")) taxa_amostra = atof(getenv("BUCH_AMOSTRA"));
        fdados = fopen(argv[3], "w");
        if (!fdados) { perror(argv[3]); return 2; }
        fprintf(fdados, "g,m,F,c,q,lacunas_acima_m,kappa,e,F_menor_2m,camada1,camada2,camada3_ou_mais,tipo,hash,viola,viola_n2,so_n3_ou_mais,maior_n,ns,acima_m\n");
        int r = modo_arvore(G, 2, argc >= 5 ? atoi(argv[4]) : 0, NULL);
        fclose(fdados);
        return r;
    }
    if (argc >= 3 && strcmp(argv[1], "lacunas") == 0)
        return modo_lacunas(atoi(argv[2]));
    fprintf(stderr,
            "uso:\n  %s arvore <G> <N> [threads] [arquivo_violadores]\n"
            "  %s exato <G> [threads]   (todos os n >= 2; Granville-Walker 2021)\n"
            "  %s lacunas <N>   (lacunas pela entrada padrão, uma lista por linha)\n",
            argv[0], argv[0], argv[0]);
    return 2;
}
