"""Python CLI & programmatic Typst invoice renderer/generator for nbrain-typst-mena."""
from __future__ import annotations

from decimal import Decimal
from typing import Any

LRI = "\u2066"
PDI = "\u2069"


def isolate_ltr_in_arabic(text: str) -> str:
    """Wrap numbers, IBANs, dates, and currency codes in Unicode LRI..PDI isolates for clean RTL typesetting."""
    import re
    return re.sub(r"([A-Z]{2}\d{2}[A-Z0-9]{10,30}|\d+[\d.,:/\-]*\d|\b(?:SAR|EGP|AED|BHD|OMR|JOD|USD)\b)", f"{LRI}\\1{PDI}", text)


def generate_typst_invoice_source(invoice: dict[str, Any]) -> str:
    """Generate a ready-to-compile .typ document for Saudi ZATCA, Egypt ETA, or UAE Peppol invoices."""
    items_typ = []
    subtotal = Decimal("0.00")
    for it in invoice.get("items", []):
        q = Decimal(str(it["qty"]))
        up = Decimal(str(it["unit_price"]))
        subtotal += q * up
        items_typ.append(
            f'    (name_en: "{it["name_en"]}", name_ar: "{it["name_ar"]}", qty: {q}, unit_price: {up}),'
        )
    items_block = "\n".join(items_typ)
    return f"""#import "lib.typ": mena-tax-invoice

#mena-tax-invoice(
  regime: "{invoice.get('regime', 'ZATCA Phase 2')}",
  invoice-number: "{invoice['invoice_number']}",
  seller-trn: "{invoice['seller_trn']}",
  currency: "{invoice.get('currency', 'SAR')}",
  vat-rate: {invoice.get('vat_rate', 15)},
  items: (
{items_block}
  ),
)
"""
