import unittest
from nbrain_typst_mena import generate_typst_invoice_source, isolate_ltr_in_arabic


class TestTypstMena(unittest.TestCase):
    def test_bidi_isolation_and_typst_codegen(self):
        s = isolate_ltr_in_arabic("إجمالي الفاتورة 1250.50 SAR للحساب SA4420000001234567891234")
        self.assertIn("\u20661250.50\u2069", s)
        self.assertIn("\u2066SAR\u2069", s)
        src = generate_typst_invoice_source(
            {
                "invoice_number": "INV-77",
                "seller_trn": "310122393500003",
                "items": [{"name_en": "AI License", "name_ar": "رخصة ذكاء اصطناعي", "qty": 2, "unit_price": "500.00"}],
            }
        )
        self.assertIn("#mena-tax-invoice(", src)
        self.assertIn('invoice-number: "INV-77"', src)


if __name__ == "__main__":
    unittest.main()
