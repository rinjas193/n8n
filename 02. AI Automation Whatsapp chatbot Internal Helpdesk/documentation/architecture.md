# Architecture and Workflow Design

## End-to-end message lifecycle

1. Fonnte sends an incoming WhatsApp event to the main workflow webhook.
2. `Normalize Incoming Message` extracts the sender number and message from supported payload fields.
3. `IF - Input Valid` separates valid messages from missing sender/message input.
4. The main workflow calls the `SUB - AI Agent RAG` workflow with `phone` and `question`.
5. The AI Agent searches the Supabase `knowledge_base` vector store using the `match_knowledge_base` query.
6. If the knowledge base supports an answer, the AI Agent returns a concise response. If not, it emits `NO_CONFIDENT_ANSWER`.
7. The RAG sub-workflow formats the result, writes a chat log, and sends a handoff notification when human review is required.
8. The main workflow sends the response or fallback message to the WhatsApp sender.
9. A reviewer uses the human-review link and form to submit `reviewed_by` and `reviewed_answer`.
10. The verified answer is sent to the original WhatsApp number and the chat log is updated.
11. The knowledge-learning workflow periodically selects approved answers and inserts them into the vector knowledge base.
12. Failed workflow executions can be routed to the centralized error handler.

## Workflow responsibilities

### 01 - Main WhatsApp chatbot
- Trigger: Fonnte incoming webhook (`POST`).
- Normalizes sender and message fields.
- Validates required input.
- Executes the RAG sub-workflow.
- Sends a WhatsApp response through the Fonnte send endpoint.
- Handles the main workflow's error/logging branch.

### 02 - AI Agent RAG
- Trigger: Execute Workflow input (`phone`, `question`).
- Uses an AI Agent with Gemini chat model, Supabase Vector Store tool, and per-phone memory.
- Uses the Knowledge Base as the authoritative source for internal company answers.
- Routes insufficiently supported questions to human handoff.
- Logs the conversation and returns a normalized result to the main workflow.

### 03 - Knowledge ingestion from a document
- Trigger: Manual.
- Downloads a document from Google Drive.
- Uses a binary document loader and recursive character text splitter.
- Creates embeddings with Google Gemini.
- Inserts document chunks into Supabase Vector Store.

### 04 - Approved-answer knowledge learning
- Trigger: Scheduled polling.
- Retrieves chat logs where `review_status = approved`, `knowledge_status = pending`, and `reviewed_answer` is present.
- Formats the question and approved answer into a knowledge document.
- Creates an embedding and calls the Supabase ingestion RPC.
- The database function is expected to prevent duplicates and mark the source chat log as added.

### 05 - Centralized error handler
- Trigger: n8n Error Trigger.
- Formats workflow, execution, failed-node, message, and timestamp information.
- Saves the error context to Supabase.
- Sends a notification email.
- Provides a form-based route to update the resolution state.

### 06 - Human review
- Opens a review route and redirects the reviewer to an n8n form.
- Marks the conversation as under review.
- Validates the reviewer and approved answer.
- Retrieves the WhatsApp recipient from Supabase.
- Updates review fields and sends the verified response through Fonnte.
- Updates the human-reply-sent timestamp/status.

### 07 - Chat-log deduplication
- Runs on a schedule and sends a request to a Supabase endpoint.
- The database-side routine is responsible for the actual duplicate handling.

## Important boundary

The n8n exports show the orchestration and expected request payloads. Database-side SQL functions and complete table definitions are not embedded in every workflow JSON. Configure and test those database objects separately.
