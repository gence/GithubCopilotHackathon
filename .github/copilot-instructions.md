# GitHub Copilot Hackathon — Workspace Instructions

This repository is a hackathon starter kit for exploring GitHub Copilot's latest features.

## Context

- **Event**: 1-day GitHub Copilot Hackathon with 5 challenges
- **Languages**: TypeScript/JavaScript, C#/.NET, Python
- **Focus areas**: Copilot CLI, SDK, Planning Mode, Codex/Claude Code agents, MCP servers, Squad, SpecKit

## Coding Standards

- Prefer functional patterns where appropriate; use classes when modeling stateful entities
- Use descriptive variable and function names — no single-letter names except loop counters
- Keep functions short and focused — one responsibility per function
- Write error handling at system boundaries (API endpoints, user input, file I/O)
- Include return types in function signatures (TypeScript, C#, Python type hints)

## TypeScript/JavaScript
- Use TypeScript strict mode (`"strict": true`)
- Prefer `const` over `let`; never use `var`
- Use async/await over raw Promises
- Use ES modules (`import`/`export`)

## Python
- Follow PEP 8 conventions
- Use type hints for function parameters and return values
- Use `pathlib` for file operations
- Prefer f-strings for string formatting

## C# / .NET
- Follow Microsoft C# coding conventions
- Use `var` for implicitly typed local variables when the type is obvious
- Prefer pattern matching and switch expressions
- Use nullable reference types

## When Generating Code for Challenges
- Always check the challenge README for specific requirements
- Use the MCP servers configured in `.vscode/mcp.json` when relevant
- Reference files in `environments/` for starter code and examples
- Follow the language-specific instructions in `.copilot/instructions/`
