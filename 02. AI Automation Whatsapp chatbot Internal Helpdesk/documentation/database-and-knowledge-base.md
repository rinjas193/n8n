# Database and Knowledge Base

## Supabase objects referenced by the workflows

The exports reference the following Supabase resources. Confirm exact columns, constraints, indexes, policies, and function signatures against the SQL in your own project before running the workflows.

### `public.chat_logs`

Fields directly referenced across the workflows include:

| Field | Purpose in this solution |
|---|---|
| `id` | Conversation/chat-log record identifier. |
| `phone` | WhatsApp sender/recipient number. |
| `question` | Incoming user question. |
| `answer` | AI/fallback answer recorded for the conversation. |
| `route` | Processing route, such as answered or human fallback. |
| `status` | Conversation processing status. |
| `source` | Origin of the conversation (workflow defaults to WhatsApp). |
| `review_status` | Human-review state, including pending, under review, and approved. |
| `reviewed_by` | Reviewer identity/name submitted through the form. |
| `reviewed_answer` | Human-verified answer. |
| `reviewed_at` | Time the human review was recorded. |
| `knowledge_status` | Knowledge-learning state, including pending and added. |
| `created_at` | Used for chronological retrieval in the learning workflow. |
| `human_reply_sent_at` | Timestamp/status tracking for the verified WhatsApp response, where configured. |

Some additional fields may be referenced by specific nodes or database routines. Treat this list as an implementation guide, not a complete migration script.

### `public.knowledge_base`

The RAG and ingestion workflows reference a Supabase vector store table named `knowledge_base` and a vector search function named `match_knowledge_base`.

The document ingestion workflow uses:
- Supabase Vector Store node in insert mode.
- Google Gemini embeddings.
- Default Data Loader for binary documents.
- Recursive Character Text Splitter with a configured overlap.

The approved-answer learning workflow formats each record as:

```text
Question: <question>

Approved answer: <reviewed_answer>
```

It then sends the embedding and source chat-log identifier to a Supabase RPC endpoint.

### Database functions/endpoints

The exports mention these database-side functions/contracts:

- `match_knowledge_base`: vector similarity search used by the RAG tool.
- `ingest_approved_chat`: RPC used by the approved-answer learning workflow.
- A deduplication routine invoked by workflow 07.

The exact SQL definitions are not included in the supplied workflow exports. Create or verify them separately and ensure their argument names, return shape, vector dimensions, and permissions match the n8n requests.

## Status lifecycle (conceptual)

A conversation that requires human review follows this general lifecycle:

```text
pending -> under_review -> approved
```

The learning process then selects approved rows whose knowledge status is still pending, ingests the verified Q&A, and updates the knowledge status after successful insertion.

The exact allowed values and database constraints should be aligned with the SQL implementation in your Supabase project.
