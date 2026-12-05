
-- =====================================================
-- 1. CREATE CHAT_LOGS TABLE IF NOT EXISTS
-- =====================================================

CREATE TABLE IF NOT EXISTS public.chat_logs (
    id BIGINT GENERATED ALWAYS AS IDENTITY NOT NULL,
    phone TEXT NOT NULL,
    question TEXT NOT NULL,
    answer TEXT NOT NULL DEFAULT ''::TEXT,
    route TEXT NOT NULL,
    status TEXT NOT NULL,
    source TEXT NOT NULL DEFAULT 'whatsapp'::TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT NOW(),
    knowledge_status TEXT NOT NULL DEFAULT 'pending'::TEXT,
    reviewed_answer TEXT NULL,
    knowledge_added_at TIMESTAMP WITH TIME ZONE NULL,
    review_status TEXT NULL,
    reviewed_by TEXT NULL,
    reviewed_at TIMESTAMP WITH TIME ZONE NULL,
    human_reply_sent_at TIMESTAMP WITH TIME ZONE NULL,

    CONSTRAINT chat_logs_pkey PRIMARY KEY (id),

    CONSTRAINT chat_logs_review_status_check
    CHECK (
        review_status IS NULL
        OR review_status = ANY (
            ARRAY[
                'pending'::TEXT,
                'under_review'::TEXT,
                'approved'::TEXT
            ]
        )
    )
)
TABLESPACE pg_default;


-- =====================================================
-- 2. CREATE INDEX: PHONE + CREATED_AT
-- =====================================================

CREATE INDEX IF NOT EXISTS idx_chat_logs_phone_created_at
ON public.chat_logs
USING BTREE (phone, created_at DESC)
TABLESPACE pg_default;


-- =====================================================
-- 3. CREATE INDEX: ROUTE + STATUS
-- =====================================================

CREATE INDEX IF NOT EXISTS idx_chat_logs_route_status
ON public.chat_logs
USING BTREE (route, status)
TABLESPACE pg_default;


-- =====================================================
-- 4. CREATE INDEX: REVIEW QUEUE
-- =====================================================

CREATE INDEX IF NOT EXISTS idx_chat_logs_review_queue
ON public.chat_logs
USING BTREE (review_status, created_at)
TABLESPACE pg_default
WHERE review_status = ANY (
    ARRAY[
        'pending'::TEXT,
        'under_review'::TEXT,
        'approved'::TEXT
    ]
);
