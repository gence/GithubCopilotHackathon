import crypto from "node:crypto";

export interface Tool {
  type: "function";
  function: {
    name: string;
    description: string;
    parameters: {
      type: "object";
      properties: Record<string, { type: string; description: string }>;
      required?: string[];
    };
  };
}

export const toolDefinitions: Tool[] = [
  {
    type: "function",
    function: {
      name: "get_current_time",
      description: "Get the current date and time in ISO format",
      parameters: {
        type: "object",
        properties: {},
      },
    },
  },
  {
    type: "function",
    function: {
      name: "generate_uuid",
      description: "Generate a random UUID v4",
      parameters: {
        type: "object",
        properties: {},
      },
    },
  },
  {
    type: "function",
    function: {
      name: "hash_text",
      description: "Generate a SHA-256 hash of the given text",
      parameters: {
        type: "object",
        properties: {
          text: { type: "string", description: "The text to hash" },
        },
        required: ["text"],
      },
    },
  },
];

export async function handleToolCall(
  name: string,
  args: Record<string, string>
): Promise<string> {
  switch (name) {
    case "get_current_time":
      return `🕐 Current time: **${new Date().toISOString()}**`;

    case "generate_uuid":
      return `🔑 Generated UUID: \`${crypto.randomUUID()}\``;

    case "hash_text": {
      const text = args.text ?? "";
      const hash = crypto.createHash("sha256").update(text).digest("hex");
      return `🔒 SHA-256 hash of "${text}":\n\`${hash}\``;
    }

    default:
      return `❓ Unknown tool: ${name}`;
  }
}
