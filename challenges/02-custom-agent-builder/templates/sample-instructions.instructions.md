---
applyTo: "**/api/**/*.ts,**/routes/**/*.ts"
description: "Conventions for REST API route handlers — applies to files in api/ or routes/ directories."
---

# API Route Conventions

- Every route handler must validate input before processing
- Return appropriate HTTP status codes (200, 201, 400, 404, 500)
- Use typed request/response objects — no `any` types
- Wrap async handlers in try/catch with proper error responses
- Log errors with context (request ID, user, action) before returning error responses
- Use middleware for cross-cutting concerns (auth, validation, logging)
- Return consistent JSON error format: `{ "error": "message", "code": "ERROR_CODE" }`
