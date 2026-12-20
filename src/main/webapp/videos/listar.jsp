<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="theme-color" content="#070b09">
  <title>Enlaces y Videos | Arquitectura de Software</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Rajdhani:wght@500;600;700&family=Space+Grotesk:wght@400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="../css/style.css?v=10">
<style>
    body.links-page {
      min-height: 100vh;
      background: #070b09;
      color: #eaf2ea;
      font-family: 'Space Grotesk', sans-serif;
    }
    .lp-wrap { width: min(1180px, calc(100% - 40px)); margin: 0 auto; padding: 28px 0 72px; }
    .lp-top { display:flex; align-items:center; justify-content:space-between; gap:16px; padding: 10px 0 22px; border-bottom:1px solid rgba(166,255,0,.18); margin-bottom: 28px; flex-wrap:wrap; }
    .lp-brand { display:flex; align-items:center; gap:10px; font-family:'Rajdhani',sans-serif; font-weight:700; font-size:18px; color:#eaf2ea; text-decoration:none; }
    .lp-brand-mark { width:32px; height:32px; display:grid; place-items:center; background:#a6ff00; color:#070b09; font-weight:900; border-radius:8px 2px 8px 2px; }
    .lp-back { display:inline-flex; align-items:center; gap:8px; padding:10px 16px; border:1px solid rgba(166,255,0,.35); color:#c8ff52; text-decoration:none; font-size:12px; font-weight:700; letter-spacing:.08em; text-transform:uppercase; border-radius:6px; background:rgba(166,255,0,.06); }
    .lp-back:hover { background:#a6ff00; color:#070b09; }
    .lp-hero { padding: 28px 0 18px; }
    .lp-eyebrow { display:inline-flex; align-items:center; gap:10px; color:#a6ff00; font-size:11px; font-weight:800; letter-spacing:.22em; text-transform:uppercase; margin-bottom:14px; }
    .lp-eyebrow::before { content:""; width:28px; height:2px; background:#a6ff00; box-shadow:0 0 10px #a6ff00; }
    .lp-hero h1 { font-family:'Rajdhani',sans-serif; font-size: clamp(38px, 7vw, 78px); line-height:.92; font-weight:700; text-transform:uppercase; letter-spacing:-.02em; margin:0 0 14px; }
    .lp-hero h1 span { color:#a6ff00; }
    .lp-hero p { color:#aebbb2; max-width:720px; font-size:15px; line-height:1.75; margin:0; }
    .lp-stats { display:flex; gap:12px; flex-wrap:wrap; margin-top:22px; }
    .lp-stat { padding:10px 14px; border:1px solid rgba(255,255,255,.1); background:rgba(255,255,255,.03); border-radius:10px; min-width:120px; }
    .lp-stat-num { display:block; font-family:'Rajdhani',sans-serif; font-size:28px; font-weight:700; color:#a6ff00; line-height:1; }
    .lp-stat-label { font-size:11px; color:#93a098; letter-spacing:.08em; text-transform:uppercase; margin-top:4px; display:block; }

    .lp-toolbar { display:flex; align-items:flex-end; justify-content:space-between; gap:16px; margin: 28px 0 18px; flex-wrap:wrap; }
    .lp-filters { display:flex; gap:10px; flex-wrap:wrap; align-items:flex-end; }
    .lp-filter label { display:block; font-size:10px; font-weight:800; letter-spacing:.12em; color:#8fa094; text-transform:uppercase; margin-bottom:6px; }
    .lp-filter select, .lp-filter input {
      background:#0f1511; color:#eaf2ea; border:1px solid rgba(166,255,0,.25); padding:11px 12px;
      font-family:inherit; font-size:14px; border-radius:8px; min-width:160px; outline:none;
    }
    .lp-filter input { min-width:240px; }
    .lp-filter select:focus, .lp-filter input:focus { border-color:#a6ff00; box-shadow:0 0 0 3px rgba(166,255,0,.12); }
    .lp-count { color:#9aa89d; font-size:13px; padding-bottom:10px; }

    .lp-grid { display:grid; grid-template-columns: 1fr; gap:18px; }
    .lp-week-group {
      background: linear-gradient(160deg, rgba(22,32,24,.96), rgba(10,14,11,.96));
      border:1px solid rgba(175,220,183,.14);
      border-radius:18px; padding:22px; position:relative; overflow:hidden;
    }
    .lp-week-group::before { content:""; position:absolute; top:0; left:0; width:100%; height:3px; background:linear-gradient(90deg,#a6ff00,#22e0ff,transparent); opacity:.9; }
    .lp-week-group-head { display:flex; align-items:flex-start; justify-content:space-between; gap:16px; margin-bottom:18px; flex-wrap:wrap; }
    .lp-badge { display:inline-flex; align-items:center; gap:6px; padding:5px 10px; border-radius:999px; background:rgba(166,255,0,.1); border:1px solid rgba(166,255,0,.28); color:#c8ff52; font-size:10px; font-weight:800; letter-spacing:.08em; text-transform:uppercase; margin-bottom:10px; }
    .lp-week-title { font-family:'Rajdhani',sans-serif; font-size:34px; line-height:1; margin:0; color:#f3f8f1; text-transform:uppercase; }
    .lp-week-sub { margin:8px 0 0; color:#9aa89d; font-size:13px; }
    .lp-week-links { display:grid; gap:12px; }
    .lp-link-item {
      display:flex; align-items:flex-start; justify-content:space-between; gap:16px;
      padding:16px; border:1px solid rgba(255,255,255,.08); border-radius:14px; background:rgba(255,255,255,.03);
    }
    .lp-link-item-main { min-width:0; flex:1; }
    .lp-link-title { margin:0 0 6px; font-size:16px; font-weight:700; color:#f2f7f1; word-break:break-word; }
    .lp-desc { color:#9aa89d; font-size:13px; line-height:1.65; margin:0 0 10px; word-break:break-word; }
    .lp-url { display:block; color:#7fdfff; font-size:12px; line-height:1.6; word-break:break-all; margin:0; text-decoration:none; }
    .lp-url:hover { text-decoration:underline; color:#b8f1ff; }
    .lp-actions { display:flex; gap:10px; flex-wrap:wrap; align-items:flex-start; }
    .lp-btn {
      display:inline-flex; align-items:center; justify-content:center; gap:8px;
      padding:12px 16px; border-radius:10px; font-family:'Rajdhani',sans-serif;
      font-size:15px; font-weight:700; letter-spacing:.03em; text-decoration:none; cursor:pointer; border:1px solid transparent;
      transition:.2s ease; min-width:140px; white-space:nowrap;
    }
    .lp-btn-primary { background: linear-gradient(100deg, #a6ff00, #d4ff5c); color:#0a0f0c; box-shadow:0 8px 24px rgba(166,255,0,.18); }
    .lp-btn-primary:hover { transform:translateY(-2px); filter:brightness(1.05); box-shadow:0 10px 28px rgba(166,255,0,.28); }
    .lp-btn-ghost { background:rgba(255,255,255,.04); color:#dce8dc; border-color:rgba(255,255,255,.16); }
    .lp-btn-ghost:hover { border-color:#22e0ff; color:#22e0ff; }
    .lp-empty, .lp-loading {
      grid-column: 1 / -1; padding: 34px 24px; text-align:center; border:1px dashed rgba(166,255,0,.28);
      border-radius:16px; background:rgba(255,255,255,.02); color:#aebbb2;
    }
    .lp-empty h3, .lp-loading h3 { font-family:'Rajdhani',sans-serif; font-size:28px; color:#eaf2ea; margin:0 0 8px; }
    .lp-empty p, .lp-loading p { margin:0; font-size:14px; line-height:1.7; }
    .lp-skeleton { height: 220px; border-radius:16px; background: linear-gradient(90deg, rgba(255,255,255,.03), rgba(166,255,0,.06), rgba(255,255,255,.03)); background-size:200% 100%; animation: lpShimmer 1.4s infinite; border:1px solid rgba(255,255,255,.06); }
    @keyframes lpShimmer { 0%{background-position:200% 0} 100%{background-position:-200% 0} }

    @media (max-width: 980px) { .lp-link-item { flex-direction:column; } .lp-actions { width:100%; } }
    @media (max-width: 640px) {
      .lp-wrap { width: min(1180px, calc(100% - 28px)); padding-top:18px; }
      .lp-filter, .lp-filter select, .lp-filter input { width:100%; min-width:0; }
      .lp-filters { width:100%; flex-direction:column; align-items:stretch; }
      .lp-actions { flex-direction:column; width:100%; }
      .lp-btn { width:100%; }
      .lp-hero h1 { font-size: 48px; }
      .lp-top { margin-bottom: 18px; }
      .lp-week-title { font-size: 30px; }
      .lp-week-group { padding: 16px; }
    }
  </style>
  <link rel="stylesheet" href="../css/modern.css?v=1">
</head>
<body class="links-page">
  <div class="lp-wrap">
    <div class="lp-top">
      <a class="lp-brand" href="../index.jsp">
        <span class="lp-brand-mark">A</span>
        <span>Arquitectura <span style="color:#8f9c93">de Software</span></span>
      </a>
      <a class="lp-back" href="javascript:history.length>1?history.back():window.location.href='../index.jsp'">&#8592; Volver</a>
    </div>

    <header class="lp-hero">
      <p class="lp-eyebrow">Recursos del curso</p>
      <h1>Enlaces <span>& Videos</span></h1>
      <p>Aquí encontrarás todos los enlaces, videos y recursos externos agregados en cada semana del portafolio. Toca "Abrir enlace" para ver el contenido en una nueva pestaña.</p>
      <div class="lp-stats">
        <div class="lp-stat"><span class="lp-stat-num" id="statTotal">0</span><span class="lp-stat-label">Enlaces totales</span></div>
        <div class="lp-stat"><span class="lp-stat-num" id="statWeeks">0</span><span class="lp-stat-label">Semanas con enlaces</span></div>
        <div class="lp-stat"><span class="lp-stat-num" id="statUnits">0</span><span class="lp-stat-label">Unidades</span></div>
      </div>
    </header>

    <div class="lp-toolbar">
      <div class="lp-filters">
        <div class="lp-filter">
          <label for="fUnidad">Unidad</label>
          <select id="fUnidad">
            <option value="todas">Todas las unidades</option>
            <option value="1">Unidad 1</option>
            <option value="2">Unidad 2</option>
            <option value="3">Unidad 3</option>
            <option value="4">Unidad 4</option>
          </select>
        </div>
        <div class="lp-filter">
          <label for="fSemana">Semana</label>
          <select id="fSemana">
            <option value="todas">Todas las semanas</option>
          </select>
        </div>
        <div class="lp-filter">
          <label for="fBuscar">Buscar</label>
          <input id="fBuscar" type="search" placeholder="Título, URL o descripción..." autocomplete="off">
        </div>
      </div>
      <div class="lp-count" id="lpCount">Cargando...</div>
    </div>

    <div class="lp-grid" id="lpGrid" aria-live="polite">
      <div class="lp-skeleton"></div>
      <div class="lp-skeleton"></div>
      <div class="lp-skeleton"></div>
    </div>
  </div>

  <script>
  (() => {
    const CTX = (() => {
      const path = window.location.pathname;
      const m = path.match(/^(.*)\/videos\/listar\.jsp$/);
      if (m) return m[1];
      const parts = path.split('/').filter(Boolean);
      if (parts.length >= 2) return '/' + parts.slice(0, parts.length - 2).join('/');
      return '';
    })();
    const API = CTX + '/api/enlaces';

    const grid = document.getElementById('lpGrid');
    const fUnidad = document.getElementById('fUnidad');
    const fSemana = document.getElementById('fSemana');
    const fBuscar = document.getElementById('fBuscar');
    const lpCount = document.getElementById('lpCount');
    const statTotal = document.getElementById('statTotal');
    const statWeeks = document.getElementById('statWeeks');
    const statUnits = document.getElementById('statUnits');

    let all = [];

    function weekLabel(u, s) {
      return 'Unidad ' + u + ' · Semana ' + String(s).padStart(2,'0');
    }

    function safeUrl(url) {
      try {
        const u = new URL(url);
        if (u.protocol === 'http:' || u.protocol === 'https:') return u.href;
      } catch (e) {}
      return '#';
    }

    function escapeHtml(str) {
      return String(str || '')
        .replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;')
        .replace(/"/g,'&quot;').replace(/'/g,'&#39;');
    }

    function populateSemanaFilter() {
      const u = fUnidad.value;
      const prev = fSemana.value;
      fSemana.innerHTML = '<option value="todas">Todas las semanas</option>';
      let start = 1, end = 16;
      if (u !== 'todas') { start = (Number(u) - 1) * 4 + 1; end = start + 3; }
      for (let s = start; s <= end; s++) {
        const opt = document.createElement('option');
        opt.value = String(s);
        opt.textContent = 'Semana ' + String(s).padStart(2,'0');
        fSemana.appendChild(opt);
      }
      if ([...fSemana.options].some(o => o.value === prev)) fSemana.value = prev;
    }

    function render() {
      const u = fUnidad.value;
      const sem = fSemana.value;
      const q = (fBuscar.value || '').trim().toLowerCase();

      const filtered = all.filter(item => {
        if (u !== 'todas' && String(item.unidad) !== u) return false;
        if (sem !== 'todas' && String(item.semana) !== sem) return false;
        if (q) {
          const hay = ((item.titulo||'') + ' ' + (item.url||'') + ' ' + (item.descripcion||'')).toLowerCase();
          if (!hay.includes(q)) return false;
        }
        return true;
      });

      lpCount.textContent = filtered.length + (filtered.length === 1 ? ' enlace' : ' enlaces');

      if (filtered.length === 0) {
        grid.innerHTML = '<div class="lp-empty"><h3>No hay enlaces para mostrar</h3><p>' +
          (all.length === 0
            ? 'Aún no se han registrado enlaces. Cuando el administrador agregue enlaces o videos en una semana, aparecerán aquí automáticamente.'
            : 'No hay resultados con los filtros actuales. Prueba cambiando la unidad, la semana o la búsqueda.') +
          '</p></div>';
        return;
      }

      // Agrupar por unidad+semana para mostrar "Semana X" con sus enlaces debajo
      const groups = [];
      const map = new Map();
      filtered.forEach(item => {
        const key = item.unidad + '-' + item.semana;
        if (!map.has(key)) {
          const g = { unidad: item.unidad, semana: item.semana, items: [] };
          map.set(key, g);
          groups.push(g);
        }
        map.get(key).items.push(item);
      });

      grid.innerHTML = groups.map(g => {
        const itemsHtml = g.items.map(item => {
          const url = safeUrl(item.url);
          const titulo = escapeHtml(item.titulo || 'Enlace sin título');
          const desc = item.descripcion ? '<p class="lp-desc">' + escapeHtml(item.descripcion) + '</p>' : '';
          const urlText = escapeHtml(item.url || '');
          return '<div class="lp-link-item">' +
            '<div class="lp-link-item-main">' +
              '<h4 class="lp-link-title">' + titulo + '</h4>' +
              desc +
              '<a class="lp-url" href="' + url + '" target="_blank" rel="noopener noreferrer" title="' + urlText + '">' + urlText + '</a>' +
            '</div>' +
            '<div class="lp-actions">' +
              '<a class="lp-btn lp-btn-primary" href="' + url + '" target="_blank" rel="noopener noreferrer">Abrir enlace</a>' +
            '</div>' +
          '</div>';
        }).join('');

        return '<section class="lp-week-group">' +
          '<div class="lp-week-group-head">' +
            '<div>' +
              '<span class="lp-badge">Unidad ' + escapeHtml(g.unidad) + '</span>' +
              '<h3 class="lp-week-title">Semana ' + String(g.semana).padStart(2,'0') + '</h3>' +
              '<p class="lp-week-sub">' + g.items.length + (g.items.length === 1 ? ' enlace/video' : ' enlaces/videos') + ' en esta semana</p>' +
            '</div>' +
            '<a class="lp-btn lp-btn-ghost" href="../semanas/listar.jsp?unidad=' + encodeURIComponent(g.unidad) + '#semana-' + encodeURIComponent(g.semana) + '">Ver semana</a>' +
          '</div>' +
          '<div class="lp-week-links">' + itemsHtml + '</div>' +
        '</section>';
      }).join('');
    }

    function updateStats() {
      statTotal.textContent = String(all.length);
      const weeks = new Set(all.map(x => x.unidad + '-' + x.semana));
      const units = new Set(all.map(x => x.unidad));
      statWeeks.textContent = String(weeks.size);
      statUnits.textContent = String(units.size);
    }

    async function load() {
      try {
        const res = await fetch(API, { headers: { 'Accept': 'application/json' } });
        const data = await res.json();
        if (res.ok && data && data.ok && Array.isArray(data.enlaces)) {
          all = data.enlaces;
        } else {
          all = [];
          console.warn('No se pudieron cargar enlaces:', data && data.error);
        }
      } catch (e) {
        console.warn('Error cargando enlaces:', e);
        all = [];
        grid.innerHTML = '<div class="lp-empty"><h3>No se pudieron cargar los enlaces</h3><p>Verifica que la web esté desplegada con la última versión de GitHub y que exista la tabla <b>enlace</b> en Supabase. (Detalle: ' + escapeHtml(String(e && e.message ? e.message : e)) + ')</p></div>';
        lpCount.textContent = 'Error al cargar';
        return;
      }
      if (!Array.isArray(all)) all = [];
      updateStats();
      render();
    }

    fUnidad.addEventListener('change', () => { populateSemanaFilter(); render(); });
    fSemana.addEventListener('change', render);
    fBuscar.addEventListener('input', render);

    populateSemanaFilter();
    load();
  })();
  </script>
  <script src="../js/assistant.js?v=1" defer></script>
</body>
</html>

