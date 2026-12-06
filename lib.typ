// NBrain MENA Bilingual Typst Suite (lib.typ)
// Engineered by Eng. Nadeem Mohamed Badr Eldin (https://nadeembadr.com | https://nbra.in)

/// Isolate an LTR token (amount, IBAN, TRN, DOI, timestamp, or QR code) inside an Arabic RTL paragraph.
#let ltr-token(body) = text(dir: ltr, font: ("JetBrains Mono", "DejaVu Sans Mono"), body)

/// Render a bilingual Saudi ZATCA / Egypt ETA / UAE Peppol PINT-AE compliant Tax Invoice header & line-item table.
#let mena-tax-invoice(
  regime: "ZATCA Phase 2 (KSA 15% VAT)",
  invoice-number: "INV-2026-0001",
  issue-date: "2026-12-06T02:30:00Z",
  seller-ar: "شركة إن برين للأنظمة والذكاء الاصطناعي",
  seller-en: "NBrain AI & Enterprise Systems",
  seller-trn: "310122393500003",
  buyer-ar: "مستشفى النخبة التخصصي",
  buyer-en: "Elite Specialist Hospital",
  buyer-trn: "300988776600003",
  currency: "SAR",
  vat-rate: 15,
  items: (),
  qr-payload: "",
) = {
  set page(paper: "a4", margin: (x: 18mm, y: 18mm))
  set text(font: ("IBM Plex Sans Arabic", "Cairo", "Arial"), size: 10pt)

  grid(
    columns: (1fr, 1fr),
    gutter: 12pt,
    align(left)[
      *#seller-en* \
      Tax / VAT ID: #ltr-token(seller-trn) \
      Invoice: #ltr-token(invoice-number) \
      Issued: #ltr-token(issue-date) \
      Regime: #regime
    ],
    align(right)[
      #set text(dir: rtl, lang: "ar")
      *فاتورة ضريبية — Tax Invoice* \
      *#seller-ar* \
      الرقم الضريبي: #ltr-token(seller-trn) \
      العميل: #buyer-ar (#buyer-en)
    ]
  )

  line(length: 100%, stroke: 0.6pt + rgb("#38bdf8"))

  let subtotal = items.fold(0.0, (acc, it) => acc + (it.at("qty") * it.at("unit_price")))
  let vat_amt = calc.round(subtotal * (vat-rate / 100.0), digits: 2)
  let grand_total = calc.round(subtotal + vat_amt, digits: 2)

  table(
    columns: (2.2fr, 2.2fr, 0.8fr, 1.1fr, 1.2fr),
    inset: 7pt,
    align: (left, right, center, right, right),
    [*Item (EN)*], [*البيان (AR)*], [*Qty*], [*Unit (#currency)*], [*Total (#currency)*],
    ..items.map(it => (
      it.at("name_en"),
      text(dir: rtl, lang: "ar", it.at("name_ar")),
      ltr-token(str(it.at("qty"))),
      ltr-token(str(it.at("unit_price"))),
      ltr-token(str(calc.round(it.at("qty") * it.at("unit_price"), digits: 2))),
    )).flatten()
  )

  align(right)[
    #table(
      columns: (auto, auto),
      inset: 6pt,
      [Subtotal (Excl. VAT) / الإجمالي قبل الضريبة:], [#ltr-token(str(calc.round(subtotal, digits: 2)) + " " + currency)],
      [VAT (#str(vat-rate)%) / ضريبة القيمة المضافة:], [#ltr-token(str(vat_amt) + " " + currency)],
      [*Grand Total / الإجمالي المستحق:*], [*#ltr-token(str(grand_total) + " " + currency)*],
    )
  ]

  if qr-payload != "" [
    #v(8pt)
    *Cryptographic TLV / Peppol / ETA Payload:* #ltr-token(qr-payload)
  ]
}

/// Bilingual IEEE / MENA University Research Paper wrapper with Arabic + English Dual Abstracts.
#let mena-academic-paper(
  title-en: "",
  title-ar: "",
  author-en: "Nadeem Mohamed Badr Eldin",
  orcid: "0009-0005-5836-2631",
  affiliation: "NBrain Research Lab (nbra.in)",
  abstract-en: [],
  abstract-ar: [],
  body,
) = {
  set page(paper: "a4", margin: 20mm)
  align(center)[
    #text(size: 16pt, weight: "bold", title-en) \
    #v(4pt)
    #text(dir: rtl, lang: "ar", size: 14pt, weight: "bold", title-ar) \
    #v(6pt)
    *#author-en* (ORCID: #ltr-token(orcid)) — #affiliation
  ]
  v(10pt)
  grid(
    columns: (1fr, 1fr),
    gutter: 14pt,
    [*Abstract* — #abstract-en],
    [#set text(dir: rtl, lang: "ar"); *الملخص* — #abstract-ar]
  )
  line(length: 100%, stroke: 0.5pt + gray)
  body
}
