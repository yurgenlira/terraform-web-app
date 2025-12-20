# Git Commit Rules
When generating or suggesting git commit messages:
1. ALWAYS use the Conventional Commits specification.
2. Format: `<type>(<scope>): <description>`
3. **CASE**: The entire subject line (type, scope, and description) MUST be in **lowercase**. Never use Sentence-case.
4. **Punctuation**: Never end the subject line with a period/full stop.
5. Types: feat, fix, docs, style, refactor, perf, test, chore, build, ci, revert.
6. Use the imperative mood (e.g., "add feature" NOT "added feature").
7. The description must be under 50 characters.
8. If there are breaking changes, append a '!' after the type/scope and add 'BREAKING CHANGE:' in the footer.
