// Analisa a tabela #G_k(g) (pure k-sparse gapsets) gerada por: BUCH_KAPPA=arq bin/buchweitz.exe ...
// Uso: node scripts/analisar_kappa.mjs <tabela.txt> [saida.md] [saida.csv]
// Confere com Almeida Filho & Bernardini (2022, Tabela 3), OEIS A348619 e A374773, o teorema de
// Almeida Filho & Vieira (2024) e as desigualdades que as Questões 6.1 e 6.2 exigiriam.
import fs from 'node:fs';

const [arq, saidaMd, saidaCsv] = process.argv.slice(2);
const linhas = fs.readFileSync(arq, 'utf8').replace(/\r/g, '').split('\n').filter(l => /^\d/.test(l));
const G = {}; let gmax = 0;
const V = {};   // 4ª coluna (se existir): violadores da condição de Buchweitz com aquele (g, k)
for (const l of linhas) {
  const [g, k, c, v] = l.trim().split(/\s+/);
  (G[+g] ??= {})[+k] = BigInt(c);
  if (v !== undefined) (V[+g] ??= {})[+k] = BigInt(v);
  gmax = Math.max(gmax, +g);
}
const val = (g, k) => (G[g]?.[k] ?? 0n);
const out = [];
const p = (s = '') => out.push(s);

// --- referências copiadas das fontes (não calculadas) ---
// Tabela 3 de Almeida Filho & Bernardini (2022), linhas g = 10 e g = 19 (arXiv 2106.13296)
const T3 = {
  10: [1, 27, 51, 49, 34, 22, 12, 5, 2, 1],
  19: [1, 413, 2448, 4464, 4232, 3636, 2434, 1810, 1124, 804, 480, 331, 167, 70, 30, 12, 5, 2, 1],
};
const A348619 = [1, 2, 5, 12, 30, 70, 167, 395, 936, 2212];   // OEIS, n = 0..9 (consultado em 2026-12-01)
const A374773 = [3, 8, 22, 54, 135, 331, 808];                // OEIS, n = 1..7 (consultado em 2026-12-01)

p(`# Extra B — maior salto entre lacunas (pure κ-sparse gapsets), g ≤ ${gmax}`);
p();
p('A função `showk(kjump(g), g)`, escrita por Erick G. B. Sebba e Téo M. P. da Silva durante a IC (`original/anotacoes/04_showk.g`), calculava exatamente a linha g desta tabela. Agora o programa em C a calcula para todos os gêneros até o limite da varredura, sem guardar os semigrupos na memória.');
p();
p(`Gerado por \`node scripts/analisar_kappa.mjs ${arq}\`. #𝒢_κ(g) = número de gapsets de gênero g cujo maior salto entre lacunas consecutivas é κ (convenções do artigo: ∅ tem κ = 0 e {1} tem κ = 1).`);
p();

// 1. conferência com a Tabela 3
p('## 1. Conferência com a Tabela 3 de Almeida Filho e Bernardini (2022)');
p();
for (const g of Object.keys(T3).map(Number)) {
  if (g > gmax) continue;
  const nossa = T3[g].map((_, i) => Number(val(g, i + 1)));
  p(`- g = ${g}: ${JSON.stringify(nossa) === JSON.stringify(T3[g]) ? '**igual**' : '**DIFERENTE**'} (${nossa.join(', ')})`);
}
// n_g da OEIS A007323, lido de resultados/referencias.md (tabela copiada da fonte)
const ref = {};
for (const l of fs.readFileSync(new URL('../resultados/referencias.md', import.meta.url), 'utf8').split('\n'))
  if (/^\| \d+ \| \d+ \|/.test(l)) { const c = l.split('|').map(x => x.trim()).filter(Boolean); for (let i = 0; i + 1 < c.length; i += 2) ref[+c[i]] = BigInt(c[i + 1]); }
const soma = (g) => Object.values(G[g] ?? {}).reduce((a, b) => a + b, 0n);
const difs = [...Array(gmax + 1).keys()].filter(g => g in ref && soma(g) !== ref[g]);
p(`- Soma de cada linha (= n_g) contra a OEIS A007323, g = 0…${gmax}: ${difs.length ? 'DIFERENTE em g = ' + difs.join(', ') : '**igual em todos**'}`);
p();

// 2. sequências
p('## 2. Sequências da OEIS');
p();
p('| n | g_n = #𝒢_{2n}(3n) (A348619) | OEIS | s_n = #𝒢_{2n}(3n+1) (A374773) | OEIS | #𝒢_{2n+1}(3n+2) | s_n = #𝒢_{2n+1}(3n+2)? |');
p('|---|---|---|---|---|---|---|');
for (let n = 0; 3 * n <= gmax; n++) {
  const gw = val(3 * n, 2 * n);
  const sn = n >= 1 && 3 * n + 1 <= gmax ? val(3 * n + 1, 2 * n) : null;
  const tn = n >= 1 && 3 * n + 2 <= gmax ? val(3 * n + 2, 2 * n + 1) : null;
  const o1 = n < A348619.length ? (BigInt(A348619[n]) === gw ? `${A348619[n]} ✓` : `${A348619[n]} ✗`) : 'não listado (OEIS, 1/12/2026)';
  const o2 = n >= 1 && sn !== null ? (n - 1 < A374773.length ? (BigInt(A374773[n - 1]) === sn ? `${A374773[n - 1]} ✓` : `${A374773[n - 1]} ✗`) : 'não listado (OEIS, 1/12/2026)') : '';
  p(`| ${n} | ${gw} | ${o1} | ${sn ?? ''} | ${o2} | ${tn ?? ''} | ${sn !== null && tn !== null ? (sn === tn ? 'sim' : '**não**') : ''} |`);
}
p();
p('A última coluna confere numericamente o teorema de Almeida Filho e Vieira (2024): #𝒢_{2n}(3n+1) = #𝒢_{2n+1}(3n+2).');
p();

