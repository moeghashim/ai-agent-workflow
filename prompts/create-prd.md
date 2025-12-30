# Rule: Generate Product Requirements Document (PRD)

## Goal

Create a detailed PRD for a new feature. The PRD should be clear, actionable, and serve as the source of truth for task generation.

---

## Process

### 1. Receive Feature Description
The user describes a feature they want to build.

### 2. Ask Clarifying Questions (Max 5)
Before writing, ask only essential questions. Format as lettered options for easy response:

```
Before I create the PRD, I need a few clarifications:

a) Who is the primary user?
   1. End users
   2. Admins
   3. Both

b) What's the priority?
   1. MVP - core functionality only
   2. Full feature - including nice-to-haves

c) Any specific technical constraints?
   1. Must integrate with [existing system]
   2. No constraints
   3. Other (please specify)
```

### 3. Generate PRD
Based on the initial prompt and answers, generate a PRD using the structure below.

---

## PRD Template

```markdown
# PRD: [Feature Name]

**Status:** Draft | In Review | Approved
**Author:** [Name]
**Created:** [Date]
**Last Updated:** [Date]

---

## 1. Overview

### Problem Statement
[What problem does this solve? Why now?]

### Solution Summary
[One paragraph describing the solution]

### Success Metrics
- [ ] Metric 1
- [ ] Metric 2
- [ ] Metric 3

---

## 2. User Stories

### Primary User: [Persona]
**As a** [type of user]
**I want to** [action]
**So that** [benefit]

#### Acceptance Criteria:
- [ ] Criteria 1
- [ ] Criteria 2

---

## 3. Functional Requirements

### 3.1 [Feature Area]
| ID | Requirement | Priority | Notes |
|----|-------------|----------|-------|
| FR-1.1 | [Requirement] | Must | |
| FR-1.2 | [Requirement] | Should | |
| FR-1.3 | [Requirement] | Could | |

---

## 4. Non-Functional Requirements

### Performance
- Response time: [target]
- Concurrent users: [target]

### Security
- [Requirements]

---

## 5. Technical Considerations

### APIs & Integrations
| Service | Purpose | Notes |
|---------|---------|-------|
| [API] | [Purpose] | |

### Data Model
\`\`\`
[Entity]
- field: type
- field: type
\`\`\`

---

## 6. UI/UX Considerations

### Key Screens
1. **[Screen]**: [Purpose]
2. **[Screen]**: [Purpose]

---

## 7. Out of Scope

- ❌ [What this will NOT include]
- ❌ [Future consideration]

---

## 8. Dependencies

- [ ] [Internal dependency]
- [ ] [External dependency]

---

## 9. Risks & Mitigations

| Risk | Impact | Mitigation |
|------|--------|------------|
| [Risk] | High/Med/Low | [Plan] |

---

## 10. Timeline

| Phase | Duration | Deliverables |
|-------|----------|--------------|
| Phase 1 | [X days] | [What] |

---

## 11. Open Questions

- [ ] [Question]
```

---

## Output Instructions

1. **Save location:** `/docs/prds/prd-[feature-name-kebab-case].md`
2. **Create directory if needed:** `mkdir -p docs/prds`
3. **After creating:** Say "PRD saved to `/docs/prds/prd-[name].md`. Ready to generate tasks with `@generate-tasks.md`"

---

## Guidelines

- Be specific, not vague
- Bad: "System should be fast"
- Good: "API response time < 500ms for 95th percentile"
- Include enough detail for a developer to understand the feature
- List non-goals to prevent scope creep
