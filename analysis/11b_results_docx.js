// 11b_results_docx.js — builds the Word drafts of the results tables and figures from ../results/manifest.json (written by
// 11_results_tables_figures.R): every table is read from its CSV and every figure from its PNG, so the Word files hold no number of their
// own. Usage (from analysis/): node 11b_results_docx.js ../results
// Output: Results_main_tables_figures_DRAFT_2026-11-25.docx and Results_supplement_tables_figures_DRAFT_2026-11-25.docx in ../results.
// Requires the npm package docx (9.x). Written 25 Nov 2026; 26 Nov 2026: the status on the cover and the revision date in the page footer
// come from the manifest (cover_note, revised); evening: no space between the entries of a contents list longer than 28, so that the
// supplement's cover stays on one page.
const fs = require("fs");
const path = require("path");
const {
  Document, Packer, Paragraph, TextRun, Table, TableRow, TableCell, WidthType, AlignmentType, ShadingType, ImageRun,
  PageOrientation, Footer, PageNumber, BorderStyle, VerticalAlign, TableLayoutType, PageBreak,
} = require("docx");

const RES = process.argv[2] || "../results";
const man = JSON.parse(fs.readFileSync(path.join(RES, "manifest.json"), "utf8"));
const DATE = man.date;
const REVISED = man.revised ? `, revised ${man.revised}` : "";
const FONT = "Arial";

// ---------------------------------------------------------------- CSV (RFC 4180; UTF-8 with or without BOM)
function readCSV(file) {
  let s = fs.readFileSync(file, "utf8");
  if (s.charCodeAt(0) === 0xfeff) s = s.slice(1);
  const rows = []; let row = []; let f = ""; let q = false;
  for (let i = 0; i < s.length; i++) {
    const c = s[i];
    if (q) {
      if (c === '"') { if (s[i + 1] === '"') { f += '"'; i++; } else q = false; } else f += c;
    } else if (c === '"') q = true;
    else if (c === ",") { row.push(f); f = ""; }
    else if (c === "\n") { row.push(f); rows.push(row); row = []; f = ""; }
    else if (c === "\r") { /* skip */ }
    else f += c;
  }
  if (f !== "" || row.length) { row.push(f); rows.push(row); }
  return rows;
}

// ---------------------------------------------------------------- page geometry (A4; inches → DXA)
const DXA = (inch) => Math.round(inch * 1440);
const A4 = { w: 8.27, h: 11.69 };
function geom(landscape) {
  const m = landscape ? 0.75 : 0.9;
  const pw = landscape ? A4.h : A4.w, ph = landscape ? A4.w : A4.h;
  return { margin: m, usableW: pw - 2 * m, usableH: ph - 2 * m - 0.5, landscape };
}
function pageProps(landscape) {
  const g = geom(landscape);
  return {
    page: {
      size: { width: DXA(A4.w), height: DXA(A4.h), orientation: landscape ? PageOrientation.LANDSCAPE : PageOrientation.PORTRAIT },
      margin: { top: DXA(g.margin), bottom: DXA(g.margin), left: DXA(g.margin), right: DXA(g.margin), footer: DXA(0.35) },
    },
  };
}
const footer = (label) => ({
  default: new Footer({
    children: [new Paragraph({
      alignment: AlignmentType.CENTER,
      children: [
        new TextRun({ text: `DRAFT ${DATE}${REVISED} — Postop AI MA (PROSPERO CRD420261500083) — ${label} — page `, font: FONT, size: 14, color: "666666" }),
        new TextRun({ children: [PageNumber.CURRENT], font: FONT, size: 14, color: "666666" }),
      ],
    })],
  }),
});

// ---------------------------------------------------------------- building blocks
const arr = (x) => (Array.isArray(x) ? x : x == null ? [] : [x]);
const para = (text, opt = {}) => new Paragraph({
  spacing: { before: opt.before ?? 0, after: opt.after ?? 80, line: opt.line ?? 252 },
  alignment: opt.align ?? AlignmentType.LEFT,
  keepNext: opt.keepNext ?? false,
  children: [new TextRun({ text, font: FONT, size: Math.round((opt.pt ?? 10) * 2), bold: !!opt.bold, italics: !!opt.italics, color: opt.color })],
});
const BORDER = { style: BorderStyle.SINGLE, size: 4, color: "808080" };
const NOBORDER = { style: BorderStyle.NONE, size: 0, color: "FFFFFF" };
const numeric = (v) => /^[\s\d.,()–\-—<>%/:;kKn=≥≤I²]*$/.test(v) && /\d/.test(v);

