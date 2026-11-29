# Capability Index (Lean Opt-In Foundation)

Loading 60+ skills into every agent session wastes tokens, slows down responses, and buries the rules that actually matter. Instead of bulk-loading everything, keep a tiny always-on foundation (inspired by Cameron Sutcliff's Core 7) and load specialized capabilities **only on demand**.

At Step 0 / Step 3, the agent should ask whether you want **Minimal Mode** or the **Lean Core Foundation** below.

## Choose Your Setup

| Mode | Best For | What Gets Loaded |
|---|---|---|
| **Minimal Mode** | Fast weekend prototype or single-session test | `AGENTS.md` + `CLAUDE.md` + a 3-bullet verify-before-ship checklist |
| **Lean Core Foundation (Recommended)** | Building a real personal brand site + interactive labs that grow over time | Core 7 lightweight habits below + on-demand lookup table (`CAPABILITY-INDEX.md`) + short ADRs/glossary when needed |
| **Graduate to Full Kit** | Multi-repo workflows, team intake routing, or hard runtime hooks | Upgrade to [`compound-ai`](https://github.com/cameronpsutcliff/compound-ai) or [`compound-ai-team`](https://github.com/cameronpsutcliff/compound-ai-team) |

---

## Core 7 Foundation Habits (Zero-Bloat Always-On Set)

Keep these seven habits lightweight. Each one fits in a sentence so it never floods your context window:

1. **`shape`** - Before writing UI or lab code, run a short discovery check: who is the visitor, what is the one input-to-result action, and what is the smallest working slice?
2. **`checkpoint`** - Before a long task, compaction, or stopping mid-feature, write a short handoff note (what is done, what failed, what comes next) so the next session picks up cleanly.
3. **`code-audit`** - Periodically scan the repo for dead code, unused imports, stale sample placeholders, and broken routes.
4. **`review-contract`** - Before merging or deploying, do a read-only diff review focused on bugs, edge cases, accidental secrets, and accessibility.
5. **`second-opinion`** - Before shipping a major change, ask a second model family (for example, Codex reviewing Claude, or Gemini reviewing Cursor) to critique the diff independently.
6. **`wire-check`** - Never say "done" from code inspection alone. Prove the change is wired and live: run `npm run lint && npm run build` and verify the rendered route in a real browser.
7. **`lane-isolation`** - Never mix personal GitHub/cloud credentials, repos, or tokens with employer or client workspaces.

---

## On-Demand Capability Index (Read Only When Triggered)

Do **not** preload these workflows into every prompt. Only load or apply the row you need for the current task:

| Capability | Trigger | What to Do / Create |
|---|---|---|
| `ecosystem-discovery` | Starting on a new machine or switching tools | Run `bash scripts/discover-ecosystem.sh` (read-only, zero secrets) to map installed CLIs, OS/RAM/GPU, and active lanes. |
| `adr` | Making a consequential architecture, library, or hosting decision | Add a short note under `docs/adr/NNN-title.md` with context, decision, and tradeoff. |
| `glossary` | Defining domain terms for a passion project | Maintain a short `docs/glossary.md` so the agent uses consistent vocabulary. |
| `ui-polish` | Before setting `starterMode: false` or sharing a lab publicly | Check mobile layout, keyboard navigation, empty/error states, and contrast on `/work/:slug`. |
| `browser-qa` | After adding a route or interactive lab | Run `npm run preview` and open both `/` and `/work/<slug>` directly (testing a hard refresh for SPA fallback). |
| `rule-from-mistake` | Correcting the agent twice for the same mistake | Encode the rule as an ESLint check, TypeScript type, or test instead of adding more prose. |
| `sop-capture` | Repeating a workflow more than twice | Save a short step-by-step checklist in `docs/sops/` and keep prompts slim. |
| `graduation` | Ready for cross-agent enforcement, multi-workstream intake, or team kits | Follow the graduation bridge in `CLAUDE.md` to `compound-ai-team` and the Field Guide at `https://cameronsutcliff.com/compound-ai`. |
