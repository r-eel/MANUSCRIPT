# How It Works

A simple convention for keeping a plain-English description of your software up to date as you build it with any coding agent.

When you change how a feature works, the agent updates its description alongside the code. A reviewer can read the change in ordinary language. Someone else can take just the [`how-it-works/` folder](how-it-works/README.md) and ask a different agent to rebuild the product.

## What's in the folder?

Only two Markdown files are required.

- **[README.md](how-it-works/README.md)** explains what the product does and where to find each part.
- **[INSTRUCTIONS.md](how-it-works/INSTRUCTIONS.md)** tells an agent how to read, rebuild and maintain the description.

A small product can fit in those two files. As it grows, the agent can split topics into files and folders. A feature, theme or other reusable part can carry its own complete description under `includes/`.

The description preserves behavior, design decisions and important edge cases. The person rebuilding it can choose the technology.

## Use it on your project

Give your coding agent access to [the writing rules](how-it-works/INSTRUCTIONS.md) and ask it to set up the workflow once.

> Set up How It Works in this project. Use these rules to describe this product. Preserve my existing project instructions and make the workflow automatic in future sessions.

The agent should use whichever project instructions or automation your environment supports. Once enabled, work normally. Changes to behavior and their descriptions belong in the same commit. Without version control, the agent saves the files locally.

Any agent that can read Markdown can use the folder. Automatic maintenance across sessions requires an environment that can load standing instructions. [AGENTS.md](AGENTS.md) is an optional entry point for environments that recognize it.

## Rebuild or share

Copy the whole `how-it-works/` folder, including its subfolders. Give it to a coding agent and ask it to build what the folder describes. No original source code, conversation history or special software is required to read it.

This repository uses the convention on itself. Its [own description](how-it-works/README.md) explains how to recreate the authoring workflow from the two portable files alone.
