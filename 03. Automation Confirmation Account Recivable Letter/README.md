# AR Receivable Confirmation Automation

An n8n-based automation portfolio project for quarterly Accounts Receivable (AR) balance confirmation. The solution coordinates AR data preparation, customer eligibility checks, confirmation-letter generation, approval handling, document export, email delivery, master-data import, and centralized error logging.

> **Portfolio / demo package:** credentials, private endpoints, recipient addresses, webhook hostnames, and selected Google Drive resource IDs have been replaced with placeholders. Configure your own connections and resource IDs before running the workflows. This package does not contain real customer data.

## Project goals

- Reduce repetitive preparation of quarterly AR confirmation letters.
- Apply customer eligibility rules using the confirmation history.
- Generate and populate confirmation documents from AR data.
- Support an approval decision before sending the letter.
- Import Excel master data into Supabase.
- Record workflow failures and notify the responsible team.

## Workflow components

| File | Purpose |
|---|---|
| `01 - AR Receivable Confirmation - Create & Approve.json` | Main process: period setup, AR data retrieval, customer processing, document preparation, approval, PDF/email delivery, and status updates |
| `02 - Subworkflow - Customer Confirmation Filter.json` | Checks confirmation history and groups eligible customers |
| `03 - Error Logger - Confirmation.json` | Captures workflow errors, writes an error log to Supabase, and sends an alert |
| `04 - Master Import Data XLSX to Supabase.json` | Finds Excel files in Google Drive, extracts rows, validates/normalizes data, and upserts records to Supabase |

## Architecture overview

1. **Data ingestion:** Excel files are discovered in Google Drive, downloaded, extracted, normalized, and upserted to Supabase.
2. **Period and AR preparation:** The main workflow determines the reporting quarter and retrieves AR aging records.
3. **Eligibility filtering:** The customer filter subworkflow checks confirmation history for the fiscal year and excludes customers already in blocking statuses.
4. **Document preparation:** Customer and invoice details are prepared and inserted into a Google Docs template. Signature/stamp resources are referenced through a configurable Google Drive file ID.
5. **Approval:** An approval webhook and token validation control the approval/rejection path.
6. **Delivery:** The approved confirmation document is exported as PDF, checked, emailed, and its status is updated.
7. **Monitoring:** The error logger stores execution details in Supabase and sends an email alert.

## Repository structure

```text
AR-Receivable-Confirmation-Automation/
├── README.md
├── .gitignore
├── workflow/
│   ├── 01 - AR Receivable Confirmation - Create & Approve.json
│   ├── 02 - Subworkflow - Customer Confirmation Filter.json
│   ├── 03 - Error Logger - Confirmation.json
│   └── 04 - Master Import Data XLSX to Supabase.json
├── documentation/
│   ├── architecture.md
│   ├── workflow-details.md
│   ├── setup-and-configuration.md
│   ├── data-model-and-sample-data.md
│   └── security-and-privacy.md
├── sample-data/
│   ├── Schema_table_document_sequences.sql
│   ├── Schema_table_master_email_pengirim.sql
│   ├── Schema_table_master_email_penerima.sql
│   ├── Schema_table_ar_aging.sql
│   ├── Schema_table_confirmation_letters.sql
│   ├── Schema_table_workflow_error_logs_confirmation.sql
│   ├── ar-aging-sample.csv
│   ├── master-email-sender-sample.csv
│   ├── master-email-recipient-sample.csv
│   └── sample-payload.json
└── screenshots/
    ├── workflow-01.jpg
    ├── workflow-02.jpg
    ├── workflow-03.jpg
    └── workflow-04.jpg
```

## Technology stack

- n8n workflow automation
- Supabase / PostgreSQL REST API
- Google Drive API
- Google Docs API
- Gmail OAuth2
- Excel (`.xlsx`) data ingestion
- JavaScript Code nodes

## Important setup notes

- Import the workflows into your own n8n instance.
- Create and select your own Google Drive and Gmail OAuth2 credentials.
- Replace `[YOUR URL DATABASE]` and `[YOUR API KEY]` placeholders using secure n8n credentials or environment variables.
- Replace `YOUR_N8N_DOMAIN`, approval webhook path, source folder ID, and signature/stamp file ID.
- In the main workflow, reselect the imported **Customer Confirmation Filter** subworkflow in the Execute Workflow node.
- Configure the error workflow reference in the relevant n8n workflow settings.
- Review table names, columns, filters, and Supabase policies against your own database before execution.

## Security notice

The workflow JSON files have been sanitized for public demonstration. However, always inspect exported workflow files and screenshots again before publishing. Do not upload actual AR aging files, customer names, invoice numbers, email lists, API keys, OAuth tokens, database service-role keys, approval tokens, private URLs, or production execution links.

## Screenshots

See the `screenshots/` folder for the workflow overview images supplied for this project.

## Disclaimer

This repository is a demonstration of workflow design and automation concepts. It is not connected to any live company system and contains synthetic sample data only.

