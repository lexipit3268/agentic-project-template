# Agentic Project Template

A reusable, tool-agnostic GitHub repository template for AI-assisted software engineering (`Antigravity`, `Claude Code`, `Codex`) with a standardized **17-skill SDLC + Engineering workflow**, **4 generic review subagents**, **3 starter glob rules**, **CodeGraph MCP**, and a structured **`docs/` skeleton**.

## Quick Start

```powershell
# 1. Clone or create a repo from this template, then initialize the project name:
.\scripts\init.ps1 -ProjectName "MyProject"

# 2. Optional: index codebase with CodeGraph
codegraph index

# 3. Start building with your AI Coding Agent:
#    /product-spec -> /tech-stack -> /system-design -> /design-system -> /spec-review
```

## Included Skills (17)

- **SDLC (9):** `product-spec`, `tech-stack`, `system-design`, `design-system`, `spec-review`, `adr`, `screen-spec`, `backend-module`, `dod-check`
- **Engineering (8):** `brainstorm`, `plan`, `api-sync`, `e2e-browser`, `git-commit`, `git-merge`, `new-skill`, `humanize`
