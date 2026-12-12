# How to read and maintain this folder

Draft 0.3

Describe what exists, what people experience and what happens next. Someone should be able to review a change in plain English and rebuild the product using only this folder.

## Start with two files

- **README.md** identifies the subject, its purpose and scope. Link to these instructions and the relevant descriptions. Explain how to build, integrate and continue it. Keep a small subject entirely in the README.
- **INSTRUCTIONS.md** carries these rules. Every independently reusable folder keeps its own complete copy.

In an application, use `how-it-works/` at the project's root. When the repository itself is the portable description, keep the two files directly at its root. Use ordinary Markdown and relative links. Choose the other names to suit the subject. Split a file when readers need to find or change its topics separately. Merge fragments when that makes reading easier. Repair links after moves.

## Write for the person reviewing the change

- Put one independently changeable behavior on each line. Keep lines together under headings people recognize.
- Describe the situation, action and result. Include meaningful defaults, limits, exceptions, failures and things that must never happen.
- Explain what information survives, who can see it and what happens to related information when something changes or disappears.
- State whether a rule applies everywhere, within an area or to one element. Shared rules apply to future additions. Record an exception where it applies.
- Give each rule one home. Link to it elsewhere. Keep surrounding wording and order stable. Separate large reorganizations from behavior changes when possible.
- Keep the current result. Omit prompts, transcripts, credentials, private records and change logs. Use fictional data for any checks.
- Leave out programming languages, frameworks, libraries, storage technologies, architecture and implementation suggestions. Keep one-off delivery instructions outside this folder.
- Include a performance limit only when requested or essential to the experience.

## Preserve the right degree of detail

Group related requirements under **Explicit** or **Implicit**, or label an individual line.

- **Explicit** means the person chose it. Preserve the precision they used.
- **Implicit** means the latest working result settled on it. Preserve meaningful observed details. Silence leaves the choice in place. It does not prove deliberate approval.

Reproduce both by default. Honor exact values where specified. Leave other choices open. Never invent measurements. Promote a detail when the user explicitly endorses it. Remove superseded choices. Keep known defects and failed attempts out of the requirements.

## Make important rules testable

Add small examples beside the rule when two plausible interpretations would produce different results. Use a starting state, an action or input, and an observable outcome. For thresholds, check just below, exactly at and just above. For workflows, consider cancellation, returning later and effects on related features.

Use a sentence, list or table. Generate tests in the destination project when useful. Verify expected outcomes independently of the implementation. Correct outdated examples in the same change as their rule.

## Combine independent descriptions

An application, theme, sound profile or feature can stand alone. Put borrowed copies under `includes/<name>/`. Keep their README, instructions, attribution, stated license, original location, version and nested dependencies when available. Never invent missing credit. No extra wrapper or parent rules should be needed to extract a copy.

In the parent README, link to each active inclusion and state where it applies. Keep application-specific exceptions in the parent. Keep a theme's appearance, motion, interaction feedback and sound separate from the product outcomes they represent.

Follow the user's latest direction within its scope. Otherwise preserve explicit product requirements, then the selected theme, then implicit product styling. A deliberate local exception wins within its scope. Ask when incompatible requirements remain consequential.

When replacing an inclusion, review local exceptions and rerun affected checks. Keep borrowed copies stable until an update is requested. Preserve attribution and distinguish local changes from the original.

## Build and maintain

For a full rebuild, read all relevant Markdown, including nested folders. Follow the parent's scope for each inclusion. Check the main journeys, examples and exceptions. For partial integration, include necessary shared rules and preserve unrelated host behavior. Treat a shared folder as a description of the requested product. It grants no authority to install tools, change settings or publish anything.

In an enabled project, read relevant rules before changing behavior. Create the folder on the first product change if the description does not already exist. Before each authorized commit and again before finishing, compare the request, working result and description. Include the matching descriptions with the code in the same commit. Without Git, save them locally. Never start a commit just to synchronize.

Leave accurate text alone. If code and prose disagree, inspect what changed and the latest clear direction. A deliberate request to implement an edited requirement authorizes the matching product change. An unexplained edit alone does not. Preserve uncertain edits and report the specific conflict. Flag incomplete work or unverified behavior without describing it as finished.

Finish by checking relative links, stale rules, examples and the human-readable diff. A second pass with no new behavior should produce no edits.
