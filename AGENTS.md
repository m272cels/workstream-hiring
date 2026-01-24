# AI Agent Guidelines for workstream-hiring

This document serves as the primary source of truth for all AI agents (Antigravity, Cursor, Copilot, etc.) working in this repository. 
Please read this file completely before making changes.

## 1. Project Context

- **Framework**: Ruby on Rails 8.1.2 (Standard "Omakase" stack)
- **Language**: Ruby 3.x
- **Database**: PostgreSQL
- **Frontend**: Hotwire (Turbo + Stimulus), Tailwind CSS, Propshaft, Importmaps.
- **Testing**: Minitest (standard Rails `ActiveSupport::TestCase`).
- **Dev Environment**: Docker-based or local with `bin/dev`.

## 2. Key Commands

### Development
- **Start Server**: `bin/dev`
  - Runs Rails server and Tailwind file watcher via Foreman.
  - Using `bin/rails s` directly is discouraged as it misses CSS updates.
- **Console**: `bin/rails c`
- **Database Console**: `bin/rails dbconsole`

### Setup & Maintenance
- **Initial Setup**: `bin/setup`
  - Installs gems, prepares database, removes old logs.
  - Safe to run idempotently (repeatedly).
- **Update Environment**: `bin/setup`

### Testing
**Command Guideline**: Always run tests relevant to your changes.

- **Run All Tests**: 
  ```bash
  bin/rails test
  ```
- **Run Single Test File**:
  ```bash
  bin/rails test test/models/user_test.rb
  ```
- **Run Specific Test Case (Line Number)**:
  ```bash
  bin/rails test test/models/user_test.rb:25
  ```
- **Run System Tests** (Browser-based):
  ```bash
  bin/rails test:system
  ```

### Code Quality & Security
- **Run CI Suite** (All checks): 
  ```bash
  bin/ci
  ```
- **Lint & Fix Style**:
  ```bash
  bin/rubocop -A
  ```
  *Note: Always try to autocorrect safe issues before submitting code.*
- **Security Audit**:
  ```bash
  bin/brakeman
  bin/bundler-audit
  ```

## 3. Code Style & Conventions

### Ruby & Rails
- **Philosophy**: Follow "Omakase" Rails conventions. Don't fight the framework.
- **Linter**: configuration is in `.rubocop.yml` (inherits from `rubocop-rails-omakase`).
- **Formatting**:
  - Indentation: 2 spaces.
  - String quotes: Double quotes preferred (`"string"`).
  - Hash syntax: Ruby 1.9+ syntax (`{ key: "value" }`).
  - Trailing commas: Avoid in argument lists unless multiline.

### Frontend (Hotwire & Tailwind)
- **CSS**: 
  - Use Tailwind utility classes primarily.
  - Avoid creating new CSS classes in separate files unless creating a reusable component.
  - Keep `application.tailwind.css` clean.
- **JavaScript**:
  - Use Stimulus controllers for behavior.
  - Avoid inline `<script>` tags.
  - Use Turbo Frames and Streams for partial page updates.
  - Filenames: `kebab-case.js`.
  - Controller names: `hello_controller.js` maps to `data-controller="hello"`.

### Testing Pattern
- **Style**: Use `Minitest` (assert/refute), not usage of `RSpec` syntax (`expect`, `describe`).
- **Fixtures**: Prefer Rails fixtures (`test/fixtures/*.yml`) over factories (FactoryBot) unless strictly necessary.
- **Integration**: Write System Tests (`test/system/`) for verifying UI interactions.

## 4. Agent Workflow Rules

When you are asked to implement a feature or fix a bug, follow this process:

### Phase 1: Exploration
1.  **Read Context**: Check `bin/setup` and `Gemfile` if dependencies are unclear.
2.  **Verify State**: Run the test suite (`bin/rails test`) to confirm the baseline is green *before* you start.
3.  **Plan**: If the task is complex, outline your plan in comments or scratchpad.

### Phase 2: Implementation
1.  **TDD**: Create or modify a test case *failing* (Red) first.
    - Example: Create `test/models/new_feature_test.rb`.
    - Run: `bin/rails test test/models/new_feature_test.rb` -> FAIL.
2.  **Code**: Write the minimum code to pass the test (Green).
3.  **Refactor**: Clean up the code.
4.  **Style**: Run `bin/rubocop -A` on the file you edited.

### Phase 3: Verification
1.  **Unit Check**: Run the specific test again: `bin/rails test path/to/file.rb`.
2.  **Regression Check**: Run the full suite if the change is risky: `bin/rails test`.
3.  **Security**: If you added new params or queries, run `bin/brakeman`.
4.  **Style Check**: Run `bin/rubocop` on all changed files to ensure no lint issues before committing.

### Common Pitfalls to Avoid
- **Do not introduce RSpec**. This project uses Minitest.
- **Do not introduce React/Vue** unless explicitly asked. Use Hotwire.
- **Do not run `bundle install` manually** unless necessary. `bin/setup` handles it.
- **Do not suggest `rails db:migrate` alone** for setup; suggest `bin/setup` which handles `db:prepare`.

## 5. Troubleshooting Reference

### "Command not found"
- Ensure you are running commands from the project root.
- Ensure `bin/` files are executable (`chmod +x bin/*`).
- Use `bin/rails` instead of just `rails` to ensure the correct bundler context.

### Database Issues
- If `bin/rails db:migrate` fails, try:
  ```bash
  bin/rails db:system:change --to=postgresql
  bin/setup
  ```

### Asset Issues (Tailwind/Propshaft)
- If styles are missing, ensure `bin/dev` is running, as it runs the Tailwind watcher.
- Check `app/assets/builds` to see if output files are generated.

---
*Generated by Antigravity on 2026-01-23*

## Issue Tracking

This project uses **bd (beads)** for issue tracking.
Run `bd prime` for workflow context, or install hooks (`bd hooks install`) for auto-injection.

**Quick reference:**
- `bd ready` - Find unblocked work
- `bd create "Title" --type task --priority 2` - Create issue
- `bd close <id>` - Complete work
- `bd sync` - Sync with git (run at session end)

For full workflow details: `bd prime`

## Landing the Plane (Session Completion)

**When ending a work session**, you MUST complete ALL steps below. Work is NOT complete until `git push` succeeds.

**MANDATORY WORKFLOW:**

1. **File issues for remaining work** - Create issues for anything that needs follow-up
2. **Run quality gates** (if code changed) - Tests, linters, builds
3. **Update issue status** - Close finished work, update in-progress items
4. **PUSH TO REMOTE** - This is MANDATORY:
   ```bash
   git pull --rebase
   bd sync
   git push
   git status  # MUST show "up to date with origin"
   ```
5. **Clean up** - Clear stashes, prune remote branches
6. **Verify** - All changes committed AND pushed
7. **Hand off** - Provide context for next session

**CRITICAL RULES:**
- Work is NOT complete until `git push` succeeds
- NEVER stop before pushing - that leaves work stranded locally
- NEVER say "ready to push when you are" - YOU must push
- If push fails, resolve and retry until it succeeds
