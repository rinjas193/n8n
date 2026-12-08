# Workflow Details

## 01 — AR Receivable Confirmation - Create & Approve

The main workflow includes:
- Quarter/year configuration with `AUTO` and `TEST` modes.
- AR aging retrieval and preparation of outstanding invoice records.
- Customer iteration and lookup of sender/recipient master data.
- Confirmation letter number generation and Google Docs preparation.
- Approval webhook, approval-token validation, and approved/rejected branches.
- PDF export and binary validation before customer email delivery.
- Status updates for approval, rejection, and sent outcomes.

## 02 — Customer Confirmation Filter

This subworkflow:
- Receives input from the main workflow.
- Builds fiscal-year context from `period_end`.
- Reads confirmation history for the fiscal year.
- Blocks customers with `PENDING_APPROVAL`, `APPROVED`, or `SENT`.
- Groups remaining AR rows by customer and aggregates invoice details/outstanding amounts.

## 03 — Error Logger - Confirmation

This workflow:
- Starts from an n8n Error Trigger.
- Extracts workflow, execution, node, and error details.
- Inserts the error record into the configured Supabase table.
- Sends an email alert with the error summary and execution link when available.

## 04 — Master Import Data XLSX to Supabase

This workflow:
- Runs on a schedule and calculates the previous quarter-end reporting date.
- Lists files from configured Google Drive folders.
- Filters `.xlsx` files and processes them one at a time.
- Extracts worksheet rows, detects headers, normalizes values, validates records, and upserts them to Supabase.

> The exact node parameters and database schema must be checked against the target n8n and Supabase environments before production use.
