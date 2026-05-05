# BillKaro — Product Guide

## Executive Summary

BillKaro is a dead-simple GST invoicing web app built specifically for Indian freelancers — designers, developers, writers, consultants, YouTubers, and creators who earn over ₹20 lakh/year and are legally required to file GST.

Unlike bloated accounting software built for shopkeepers and enterprises, BillKaro does one thing and does it perfectly: **help freelancers create GST-compliant invoices in under 60 seconds**, track payments, and generate CA-ready tax reports.

- **Revenue Model:** Freemium — Free (5 invoices/month), Pro ₹499/month, Business ₹999/month
- **Build Time:** 4–6 weeks using vibe coding tools. Zero budget required.
- **Revenue Target:** ₹2 lakh MRR within 6 months; ₹3.5 lakh MRR within 12 months.

---

## Why This Idea Will Work in India

### The Compliance Trigger
GST invoicing is **not optional**. It is a legal requirement. Under the CGST Act, any freelancer with aggregate annual turnover exceeding ₹20 lakh (₹10 lakh in North Eastern states) must register for GST and issue compliant invoices.

Your customers are not choosing between "do I want this app?" and "do I not?" They are choosing between painful spreadsheets or ₹499/month for effortless compliance.

### The Market Size
- **15 million+** Indian freelancers required to file GST
- Even capturing **0.05%** (7,500 users) at ₹499/month = **₹37.4 lakh MRR**

### Pain Points (From Real Freelancers)

1. **Invoice formatting hell** — Rule 46 of CGST requires 16 mandatory fields. Missing even one (like Place of Supply or SAC code) can make the invoice legally invalid.

2. **GSTR-ITR mismatch terror** — If gross receipts in ITR don't match GSTR-3B filings, the CBDT sends a scrutiny notice.

3. **TDS confusion** — Clients deduct 10% TDS before paying, but the freelancer owes GST on the full invoice amount, creating cash flow gaps.

4. **International client complexity** — Export of services requires zero-rated invoices, LUT bonds, and FIRA certificates. Most freelancers billing US/UK clients get this wrong.

5. **Overpriced CAs for basic work** — Freelancers pay ₹2,000–5,000/month to CAs primarily for invoice formatting and GST filing.

6. **Payment chasing** — No easy way to track which invoices are paid vs. outstanding.

---

## Core Experience: The 60-Second Invoice

The entire product philosophy: a freelancer should go from "I need to send an invoice" to "invoice sent on WhatsApp" in **under 60 seconds**.

### Flow:
1. **Select client** — Pick from saved clients (name, GSTIN, address auto-fill) or add new one
2. **Choose service type** — "Web Development", "Content Writing", "Design" etc. SAC code auto-fills
3. **Enter amount** — Type the fee. GST (18%) auto-calculates. CGST/SGST or IGST splits based on Place of Supply
4. **Review & send** — Beautiful PDF generated instantly. Share via WhatsApp, email, or download. Invoice number auto-increments.

No 15-step setup wizard. No accounting jargon. No "ledger" or "journal entry."

---

## Feature Deep Dives

### 1. Smart SAC Code Engine
BillKaro's secret weapon. A curated database of freelancer service types mapped to correct SAC codes:

| Service | SAC Code | GST Rate |
|---------|----------|----------|
| Web Development | 998314 | 18% |
| Content Writing | 998439 | 18% |
| Graphic Design | 998392 | 18% |
| Video Editing | 998391 | 18% |
| Digital Marketing | 998361 | 18% |
| Consulting | 998311 | 18% |
| Photography | 999000 | 18% |
| Music Production | 999261 | 18% |

### 2. Smart GST Split (CGST/SGST vs IGST)

The GST split depends on the **Place of Supply**:

- **Same state** (e.g., freelancer in Maharashtra, client in Maharashtra): **9% CGST + 9% SGST = 18%**
- **Different state** (e.g., freelancer in Karnataka, client in Delhi): **18% IGST**
- **Export** (client outside India): **0% with LUT**, or 18% IGST with refund claim

