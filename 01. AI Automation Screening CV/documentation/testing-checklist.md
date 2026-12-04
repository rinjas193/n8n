# Testing Checklist

## Form and duplicate ID
- [ ] Form captures the configured required fields.
- [ ] `Supabase - Search ID` queries using `NIK KTP`.
- [ ] Existing NIK sets `_duplicate` to true.
- [ ] Duplicate route ends at `Ending Form - Duplicate ID`.
- [ ] New NIK continues to attachment validation.

## CV attachment validation
- [ ] Binary property `Upload_CV` is present.
- [ ] `.pdf` extension is required.
- [ ] Empty files are rejected.
- [ ] Files larger than 1 MiB are rejected.
- [ ] A valid `%PDF-` signature is required.
- [ ] Invalid file route ends at `Ending Form not Valid`.
- [ ] Valid PDF continues to Google Drive upload.

## File processing and position reference
- [ ] Google Drive upload succeeds.
- [ ] Download uses the returned Drive file ID.
- [ ] PDF text extraction returns the expected text.
- [ ] Position reference is found for the selected `Posisi yang dilamar`.

## AI and result routing
- [ ] AI Agent receives the role, education, skills, experience, minimum score,
      and extracted CV text.
- [ ] Structured Output Parser returns the expected keys.
- [ ] `If - Feedback` routes score >= 70 to Accepted.
- [ ] Score < 70 routes to Rejected.

## Database and email
- [ ] Accepted data is saved by `Supabase - Save Accepted`.
- [ ] Accepted email is sent to the intended recipient.
- [ ] Rejected data is saved by `Supabase - Save Rejected`.
- [ ] Rejected email is sent to the intended recipient.
- [ ] No real applicant data or credentials are exposed in test evidence.
