# AI Automation WhatsApp Chatbot Internal Helpdesk

An n8n-based internal helpdesk automation that receives employee questions through WhatsApp, searches an approved internal knowledge base, responds when the retrieved information is sufficient, and routes uncertain questions to a human helpdesk reviewer.

The solution combines WhatsApp messaging, n8n sub-workflows, Supabase chat logging and vector search, Google Gemini for language and embedding tasks, human approval, and centralized error handling.

## Key capabilities

- **WhatsApp intake:** receives incoming messages through a webhook and normalizes the sender number and message text.
- **Knowledge-grounded AI responses:** an AI Agent retrieves relevant information from the Supabase `knowledge_base` vector store before answering internal SOP, policy, and process questions.
- **Confidence fallback:** when the knowledge base does not support a reliable answer, the agent returns the internal marker `NO_CONFIDENT_ANSWER`; the workflow routes the question to a human reviewer instead of guessing.
- **Human review:** reviewers open a form, verify the question and draft answer, submit the approved response, and send the verified answer back through WhatsApp.
- **Approved-answer learning:** approved human answers can be embedded and added to the knowledge base, so future responses can reuse verified information.
- **Operational logging:** conversations and workflow errors are recorded in Supabase.
- **Centralized error handling:** failed executions can be logged and sent to the technical team by email.
- **Duplicate prevention:** a scheduled Supabase maintenance workflow invokes a database-side deduplication routine.

## Architecture

```mermaid
flowchart TD
    A[WhatsApp User] --> B[Fonnte Incoming Webhook]
    B --> C[Main n8n Workflow]
    C --> D[AI Agent RAG Sub-workflow]
    D --> E[Supabase Vector Knowledge Base]
    D --> F{Supported answer?}
    F -->|Yes| G[Send WhatsApp Reply]
    F -->|No / uncertain| H[Human Review Email]
    H --> I[Human Review Form]
    I --> J[Update Supabase Chat Log]
    J --> K[Send Verified WhatsApp Reply]
    K --> L[Approved Answer Learning]
    L --> E
    C -. execution failure .-> M[Centralized Error Handler]
    M --> N[Supabase Error Log + Email Alert]
```

## Repository structure

```text
AI Automation Whatsapp Chatbot Internal Helpdesk/
├── README.md
├── workflow/
│   ├── 01 - MAIN - AI Whatsapp Chatbot Internal Helpdesk.json
│   ├── 02 - SUB - AI Agent RAG.json
│   ├── 03 - SUB - Knowledge Ingestion - Supabase Vector Store.json
│   ├── 04 - SUB - Knowledge Learning - Approved Only.json
│   ├── 05 - SUB - Centralized Workflow Error Handler.json
│   ├── 06 - SUB - Human Review - Email to Form to WhatsApp.json
│   └── 07 - Supabase Chat Logs - Approved Priority Deduplication.json
├── sample-data/
│   ├── sample_incoming_whatsapp.json
│   ├── sample_human_review.json
│   └── sample_chat_logs.csv
├── documentation/
│   ├── architecture.md
│   ├── setup-and-configuration.md
│   ├── database-and-knowledge-base.md
│   └── security-and-operations.md
└── screenshots/
    └── README.md
```

## Workflow inventory

| # | Workflow | Purpose |
|---|---|---|
| 01 | MAIN - AI WhatsApp Chatbot Internal Helpdesk | Receives WhatsApp webhook events, validates input, calls the RAG sub-workflow, sends replies, and records main-workflow errors. |
| 02 | SUB - AI Agent RAG | Runs the knowledge-grounded AI Agent, formats answer/fallback results, logs conversations, and sends handoff or system-error notifications. |
| 03 | SUB - Knowledge Ingestion - Supabase Vector Store | Downloads a source document from Google Drive, loads and splits its text, creates embeddings, and inserts document chunks into Supabase Vector Store. |
| 04 | SUB - Knowledge Learning - Approved Only | Selects approved human-reviewed chat logs, creates Gemini embeddings, and calls the database ingestion function to add verified Q&A to the knowledge base. |
| 05 | SUB - Centralized Workflow Error Handler | Captures failed executions, formats error context, saves the error record, sends an email alert, and supports updating resolution status through a form. |
| 06 | SUB - Human Review - Email to Form to WhatsApp | Opens the human-review form, validates the submission, retrieves the WhatsApp recipient, updates the chat log, sends the verified answer, and records send status. |
| 07 | Supabase Chat Logs - Approved Priority Deduplication | Runs a scheduled HTTP request to invoke the Supabase-side deduplication routine. |

## Prerequisites

- n8n instance with permission to create and execute workflows.
- WhatsApp gateway account and configured inbound webhook (the supplied workflow uses Fonnte endpoints).
- Supabase project with the required tables, vector extension, RPC functions, and API access.
- Google Gemini API credentials for chat and embeddings.
- Google Drive OAuth2 credentials if using the document-ingestion workflow.
- Gmail credentials for handoff and error notifications.
- Internal SOP, policy, and process documents approved for use in the knowledge base.

## Quick start

1. Review `documentation/setup-and-configuration.md`.
2. Import the JSON files from `workflow/` into n8n.
3. Reconnect all credentials in n8n. Credentials are deliberately not included in these exports.
4. Replace all `[YOUR ...]` placeholders and reconfigure instance-specific workflow references.
5. Prepare the Supabase schema and database functions described in `documentation/database-and-knowledge-base.md`.
6. Configure the Fonnte webhook to point to the production URL generated by the main workflow.
7. Test the complete flow with synthetic examples from `sample-data/` before enabling production triggers.
8. Configure the centralized error workflow as the error workflow in the relevant n8n workflows.

## Security notice

These workflow exports have been sanitized for repository sharing. Credential objects, credential IDs/names, instance identifiers, personal email addresses, and private self-hosted form URLs have been removed or replaced with placeholders. Review every exported JSON file before publishing. Never commit API keys, bearer tokens, passwords, service-role keys, real employee phone numbers, private documents, or production execution data.

## Important implementation notes

- The AI Agent instructions require answers about internal company information to be supported by the Supabase Knowledge Base. If evidence is insufficient, the agent should return `NO_CONFIDENT_ANSWER` so the human handoff path can be used.
- The knowledge-learning workflow is designed to process only rows marked `review_status = approved`, with `knowledge_status = pending`, and a non-empty `reviewed_answer`.
- The supplied JSON exports are sanitized templates, not a guarantee of immediate plug-and-play deployment. Instance-specific IDs, credentials, database URLs, webhook URLs, form URLs, and external service settings must be configured in your n8n environment.
- The original workflow JSON includes implementation-specific settings. Verify node versions, field mappings, and database function contracts against your own n8n and Supabase projects before production use.

## Documentation

See the `documentation/` directory for architecture, setup, database/knowledge-base requirements, and operational security guidance.
