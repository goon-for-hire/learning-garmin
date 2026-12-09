{
  const page = document.body.dataset.page || 'page';
  const store = {
    get(k, d) { try { const v = localStorage.getItem('ciq:v1:' + k); return v ? JSON.parse(v) : d; } catch (e) { return d; } },
    set(k, v) { try { localStorage.setItem('ciq:v1:' + k, JSON.stringify(v)); } catch (e) { /* storage unavailable */ } }
  };

  // Copy buttons on every code block.
  document.addEventListener('click', async (ev) => {
    const btn = ev.target.closest('.copy');
    if (!btn) return;
    const code = btn.closest('.code').querySelector('pre');
    const text = code.innerText.replace(/\n$/, '');
    try {
      await navigator.clipboard.writeText(text);
      btn.textContent = 'Copied';
    } catch (e) {
      const r = document.createRange();
      r.selectNodeContents(code);
      const s = window.getSelection();
      s.removeAllRanges();
      s.addRange(r);
      btn.textContent = 'Press Ctrl+C';
    }
    btn.classList.add('ok');
    clearTimeout(btn._t);
    btn._t = setTimeout(() => { btn.textContent = 'Copy'; btn.classList.remove('ok'); }, 1600);
  });

  // Collapsible sections, remembered per page.
  const closed = new Set(store.get('folds:' + page, []));
  const secs = [...document.querySelectorAll('.sec')];
  const setSec = (sec, open) => {
    sec.classList.toggle('closed', !open);
    const b = sec.querySelector(':scope>.head .fold');
    if (b) b.setAttribute('aria-expanded', String(open));
    if (open) closed.delete(sec.id); else closed.add(sec.id);
  };
  secs.forEach((s) => { if (closed.has(s.id)) setSec(s, false); });
  const saveFolds = () => store.set('folds:' + page, [...closed]);
  document.addEventListener('click', (ev) => {
    const b = ev.target.closest('.fold');
    if (!b) return;
    const sec = b.closest('.sec');
    setSec(sec, sec.classList.contains('closed'));
    saveFolds();
  });
  const all = (open) => {
    secs.forEach((s) => setSec(s, open));
    document.querySelectorAll('.doc details.fold-box').forEach((d) => { d.open = open; });
    saveFolds();
  };
  document.getElementById('expand-all')?.addEventListener('click', () => all(true));
  document.getElementById('collapse-all')?.addEventListener('click', () => all(false));

  // Jumping to a heading opens whatever hides it.
  const reveal = (id) => {
    if (!id) return;
    let el = document.getElementById(decodeURIComponent(id));
    if (!el) return;
    for (let p = el; p; p = p.parentElement) {
      if (p.classList?.contains('sec') && p.classList.contains('closed')) setSec(p, true);
      if (p.tagName === 'DETAILS') p.open = true;
    }
    saveFolds();
    el.scrollIntoView({ block: 'start' });
  };
  window.addEventListener('hashchange', () => reveal(location.hash.slice(1)));
  if (location.hash) requestAnimationFrame(() => reveal(location.hash.slice(1)));

  // Checklists, remembered per page, feeding the route map.
  const ticks = store.get('checks:' + page, {});
  const boxes = [...document.querySelectorAll('li.task input')];
  const paint = () => {
    const tally = {};
    boxes.forEach((b) => {
      const step = b.closest('li.task').dataset.step;
      tally[step] = tally[step] || [0, 0];
      tally[step][1] += 1;
      if (b.checked) tally[step][0] += 1;
    });
    document.querySelectorAll('.stop[data-step]').forEach((s) => {
      const t = tally[s.dataset.step];
      const f = t ? t[0] / t[1] : 0;
      s.classList.toggle('done', f === 1);
      s.classList.toggle('part', f > 0 && f < 1);
      s.style.setProperty('--p', Math.round(f * 100) + '%');
      if (t) s.title = s.dataset.name + ': ' + t[0] + ' of ' + t[1] + ' checks done';
    });
  };
  boxes.forEach((b, i) => {
    b.disabled = false;
    b.checked = !!ticks[i];
    b.closest('li.task').classList.toggle('ticked', b.checked);
    b.addEventListener('change', () => {
      if (b.checked) ticks[i] = 1; else delete ticks[i];
      b.closest('li.task').classList.toggle('ticked', b.checked);
      store.set('checks:' + page, ticks);
      paint();
    });
  });
  paint();

  // Contents: open on wide screens, filter, and follow the reading position.
  const toc = document.querySelector('.toc details');
  const wide = window.matchMedia('(min-width:1000px)');
  const fit = () => { if (toc && wide.matches) toc.open = true; };
  fit();
  wide.addEventListener?.('change', fit);
  const links = new Map([...document.querySelectorAll('.toc a[href^="#"]')].map((a) => [a.getAttribute('href').slice(1), a]));
  const groups = [...document.querySelectorAll('.toc li.grp')];
  const filter = document.getElementById('toc-filter');
  let current = null;
  const shutOthers = () => {
    if (filter && filter.value.trim()) return;
    groups.forEach((g) => g.classList.toggle('shut', !g.contains(current)));
  };
  filter?.addEventListener('input', () => {
    const q = filter.value.trim().toLowerCase();
    document.querySelectorAll('.toc li').forEach((li) => {
      const hit = !q || li.textContent.toLowerCase().includes(q);
      li.hidden = !hit;
      if (li.classList.contains('grp')) li.classList.toggle('shut', !q && !li.contains(current));
    });
    if (!q) shutOthers();
  });
  document.querySelector('.toc')?.addEventListener('click', (ev) => {
    if (ev.target.closest('a') && toc && !wide.matches) toc.open = false;
  });
  const heads = [...document.querySelectorAll('.doc h2[id], .doc h3[id]')];
  const seen = new Map();
  const io = new IntersectionObserver((entries) => {
    entries.forEach((e) => seen.set(e.target, e.isIntersecting));
    const top = heads.find((h) => seen.get(h)) || null;
    if (!top) return;
    const a = links.get(top.id);
    if (!a || a === current) return;
    current?.classList.remove('on');
    current = a;
    a.classList.add('on');
    shutOthers();
  }, { rootMargin: '-70px 0px -65% 0px' });
  heads.forEach((h) => io.observe(h));
  shutOthers();

  // Formulas.
  if (window.katex) {
    document.querySelectorAll('.math[data-tex]').forEach((m) => {
      try { window.katex.render(m.dataset.tex, m, { displayMode: true, throwOnError: false }); } catch (e) { /* keep the TeX */ }
    });
  }
}
