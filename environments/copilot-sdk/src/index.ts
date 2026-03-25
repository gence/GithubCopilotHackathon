import express from "express";
import { createTextEvent, createDoneEvent } from "@copilot-extensions/preview-sdk";
import { handleToolCall, toolDefinitions } from "./tools.js";

const app = express();
app.use(express.json());

const PORT = process.env.PORT ?? 3000;

app.get("/", (_req, res) => {
  res.json({ status: "ok", message: "Copilot Extension server is running" });
});

app.post("/agent", async (req, res) => {
  const { messages } = req.body;

  if (!messages || !Array.isArray(messages)) {
    res.status(400).json({ error: "Missing or invalid messages array" });
    return;
  }

  res.setHeader("Content-Type", "text/event-stream");
  res.setHeader("Cache-Control", "no-cache");
  res.setHeader("Connection", "keep-alive");

  const lastMessage = messages[messages.length - 1];
  const userContent = typeof lastMessage.content === "string" ? lastMessage.content : "";

  // Check if the user is asking for a tool-compatible action
  const toolMatch = matchTool(userContent);

  if (toolMatch) {
    const result = await handleToolCall(toolMatch.name, toolMatch.args);
    res.write(createTextEvent(result));
  } else {
    // Default: echo with a helpful response
    const response = generateResponse(userContent);
    res.write(createTextEvent(response));
  }

  res.write(createDoneEvent());
  res.end();
});

function matchTool(content: string): { name: string; args: Record<string, string> } | null {
  const lowerContent = content.toLowerCase();

  if (lowerContent.includes("time") || lowerContent.includes("what time")) {
    return { name: "get_current_time", args: {} };
  }

  if (lowerContent.includes("random") || lowerContent.includes("uuid")) {
    return { name: "generate_uuid", args: {} };
  }

  if (lowerContent.includes("hash") || lowerContent.includes("sha256")) {
    const textMatch = content.match(/hash\s+["']?(.+?)["']?\s*$/i) ??
                      content.match(/sha256\s+["']?(.+?)["']?\s*$/i);
    return { name: "hash_text", args: { text: textMatch?.[1] ?? content } };
  }

  return null;
}

function generateResponse(userContent: string): string {
  return [
    `🤖 **Copilot Extension Response**\n\n`,
    `You said: "${userContent}"\n\n`,
    `This is a hackathon starter template. I support these tools:\n\n`,
    ...toolDefinitions.map(t =>
      `- **${t.function.name}**: ${t.function.description}\n`
    ),
    `\nTry asking me about the time, generating a UUID, or hashing some text!`,
  ].join("");
}

app.listen(PORT, () => {
  console.log(`Copilot Extension server running at http://localhost:${PORT}`);
  console.log(`POST /agent to interact with the extension`);
});
