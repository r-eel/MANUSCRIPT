# How it works

This folder describes a tool that keeps a product's plain-English description current while a coding agent builds it. The tool is itself a product maintained this way.

## Build this

Read [INSTRUCTIONS.md](INSTRUCTIONS.md). Those are the rules the finished tool must apply. This page describes the tool's own behavior.

**Explicit**

- Given only this folder and a request to build it, create a working authoring integration for the user's coding agent.
- Keep this folder in the resulting project. The integration must use these instructions directly, so editing a rule changes what the agent receives without a second edit elsewhere.
- Make the workflow available automatically after one-time enablement, including in fresh sessions. Do not require a special prompt or a separate command during development.
- Keep the portable folder free of implementation files. Someone who copies only this folder must be able to repeat the build.
- Do not generate sample applications, sample themes or demonstration projects.

## What happens during development

**Explicit**

- Apply the timing, scope and review rules in [INSTRUCTIONS.md](INSTRUCTIONS.md) to the active project, including this project itself.
- When developing this tool, keep its behavior here and reusable writing rules in INSTRUCTIONS.md. Update whichever changed.
- When developing another product, give it its own README and complete copy of the writing rules. Never copy this tool's product description into an unrelated project.
- Use the project's existing instructions when present. Preserve the independence of included folders.
- A review, a question or a second pass over unchanged behavior leaves the project alone.

**Implicit**

- Keep routine maintenance quiet. Report missing rules, incomplete coverage or conflicts that need attention.
- If the active project is unclear, resolve the target before writing. Never silently switch to another project.
- If the user asks to integrate this workflow into an existing setup, preserve unrelated instructions and avoid activating the workflow twice.

## Check the result

- In a clean copy, confirm that ordinary development work receives the rules without a reminder.
- Change a rule in a disposable copy. Confirm the next session receives the revision without rebuilding the integration.
- Confirm that leaving out this tool's README when starting an unrelated project does not drop any reusable rule.
- Check that the next generation still contains these two documents, has no dependency on its parent and can be rebuilt the same way.
- Report separately what was verified in isolation and what was verified in a live agent session.
