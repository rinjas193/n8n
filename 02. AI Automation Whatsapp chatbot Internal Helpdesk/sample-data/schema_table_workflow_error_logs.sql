
-- =====================================================
-- 1. CREATE WORKFLOW ERROR LOGS TABLE IF NOT EXISTS
-- =====================================================

CREATE TABLE IF NOT EXISTS public.workflow_error_logs (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    workflow_name TEXT,
    workflow_id TEXT,
    execution_id TEXT,
    failed_node TEXT,
    error_message TEXT,

    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    resolved BOOLEAN NOT NULL DEFAULT FALSE,

    resolved_at TIMESTAMPTZ,
    resolved_by TEXT,
    resolution_notes TEXT,

    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);


-- =====================================================
-- 2. CREATE INDEXES IF NOT EXISTS
-- =====================================================

-- Sort error logs by newest first
CREATE INDEX IF NOT EXISTS idx_workflow_error_logs_created_at
ON public.workflow_error_logs
USING BTREE (created_at DESC);


-- Filter unresolved errors
CREATE INDEX IF NOT EXISTS idx_workflow_error_logs_resolved
ON public.workflow_error_logs
USING BTREE (resolved);


-- Search by workflow ID
CREATE INDEX IF NOT EXISTS idx_workflow_error_logs_workflow_id
ON public.workflow_error_logs
USING BTREE (workflow_id);


-- Search by execution ID
CREATE INDEX IF NOT EXISTS idx_workflow_error_logs_execution_id
ON public.workflow_error_logs
USING BTREE (execution_id);


-- =====================================================
-- 3. CREATE UPDATED_AT FUNCTION
-- =====================================================

CREATE OR REPLACE FUNCTION public.update_workflow_error_logs_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;


-- =====================================================
-- 4. CREATE UPDATED_AT TRIGGER IF NOT EXISTS
-- =====================================================

DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1
        FROM pg_trigger
        WHERE tgname = 'workflow_error_logs_updated_at_trigger'
          AND tgrelid = 'public.workflow_error_logs'::regclass
          AND NOT tgisinternal
    ) THEN
        CREATE TRIGGER workflow_error_logs_updated_at_trigger
        BEFORE UPDATE ON public.workflow_error_logs
        FOR EACH ROW
        EXECUTE FUNCTION public.update_workflow_error_logs_updated_at();
    END IF;
END;
$$;
