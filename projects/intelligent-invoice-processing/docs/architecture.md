# Intelligent Invoice Processing — Architecture

## Data flow
\`\`\`mermaid
flowchart LR
 A[Source event] --> B[n8n trigger]
 B --> C[Validation and normalization]
 C --> D[Business logic / provider API]
 D --> E[(PostgreSQL)]
 E --> F[Result / human review]
 C --> X[Error workflow]
 D --> X
 E --> X
\`\`\`

## Implementation
OCR-result webhook → Required-field and amount validation → Duplicate-safe PostgreSQL upsert → Finance review response

## Trust boundaries
- Treat webhook payloads, documents and model output as untrusted.
- Validate required fields and sizes before calling providers.
- Keep API credentials in n8n Credentials, not workflow JSON.
- Use parameterized SQL and least-privilege database users.
- Preserve human approval for financial, employment and customer-impacting decisions.

## Operational dependencies
This workflow begins after OCR and extraction. Email/Drive intake, PDF download, OCR provider calls, confidence scoring and document storage must be connected upstream. No invoice is approved or paid automatically.