// Copyable prompts shown in the Starter Launchpad. See PROMPTS.md for the full playbook.

export interface StarterPrompt {
  id: string
  step: string
  title: string
  goal: string
  prompt: string
}

export const starterPrompts: StarterPrompt[] = [
  {
    id: 'ecosystem-discovery',
    step: 'Step 0',
    title: 'Machine & Subscription Fan-Out Discovery',
    goal: 'Map installed CLIs, hardware, and existing subscription lanes (zero secrets), and choose lean Core vs. minimal skills.',
    prompt:
      'Run bash scripts/discover-ecosystem.sh (read-only, never print secrets, tokens, or env var values) to check ' +
      'which agent CLIs and IDEs I have installed (agy, claude, codex, cursor-agent, grok, kiro-cli, ollama), my ' +
      'OS/RAM/GPU, and my existing subscription lanes. Summarize what is already ready without installing anything ' +
      'yet, then ask whether I want to adopt Cameron\'s lean Core foundation skills in CAPABILITY-INDEX.md ' +
      '(avoiding 64-skill context bloat) or start minimal.',
  },
  {
    id: 'kickoff-brand',
    step: 'Step 1',
    title: 'Boot & Personal Brand',
    goal: 'Get your site running and shape the story and three content pillars for firstnamelastname.com.',
    prompt:
      'Use Node 22, run npm install if needed, and start npm run dev. Verify http://localhost:5173, show me the ' +
      'starter lab at /work/passion-project-lab, and make one edit I can see hot-reload. Ask two or three questions ' +
      'at a time about my audience, story, three content pillars, and current focus. Shape my firstnamelastname.com ' +
      'brand in my voice and update src/content/profile.ts, index.html, and the favicon as we go.',
  },
  {
    id: 'passion-brainstorm',
    step: 'Step 2',
    title: 'Guided Interview & Passion-to-Business Pitch',
    goal: 'Uncover what you love and how it can serve a real business function, then pick from 3 concrete ideas.',
    prompt:
      'Interview me two or three questions at a time: Who am I? What am I interested in? What kind of website do ' +
      'I want to host? What am I passionate about that can also serve a real business function? Pitch 3 concrete ' +
      'interactive ideas to seed my site. For each, name the visitor, what they do, the immediate result, the real ' +
      'business function it serves, and the smallest working version. Teach me effective AI habits along the way ' +
      '(small scoped slices, lean context, lint/test guardrails, and live browser verification), and let me choose one.',
  },
  {
    id: 'engineering-skillset',
    step: 'Step 3',
    title: 'Install Your Lightweight SDLC & Lean Skills',
    goal: 'Set up a few engineering habits now (using CAPABILITY-INDEX.md if opted in) without context bloat.',
    prompt:
      'Before writing app code, help me set up a lightweight SDLC based on my choice in Step 0 (either the lean ' +
      'Core 7 habits + on-demand CAPABILITY-INDEX.md, or Minimal Mode). Add a small glossary if needed, use short ' +
      'architecture decision records (ADRs) to capture consequential choices and why we made them, give the agent ' +
      'only the context it needs for each small slice, turn repeated mistakes into lint rules or tests instead of ' +
      'adding more prose, and agree on a verify-before-shipping checklist that checks rendered UI in a real browser.',
  },
  {
    id: 'co-build-aha',
    step: 'Step 4',
    title: 'Accounts, Co-Build & Ship',
    goal: 'Confirm GitHub and free Vercel Hobby hosting, then put your first interactive passion project live.',
    prompt:
      'Confirm I have GitHub and Vercel Hobby accounts. Agree on one visitor goal and the smallest useful version. ' +
      'Build it in src/lab/, register it in src/lab/registry.tsx, and match its interactiveId in ' +
      'src/content/projects.ts. Test the project page with me, check empty and edge inputs, and refine it from ' +
      'feedback. Clear placeholders, turn off Starter Mode when ready, and run npm run lint && npm run build. With my ' +
      'go-ahead, connect GitHub to Vercel, verify a hosted preview including a direct project URL, then publish and ' +
      'check the live URL.',
  },
  {
    id: 'level-up',
    step: 'Step 5',
    title: 'Level Up Your Ecosystem (Graduation Bridge)',
    goal: 'Graduate to Compound AI Team Edition, read the Field Guide, and follow Magpie for breakthroughs.',
    prompt:
      'Help me take the next step into Compound AI. Show me how to graduate to ' +
      'https://github.com/cameronpsutcliff/compound-ai-team (or the lean individual kit at ' +
      'https://github.com/cameronpsutcliff/compound-ai) and walk me through the Field Guide at ' +
      'https://cameronsutcliff.com/compound-ai. Turn one repeatable task into a clean standard operating procedure ' +
      '(SOP), capture reusable decisions in a digital brain, explore runtime UI property testing (such as Playwright ' +
      'or Bombadil) as my app matures, and point me to https://www.cameronsutcliff.com/magpie (where I can press / ' +
      'to search models, labs, repos, and ideas) for AI breakthroughs and security safeguards.',
  },
]
