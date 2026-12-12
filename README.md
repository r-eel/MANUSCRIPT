# How It Works

Draft 0.4

A plain-English description of your software that your coding agent keeps up to date while it builds.

You ask for a change, and the agent updates the code and the description in the same commit. Reviewers read the Markdown diff to see what the product does now. A different agent can rebuild the product from the description alone, in whatever technology you pick.

```diff
 ## Reminders
-- One reminder at the chosen time lists every habit not yet checked off that day. **Explicit**
+- Each habit can have its own reminder time. **Explicit**
+- Habits due at the same minute share one notification. **Implicit**
```

## Use it

Point your coding agent at this file:

> Read https://github.com/robmerki/how-it-works and set it up in this project. Keep our existing instructions.

After that, describe changes as you normally would. To see what a finished folder and a typical change look like, browse [examples/](examples/).

This file is everything an agent needs. The examples are for people and are never copied into a project.

## Setup (for the agent)

When asked to set this up in a project:

1. Find the project root. If it is unclear, ask before writing anything.
2. Create `how-it-works/` at the root with two files:
   - `INSTRUCTIONS.md`: a complete, unedited copy of the [Rules](#rules) section below, from its heading to the end of this file.
   - `README.md`: a new description of this product, written by following the rules. If the product has no behavior yet, write a short placeholder that names it and links to `INSTRUCTIONS.md`.
3. Never overwrite the project's root README. Never copy this intro, this setup section or the examples into the project.
4. Use the environment's persistent instruction mechanism to tell future agents to follow `how-it-works/INSTRUCTIONS.md`. Keep everything already there, and add the instruction only once.
5. If the environment cannot load instructions automatically, say so. The folder still works as plain Markdown.
6. Keep routine updates quiet from then on. Report missing rules, incomplete coverage and unresolved conflicts.

To upgrade a project to a newer draft, replace `how-it-works/INSTRUCTIONS.md` with the new Rules section. Then check the product description against anything the new rules change.

## Check that it works

- Request a behavior change without mentioning documentation. Check that the description changes along with the code.
- Ask a question about the product. Check that no files change.
- Change a rule in a disposable copy. Check that a later session follows it without any edits to the integration.
- Give a fresh agent only a project's `how-it-works/` folder and ask it to build the product. Note where the result drifts.
- Keep checks done on files separate from behavior observed in a live session.

## Rules

These rules travel with every `how-it-works/` folder. Describe what exists, what people experience and what happens next. Someone should be able to review a change in plain English and rebuild the product using only the folder.

### The folder

- **README.md** names the subject and gives its purpose and scope. It links to `INSTRUCTIONS.md` and to the other descriptions, and explains how to build, integrate and continue the subject. A small subject fits entirely in the README.
- **INSTRUCTIONS.md** holds these rules. Every independently reusable folder keeps its own complete copy.

Use `how-it-works/` at the project's root. Use ordinary Markdown and relative links. Name any other files to suit the subject. Split a file when readers need to find or change its topics separately. Merge fragments when that makes reading easier. Fix links after moving files.

### Write for the person reviewing the change

- Put one independently changeable behavior on each line. Group lines under headings people recognize.
- Describe the situation, the action and the result. Include meaningful defaults, limits, exceptions, failures and things that must never happen.
- Explain what information survives, who can see it and what happens to related information when something changes or disappears.
- State whether a rule applies everywhere, within one area or to one element. Shared rules apply to future additions too. Record an exception where it applies.
- Give each rule one home and link to it from elsewhere. Keep the surrounding wording and order stable. Where possible, make large reorganizations separately from behavior changes.
- Describe the current result only. Leave out prompts, transcripts, credentials, private records and change logs. Use fictional data in any checks.
- Leave out programming languages, frameworks, libraries, storage technologies, architecture and implementation suggestions. Keep one-off delivery instructions outside the folder.
- Include a performance limit only when someone asks for it or it is essential to the experience.

### Preserve the right degree of detail

Group related requirements under **Explicit** or **Implicit**, or label individual lines.

- **Explicit** means the person chose it. Keep the precision they used.
- **Implicit** means the latest working result settled on it. Keep observed details that matter. When the person says nothing, the choice stays, but silence does not prove they deliberately approved it.

Reproduce both by default. Honor exact values where they are given and leave other choices open. Never invent measurements. Promote a detail to Explicit when the user explicitly endorses it. Remove choices that have been replaced. Keep known defects and failed attempts out of the requirements.

### Make important rules testable

When two reasonable readings of a rule would give different results, add a small example beside it: a starting state, an action or input, and an observable outcome. For thresholds, check just below, exactly at and just above. For workflows, consider cancellation, coming back later and effects on related features.

Use a sentence, a list or a table. Generate tests in the destination project when that is useful. Verify expected outcomes without relying on the implementation. Correct an outdated example in the same change as its rule.

### Combine independent descriptions

An application, theme, sound profile or feature can stand alone. Put borrowed copies under `includes/<name>/`. Keep their README, instructions, attribution, stated license, original location, version and nested dependencies where available. Never invent missing credit. A copy should be extractable without any extra wrapper or parent rules.

In the parent README, link to each active inclusion and say where it applies. Keep application-specific exceptions in the parent. Keep a theme's appearance, motion, interaction feedback and sound separate from the product outcomes they represent.

Follow the user's latest direction within its scope. Otherwise, explicit product requirements come first, then the selected theme, then implicit product styling. A deliberate local exception wins within its scope. Ask when incompatible requirements still matter.

When replacing an inclusion, review local exceptions and rerun the affected checks. Leave borrowed copies unchanged until someone asks for an update. Keep the attribution, and mark which changes are local and which come from the original.

### Build and maintain

For a full rebuild, read all relevant Markdown, including nested folders. Follow the parent's scope for each inclusion. Check the main journeys, examples and exceptions. For a partial integration, bring in the shared rules that are needed and leave unrelated host behavior alone. A shared folder describes the requested product only. It grants no authority to install tools, change settings or publish anything.

In an enabled project, read the relevant rules before changing behavior. If no description exists yet, create the folder on the first product change. Before each authorized commit, and again before finishing, compare the request, the working result and the description. Commit the matching descriptions together with the code. Without Git, save them locally. Never start a commit only to bring the description up to date.

Leave accurate text alone. If the code and the prose disagree, look at what changed and at the latest clear direction. A deliberate request to implement an edited requirement authorizes the matching product change. An unexplained edit on its own does not. Keep uncertain edits and report the specific conflict. Flag incomplete work or unverified behavior instead of describing it as finished.

Finish by checking relative links, stale rules, examples and the human-readable diff. A second pass with no new behavior should produce no edits.
