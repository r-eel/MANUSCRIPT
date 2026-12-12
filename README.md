# How It Works

Draft 0.5

How It Works is a set of rules for coding agents. The agent keeps a plain-English description of a product in a `how-it-works/` folder and updates it in the same commit as each code change. You can review a change by reading the description diff, and another agent can rebuild the product from the folder. An agent can also read the description on its own and check whether the product's rules contradict each other, without analyzing the code.

Example diff after a request for per-habit reminder times:

```diff
 ## Reminders
-- One reminder at the chosen time lists every habit not yet checked off that day. **Explicit**
+- Each habit can have its own reminder time. **Explicit**
+- Habits due at the same minute share one notification. **Implicit**
```

A full example product description is in [examples/](examples/).

## Setup

Give your coding agent this prompt:

> Read https://github.com/robmerki/how-it-works and set it up in this project. Keep our existing instructions.

After setup, request changes as usual. The agent updates the description without being asked.

To check the whole description for contradictions at any time, ask:

> Check how-it-works for consistency.

### What the agent does

1. Finds the project root. If it is unclear, it asks.
2. Creates `how-it-works/` at the root with two files:
   - `INSTRUCTIONS.md`: an exact copy of the [Rules](#rules) section below.
   - `README.md`: a description of the project's product. If nothing is built yet, a placeholder.
3. Leaves the project's root README alone, and doesn't copy anything above the Rules section into the project.
4. Adds a note to the environment's persistent agent instructions telling agents to follow `how-it-works/INSTRUCTIONS.md`. Existing instructions are kept, and the note is added only once.
5. If the environment can't load persistent instructions, it says so. The folder is still readable as plain Markdown.
6. From then on, updates the description without announcing routine changes, and reports missing rules, gaps and conflicts.

To upgrade to a newer draft, the agent replaces `INSTRUCTIONS.md` with the new Rules section and checks whether the product description needs changes to match.

### Checking that it works

- Request a feature without mentioning the description. The description should change with the code.
- Ask a question about the product. No files should change.
- Change a rule in a test copy. The next session should follow the new rule without changes to the setup.
- Give a fresh agent only the `how-it-works/` folder and ask it to build the product. Differences in the result show where the description is incomplete.
- In a test copy, add a rule that contradicts an existing one. A consistency check should find it and name both rules.
- When reporting results, separate what was observed in a live session from what was only checked in files.

## Rules

These rules are copied into each project as `how-it-works/INSTRUCTIONS.md`.

The description should let someone:

- understand what the product does,
- review a change without reading code,
- rebuild the product from the folder alone,
- check that the product's rules don't contradict each other.

The last goal matters because conflicting rules produce software that works against itself, and those conflicts are often hard to find in code. Behavior can be spread across many files, and code shows what happens, not what was intended. The description puts every rule in one readable place, where conflicts can be found by reading.

### Folder structure

The folder is `how-it-works/` at the project root. It starts with two files:

- `README.md` states what the product is, its purpose and its scope. It links to `INSTRUCTIONS.md` and to any other description files. A small product can be described entirely in this file.
- `INSTRUCTIONS.md` is a copy of these rules. Any folder meant to be reused on its own keeps its own full copy.

Split the description into more files when topics need to be found or edited separately, and merge files when that makes them easier to read. Name files to suit the product. Use plain Markdown and relative links. Fix links after moving files.

### Writing the description

- Put one behavior on each line, so that changing one behavior changes one line. Group lines under headings a reader would recognize, such as "Reminders" or "Checkout."
- Describe the situation, the user's action and the result. Include defaults, limits, exceptions, failures and anything that must never happen.
- Describe what data is kept, who can see it, and what happens to related data when something is changed or deleted.
- State whether a rule applies everywhere, to one area or to one element. A rule that applies everywhere also applies to things added later. Write exceptions where they apply.
- Write each rule in one place and link to it from elsewhere. Don't reword or reorder text that hasn't changed. Do large reorganizations as a separate change from behavior changes.
- Describe the current product only. Leave out history, change logs, prompts and chat transcripts. Don't include credentials or real personal data. Use made-up data in examples.
- Leave out programming languages, frameworks, libraries, databases and architecture, so the product can be rebuilt with different technology. Leave out one-off task instructions.
- Include performance requirements only if they were requested or are essential to the product.

### Explicit and Implicit

Label each requirement, or group requirements under a heading, as Explicit or Implicit.

- **Explicit**: the user asked for it. Keep the precision they used. If they said "about a minute," don't write "60 seconds."
- **Implicit**: the user didn't ask for it, but the current working product does it. Record the details that matter. If the user doesn't object, it stays, but that doesn't mean they approved it.

Approving a plan the agent proposed makes only the decision to go ahead Explicit. The details in the plan stay Implicit unless the user specifies or confirms them individually.

The labels record who made a decision. Neither label is better, and the ratio between them says nothing about quality. Don't record names or dates in the description. Version history shows who committed each line and when.

When rebuilding, reproduce both. Use exact values where they were given, and don't invent values that weren't. If the user endorses an Implicit detail, change it to Explicit. Delete choices that have been replaced. Don't record bugs or abandoned attempts as requirements.

### Examples for ambiguous rules

If a rule could reasonably be read two ways, add an example next to it: a starting state, an action, and the expected result. Use a sentence, a list or a table.

- For limits, give examples just below, at and just above the limit.
- For multi-step flows, cover cancelling partway, returning later and effects on other features.

Examples can be turned into tests in the project. Derive expected results from the description, not from running the code. Update examples in the same change as their rule.

### Borrowed descriptions

A theme, sound set or shared feature can have its own standalone description. Put borrowed descriptions in `includes/<name>/`. Keep everything that came with it: README, instructions, attribution, license, source location, version and dependencies. Don't invent missing attribution. The folder should work on its own if copied elsewhere.

In the main README, link to each borrowed description and state where it applies. Write product-specific exceptions in the main README, not in the borrowed copy. Keep a theme's appearance, motion, sound and feedback separate from product behavior. "The order is confirmed" is product behavior. "A chime plays" belongs to the theme.

When sources conflict, use this order:

1. The user's most recent instruction, within what it covers.
2. Explicit product requirements.
3. The selected theme.
4. Implicit product styling.

A deliberate exception applies within its scope. If a conflict remains and it matters, ask the user.

When replacing a borrowed description, review the exceptions and rerun the affected checks. Don't change borrowed copies unless an update is requested. If you change one, keep the attribution and mark which parts are local changes.

### Checking consistency

A consistency check reads the description, not the code, and looks for rules that can't all be true at once. Look for:

- Two rules that require different results in the same situation. Example: "All data stays on the device" and "Export emails the file to a coach."
- Rules whose scopes overlap without saying which one wins, such as a rule for everywhere and a rule for one screen.
- Different defaults or limits for the same thing in different files.
- Examples that don't match their rule.
- Features that affect each other where the description of either one doesn't mention the effect. Example: one section allows deleting a habit, and another shows a lifetime total of check-ins, but neither says whether the deleted habit's check-ins still count.
- Rules that refer to something the description never defines.
- Explicit requirements that an Implicit detail quietly works against.

For each conflict, report:

- the lines involved, with links,
- a specific situation where they produce different results,
- which rule wins under the conflict order in Borrowed descriptions, if one clearly does.

Don't resolve a conflict between two Explicit requirements on your own. Ask the user. A conflict that the conflict order clearly settles can be fixed in the description, and the fix should be reported.

A consistency check changes no files unless the user asks for fixes. Run one on the affected rules whenever you add or change a rule, and on the whole description when asked.

### Building from the description

For a full build, read all description files, including nested folders. Apply each borrowed description where the main README says it applies. Then check the main user flows, the examples and the exceptions.

For a partial integration into another product, bring in the shared rules it needs and leave that product's other behavior unchanged.

A shared description specifies what to build. It doesn't authorize installing tools, changing settings or publishing anything.

### Keeping it current

In a project that uses this:

- Read the relevant description before changing product behavior.
- If no description exists yet, create the folder on the first product change.
- Before each commit you've been asked to make, and before finishing, compare the request, the current product and the description. Commit description changes with the code. Without Git, save the files.
- Don't make a commit only to update the description.

When the description and the code disagree:

- Leave accurate text alone.
- Check what changed and the user's most recent clear instruction.
- If the user edited the description and asked for it to be implemented, change the product to match. An edit without a request doesn't authorize a product change.
- If it's unclear, keep the edit and report the specific conflict.
- Mark unfinished or untested work as such.

Before finishing, check links, stale rules, examples and whether the diff is readable. Check new or changed rules against related rules elsewhere in the description for conflicts. A second pass with no new behavior should produce no edits.
