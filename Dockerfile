/* ---------------------------------------------------------
   Mati — design tokens
   Deep paddy-green background instead of the generic cream or
   near-black-with-single-accent defaults. Jute-gold + soil-clay
   accents, grounded in Bangladesh's two defining crops.
   Signature element: a scattered rice-grain motif used as a
   structural divider between sections.
--------------------------------------------------------- */
:root {
  --bg: #14201a;
  --bg-panel: #1c2b22;
  --bg-panel-hover: #23342a;
  --border: #32463a;
  --gold: #d4a73d;
  --gold-bright: #e8c268;
  --clay: #b8663f;
  --rice: #f3efdd;
  --sage: #93a894;
  --sky: #7fa0b3;

  --font-display: "Fraunces", serif;
  --font-body: "Work Sans", -apple-system, BlinkMacSystemFont, sans-serif;
  --font-mono: "IBM Plex Mono", ui-monospace, monospace;

  --radius: 10px;
  --max-width: 980px;
}

* { box-sizing: border-box; }
html { scroll-behavior: smooth; }

body {
  margin: 0;
  background: var(--bg);
  color: var(--rice);
  font-family: var(--font-body);
  line-height: 1.55;
  -webkit-font-smoothing: antialiased;
}

a { color: var(--gold-bright); }

/* ---------------- Rice-grain divider (signature motif) ---------------- */
.grain-divider {
  height: 16px;
  background-image:
    radial-gradient(ellipse 7px 2.4px at 10px 6px, var(--gold) 58%, transparent 62%),
    radial-gradient(ellipse 7px 2.4px at 27px 10px, var(--gold) 58%, transparent 62%);
  background-size: 38px 16px;
  background-repeat: repeat-x;
  opacity: 0.9;
  margin: 48px 0;
}

header .grain-divider { margin: 0; }

/* ---------------- Header / hero ---------------- */
.header-inner {
  max-width: var(--max-width);
  margin: 0 auto;
  padding: 44px 24px 40px;
}

.brand {
  display: flex;
  align-items: baseline;
  gap: 14px;
  flex-wrap: wrap;
  margin-bottom: 26px;
}

.brand-mark {
  font-family: var(--font-display);
  font-weight: 600;
  font-size: 24px;
  letter-spacing: 0.06em;
  color: var(--gold-bright);
}

.eyebrow, .section-eyebrow {
  font-family: var(--font-mono);
  font-size: 12px;
  letter-spacing: 0.03em;
  color: var(--sage);
}

.hero-headline {
  font-family: var(--font-display);
  font-weight: 600;
  font-size: clamp(34px, 5.6vw, 58px);
  line-height: 1.08;
  margin: 0 0 18px;
  max-width: 16ch;
  color: var(--rice);
}

.hero-sub {
  max-width: 56ch;
  color: var(--sage);
  font-size: 16px;
}

/* ---------------- Main / sections ---------------- */
main {
  max-width: var(--max-width);
  margin: 0 auto;
  padding: 0 24px 20px;
}

.section-head {
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 12px;
  margin-bottom: 22px;
}

/* ---------------- Input panel ---------------- */
.reading-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
  margin-bottom: 22px;
}

.reading-group {
  background: var(--bg-panel);
  border: 1px solid var(--border);
  border-radius: 14px;
  padding: 18px 20px 8px;
}

.reading-group legend {
  font-family: var(--font-mono);
  font-size: 12px;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  color: var(--gold-bright);
  padding: 0 6px;
}

.field { margin-bottom: 16px; }

.field label {
  display: block;
  font-size: 14px;
  color: var(--rice);
  margin-bottom: 6px;
}

.field-row {
  display: flex;
  align-items: center;
  gap: 12px;
}

input[type="range"] {
  flex: 1;
  accent-color: var(--gold);
  height: 4px;
  cursor: pointer;
}

.field-value {
  font-family: var(--font-mono);
  font-size: 13.5px;
  color: var(--gold-bright);
  min-width: 64px;
  text-align: right;
}

.ghost-btn {
  font-family: var(--font-mono);
  font-size: 13px;
  background: transparent;
  color: var(--gold-bright);
  border: 1.5px solid var(--border);
  border-radius: 8px;
  padding: 9px 14px;
  cursor: pointer;
  transition: border-color 0.15s ease, background 0.15s ease;
}
.ghost-btn:hover, .ghost-btn:focus-visible {
  border-color: var(--gold);
  background: rgba(212, 167, 61, 0.08);
}

.primary-btn {
  font-family: var(--font-body);
  font-weight: 600;
  font-size: 16px;
  background: var(--gold);
  color: #1c1506;
  border: none;
  border-radius: 10px;
  padding: 15px 26px;
  cursor: pointer;
  transition: background 0.15s ease, transform 0.15s ease;
}
.primary-btn:hover, .primary-btn:focus-visible { background: var(--gold-bright); }
.primary-btn:active { transform: scale(0.98); }
.primary-btn:disabled { opacity: 0.6; cursor: default; }

