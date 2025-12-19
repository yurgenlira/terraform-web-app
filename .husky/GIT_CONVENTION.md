# Git Commit Convention & Hooks

This project uses [Husky](https://typicode.github.io/husky/) and [Commitlint](https://commitlint.js.org/) to enforce the [Conventional Commits](https://www.conventionalcommits.org/) specification.

## Conventional Commits

Commit messages must follow this format:
```
<type>(<scope>): <description>

[optional body]

[optional footer(s)]
```

### Types
- **feat**: A new feature
- **fix**: A bug fix
- **docs**: Documentation only changes
- **style**: Changes that do not affect the meaning of the code (white-space, formatting, etc)
- **refactor**: A code change that neither fixes a bug nor adds a feature
- **perf**: A code change that improves performance
- **test**: Adding missing tests or correcting existing tests
- **build**: Changes that affect the build system or external dependencies
- **ci**: Changes to our CI configuration files and scripts
- **chore**: Other changes that don't modify src or test files
- **revert**: Reverts a previous commit

### Rules
- Use the **imperative, present tense**: "change" not "changed" nor "changes".
- Do not capitalize the first letter.
- No dot (.) at the end.
- Use the `!` suffix for **breaking changes** (e.g., `feat!(api): ...`).

### Example
`feat(ec2): add support for t4g instance types`

## Git Hooks

### Pre-commit (`.husky/pre-commit`)
Scheduled to run before every commit. Currently, it executes:
- `npm test`

*Note: Ensure you have a relevant test script defined in your `package.json`.*

### Commit-msg (`.husky/commit-msg`)
Runs after the commit message is entered. It uses `commitlint` to verify adherence to the Conventional Commits specification. If the message is invalid, the commit will be rejected.

## Setup for Contributors

After cloning the repository, install the development dependencies to activate the hooks:

```bash
npm install
```

The `prepare` script in `package.json` will automatically set up Husky.

---
To bypass hooks (only for emergency use):
`git commit -m "..." --no-verify`
