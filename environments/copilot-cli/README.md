# Copilot CLI Environment

A walkthrough and exercise set for mastering **GitHub Copilot CLI** — the command-line interface for AI-assisted development.

## What is Copilot CLI?

GitHub Copilot CLI extends the `gh` command with AI-powered assistance directly in your terminal. No IDE required.

### Core Commands

| Command | Purpose | Example |
|---------|---------|---------|
| `gh copilot suggest` | Get shell command suggestions | `gh copilot suggest "find large files in git history"` |
| `gh copilot explain` | Explain a command or code | `gh copilot explain "git rebase -i HEAD~3"` |

### Planning Mode

Copilot CLI supports **planning mode** for multi-step tasks. Ask it to plan an approach before executing:

```bash
gh copilot suggest "plan: set up a new Express API project with TypeScript, testing, and Docker"
```

## Installation

```bash
# Install the Copilot CLI extension
gh extension install github/gh-copilot

# Verify
gh copilot --version

# Authenticate (if not already)
gh auth login
```

## Exercises

Work through these progressively — each builds on skills from the previous one.

### Exercise 1: Command Discovery
Learn to use `suggest` and `explain` for everyday tasks.

```bash
# Ask for a command
gh copilot suggest "list all git branches sorted by last commit date"

# Explain a complex command
gh copilot explain "find . -name '*.ts' -not -path './node_modules/*' | xargs wc -l | sort -n"

# Get a specific type of suggestion
gh copilot suggest -t shell "compress all PNG files in the current directory"
gh copilot suggest -t git "undo the last 3 commits but keep the changes"
gh copilot suggest -t gh "list my open PRs across all repos"
```

### Exercise 2: Project Scaffolding
Use Copilot CLI to scaffold a project from scratch.

```bash
# Create a new directory
mkdir my-cli-project && cd my-cli-project
git init

# Scaffold step by step
gh copilot suggest "initialize a Node.js project with TypeScript"
gh copilot suggest "create an Express server with TypeScript configuration"
gh copilot suggest "add a Dockerfile for a Node.js TypeScript project"
gh copilot suggest "create a GitHub Actions workflow for CI with Node.js"
```

### Exercise 3: Code Generation via CLI
Generate code files using Copilot CLI in combination with shell commands.

```bash
# Generate a file with Copilot's suggestion
gh copilot suggest "create a TypeScript interface for a User with id, name, email, and createdAt"

# Chain with file creation
gh copilot suggest "write a shell command to create a REST API route handler file for Express"

# Use explain to understand generated code
gh copilot explain "$(cat src/routes/users.ts)"
```

### Exercise 4: Planning Mode
Use planning mode for architectural decisions.

```bash
# Plan a feature
gh copilot suggest "plan: design a caching strategy for a REST API that serves product data"

# Plan a migration
gh copilot suggest "plan: migrate a JavaScript Express app to TypeScript with minimal downtime"

# Plan testing strategy
gh copilot suggest "plan: set up end-to-end testing for a web application using Playwright"
```

### Exercise 5: Real-World Workflows
Combine everything for real development workflows.

```bash
# Debug a failing test
gh copilot explain "$(npm test 2>&1 | tail -20)"

# Set up a database
gh copilot suggest "docker-compose command to start PostgreSQL with a volume for data persistence"

# Deploy to Azure
gh copilot suggest -t gh "create a GitHub Actions workflow to deploy a Node.js app to Azure App Service"

# Security audit
gh copilot suggest "check for known vulnerabilities in npm dependencies"
```

## Tips for Effective CLI Usage

1. **Be specific**: "create a REST endpoint" → "create a GET endpoint at /api/users that returns paginated JSON"
2. **Use suggestion types**: `-t shell`, `-t git`, `-t gh` to narrow suggestions
3. **Chain commands**: Use Copilot's output as input for the next step
4. **Use explain liberally**: Understanding existing code/commands is just as valuable as generating new ones
5. **Try planning first**: For complex tasks, ask Copilot to plan before generating individual commands
