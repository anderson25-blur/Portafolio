/**
 * Asistente virtual (guía de navegación) - MiPortafolio
 * Funciona sin backend/API externa: respuestas locales inteligentes.
 */
(() => {
  'use strict';

  const path = window.location.pathname;
  const inSub = /\/(semanas|unidades|videos)\//.test(path);
  const base = inSub ? '..' : '.';
  const ctx = (() => {
    const m = path.match(/^(.*)\/(semanas|unidades|videos)\/listar\.jsp$/);
    if (m) return m[1];
    const m2 = path.match(/^(.*)\/index\.jsp$/);
    if (m2) return m2[1];
    // root deployment
    if (/\/listar\.jsp$/.test(path)) return path.replace(/\/(semanas|unidades|videos)\/listar\.jsp$/, '');
    return '';
  })();

  const LINKS = {
    inicio: (ctx || base) + '/index.jsp',
    unidades: (ctx || base) + '/unidades/listar.jsp',
    enlaces: (ctx || base) + '/videos/listar.jsp',
    semana: (u) => (ctx || base) + '/semanas/listar.jsp?unidad=' + encodeURIComponent(u)
  };

  function el(tag, attrs = {}, children = []) {
    const n = document.createElement(tag);
    for (const [k, v] of Object.entries(attrs)) {
      if (k === 'class') n.className = v;
      else if (k === 'html') n.innerHTML = v;
      else if (k.startsWith('on') && typeof v === 'function') n.addEventListener(k.slice(2), v);
      else n.setAttribute(k, v);
    }
    for (const c of [].concat(children)) {
      if (c == null) continue;
      n.appendChild(typeof c === 'string' ? document.createTextNode(c) : c);
    }
    return n;
  }

  // UI
  const fab = el('button', { class: 'ai-fab', type: 'button', 'aria-label': 'Abrir asistente virtual', 'aria-expanded': 'false' });
  fab.innerHTML = '<span class="ai-fab-dot" aria-hidden="true"></span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M12 3l1.9 4.3L18 9l-4.1 1.7L12 15l-1.9-4.3L6 9l4.1-1.7L12 3z"/><path d="M19 14l.9 2.1 2.1.9-2.1.9L19 20l-.9-2.1L16 17l2.1-.9.9-2.1z"/><path d="M5 14l.9 2.1 2.1.9-2.1.9L5 20l-.9-2.1L2 17l2.1-.9.9-2.1z"/></svg>';

  const chat = el('section', { class: 'ai-chat', 'aria-label': 'Asistente virtual', role: 'dialog', 'aria-modal': 'false' });
  const head = el('div', { class: 'ai-chat-head' });
  const brand = el('div', { class: 'ai-chat-brand' }, [
    el('div', { class: 'ai-chat-avatar' }, ['AI']),
    el('div', {}, [
      el('p', { class: 'ai-chat-title' }, ['Asistente del Portafolio']),
      el('p', { class: 'ai-chat-sub' }, ['Te ayudo a encontrar trabajos, videos y semanas'])
    ])
  ]);
  const closeBtn = el('button', { class: 'ai-chat-close', type: 'button', 'aria-label': 'Cerrar asistente' }, ['×']);
  head.append(brand, closeBtn);

  const body = el('div', { class: 'ai-chat-body' });
  const suggestions = el('div', { class: 'ai-suggestions' });

  const foot = el('div', { class: 'ai-chat-foot' });
  const input = el('input', { class: 'ai-input', type: 'text', placeholder: 'Escribe tu pregunta...', 'aria-label': 'Escribe tu pregunta' });
  const send = el('button', { class: 'ai-send', type: 'button', 'aria-label': 'Enviar' });
  send.innerHTML = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M22 2 11 13"/><path d="M22 2 15 22l-4-9-9-4 20-7z"/></svg>';
  foot.append(input, send);

  chat.append(head, body, suggestions, foot);
  document.body.append(fab, chat);

  function addMsg(text, who) {
    const msg = el('div', { class: 'ai-msg ' + (who === 'user' ? 'ai-msg-user' : 'ai-msg-bot') });
    const p = el('p');
    // simple formatting: **bold** and newlines
    const safe = String(text)
      .replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;')
      .replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>')
      .replace(/\n/g, '<br>');
    p.innerHTML = safe;
    msg.appendChild(p);
    body.appendChild(msg);
    body.scrollTop = body.scrollHeight;
  }

  function setSuggestions(items) {
    suggestions.innerHTML = '';
    items.forEach(t => {
      const b = el('button', { class: 'ai-suggest', type: 'button' }, [t]);
      b.addEventListener('click', () => { input.value = t; handleSend(); });
      suggestions.appendChild(b);
    });
  }

  function normalize(s) {
    return String(s || '').toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '');
  }

  function detectWeek(text) {
    const m = normalize(text).match(/semana\s*(\d{1,2})/);
    if (!m) return null;
    const n = Number(m[1]);
    return (n >= 1 && n <= 16) ? n : null;
  }
  function detectUnit(text) {
    const m = normalize(text).match(/unidad\s*(\d)/);
    if (!m) return null;
    const n = Number(m[1]);
    return (n >= 1 && n <= 4) ? n : null;
  }

  function answer(raw) {
    const t = normalize(raw);
    const week = detectWeek(raw);
    const unit = detectUnit(raw);

    if (!t.trim()) return null;

    if (t.includes('hola') || t.includes('buen') || t.includes('hey')) {
      return {
        text: '¡Hola! Soy el asistente del portafolio de Anderson Mayta. Puedo ayudarte a encontrar unidades, semanas, trabajos, infografías y enlaces/videos.',
        chips: ['Ver unidades', 'Ver enlaces y videos', '¿Dónde están los trabajos?', 'Ayuda']
      };
    }

    if (week) {
      const u = Math.ceil(week / 4);
      return {
        text: `La **Semana ${week}** pertenece a la **Unidad ${u}**.\n\nPuedes verla aquí: ${LINKS.semana(u)}\n\nDentro encontrarás los trabajos (PDF), infografías y enlaces/videos de esa semana.`,
        chips: [`Abrir Unidad ${u}`, 'Ver enlaces y videos', 'Ver unidades']
      };
    }

    if (unit) {
      return {
        text: `La **Unidad ${unit}** contiene las semanas ${((unit-1)*4)+1} a ${((unit-1)*4)+4}.\n\nÁbrela aquí: ${LINKS.semana(unit)}`,
        chips: ['Unidad 1', 'Unidad 2', 'Unidad 3', 'Unidad 4']
      };
    }

    if (t.includes('video') || t.includes('enlace') || t.includes('link') || t.includes('repositorio') || t.includes('github')) {
      return {
        text: `Puedes ver todos los enlaces y videos en la sección **Enlaces y videos**:\n${LINKS.enlaces}\n\nTambién aparecen dentro de cada semana (sección "Enlaces del proyecto"). Si eres admin, puedes agregarlos desde la semana correspondiente y se verán en cualquier dispositivo.`,
        chips: ['Ver enlaces y videos', 'Ver unidades', '¿Cómo subo un enlace?']
      };
    }

    if (t.includes('trabajo') || t.includes('pdf') || t.includes('tarea') || t.includes('infografia') || t.includes('imagen')) {
      return {
        text: `Los **trabajos (PDF)** e **infografías** están dentro de cada semana.\n\nRuta: Unidades → elige una unidad → abre la semana.\nEmpieza aquí: ${LINKS.unidades}`,
        chips: ['Ver unidades', 'Unidad 1', 'Ver enlaces y videos']
      };
    }

    if (t.includes('unidad') || t.includes('unidades') || t.includes('curso') || t.includes('semana')) {
      return {
        text: `El portafolio está organizado en **4 unidades** y **16 semanas**.\n\nEntra a unidades aquí: ${LINKS.unidades}\nLuego selecciona una semana para ver su contenido.`,
        chips: ['Ver unidades', 'Unidad 1', 'Unidad 2', 'Unidad 3']
      };
    }

    if (t.includes('subir') || t.includes('cargar') || t.includes('admin') || t.includes('login') || t.includes('iniciar sesion')) {
      return {
        text: `Para subir contenido:\n1. Inicia sesión como administrador (ícono de usuario).\n2. Entra a la unidad/semana.\n3. Usa "Subir PDF" (trabajos) o "Subir" en infografías.\n4. Para enlaces/videos, completa el formulario "Enlaces del proyecto" en la semana.\n\nLos enlaces guardados se muestran en móvil y en la página "Enlaces y videos".`,
        chips: ['Ver enlaces y videos', 'Ver unidades', 'Ayuda']
      };
    }

    if (t.includes('ayuda') || t.includes('que puedes') || t.includes('como uso') || t.includes('donde')) {
      return {
        text: `Puedo guiarte rápido:\n• **Unidades/Semanas:** ver el contenido del curso\n• **Trabajos:** PDFs por semana\n• **Infografías:** imágenes por semana\n• **Enlaces y videos:** recursos externos\n\nPrueba escribiendo: "semana 15", "unidad 2" o "enlaces".`,
        chips: ['Ver unidades', 'Ver enlaces y videos', 'Semana 15', 'Unidad 1']
      };
    }

    if (t.includes('contact') || t.includes('autor') || t.includes('anderson') || t.includes('sobre')) {
      return {
        text: `Este portafolio fue desarrollado por **Anderson Mayta** (Ingeniería de Sistemas - UPLA) para el curso de Arquitectura de Software.\n\nPuedes ver más en la sección "Sobre mí" del inicio: ${LINKS.inicio}#sobre-mi`,
        chips: ['Ir al inicio', 'Ver unidades', 'Ver enlaces y videos']
      };
    }

    return {
      text: `Puedo ayudarte a navegar el portafolio. Prueba con:\n• "Ver unidades"\n• "Semana 15"\n• "¿Dónde están los enlaces y videos?"\n• "¿Cómo subo un trabajo?"`,
      chips: ['Ver unidades', 'Ver enlaces y videos', 'Semana 1', 'Ayuda']
    };
  }

  function handleActionChip(label) {
    const t = normalize(label);
    if (t === 'ver unidades') { window.location.href = LINKS.unidades; return true; }
    if (t === 'ver enlaces y videos') { window.location.href = LINKS.enlaces; return true; }
    if (t === 'ir al inicio') { window.location.href = LINKS.inicio; return true; }
    const u = detectUnit(label);
    if (t.startsWith('abrir unidad') && u) { window.location.href = LINKS.semana(u); return true; }
    if (u && t === `unidad ${u}`) { window.location.href = LINKS.semana(u); return true; }
    return false;
  }

  function handleSend() {
    const val = input.value.trim();
    if (!val) return;
    addMsg(val, 'user');
    input.value = '';

    // direct navigation for some chips
    if (handleActionChip(val)) return;

    const r = answer(val);
    if (r) {
      window.setTimeout(() => {
        addMsg(r.text, 'bot');
        setSuggestions(r.chips || []);
      }, 180);
    }
  }

  function openChat(open) {
    const isOpen = open !== undefined ? !!open : !chat.classList.contains('is-open');
    chat.classList.toggle('is-open', isOpen);
    fab.setAttribute('aria-expanded', String(isOpen));
    if (isOpen) {
      input.focus({ preventScroll: true });
      if (!body.dataset.ready) {
        addMsg('Hola, soy tu asistente virtual. ¿Qué deseas encontrar?\nPuedo llevarte a unidades, semanas, trabajos, infografías o enlaces/videos.', 'bot');
        setSuggestions(['Ver unidades', 'Ver enlaces y videos', 'Semana 15', '¿Cómo subo un enlace?']);
        body.dataset.ready = '1';
      }
    }
  }

  fab.addEventListener('click', () => openChat());
  closeBtn.addEventListener('click', () => openChat(false));
  send.addEventListener('click', handleSend);
  input.addEventListener('keydown', (e) => {
    if (e.key === 'Enter') { e.preventDefault(); handleSend(); }
    if (e.key === 'Escape') openChat(false);
  });
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && chat.classList.contains('is-open')) openChat(false);
  });
})();
