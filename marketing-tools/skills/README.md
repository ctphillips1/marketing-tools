# Skills

Two working skills plus the config they share.

## How these are built

Each skill separates three things that usually get tangled together:

1. **Workflow logic.** What the skill does, in what order, with what output. This is the part worth reusing and the only part tracked here.
2. **Brand inputs.** Voice, pillars, audiences, proof points, colors. These live in `brand-config.md`, which you create from the example and which git ignores.
3. **Output format.** Handed off to a document skill rather than described inline, so formatting changes in one place.

Keeping brand inputs in a config file is what makes a skill built inside one organization publishable. Swap the config, keep the logic.

## Writing a description that actually triggers

The description field is the only thing the model sees when deciding whether to load a skill. Write it for that job.

- Lead with what the skill does, then list the trigger conditions.
- Include the casual phrasing people actually use, not just the formal name of the task.
- Name the artifacts it produces, since users often ask for the artifact rather than the process.
- State when the skill applies even if the user does not name it.

Compare: "Evaluates candidates" against a description that lists resumes, transcripts, job descriptions, the informal phrasings, and the four outputs. The second one fires when it should.

## Structure

```
skills/
├── brand-config.example.md      Copy to brand-config.md and fill in
├── marketing-coordinator/       Ten marketing functions, one skill
└── candidate-evaluator/         Scored hiring rubric and executive brief
```

## Testing a skill

Run the same three prompts against it every time you change it: the obvious request, the oblique request that should still trigger it, and a request that should not trigger it. If the third one fires, the description is too broad.
