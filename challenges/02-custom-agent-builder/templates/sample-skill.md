---
description: "Use when: generating API documentation, creating OpenAPI specs, documenting REST endpoints, or producing developer guides from code."
---

# API Documentation Generator

Generate comprehensive API documentation from source code and route definitions.

## Process

1. Scan the project for route/endpoint definitions
2. Extract HTTP method, path, parameters, request body, and response types
3. Generate documentation in Markdown format
4. Include request/response examples
5. Group endpoints by resource/domain

## Output Template

For each endpoint, produce:

```markdown
### METHOD /path/to/endpoint

**Description**: What this endpoint does

**Parameters**:
| Name | In | Type | Required | Description |
|------|-----|------|----------|-------------|
| id   | path | string | yes | Resource identifier |

**Request Body** (if applicable):
(json code block with example)

**Response** (200):
(json code block with example)

**Error Responses**:
- 400: Invalid input — (description)
- 404: Resource not found
- 500: Internal server error
```

## Conventions
- Use the project's naming conventions from `.copilot/instructions/`
- Include authentication requirements if present
- Note rate limits or pagination when applicable
