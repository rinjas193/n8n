# Setup and Configuration

## Prerequisites

- n8n instance with permission to create workflows and credentials.
- Supabase project with the required tables, API access, and appropriate row-level security policies.
- Google Cloud project with Google Drive API and Google Docs API enabled.
- Google OAuth2 credentials configured in n8n.
- Gmail OAuth2 credentials configured in n8n.
- Source Excel workbooks, Google Docs template, and signature/stamp asset stored in your own Google Drive.

## Import sequence

1. Import `02 - Subworkflow - Customer Confirmation Filter.json`.
2. Import `03 - Error Logger - Confirmation.json`.
3. Import `04 - Master Import Data XLSX to Supabase.json`.
4. Import `01 - AR Receivable Confirmation - Create & Approve.json`.
5. Open the Execute Workflow node in the main workflow and select the imported customer-filter subworkflow.
6. Configure the error workflow in n8n workflow settings where required.

## Credentials and placeholders

The public workflow copies do not include credential objects. Create your own credentials in n8n and select them on the relevant nodes.

Search the imported workflows for placeholders:
- `[YOUR URL DATABASE]`
- `[YOUR API KEY]`
- `YOUR_N8N_DOMAIN`
- `REPLACE_APPROVAL_WEBHOOK_PATH`
- `REPLACE_WITH_SOURCE_FOLDER_ID`
- `REPLACE_WITH_SIGNATURE_STAMP_FILE_ID`
- `REPLACE_WITH_IMPORTED_SUBWORKFLOW_ID`

Use n8n credentials or environment variables for secrets; do not hardcode production API keys in Code or HTTP Request nodes.

## Testing checklist

- Test using synthetic AR data and test email addresses.
- Confirm the reporting period and quarter-end date.
- Confirm eligibility filtering and duplicate prevention.
- Confirm document merge fields and invoice table contents.
- Test both approval and rejection paths.
- Confirm PDF binary validation and email attachment.
- Test error logging with a controlled failure.
- Verify Supabase upsert conflict keys and table permissions.

Do not activate production schedules until all tests pass.
