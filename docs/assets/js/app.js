/* 算法助手官网交互：语言 / 主题切换、滑动出现、代码高亮、复制、截图灯箱 */
(function () {
  'use strict';

  var LANG_KEY = 'aa-site-lang';
  var THEME_KEY = 'aa-site-theme';
  var I18N = window.AA_I18N || { languages: [], messages: {} };
  var CODES = window.QUICK_SORT_CODES || {};
  var CODE_FILE_NAMES = {
    cpp: 'quick_sort.cpp',
    python: 'quick_sort.py',
    java: 'QuickSort.java',
    javascript: 'quick_sort.js',
    go: 'quick_sort.go',
    php: 'quick_sort.php',
    typescript: 'quick_sort.ts',
    ruby: 'quick_sort.rb',
    rust: 'quick_sort.rs',
    kotlin: 'quick_sort.kt',
    swift: 'quick_sort.swift',
  };

  var root = document.documentElement;
  root.classList.add('js');

  var languages = I18N.languages || [];
  function findLanguage(code) {
    for (var i = 0; i < languages.length; i++) {
      if (languages[i].code === code) return languages[i];
    }
    return languages[0] || { code: 'zh-Hans', short: '简中', tag: 'zh-CN' };
  }

  var currentLang = findLanguage(root.dataset.lang || 'zh-Hans').code;
  var currentTheme = root.dataset.theme === 'light' ? 'light' : 'dark';
  var currentCodeLang = 'python';
  var copyTimer = null;
  var activeShot = null;
  var lastFocus = null;

  function t(key) {
    var dict = (I18N.messages && I18N.messages[currentLang]) || {};
    var fallback = (I18N.messages && I18N.messages['zh-Hans']) || {};
    return dict[key] != null ? dict[key] : fallback[key] != null ? fallback[key] : key;
  }

  function $(selector) { return document.querySelector(selector); }
  function $all(selector) { return Array.prototype.slice.call(document.querySelectorAll(selector)); }

  function setMeta(selector, content) {
    var el = $(selector);
    if (el) el.setAttribute('content', content);
  }

  function screenshotsPath(shot) {
    return 'assets/screenshots/' + currentLang + '/' + currentTheme + '/' + shot + '.webp';
  }

  function updateScreenshots() {
    $all('img[data-shot]').forEach(function (img) {
      var next = screenshotsPath(img.dataset.shot);
      if (img.getAttribute('src') !== next) img.setAttribute('src', next);
    });
    var lightbox = $('#lightbox');
    var lightboxImg = $('#lightboxImg');
    if (lightbox && lightboxImg && activeShot && !lightbox.hidden) {
      lightboxImg.src = screenshotsPath(activeShot);
      updateLightboxAlt();
    }
  }

  function updateLightboxAlt() {
    var lightboxImg = $('#lightboxImg');
    if (!lightboxImg || !activeShot) return;
    var caption = document.querySelector('.shot-card [data-shot="' + activeShot + '"]');
    var titleEl = caption ? caption.closest('.shot-card').querySelector('figcaption strong') : null;
    lightboxImg.alt = (titleEl && titleEl.textContent) || t('screens.zoom');
  }

  function resetCopyUI() {
    if (copyTimer) { clearTimeout(copyTimer); copyTimer = null; }
    var btn = $('#copyCode');
    var label = $('#copyLabel');
    if (btn) btn.classList.remove('copied');
    if (label) label.textContent = t('templates.copy');
  }

  function updateLangMenu() {
    $all('#langMenu li[data-lang]').forEach(function (li) {
      li.setAttribute('aria-selected', String(li.dataset.lang === currentLang));
    });
    var current = $('#langCurrent');
    if (current) current.textContent = findLanguage(currentLang).short;
  }

  function applyLanguage(code, options) {
    var lang = findLanguage(code);
    currentLang = lang.code;

    root.lang = lang.tag;
    root.dataset.lang = lang.code;

    if (!options || options.persist !== false) {
      try { localStorage.setItem(LANG_KEY, lang.code); } catch (e) {}
    }

    document.title = t('meta.title');
    setMeta('meta[name="description"]', t('meta.description'));
    setMeta('meta[property="og:title"]', t('meta.title'));
    setMeta('meta[property="og:description"]', t('meta.description'));

    $all('[data-i18n]').forEach(function (el) {
      var text = t(el.dataset.i18n);
      if (el.dataset.count !== undefined) text = text.replace('{n}', el.dataset.count);
      el.textContent = text;
    });
    $all('[data-i18n-aria]').forEach(function (el) {
      el.setAttribute('aria-label', t(el.dataset.i18nAria));
    });
    $all('[data-i18n-alt]').forEach(function (el) {
      el.setAttribute('alt', t(el.dataset.i18nAlt));
    });
    $all('[data-i18n-title]').forEach(function (el) {
      el.setAttribute('title', t(el.dataset.i18nTitle));
    });

    updateLangMenu();
    updateScreenshots();
    resetCopyUI();

    var themeToggle = $('#themeToggle');
    if (themeToggle) themeToggle.setAttribute('aria-label', t('theme.toggle'));
    var langButton = $('#langButton');
    if (langButton) langButton.setAttribute('aria-label', t('lang.label'));
    var github = $('.github-link');
    if (github) github.setAttribute('aria-label', t('github'));
    var close = $('#lightboxClose');
    if (close) close.setAttribute('aria-label', t('screens.close'));
    var lightbox = $('#lightbox');
    if (lightbox) lightbox.setAttribute('aria-label', t('screens.zoom'));

    if (!options || options.sync !== false) syncUrl();
  }

  function applyTheme(theme, options) {
    currentTheme = theme === 'light' ? 'light' : 'dark';
    root.dataset.theme = currentTheme;
    if (!options || options.persist !== false) {
      try { localStorage.setItem(THEME_KEY, currentTheme); } catch (e) {}
    }
    setMeta('meta[name="theme-color"]', currentTheme === 'light' ? '#f4f6fa' : '#0a0e14');
    updateScreenshots();
    if (!options || options.sync !== false) syncUrl();
  }

  function syncUrl() {
    try {
      if (!window.history || !history.replaceState) return;
      var url = new URL(location.href);
      if (currentLang === 'zh-Hans') url.searchParams.delete('lang');
      else url.searchParams.set('lang', currentLang);
      if (currentTheme === 'dark') url.searchParams.delete('theme');
      else url.searchParams.set('theme', currentTheme);
      history.replaceState(null, '', url.toString());
    } catch (e) {}
  }

  /* ---------- 语言下拉菜单 ---------- */
  function initLangMenu() {
    var picker = $('#langPicker');
    var button = $('#langButton');
    var menu = $('#langMenu');
    if (!picker || !button || !menu) return;

    function closeMenu() {
      menu.hidden = true;
      button.setAttribute('aria-expanded', 'false');
    }
    function openMenu() {
      menu.hidden = false;
      button.setAttribute('aria-expanded', 'true');
    }

    button.addEventListener('click', function (event) {
      event.stopPropagation();
      if (menu.hidden) openMenu(); else closeMenu();
    });

    menu.addEventListener('click', function (event) {
      var li = event.target.closest('li[data-lang]');
      if (!li) return;
      applyLanguage(li.dataset.lang);
      closeMenu();
      button.focus();
    });

    document.addEventListener('click', function (event) {
      if (!menu.hidden && !picker.contains(event.target)) closeMenu();
    });

    document.addEventListener('keydown', function (event) {
      if (event.key === 'Escape' && !menu.hidden) {
        closeMenu();
        button.focus();
      }
    });
  }

  function initThemeToggle() {
    var button = $('#themeToggle');
    if (!button) return;
    button.addEventListener('click', function () {
      applyTheme(currentTheme === 'dark' ? 'light' : 'dark');
    });
  }

  /* ---------- 代码高亮 ---------- */
  var KEYWORDS = [
    'abstract', 'alignas', 'alignof', 'and', 'any', 'array', 'as', 'asm', 'assert', 'async', 'auto', 'await',
    'base', 'begin', 'bool', 'boolean', 'break', 'byte', 'case', 'catch', 'char', 'class', 'companion',
    'const', 'constexpr', 'constructor', 'continue', 'data', 'debugger', 'decimal', 'def', 'default', 'defer',
    'deinit', 'delete', 'do', 'double', 'dyn', 'elif', 'else', 'elseif', 'end', 'enum', 'except', 'export',
    'extends', 'extension', 'extern', 'false', 'False', 'final', 'finally', 'float', 'fn', 'for', 'foreach',
    'friend', 'from', 'func', 'function', 'fun', 'goto', 'guard', 'if', 'impl', 'implements', 'import', 'in',
    'init', 'inline', 'instanceof', 'int', 'Int', 'interface', 'internal', 'is', 'lambda', 'let', 'long',
    'loop', 'match', 'mod', 'module', 'mut', 'namespace', 'new', 'nil', 'None', 'nonlocal', 'not', 'null',
    'nullptr', 'number', 'object', 'operator', 'or', 'override', 'package', 'pass', 'private', 'protected',
    'protocol', 'pub', 'public', 'raise', 'range', 'readonly', 'record', 'ref', 'require', 'requires',
    'rescue', 'return', 'self', 'Self', 'short', 'signed', 'sizeof', 'static', 'string', 'String', 'struct',
    'super', 'switch', 'synchronized', 'template', 'then', 'this', 'throw', 'throws', 'trait', 'transient',
    'true', 'True', 'try', 'type', 'typedef', 'typeof', 'uint', 'undefined', 'unknown', 'unsigned', 'unsafe',
    'use', 'using', 'usize', 'isize', 'i8', 'i16', 'i32', 'i64', 'u8', 'u16', 'u32', 'u64', 'f32', 'f64',
    'val', 'var', 'virtual', 'void', 'volatile', 'when', 'where', 'while', 'with', 'yield', 'never'
  ];
  var TOKEN_SOURCE = [
    '<\\?php',
    '\\/\\*[\\s\\S]*?\\*\\/',
    '\\/\\/[^\\n]*',
    '#[^\\n]*',
    '"(?:\\\\.|[^"\\\\\\n])*"',
    "'(?:\\\\.|[^'\\\\\\n])*'",
    '`(?:\\\\.|[^`\\\\])*`',
    '\\b0x[0-9a-fA-F]+\\b',
    '\\b\\d+(?:\\.\\d+)?\\b',
    '\\b(?:' + KEYWORDS.join('|') + ')\\b'
  ].join('|');

  function escapeHtml(text) {
    return text.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
  }

  function tokenClass(token, lang) {
    if (token.indexOf('<?php') === 0) return 'tok-pre';
    if (token.charAt(0) === '#') return lang === 'cpp' ? 'tok-pre' : 'tok-com';
    if (token.indexOf('//') === 0 || token.indexOf('/*') === 0) return 'tok-com';
    var first = token.charAt(0);
    if (first === '"' || first === "'" || first === '`') return 'tok-str';
    if (/^\d/.test(token)) return 'tok-num';
    return 'tok-kw';
  }

  function highlight(code, lang) {
    var regex = new RegExp(TOKEN_SOURCE, 'g');
    var out = '';
    var last = 0;
    var match;
    while ((match = regex.exec(code))) {
      if (match.index > last) out += escapeHtml(code.slice(last, match.index));
      var token = match[0];
      out += '<span class="' + tokenClass(token, lang) + '">' + escapeHtml(token) + '</span>';
      last = match.index + token.length;
    }
    if (last < code.length) out += escapeHtml(code.slice(last));
    return out;
  }

  function selectCode(lang) {
    if (!CODES[lang]) return;
    currentCodeLang = lang;
    var block = $('#codeBlock');
    var file = $('#codeFile');
    if (block) block.innerHTML = highlight(CODES[lang], lang);
    if (file) file.textContent = CODE_FILE_NAMES[lang] || ('quick_sort.' + lang);
    $all('#codeTabs button').forEach(function (btn) {
      btn.setAttribute('aria-selected', String(btn.dataset.lang === lang));
    });
    resetCopyUI();
  }

  function fallbackCopy(text) {
    try {
      var area = document.createElement('textarea');
      area.value = text;
      area.setAttribute('readonly', '');
      area.style.position = 'fixed';
      area.style.top = '-1000px';
      area.style.opacity = '0';
      document.body.appendChild(area);
      area.select();
      var ok = document.execCommand('copy');
      document.body.removeChild(area);
      return ok;
    } catch (err) {
      return false;
    }
  }

  function copyText(text) {
    if (navigator.clipboard && window.isSecureContext) {
      return navigator.clipboard.writeText(text).catch(function () {
        if (fallbackCopy(text)) return;
        throw new Error('copy failed');
      });
    }
    return new Promise(function (resolve, reject) {
      if (fallbackCopy(text)) resolve();
      else reject(new Error('copy failed'));
    });
  }

  function initCode() {
    var tabs = $('#codeTabs');
    if (tabs) {
      tabs.addEventListener('click', function (event) {
        var btn = event.target.closest('button[data-lang]');
        if (btn) selectCode(btn.dataset.lang);
      });
    }
    var copyBtn = $('#copyCode');
    if (copyBtn) {
      copyBtn.addEventListener('click', function () {
        var code = CODES[currentCodeLang];
        if (!code) return;
        copyText(code).then(function () {
          copyBtn.classList.add('copied');
          var label = $('#copyLabel');
          if (label) label.textContent = t('templates.copied');
          if (copyTimer) clearTimeout(copyTimer);
          copyTimer = setTimeout(resetCopyUI, 1800);
        }).catch(function () { resetCopyUI(); });
      });
    }
    if (CODES.python) selectCode('python');
    else {
      var first = Object.keys(CODES)[0];
      if (first) selectCode(first);
    }
  }

  /* ---------- 截图灯箱 ---------- */
  function initLightbox() {
    var lightbox = $('#lightbox');
    var lightboxImg = $('#lightboxImg');
    var closeBtn = $('#lightboxClose');
    if (!lightbox || !lightboxImg) return;

    function open(shot, trigger) {
      activeShot = shot;
      lastFocus = trigger || document.activeElement;
      lightboxImg.src = screenshotsPath(shot);
      updateLightboxAlt();
      lightbox.hidden = false;
      document.body.style.overflow = 'hidden';
      if (closeBtn) closeBtn.focus();
    }

    function close() {
      if (lightbox.hidden) return;
      lightbox.hidden = true;
      activeShot = null;
      document.body.style.overflow = '';
      if (lastFocus && lastFocus.focus) lastFocus.focus();
      lastFocus = null;
    }

    $all('[data-lightbox]').forEach(function (btn) {
      btn.addEventListener('click', function () {
        open(btn.dataset.shot, btn);
      });
    });
    if (closeBtn) closeBtn.addEventListener('click', close);
    lightbox.addEventListener('click', function (event) {
      if (event.target === lightbox) close();
    });
    document.addEventListener('keydown', function (event) {
      if (event.key === 'Escape') close();
    });
  }

  /* ---------- 滚动出现 ---------- */
  function initReveal() {
    var items = $all('.reveal');
    if (!items.length) return;
    ['.feature-grid', '.category-grid', '.shots-grid', '.templates-grid'].forEach(function (selector) {
      var group = $(selector);
      if (!group) return;
      Array.prototype.forEach.call(group.children, function (child, index) {
        if (child.classList.contains('reveal')) {
          child.style.transitionDelay = (index % 4) * 70 + 'ms';
        }
      });
    });

    if (!('IntersectionObserver' in window)) {
      items.forEach(function (el) { el.classList.add('in'); });
      return;
    }
    var observer = new IntersectionObserver(function (entries) {
      entries.forEach(function (entry) {
        if (entry.isIntersecting) {
          entry.target.classList.add('in');
          observer.unobserve(entry.target);
        }
      });
    }, { threshold: 0.08, rootMargin: '0px 0px -36px 0px' });
    items.forEach(function (el) { observer.observe(el); });
  }

  function initHeader() {
    var header = $('.site-header');
    if (!header) return;
    function update() {
      if (window.scrollY > 8) header.classList.add('scrolled');
      else header.classList.remove('scrolled');
    }
    window.addEventListener('scroll', update, { passive: true });
    update();
  }

  applyLanguage(currentLang, { persist: false, sync: false });
  applyTheme(currentTheme, { persist: false, sync: false });
  initLangMenu();
  initThemeToggle();
  initCode();
  initLightbox();
  initReveal();
  initHeader();
})();
