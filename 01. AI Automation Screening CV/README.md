# AI Automation Screening CV

## Project Overview

AI Automation Screening CV is an n8n-based recruitment workflow. It receives candidate applications, checks duplicate NIK KTP values, validates uploaded CV files, extracts PDF text, retrieves position-reference data from Supabase, and uses a Google Gemini-powered AI Agent to support initial CV screening. The result is saved to Supabase and an email is sent through Gmail.

## Workflow Process

1. **On form submission** receives the recruitment application.
2. **Supabase - Search ID** searches for the submitted `NIK KTP`.
3. **Check Duplicate ID** compares the submitted ID with the search result.
4. **IF - Duplicate ID** routes the application:
   - True: `Ending Form - Duplicate ID`.
   - False: `Filter Size Attach`.
5. **Filter Size Attach** validates the uploaded file in binary property `Upload_CV`:
   - Filename must end in `.pdf`.
   - File must not be empty.
   - Actual file size must not exceed 1 MiB (1,048,576 bytes).
   - File content must contain the PDF signature `%PDF-`.
6. **IF - Check Size** routes the file:
   - True: continue to Google Drive.
   - False: `Ending Form not Valid`.
7. **Upload file** uploads the CV to Google Drive.
8. **Download file** downloads the uploaded file using its returned ID.
9. **Extract from File** extracts text from the PDF.
10. **Supabase - Posisition Reference** retrieves a position reference matching `Posisi yang dilamar`.
11. **AI Agent** evaluates the extracted CV against the submitted position, education, skills, experience, and position reference. It is connected to Google Gemini Chat Model and Structured Output Parser.
12. **If - Feedback** checks whether `output.Score >= 70`:
    - True: `Supabase - Save Accepted` then `Send a message`.
    - False: `Supabase - Save Rejected` then `Send a message1`.

## Workflow Diagram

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
    J --> K[Supabase - Position Reference]
    K --> L[AI Agent: Gemini + Structured Output Parser]
    L --> M{If - Feedback: Score >= 70}
    M -->|True| N[Supabase - Save Accepted]
    N --> O[Gmail: Send Accepted message]
    M -->|False| P[Supabase - Save Rejected]
    P --> Q[Gmail: Send Rejected message]
    G -->|False| R[Ending Form not Valid]
```

## Form Fields

The supplied form defines these fields:

- NIK KTP
- Nama Lengkap
- Tempat Lahir
- Tanggal Lahir
- Alamat
- Agama
- Jenis Kelamin
- Pendidikan Terakhir / Program Studi
- Posisi yang dilamar
- Lama Pengalaman bekerja
- Skill
- Dari mana mendapatkan info lowongan pekerjaan ini?
- Alamat E-Mail
- No. Telp/WA
- Upload CV

The CV upload field accepts PDF files.

## AI Screening

The AI Agent prompt specifies a score from 0 to 100 and a minimum screening score of 70. It asks the model to compare job-related qualifications and not to use personal attributes unrelated to the job, including religion, race/ethnicity, gender, age, marital status, or health/disability, as screening criteria.

The parser example defines `Score`, `Alasan_diterima`, and `Alasan_tidak_diterima`. See **Configuration Items to Verify** below for an output-key inconsistency in the supplied export.

## Technology Stack

| Technology | Purpose |
|---|---|
| n8n | Workflow automation |
| Supabase | Duplicate ID lookup, position reference lookup, and result storage |
| Google Drive | CV upload and download |
| Google Gemini | AI-assisted CV evaluation |
| Structured Output Parser | Structures AI output |
| Gmail | Accepted and Rejected email notifications |

## Repository Structure

```text
01. AI Automation Screening CV/
├── README.md
├── workflow/
│   └── AI Automation Screening CV.json
├── documentation/
│   ├── architecture.md
│   ├── form-and-database-fields.md
│   ├── setup-guide.md
│   ├── testing-checklist.md
│   └── configuration-review.md
├── screenshots/
│   └── workflow-overview.png
└── sample-data/
    ├── applicant_records_schema_table.sql
    ├── test-scenarios.json
    ├── test-scenarios.csv
    └── position-reference-examples.json
```

## Sample Test Scenarios

The `sample-data/` folder contains fictional examples for:

1. A new candidate with a valid PDF.
2. A candidate whose NIK KTP already exists.
3. A PDF larger than the configured 1 MiB limit.
4. A file with a `.pdf` extension but an invalid PDF signature.

The sample filenames are not actual CV documents. Use synthetic PDF files when testing binary validation.

## Setup Requirements

Configure the following in your n8n environment:

- Supabase REST API URLs, table endpoints, API key, and Authorization headers.
- Google Drive OAuth credential and destination folder.
- Google Gemini credential and model configuration.
- Gmail OAuth credential, recipients, subjects, and message content.
- Actual Supabase table and column names.
- Position-reference records for the job positions.

The supplied export contains placeholders for some Supabase connection values. Replace them in your n8n instance. Do not commit secrets to GitHub.

## Configuration Items to Verify

1. **AI output key consistency:** the AI Agent system prompt requests lowercase `score`, `alasan_diterima`, and `alasan_tidak_diterima`, while the Structured Output Parser example and decision IF node use `Score` and capitalized rationale keys. Make the prompt, parser schema, IF condition, and Supabase mappings consistent before production.
2. **Rejected email recipient:** the `Send a message1` node contains a fixed recipient address (`[EMAIL ADDRESS`). Confirm whether this is intentional or whether the email should go to the applicant's `Alamat E-Mail`.
3. **Optional form fields:** `Posisi yang dilamar` and `Lama Pengalaman bekerja` are used in the AI prompt but are not marked required in the supplied form configuration. Confirm the expected behavior when either is missing.
4. **Supabase schema and permissions:** confirm actual table names, column names, REST paths, and access policies.

## Privacy and Security

This form collects personal information, including NIK KTP, birth details, address, religion, gender, email, and phone number.

- Do not publish real CVs or applicant records.
- Use fictional data in sample files and screenshots.
- Never commit API keys, Authorization tokens, OAuth credentials, or other secrets.
- Restrict access to applicant records in Supabase and Google Drive.
- Keep AI screening focused on job-related qualifications and review outcomes under the organization's recruitment policies.

## Disclaimer

This project demonstrates an automated initial CV-screening workflow. AI scores are decision-support outputs and should be reviewed in accordance with the organization's recruitment policies and applicable laws. Configure and test the workflow in the target environment before production use.
