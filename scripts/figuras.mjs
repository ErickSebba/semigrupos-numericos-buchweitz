// Gera as figuras de resultados/figuras/*.svg a partir dos logs (nenhum número digitado à mão).
// Uso: node scripts/figuras.mjs
// Cores: paleta de referência validada (3 primeiras posições), modo claro e escuro.
import fs from 'node:fs';
import path from 'node:path';

const RAIZ = path.resolve(path.dirname(new URL(import.meta.url).pathname.replace(/^\/([A-Za-z]:)/, '$1')), '..');
const ler = (p) => fs.readFileSync(path.join(RAIZ, p), 'utf8').replace(/\r/g, '');
const existe = (p) => fs.existsSync(path.join(RAIZ, p));
const SAIDA = path.join(RAIZ, 'resultados', 'figuras');
fs.mkdirSync(SAIDA, { recursive: true });

// ---------------------------------------------------------------- dados
function tabelaArvore(arq) {               // linhas "g n_g nb2 nb ..." de um log do C
  const txt = ler(arq).split('================ SAÍDA ================')[1] ?? ler(arq);
  const exato = /modo exato/.test(txt);
  return txt.split('\n').filter(l => /^\d/.test(l)).map(l => {
    const v = l.trim().split(/\s+/).map(Number);
    const porN = exato ? v.slice(8) : v.slice(4);             // porN[0] = n=2
    let maxn = 0; porN.forEach((c, i) => { if (c > 0) maxn = i + 2; });
    if (exato) maxn = v[4];
    return { g: v[0], ng: v[1], nb2: v[2], nb: v[3], porN, maxn, exato };
  });
}
const tempoParede = (arq) => Number((ler(arq).match(/tempo parede:\s*([\d.]+)/) || [])[1]);
const tempoTotalC = (arq) => Number((ler(arq).match(/tempo_total_s=([\d.]+)/) || [])[1]);
const tempoGapMs  = (arq) => Number((ler(arq).match(/#tempo_gap_ms (\d+)/) || [])[1]);
const erroMemoria = (arq) => /ERRO DE MEMÓRIA/.test(ler(arq));

// melhor tabela disponível: modo exato, se existir; senão N = 10
const ARQ_TAB = existe('logs/extras/exato_G45.log') ? 'logs/extras/exato_G45.log' : existe('logs/extras/exato_G44.log') ? 'logs/extras/exato_G44.log'
                                                     : 'logs/fase4/22_genero_alto/G44_N10_t16.log';
const tab = tabelaArvore(ARQ_TAB);

// ---------------------------------------------------------------- SVG
const COR = { s1: ['#257de0', '#338ced'], s2: ['#f47230', '#e76624'], s3: ['#00b894', '#00a888'] };
const estilo = `
  <style>
    .sup{fill:#ffffff}.t1{fill:#191919}.t2{fill:#666666}.grade{stroke:#e5e5e5}.eixo{stroke:#999999}
    .s1{stroke:#257de0;fill:#257de0}.s2{stroke:#f47230;fill:#f47230}.s3{stroke:#00b894;fill:#00b894}
    .s1.sem,.s2.sem,.s3.sem{fill:none}
    @media (prefers-color-scheme: dark){
      .sup{fill:#191919}.t1{fill:#efefef}.t2{fill:#9c9c9c}.grade{stroke:#333333}.eixo{stroke:#666666}
      .s1{stroke:#338ced;fill:#338ced}.s2{stroke:#e76624;fill:#e76624}.s3{stroke:#00a888;fill:#00a888}
    }
    text{font-family:system-ui,-apple-system,"Segoe UI",Roboto,sans-serif}
  </style>`;
const esc = (s) => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;');
const fmt = (x) => x.toLocaleString('pt-BR', { maximumFractionDigits: 3 });

function figura({ arquivo, titulo, subtitulo, w = 780, h = 440, desenhar, fonte }) {
  const M = { l: 70, r: 170, t: 72, b: 78 };
  const corpo = desenhar({ x0: M.l, x1: w - M.r, y0: h - M.b, y1: M.t });
  const svg = `<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}" viewBox="0 0 ${w} ${h}" role="img" aria-label="${esc(titulo)}">
${estilo}
  <rect class="sup" width="${w}" height="${h}" rx="8"/>
  <text class="t1" x="${M.l}" y="30" font-size="17" font-weight="600">${esc(titulo)}</text>
  <text class="t2" x="${M.l}" y="50" font-size="12.5">${esc(subtitulo)}</text>
${corpo}
  <text class="t2" x="${M.l}" y="${h - 12}" font-size="10.5">${esc(fonte)}</text>
</svg>\n`;
  fs.writeFileSync(path.join(SAIDA, arquivo), svg);
  console.log('ok', arquivo);
}

const lin = (a, b, c, d) => (v) => c + (v - a) / (b - a) * (d - c);
const logs = (a, b, c, d) => (v) => c + (Math.log10(v) - Math.log10(a)) / (Math.log10(b) - Math.log10(a)) * (d - c);

function eixos(R, { xt, yt, sx, sy, xl, yl, yfmt = fmt, xfmt = fmt }) {
  let s = '';
  for (const v of yt) s += `  <line class="grade" x1="${R.x0}" x2="${R.x1}" y1="${sy(v)}" y2="${sy(v)}" stroke-width="1"/>
  <text class="t2" x="${R.x0 - 8}" y="${sy(v) + 4}" font-size="11" text-anchor="end">${esc(yfmt(v))}</text>\n`;
  for (const v of xt) s += `  <text class="t2" x="${sx(v)}" y="${R.y0 + 18}" font-size="11" text-anchor="middle">${esc(xfmt(v))}</text>\n`;
  s += `  <line class="eixo" x1="${R.x0}" x2="${R.x1}" y1="${R.y0}" y2="${R.y0}" stroke-width="1"/>
  <text class="t2" x="${(R.x0 + R.x1) / 2}" y="${R.y0 + 40}" font-size="12" text-anchor="middle">${esc(xl)}</text>
  <text class="t2" x="${R.x0 - 52}" y="${(R.y0 + R.y1) / 2}" font-size="12" text-anchor="middle" transform="rotate(-90 ${R.x0 - 52} ${(R.y0 + R.y1) / 2})">${esc(yl)}</text>\n`;
  return s;
}
const linha = (pts, cls, tracejado = false) =>
  `  <polyline class="${cls} sem" stroke-width="2" ${tracejado ? 'stroke-dasharray="6 4"' : ''} stroke-linejoin="round" points="${pts.map(p => p.join(',')).join(' ')}"/>\n`;
const pontos = (pts, cls, forma = 'circ') => pts.map(([x, y]) => forma === 'circ'
  ? `  <circle class="${cls}" cx="${x}" cy="${y}" r="4.5"/>\n`
  : `  <rect class="${cls}" x="${x - 4.5}" y="${y - 4.5}" width="9" height="9" rx="1.5"/>\n`).join('');
const rotulo = (x, y, txt, cls = 't1', anc = 'start', tam = 12) =>
  `  <text class="${cls}" x="${x}" y="${y}" font-size="${tam}" text-anchor="${anc}">${esc(txt)}</text>\n`;

// ---------------------------------------------------------------- fig 1: proporção
{
  const d = tab.filter(r => r.g >= 16);
  const ymax = Math.ceil(Math.max(...d.map(r => 100 * r.nb / r.ng)) * 4) / 4;
  figura({
    arquivo: 'fig1_proporcao_violadores.svg',
    titulo: 'Fração de semigrupos que violam a condição de Buchweitz',
    subtitulo: `Todos os semigrupos de gênero g = 16…${d.at(-1).g}; ${d[0].exato ? 'todos os n ≥ 2 (verificação exata)' : 'n ≤ 10'}`,
    fonte: `Fonte: ${ARQ_TAB}. Kaplan e Ye (2013) provam que essa fração tende a 0 quando g → ∞.`,
    desenhar: (R) => {
      const sx = lin(16, d.at(-1).g, R.x0, R.x1), sy = lin(0, ymax, R.y0, R.y1);
      const yt = []; for (let v = 0; v <= ymax + 1e-9; v += ymax / 4) yt.push(+v.toFixed(3));
      const pts = d.map(r => [sx(r.g), sy(100 * r.nb / r.ng)]);
      const u = d.at(-1);
      return eixos(R, { xt: [16, 20, 24, 28, 32, 36, 40, 44].filter(v => v <= u.g), yt, sx, sy,
        xl: 'gênero g', yl: 'semigrupos que violam (%)', yfmt: v => fmt(v) + '%' })
        + linha(pts, 's1') + pontos(pts.filter((_, i) => i % 4 === 0 || i === pts.length - 1), 's1')
        + rotulo(pts.at(-1)[0] + 10, pts.at(-1)[1] + 4, `${fmt(100 * u.nb / u.ng)}% em g = ${u.g}`)
        + rotulo(pts.at(-1)[0] + 10, pts.at(-1)[1] + 20, `(${u.nb.toLocaleString('pt-BR')} de`, 't2', 'start', 11)
        + rotulo(pts.at(-1)[0] + 10, pts.at(-1)[1] + 34, `${u.ng.toLocaleString('pt-BR')})`, 't2', 'start', 11)
        + rotulo(pts[0][0] + 4, pts[0][1] - 40, `g = 16: ${d[0].nb} de ${d[0].ng}`, 't2', 'start', 11);
    },
  });
}

// ---------------------------------------------------------------- fig 2: menor g por n
{
  const menor = {};
  for (const r of tab) r.porN.forEach((c, i) => { const n = i + 2; if (c > 0 && !(n in menor)) menor[n] = r.g; });
  const ns = Object.keys(menor).map(Number).sort((a, b) => a - b);
  figura({
    arquivo: 'fig2_menor_genero_por_n.svg',
    titulo: 'Menor gênero com uma violação em cada n',
    subtitulo: 'Para cada n, o menor g em que algum semigrupo tem #nL > (2n − 1)(g − 1)',
    fonte: `Fonte: ${ARQ_TAB}. O maior n violado cresce devagar com o gênero.`,
    desenhar: (R) => {
      const sx = lin(ns[0], ns.at(-1), R.x0, R.x1), sy = lin(12, 48, R.y0, R.y1);
      const pts = ns.map(n => [sx(n), sy(menor[n])]);
      return eixos(R, { xt: ns, yt: [12, 18, 24, 30, 36, 42, 48], sx, sy, xl: 'n', yl: 'menor gênero g' })
        + linha(pts, 's1') + pontos(pts, 's1')
        + ns.map((n, i) => rotulo(pts[i][0], pts[i][1] - 10, `g = ${menor[n]}`, 't1', 'middle', 11)).join('');
    },
  });
}

// ---------------------------------------------------------------- fig 3: tempo antes x depois
{
  const casos = [
    ['main(16,3,13)', 'logs/fase3/14_main_16_3_13.log', 'logs/fase4/10_mainCorrigida_16_3_13.log'],
    ['main(16,5,13)', 'logs/fase3/14_main_16_5_13.log', 'logs/fase4/10_mainCorrigida_16_5_13.log'],
    ['main(16,6,13)', 'logs/fase3/14_main_16_6_13.log', 'logs/fase4/10_mainCorrigida_16_6_13.log'],
    ['main(16,7,13)', 'logs/fase3/14_main_16_7_13.log', 'logs/fase4/10_mainCorrigida_16_7_13.log'],
  ].map(([nome, a, b]) => ({ nome, antes: Math.max(tempoParede(a) - 2.7, 0.01), erro: erroMemoria(a), depois: tempoGapMs(b) / 1000 }));
  figura({
    arquivo: 'fig3_tempo_original_x_nova.svg',
    titulo: 'Tempo da mesma chamada: código original × versão nova',
    subtitulo: 'Escala logarítmica. Original: tempo de parede menos ~2,7 s de inicialização do GAP. Nova: Runtime() do GAP',
    fonte: 'Fonte: logs/fase3/14_main_*.log e logs/fase4/10_mainCorrigida_*.log (GAP 4.16.1, Ryzen 7 5700G).',
    desenhar: (R) => {
      const sy = logs(0.01, 100000, R.y0, R.y1);
      const bw = 26, gw = (R.x1 - R.x0) / casos.length;
      let s = eixos(R, { xt: [], yt: [0.01, 0.1, 1, 10, 100, 1000, 10000, 100000], sx: () => 0, sy,
        xl: '', yl: 'segundos (escala log)', yfmt: v => (v >= 1 ? fmt(v) : String(v).replace('.', ',')) + ' s' });
      casos.forEach((c, i) => {
        const cx = R.x0 + gw * (i + 0.5);
        const ya = sy(c.antes), yb = sy(c.depois);
        s += c.erro
          ? `  <rect class="s2" x="${cx - bw - 1}" y="${ya}" width="${bw}" height="${R.y0 - ya}" rx="4" fill-opacity="0.35"/>\n`
            + rotulo(cx - bw / 2 - 1, ya - 20, 'erro de', 't1', 'middle', 10.5) + rotulo(cx - bw / 2 - 1, ya - 6, 'memória', 't1', 'middle', 10.5)
          : `  <rect class="s2" x="${cx - bw - 1}" y="${ya}" width="${bw}" height="${R.y0 - ya}" rx="4"/>\n`
            + rotulo(cx - bw / 2 - 1, ya - 6, c.antes >= 60 ? `${fmt(Math.round(c.antes))} s` : `${fmt(c.antes)} s`, 't1', 'middle', 10.5);
        s += `  <rect class="s1" x="${cx + 1}" y="${yb}" width="${bw}" height="${R.y0 - yb}" rx="4"/>\n`
          + rotulo(cx + bw / 2 + 1, yb - 6, `${fmt(c.depois)} s`, 't1', 'middle', 10.5)
          + rotulo(cx, R.y0 + 18, c.nome, 't2', 'middle', 11);
      });
      s += `  <rect class="s2" x="${R.x1 + 16}" y="${R.y1 + 4}" width="12" height="12" rx="2"/>` + rotulo(R.x1 + 34, R.y1 + 14, 'original (Tuples)', 't1', 'start', 12)
         + `  <rect class="s1" x="${R.x1 + 16}" y="${R.y1 + 26}" width="12" height="12" rx="2"/>` + rotulo(R.x1 + 34, R.y1 + 36, 'versão nova', 't1', 'start', 12);
      return s;
    },
  });
}

// ---------------------------------------------------------------- fig 4: previsão x medido
{
  // base usada nas previsões (docs/complexidade.md): G = 32 em 6,0 s com 16 threads e corte G-4
  const base = 6.0;
  const med = [32, 36, 40, 44].map(G => ({ G, t: tempoTotalC(`logs/fase4/22_genero_alto/G${G}_N10_t16.log`) }));
  const prev = (G) => base * Math.pow(1.69, G - 32);
  figura({
    arquivo: 'fig4_previsao_x_medido.svg',
    titulo: 'Tempo previsto pela complexidade × tempo medido',
    subtitulo: 'Todos os semigrupos até o gênero G, n ≤ 10, 16 threads. Previsão: T(32) × 1,69^(G − 32), escrita antes de rodar',
    fonte: 'Fonte: logs/fase4/21_threads e logs/fase4/22_genero_alto; previsões em docs/complexidade.md.',
    desenhar: (R) => {
      const sx = lin(32, 44, R.x0, R.x1), sy = logs(1, 10000, R.y0, R.y1);
      const linhaPrev = []; for (let G = 32; G <= 44; G += 0.5) linhaPrev.push([sx(G), sy(prev(G))]);
      const pm = med.map(m => [sx(m.G), sy(m.t)]);
      return eixos(R, { xt: [32, 34, 36, 38, 40, 42, 44], yt: [1, 10, 100, 1000, 10000], sx, sy,
        xl: 'gênero máximo G', yl: 'segundos (escala log)', yfmt: v => fmt(v) + ' s' })
        + linha(linhaPrev, 's2', true) + pontos(pm, 's1', 'quad')
        + med.slice(1).map((m, i) => rotulo(pm[i + 1][0] + 2, pm[i + 1][1] + 30,
            `${fmt(Math.round(m.t))} s (prev. ${fmt(Math.round(prev(m.G)))})`, 't1', 'end', 11)).join('')
        + `  <line class="s2" x1="${R.x1 + 16}" x2="${R.x1 + 36}" y1="${R.y1 + 10}" y2="${R.y1 + 10}" stroke-width="2" stroke-dasharray="6 4"/>` + rotulo(R.x1 + 42, R.y1 + 14, 'previsto', 't1', 'start', 12)
        + `  <rect class="s1" x="${R.x1 + 21.5}" y="${R.y1 + 27.5}" width="9" height="9" rx="1.5"/>` + rotulo(R.x1 + 42, R.y1 + 36, 'medido', 't1', 'start', 12);
    },
  });
}
