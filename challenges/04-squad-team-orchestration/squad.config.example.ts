// Squad SDK-First Configuration Example
// Use this as a starting point if you prefer TypeScript over markdown for team config.
// Run `squad build` to generate .squad/ files from this config.

import { defineSquad, defineTeam, defineAgent } from "@bradygaster/squad-sdk";

export default defineSquad({
  team: defineTeam({
    name: "Hackathon Squad",
    members: ["@lead", "@frontend", "@backend", "@tester"],
  }),
  agents: [
    defineAgent({
      name: "lead",
      role: "Technical Lead",
      model: "claude-sonnet-4",
      expertise: [
        "Architecture decisions",
        "Code review coordination",
        "Sprint planning",
        "Technical documentation",
      ],
    }),
    defineAgent({
      name: "frontend",
      role: "Frontend Developer",
      model: "claude-sonnet-4",
      expertise: [
        "React and TypeScript",
        "CSS and responsive design",
        "Component architecture",
        "Accessibility",
      ],
    }),
    defineAgent({
      name: "backend",
      role: "Backend Developer",
      model: "claude-sonnet-4",
      expertise: [
        "Node.js and Express",
        "REST API design",
        "Database schema design",
        "Authentication and authorization",
      ],
    }),
    defineAgent({
      name: "tester",
      role: "QA Engineer",
      model: "claude-sonnet-4",
      expertise: [
        "Unit and integration testing",
        "End-to-end testing with Playwright",
        "Test strategy and coverage",
        "Bug reporting and triage",
      ],
    }),
  ],
});
