CREATE TABLE IF NOT EXISTS registrations (
  registration_id TEXT PRIMARY KEY,
  phone TEXT NOT NULL,
  payment_status TEXT NOT NULL DEFAULT 'Pending',
  activation_status TEXT NOT NULL DEFAULT 'Inactive',
  data JSONB NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE INDEX IF NOT EXISTS registrations_phone_idx ON registrations(phone);
CREATE TABLE IF NOT EXISTS processed_webhooks (
  event_id TEXT PRIMARY KEY,
  event_type TEXT NOT NULL,
  processed_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS referral_commissions (
  id BIGSERIAL PRIMARY KEY,
  registration_id TEXT NOT NULL UNIQUE REFERENCES registrations(registration_id),
  referral_code TEXT,
  referrer_name TEXT,
  amount_paise INTEGER NOT NULL DEFAULT 0,
  status TEXT NOT NULL DEFAULT 'Pending',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
