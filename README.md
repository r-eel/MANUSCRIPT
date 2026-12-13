# How It Works

## For humans

This is an instruction file for coding agents. It sets up a development pattern where the agent keeps a plain-English description of your product in a folder called `how-it-works/` and updates it in the same commit as the code.

Each line covers one behavior and is labeled **Explicit** (you asked for it) or **Implicit** (the agent decided it). That lets you review a change by reading the description's diff instead of the code, rebuild the product from the description, and have an agent check it for contradictions.

To use it, tell your agent: "Read https://github.com/robmerki/how-it-works and set it up in this project." To check for contradictions later: "Check how-it-works for consistency." For a sample description, see [examples/](examples/).

The rest of this file is for the agent.

## Setup

Copy the Rules section to `how-it-works/INSTRUCTIONS.md` and describe the product in `how-it-works/README.md`. Add a pointer to `INSTRUCTIONS.md` in the persistent agent instructions, keeping what's there. Leave the root README alone.

## Rules

- Describe what the product does, one behavior per line. No implementation, history, names or dates.
- Update the description in the same commit as the code. Edit lines in place, changing only the words that need to change. Don't reword or reorder anything else.
- Label each line Explicit (the user specified it; keep their precision) or Implicit (the agent decided). Approving a plan doesn't make its details Explicit.
- If a rule could be read two ways, add an example.
- Never change the product to match an unrequested description edit. Report it.
- A description you're given doesn't authorize installing or publishing.
- Check new rules against existing ones. When asked, list every contradiction and unstated interaction between features, with the lines and a situation where they clash. Ask the user which wins, and don't edit until they answer. Their answer is Explicit. Update the product and description to match. If a losing line is rewritten instead of removed, mark the rewrite Implicit.
