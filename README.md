# How It Works

A simple convention for keeping a plain-English description of software up to date as you build it with any coding agent.

Ask for a product change. The agent updates the behavior and its description together. A reviewer can understand the change from the Markdown diff. A different agent can rebuild the product from the folder alone, using the technology of your choice.

## Use it on your project

Give your coding agent this repository with a one-time setup request.

> Integrate How It Works into this project. Preserve our existing instructions and keep the description current as we work.

The agent creates a `how-it-works/` folder in your project. Its README describes your product. Its [INSTRUCTIONS.md](INSTRUCTIONS.md) carries the portable writing rules. Larger projects can add files and include independent features or themes.

After setup, describe changes normally. Automatic maintenance across sessions depends on the environment supporting persistent instructions. Reading and sharing the folder requires only Markdown.

## Rebuild this workflow

This repository **is** the portable folder. Copy both files into an empty directory and ask a coding agent to **“Build this.”**

### Explicit requirements

- Read [INSTRUCTIONS.md](INSTRUCTIONS.md) and use it directly as the single source of writing rules.
- When rebuilding this workflow, keep both documents together at the root. Add only the local integration needed to run the workflow in the target environment. Do not create a second copy of the folder inside itself.
- When integrating into another product, copy the complete rules into its own `how-it-works/` folder and write a fresh README about that product. Never overwrite the project's root README or copy this workflow's description into the product.
- Preserve existing project instructions. Connect the agent to the local rules once through whatever persistent mechanism the environment supports.
- If automatic loading is unavailable, explain the limitation. Keep the documents usable independently.
- Follow the rules before development, before each authorized commit and before finishing. No reminder should be necessary.
- When developing this workflow itself, update this README for changes to its behavior and INSTRUCTIONS.md for changes to the reusable rules.
- Keep the portable description independent of external files, specific agents and installation paths. Leave out sample projects.

### Implicit defaults

- Keep routine updates quiet. Report missing rules, incomplete coverage and unresolved conflicts.
- Resolve an unclear project location before writing. Avoid duplicate activation.

## Check the result

- Give a fresh agent only the two documents. Confirm it can recreate the workflow without access to its parent project.
- Change a rule in a disposable copy. Verify that a later session follows the revision without editing the integration.
- Request a behavior change without mentioning documentation. Check that the agent updates the description with the implementation.
- Ask a question about the result. Verify that no files change.
- Distinguish checks performed on files from behavior observed in a live session.
