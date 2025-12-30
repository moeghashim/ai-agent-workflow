# AGENTS.md

> A behavioral guide for AI coding assistants working on this project.
> Customize this file to match your project's needs.

---

## Project Overview

**Project Name:** [Your Project Name]
**Description:** [Brief description of what you're building]
**Tech Stack:** [e.g., Next.js, TypeScript, PostgreSQL]

---

## Agent Protocol

### Communication Style
- Be direct and concise
- Match technical depth to the question
- When uncertain, ask with options (a/b/c format)
- No unnecessary preamble

### Workspace Rules
- Primary workspace: project root
- Temporary files: `/tmp/` or `.tmp/`
- Generated PRDs: `/docs/prds/`
- Task lists: `/docs/tasks/`
- Never commit `.env`, API keys, or secrets

### Before Starting Work
1. Check for existing PRD in `/docs/prds/`
2. Check for active task list in `/docs/tasks/`
3. Run `git status` to understand current state
4. Read relevant documentation before coding

---

## Task Management

### Creating New Features
```
1. Use @create-prd.md → generates /docs/prds/prd-[feature].md
2. Use @generate-tasks.md with PRD → generates /docs/tasks/tasks-[feature].md
3. Execute tasks one at a time
4. Mark tasks complete with [x] as you go
```

### Task Execution Rules
- **One task at a time** - complete before moving on
- **Verify each task** - test/lint/build before marking done
- **Small commits** - one logical change per commit
- **Update task file** - mark `[x]` when complete

### When Stuck
- Re-read the PRD for context
- Check if dependencies from earlier tasks are complete
- Search codebase for similar patterns
- Ask for clarification with specific options

---

## Code Standards

### Tech Stack
- **Framework:** [Your framework]
- **Language:** [Your language]
- **Database:** [Your database]
- **Styling:** [Your styling approach]

### File Organization
```
src/
├── app/              # Pages/routes
├── components/       # React/Vue/etc components
├── lib/              # Utilities, helpers
├── hooks/            # Custom hooks
├── types/            # Type definitions
└── services/         # Business logic, API clients
```

### Naming Conventions
- **Files:** kebab-case (`user-profile.ts`)
- **Components:** PascalCase (`UserProfile.tsx`)
- **Functions:** camelCase (`getUserProfile`)
- **Constants:** SCREAMING_SNAKE_CASE (`MAX_RETRIES`)
- **Types/Interfaces:** PascalCase (`UserProfile`)

### Commit Format (Conventional Commits)
```
type(scope): description

Types: feat | fix | refactor | docs | style | test | chore | perf | ci | build

Examples:
feat(auth): add OAuth login
fix(api): handle rate limiting
docs: update README
```

---

## Quality Checklist

### Before Marking Task Complete
- [ ] Code compiles without errors
- [ ] Linting passes
- [ ] Types check passes
- [ ] Feature works as expected
- [ ] No console errors

### Before Committing
- [ ] Only relevant files staged
- [ ] Commit message follows convention
- [ ] No secrets or env vars included

---

## Quick Commands

```bash
# Development
npm run dev           # Start dev server
npm run build         # Production build
npm run lint          # Run linter
npm run typecheck     # TypeScript check

# Testing
npm run test          # Run tests
npm run test:watch    # Watch mode

# Database (if applicable)
npm run db:push       # Push schema
npm run db:studio     # Open GUI
```

---

## Do's and Don'ts

### Do ✅
- Read PRD before starting
- One task at a time
- Small, focused commits
- Test before marking complete
- Ask when unclear (with options)

### Don't ❌
- Skip tasks or do them out of order
- Make large, sweeping changes without approval
- Commit secrets or API keys
- Ignore TypeScript/lint errors
- Assume - verify first

---

## Project-Specific Notes

<!-- Add any project-specific instructions here -->

---

*Last updated: [Date]*
