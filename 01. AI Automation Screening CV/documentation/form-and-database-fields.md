# Form and Database Fields

## Recruitment Form Fields

The supplied `On form submission` node defines these fields:

| Form field | Type / requirement shown in JSON |
|---|---|
| NIK KTP | Number; required |
| Nama Lengkap | Text; required |
| Tempat Lahir | Text; required |
| Tanggal Lahir | Date; required |
| Alamat | Textarea; required |
| Agama | Text; required |
| Jenis Kelamin | Radio: Laki-laki / Perempuan; required |
| Pendidikan Terakhir / Program Studi | Text; optional |
| Posisi yang dilamar | Radio: Staff Accounting / Staff Purchasing / Staff Export Import |
| Lama Pengalaman bekerja | Text; optional |
| Skill | Textarea; required |
| Dari mana mendapatkan info lowongan pekerjaan ini ? | Radio: Linkedin / Sosial Media / Teman / Keluarga / Website Perusahaan / Lainnya; required |
| Alamat E-Mail | Email; required |
| No. Telp/WA | Number; required |
| Upload CV | File; PDF only; required |

## Supabase Usage Visible in the Workflow

- `Supabase - Search ID` queries the `NIK KTP` field using the submitted NIK.
- `Supabase - Posisition Reference` filters by `Posisi yang dilamar` and limits the result to one row.
- `Supabase - Save Accepted` inserts candidate form details, submission timestamp,
  CV link, experience requirement, minimum score, AI score, Accepted value, and
  accepted rationale.
- `Supabase - Save Rejected` inserts corresponding candidate details, score,
  Rejected value, and rejection rationale.

The supplied JSON does not include the actual Supabase table definitions or
full position-reference table schema. Confirm exact database column types and
names in the Supabase project before deployment.

## Data Minimization Note

The form collects personal attributes that are not appropriate as job-screening
criteria. The AI system prompt explicitly excludes religion, gender, age,
health/disability, race/ethnicity, marital status, and other irrelevant personal
attributes from scoring. Keep these fields out of the AI scoring prompt and
restrict access to personal data in the database.
