# Challenge 3: Copilot SDK App ⭐⭐⭐

Build a **Copilot Extension** using the GitHub Copilot SDK. Create a standalone server that handles chat interactions, implements custom tools, and provides streaming responses.

## 🎯 Objective

Build a working Copilot Extension server that responds to chat messages, implements at least 2 custom tools, and solves a useful problem. Demonstrate understanding of the Copilot Extensions architecture.

## 📋 Requirements

### Must Have
- [ ] A running Express server that accepts Copilot Extension requests
- [ ] Streaming responses using Server-Sent Events (SSE)
- [ ] At least 2 custom tools with proper schemas
- [ ] Meaningful responses (not just echo — the extension should be useful)
- [ ] Error handling for malformed requests

### Should Have
- [ ] Integration with an external API (weather, database, GitHub API, etc.)
- [ ] Tool calling with parameter validation
- [ ] Multiple conversation support (context from message history)

### Nice to Have
- [ ] Request signature verification
- [ ] Rich Markdown formatting in responses
- [ ] Persistent state between requests (simple in-memory store is fine)
- [ ] Unit tests for tool handlers

## 🛠️ Getting Started

### 1. Start from the template
```bash
cd environments/copilot-sdk
npm install
npm run build
npm start
```

The template at `environments/copilot-sdk/` gives you a working server with 3 sample tools.

### 2. Choose your extension's purpose
Build something useful:
- **DevOps Dashboard** — Query CI/CD status, deployment history, error logs
- **Code Analyzer** — Analyze code complexity, find duplicates, suggest refactors
- **Project Manager** — Track tasks, estimate effort, generate status reports
- **Data Helper** — Query databases, transform data, generate reports
- **Learning Assistant** — Quiz users on programming topics, provide explanations
- **Your own idea!**

### 3. Copy and extend the template
```bash
# Copy the template to your solution directory
cp -r environments/copilot-sdk challenges/03-copilot-sdk-app/solution
cd challenges/03-copilot-sdk-app/solution

# Start building
npm install
```

### 4. Add your tools
Edit `src/tools.ts` to add new tool definitions:

```typescript
export const toolDefinitions: Tool[] = [
  {
    type: "function",
    function: {
      name: "your_tool_name",
      description: "What this tool does",
      parameters: {
        type: "object",
        properties: {
          param1: { type: "string", description: "Parameter description" }
        },
        required: ["param1"]
      }
    }
  }
];
```

### 5. Handle tool calls
Add handlers in the `handleToolCall` function:

```typescript
export async function handleToolCall(name: string, args: Record<string, string>): Promise<string> {
  switch (name) {
    case "your_tool_name":
      // Your tool logic here
      const result = await someApiCall(args.param1);
      return `Result: ${result}`;
    default:
      return `Unknown tool: ${name}`;
  }
}
```

### 6. Test
```bash
# Build and start
npm run build && npm start

# Test with curl
curl -X POST http://localhost:3000/agent \
  -H "Content-Type: application/json" \
  -d '{"messages": [{"role": "user", "content": "What time is it?"}]}'
```

## 💡 Hints

- Start with the template in `environments/copilot-sdk/` — it already handles SSE streaming
- Use `createTextEvent()` and `createDoneEvent()` from the SDK for proper event formatting
- Tool definitions follow the OpenAI function calling schema
- Keep tools focused — each should do one thing well
- Use `node:crypto`, `node:fs`, or `node:child_process` for built-in capabilities
- For external APIs, use `fetch` (built into Node.js 20+)

## 📁 Starter Code

The template is at `environments/copilot-sdk/` with:
- `src/index.ts` — Express server with Copilot endpoint
- `src/tools.ts` — Sample tool definitions (time, UUID, hash)
- `package.json` — Dependencies pre-configured
- `tsconfig.json` — TypeScript config

## 📊 Judging Criteria

| Criterion | Weight | What We're Looking For |
|-----------|--------|----------------------|
| Functionality | 30% | Extension works, tools produce useful results |
| Tool Design | 25% | Well-designed tools with clear schemas and error handling |
| SDK Usage | 20% | Proper use of streaming, events, and SDK patterns |
| Creativity | 15% | Interesting use case, novel tool implementations |
| Presentation | 10% | Live demo with real interactions |

## 📚 Resources

- [SDK Starter Template](../../environments/copilot-sdk/README.md)
- [Copilot Extensions Documentation](https://docs.github.com/copilot/building-copilot-extensions)
- [Preview SDK on GitHub](https://github.com/copilot-extensions/preview-sdk.js)
- [Awesome Copilot Cookbook](https://github.com/github/awesome-copilot/tree/main/cookbook)
