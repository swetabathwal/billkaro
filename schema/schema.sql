-- ============================================================
-- BillKaro — Supabase Database Schema
-- All tables use Row Level Security (RLS)
-- Run this in your Supabase SQL Editor
-- ============================================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ============================================================
-- USERS TABLE
-- Extended profile on top of Supabase Auth
-- ============================================================
CREATE TABLE users (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT NOT NULL,
  full_name TEXT,
  business_name TEXT,                    -- "Sweta Bathwal Designs" or company name
  gstin TEXT,                            -- 15-character GST Identification Number
  pan TEXT,                              -- PAN number for TDS reconciliation
  address_line1 TEXT,
  address_line2 TEXT,
  city TEXT,
  state TEXT,                            -- e.g., "Maharashtra"
  state_code TEXT,                       -- e.g., "27" (used for Place of Supply logic)
  pincode TEXT,
  phone TEXT,
  bank_name TEXT,
  bank_account_number TEXT,
  bank_ifsc TEXT,
  upi_id TEXT,                           -- e.g., "sweta@okaxis" for payment links
  logo_url TEXT,                         -- Stored in Supabase Storage
  invoice_prefix TEXT DEFAULT 'INV',    -- e.g., "SB" → SB-2024-001
  invoice_footer TEXT,                   -- Custom footer text on invoices
  subscription_tier TEXT DEFAULT 'free' CHECK (subscription_tier IN ('free', 'pro', 'business')),
  subscription_start_date TIMESTAMPTZ,
  subscription_end_date TIMESTAMPTZ,
  razorpay_customer_id TEXT,             -- Razorpay customer ID for subscriptions
  razorpay_subscription_id TEXT,
  invoice_count_this_month INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- RLS: Users can only read/write their own profile
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own profile"
  ON users FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update own profile"
  ON users FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can insert own profile"
  ON users FOR INSERT WITH CHECK (auth.uid() = id);


-- ============================================================
-- CLIENTS TABLE
-- Saved client/customer profiles
-- ============================================================
CREATE TABLE clients (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  name TEXT NOT NULL,                    -- Client/company name
  gstin TEXT,                            -- Client's GSTIN (null for B2C)
  email TEXT,
  phone TEXT,
  address_line1 TEXT,
  address_line2 TEXT,
  city TEXT,
  state TEXT,
  state_code TEXT,                       -- e.g., "07" for Delhi
  pincode TEXT,
  country TEXT DEFAULT 'India',
  currency TEXT DEFAULT 'INR',           -- 'INR', 'USD', 'GBP', 'EUR' etc.
  pan TEXT,                              -- For TDS reconciliation
  tds_applicable BOOLEAN DEFAULT FALSE,  -- Does this client deduct TDS?
  tds_rate DECIMAL(5,2) DEFAULT 10.00,   -- Default TDS rate (10%)
  notes TEXT,
  is_active BOOLEAN DEFAULT TRUE,
  total_billed DECIMAL(12,2) DEFAULT 0,  -- Running total for this client
  total_paid DECIMAL(12,2) DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- RLS
ALTER TABLE clients ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can CRUD own clients"
  ON clients FOR ALL USING (auth.uid() = user_id);

-- Index for fast lookup
CREATE INDEX idx_clients_user_id ON clients(user_id);
CREATE INDEX idx_clients_gstin ON clients(gstin) WHERE gstin IS NOT NULL;


-- ============================================================
-- INVOICES TABLE
-- Core invoice records
-- ============================================================
CREATE TABLE invoices (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  client_id UUID NOT NULL REFERENCES clients(id),

  -- Invoice identification
  invoice_number TEXT NOT NULL,          -- e.g., "INV-2024-001"
  invoice_date DATE NOT NULL DEFAULT CURRENT_DATE,
  due_date DATE,                         -- Payment due date

  -- Service details
  service_type TEXT,                     -- e.g., "Web Development"
  sac_code TEXT,                         -- e.g., "998314"
  description TEXT,                      -- Invoice description/scope

  -- Financial values (all in paise precision, stored as DECIMAL)
  subtotal DECIMAL(12,2) NOT NULL,       -- Pre-tax amount
  discount_percent DECIMAL(5,2) DEFAULT 0,
  discount_amount DECIMAL(12,2) DEFAULT 0,
  taxable_amount DECIMAL(12,2) NOT NULL, -- subtotal - discount

  -- GST breakdown
  gst_type TEXT CHECK (gst_type IN ('cgst_sgst', 'igst', 'zero_rated', 'exempt')),
  cgst_rate DECIMAL(5,2) DEFAULT 0,
  cgst_amount DECIMAL(12,2) DEFAULT 0,
  sgst_rate DECIMAL(5,2) DEFAULT 0,
  sgst_amount DECIMAL(12,2) DEFAULT 0,
  igst_rate DECIMAL(5,2) DEFAULT 0,
  igst_amount DECIMAL(12,2) DEFAULT 0,
  total_tax DECIMAL(12,2) DEFAULT 0,

  -- TDS
  tds_rate DECIMAL(5,2) DEFAULT 0,
  tds_amount DECIMAL(12,2) DEFAULT 0,   -- TDS deducted by client

  -- Total
  total_amount DECIMAL(12,2) NOT NULL,  -- Grand total (before TDS)
  amount_receivable DECIMAL(12,2),       -- total_amount - tds_amount

  -- Currency
  currency TEXT DEFAULT 'INR',
  exchange_rate DECIMAL(10,4) DEFAULT 1, -- For multi-currency invoices

  -- Place of Supply
  place_of_supply TEXT,                  -- State name
  place_of_supply_code TEXT,             -- State code e.g., "07"
  is_export BOOLEAN DEFAULT FALSE,       -- Is this an export invoice?
  lut_number TEXT,                       -- Letter of Undertaking (for exports)

  -- Status
  status TEXT DEFAULT 'draft' CHECK (status IN ('draft', 'sent', 'paid', 'partially_paid', 'overdue', 'cancelled')),
  payment_date DATE,
  payment_mode TEXT,                     -- 'upi', 'bank_transfer', 'cash', 'cheque'
  payment_reference TEXT,                -- UTR / transaction ID
  amount_paid DECIMAL(12,2) DEFAULT 0,

  -- Reminders
  reminder_count INTEGER DEFAULT 0,
  last_reminder_sent_at TIMESTAMPTZ,

  -- PDF
  pdf_url TEXT,                          -- Supabase Storage URL
  is_recurring BOOLEAN DEFAULT FALSE,
  recurring_interval TEXT,               -- 'monthly', 'quarterly', 'yearly'
  recurring_next_date DATE,
  parent_invoice_id UUID REFERENCES invoices(id),

  -- Metadata
  notes TEXT,                            -- Internal notes (not on invoice)
  terms TEXT,                            -- Payment terms shown on invoice
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),

  -- Constraints
  UNIQUE(user_id, invoice_number)
);

-- RLS
ALTER TABLE invoices ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can CRUD own invoices"
  ON invoices FOR ALL USING (auth.uid() = user_id);

-- Indexes
CREATE INDEX idx_invoices_user_id ON invoices(user_id);
CREATE INDEX idx_invoices_client_id ON invoices(client_id);
CREATE INDEX idx_invoices_status ON invoices(status);
CREATE INDEX idx_invoices_invoice_date ON invoices(invoice_date);


-- ============================================================
-- LINE ITEMS TABLE
-- Individual line items within an invoice
-- ============================================================
CREATE TABLE line_items (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  invoice_id UUID NOT NULL REFERENCES invoices(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,

  description TEXT NOT NULL,             -- Item description
  sac_code TEXT,                         -- SAC code for this line item
  quantity DECIMAL(10,3) DEFAULT 1,
  unit TEXT DEFAULT 'nos',               -- 'hours', 'days', 'nos', 'words', etc.
  rate DECIMAL(12,2) NOT NULL,           -- Rate per unit
  amount DECIMAL(12,2) NOT NULL,         -- quantity × rate

  -- Item-level tax (can differ per line item)
  gst_rate DECIMAL(5,2) DEFAULT 18.00,
  cgst_rate DECIMAL(5,2) DEFAULT 9.00,
  cgst_amount DECIMAL(12,2) DEFAULT 0,
  sgst_rate DECIMAL(5,2) DEFAULT 9.00,
  sgst_amount DECIMAL(12,2) DEFAULT 0,
  igst_rate DECIMAL(5,2) DEFAULT 0,
  igst_amount DECIMAL(12,2) DEFAULT 0,

  sort_order INTEGER DEFAULT 0,

  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- RLS
ALTER TABLE line_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can CRUD own line items"
  ON line_items FOR ALL USING (auth.uid() = user_id);

CREATE INDEX idx_line_items_invoice_id ON line_items(invoice_id);


-- ============================================================
-- SAC CODES TABLE
-- Master list of SAC codes for freelancer services
-- ============================================================
CREATE TABLE sac_codes (
  id SERIAL PRIMARY KEY,
  service_name TEXT NOT NULL,            -- Display name e.g., "Web Development"
  service_category TEXT,                 -- e.g., "Technology", "Creative", "Consulting"
  sac_code TEXT NOT NULL,
  description TEXT,                      -- Official SAC description
  gst_rate DECIMAL(5,2) DEFAULT 18.00,
  is_popular BOOLEAN DEFAULT FALSE,      -- Show in quick-select
  sort_order INTEGER DEFAULT 0
);

-- Public read access (no RLS needed — this is reference data)
ALTER TABLE sac_codes ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Anyone can read SAC codes" ON sac_codes FOR SELECT USING (true);


-- ============================================================
-- PAYMENT REMINDERS TABLE
-- Track automated reminder sends
-- ============================================================
CREATE TABLE payment_reminders (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  invoice_id UUID NOT NULL REFERENCES invoices(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
  reminder_type TEXT CHECK (reminder_type IN ('whatsapp', 'email', 'sms')),
  sent_at TIMESTAMPTZ DEFAULT NOW(),
  status TEXT DEFAULT 'sent' CHECK (status IN ('sent', 'failed', 'delivered')),
  message_preview TEXT
);

ALTER TABLE payment_reminders ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can view own reminders"
  ON payment_reminders FOR ALL USING (auth.uid() = user_id);


-- ============================================================
-- FUNCTIONS & TRIGGERS
-- ============================================================

-- Auto-update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_clients_updated_at BEFORE UPDATE ON clients
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

CREATE TRIGGER update_invoices_updated_at BEFORE UPDATE ON invoices
  FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();


-- Auto-generate invoice number
CREATE OR REPLACE FUNCTION generate_invoice_number(p_user_id UUID)
RETURNS TEXT AS $$
DECLARE
  v_prefix TEXT;
  v_year TEXT;
  v_count INTEGER;
  v_invoice_number TEXT;
BEGIN
  SELECT COALESCE(invoice_prefix, 'INV') INTO v_prefix
  FROM users WHERE id = p_user_id;

  v_year := TO_CHAR(NOW(), 'YYYY');

  SELECT COUNT(*) + 1 INTO v_count
  FROM invoices
  WHERE user_id = p_user_id
    AND EXTRACT(YEAR FROM invoice_date) = EXTRACT(YEAR FROM NOW());

  v_invoice_number := v_prefix || '-' || v_year || '-' || LPAD(v_count::TEXT, 3, '0');
  RETURN v_invoice_number;
END;
$$ LANGUAGE plpgsql;
