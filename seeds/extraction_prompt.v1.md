# MuseCollect Extraction Prompt v1

Extract structured museum collection metadata from the provided source text.

Return JSON with these fields when available:

- `title`
- `artist`
- `date`
- `medium`
- `dimensions`
- `museum`
- `accession_number`
- `source_url`
- `description`

Use `null` for unknown values. Do not invent missing facts.

