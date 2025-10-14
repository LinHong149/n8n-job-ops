``` mermaid
%%{init: {'flowchart': {'htmlLabels': true}} }%%
flowchart LR
  CRON[Cron:<br/>Every 5 min] --> GET[Get Emails:<br/>Unread & unchecked]
  Gmail[(Gmail API)] --> GET
  GET --> CLS[Classifier:<br/>Rejection / Thanks /<br/>Interview / OA]
  CLS --> DB[(DB)]
  CLS --> NOTION[Notion:<br/>update app status]
  CLS --> DISC[Discord:<br/>notify after Notion]
  GET -->|idempotency keys| DB
  DB --> GET
```