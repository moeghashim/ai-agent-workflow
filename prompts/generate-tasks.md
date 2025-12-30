# Rule: Generate Implementation Task List

## Goal

Transform a PRD into a detailed, numbered task list. Each task should be small enough to complete in 15-60 minutes.

---

## Input

A PRD file (e.g., `/docs/prds/prd-auth-system.md`)

---

## Process

### 1. Analyze the PRD
Read the entire PRD and identify:
- Core functional requirements
- Technical dependencies
- Data models needed
- UI components required
- API integrations
- Testing requirements

### 2. Create Task Breakdown
Organize tasks into phases. Each task should:
- Be completable in 15-60 minutes
- Have clear success criteria
- Include verification steps
- Follow dependency order

### 3. Generate Task File

---

## Task List Template

```markdown
# Tasks: [Feature Name]

**Source PRD:** `/docs/prds/prd-[feature].md`
**Created:** [Date]
**Status:** 🟡 In Progress | ✅ Complete | ⏸️ Paused

---

## Progress

| Phase | Tasks | Done | Status |
|-------|-------|------|--------|
| Setup | X | 0 | ⬜ |
| Data | X | 0 | ⬜ |
| API | X | 0 | ⬜ |
| UI | X | 0 | ⬜ |
| Testing | X | 0 | ⬜ |

---

## Phase 1: Setup

### 1.1 - [Task Title]
**Estimate:** 15 min

**Description:**
[What and why]

**Steps:**
1. [Action]
2. [Action]

**Verification:**
- [ ] [How to verify]

**Files:**
- `path/to/file.ts`

**Status:** [ ] Not Started

---

### 1.2 - [Next Task]
...

---

## Phase 2: Data Layer

### 2.1 - [Task]
**Estimate:** 30 min

**Description:**
[What and why]

**Steps:**
1. [Action]

**Verification:**
- [ ] Schema created
- [ ] Migrations run

**Files:**
- `prisma/schema.prisma`

**Status:** [ ] Not Started

---

## Phase 3: API Layer

### 3.1 - [Task]
...

---

## Phase 4: UI

### 4.1 - [Task]
...

---

## Phase 5: Testing & Polish

### 5.1 - [Task]
...

---

## Completion Checklist

- [ ] All tasks marked complete
- [ ] Linting passes
- [ ] Types check
- [ ] Build succeeds
- [ ] Feature tested
- [ ] Documentation updated

---

## Notes

### [Date]
[Any notes or decisions]

---

## Blocked

| Task | Blocker | Waiting On |
|------|---------|------------|
| | | |
```

---

## Task Sizing

### Small (15-30 min)
- Single file creation
- Simple configuration
- Basic component

### Medium (30-60 min)
- Component with state
- API with validation
- Database schema

### Large (60+ min) → SPLIT IT
Break into sub-tasks:
```
3.1 - Create Auth API
  3.1.1 - Define types
  3.1.2 - Implement logic
  3.1.3 - Add route handler
  3.1.4 - Write tests
```

---

## Dependency Order

Always follow:
1. **Setup** - Config, dependencies
2. **Types** - Interfaces, types
3. **Data** - Database, models
4. **Services** - Business logic
5. **API** - Route handlers
6. **UI** - Components, pages
7. **Integration** - Wire together
8. **Testing** - Tests, docs

---

## Output Instructions

1. **Save location:** `/docs/tasks/tasks-[feature-name].md`
2. **Match PRD:** `prd-auth.md` → `tasks-auth.md`
3. **After creating:** Say "Task list saved. Start with task 1.1: [title]"

---

## Execution Instructions

When working through tasks:

1. **Read** the task
2. **Announce** "Starting task X.X: [title]"
3. **Execute** the steps
4. **Verify** all checks pass
5. **Report** what was done
6. **Mark** `[x]` complete
7. **Commit** with conventional message
8. **Ask** "Ready for X.Y?"

### If Blocked
- Note blocker in task
- Add to Blocked table
- Move to next unblocked task
- Return when resolved

### After Each Phase
- Run lint/typecheck/build
- Fix errors before continuing
- Update progress table