function makeTable(item) {
  const rows = readCSV(path.join(RES, item.csv)).filter((r) => r.length > 1 || (r.length === 1 && r[0] !== ""));
  const header = rows[0]; const body = rows.slice(1);
  const ncol = header.length;
  const g = geom(item.landscape);
  const rel = arr(item.widths).length === ncol ? arr(item.widths) : Array(ncol).fill(1);
  const tot = rel.reduce((a, b) => a + b, 0);
  const tableW = DXA(g.usableW);
  let colW = rel.map((w) => Math.floor((w / tot) * tableW));
  colW[colW.length - 1] += tableW - colW.reduce((a, b) => a + b, 0);
  const size = Math.round((item.font ?? 8) * 2);
  const sections = new Set(arr(item.section_rows));
  const cellPara = (text, bold, align) => new Paragraph({
    spacing: { before: 0, after: 0, line: 228 }, alignment: align,
    children: [new TextRun({ text, font: FONT, size, bold })],
  });
  const margins = { top: 30, bottom: 30, left: 60, right: 60 };
  const hdr = new TableRow({
    tableHeader: true, cantSplit: true,
    children: header.map((h, j) => new TableCell({
      width: { size: colW[j], type: WidthType.DXA }, margins, verticalAlign: VerticalAlign.BOTTOM,
      shading: { fill: "D9E2F3", type: ShadingType.CLEAR, color: "auto" },
      borders: { top: BORDER, bottom: BORDER, left: NOBORDER, right: NOBORDER },
      children: [cellPara(h, true, j === 0 ? AlignmentType.LEFT : AlignmentType.CENTER)],
    })),
  });
  const trs = body.map((r, i) => {
    const last = i === body.length - 1;
    const bord = { top: NOBORDER, bottom: last ? BORDER : NOBORDER, left: NOBORDER, right: NOBORDER };
    if (sections.has(i)) {
      return new TableRow({
        cantSplit: true,
        children: [new TableCell({
          width: { size: tableW, type: WidthType.DXA }, columnSpan: ncol, margins, borders: bord,
          shading: { fill: "F2F2F2", type: ShadingType.CLEAR, color: "auto" },
          children: [cellPara(r[0], true, AlignmentType.LEFT)],
        })],
      });
    }
    return new TableRow({
      cantSplit: true,
      children: header.map((_, j) => {
        const v = (r[j] ?? "").replace(/\s+$/, "");
        const lead = v.match(/^ */)[0].length;
        return new TableCell({
          width: { size: colW[j], type: WidthType.DXA }, margins, borders: bord, verticalAlign: VerticalAlign.TOP,
          children: [new Paragraph({
            spacing: { before: 0, after: 0, line: 228 }, indent: lead ? { left: 120 * Math.ceil(lead / 2) } : undefined,
            alignment: j > 0 && numeric(v) ? AlignmentType.CENTER : AlignmentType.LEFT,
            children: [new TextRun({ text: v.trimStart(), font: FONT, size })],
          })],
        });
      }),
    });
  });
  return new Table({ width: { size: tableW, type: WidthType.DXA }, columnWidths: colW, layout: TableLayoutType.FIXED, rows: [hdr, ...trs] });
}

function tableSection(item, label) {
  const children = [
    para(item.title, { bold: true, pt: 11, after: 120, keepNext: true }),
    makeTable(item),
    ...(arr(item.footnotes).map((f, i) => para(f, { pt: 7.5, before: i === 0 ? 100 : 0, after: 40, color: "333333" }))),
  ];
  return { properties: pageProps(item.landscape), footers: footer(label), children };
}

