``` mermaid
%%{init: {'flowchart': {'htmlLabels': true}} }%%
flowchart LR
  subgraph Source
    GH[Git:<br/>Get jobs from GitHub lists]
    DB[(DB)]
  end

  subgraph State
    CHECK[Check:<br/>Already applied?<br/>Latest date cutoff]
  end

  subgraph Scrape
    WEB[HTTP Request:<br/>open job URLs]
    SCRAPE[Scrape:<br/>JD, questions,<br/>keywords]
  end

  subgraph Authoring
    CTX[Context:<br/>Resume + Experiences]
    KEYS[Key points:<br/>match to JD]
    HTML[HTML/JS:<br/>Draft with AI answers]
  end

  subgraph Forms
    FILL[Fill:<br/>populate sections]
    FIND[Check:<br/>find empty fields]
  end

  subgraph Resume
    LATEX[LaTeX Resume:<br/>render/update]
    ONE[Check:<br/>One-page + lint]
    UP[Upload PDF]
  end

  subgraph Tracking
    NOTION[Notion:<br/>application record]
  end

  GH --> CHECK
  DB <---> CHECK
  CHECK -->|eligible| WEB --> SCRAPE
  CTX --> KEYS --> HTML --> FIND --> FILL --> NOTION
  SCRAPE --> KEYS
  LATEX --> ONE --> UP --> NOTION
  UP --> DB
  FIND -->|missing| FILL
  CHECK -->|skip| NOTION
```