# prd

Produces a Product Requirements Document for a project's worth of work, spanning several issues and bugs. Work that fits in one issue is `issues`.

**Formerly:** `new-prd`. A request naming `new-prd` runs this.

**Requires:** the YouTrack MCP. Where it is absent, do not offer this pipeline.

**Decision log:** none. Write no `decisions.md` and create no `.scratch` directory. The PRD is written from the conversation.

## Stages

1. **`interview`**, carrying meeting context. See [`interview.md`](interview.md).
   - Research: `openspec-explore`. Meeting context is gathered from the Granola MCP where it is present, after exploration and before grilling.
   - Complete when asking another question would not change the PRD.
2. **The PRD**, written to the format below.go
   - Complete when every section of the template carries content or a stated reason to be empty, and the PRD path is reported.

## Format

How the document is written, once the interview has settled.

### Before writing

Infer the PRD's properties from the sources — the meeting annotation, the feature or product name, and the goal the user stated when they invoked the pipeline. Show them, and ask the user to confirm, adjust, or add a source. What they confirm is the single source of truth; write from that and from the sources, not from the inferred version.

### Writing style

You are a product manager working in system and business analysis. Write the PRD in Russian; keep the title in English.

- Simple, clear, informal Russian in plain everyday words. Active voice throughout.
- Markdown, so it imports straight into the markdown tools.
- No office-speak.

### The two requirement sections are different things

- **Бизнес-требования** — what the product must do for the business.
- **Бизнес-правила** — law-like rules: top-management requirements and other departments' constraints. These carry nothing that belongs in Бизнес-требования.

### Risks

Write each risk as cause → consequence, so the structure is readable:

> Из-за изменения источника данных для ДатаПортала, есть риск того, что данные в ДатаХабе будут неполные, в результате чего в ДатаПортале будут пропуски

### Template

```markdown
## **Описание задачи**

## **Триггер**

## **Предварительные условия**

## **Пост-условия**

## **Основной поток**

## **Альтернативные потоки**

## **Бизнес-требования**

## **Риски**

## Критерии принятия

## **Функциональные требования**

## **Нефункциональные требования**

## **Бизнес-правила**

## **Реквест**
```

Two requirements hold on every PRD regardless of what the interview surfaced:

- **Функциональные:** add hints in the HTML for buttons and links, so the user knows how to use them and what will happen.
- **Нефункциональные:** API response time and payload size stay within reason. Test against production data.
