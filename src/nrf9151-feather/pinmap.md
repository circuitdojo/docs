# Pin Map

<style>
  .pinout {
    --pm-ink: var(--fg-strong, var(--fg));
    --pm-muted: var(--fg-muted, #78716c);
    --pm-surface: #fff;
    --pm-line: var(--table-border-color);
    --pm-leader: var(--color-stone-400, #a8a29e);
    --power: #c82d2d;   --power-fg: #fff;
    --ground: #1e1e20;  --ground-fg: #fff;
    --control: #f0be1e; --control-fg: #1e1e1e;
    --analog: #28965a;  --analog-fg: #fff;
    --digital: #3264d2; --digital-fg: #fff;
    --spi: #8c46b4;     --spi-fg: #fff;
    --i2c: #0a96a5;     --i2c-fg: #fff;
    --uart: #e6781e;    --uart-fg: #fff;
  }
  .pinout * { box-sizing: border-box; }
  .pinout .pm-mono { font-family: var(--mono-font); }

  /* legend */
  .pm-legend { display: flex; flex-wrap: wrap; gap: 6px; margin: 8px 0 16px; }
  .pm-legend button {
    border: 0; border-radius: 999px; padding: 2px 12px; font: 600 0.8em/1.7 var(--font);
    cursor: pointer; background: var(--c); color: var(--fg-c); transition: transform .15s;
  }
  .pm-legend button.pm-gpio-key { background: var(--pm-surface); color: var(--pm-ink); cursor: default;
    box-shadow: inset 0 0 0 2px var(--pm-leader); font-family: var(--mono-font); }
  .pm-legend button[aria-pressed="true"] { transform: translateY(-1px); box-shadow: 0 0 0 2px var(--bg), 0 0 0 4px var(--c); }
  .pm-hint { color: var(--pm-muted); font-size: 0.85em; margin: 0; }

  /* diagram: everything is sized in cqw so it scales smoothly to any viewport width */
  .pm-scroll { overflow-x: visible; }
  .pm-diagram { container-type: inline-size; width: 100%; position: relative; }
  .pm-lane { position: relative; height: 27cqw; }
  .pm-board { position: relative; }
  .pm-board img { display: block; width: 100%; height: auto; margin: 0; }

  .pm-col { position: absolute; width: 3.8cqw; transform: translateX(-50%); display: flex; gap: 0.5cqw; align-items: center; }
  .pm-lane.pm-top .pm-col { bottom: 0.6cqw; flex-direction: column-reverse; }
  .pm-lane.pm-bottom .pm-col { top: 0.6cqw; flex-direction: column; }
  .pm-num { width: 100%; height: 2.6cqw; border-radius: 0.6cqw; display: grid; place-items: center;
    background: var(--pm-surface); color: var(--pm-ink); box-shadow: inset 0 0 0 max(1px, 0.12cqw) var(--pm-leader);
    font-weight: 700; font-size: 1.45cqw; }
  .pm-pill { width: 100%; height: 11.5cqw; border-radius: 999px; display: flex; align-items: center; justify-content: center;
    writing-mode: vertical-rl; transform: rotate(180deg); white-space: nowrap; }
  .pm-pill.pm-label { background: var(--c); color: var(--fg-c); font-weight: 700; font-size: 1.6cqw; }
  .pm-pill.pm-gpio { height: 10.5cqw; background: var(--pm-surface); color: var(--pm-ink);
    box-shadow: inset 0 0 0 max(1px, 0.14cqw) var(--c); font-family: var(--mono-font); font-size: 1.4cqw; }
  .pm-pill.pm-empty { visibility: hidden; }
  .pm-hdr { position: absolute; font-weight: 700; font-size: 1.8cqw; color: var(--pm-ink); transform: translateX(-100%); }
  .pm-lane.pm-top .pm-hdr { bottom: 0.7cqw; }
  .pm-lane.pm-bottom .pm-hdr { top: 0.7cqw; }

  .pm-leader { position: absolute; width: max(1px, 0.18cqw); background: var(--pm-leader); transform: translateX(-50%); }
  .pm-leader::after { content: ""; position: absolute; left: 50%; width: 0.7cqw; height: 0.7cqw; border-radius: 50%;
    background: var(--pm-leader); transform: translateX(-50%); }
  .pm-leader.pm-up::after { bottom: -0.35cqw; }
  .pm-leader.pm-down::after { top: -0.35cqw; }

  .pm-marker { position: absolute; transform: translate(-50%, -50%); width: 3cqw; height: 3cqw; border-radius: 50%;
    display: grid; place-items: center; background: #fff; color: #1c1c1e;
    box-shadow: 0 0 0 0.25cqw #1c1c1e, 0 0.2cqw 0.6cqw rgb(0 0 0 / .35); font-weight: 800; font-size: 1.5cqw; }

  .pm-col, .pinout tbody tr { transition: opacity .15s; }
  .pm-dim .pm-col:not(.pm-hit) { opacity: .18; }
  .pm-dim .pinout tbody tr[data-type]:not(.pm-hit) { opacity: .3; }

  /* tables (override mdBook's defaults) */
  .pm-tables { display: grid; grid-template-columns: repeat(auto-fit, minmax(min(100%, 340px), 1fr)); gap: 20px; align-items: start; }
  .pinout table { width: 100%; margin: 0; border-collapse: collapse; font-size: 0.85em; }
  .pinout table caption { text-align: left; font-weight: 700; padding: 0 0 6px; color: var(--pm-ink); }
  .pinout table th, .pinout table td { text-align: left; padding: 5px 8px; border: 0; border-top: 1px solid var(--pm-line); vertical-align: top; }
  .pinout table thead { background: none; }
  .pinout table thead th { border-top: 0; color: var(--pm-muted); font-weight: 600; font-size: 0.72em; text-transform: uppercase; letter-spacing: .04em; }
  .pinout table tbody tr:nth-child(2n) { background: none; }
  .pinout td.pm-n { width: 2em; color: var(--pm-muted); font-variant-numeric: tabular-nums; }
  .pinout td.pm-mono { white-space: nowrap; }
  .pinout td.pm-note { color: var(--pm-muted); }
  .pm-chip { display: inline-block; padding: 0 9px; border-radius: 999px; background: var(--c); color: var(--fg-c);
    font-weight: 700; font-size: 0.78em; line-height: 1.7; white-space: nowrap; }

  .pm-features { list-style: none; padding: 0; margin: 0; display: grid;
    grid-template-columns: repeat(auto-fit, minmax(min(100%, 320px), 1fr)); gap: 10px 20px; }
  .pm-features li { display: grid; grid-template-columns: 1.9em 1fr; gap: 8px; align-items: start; margin: 0; }
  .pm-features .pm-dot { width: 1.7em; height: 1.7em; border-radius: 50%; display: grid; place-items: center;
    box-shadow: inset 0 0 0 2px var(--pm-ink); font-weight: 800; font-size: 0.8em; }
  .pm-features b { display: block; color: var(--pm-ink); }
  .pm-features span { color: var(--pm-muted); }
</style>

<div class="pinout">
  <p class="pm-hint">Top view, USB-C on the left. Click a type to highlight those pins.</p>
  <div class="pm-legend" id="pm-legend"></div>
  <div class="pm-scroll">
    <div class="pm-diagram">
      <div class="pm-lane pm-top" id="pm-lane-top"></div>
      <div class="pm-board" id="pm-board"><img src="img/pinout/board-top.webp" alt="Top view of the nRF9151 Feather"></div>
      <div class="pm-lane pm-bottom" id="pm-lane-bottom"></div>
    </div>
  </div>
</div>

## Header Pins

<div class="pinout"><div class="pm-tables" id="pm-tables"></div></div>

## On-board

<div class="pinout"><ol class="pm-features" id="pm-features"></ol></div>

## Internal GPIO

These nRF9151 pins are used on the board and are not broken out to the headers.

<div class="pinout"><div class="pm-tables"><table id="pm-internal"><thead><tr><th>GPIO</th><th>Use</th></tr></thead><tbody></tbody></table></div></div>

<script>
/* =====================================================================
 * EDIT HERE. The diagram and every table on this page come from PINOUT.
 *
 * Coordinates are board millimetres (KiCad). `window` is the crop of
 * img/pinout/board-top.webp and must match WINDOW in the hardware repo's
 * pinout/render_board.py, which regenerates that image.
 * ===================================================================== */
const PINOUT = {
  window: { x: 120.1011, y: 90.5736, w: 56.8, h: 28.86 },
  pitch: 2.54,

  types: {
    power:   "Power",
    ground:  "Ground",
    control: "Control",
    analog:  "Analog",
    digital: "Digital",
    spi:     "SPI",
    i2c:     "I²C",
    uart:    "UART",
  },

  headers: [
    {
      ref: "J1", edge: "top", pin1: { x: 139.6111, y: 94.8436 },
      pins: [
        { label: "VBAT", type: "power",   note: "Battery voltage (JST-PH connector)" },
        { label: "EN",   type: "control", note: "nPM1300 SHPHLD (ship / hibernate control)" },
        { label: "VBUS", type: "power",   note: "USB 5 V" },
        { label: "D8",   gpio: "P0.00", type: "digital" },
        { label: "D7",   gpio: "P0.31", type: "digital" },
        { label: "D6",   gpio: "P0.30", type: "digital" },
        { label: "D5",   gpio: "P0.29", type: "digital" },
        { label: "D4",   gpio: "P0.28", type: "digital" },
        { label: "D3",   gpio: "P0.27", type: "digital" },
        { label: "D2",   gpio: "P0.26", type: "digital" },
        { label: "SCL",  gpio: "P0.01", type: "i2c", note: "Shared with on-board I²C devices" },
        { label: "SDA",  gpio: "P0.02", type: "i2c", note: "Shared with on-board I²C devices" },
      ],
    },
    {
      ref: "J2", edge: "bottom", pin1: { x: 129.4511, y: 115.1636 },
      pins: [
        { label: "~RST",      type: "control", note: "nRF9151 reset (active low, 1 kΩ). Same as the RST button" },
        { label: "3V3",       type: "power",   note: "Regulated 3.3 V output" },
        { label: "MODE/WAKE", type: "control", gpio: "P0.03 (1k)", note: "Same line as BUT, through 1 kΩ" },
        { label: "GND",       type: "ground" },
        { label: "A0",    gpio: "P0.13 AIN0", type: "analog" },
        { label: "A1",    gpio: "P0.14 AIN1", type: "analog" },
        { label: "A2",    gpio: "P0.15 AIN2", type: "analog" },
        { label: "A3",    gpio: "P0.16 AIN3", type: "analog" },
        { label: "A4",    gpio: "P0.17 AIN4", type: "analog" },
        { label: "A5",    gpio: "P0.18 AIN5", type: "analog" },
        { label: "SCK",   gpio: "P0.20",      type: "spi" },
        { label: "COPI",  gpio: "P0.21",      type: "spi" },
        { label: "CIPO",  gpio: "P0.22",      type: "spi" },
        { label: "RX",    gpio: "P0.23",      type: "uart" },
        { label: "TX",    gpio: "P0.24",      type: "uart" },
        { label: "EXTRA", gpio: "P0.25",      type: "digital" },
      ],
    },
  ],

  // Numbered markers on the board image. `at` = marker position in mm.
  features: [
    { at: { x: 125.6,  y: 105.0 },  title: "USB-C",   desc: "Power and the on-board RP2040 debugger (SWD + USB serial)" },
    { at: { x: 134.4,  y: 99.6 },   title: "Battery", desc: "JST-PH 2-pin, single-cell LiPo (VBAT)" },
    { at: { x: 141.9,  y: 97.2 },   title: "RGB LED", desc: "Driven by the nPM1300 PMIC LED outputs" },
    { at: { x: 156.33, y: 97.29 },  title: "BS",      desc: "Debugger BOOT: hold while plugging in USB for the RP2040 bootloader" },
    { at: { x: 163.78, y: 97.29 },  title: "BUT",     desc: "User button on P0.03 (reads high when pressed)" },
    { at: { x: 152.55, y: 111.76 }, title: "RST",     desc: "Resets the nRF9151 (same as ~RST on J2)" },
    { at: { x: 161.49, y: 105.48 }, title: "nRF9151", desc: "LTE-M / NB-IoT / GNSS SiP" },
    { at: { x: 169.9,  y: 105.1 },  title: "ANT",     desc: "U.FL cellular antenna" },
    { at: { x: 144.32, y: 101.55 }, title: "Flash",   desc: "W25Q128 external SPI flash (16 MB)" },
    { at: { x: 139.64, y: 108.8 },  title: "RP2040",  desc: "Debugger MCU" },
  ],

  internal: [
    ["P0.01 / P0.02", "I²C: nPM1300 PMIC, LIS2DH12 accelerometer, STS4x temperature, Qwiic (back)"],
    ["P0.03",         "User button (BUT), also MODE/WAKE on J2"],
    ["P0.04–P0.07",   "External flash CS / CIPO / SCK / COPI"],
    ["P0.08 / P0.09", "nPM1300 INT1 / INT2"],
    ["P0.10 / P0.11", "UART to the on-board debugger (USB serial)"],
    ["P0.19 / P0.12", "LIS2DH12 INT1 / INT2"],
  ],
};
/* ===================================================================== */

(() => {
  const W = PINOUT.window;
  const pctX = x => ((x - W.x) / W.w) * 100;
  const pctY = y => ((y - W.y) / W.h) * 100;
  const el = (tag, cls, text) => {
    const e = document.createElement(tag);
    if (cls) e.className = cls;
    if (text != null) e.textContent = text;
    return e;
  };
  const colors = t => `--c: var(--${t}); --fg-c: var(--${t}-fg);`;

  const board = document.getElementById("pm-board");
  const lanes = { top: document.getElementById("pm-lane-top"), bottom: document.getElementById("pm-lane-bottom") };
  const tables = document.getElementById("pm-tables");

  for (const h of PINOUT.headers) {
    const lane = lanes[h.edge];
    const hdr = el("div", "pm-hdr", h.ref);
    hdr.style.left = `calc(${pctX(h.pin1.x)}% - 2.6cqw)`;
    lane.append(hdr);

    const table = el("table");
    table.append(el("caption", null, `${h.ref} (${h.edge} edge)`));
    table.insertAdjacentHTML("beforeend", "<thead><tr><th>#</th><th>Label</th><th>GPIO</th><th>Notes</th></tr></thead>");
    const tbody = el("tbody");

    h.pins.forEach((p, i) => {
      const n = i + 1;
      const x = h.pin1.x + i * PINOUT.pitch;

      const col = el("div", "pm-col");
      col.dataset.type = p.type;
      col.style.cssText = `left:${pctX(x)}%; ${colors(p.type)}`;
      col.title = [`${h.ref}.${n} ${p.label}`, p.gpio, p.note].filter(Boolean).join(" · ");
      col.append(el("div", "pm-num", n), el("div", "pm-pill pm-label", p.label),
                 el("div", "pm-pill pm-gpio" + (p.gpio ? "" : " pm-empty"), p.gpio || "–"));
      lane.append(col);

      const lead = el("div", "pm-leader " + (h.edge === "top" ? "pm-up" : "pm-down"));
      lead.style.left = `${pctX(x)}%`;
      if (h.edge === "top") { lead.style.top = "0"; lead.style.height = `${pctY(h.pin1.y)}%`; }
      else { lead.style.top = `${pctY(h.pin1.y)}%`; lead.style.bottom = "0"; }
      board.append(lead);

      const tr = el("tr");
      tr.dataset.type = p.type;
      tr.style.cssText = colors(p.type);
      const chip = el("td");
      chip.append(el("span", "pm-chip", p.label));
      tr.append(el("td", "pm-n", n), chip, el("td", "pm-mono", p.gpio || "—"), el("td", "pm-note", p.note || ""));
      tbody.append(tr);
    });
    table.append(tbody);
    tables.append(table);
  }

  const feats = document.getElementById("pm-features");
  PINOUT.features.forEach((f, i) => {
    const m = el("div", "pm-marker", i + 1);
    m.style.left = `${pctX(f.at.x)}%`;
    m.style.top = `${pctY(f.at.y)}%`;
    m.title = `${f.title}: ${f.desc}`;
    board.append(m);

    const li = el("li");
    const txt = el("div");
    txt.append(el("b", null, f.title), el("span", null, f.desc));
    li.append(el("div", "pm-dot", i + 1), txt);
    feats.append(li);
  });

  const itbody = document.querySelector("#pm-internal tbody");
  for (const [g, use] of PINOUT.internal) {
    const tr = el("tr");
    tr.append(el("td", "pm-mono", g), el("td", null, use));
    itbody.append(tr);
  }

  // Legend: click a type to highlight it, click again to clear.
  const legend = document.getElementById("pm-legend");
  let active = null;
  const apply = () => {
    document.body.classList.toggle("pm-dim", !!active);
    document.querySelectorAll(".pinout [data-type]").forEach(e => e.classList.toggle("pm-hit", e.dataset.type === active));
    legend.querySelectorAll("button[data-t]").forEach(b => b.setAttribute("aria-pressed", b.dataset.t === active));
  };
  for (const [key, name] of Object.entries(PINOUT.types)) {
    const b = el("button", null, name);
    b.type = "button";
    b.dataset.t = key;
    b.style.cssText = colors(key);
    b.setAttribute("aria-pressed", "false");
    b.onclick = () => { active = active === key ? null : key; apply(); };
    legend.append(b);
  }
  const g = el("button", "pm-gpio-key", "nRF GPIO");
  g.type = "button";
  g.tabIndex = -1;
  legend.append(g);
})();
</script>
