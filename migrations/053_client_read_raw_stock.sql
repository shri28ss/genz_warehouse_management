-- ============================================================
-- Migration: client read-only access to raw_stock_batches
-- Client Dashboard needs an all-time "total inward stock" widget —
-- raw_stock_batches was Operation/Admin-only until now. Adds a
-- SELECT-only policy, matching the pattern used for packaging_daily_log,
-- rto_returns, and leak_entries (migration 041).
-- ============================================================

create policy client_read_raw_stock_batches on raw_stock_batches
  for select
  using (current_role_name() = 'client'::user_role);
