# Challenge 1: Copilot CLI Mastery ⭐⭐

Build a complete REST API **entirely through the GitHub Copilot CLI**. No IDE code completion — just you, your terminal, and `gh copilot`.

## 🎯 Objective

Demonstrate mastery of Copilot CLI by building a working REST API from scratch using only CLI commands. Use planning mode for architecture, `suggest` for code generation, and `explain` for understanding.

## 📋 Requirements

### Must Have
- [ ] A working REST API with at least 4 endpoints (CRUD operations)
- [ ] Built using Copilot CLI commands (`gh copilot suggest`, `gh copilot explain`)
- [ ] Use planning mode at least once for an architectural decision
- [ ] At least one data model with validation
- [ ] Error handling for common cases (404, 400, 500)

### Should Have
- [ ] API documentation (generated or manual)
- [ ] At least 3 unit tests
- [ ] A `Dockerfile` for containerization

### Nice to Have
- [ ] Integration with one MCP server (e.g., GitHub for issue tracking)
- [ ] CI/CD pipeline (GitHub Actions workflow)
- [ ] API versioning

## 🛠️ Getting Started

### 1. Set up your workspace
```bash
mkdir challenge-01-solution && cd challenge-01-solution
git init
```

### 2. Choose your language
Pick **one** — any of these works:
- **TypeScript/Node.js** (recommended): Express or Fastify
- **Python**: Flask or FastAPI
- **C#/.NET**: ASP.NET Core Minimal API

### 3. Plan your API
```bash
# Use Copilot CLI planning mode
gh copilot suggest "plan: design a REST API for managing a book library with CRUD operations, include data model and endpoint design"
```

### 4. Scaffold the project
```bash
# Example for TypeScript
gh copilot suggest "shell command to initialize a TypeScript Node.js project with Express"
```

### 5. Build iteratively
Use `suggest` for each component:
```bash
gh copilot suggest "Express route handler for GET /api/books that returns paginated results"
gh copilot suggest "input validation middleware for POST /api/books"
gh copilot suggest "error handling middleware for Express"
```

### 6. Test and verify
```bash
gh copilot suggest "curl commands to test all CRUD endpoints of a REST API running on localhost:3000"
```

## 📁 Starter Files

This directory contains minimal starter files:
- `test-api.sh` — Shell script with curl commands to test your API

## 💡 Hints

- Start with planning mode to get the big picture right
- Use `-t shell` flag for shell-specific suggestions
- Use `-t git` flag for git-specific suggestions
- Pipe error output to `explain` to debug issues: `npm test 2>&1 | gh copilot explain`
- Keep a log of the Copilot CLI commands you used — it's part of your demo!

## 📊 Judging Criteria

| Criterion | Weight | What We're Looking For |
|-----------|--------|----------------------|
| CLI Usage | 35% | Effective use of suggest, explain, and planning mode |
| Functionality | 30% | Working CRUD API with proper error handling |
| Code Quality | 15% | Clean, readable code despite being CLI-generated |
| Creativity | 10% | Interesting API domain, creative CLI workflows |
| Presentation | 10% | Clear demo of the CLI-first workflow |

## 📚 Resources

- [Copilot CLI walkthrough](../../environments/copilot-cli/README.md)
- [Copilot CLI documentation](https://docs.github.com/copilot/using-github-copilot/using-github-copilot-in-the-command-line)
