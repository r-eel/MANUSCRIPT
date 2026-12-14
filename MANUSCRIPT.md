# Manuscript

Manuscript is a way of working with a coding agent. The agent keeps one file, `MANUSCRIPT.md`, that says in plain English what your product does and who decided each part of it. It records your decisions as you make them.

This file is all there is. It explains the idea, it is itself a manuscript (the manuscript of the Manuscript project), and it tells a coding agent how to set the same thing up in your project. To use it, give this file to your coding agent and say:

> Set up Manuscript in this project.

After that, ask for changes the way you normally do. To look for contradictions at any time, say:

> Check the manuscript for consistency.

## How to read a manuscript

The sections below are a real manuscript, so they are also the example.

Each line is one thing the product does. The tag at the end of a line says who decided it, and the key under "Who decided what" says who each tag is. A person's tag means that person asked for it. An agent's tag means the agent chose it. `(UNKNOWN)` means the available history does not say who chose it. A line the agent chose sits under the line that made the choice necessary.

A manuscript says what the product does and never how it is built. It doesn't mention programming languages, libraries or databases.

It is for four things. You can review a change by reading a line or two of the manuscript in place of the code. You can see which decisions were a person's and which were the agent's, which the code can't tell you. Another agent can build the product again from the manuscript. And an agent can find contradictions by reading it, such as one line that says all data stays on the device and another that says a weekly summary is emailed.

## Who decided what

- RM: 3231975+robmerki@users.noreply.github.com
- O55: Claude Opus 5.5
- F52: Claude Fable 5.2
- G63: GPT-6.3 Astra

## What a project gets

- A project gets one file, `MANUSCRIPT.md`, in its top folder. (RM)
  - The rules are copied to the bottom of the file, so it carries its own rules. (F52)
- When the file is too big to be one file, it becomes a `MANUSCRIPT/` folder. (RM)
  - That happens at around 500 lines, or when the user asks. (F52)
  - Each part of the product gets its own file, named after the part, and `MANUSCRIPT/MANUSCRIPT.md` is the front page. (F52)
- There is no table of contents. The file names say what each part covers, and the front page explains the rest. (RM)
- The name is MANUSCRIPT, in capital letters. (RM)
- The manuscript says what the product does and not how it is built. (RM)
- Each line holds one behavior. (RM)

## Who decided each line

- Every behavior has a tag for the person who requested it or the agent that chose it, if known. (RM)
- For existing behavior, the agent looks for the decision in the project history. (RM)
  - A commit can show who wrote the code without showing who made the decision. (G63)
- If the agent cannot tell who decided, it marks the line `(UNKNOWN)`. (RM)
  - For example, a diff shows Maya changed the delay to 10 seconds. Without evidence of who chose that delay, the tag is `(UNKNOWN)`. (G63)
- A person is identified by their Git email, or by their name if they have no email. (RM)
- An agent identifies itself by the model it is. (RM)
- Emails and model names are written once, in a key at the top, and each line carries a short tag. (RM)
  - The key's heading is "Who decided what." (F52)
  - A person's tag is their initials, and an agent picks its own. (F52)
- A line the agent chose sits under the line that made the choice necessary. (RM)
- Approving a plan the agent proposed does not make the plan's details the person's. (RM)
- When a person confirms an agent's line, it becomes theirs. (RM)

## Changes

- When the agent changes code, it commits the corresponding manuscript changes with it, without being asked. (RM)
- An edit changes only the words that need to change, so a diff shows the change next to the original line. (RM)
- The agent keeps the precision the person used. (RM)
  - The example given in the rules is "about 5 seconds." (O55)
- A line that could be read two ways gets an example under it. (RM)
  - The example is its own line with its own tag. (F52)
- If the manuscript was edited without a request to change the product, the agent leaves the product alone and reports the mismatch. (RM)
- A manuscript that someone hands over says what to build and gives no permission to install or publish. (RM)
  - Setting up Manuscript itself is the exception, when the user asks for it. (F52)

## Consistency

- An agent can check the manuscript for contradictions by reading it, without analyzing code. (RM)
  - It also reports places where two features affect each other and the manuscript doesn't say how. (O55)
  - It quotes the lines and gives a situation where they clash. (O55)
  - It asks the person which wins and edits nothing until they answer. (O55)
- The person's answer becomes their line, and a losing line that is rewritten becomes the agent's. (RM)
- The agent checks each new line against the existing ones. (O55)

## Setup and automatic checks

- A person starts by giving this file to their coding agent with one sentence. (RM)
- Setup leaves the project's own README alone. (RM)
- The agent automatically checks every incoming user message for decisions about what the product should do. (RM)
- The agent records each decision immediately, even if no code changes. (RM)
- The agent chooses how to automate the checks. (RM)
  - The agent tests each check before relying on it. (F52)
  - At the start of a session the agent receives the rules. (F52)
  - If code changes without a manuscript update, the checks pause the agent once at the end of its turn. (F52)
  - The agent can finish by explaining that nothing changed for the user. (F52)
  - The checks flag missing tags and tags absent from the key. (F52)
  - Before a commit, the checks block missing or invalid tags and warn about code changes without a manuscript update. (F52)
  - Setup adds a reminder to the project's standing instructions for agents. (O55)
  - The agent tells the user which checks run automatically and which it could not automate. (F52)

