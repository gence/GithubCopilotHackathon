---
description: "A reusable prompt for generating test suites. Invoke with /generate-tests to create unit tests for existing code."
mode: "agent"
---

# Generate Tests

Create a comprehensive test suite for the specified code.

## Instructions

1. Read the target file(s) the user wants tested
2. Identify all public functions and methods
3. Generate tests covering:
   - Happy path (normal inputs, expected outputs)
   - Edge cases (empty inputs, boundary values)
   - Error cases (invalid inputs, missing fields)
4. Use the appropriate testing framework:
   - **TypeScript**: vitest or jest
   - **Python**: pytest
   - **C#**: xUnit or NUnit
5. Follow the naming convention: `describe('<function>') → it('should <behavior>')`
6. Include setup/teardown when needed

## Output
- Create test files alongside the source
- Include clear test descriptions
- Add comments for non-obvious test rationale
