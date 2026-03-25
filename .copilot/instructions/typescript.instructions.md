---
applyTo: "**/*.ts,**/*.tsx,**/*.js,**/*.jsx"
description: "TypeScript and JavaScript coding conventions for the hackathon."
---

# TypeScript / JavaScript Conventions

- Use TypeScript strict mode (`"strict": true` in tsconfig.json)
- Prefer `const` over `let`; never use `var`
- Use async/await instead of raw Promise chains
- Use ES module syntax (`import`/`export`), not CommonJS (`require`)
- Prefer arrow functions for callbacks and short functions
- Use template literals over string concatenation
- Name interfaces with descriptive nouns (not `I`-prefixed): `User`, `ApiResponse`
- Name types with PascalCase, variables with camelCase
- Export types and interfaces alongside their implementations
- Handle errors with try/catch at API boundaries; let errors propagate internally
- Use `unknown` instead of `any` when the type is truly unknown
- Prefer `readonly` for properties that shouldn't change after construction
