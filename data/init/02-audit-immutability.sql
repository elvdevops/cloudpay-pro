-- ================================================================
-- GeneraPay: Audit Log Immutability
-- ================================================================
-- Prevents UPDATE and DELETE on audit.logs.
-- Applied after 01-schemas.sql which creates the audit schema.
-- ================================================================

SET search_path TO audit;

-- ── Prevent UPDATE on audit.logs ─────────────────────────────
CREATE OR REPLACE FUNCTION audit.prevent_audit_update()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  RAISE EXCEPTION
    'UPDATE on audit.logs is not permitted. Audit records are immutable.'
    USING ERRCODE = 'restrict_violation';
  RETURN NULL;
END;
$$;

CREATE TRIGGER audit_logs_no_update
  BEFORE UPDATE ON audit.logs
  FOR EACH ROW
  EXECUTE FUNCTION audit.prevent_audit_update();

-- ── Prevent DELETE on audit.logs ─────────────────────────────
CREATE OR REPLACE FUNCTION audit.prevent_audit_delete()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  RAISE EXCEPTION
    'DELETE on audit.logs is not permitted. Audit records are immutable.'
    USING ERRCODE = 'restrict_violation';
  RETURN NULL;
END;
$$;

CREATE TRIGGER audit_logs_no_delete
  BEFORE DELETE ON audit.logs
  FOR EACH ROW
  EXECUTE FUNCTION audit.prevent_audit_delete();

-- ── Prevent TRUNCATE on audit.logs ───────────────────────────
CREATE OR REPLACE FUNCTION audit.prevent_audit_truncate()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
BEGIN
  RAISE EXCEPTION
    'TRUNCATE on audit.logs is not permitted.'
    USING ERRCODE = 'restrict_violation';
  RETURN NULL;
END;
$$;

CREATE TRIGGER audit_logs_no_truncate
  BEFORE TRUNCATE ON audit.logs
  FOR EACH STATEMENT
  EXECUTE FUNCTION audit.prevent_audit_truncate();

-- ── Row-Level Security: allow INSERT only ────────────────────
-- Ensures even superusers using the application role cannot delete
ALTER TABLE audit.logs ENABLE ROW LEVEL SECURITY;

CREATE POLICY audit_insert_only
  ON audit.logs
  AS PERMISSIVE
  FOR INSERT
  TO PUBLIC
  WITH CHECK (true);

CREATE POLICY audit_select_all
  ON audit.logs
  AS PERMISSIVE
  FOR SELECT
  TO PUBLIC
  USING (true);

-- No UPDATE or DELETE policies are created — denied by default.

COMMENT ON TABLE audit.logs IS
  'Immutable audit log. UPDATE, DELETE, and TRUNCATE are prevented by triggers and RLS.';
