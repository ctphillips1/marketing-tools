# marketing-tools

AI configuration, evaluation frameworks and operating playbooks I use to run marketing work. Built while leading marketing technology at a large health system and, before that, running lifecycle and growth for DTC brands.

Everything here is genericized. Employer names, vendor contract terms, brand standards, budget figures and anything tied to a specific person or patient population have been removed. Brand-specific inputs are isolated in config files so you can fork a tool, swap the config and run it.

## What this is for

Most published prompt repos are single prompts. This is the layer above that: a configuration hierarchy, a set of skills that share it, and the frameworks and playbooks those skills produce. If you are standing up AI workflows for a marketing team rather than for yourself, start with `config/hierarchy-reference.md` and `playbooks/ai-rollout-marketing-team.md`.

## Structure

```
marketing-tools/
├── config/
│   ├── hierarchy-reference.md          How the layers stack and what wins on conflict
│   ├── writing-style-rules.md          Voice, banned words, formatting defaults
│   ├── custom-instructions.md          Account-level instructions
│   └── cli-global-instructions.md      Command line global config
│
├── skills/
│   ├── README.md                       Skill anatomy, naming, trigger writing
│   ├── brand-config.example.md         Fill this in, then the skills below work
│   ├── marketing-coordinator/          Multi-function marketing skill
│   └── candidate-evaluator/            Scored hiring rubric and candidate brief
│
├── frameworks/
│   ├── paid-social-ad-scorer.md        Creative scoring rubric with weighting
│   ├── channel-reallocation-test.md    Matched split design, cost per quality outcome
│   ├── cmp-evaluation-matrix.md        Consent management selection criteria
│   └── accessibility-checklist.md      WCAG checks scoped to marketing output
│
├── playbooks/
│   ├── ai-rollout-marketing-team.md    Change management for a large team
│   ├── trend-response.md               Riding a trend when you have distribution
│   └── unsubscribe-sync-checklist.md   Cross-platform opt-out failure post-mortem
│
├── templates/
│   ├── team-project-package/           Project instructions, memo and tracker set
│   └── dam-bulk-ingest-workflow.md     Metadata and rights batching SOP
│
├── LICENSE
└── .gitignore
```

## Start here

**Setting up AI config for a team.** `config/hierarchy-reference.md`, then `skills/README.md`.

**Evaluating creative or channels.** `frameworks/paid-social-ad-scorer.md` and `frameworks/channel-reallocation-test.md`. The test design writeup includes the measurement flaw that prompted it, which is the useful part.

**Rolling AI out to people who did not ask for it.** `playbooks/ai-rollout-marketing-team.md`. Short version: in person beats self-serve docs.

**Ops problems.** `templates/dam-bulk-ingest-workflow.md` includes before and after time estimates for a rights-heavy asset library. `playbooks/unsubscribe-sync-checklist.md` exists because two platforms sent the same HTML and only one recorded the opt-outs.

## Using the skills

1. Copy `skills/brand-config.example.md` to `brand-config.md`.
2. Fill in voice, audience, proof points and any compliance constraints.
3. Drop the skill folder into your skills directory.

The skills read the config rather than hardcoding a brand, so the same skill works across accounts.

## Notes on scope

These tools assume a regulated or brand-governed environment. That shows up as consent checks, accessibility passes and approval steps that a pure DTC setup would not need. Strip what does not apply.

## License

MIT. Use it, fork it, ship it. Attribution appreciated, not required.