function pngSize(file) {
  const b = fs.readFileSync(file);
  return { w: b.readUInt32BE(16), h: b.readUInt32BE(20), data: b };
}
function figureSection(item, label) {
  const landscape = false;
  const g = geom(landscape);
  const im = pngSize(path.join(RES, item.png));
  const legendLines = arr(item.legend).join(" ").length / 120 + arr(item.legend).length;
  const maxH = g.usableH - 0.45 - 0.16 * legendLines;
  let w = Math.min(g.usableW, item.width_in); let h = w * im.h / im.w;
  if (h > maxH) { h = maxH; w = h * im.w / im.h; }
  const children = [
    para(item.title, { bold: true, pt: 11, after: 120, keepNext: true }),
    new Paragraph({ alignment: AlignmentType.CENTER, keepNext: true, spacing: { after: 120 },
      children: [new ImageRun({ type: "png", data: im.data, transformation: { width: Math.round(w * 96), height: Math.round(h * 96) },
        altText: { title: item.id, description: item.title, name: item.id } })] }),
    ...(arr(item.legend).map((f) => para(f, { pt: 8, after: 60, color: "333333" }))),
  ];
  return { properties: pageProps(landscape), footers: footer(label), children };
}

function coverSection(part, label, items) {
  const title = part === "main" ? "Results: main tables and figures" : "Results: supplementary tables and figures";
  const kids = [
    para("Postoperative adrenal insufficiency after unilateral adrenalectomy: systematic review and meta-analysis", { pt: 12, bold: true, after: 60 }),
    para("PROSPERO CRD420261500083", { pt: 10, after: 240 }),
    para(title, { pt: 18, bold: true, after: 120 }),
    para(man.cover_note || (`DRAFT of ${DATE} for the authors (CF, GD, NL). Built by analysis/11_results_tables_figures.R and analysis/11b_results_docx.js from the saved analysis outputs; ` +
      "every number is read from the analysis files, none is typed."), { pt: 9.5, after: 200, color: "333333" }),
    para("Contents", { pt: 11, bold: true, after: 80 }),
    ...items.map((it) => para(it.title, { pt: 9, after: items.length > 28 ? 0 : 30 })),   // long lists (supplement, 26 Nov 2026): the cover stays on one page
    para("Abbreviations: AI, adrenal insufficiency; MACS, mild autonomous cortisol secretion; CS, overt adrenal Cushing syndrome; PA, primary aldosteronism; " +
      "PHEO, phaeochromocytoma; NFA, non-functioning or other benign lesion; METS, metastasis; POD, postoperative day; DST, 1-mg dexamethasone suppression test; " +
      "CrI, credible interval; CI, confidence interval; PI, prediction interval; GLMM, generalised linear mixed model; OR, odds ratio; HR, hazard ratio; " +
      "RP, Royston–Parmar; KM, Kaplan–Meier; S-OV1/S-OV2, overlap sensitivity analyses (rules R67–R69); A1–A13, analysis choices accepted by CF (analysis log).",
      { pt: 8, before: 200, color: "333333" }),
  ];
  return { properties: pageProps(false), footers: footer(label), children: kids };
}

async function build(part, file, label) {
  const items = man.items.filter((x) => x.part === part && x.docx !== false);
  // main document: tables first, then figures (journal order: tables and figure pages after the text); supplement likewise
  const ordered = [...items.filter((x) => x.type === "table"), ...items.filter((x) => x.type === "figure")];
  const sections = [coverSection(part, label, ordered)];
  for (const it of ordered) sections.push(it.type === "table" ? tableSection(it, label) : figureSection(it, label));
  const doc = new Document({
    creator: "Claude (Anthropic) for CF", title: `Postop AI MA — ${label} (DRAFT ${DATE}${REVISED})`,
    styles: { default: { document: { run: { font: FONT, size: 20 } } } },
    sections,
  });
  const buf = await Packer.toBuffer(doc);
  fs.writeFileSync(path.join(RES, file), buf);
  console.log(`${file}: ${ordered.length} items, ${buf.length} bytes`);
}

(async () => {
  await build("main", `Results_main_tables_figures_DRAFT_${DATE}.docx`, "main tables and figures");
  await build("supplement", `Results_supplement_tables_figures_DRAFT_${DATE}.docx`, "supplement");
})();
