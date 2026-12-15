const pptxgen = require("pptxgenjs");
const pptx = new pptxgen();
pptx.layout = "LAYOUT_WIDE"; // 16:9

const dark = "1F4E79";
const accent = "2E75B6";
const titleSlide = (title, lines) => {
  const s = pptx.addSlide();
  s.background = { color: dark };
  s.addText(title, { x: 0.5, y: 1.2, w: 12.3, h: 1.2, fontSize: 34, bold: true, color: "FFFFFF", align: "center" });
  if (lines && lines.length) {
    s.addText(lines.map(t => ({ text: t, options: { bullet: true } })), { x: 0.8, y: 2.8, w: 11.7, h: 4.5, fontSize: 20, color: "E8F0FE", align: "left", valign: "top", lineSpacing: 32 });
  }
  return s;
};

// Slide 1 - Title
const s1 = pptx.addSlide();
s1.background = { color: dark };
s1.addText("Rwanda Tea Cooperative Harvest & Payment Tracker\n(teaTrack)", { x: 0.5, y: 1.5, w: 12.3, h: 1.8, fontSize: 36, bold: true, color: "FFFFFF", align: "center" });
s1.addText("MUSAFIRI Arnold  20252IMA134\nINSY 8311  Database Development with PL/SQL\nInstructor: Eric Maniraguha\nGitHub: https://github.com/musafiri8/musafiri8_20252IMA134_teaTrack", { x: 0.5, y: 4.3, w: 12.3, h: 2.5, fontSize: 18, color: "E8F0FE", align: "center", lineSpacing: 28 });

// Slide 2
titleSlide("Background & Problem", [
  "Smallholder tea = key cash crop in Rwanda",
  "Hundreds of farmers deliver daily to cooperative sheds",
  "Paper-based weighing, grading, and payment",
  "Result: delayed payments, disputes, no audit trail"
]);

// Slide 3
titleSlide("Motivation", [
  "Rural income depends on timely, correct payment",
  "Real PL/SQL challenge: transactions, rules, audit",
  "Opportunity for a live dashboard + clerk app"
]);

// Slide 4
titleSlide("Objectives", [
  "Main: Build an Oracle DB + PL/SQL payment tracker",
  "1. 3NF schema (farmers, sheds, deliveries, payments, audit)",
  "2. PL/SQL procedures, functions, cursors, packages",
  "3. Triggers enforcing business rules + audit trail",
  "4. Power BI dashboard + Streamlit clerk app"
]);

// Slide 5
titleSlide("Research & Gaps", [
  "KTDA-style systems automate weighing + grading (proprietary)",
  "Academic work shows digital records improve payment timeliness",
  "Gap: no open, local cooperative-level DB with quality-adjusted payments + audit"
]);

// Slide 6
titleSlide("Data Source", [
  "Dataset: World Bank  Agriculture and Rural Development: Rwanda",
  "Link: https://data.worldbank.org/country/rwanda",
  "Size: 1,653 rows, 33 indicators, years 19602025",
  "Licence: CC BY 4.0",
  "Sample rows: data/README.md"
]);

// Slide 7
titleSlide("Solution & Innovation", [
  "Oracle PDB + PL/SQL for rules",
  "Power BI dashboard (deliveries, payments, top farmers)",
  "Streamlit clerk app calls record_delivery and compute_farmer_payment"
]);

// Slide 8 - ERD
const s8 = pptx.addSlide();
s8.addText("Planned Database (ERD)", { x: 0.5, y: 0.3, w: 12.3, h: 0.8, fontSize: 30, bold: true, color: dark, align: "center" });
const boxes = [
  ["COOPERATIVE", 0.5, 1.5], ["SHED", 3.5, 1.5], ["FARMER", 6.5, 1.5],
  ["DELIVERY", 3.5, 3.2], ["GRADE_RATE", 0.5, 3.2], ["PAYMENT_BATCH", 9.5, 1.5],
  ["PAYMENT", 9.5, 3.2], ["AUDIT_LOG", 6.5, 4.9]
];
boxes.forEach(([t, x, y]) => {
  s8.addShape(pptx.ShapeType.roundRect, { x, y, w: 2.6, h: 0.9, fill: { color: "D6E4F0" }, line: { color: accent, width: 1.5 } });
  s8.addText(t, { x, y, w: 2.6, h: 0.9, fontSize: 12, bold: true, color: dark, align: "center", valign: "middle" });
});

// Slide 9
titleSlide("PL/SQL Approach (say WHERE)", [
  "Procedure record_delivery  validates weight, inserts delivery",
  "Function fn_quality_adjust  applies grade rate",
  "Cursor  builds payment lines per farmer per period",
  "Package pkg_tea_ops  bundles delivery + payment logic",
  "Trigger  blocks double payment in same period; writes to AUDIT_LOG",
  "Exception e_double_payment  raised with RAISE_APPLICATION_ERROR"
]);

// Slide 10
titleSlide("Expected Results", [
  "Live demo: record delivery  compute payment  dashboard updates",
  "Audit log shows every payment change",
  "3NF schema + data dictionary in repo"
]);

// Slide 11
titleSlide("Future Improvements & Limitations", [
  "Limitations: synthetic/anonymized delivery records, single cooperative context",
  "Future: SMS notifications, mobile money integration, multi-cooperative"
]);

// Slide 12
titleSlide("References (APA)", [
  "Muthuri et al. (2021)",
  "NISR (2023)",
  "RAB (2022)",
  "KTDA (2023)",
  "World Bank (2023)",
  "Oracle (2024)"
]);

pptx.writeFile({ fileName: "phase0_slides.pptx" }).then(() => console.log("PPTX created"));