BillKaro auto-detects based on GSTIN state code. Zero manual calculation.

### 3. WhatsApp Invoice Delivery
BillKaro generates a beautiful PDF and lets users share it directly to a client's WhatsApp with one tap — including a **UPI payment link** embedded in the invoice. The client can literally pay by scanning a QR code on the invoice PDF.

### 4. Payment Tracking Dashboard
Color-coded invoice status:
- 🟢 **Green** — Paid
- 🟡 **Yellow** — Pending  
- 🔴 **Red** — Overdue (with automated WhatsApp payment reminders)

### 5. GSTR-1 Export (Business Tier)
Generates a GSTR-1 ready JSON file at end of each month that can be directly uploaded to the GST portal. Includes:
- All B2B invoices with correct GSTIN mapping
- B2C aggregate data
- HSN/SAC summary
- Document series tracking

This single feature replaces what CAs charge ₹2,000–5,000/month for.

---

## Feature Breakdown by Tier

### Free Tier
- 5 invoices/month
- 1 saved client
- GST invoice with all 16 mandatory fields
- Auto SAC codes
- Smart CGST/SGST/IGST split
- PDF download
- WhatsApp sharing
- "Created with BillKaro.in" watermark

### Pro Tier — ₹499/month
Everything in Free, plus:
- Unlimited invoices
- Unlimited clients
- Payment status tracking (paid/pending/overdue)
- UPI payment links on invoices
- Custom branding (logo, colors, footer)
- Recurring invoice templates
- Monthly GST summary report
- No watermark

### Business Tier — ₹999/month
Everything in Pro, plus:
- GSTR-1 JSON export
- TDS received tracker with reconciliation
- Multi-currency invoicing (for international clients)
- Zero-rated export invoice template with LUT
- Priority support

---

## 16 Mandatory GST Invoice Fields (Rule 46 CGST)

Every BillKaro invoice automatically includes all 16 mandatory fields:

1. Name, address, GSTIN of supplier
2. Nature of tax (tax invoice / bill of supply)
3. Sequential invoice number
4. Date of invoice
5. Name, address, GSTIN of recipient
6. HSN/SAC code
7. Description of goods/services
8. Quantity (if applicable)
9. Unit of measurement
10. Total value of supply
11. Taxable value of supply
12. Rate of tax (CGST, SGST, IGST, cess)
13. Amount of tax
14. Place of supply (state code)
15. Signature of supplier
16. Reverse charge applicability

---

## Competitive Positioning

| Feature | BillKaro | Vyapar | Zoho Books | Refrens | ClearTax |
|---------|---------|--------|------------|---------|----------|
| Freelancer-focused | ✅ | ❌ | ❌ | Partial | ❌ |
| Auto SAC codes | ✅ | ❌ | Manual | ❌ | ❌ |
| Smart GST split | ✅ | ✅ | ✅ | Partial | ❌ |
| WhatsApp delivery | ✅ | ✅ | ❌ | ❌ | ❌ |
| UPI payment links | ✅ | ✅ | ❌ | ❌ | ❌ |
| GSTR-1 export | ✅ | ✅ | ✅ | ❌ | ✅ |
| Price/month | ₹499 | ₹599 | ₹749 | ₹999 | ₹399 |
| Mobile-first PWA | ✅ | App only | ❌ | ❌ | ❌ |

**BillKaro's moat:** Auto SAC codes + smart GST split + WhatsApp delivery + UPI payment links + GSTR-1 export — no single competitor offers all of these today with a freelancer-first UX.

---

## Why PWA, Not Native App

BillKaro launches as a **Progressive Web App (PWA)**:

- No Google Play (₹2,100) or Apple (₹8,300/yr) developer fees
- Can be "installed" on home screen, looks identical to native apps
- Works offline — critical for freelancers with spotty internet in tier-2/3 cities
- No app store review delays — push updates instantly
- Shareable via URL
- Lower storage requirement — important for storage-constrained Indian phones

Go native only after reaching ₹1 lakh+ MRR.
