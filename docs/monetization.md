# BillKaro — Monetization & Revenue Projections

## Pricing Strategy

Indian SaaS pricing follows a clear pattern: start low (₹299–499) to overcome the psychological barrier, then upsell on compliance features that save real money.

### Pricing Tiers

| Tier | Monthly | Annual (20% off) |
|------|---------|-----------------|
| Free | ₹0 | ₹0 |
| Pro | ₹499 | ₹4,790 (save ₹1,198) |
| Business | ₹999 | ₹9,590 (save ₹2,398) |

**Key insight:** Offer annual plans with 20% discount. In India, annual pricing converts 2–3x better than monthly because users compare "₹4,790/year" against "₹24,000–60,000/year for a CA" and the value is immediately obvious.

---

## Revenue Projections (Conservative)

### Monthly Recurring Revenue (MRR)

| Month | Free Users | Pro Users | Business Users | MRR |
|-------|-----------|-----------|----------------|-----|
| 1 | 80 | 15 | 5 | ₹12,470 |
| 2 | 200 | 40 | 15 | ₹34,885 |
| 3 | 500 | 90 | 25 | ₹69,975 |
| 4 | 900 | 150 | 40 | ₹114,850 |
| 5 | 1,500 | 250 | 60 | ₹184,750 |
| 6 | 2,500 | 350 | 80 | ₹254,650 |
| 9 | 5,000 | 550 | 120 | ₹394,450 |
| 12 | 8,000 | 600 | 100 | ₹398,900 |

**Month 12 breakdown:**
- 600 Pro users × ₹499 = ₹299,400
- 100 Business users × ₹999 = ₹99,900
- **Total MRR: ~₹3.99 lakh**

**Annual revenue (Month 12 run rate): ₹47.9 lakh**

---

## Unit Economics

| Metric | Value |
|--------|-------|
| Average Revenue Per User (ARPU) | ₹599/month |
| Razorpay transaction fee | 2% of revenue |
| Supabase cost (at scale) | ~₹3,000–5,000/month |
| Vercel Pro | ₹2,000/month |
| Total infrastructure | ~₹8,000/month |
| **Profit margin** | **~97%** |

---

## Conversion Assumptions

- **Free → Pro conversion rate:** 10–15% (Indian SaaS benchmark: 8–12%)
- **Pro → Business upgrade:** 15–20% of Pro users
- **Monthly churn:** 3–5% (compliance tools have low churn — switching cost is high once clients are saved)
- **Annual plan uptake:** 30–40% of paying users (once offered)

---

## Razorpay Integration Details

### Subscription Billing (Your Users Pay You)
- **Razorpay Subscriptions** with UPI Autopay
- Users set up a ₹1 mandate → auto-charged monthly
- Supports 60+ UPI apps (PhonePe, Google Pay, Paytm, etc.)
- No setup fee; 2% per transaction

```javascript
// Razorpay Subscription creation
const subscription = await razorpay.subscriptions.create({
  plan_id: "plan_pro_monthly",        // Pre-create in Razorpay dashboard
  total_count: 12,                    // 12 billing cycles (1 year)
  quantity: 1,
  customer_notify: 1,
  notes: {
    user_id: user.id,
    tier: "pro"
  }
});
```

### UPI Payment Links (Your Users' Clients Pay Them)
- Generate UPI payment links embedded in invoice PDFs
- Client scans QR → pays via any UPI app → webhook triggers invoice status → "Paid"

```javascript
// Razorpay Payment Link creation
const paymentLink = await razorpay.paymentLink.create({
  amount: invoice.total_amount * 100,  // In paise
  currency: "INR",
  description: `Invoice ${invoice.invoice_number}`,
  customer: {
    name: client.name,
    email: client.email,
    contact: client.phone
  },
  notify: { sms: true, email: true },
  reminder_enable: true,
  notes: { invoice_id: invoice.id }
});
```

---

## Free Tier Limits & Upgrade Triggers

### Hard Limits (Free)
- 5 invoices per month → Paywall on 6th invoice
- 1 saved client → Paywall when adding 2nd client
- BillKaro watermark on all PDFs
- No payment tracking dashboard

### Paywall Copy That Converts
- "You've used 5/5 free invoices this month. Upgrade to Pro for unlimited invoices."
- "You're losing ₹40,000/year on CA fees. BillKaro Pro costs ₹499/month."
- "Your client just paid! 🎉 Track all payments with Pro — upgrade now."

---

## Revenue Milestones & What To Do At Each Stage

### ₹50,000 MRR (~Month 3)
- You have ~100 paying users → strong product-market fit signal
- Invest in one good blog post per week for SEO
- Start the referral program

### ₹1,00,000 MRR (~Month 4–5)
- Hire a part-time customer support person
- Launch GSTR-1 export (Business tier unlock)
- Consider a YouTube channel (Hindi GST tutorials)

### ₹2,00,000 MRR (~Month 6)
- This is ₹24 lakh/year revenue — significant side income
- Consider building a native Android app
- Explore B2B: CA firms reselling BillKaro to their clients

### ₹5,00,000 MRR (~Month 12–18)
- ₹60 lakh/year — replace a full-time salary
- Hire a full-stack developer
- Expand to adjacent products: expense tracking, ITR filing prep
- Consider funding or acqui-hire conversations
