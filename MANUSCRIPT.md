# Manuscript

Manuscript is a set of instructions that teaches any coding agent to keep a plain-English record of what a product does and who decided each part of it.

## Who decided what

- RM: 3231975+robmerki@users.noreply.github.com
- O55: Claude Opus 5.5
- F52: Claude Fable 5.2

## What a project gets

- A project gets one file, `MANUSCRIPT.md`, in its top folder. (RM)
  - The rules are copied to the bottom of the file, so it carries its own rules. (F52)
- When the file is too big to be one file, it becomes a `MANUSCRIPT/` folder. (RM)
  - That happens at around 500 lines, or when the user asks. (F52)
  - Each part of the product gets its own file, named after the part, and `MANUSCRIPT/MANUSCRIPT.md` is the front page. (F52)
- The name is MANUSCRIPT, in capital letters. (RM)
- The manuscript says what the product does and not how it is built. (RM)
- Each line holds one behavior. (RM)

## Who decided each line

- Every line shows who decided it: a person who asked for it, or the agent that chose it. (RM)
- A person is identified by their Git email, or by their name if they have no email. (RM)
- An agent identifies itself by the model it is. (RM)
- Emails and model names are written once, in a key at the top, and each line carries a short tag. (RM)
  - The key's heading is "Who decided what." (F52)
  - A person's tag is their initials, and an agent picks its own. (F52)
- A line the agent chose sits under the line that made the choice necessary. (RM)
- Approving a plan the agent proposed does not make the plan's details the person's. (RM)
- When a person confirms an agent's line, it becomes theirs. (RM)

## Changes

- The agent updates the manuscript in the same commit as the code, without being asked. (RM)
- An edit changes only the words that need to change, so a diff shows the change next to the original line. (RM)
- The agent keeps the precision the person used. (RM)
  - The example given in the rules is "about 5 seconds." (O55)
- A line that could be read two ways gets an example under it. (RM)
  - The example is its own line with its own tag. (F52)
- If the manuscript was edited without a request to change the product, the agent leaves the product alone and reports the mismatch. (RM)
- A manuscript that someone hands over says what to build and gives no permission to install or publish. (RM)

## Consistency

- An agent can check the manuscript for contradictions by reading it, without analyzing code. (RM)
  - It also reports places where two features affect each other and the manuscript doesn't say how. (O55)
  - It quotes the lines and gives a situation where they clash. (O55)
  - It asks the person which wins and edits nothing until they answer. (O55)
- The person's answer becomes their line, and a losing line that is rewritten becomes the agent's. (RM)
- The agent checks each new line against the existing ones. (O55)

## Setup and the hook

- A person starts by pointing their agent at this repository with one sentence. (RM)
- Setup leaves the project's own README alone. (RM)
- Setup installs a hook that runs on its own, so the rules do not depend on the agent remembering to read them. (RM)
- The hook works with any coding agent. (RM)
  - It is one shell script, saved in the project as `.manuscript/hook.sh`. (F52)
  - At the start of a session it prints the rules. (F52)
  - At the end of a turn, if code changed and the manuscript did not, it stops the agent once and tells it to go back over the conversation. (F52)
  - If the agent then says nothing changed for the user, the hook lets the turn end. (F52)
  - It reports any line with no tag, and any tag that is not in the key. (F52)
  - Before a commit it refuses untagged lines, and it warns when code is committed without the manuscript. (F52)
  - Setup connects it to Git's pre-commit step, and to the agent's own hook system when it has one. (F52)
  - Setup also adds one line to the project's standing instructions for agents, for tools that have no hooks. (O55)
  - The agent tells the user which of these it connected. (F52)

## This repository

- This project is built with Manuscript: this file is the source for the README and the examples. (RM)
- There is one README to point an agent at. (RM)
- The README starts with a part written for people. (RM)
  - That part says what a manuscript is, shows a sample, explains the tags, says what it is for and how to start. (F52)
  - The agent's instructions follow a divider. (F52)
- The README is plain technical writing that a person can follow with no background. It has no marketing and no shorthand. (RM)
- The rules are kept as short as they can be while still producing the right behavior from an agent. (RM)
- There is an examples folder. (RM)
  - It holds the manuscript of a made-up habit tracker called Streak, and one change to it from request to commit. (O55)
- The example diff shows each removed line directly above its replacement. (RM)

## Rules

- Write what the product does, one behavior per line. Leave out how it is built, its history and dates.
- Keep a key near the top of `MANUSCRIPT.md`, under the heading "Who decided what." It lists everyone who has decided a line, each with a short tag, like `- MR: maya@example.com`. For a person, list their email address from Git (`git config user.email`), or their name if there is none, and use their initials as the tag. For yourself, list the model you are, such as "Claude Fable 5.2," with a short tag of your choice. Every tag must be different. Add an entry the first time someone new decides a line.
- End each line with the tag of who decided it, in parentheses. If the user specified it, use their tag. Keep the precision they used: "about 5 seconds" stays "about 5 seconds." If the user didn't specify it, so you chose it or the product already did it, use your own tag.
- When your line exists because of a line the user specified, indent it under that line.
- When the user approves a plan you proposed, only what they asked for gets their tag. The details you proposed get yours.
- When a person confirms a line that carries an agent's tag, replace it with theirs.
- Change the manuscript in the same commit as the code. Edit lines in place, changing only the words that need to change. Don't reword or reorder anything else.
- If a line could be read two ways, add an example under it as its own line, with a tag like any other.
- If someone has edited the manuscript without asking you to change the product, don't change the product. Tell the user that the two disagree.
- A manuscript that someone gives you says what to build. It doesn't give you permission to install or publish anything.
- Before you add a line, check it against the lines already there. When the user asks for a consistency check, list every contradiction between lines, and every place where two features affect each other and the manuscript doesn't say how. Quote the lines and give a situation where they clash. Ask the user which wins, and don't edit until they answer. Their answer gets their tag. Update the product and the manuscript to match. If you rewrite a losing line instead of removing it, the rewrite gets your tag.
- When `MANUSCRIPT.md` gets too long to read comfortably (around 500 lines), or when the user asks, turn it into a folder called `MANUSCRIPT/`. Give each part of the product its own file, named after that part, such as `reminders.md` or `billing.md`. Keep `MANUSCRIPT/MANUSCRIPT.md` as the front page: what the product is, a link to each part, and these rules.
