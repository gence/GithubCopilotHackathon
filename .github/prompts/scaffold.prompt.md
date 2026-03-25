---
description: "A reusable prompt for scaffolding new projects. Invoke with /scaffold to quickly set up a new TypeScript, Python, or C# project."
mode: "agent"
---

# Project Scaffold

Set up a new project with the right structure, configuration, and dependencies.

## Parameters

The user should specify:
- **Language**: TypeScript, Python, or C#
- **Type**: REST API, CLI tool, web app, or library
- **Name**: Project name

## Process

1. Ask which language and project type if not specified
2. Create the project directory structure
3. Add configuration files (tsconfig.json / pyproject.toml / .csproj)
4. Set up linting and formatting
5. Add a basic README
6. Initialize git

## TypeScript Template
```
project/
├── src/
│   └── index.ts
├── tests/
│   └── index.test.ts
├── package.json
├── tsconfig.json
└── README.md
```

## Python Template
```
project/
├── src/
│   └── __init__.py
├── tests/
│   └── test_main.py
├── pyproject.toml
└── README.md
```

## C# Template
```
project/
├── src/
│   └── Program.cs
├── tests/
│   └── UnitTests.cs
├── project.csproj
└── README.md
```

Follow the coding conventions defined in `.copilot/instructions/` for the chosen language.
