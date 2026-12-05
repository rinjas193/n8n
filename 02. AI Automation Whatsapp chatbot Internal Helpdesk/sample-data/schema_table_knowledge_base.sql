
-- =====================================================
-- 1. ENABLE VECTOR EXTENSION
-- =====================================================

CREATE EXTENSION IF NOT EXISTS vector
WITH SCHEMA public;


-- =====================================================
-- 2. CREATE KNOWLEDGE_BASE TABLE IF NOT EXISTS
-- =====================================================

CREATE TABLE IF NOT EXISTS public.knowledge_base (
    id BIGINT GENERATED ALWAYS AS IDENTITY NOT NULL,
    content TEXT NOT NULL,
    metadata JSONB NOT NULL DEFAULT '{}'::JSONB,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    embedding public.vector NULL,

    CONSTRAINT knowledge_base_pkey PRIMARY KEY (id)
)
TABLESPACE pg_default;


-- =====================================================
-- 3. CREATE UNIQUE INDEX IF NOT EXISTS
-- =====================================================

CREATE UNIQUE INDEX IF NOT EXISTS knowledge_base_source_chat_log_uidx
ON public.knowledge_base
USING BTREE (
    ((metadata ->> 'source_chat_log_id'::TEXT))
)
TABLESPACE pg_default
WHERE (
    metadata ? 'source_chat_log_id'::TEXT
);
