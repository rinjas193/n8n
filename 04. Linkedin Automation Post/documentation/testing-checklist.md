# Testing Checklist

- [ ] Schedule Trigger starts at the expected cadence.
- [ ] Google Sheets reads the correct worksheet.
- [ ] `DRAFT`, `POSTED`, `FAILED`, and `PAUSED` rows are excluded by the filter.
- [ ] A `READY` row scheduled in the future is excluded.
- [ ] A due `READY` row is selected.
- [ ] Google Drive downloads the matching image.
- [ ] LinkedIn receives the expected caption and image.
- [ ] The correct spreadsheet row is updated after successful publication.
- [ ] A failed publish is not marked `POSTED`.
- [ ] Re-running an execution does not unintentionally publish duplicates.
- [ ] No credentials or private data are present in exported files.