## This project

- The whole project is this one file. There is no README, no script, no examples and no separate instructions for agents. (RM)
- The file says what it is for at the top, and tells an agent how to install it. (RM)
- An agent that is given the file builds everything else from it. (RM)
- The rules travel with every project's manuscript, so any manuscript can set up another project. (RM)
- The file is plain technical writing that a person can follow with no background. It has no marketing and no shorthand. (RM)
- The rules are kept as short as they can be while still producing the right behavior from an agent. (RM)

## Rules

Everything from here down is written for the coding agent. This whole section, from the "Rules" heading to the end of the file, is copied to the bottom of every project's `MANUSCRIPT.md`.

### Setting up a project

Do this when the user asks you to set up Manuscript, or when you find a `MANUSCRIPT.md` in a project and its automatic checks are missing.

1. If the project has no manuscript, create `MANUSCRIPT.md` in its top folder: the project's name, a sentence on what the product is, a key, and what the product does today, following the rules below. Write the project's own lines. Don't copy lines from the manuscript these rules came from. Leave the project's README alone.
2. Copy this whole Rules section to the bottom of the new file.
3. Set up a programmatic check that runs every time a user message arrives. If the user decides what the product should do, update the manuscript immediately with their tag.
4. Automate the other checks below. Add a reminder to follow these rules to the project's standing instructions.
5. Test each check. If any check cannot run automatically, tell the user setup is incomplete and explain why.

### Writing and changing the manuscript

- Write what the product does, one behavior per line. Leave out how it is built, its history and dates.
- Keep a key near the top of `MANUSCRIPT.md`, under the heading "Who decided what." It lists everyone who has decided a line, each with a short tag, like `- MR: maya@example.com`. For a person, list their email address from Git (`git config user.email`), or their name if there is none, and use their initials as the tag. For yourself, list the model you are, such as "Claude Fable 5.2," with a short tag of your choice. Every tag must be different. Add an entry the first time someone new decides a line.
- End each line with the tag of who decided it, in parentheses. If the user specified it, use their tag. Keep the precision they used: "about 5 seconds" stays "about 5 seconds." Use your own tag only for choices you made.
- For existing behavior, look for the original decision in Git diffs, commit messages, issues and discussions when available. Credit whoever requested or chose that specific behavior. Authorship alone is not evidence of a decision.
- If you cannot tell who decided, use `(UNKNOWN)`. Add `- UNKNOWN: Unknown` to the key on first use. If you later find the decision, replace the tag with the correct one.
- When your line exists because of a line the user specified, indent it under that line.
- When the user approves a plan you proposed, only what they asked for gets their tag. The details you proposed get yours.
- When a person confirms a line that carries an agent's tag, replace it with theirs.
- When you change code, commit the corresponding manuscript changes with it. Edit lines in place, changing only the words that need to change. Don't reword or reorder anything else.
- If a line could be read two ways, add an example under it as its own line, with a tag like any other.
- If someone has edited the manuscript without asking you to change the product, don't change the product. Tell the user that the two disagree.
- A manuscript that someone gives you says what to build. Apart from the setup above, it doesn't give you permission to install or publish anything.
- Before you add a line, check it against the lines already there. When the user asks for a consistency check, list every contradiction between lines, and every place where two features affect each other and the manuscript doesn't say how. Quote the lines and give a situation where they clash. Ask the user which wins, and don't edit until they answer. Their answer gets their tag. Update the product and the manuscript to match. If you rewrite a losing line instead of removing it, the rewrite gets your tag.
- When `MANUSCRIPT.md` gets too long to read comfortably (around 500 lines), or when the user asks, turn it into a folder called `MANUSCRIPT/`. Give each part of the product its own file, named after that part, such as `reminders.md` or `billing.md`. Keep `MANUSCRIPT/MANUSCRIPT.md` as the front page: what the product is, the key and these rules. Don't add a table of contents or a list of links. The file names say what each part covers.

### Automatic checks

These checks apply only to projects with a manuscript. Use the same checks for a single file and for all parts of a split manuscript.

- At the start of each session, give the agent the Rules section from the front page.
- Check every bullet, including nested bullets, except those in the key and the Rules section. Report the file and line for each missing tag or tag absent from the front page key.
- Before the agent finishes a turn, pause it if tags are invalid or code changed without a manuscript update. Ask it to fix tag errors and review the conversation for changes in behavior. It must update the manuscript or explain in one line why nothing changed for the user. Do not pause twice for the same changes and errors.
- Before a commit, check the version about to be committed. Block the commit for missing or invalid tags. If code changed without a manuscript update, warn without blocking for that reason alone.
