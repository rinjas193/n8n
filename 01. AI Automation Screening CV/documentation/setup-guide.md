# Setup Guide

This guide follows the supplied n8n export. It does not include credentials.

## 1. Form
- Review the form title and fields in `On form submission`.
- The CV upload field is labelled `Upload CV` and is referenced by the binary
  property `Upload_CV`.
- The form accepts `.pdf` files.

## 2. Supabase
Configure the HTTP Request nodes:
- `Supabase - Search ID`: endpoint for the candidate table and query on `NIK KTP`.
- `Supabase - Posisition Reference`: endpoint for the position-reference table,
  filtered by `Posisi yang dilamar`, with `limit=1`.
- `Supabase - Save Accepted` and `Supabase - Save Rejected`: POST to the
  appropriate table endpoint with the JSON body defined in each node.

Replace the placeholder database URL, API key, and Authorization header values
with credentials stored securely in n8n. Do not commit real values.

## 3. Google Drive
- Connect a Google Drive OAuth credential.
- Confirm the target folder configured in `Upload file`.
- The upload node names the file using the candidate name and applied position.
- `Download file` uses the uploaded file's returned `id`.

## 4. PDF extraction
- `Extract from File` is configured for PDF extraction.
- The extracted `text` is passed to the AI Agent.

## 5. AI screening
- Connect the Google Gemini credential to both Gemini model nodes.
- Review the AI Agent prompt and Structured Output Parser schema together.
- Confirm the output key casing is consistent before enabling the decision IF node.
- The decision condition is `output.Score >= 70`.

## 6. Gmail
- Connect the Gmail OAuth credential to both email nodes.
- Review the recipient, subject, message body, and any interview-booking link
  before production. See `configuration-review.md`.

## 7. Test the branches
Use the cases in `sample-data/test-scenarios.csv` and follow
`testing-checklist.md`. Use only synthetic candidate data and test email
addresses.
