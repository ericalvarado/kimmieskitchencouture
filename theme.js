// Shared look + data for every page. Loaded in <head> after the page's own <style>.
(function () {
  const FONTS = {
    "boho-classic": { label: "Boho Classic", h: "'Fraunces', Georgia, serif", hw: 600, b: "'Karla', system-ui, sans-serif", s: "'Caveat', cursive", sw: 600, ss: 1,
      css: "family=Fraunces:ital,opsz,wght@0,9..144,400;0,9..144,600;1,9..144,400;1,9..144,500&family=Karla:wght@400;500;600&family=Caveat:wght@600" },
    "garden-party": { label: "Garden Party", h: "'Yeseva One', Georgia, serif", hw: 400, b: "'Nunito Sans', system-ui, sans-serif", s: "'Sacramento', cursive", sw: 400, ss: 1.3,
      css: "family=Yeseva+One&family=Nunito+Sans:wght@400;600;700&family=Sacramento" },
    "farmhouse": { label: "Farmhouse Table", h: "'DM Serif Display', Georgia, serif", hw: 400, b: "'DM Sans', system-ui, sans-serif", s: "'Kalam', cursive", sw: 700, ss: .92,
      css: "family=DM+Serif+Display:ital@0;1&family=DM+Sans:wght@400;500;700&family=Kalam:wght@400;700" },
    "modern-boho": { label: "Modern Boho", h: "'Josefin Sans', system-ui, sans-serif", hw: 700, b: "'Lora', Georgia, serif", s: "'Satisfy', cursive", sw: 400, ss: 1.08,
      css: "family=Josefin+Sans:ital,wght@0,400;0,700;1,400&family=Lora:ital,wght@0,400;0,600;1,400&family=Satisfy" },
    "bistro": { label: "Bistro", h: "'Playfair Display', Georgia, serif", hw: 600, b: "'Source Sans 3', system-ui, sans-serif", s: "'Dancing Script', cursive", sw: 600, ss: 1.02,
      css: "family=Playfair+Display:ital,wght@0,400;0,600;1,400&family=Source+Sans+3:wght@400;600&family=Dancing+Script:wght@600" },
    "parisian": { label: "Parisian Café", h: "'Cormorant Garamond', Georgia, serif", hw: 600, b: "'Work Sans', system-ui, sans-serif", s: "'Parisienne', cursive", sw: 400, ss: 1.18,
      css: "family=Cormorant+Garamond:ital,wght@0,500;0,600;1,500&family=Work+Sans:wght@400;500;600&family=Parisienne" }
  };
  // light value, dark value
  const PALETTES = {
    "terracotta": { label: "Terracotta & Jute",
      bg: ["#F6EEE1", "#221812"], card: ["#FFFAF2", "#2E2219"], ink: ["#3B2A20", "#F3E8D8"], soft: ["#5A4636", "#CDB9A0"],
      line: ["#E2D3BB", "#4A382B"], jute: ["#EADBC4", "#3A2B20"], terra: ["#9C4A2C", "#E79A74"], pick: ["#F3E3D3", "#4A2E22"], dot: ["#DCC9AB", "#3A2B20"],
      accent: "#9C4A2C", deep: "#3B2A20", cream: "#F6EEE1", hi: "#E0A96D", band: "#2F4A6E", c1: "#6B7F5E", c2: "#2F4A6E", c3: "#B5762F" },
    "sage": { label: "Sage Garden",
      bg: ["#F2F0E6", "#1A1F17"], card: ["#FBFAF4", "#252C21"], ink: ["#2F3A2A", "#ECEFE3"], soft: ["#4E5A45", "#BFC8B2"],
      line: ["#D9DCC8", "#3A4434"], jute: ["#E3E6D3", "#2E3628"], terra: ["#4F6B45", "#A8C79A"], pick: ["#E4EBDC", "#2F3D2A"], dot: ["#CDD2BB", "#2E3628"],
      accent: "#4F6B45", deep: "#2F3A2A", cream: "#F2F0E6", hi: "#D9B44A", band: "#9C4A2C", c1: "#9C4A2C", c2: "#4F6B45", c3: "#B5762F" },
    "indigo": { label: "Indigo Folk",
      bg: ["#F3EFE6", "#151B26"], card: ["#FFFCF5", "#1F2737"], ink: ["#1F2A3D", "#EEF1F6"], soft: ["#4A5468", "#B7C0D0"],
      line: ["#DAD5C8", "#34405A"], jute: ["#E6E0D2", "#263049"], terra: ["#2F4A6E", "#9DB5DB"], pick: ["#E1E7F0", "#26355A"], dot: ["#D3CCBC", "#263049"],
      accent: "#2F4A6E", deep: "#1F2A3D", cream: "#F3EFE6", hi: "#E9B949", band: "#9C4A2C", c1: "#6B7F5E", c2: "#9C4A2C", c3: "#B5762F" }
  };
  const DEFAULT = { font: "boho-classic", palette: "terracotta" };
  const KEY = "kkc-theme";

  function css(t) {
    const f = FONTS[t.font] || FONTS[DEFAULT.font];
    const p = PALETTES[t.palette] || PALETTES[DEFAULT.palette];
    const ld = ["bg", "card", "ink", "soft", "line", "jute", "terra", "pick", "dot"].map(k => `--${k}:light-dark(${p[k][0]},${p[k][1]});`).join("");
    const fixed = ["accent", "deep", "cream", "hi", "band", "c1", "c2", "c3"].map(k => `--${k}:${p[k]};`).join("");
    return `:root{${ld}${fixed}--fh:${f.h};--fhw:${f.hw};--fb:${f.b};--fs:${f.s};--fsw:${f.sw};--fss:${f.ss}}`;
  }
  function apply(t) {
    t = Object.assign({}, DEFAULT, t || {});
    let st = document.getElementById("kkc-theme");
    if (!st) { st = document.createElement("style"); st.id = "kkc-theme"; document.head.appendChild(st); }
    st.textContent = css(t);
    const f = FONTS[t.font] || FONTS[DEFAULT.font];
    const href = `https://fonts.googleapis.com/css2?${f.css}&display=swap`;
    let ln = document.getElementById("kkc-fonts");
    if (!ln) { ln = document.createElement("link"); ln.id = "kkc-fonts"; ln.rel = "stylesheet"; document.head.appendChild(ln); }
    if (ln.href !== href) ln.href = href;
    return t;
  }
  function cached() { try { return JSON.parse(localStorage.getItem(KEY)) || null; } catch (e) { return null; } }
  function remember(t) { try { localStorage.setItem(KEY, JSON.stringify({ font: t.font, palette: t.palette })); } catch (e) {} }

  const cfg = window.KKC_CONFIG || {};
  const ready = !!(cfg.supabaseUrl && cfg.supabaseKey);
  async function rest(path) {
    const r = await fetch(`${cfg.supabaseUrl.replace(/\/$/, "")}/rest/v1/${path}`, { headers: { apikey: cfg.supabaseKey, Accept: "application/json" } });
    if (!r.ok) throw new Error("Supabase " + r.status);
    return r.json();
  }
  async function loadSettings() {
    if (!ready) return null;
    try { const rows = await rest("settings?select=font,palette&id=eq.1"); return rows[0] || null; } catch (e) { return null; }
  }
  // Dishes from Supabase, or null to use the page's built-in list.
  async function loadDishes() {
    if (!ready) return null;
    try {
      const rows = await rest("dishes?select=id,name,note,category,image,thumb,sort&order=sort.asc,created_at.asc");
      return Array.isArray(rows) && rows.length ? rows : null;
    } catch (e) { return null; }
  }

  // Apply the last-known look right away (no flash), then refresh from Supabase.
  apply(cached() || DEFAULT);
  loadSettings().then(s => { if (s) { remember(apply(s)); } });

  window.KKC = { FONTS, PALETTES, DEFAULT, apply, remember, loadDishes, loadSettings, config: cfg, ready,
    // Turn a stored image path into a usable URL (repo-relative paths stay as they are).
    img: p => p || "" };
})();
