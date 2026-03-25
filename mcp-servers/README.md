# MCP Servers — Setup & Documentation

This hackathon comes with **8 pre-configured MCP (Model Context Protocol) servers** in `.vscode/mcp.json`. MCP servers extend Copilot Chat (and Claude Code) with external tool capabilities — they let the AI agent interact with real systems like GitHub, browsers, document converters, and more.

## Server Reference

### 1. GitHub (`@modelcontextprotocol/server-github`)

**What it does**: Interacts with GitHub — search code, manage issues/PRs, read repo contents, create branches.

**Setup**:
1. Create a GitHub PAT at https://github.com/settings/tokens
2. Required scopes: `repo`, `read:org`
3. VS Code will prompt for the token when you first use this server

**Example prompts**:
- "List open issues in this repository"
- "Create a new branch called feature/auth"
- "Search for files containing 'handleRequest'"

---

### 2. Azure (`@azure/mcp`)

**What it does**: Manage Azure resources — list subscriptions, query resources, manage services.

**Setup**:
1. Install Azure CLI: https://learn.microsoft.com/cli/azure/install-azure-cli
2. Run `az login` to authenticate

**Example prompts**:
- "List my Azure subscriptions"
- "Show resource groups in my subscription"
- "Describe my App Service configuration"

---

### 3. Playwright (`@playwright/mcp`)

**What it does**: Browser automation — navigate pages, click elements, fill forms, take screenshots, run accessibility checks.

**Setup**: No configuration needed — runs locally.

**Example prompts**:
- "Open https://github.com and take a screenshot"
- "Fill in the login form and submit"
- "Run accessibility audit on the current page"

---

### 4. MarkItDown (`@microsoft/markitdown-mcp`)

**What it does**: Convert documents (PDF, DOCX, PPTX, XLSX, images, HTML) to clean Markdown text.

**Setup**: No configuration needed — runs locally.

**Example prompts**:
- "Convert this PDF to markdown"
- "Extract text from this PowerPoint file"
- "Convert this Word document to markdown"

---

### 5. Learn (`@microsoft/learn-mcp`)

**What it does**: Search Microsoft Learn documentation — find articles, tutorials, API references.

**Setup**: No configuration needed.

**Example prompts**:
- "Search Microsoft Learn for how to create an Azure Function"
- "Find documentation on ASP.NET Core middleware"
- "Look up the GitHub Copilot SDK documentation"

---

### 6. Work IQ (`@microsoft/workiq-mcp`)

**What it does**: Workforce intelligence and productivity insights for your organization.

**Setup**:
1. VS Code will prompt for your Work IQ Tenant ID
2. Additional authentication may be required per your organization's setup

**Note**: This server requires organizational access. If you don't have Work IQ credentials, skip this server.

---

### 7. Jira — On-Prem (`@anthropic/mcp-server-jira`)

**What it does**: Interact with Jira Server — search issues, create/update tickets, manage sprints and boards.

**Setup**:
1. VS Code will prompt for:
   - **Jira Server URL**: e.g., `https://jira.yourcompany.com`
   - **Jira API Token**: Generate in your Jira profile
   - **Email**: Your Jira account email

**Note**: Requires network access to your on-prem Jira Server. Not needed if your organization doesn't use Jira on-prem.

**Example prompts**:
- "Show my assigned Jira issues"
- "Create a new story in project HACK"
- "Search for bugs in the current sprint"

---

### 8. Azure DevOps Server — On-Prem (`@anthropic/mcp-server-azure-devops`)

**What it does**: Interact with Azure DevOps Server — work items, repositories, build pipelines.

**Setup**:
1. VS Code will prompt for:
   - **ADO Server URL**: e.g., `https://ado.yourcompany.com/DefaultCollection`
   - **Personal Access Token**: Generate in ADO → User Settings → Personal Access Tokens

**Note**: Requires network access to your on-prem ADO Server. Not needed if your organization doesn't use ADO on-prem.

**Example prompts**:
- "List my work items in Azure DevOps"
- "Show recent builds for this repository"
- "Create a new user story"

---

## Troubleshooting

### Server won't start
```bash
# Test the server manually
npx -y @modelcontextprotocol/server-github  # Should start without errors

# Check Node.js version (need 20+)
node --version

# Clear npx cache if packages are stale
npx clear-npx-cache
```

### Authentication prompts keep appearing
- VS Code caches MCP input values per session. Reload the window to re-enter credentials.
- For permanent storage, set environment variables in your shell profile instead.

### "Tool not found" in Copilot Chat
1. Make sure the MCP server is running (check Output panel → MCP Servers)
2. Some servers take a few seconds to initialize
3. Try reloading VS Code: `Ctrl+Shift+P` → "Developer: Reload Window"
