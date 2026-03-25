# Copilot CLI Exercises

Progressive exercises to build your Copilot CLI skills. Complete them in order.

## Exercise 1: Command Discovery (10 min)

Learn the basics of `suggest` and `explain`.

### Tasks

1. **Get a shell command suggestion:**
   ```bash
   gh copilot suggest "find all TypeScript files in the current directory recursively"
   ```

2. **Explain a complex command:**
   ```bash
   gh copilot explain "git log --oneline --graph --decorate --all | head -20"
   ```

3. **Get a git-specific suggestion:**
   ```bash
   gh copilot suggest -t git "squash the last 3 commits into one"
   ```

4. **Get a GitHub CLI suggestion:**
   ```bash
   gh copilot suggest -t gh "create a new issue titled 'Setup CI pipeline' with label 'enhancement'"
   ```

### Checkpoint
You should now understand the difference between `-t shell`, `-t git`, and `-t gh` suggestion types.

---

## Exercise 2: Project Scaffolding (15 min)

Use Copilot CLI to scaffold a project from scratch.

### Tasks

1. **Create and enter a project directory:**
   ```bash
   mkdir cli-exercise && cd cli-exercise
   git init
   ```

2. **Initialize a Node.js project (ask Copilot how):**
   ```bash
   gh copilot suggest "shell command to initialize a new Node.js project with TypeScript support"
   ```

3. **Set up TypeScript:**
   ```bash
   gh copilot suggest "create a tsconfig.json for a Node.js project targeting ES2022"
   ```

4. **Add Express:**
   ```bash
   gh copilot suggest "install Express with TypeScript types for a Node.js project"
   ```

### Checkpoint
You should have a `package.json`, `tsconfig.json`, and Express installed.

---

## Exercise 3: Code Generation (15 min)

Generate actual code files using CLI suggestions.

### Tasks

1. **Create a basic Express server:**
   ```bash
   gh copilot suggest "create a minimal Express server in TypeScript that listens on port 3000"
   ```
   Take the suggestion and write it to `src/index.ts`.

2. **Add a health endpoint:**
   ```bash
   gh copilot suggest "Express GET endpoint at /health that returns JSON with status ok and a timestamp"
   ```

3. **Add a data model:**
   ```bash
   gh copilot suggest "TypeScript interface for a Task with id (number), title (string), completed (boolean), and createdAt (Date)"
   ```

4. **Build and run:**
   ```bash
   gh copilot suggest "npm script to compile TypeScript and run the resulting JavaScript"
   ```

### Checkpoint
You should have a running server you can `curl http://localhost:3000/health`.

---

## Exercise 4: Planning Mode (15 min)

Use Copilot CLI for architectural thinking.

### Tasks

1. **Plan an API design:**
   ```bash
   gh copilot suggest "plan: design a REST API for a todo list application with CRUD endpoints. Include data model, status codes, and error handling strategy"
   ```

2. **Plan a testing strategy:**
   ```bash
   gh copilot suggest "plan: testing strategy for an Express REST API. Cover unit tests, integration tests, and what tools to use"
   ```

3. **Plan a deployment:**
   ```bash
   gh copilot suggest "plan: how to containerize a Node.js TypeScript API with Docker and deploy to Azure Container Apps"
   ```

### Checkpoint
You should have three plans you can reference when building your challenge solution.

---

## Exercise 5: Debugging with CLI (10 min)

Use Copilot to understand and fix issues.

### Tasks

1. **Explain an error:**
   ```bash
   # If you have an error, pipe it to Copilot:
   npm run build 2>&1 | gh copilot explain
   ```

2. **Understand unfamiliar code:**
   ```bash
   gh copilot explain "$(cat src/index.ts)"
   ```

3. **Get a fix suggestion:**
   ```bash
   gh copilot suggest "fix TypeScript error: Property 'id' does not exist on type 'Request'"
   ```

### Checkpoint
You're now comfortable using Copilot CLI for the full development cycle: plan → scaffold → code → debug.
