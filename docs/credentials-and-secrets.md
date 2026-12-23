# Credential setup checklist

- Postgres credential: create a dedicated database user and select it on every Postgres node.
- OpenAI-compatible HTTP Header Auth: Authorization = Bearer <API_KEY>; bind it to OpenAI HTTP Request nodes.
- Webhook authentication: configure Header Auth or JWT on every public webhook trigger.
- Telegram/Slack/CRM: create provider credentials and add the appropriate node for your organization.
- Never commit real credentials, private webhook URLs, customer data, CVs, or invoice documents.