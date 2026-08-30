/* ==========================================================================
   COBOL Retro Academy — core/utils.js
   Fonctions utilitaires partagées (DOM, chaînes, données).
   ========================================================================== */
(function () {
  "use strict";

  const U = {};

  /** Échappe le HTML d'une chaîne. */
  U.esc = function (s) {
    return String(s == null ? "" : s)
      .replace(/&/g, "&amp;")
      .replace(/</g, "&lt;")
      .replace(/>/g, "&gt;")
      .replace(/"/g, "&quot;")
      .replace(/'/g, "&#39;");
  };

  /** Crée un élément avec classes, attributs et contenu. */
  U.el = function (tag, className, html) {
    const e = document.createElement(tag);
    if (className) e.className = className;
    if (html != null) e.innerHTML = html;
    return e;
  };

  /** Clique simple (évite les doubles déclenchements sur mobile). */
  U.delegation = function (root, selector, fn) {
    root.addEventListener("click", function (ev) {
      const target = ev.target.closest(selector);
      if (target && root.contains(target)) fn(target, ev);
    });
  };

  /** Normalise une chaîne pour la recherche (minuscules, sans accents). */
  U.norm = function (s) {
    return String(s || "")
      .toLowerCase()
      .normalize("NFD")
      .replace(/[\u0300-\u036f]/g, "");
  };

  /** Recherche simple "contient tous les mots". */
  U.matchesAll = function (text, query) {
    const t = U.norm(text);
    const words = U.norm(query).split(/\s+/).filter(Boolean);
    return words.every(function (w) { return t.indexOf(w) !== -1; });
  };

  /** Copie du texte dans le presse-papier (avec repli). */
  U.copyText = function (text) {
    if (navigator.clipboard && window.isSecureContext) {
      return navigator.clipboard.writeText(text).catch(function () { return U.legacyCopy(text); });
    }
    return Promise.resolve(U.legacyCopy(text));
  };

  U.legacyCopy = function (text) {
    const ta = document.createElement("textarea");
    ta.value = text;
    ta.style.position = "fixed";
    ta.style.opacity = "0";
    document.body.appendChild(ta);
    ta.select();
    let ok = false;
    try { ok = document.execCommand("copy"); } catch (e) { ok = false; }
    document.body.removeChild(ta);
    return ok;
  };

  /** Arrondi propre pour l'affichage. */
  U.pct = function (done, total) {
    if (!total) return 0;
    return Math.round((done / total) * 100);
  };

  /** Formatage d'une durée en minutes. */
  U.duration = function (minutes) {
    return minutes + " min";
  };

  /** Date locale compacte. */
  U.today = function () {
    return new Date().toISOString().slice(0, 10);
  };

  /** Lit une valeur du hash, ex. #/cours/L0-1 -> ["cours", "L0-1"]. */
  U.hashParts = function () {
    const h = location.hash.replace(/^#\/?/, "");
    return h.split("/").filter(Boolean).map(decodeURIComponent);
  };

  /** Génère une route. */
  U.route = function (parts) {
    return "#/" + parts.map(encodeURIComponent).join("/");
  };

  /** Défilement en douceur en haut de page (sauf si route au même endroit). */
  U.scrollTop = function () {
    window.scrollTo({ top: 0, behavior: "auto" });
  };

  /** Retire un élément de la liste passée en paramètre par valeur de clé. */
  U.removeByKey = function (arr, key, value) {
    const i = arr.findIndex(function (x) { return x[key] === value; });
    if (i !== -1) arr.splice(i, 1);
  };

  /** Retourne la liste triée des clés d'un objet. */
  U.keys = Object.keys;

  /** Délégation d'événement "change" pour select etc. */
  U.onChange = function (root, selector, fn) {
    root.addEventListener("change", function (ev) {
      const target = ev.target.closest(selector);
      if (target && root.contains(target)) fn(target, ev);
    });
  };

  /** Convertit une chaîne avec des sauts de ligne en lignes. */
  U.lines = function (s) {
    return String(s || "").split("\n");
  };

  U.uid = function () {
    return "id-" + Date.now().toString(36) + Math.random().toString(36).slice(2, 7);
  };

  window.CRA = window.CRA || {};
  window.CRA.utils = U;
})();
