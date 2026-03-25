---
applyTo: "**/*.cs,**/*.csproj"
description: "C# and .NET coding conventions for the hackathon."
---

# C# / .NET Conventions

- Follow Microsoft C# coding conventions
- Use `var` for local variables when the type is obvious from the right side
- Enable nullable reference types (`<Nullable>enable</Nullable>`)
- Use pattern matching and switch expressions where appropriate
- Prefer records for immutable data types
- Use async/await consistently — suffix async methods with `Async`
- Name interfaces with `I` prefix: `IUserService`
- Name classes, methods, properties with PascalCase
- Name local variables and parameters with camelCase
- Use `string.IsNullOrEmpty()` or `string.IsNullOrWhiteSpace()` for null checks
- Prefer LINQ methods over explicit loops for collections
- Use dependency injection; avoid static classes for services
- Handle exceptions at controller/API boundaries; let domain exceptions propagate
