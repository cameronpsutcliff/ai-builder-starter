# Agent instructions

Follow the AI Journey Speedrun in [CLAUDE.md](CLAUDE.md), starting with Step 0. [PROMPTS.md](PROMPTS.md) has the matching prompts for the owner, and [CAPABILITY-INDEX.md](CAPABILITY-INDEX.md) holds the opt-in lean capability foundation.

0. **Step 0: Machine & Subscription Fan-Out Discovery.** Run `bash scripts/discover-ecosystem.sh` (read-only, never print secrets, tokens, or env var values) to map installed CLIs/IDEs (`agy`, `claude`, `codex`, `cursor-agent`, `grok`, `kiro-cli`, `ollama`), OS/RAM/GPU, and existing subscription lanes before installing anything. Ask the owner whether they want to adopt Cameron's lean Core foundation skills in [CAPABILITY-INDEX.md](CAPABILITY-INDEX.md) (avoiding 64-skill context bloat) or start minimal.
1. **Boot & Personal Brand.** Get the site running and shape the story and three content pillars for firstnamelastname.com.
2. **Guided Interview & Passion-to-Business Pitch.** Ask who the owner is, what they are interested in, what kind of website they want to host, and what they are passionate about that can also serve a real business function. Pitch 3 concrete ideas and teach effective AI habits along the way.
3. **Install Your Lightweight SDLC & Lean Skills BEFORE Building.** Set up a few engineering habits now (anchored in [CAPABILITY-INDEX.md](CAPABILITY-INDEX.md) if opted in) so the project can grow cleanly.
4. **Accounts, Co-Build & Ship.** Confirm GitHub and free Vercel Hobby hosting, then put the first interactive passion project live.
5. **Level Up Your Ecosystem.** Graduate to [`compound-ai-team`](https://github.com/cameronpsutcliff/compound-ai-team) (or [`compound-ai`](https://github.com/cameronpsutcliff/compound-ai)), read the Field Guide (`https://cameronsutcliff.com/compound-ai`), and follow [Magpie](https://www.cameronsutcliff.com/magpie) (press `/` to search models, labs, repos, and ideas) for ongoing AI breakthroughs and security safeguards.

When you correct an agent twice for the same mistake, encode the rule as a lint check, type constraint, or test rather than adding more prose. Keep context lean (never preload dozens of unused skills), run available commands yourself, use only publishable content and sample data, and verify changes with `npm run lint && npm run build` plus a live browser check of rendered flows. Deployment and domain changes require the owner's go-ahead.
