#import "../lib.typ": mena-tax-invoice

#mena-tax-invoice(
  invoice-number: "ZATCA-2026-901",
  items: (
    (name_en: "NBrain Clinical Chest X-Ray AI Node", name_ar: "رخصة نظام نبض مصر لأشعة الصدر", qty: 1, unit_price: 12000.00),
    (name_en: "Saudi ZATCA Phase 2 MCP Gateway", name_ar: "بوابة الربط الضريبي المرحلة الثانية", qty: 2, unit_price: 2500.00),
  ),
  qr-payload: "AQ9OQnJhaW4gU3R1ZGlvIExMQwIPMzEwMTIyMzkzNTAwMDAz",
)
