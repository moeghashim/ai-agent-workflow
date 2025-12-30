# AI Agent Workflow

A hybrid workflow system for AI-assisted development, combining behavioral guardrails with structured task management. Inspired by [steipete/agent-scripts](https://github.com/steipete/agent-scripts) and [snarktank/ai-dev-tasks](https://github.com/snarktank/ai-dev-tasks).

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

---

## 🎯 What This Solves

Building with AI coding assistants can be chaotic:
- **No structure** → AI goes off-track, makes sweeping changes
- **No memory** → AI forgets project conventions between sessions
- **No progress tracking** → Hard to know what's done and what's next

This workflow brings order:

```
Feature Idea → PRD → Task List → Execute One-by-One → Done ✅
```

---

## 🚀 Quick Start

### 1. Copy to Your Project

```bash
# Clone this repo
git clone https://github.com/YOUR_USERNAME/ai-agent-workflow.git

# Copy files to your project
cp ai-agent-workflow/AGENTS.md /path/to/your/project/
cp ai-agent-workflow/prompts/*.md /path/to/your/project/
mkdir -p /path/to/your/project/scripts
cp ai-agent-workflow/scripts/committer /path/to/your/project/scripts/
chmod +x /path/to/your/project/scripts/committer
```

### 2. Customize AGENTS.md

Edit `AGENTS.md` to match your project:
- Update tech stack
- Add your conventions
- Set your file organization rules

### 3. Start Building

In your AI coding assistant (Claude Code, Cursor, Windsurf, etc.):

```
Use @create-prd.md
I want to build a user authentication system with OAuth support.
```

Then:

```
Take @docs/prds/prd-auth-system.md and create tasks using @generate-tasks.md
```

Then:

```
Start task 1.1
```

---

## 📁 What's Included

```
ai-agent-workflow/
├── AGENTS.md              # Behavioral rules for AI agents
├── prompts/
│   ├── create-prd.md      # Generate Product Requirement Documents
│   └── generate-tasks.md  # Convert PRDs to task lists
├── scripts/
│   └── committer          # Structured commit helper
├── examples/
│   ├── prd-example.md     # Sample PRD
│   └── tasks-example.md   # Sample task list
└── templates/
    └── AGENTS-minimal.md  # Minimal AGENTS.md starter
```

---

## 📋 The Workflow

### Phase 1: Define (PRD)

```
Use @create-prd.md
Build a feature that [description]
```

The AI will:
1. Ask 3-5 clarifying questions
2. Generate a structured PRD
3. Save to `/docs/prds/prd-[feature].md`

### Phase 2: Plan (Tasks)

```
Take @docs/prds/prd-[feature].md and create tasks using @generate-tasks.md
```

The AI will:
1. Analyze the PRD
2. Break it into small, ordered tasks (15-60 min each)
3. Save to `/docs/tasks/tasks-[feature].md`

### Phase 3: Execute

```
Start task 1.1
```

The AI will:
1. Read the task
2. Implement it
3. Verify completion
4. Mark `[x]` when done
5. Wait for approval before moving on

---

## 🧠 AGENTS.md Explained

`AGENTS.md` is the "policy manual" for AI agents. It defines:

| Section | Purpose |
|---------|---------|
| **Project Overview** | What you're building |
| **Agent Protocol** | Communication style, workspace rules |
| **Code Standards** | Tech stack, naming, file organization |
| **Task Management** | How to work through tasks |
| **Quick Commands** | Common CLI commands |

### Example Rules

```markdown
## Code Standards

### Commit Format (Conventional Commits)
- feat(scope): new feature
- fix(scope): bug fix
- docs: documentation only

### Before Marking Task Complete
1. `pnpm lint` - no errors
2. `pnpm typecheck` - no TS errors
3. `pnpm build` - successful build
```

---

## 🔧 Customization

### For Different Tech Stacks

The included `AGENTS.md` is configured for:
- Next.js 14 (App Router)
- TypeScript
- Tailwind CSS
- Prisma + PostgreSQL

To customize, edit the "Code Standards" section:

```markdown
### Tech Stack
- **Framework**: Django 5.0
- **Language**: Python 3.12
- **Database**: PostgreSQL
- **Frontend**: HTMX + Alpine.js
```

### For Teams

Add team-specific rules:

```markdown
## Team Conventions
- All PRs require 1 approval
- Feature branches: `feature/[ticket]-[description]`
- Deploy to staging before production
```

---

## 💡 Tips for Success

### Do ✅
- **One task at a time** - Complete and verify before moving on
- **Small commits** - One logical change per commit
- **Read the PRD** - Reference it when implementing
- **Update AGENTS.md** - When you establish new conventions

### Don't ❌
- **Skip tasks** - Dependencies matter
- **Make sweeping changes** - Without explicit approval
- **Ignore errors** - Fix lint/type errors before continuing
- **Assume** - Ask with options when unclear

---

## 🤝 Works With

| Tool | Status |
|------|--------|
| Claude Code | ✅ Tested |
| Cursor | ✅ Tested |
| Windsurf | ✅ Should work |
| Amp | ✅ Should work |
| GitHub Copilot Chat | ⚠️ Limited (no file references) |
| Any AI with file context | ✅ Should work |

---

## 📚 Background

This project combines two approaches:

### [steipete/agent-scripts](https://github.com/steipete/agent-scripts)
Peter Steinberger's system for consistent agent behavior across projects. Key ideas:
- Centralized behavioral rules
- Pointer-style inheritance
- Tool integrations

### [snarktank/ai-dev-tasks](https://github.com/snarktank/ai-dev-tasks)
Ryan Carson's task-based workflow. Key ideas:
- PRD → Tasks → Execute
- One task at a time
- Visual progress tracking

This repo merges both approaches into a single, customizable system.

---

## 🗺️ Roadmap

- [ ] CLI tool for scaffolding (`npx ai-agent-workflow init`)
- [ ] VS Code extension for task management
- [ ] More language/framework templates
- [ ] Integration with project management tools

---

## 🤝 Contributing

Contributions welcome! Please:

1. Fork the repo
2. Create a feature branch
3. Make your changes
4. Submit a PR

Ideas for contributions:
- Templates for different tech stacks
- Additional prompt files (code review, debugging, etc.)
- Documentation improvements

---

## 📄 License

MIT License - see [LICENSE](LICENSE) for details.

---

## 🙏 Acknowledgments

- [Peter Steinberger](https://github.com/steipete) for agent-scripts
- [Ryan Carson / Snarktank](https://github.com/snarktank) for ai-dev-tasks
- The [agents.md](https://agents.md) community

---

**Happy building!** 🚀