.example-hint {
  font-family: var(--font-mono);
  font-size: 12.5px;
  color: var(--sky);
  margin-top: 10px;
}

/* ---------------- Results ---------------- */
.results-empty {
  color: var(--sage);
  font-size: 15px;
  padding: 30px 0;
  text-align: center;
  border: 1px dashed var(--border);
  border-radius: 12px;
}

.results-grid {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.crop-card {
  position: relative;
  background: var(--bg-panel);
  border: 1px solid var(--border);
  border-radius: 12px;
  padding: 18px 20px;
  display: flex;
  align-items: center;
  gap: 18px;
  opacity: 0;
  transform: translateY(8px);
  animation: card-in 0.4s ease forwards;
  overflow: hidden;
}

@keyframes card-in { to { opacity: 1; transform: translateY(0); } }

.crop-card .rank {
  font-family: var(--font-display);
  font-size: 34px;
  color: var(--border);
  width: 40px;
  flex-shrink: 0;
  text-align: center;
}

.crop-card:first-child { border-color: var(--gold); }
.crop-card:first-child .rank { color: var(--gold); }

.crop-main { flex: 1; min-width: 0; }

.crop-name-row {
  display: flex;
  align-items: baseline;
  gap: 10px;
  flex-wrap: wrap;
  margin-bottom: 4px;
}

.crop-name {
  font-family: var(--font-display);
  font-weight: 600;
  font-size: 21px;
  color: var(--rice);
}

.bd-badge {
  font-family: var(--font-mono);
  font-size: 10.5px;
  letter-spacing: 0.04em;
  color: var(--sky);
  border: 1px solid var(--sky);
  border-radius: 20px;
  padding: 2px 8px;
}

.crop-note {
  font-size: 13.5px;
  color: var(--sage);
  margin: 0 0 10px;
}

.suitability-bar {
  height: 6px;
  background: var(--border);
  border-radius: 4px;
  overflow: hidden;
}
.suitability-fill {
  height: 100%;
  background: linear-gradient(90deg, var(--clay), var(--gold));
  border-radius: 4px;
  transition: width 0.5s ease;
}

.suitability-score {
  font-family: var(--font-mono);
  font-size: 18px;
  color: var(--gold-bright);
  flex-shrink: 0;
  width: 64px;
  text-align: right;
}

/* ---------------- How it works ---------------- */
.how-it-works { max-width: 680px; margin: 0 auto; text-align: center; }

.how-it-works h2 {
  font-family: var(--font-display);
  font-weight: 600;
  font-size: 28px;
  margin: 0 0 16px;
  color: var(--gold-bright);
}

.how-it-works p {
  color: var(--sage);
  font-size: 15px;
  text-align: left;
}

.meta-stats {
  display: flex;
  justify-content: center;
  gap: 32px;
  flex-wrap: wrap;
  margin: 26px 0;
}

.meta-stat { text-align: center; }
.meta-stat .num {
  font-family: var(--font-display);
  font-size: 30px;
  color: var(--gold-bright);
  display: block;
}
.meta-stat .label {
  font-family: var(--font-mono);
  font-size: 11.5px;
  color: var(--sage);
}

.importance-bars {
  text-align: left;
  margin: 26px 0;
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.imp-row {
  display: grid;
  grid-template-columns: 120px 1fr 46px;
  align-items: center;
  gap: 10px;
  font-family: var(--font-mono);
  font-size: 12.5px;
  color: var(--sage);
}

.imp-track {
  height: 8px;
  background: var(--bg-panel);
  border: 1px solid var(--border);
  border-radius: 4px;
  overflow: hidden;
}
.imp-fill { height: 100%; background: var(--sky); }

.stack-line {
  margin-top: 22px;
  font-family: var(--font-mono);
  font-size: 12px;
  text-align: center !important;
}

/* ---------------- Footer ---------------- */
.footer {
  text-align: center;
  color: var(--sage);
  font-size: 12.5px;
  padding: 10px 24px 50px;
}

/* ---------------- Responsive ---------------- */
@media (max-width: 700px) {
  .reading-grid { grid-template-columns: 1fr; }
  .crop-card { padding: 14px 16px; gap: 12px; }
  .crop-card .rank { font-size: 26px; width: 28px; }
  .suitability-score { width: 52px; font-size: 15px; }
  .imp-row { grid-template-columns: 92px 1fr 40px; font-size: 11px; }
}

/* ---------------- Reduced motion ---------------- */
@media (prefers-reduced-motion: reduce) {
  html { scroll-behavior: auto; }
  .crop-card { animation: none; opacity: 1; transform: none; }
  .suitability-fill { transition: none; }
}

/* ---------------- Focus visibility ---------------- */
:focus-visible { outline: 2px solid var(--gold); outline-offset: 2px; }
