# 🏆 Hackathon Challenges

Choose one challenge per team. Each challenge can be completed in a day and focuses on different GitHub Copilot features.

## Challenge Overview

| # | Challenge | Difficulty | Focus Areas | Good For |
|---|-----------|------------|-------------|----------|
| 1 | [Copilot CLI Mastery](../challenges/01-copilot-cli-mastery/) | ⭐⭐ | CLI, Planning Mode | Teams wanting a focused, CLI-first experience |
| 2 | [Custom Agent Builder](../challenges/02-custom-agent-builder/) | ⭐⭐⭐ | Skills, Instructions, MCP, Hooks | Teams interested in customization & configuration |
| 3 | [Copilot SDK App](../challenges/03-copilot-sdk-app/) | ⭐⭐⭐ | SDK, Extensions, Tool Calling | Teams who want to build a Copilot-powered app |
| 4 | [Squad Team Orchestration](../challenges/04-squad-team-orchestration/) | ⭐⭐⭐⭐ | Multi-Agent, Squad, Coordination | Teams who want to explore multi-agent workflows |
| 5 | [SpecKit Spec-Driven Dev](../challenges/05-speckit-driven-development/) | ⭐⭐⭐ | SpecKit, Spec-Driven Development | Teams who want structured, spec-first development |

## Challenge Summaries

### 1. Copilot CLI Mastery ⭐⭐
Build a complete REST API **entirely through the Copilot CLI**. Use `gh copilot suggest` for code generation, `gh copilot explain` for understanding, and planning mode for architectural decisions. Demonstrate the full CLI workflow from zero to working API.

### 2. Custom Agent Builder ⭐⭐⭐
Design and build a **custom Copilot agent** with specialized skills, file-specific instructions, and MCP server integrations. Create an agent that solves a real development workflow problem. Leverage patterns from [awesome-copilot](https://github.com/github/awesome-copilot).

### 3. Copilot SDK App ⭐⭐⭐
Build a **Copilot Extension** using the Copilot SDK. Create a standalone server that handles chat interactions, implements custom tools, and provides streaming responses. Make it useful — query APIs, transform data, or automate workflows.

### 4. Squad Team Orchestration ⭐⭐⭐⭐
Use **Squad** to set up and orchestrate a multi-agent AI team. Configure specialists (lead, frontend, backend, tester), build a feature with coordinated agents, and demonstrate the "drop-box" pattern for shared decisions.

### 5. SpecKit Spec-Driven Development ⭐⭐⭐
Use **SpecKit** to build an application from specification to implementation. Walk through the full lifecycle: constitution → specify → plan → tasks → implement. Show how spec-driven development produces higher-quality, more predictable outcomes.

## Team Formation Tips

- **Teams of 2-4** work best
- Mix skill levels when possible — pair experienced Copilot users with newcomers
- Consider choosing a challenge that matches your team's interest, not just skill level
- Every challenge is achievable in a day — the difficulty rating reflects depth, not time

## Getting Help

- Each challenge has a detailed `README.md` with step-by-step instructions
- Pre-configured environments are in the `environments/` folder
- MCP servers are already configured in `.vscode/mcp.json`
- Mentors are available throughout the day
- Use Copilot Chat `@workspace` to ask about this repository!
