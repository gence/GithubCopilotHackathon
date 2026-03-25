# Copilot SDK Environment

A standalone Express server template for building **GitHub Copilot Extensions** using the Copilot SDK.

## What is the Copilot SDK?

The [Copilot Extensions SDK](https://github.com/copilot-extensions/preview-sdk.js) lets you build server-side applications that integrate with GitHub Copilot Chat. Your extension can:
- Respond to user messages with streaming text
- Define and handle **tool calls** (function calling)
- Access user context and repository information
- Provide specialized domain knowledge

## Project Structure

```
copilot-sdk/
├── src/
│   ├── index.ts          # Express server with Copilot endpoint
│   └── tools.ts          # Sample tool definitions
├── package.json
├── tsconfig.json
├── .env.example
└── README.md             # This file
```

## Quick Start

```bash
# 1. Navigate to this directory
cd environments/copilot-sdk

# 2. Install dependencies
npm install

# 3. Copy environment variables
cp .env.example .env
# Edit .env and add your GITHUB_TOKEN

# 4. Build
npm run build

# 5. Start the server
npm start

# Server runs at http://localhost:3000
```

## Development

```bash
# Watch mode (auto-rebuild on changes)
npm run dev
```

## How It Works

### Request Flow

1. User sends a message in Copilot Chat
2. GitHub routes the request to your extension server
3. Your server processes the message, optionally calls tools
4. Server streams the response back to Copilot Chat

### Key Concepts

- **Streaming responses**: Use Server-Sent Events (SSE) to stream tokens back to the chat
- **Tool calling**: Define tools that Copilot can invoke. The model decides when to call them based on user intent
- **Verification**: Validate incoming requests using GitHub's payload signature

## Extending This Template

### Add a new tool
1. Define the tool schema in `src/tools.ts`
2. Add the handler function
3. Register it in the tools array

### Connect to an API
```typescript
// Example: Add a weather tool
const weatherTool: Tool = {
  type: "function",
  function: {
    name: "get_weather",
    description: "Get current weather for a city",
    parameters: {
      type: "object",
      properties: {
        city: { type: "string", description: "City name" }
      },
      required: ["city"]
    }
  }
};
```

## Testing

```bash
# Test with curl
curl -X POST http://localhost:3000/agent \
  -H "Content-Type: application/json" \
  -d '{"messages": [{"role": "user", "content": "Hello!"}]}'
```

## Resources

- [Copilot Extensions Documentation](https://docs.github.com/copilot/building-copilot-extensions)
- [Preview SDK on GitHub](https://github.com/copilot-extensions/preview-sdk.js)
- [Copilot Extensions Quickstart](https://docs.github.com/copilot/building-copilot-extensions/building-a-copilot-agent-for-your-copilot-extension/building-a-copilot-agent-for-your-copilot-extension-quickstart)
