# AI Automation

A collection of practical automation projects built with n8n.

## Projects

### Lead Management Automation

An automated lead management workflow that collects customer requests, classifies services, assigns priorities, stores leads, and sends Telegram notifications.

[View Project Documentation](projects/lead-management-automation/README.md)

## Repository Structure

```text
AI-Automation/
├── README.md
└── projects/
    └── lead-management-automation/
        ├── workflow.json
        ├── README.md
        ├── docs/
        │   ├── architecture.md
        │   └── setup.md
        └── screenshots/
```

## Adding New Projects

Each automation project has its own directory under projects/, containing its workflow export, documentation, and screenshots.

## Security

Workflow exports must not contain credentials, API tokens, or private information.
