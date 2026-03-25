# Challenge 4: Squad Team Orchestration ⭐⭐⭐⭐

Use **Squad** to set up and orchestrate a multi-agent AI team. Configure specialists, build a feature with coordinated agents, and demonstrate repository-native multi-agent workflows.

## 🎯 Objective

Set up a Squad team, orchestrate multiple agents to build a feature together, and demonstrate the key patterns: drop-box shared memory, context replication, and explicit agent history.

## 📋 Requirements

### Must Have
- [ ] Squad initialized in a project (`squad init`)
- [ ] At least 3 active team members with distinct roles
- [ ] A completed feature built by the team (something that works!)
- [ ] Shared decisions in `.squad/decisions.md` (at least 5 entries)
- [ ] Agent history files showing accumulated knowledge

### Should Have
- [ ] Parallel agent execution (multiple agents working simultaneously)
- [ ] Inter-agent review (tester reviews backend code, etc.)
- [ ] Custom team configuration (not just the defaults)

### Nice to Have
- [ ] SDK-first mode with `squad.config.ts`
- [ ] Custom casting with themed agent names
- [ ] Integration with GitHub Issues via `squad triage`
- [ ] Use of `squad shell` for interactive orchestration

## 🛠️ Getting Started

### 1. Install Squad CLI
```bash
npm install -g @bradygaster/squad-cli

# Verify
squad --version
```

### 2. Create your project
```bash
mkdir challenge-04-solution && cd challenge-04-solution
git init
```

### 3. Initialize Squad
```bash
squad init
```

This creates the `.squad/` folder with:
```
.squad/
├── team.md              # Roster — who's on the team
├── routing.md           # Routing — who handles what
├── decisions.md         # Shared brain — team decisions
├── agents/              # Individual agent folders
│   ├── {name}/
│   │   ├── charter.md   # Identity, expertise, voice
│   │   └── history.md   # What they know about YOUR project
│   └── scribe/
│       └── charter.md   # Silent memory manager
└── log/                 # Session history
```

### 4. Authenticate with GitHub
```bash
gh auth login
```

### 5. Start working with your team

#### Option A: VS Code (Copilot Chat)
Open VS Code, then use the Squad agent in Copilot Chat:
```
@squad I'm starting a new project. Set up the team.
Here's what I'm building: [describe your project]
```

#### Option B: Copilot CLI
```bash
copilot --agent squad --yolo
```
Then describe your project:
```
I'm starting a new project. Set up the team.
Here's what I'm building: a task management web app with React and Node.js.
```

#### Option C: Squad Shell
```bash
squad

# In the shell:
squad > @Lead, I want to build a task management app with React and Node.js
squad > Team, let's plan the architecture
squad > @Backend, set up the Express API with TypeScript
squad > @Frontend, create the React app with task list and add form
squad > @Tester, write tests for the API endpoints
```

### 6. Choose what to build
Pick a small but complete feature:
- **Task Manager** — CRUD tasks with categories and due dates
- **Chat Application** — Real-time messaging with rooms
- **Blog Platform** — Posts, comments, tags
- **Dashboard** — Data visualization with charts
- **Your own idea!**

## Key Concepts

### The "Drop-box" Pattern
Every architectural choice is written to `decisions.md`. Think of it as the team's shared brain:
```markdown
## Decision: Use Express with TypeScript
**By**: Backend Developer
**Date**: 2026-03-25
**Rationale**: TypeScript provides type safety; Express is lightweight and familiar
```

### Context Replication
Each agent runs in its own context window. They don't share a single context — each gets the full repo context independently. This means:
- No context competition between agents
- Each agent can focus deeply on its specialization
- Knowledge is accumulated in history files, not lost between sessions

### Agent History
After each session, agents write what they learned to their `history.md`. Over time, this builds up institutional knowledge:
```markdown
## Session 2026-03-25
- Established Express API structure in src/api/
- Using Zod for request validation
- Decision: REST over GraphQL for simplicity
```

## 💡 Hints

- **Start with a clear description**: The more specific you are about what you're building, the better Squad performs
- **Let the coordinator route**: Don't micro-manage — describe what you need and let Squad figure out who does what
- **Review decisions.md**: This is the audit trail of everything your team decided
- **Use `squad status`**: Quick check on what the team is doing
- **Run `squad doctor`**: Diagnose any setup issues
- **Commit `.squad/` to git**: The team state is designed to be version-controlled

## 📊 Judging Criteria

| Criterion | Weight | What We're Looking For |
|-----------|--------|----------------------|
| Team Coordination | 30% | Multiple agents working together, inter-agent review |
| Feature Completeness | 25% | Working feature built by the team |
| Decision Quality | 20% | Meaningful decisions in `decisions.md`, good agent history |
| Squad Patterns | 15% | Drop-box pattern, context replication, parallel work |
| Presentation | 10% | Live demo of the multi-agent workflow |

## 📚 Resources

- [Squad Repository](https://github.com/bradygaster/squad)
- [How Squad Runs Coordinated AI Agents](https://github.blog/ai-and-ml/github-copilot/how-squad-runs-coordinated-ai-agents-inside-your-repository/)
- [Squad Samples](https://github.com/bradygaster/squad/tree/dev/samples)
- [Squad Documentation](https://bradygaster.github.io/squad/)
