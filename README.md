# AI Automation

A private collection of practical workflow automation projects built with **n8n**.

Each project is maintained in its own directory and includes an importable workflow export, project documentation, setup instructions, and visual references.

## Projects

### Lead Management Automation

Collects customer service requests, classifies them by service type, assigns priority, stores leads in an n8n Data Table, and sends Telegram notifications.

[Open project documentation](projects/lead-management-automation/README.md)

![Lead Management Automation overview](projects/lead-management-automation/screenshots/project-overview.svg)

## Repository Structure

```text
AI-Automation/
├── README.md
├── docs/
│   ├── conventions.md
│   └── security.md
└── projects/
    └── lead-management-automation/
        ├── workflow.json
        ├── README.md
        ├── docs/
        │   ├── architecture.md
        │   └── setup.md
        └── screenshots/
            └── project-overview.svg
```

## Adding New Projects

Create a separate directory under `projects/` for every automation. Include:

- `workflow.json`: sanitized n8n workflow export.
- `README.md`: project purpose, features, and requirements.
- `docs/`: architecture and setup documentation.
- `screenshots/`: illustrative images and genuine platform screenshots, clearly distinguished.

## Security

Never commit credentials, API tokens, customer records, private webhook URLs, or environment-specific secrets. See [Security Guidelines](docs/security.md).

The repository is private. Local n8n Docker configuration and the original private workflow export are intentionally excluded.
