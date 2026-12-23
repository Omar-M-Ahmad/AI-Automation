# Security Guidelines

## Never Commit

- API keys, access tokens, passwords, or exported credentials.
- Customer personal information or production records.
- Private webhook URLs or environment-specific secrets.
- Private infrastructure configuration unless explicitly intended for publication.

## Before Publishing a Workflow

1. Remove credential objects and private identifiers from the export.
2. Replace account-specific IDs and chat IDs with placeholders.
3. Review node parameters and workflow metadata.
4. Check screenshots for customer data, tokens, and private URLs.

## Excluded Local Files

The repository intentionally excludes the original private workflow export and local n8n Docker configuration through `.gitignore`.

The workflow in this repository is a sanitized template. Configure your own credentials and resource identifiers after importing it.
