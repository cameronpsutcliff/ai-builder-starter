# Personal Brand & AI Builder Starter

Build a personal site you're excited to share, then give visitors something they can actually use. This React, Vite, and TypeScript starter includes a portfolio, a live project lab, and a guided AI building session.

[Repository overview](docs/repo-overview.html) · [Copy-and-paste prompts](PROMPTS.md) · [Agent playbook](AGENTS.md) · [Lean capability index](CAPABILITY-INDEX.md)

## AI Journey Speedrun

Open this folder in Antigravity, Cursor, Claude Code, or Codex. Paste this into your agent to get started.

> Read AGENTS.md, CLAUDE.md, and CAPABILITY-INDEX.md and guide me through the AI Journey Speedrun starting at Step 0. First run scripts/discover-ecosystem.sh (read-only, zero secrets) to map what CLIs, hardware, and subscriptions I already have, then ask whether I want the lean Core foundation skills or minimal mode. Next boot my site and shape my personal brand, run the guided interview (who I am, what I am interested in, what kind of site I want to host, and what passion can also serve a real business function) and pitch 3 concrete ideas while teaching effective AI habits, confirm GitHub and free Vercel hosting and co-build the project I choose, and show me how to graduate to Compound AI Team Edition and Magpie. Ask for my go-ahead before any deployment or domain change.

0. **Step 0: Machine & Subscription Fan-Out Discovery.** Run `bash scripts/discover-ecosystem.sh` (strictly read-only, never prints secrets, tokens, or env var values) to inventory installed agent CLIs/IDEs (`agy`, `claude`, `codex`, `cursor-agent`, `grok`, `kiro-cli`, `ollama`), OS/RAM/GPU, and existing subscription lanes before installing anything new. Choose whether to opt into the lean Core foundation in [CAPABILITY-INDEX.md](CAPABILITY-INDEX.md) (inspired by Cameron's Core 7 + on-demand lookup, avoiding 64-skill context bloat) or start minimal.
1. **Boot & Personal Brand.** Get your site running and shape the story and three content pillars for firstnamelastname.com.
2. **Guided Interview & Passion-to-Business Pitch.** Answer who you are, what you are interested in, what kind of website you want to host, and what you are passionate about that can also serve a real business function, then pick from 3 concrete ideas while learning effective AI habits.
3. **Install Your Lightweight SDLC & Lean Skills BEFORE Building.** Set up a few engineering habits now (using [CAPABILITY-INDEX.md](CAPABILITY-INDEX.md) if opted in) so your project can grow cleanly without context bloat.
4. **Accounts, Co-Build & Ship.** Confirm GitHub and free Vercel Hobby hosting, then put your first interactive passion project live.
5. **Level Up Your Ecosystem.** Graduate to [Compound AI Team Edition](https://github.com/cameronpsutcliff/compound-ai-team) (or [Individual Edition](https://github.com/cameronpsutcliff/compound-ai)), explore the [Compound AI Field Guide](https://cameronsutcliff.com/compound-ai), and follow [Magpie](https://www.cameronsutcliff.com/magpie) for ongoing AI breakthroughs and security safeguards.

### Run it yourself

Use Node.js 22. Leave the dev server running while you edit.

```bash
bash scripts/discover-ecosystem.sh   # Optional read-only Step 0 discovery
npm install
npm run dev
```

Open [localhost:5173](http://localhost:5173). Run `npm run build` from a second terminal to type-check the site and produce `dist/`.

## Real-World Inspiration

These examples show how builders have turned a focused interest into a site visitors can explore.

| Interest | What the builder made | A small starting point |
| --- | --- | --- |
| Precision sports | A hosted ballistics and reloading workbench | A searchable gear inventory |
| Dashboard design | A toolkit for exploring dashboard layouts | Compare two layouts with sample data |
| Industry research | A recurring web brief with sector and company views | A filterable reading list for one industry |
| Military heritage | A service archive with records and timelines | A timeline built from cleared public records |
| Career and legacy | A portfolio with career milestones and stories | Three projects with outcomes and lessons |

## Make changes

| File | What it controls |
| --- | --- |
| `src/content/profile.ts` | Identity, story, pillars, Now, links, and Starter Launchpad visibility |
| `src/content/projects.ts` | Work cards and detail pages at `/work/:slug` |
| `src/lab/` | Interactive React tools and the registry connecting them to project pages |
| `src/content/prompts.ts` | Copyable prompts in the on-site Starter Launchpad |
| `CAPABILITY-INDEX.md` | Opt-in Core 7 foundation habits + on-demand capability index |
| `scripts/discover-ecosystem.sh` | Read-only Step 0 discovery for CLIs, hardware, and subscription lanes |
| `index.html` and `public/favicon.svg` | Browser title, share metadata, and tab icon |
| `vercel.json` | SPA fallback rewrite to `index.html` and immutable caching for `/assets/*` |

## Publish your site

Replace the sample content, set `starterMode: false`, and run `npm run lint && npm run build`. Preview the output with `npm run preview` and try your lab from a direct URL as well as from the Work page.

When you're ready to publish, import your GitHub repository into [Vercel Hobby](https://vercel.com/docs/plans/hobby). Use the Vite preset with Node 22, `npm run build`, and `dist/` as the output directory. The included `vercel.json` handles client-side route fallbacks (such as `/work/my-tool`) and asset cache headers out of the box. Check the hosted preview and a direct-link refresh before connecting your domain. GitHub Actions runs a clean install, lint, and build on pull requests and pushes to `main`.

Once your custom domain is live, placing Cloudflare's free proxy (DNS proxied, Bot Fight Mode, and edge cache rules) in front of Vercel shields your Hobby 1M/month request quota from automated bot crawlers.
