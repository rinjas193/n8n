# Workflow Architecture

## Purpose
Automate the initial recruitment CV-screening flow from form intake to a
Supabase screening record and applicant email notification.

## Node-by-Node Flow

| Order | Exact node name | Function |
|---:|---|---|
| 1 | On form submission | Receives the recruitment application form. |
| 2 | Supabase - Search ID | Queries Supabase for the submitted `NIK KTP`. |
| 3 | Check Duplicate ID | Compares the submitted NIK with returned rows and adds `_duplicate`. |
| 4 | IF - Duplicate ID | Routes duplicate and non-duplicate submissions. |
| 5A | Ending Form - Duplicate ID | Displays a duplicate-registration completion message. |
| 5B | Filter Size Attach | Checks the `Upload_CV` binary file, PDF extension, actual size, and PDF signature. |
| 6 | IF - Check Size | Routes valid and invalid attachments. |
| 6A | Ending Form not Valid | Displays the invalid-upload completion message. |
| 6B | Upload file | Uploads the CV to the configured Google Drive folder. |
| 7 | Download file | Downloads the uploaded Drive file using its returned ID. |
| 8 | Extract from File | Extracts text from the PDF. |
| 9 | Supabase - Posisition Reference | Retrieves a position reference filtered by `Posisi yang dilamar`. |
| 10 | AI Agent | Screens the extracted CV against the role and candidate criteria. |
| 11 | Google Gemini Chat Model | Supplies the AI Agent language model. |
| 12 | Structured Output Parser | Parses the AI result into structured fields. |
| 13 | Google Gemini Chat Model1 | Supplies the parser model connection. |
| 14 | If - Feedback | Routes based on `output.Score >= 70`. |
| 15A | Supabase - Save Accepted | Inserts the applicant and accepted screening result. |
| 16A | Send a message | Sends the Accepted-path email. |
| 15B | Supabase - Save Rejected | Inserts the applicant and rejected screening result. |
| 16B | Send a message1 | Sends the Rejected-path email. |

## Flow Diagram

```mermaid
flowchart TD
    A[On form submission] --> B[Supabase - Search ID]
    B --> C[Check Duplicate ID]
    C --> D{IF - Duplicate ID}
    D -->|True| E[Ending Form - Duplicate ID]
    D -->|False| F[Filter Size Attach]
    F --> G{IF - Check Size}
    G -->|True| H[Upload file]
    H --> I[Download file]
    I --> J[Extract from File]
    J --> K[Supabase - Posisition Reference]
    K --> L[AI Agent + Gemini + Structured Output Parser]
    L --> M{If - Feedback: Score >= 70}
    M -->|True| N[Supabase - Save Accepted]
    N --> O[Send a message]
    M -->|False| P[Supabase - Save Rejected]
    P --> Q[Send a message1]
    G -->|False| R[Ending Form not Valid]
```

## File Validation Logic

The `Filter Size Attach` Code node:
- reads the binary property named `Upload_CV`;
- requires a filename ending in `.pdf`;
- reads the actual binary buffer;
- rejects empty files;
- rejects files larger than 1 MiB (1,048,576 bytes);
- checks for the `%PDF-` file signature;
- uses a fail-closed approach: validation errors set `_validFile` to false.

The `IF - Check Size` node routes on the boolean `_validFile`.

## Screening Decision

The AI Agent prompt specifies a minimum score of 70. The `If - Feedback`
condition checks `output.Score >= 70`. The prompt also instructs the model not
to use religion, race/ethnicity, gender, age, marital status, health/disability,
or other irrelevant personal characteristics as screening criteria.

The actual parser schema uses `Score`, `Alasan_diterima`, and
`Alasan_tidak_diterima`. See `configuration-review.md` for a casing mismatch
to resolve in the supplied workflow.

