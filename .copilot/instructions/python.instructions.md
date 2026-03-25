---
applyTo: "**/*.py"
description: "Python coding conventions for the hackathon."
---

# Python Conventions

- Follow PEP 8 style guidelines
- Use type hints for all function parameters and return values
- Use f-strings for string formatting
- Use `pathlib.Path` for file system operations
- Prefer list/dict/set comprehensions over explicit loops when readable
- Use `dataclasses` or `pydantic` for data structures
- Use `logging` module instead of `print()` for non-user-facing output
- Name classes with PascalCase, functions/variables with snake_case
- Keep imports organized: stdlib → third-party → local (with blank lines between)
- Use context managers (`with` statements) for resource management
- Handle exceptions at system boundaries; use specific exception types
- Use `if __name__ == "__main__":` guard in scripts