// 3. Questões 6.1 e 6.2 (condição necessária: desigualdade entre cardinalidades)
let c61 = 0, f61 = [], c62 = 0, f62 = [];
for (let g = 1; g < gmax; g++) for (let k = 0; k <= g + 1; k++) {   // g = 0 (só κ = 0, por convenção) fica de fora
  const a = val(g, k); if (a === 0n) continue;
  c61++; if (a > val(g + 1, k + 1)) f61.push(`(g=${g}, κ=${k}): ${a} > ${val(g + 1, k + 1)}`);
  c62++; if (a > val(g + 1, k)) f62.push(`(g=${g}, κ=${k}): ${a} > ${val(g + 1, k)}`);
}
p('## 3. Questões 6.1 e 6.2 (condição necessária)');
p();
p('Uma função injetora 𝒢_κ(g) → 𝒢_{κ+1}(g+1) (Questão 6.1) ou 𝒢_κ(g) → 𝒢_κ(g+1) (Questão 6.2) só pode existir se a cardinalidade não diminuir. Os dados testam essa condição necessária, mas **não** constroem a função.');
p();
p(`- Questão 6.1: #𝒢_κ(g) ≤ #𝒢_{κ+1}(g+1) em ${c61 - f61.length} de ${c61} pares (1 ≤ g ≤ ${gmax - 1}).${f61.length ? ' Falhas: ' + f61.slice(0, 10).join('; ') : ' **Nenhuma falha.**'}`);
p(`- Questão 6.2: #𝒢_κ(g) ≤ #𝒢_κ(g+1) em ${c62 - f62.length} de ${c62} pares (1 ≤ g ≤ ${gmax - 1}).${f62.length ? ' Falhas: ' + f62.slice(0, 10).join('; ') : ' **Nenhuma falha.**'}`);
p();

// 4. Corolário 5.2: #G_k(g) = #G_{k+1}(g+1) quando 2g <= 3k
let c52 = 0, f52 = [];
for (let g = 0; g < gmax; g++) for (let k = 0; k <= g + 1; k++) if (2 * g <= 3 * k && (val(g, k) > 0n || val(g + 1, k + 1) > 0n)) {
  c52++; if (val(g, k) !== val(g + 1, k + 1)) f52.push(`(g=${g}, κ=${k})`);
}
p('## 4. Corolário 5.2 (quando 2g ≤ 3κ, #𝒢_κ(g) = #𝒢_{κ+1}(g+1))');
p();
p(`Conferido em ${c52} pares com g ≤ ${gmax - 1}: ${f52.length ? 'falhas em ' + f52.join(', ') : '**todos iguais**'}.`);
p();

// Buchweitz x maior salto (só se a tabela tiver a coluna de violadores)
if (Object.keys(V).length) {
  const vv = (g, k) => (V[g]?.[k] ?? 0n);
  p('## 5. Condição de Buchweitz × maior salto');
  p();
  p('Violadores da condição de Buchweitz (verificação exata, todo n ≥ 2) por região do maior salto κ. A região **2g ≤ 3κ** é a hipótese do Teorema 5.1 de Almeida Filho e Bernardini; **3κ = 2g** é o caso da função `ksgps` (Erick e Téo), que só existe quando 3 divide g.');
  p();
  p('| g | semigrupos | violadores (todos) | violadores com 2g ≤ 3κ | violadores com 3κ = 2g | semigrupos com 3κ = 2g |');
  p('|---|---|---|---|---|---|');
  for (let g = 16; g <= gmax; g++) {
    let tot = 0n, reg = 0n, igual = 0n, n = 0n;
    for (const k of Object.keys(G[g] ?? {}).map(Number)) {
      tot += vv(g, k); n += val(g, k);
      if (3 * k >= 2 * g) reg += vv(g, k);
    }
    const ke = (2 * g) % 3 === 0 ? (2 * g) / 3 : null;
    if (ke !== null) igual = vv(g, ke);
    p(`| ${g} | ${n} | ${tot} | ${reg} | ${ke !== null ? igual : '—'} | ${ke !== null ? val(g, ke) : '—'} |`);
  }
  p();
  p('Os violadores com 3κ = 2g quase **dobram a cada 3 gêneros**: veja a razão entre linhas consecutivas da penúltima coluna. É uma observação dos dados, não um resultado provado.');
  p();
}

// CSV da tabela completa
if (saidaCsv) {
  const kmax = Math.max(...Object.values(G).flatMap(o => Object.keys(o).map(Number)));
  const csv = ['g,' + [...Array(kmax + 1).keys()].map(k => 'k' + k).join(',') + ',n_g'];
  for (let g = 0; g <= gmax; g++) {
    const row = [...Array(kmax + 1).keys()].map(k => val(g, k).toString());
    csv.push(g + ',' + row.join(',') + ',' + Object.values(G[g] ?? {}).reduce((a, b) => a + b, 0n));
  }
  fs.writeFileSync(saidaCsv, csv.join('\n') + '\n');
  p(`Tabela completa #𝒢_κ(g), κ = 0…${kmax}: \`${saidaCsv}\`.`);
}
const texto = out.join('\n') + '\n';
if (saidaMd) fs.writeFileSync(saidaMd, texto); else process.stdout.write(texto);
