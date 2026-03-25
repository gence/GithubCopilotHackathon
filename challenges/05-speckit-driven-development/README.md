# Challenge 5: SpecKit Spec-Driven Development ⭐⭐⭐

Use **SpecKit** to build an application from specification to implementation. Walk through the full spec-driven development lifecycle and demonstrate how specifications produce higher-quality, more predictable outcomes.

## 🎯 Objective

Use the Specify CLI to go through the full Spec-Driven Development workflow: constitution → specify → plan → tasks → implement. Build a working application where specifications drive every implementation decision.

## 📋 Requirements

### Must Have
- [ ] SpecKit initialized in the project (`specify init`)
- [ ] A project constitution defining principles and guidelines
- [ ] A specification document describing what to build
- [ ] A technical implementation plan with architecture decisions
- [ ] A task breakdown generated from the plan
- [ ] A working implementation that matches the spec

### Should Have
- [ ] Use `/speckit.clarify` to refine underspecified areas
- [ ] Use `/speckit.analyze` for cross-artifact consistency
- [ ] At least one iteration (refine spec → update plan → re-implement)

### Nice to Have
- [ ] Use a SpecKit extension (e.g., `spec-kit-review`, `spec-kit-verify`)
- [ ] Multiple features going through the full lifecycle
- [ ] Use of `/speckit.checklist` for quality validation

## 🛠️ Getting Started

### 1. Install Prerequisites
```bash
# Install uv (Python package manager)
pip install uv

# Install Specify CLI
uv tool install specify-cli --from git+https://github.com/github/spec-kit.git

# Verify
specify check
```

### 2. Choose your AI agent
SpecKit works with multiple agents. Pick one:

#### GitHub Copilot (VS Code)
```bash
specify init --here --ai copilot
```

#### Claude Code
```bash
specify init --here --ai claude
```

#### Codex CLI
```bash
specify init --here --ai codex --ai-skills
```

### 3. Follow the Spec-Driven Development workflow

#### Step 1: Establish project principles
In your AI agent (Copilot Chat, Claude, etc.), run:
```
/speckit.constitution Create principles focused on code quality, testing standards, user experience consistency, and performance requirements
```

This creates the governing principles for your project.

#### Step 2: Write the specification
```
/speckit.specify Build a personal finance tracker that lets users log expenses by category, set monthly budgets, and view spending trends over time. Categories include food, transport, entertainment, utilities, and custom categories.
```

Tip: Be descriptive about the **what** and **why**, not the **how**.

#### Step 3: Clarify (optional but recommended)
```
/speckit.clarify
```
This asks clarifying questions about underspecified areas.

#### Step 4: Create the implementation plan
```
/speckit.plan Use React with TypeScript for the frontend, Express with TypeScript for the backend, and SQLite for storage. Keep dependencies minimal.
```

#### Step 5: Analyze for consistency (optional)
```
/speckit.analyze
```
Checks cross-artifact consistency between spec, plan, and tasks.

#### Step 6: Break into tasks
```
/speckit.tasks
```
Generates an actionable task list from your plan.

#### Step 7: Implement
```
/speckit.implement
```
Executes all tasks and builds the feature according to the plan.

### 4. Choose what to build
Pick an application small enough to complete in a day:

- **Personal Finance Tracker** — Log expenses, categories, budgets, trends
- **Recipe Book** — Store recipes, ingredients, tags, search
- **Habit Tracker** — Daily habits, streaks, statistics
- **Bookmark Manager** — Save URLs, tags, categories, search
- **Micro CRM** — Contacts, notes, tags, activity log
- **Your own idea!**

## Key Concepts

### Spec-Driven Development
Traditional: Code first, document later (maybe).
Spec-Driven: Spec first, code follows the spec.

The specification becomes the source of truth. AI generates code that matches the specification, not the other way around.

### The .specify/ Folder
After running through the workflow, you'll have:
```
.specify/
├── constitution.md          # Project principles
├── features/
│   └── 001-your-feature/
│       ├── specification.md   # What to build
│       ├── plan.md            # How to build it
│       └── tasks.md           # Step-by-step tasks
└── scripts/
    └── (helper scripts)
```

### Why This Matters
- **Predictability**: The spec constrains the AI — fewer hallucinations, more consistent output
- **Traceability**: Every code decision traces back to a spec requirement
- **Iteration**: Change the spec, regenerate the plan, re-implement — structured iteration
- **Team alignment**: Everyone (humans and AI) works from the same specification

## 💡 Hints

- **Be specific in your spec**: The more detailed the specification, the better the implementation
- **Your constitution matters**: It sets the quality bar for everything that follows
- **Use clarify**: It catches ambiguities before they become bugs
- **Iterate**: Don't settle for the first implementation. Refine the spec and try again
- **Read the artifacts**: The generated spec, plan, and tasks are excellent documentation
- **Use extensions**: Run `specify extension search` to see available extensions

## 📊 Judging Criteria

| Criterion | Weight | What We're Looking For |
|-----------|--------|----------------------|
| Specification Quality | 25% | Clear, detailed spec that drives implementation |
| Workflow Completeness | 25% | Full lifecycle: constitution → spec → plan → tasks → implement |
| Implementation | 25% | Working app that matches the specification |
| Process Insights | 15% | What worked, what didn't, what was surprising |
| Presentation | 10% | Demo of both the app and the spec-driven workflow |

## 📚 Resources

- [SpecKit Repository](https://github.com/github/spec-kit)
- [Spec-Driven Development Methodology](https://github.com/github/spec-kit/blob/main/spec-driven.md)
- [SpecKit Video Overview](https://www.youtube.com/watch?v=a9eR1xsfvHg)
- [Community Walkthroughs](https://github.com/github/spec-kit#-community-walkthroughs)
- [SpecKit Extensions](https://github.com/github/spec-kit#-community-extensions)
