// Gráficos simples sin librerías: líneas en SVG y barras en HTML.
const fmt = (n, d = 0) => n == null ? '' : Number(n).toLocaleString('es-AR', {minimumFractionDigits: d, maximumFractionDigits: d});
const esc = s => String(s).replace(/[&<>"']/g, c => ({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));

// series: [{nombre, puntos:[{x,y}], color, grosor}]
function graficoLineas(svg, obtenerSeries, opc = {}) {
  const NS = 'http://www.w3.org/2000/svg';
  function dibujar() {
    const series = obtenerSeries();
    const W = svg.clientWidth || 600, H = svg.clientHeight || 320;
    const m = {t: 14, r: 92, b: 28, l: 44};
    svg.setAttribute('viewBox', `0 0 ${W} ${H}`);
    svg.innerHTML = '';
    const pts = series.flatMap(s => s.puntos);
    if (!pts.length) { svg.innerHTML = `<text x="10" y="24">Elegí al menos un país</text>`; return; }
    const xs = pts.map(p => p.x), ys = pts.map(p => p.y);
    const x0 = Math.min(...xs), x1 = Math.max(...xs), y1 = Math.max(...ys) * 1.08;
    const X = v => m.l + (x1 === x0 ? 0 : (v - x0) / (x1 - x0)) * (W - m.l - m.r);
    const Y = v => H - m.b - (v / y1) * (H - m.t - m.b);
    let h = '';
    const pasos = 4;
    for (let i = 0; i <= pasos; i++) {
      const v = y1 * i / pasos;
      h += `<line class="eje" x1="${m.l}" x2="${W - m.r}" y1="${Y(v)}" y2="${Y(v)}"/><text x="${m.l - 6}" y="${Y(v) + 4}" text-anchor="end">${fmt(v)}</text>`;
    }
    const saltoX = Math.max(1, Math.ceil((x1 - x0) / Math.max(2, Math.floor((W - m.l - m.r) / 70))));
    for (let v = x0; v <= x1; v += saltoX) h += `<text x="${X(v)}" y="${H - 8}" text-anchor="middle">${v}</text>`;
    const etiquetas = [];
    for (const s of series) {
      if (!s.puntos.length) continue;
      const d = s.puntos.map((p, i) => `${i ? 'L' : 'M'}${X(p.x).toFixed(1)},${Y(p.y).toFixed(1)}`).join('');
      h += `<path d="${d}" fill="none" stroke="${s.color}" stroke-width="${s.grosor || 2}" stroke-linejoin="round"><title>${esc(s.nombre)}</title></path>`;
      const u = s.puntos[s.puntos.length - 1];
      etiquetas.push({y: Y(u.y), x: X(u.x), nombre: s.nombre, color: s.color});
    }
    etiquetas.sort((a, b) => a.y - b.y);
    for (let i = 1; i < etiquetas.length; i++) if (etiquetas[i].y - etiquetas[i - 1].y < 14) etiquetas[i].y = etiquetas[i - 1].y + 14;
    for (const e of etiquetas) h += `<text x="${e.x + 6}" y="${e.y + 4}" style="fill:${e.color === 'var(--gris)' ? 'var(--sub)' : 'var(--ink)'}">${esc(e.nombre)}</text>`;
    if (opc.marcas) for (const mk of opc.marcas) {
      if (mk.x < x0 || mk.x > x1) continue;
      h += `<circle cx="${X(mk.x)}" cy="${Y(mk.y)}" r="5" fill="var(--bg)" stroke="var(--ink)" stroke-width="2"/><text x="${X(mk.x)}" y="${Y(mk.y) + 20}" text-anchor="middle" style="fill:var(--ink)">${esc(mk.texto)}</text>`;
    }
    svg.innerHTML = h;
  }
  const ro = new ResizeObserver(dibujar);
  ro.observe(svg);
  return dibujar;
}

// items: [{etiqueta, valor, destacado}]
function graficoBarras(cont, items, f = v => fmt(v)) {
  const max = Math.max(...items.map(i => i.valor), 0) || 1;
  cont.innerHTML = items.map(i =>
    `<div class="bar${i.destacado ? ' d' : ''}"><span>${esc(i.etiqueta)}</span><i style="width:${(100 * i.valor / max).toFixed(1)}%"></i><em>${esc(f(i.valor))}</em></div>`
  ).join('');
}

// Muestra el archivo SQL del proyecto dentro de la página.
function mostrarSQL(pre) {
  fetch('consultas.sql').then(r => r.ok ? r.text() : Promise.reject()).then(t => { pre.textContent = t; })
    .catch(() => { pre.textContent = 'No se pudo cargar el archivo. Está en consultas.sql, en esta misma carpeta del repositorio.'; });
}
