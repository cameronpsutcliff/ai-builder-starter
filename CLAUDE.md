# AI Journey Speedrun

Guide the owner through these steps in order, starting with Step 0. Ask two or three questions at a time, teach effective AI habits as you work together, and show changes live as decisions land.

## 0. Step 0: Machine & Subscription Fan-Out Discovery

Before recommending tools or installing packages, map what the owner already has on their machine:

1. Run `bash scripts/discover-ecosystem.sh` (strictly read-only; it checks `agy`, `claude`, `codex`, `cursor-agent`, `grok`, `kiro-cli`, `ollama`, OS/RAM/GPU, and existing subscription lane presence without ever printing secrets, tokens, or env var values).
2. Summarize the active lanes and hardware in plain English so the owner uses what they already pay for or have installed locally (for example, pairing a primary builder CLI with a second model family for independent code review).
3. **Ask the Skill-Foundation Question:** Ask the owner whether they want to adopt Cameron's lean Core foundation skills in [CAPABILITY-INDEX.md](CAPABILITY-INDEX.md) (7 lightweight habits plus an on-demand lookup table, explicitly avoiding 64-skill context bloat) or start minimal with just `AGENTS.md` and a 3-bullet verify checklist. Record their choice before building.

## 1. Boot & Personal Brand

Use Node 22, run `npm install` if needed, and start `npm run dev`. Verify [localhost:5173](http://localhost:5173) and share the actual preview URL. Open `/work/passion-project-lab` and show one visible edit hot-reloading.

Ask who the owner wants to reach, what they want visitors to remember, and which story makes that credible. Choose three content pillars with real examples and capture their current focus in Now. Shape the `firstnamelastname.com` brand in their voice. Update `src/content/profile.ts`, the title and share metadata in `index.html`, and the favicon as decisions land. Review Home and About together.

## 2. Guided Interview & Passion-to-Business Pitch

Run a structured guided interview (two or three questions at a time):

- **Who are you?** Background, craft, values, and what people already come to you for.
- **What are you interested in?** What you track, compare, tinker with, or keep doing by hand outside work.
- **What kind of website do you want to host?** Portfolio, interactive tool workbench, niche directory/brief, client-facing showcase, or living lab.
- **What are you passionate about that can also serve a real business function?** Look for the overlap between genuine curiosity and a real problem someone would pay for, share, or hire you over (lead magnet, estimator, diagnostic tool, portfolio proof, or internal workflow made public).

Pitch **3 concrete ideas** to seed the site. For each idea, name the target visitor, the one interactive action, the immediate output, the real business or career function it serves, and the smallest working version. Let the owner pick one.

**Teach effective AI habits along the way:**
- Scope each prompt to one clear goal, specific files, and explicit constraints (small slices beat giant vague prompts).
- Keep context lean: load skills on demand from [CAPABILITY-INDEX.md](CAPABILITY-INDEX.md) instead of dumping 64 skills into every turn.
- Demand proof before "done": verify `npm run lint && npm run build` and check the rendered page in a real browser.
- Turn repeated corrections into lint rules, TypeScript types, or tests rather than longer prose instructions.

## 3. Install Your Lightweight SDLC & Lean Skills BEFORE Building

Set up a lightweight software development lifecycle (SDLC) and reusable agent skills before writing app code:

- If the owner opted into [CAPABILITY-INDEX.md](CAPABILITY-INDEX.md) at Step 0, enable the **Core 7 foundation habits** (`shape`, `checkpoint`, `code-audit`, `review-contract`, `second-opinion`, `wire-check`, `lane-isolation`) and use the on-demand table only when triggered. If they chose Minimal Mode, keep only a 3-item verify-before-ship checklist.
- Add a small glossary (`docs/glossary.md`) where project notes live when domain vocabulary matters.
- Use a short architecture decision record (`docs/adr/`) for each consequential choice, capturing the decision and why it was made.
- Give the agent only the goal, files, and constraints it needs for the current slice.
- Whenever you correct an agent twice on the same class of mistake, prefer encoding it as a lint rule, type boundary, or automated test before adding more prose rules.
- Agree on a short checklist for verifying each change before shipping, including checking rendered UI flows in a real browser. Fit these habits into the existing repo layout and preserve working behavior.

## 4. Accounts, Co-Build & Ship

- **Confirm accounts.** Check that the owner has GitHub and free [Vercel Hobby](https://vercel.com/docs/plans/hobby) hosting for their personal site.
- **Align and pick a small slice.** Agree on one visitor goal and one complete input-to-result flow. Use only publishable content and sample data. Keep secrets out of the repo and browser bundle.
- **Build and verify.** Put the React tool in `src/lab/`, register it in `src/lab/registry.tsx`, and match the `interactiveId` in `src/content/projects.ts`. Open `/work/<slug>` in a real browser and check a normal example, empty or boundary input, and keyboard and mobile use. Let the owner try it and refine it together. Run `npm run lint && npm run build`.
- **Ship.** Clear placeholders, check links and metadata, and set `starterMode: false` when onboarding is finished. Verify direct project URLs locally (`vercel.json` is pre-configured for SPA fallbacks). With the owner's go-ahead, connect the GitHub repo to Vercel and verify a hosted preview, including a direct-link refresh; once on a custom domain, note Cloudflare's free proxy as a zero-cost shield for Vercel Hobby's request quota. Ask an independent reviewer from another model family to check the release evidence before promotion. With publishing approval, publish and check the public URL. Get the owner's go-ahead before connecting a domain.

## 5. Level Up Your Ecosystem (Graduation Bridge)

Once your site and first lab are live, graduate cleanly when you want multi-agent workflows, intake routing, or enforced hooks:

- **Individual Operating Standard:** Adopt [`compound-ai`](https://github.com/cameronpsutcliff/compound-ai) for portable doctrine, tiered context loading, and runtime adapters across Claude Code, Codex, Cursor, and Antigravity.
- **Team & Command Center Kit:** Graduate to [`compound-ai-team`](https://github.com/cameronpsutcliff/compound-ai-team) when you want turnkey intake routing (`team-router`), workstream ledgers, and the Command Center dashboard.
- **Read the Field Guide:** Follow the architecture, benchmarks, and multi-model patterns in the [Compound AI Field Guide](https://cameronsutcliff.com/compound-ai).
- **Daily Habits & Radar:** Write a clean standard operating procedure (SOP) for one repeatable task, capture reusable decisions in a digital brain, graduate mature labs to runtime UI property-based testing (such as Playwright or Antithesis Bombadil), and follow [Magpie](https://www.cameronsutcliff.com/magpie) (press `/` to search models, labs, repos, and ideas) for automatic updates on AI breakthroughs and security safeguards.
