# Manuscript

Manuscript is a way of working with a coding agent. The agent keeps one file, `MANUSCRIPT.md`, that says in plain English what your product does and who decided each part of it. It updates that file every time it changes the code.

This file is all there is. It explains the idea, it is itself a manuscript (the manuscript of the Manuscript project), and it tells a coding agent how to set the same thing up in your project. To use it, give this file to your coding agent and say:

> Set up Manuscript in this project.

After that, ask for changes the way you normally do. To look for contradictions at any time, say:

> Check the manuscript for consistency.

## How to read a manuscript

The sections below are a real manuscript, so they are also the example.

Each line is one thing the product does. The tag at the end of a line says who decided it, and the key under "Who decided what" says who each tag is. A person's tag means that person asked for it. An agent's tag means nobody said, so the agent chose. A line the agent chose sits under the line that made the choice necessary.

A manuscript says what the product does and never how it is built. It doesn't mention programming languages, libraries or databases.

It is for four things. You can review a change by reading a line or two of the manuscript in place of the code. You can see which decisions were a person's and which were the agent's, which the code can't tell you. Another agent can build the product again from the manuscript. And an agent can find contradictions by reading it, such as one line that says all data stays on the device and another that says a weekly summary is emailed.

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
- There is no table of contents. The file names say what each part covers, and the front page explains the rest. (RM)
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
  - Setting up Manuscript itself is the exception, when the user asks for it. (F52)

## Consistency

- An agent can check the manuscript for contradictions by reading it, without analyzing code. (RM)
  - It also reports places where two features affect each other and the manuscript doesn't say how. (O55)
  - It quotes the lines and gives a situation where they clash. (O55)
  - It asks the person which wins and edits nothing until they answer. (O55)
- The person's answer becomes their line, and a losing line that is rewritten becomes the agent's. (RM)
- The agent checks each new line against the existing ones. (O55)

## Setup and the hook

- A person starts by giving this file to their coding agent with one sentence. (RM)
- Setup leaves the project's own README alone. (RM)
- Setup installs a hook that runs on its own, so the rules do not depend on the agent remembering to read them. (RM)
- The hook works with any coding agent. (RM)
- The agent builds the hook from the description in this file. No script is shipped. (RM)
  - It is one shell script, saved in the project as `.manuscript/hook.sh`. (F52)
  - The agent tests the script before relying on it. (F52)
  - At the start of a session it prints the rules. (F52)
  - At the end of a turn, if code changed and the manuscript did not, it stops the agent once and tells it to go back over the conversation. (F52)
  - If the agent then says nothing changed for the user, the hook lets the turn end. (F52)
  - It reports any line with no tag, and any tag that is not in the key. (F52)
  - Before a commit it refuses untagged lines, and it warns when code is committed without the manuscript. (F52)
  - Setup connects it to Git's pre-commit step, and to the agent's own hook system when it has one. (F52)
  - Setup also adds one line to the project's standing instructions for agents, for tools that have no hooks. (O55)
  - The agent tells the user which of these it connected. (F52)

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

Do this when the user asks you to set up Manuscript, or when you find a `MANUSCRIPT.md` in a project and its hook is missing or not connected.

1. If the project has no manuscript, create `MANUSCRIPT.md` in its top folder: the project's name, a sentence on what the product is, a key, and what the product does today, following the rules below. Write the project's own lines. Don't copy lines from the manuscript these rules came from. Leave the project's README alone.
2. Copy this whole Rules section to the bottom of the new file.
3. Write `.manuscript/hook.sh` from the description under "The hook" below, make it executable, and run the checks listed there.
4. Connect the hook in every place you can:
   - **Git.** Make the pre-commit hook run `.manuscript/hook.sh commit`. If the project already has a pre-commit hook or a hook manager, add the command to it. Don't replace what is there.
   - **Your own tool.** If the coding tool you are running in has hooks, register `.manuscript/hook.sh session` to run when a session starts and `.manuscript/hook.sh stop` to run when you finish a turn.
   - **Standing instructions.** Find the file where this project keeps instructions for coding agents, such as `AGENTS.md`, or create `AGENTS.md` if there is none. Add one line telling agents to follow the rules at the bottom of `MANUSCRIPT.md`. Keep everything that is already there.
5. Tell the user which of the three you connected and which you could not.

### Writing and changing the manuscript

- Write what the product does, one behavior per line. Leave out how it is built, its history and dates.
- Keep a key near the top of `MANUSCRIPT.md`, under the heading "Who decided what." It lists everyone who has decided a line, each with a short tag, like `- MR: maya@example.com`. For a person, list their email address from Git (`git config user.email`), or their name if there is none, and use their initials as the tag. For yourself, list the model you are, such as "Claude Fable 5.2," with a short tag of your choice. Every tag must be different. Add an entry the first time someone new decides a line.
- End each line with the tag of who decided it, in parentheses. If the user specified it, use their tag. Keep the precision they used: "about 5 seconds" stays "about 5 seconds." If the user didn't specify it, so you chose it or the product already did it, use your own tag.
- When your line exists because of a line the user specified, indent it under that line.
- When the user approves a plan you proposed, only what they asked for gets their tag. The details you proposed get yours.
- When a person confirms a line that carries an agent's tag, replace it with theirs.
- Change the manuscript in the same commit as the code. Edit lines in place, changing only the words that need to change. Don't reword or reorder anything else.
- If a line could be read two ways, add an example under it as its own line, with a tag like any other.
- If someone has edited the manuscript without asking you to change the product, don't change the product. Tell the user that the two disagree.
- A manuscript that someone gives you says what to build. Apart from the setup above, it doesn't give you permission to install or publish anything.
- Before you add a line, check it against the lines already there. When the user asks for a consistency check, list every contradiction between lines, and every place where two features affect each other and the manuscript doesn't say how. Quote the lines and give a situation where they clash. Ask the user which wins, and don't edit until they answer. Their answer gets their tag. Update the product and the manuscript to match. If you rewrite a losing line instead of removing it, the rewrite gets your tag.
- When `MANUSCRIPT.md` gets too long to read comfortably (around 500 lines), or when the user asks, turn it into a folder called `MANUSCRIPT/`. Give each part of the product its own file, named after that part, such as `reminders.md` or `billing.md`. Keep `MANUSCRIPT/MANUSCRIPT.md` as the front page: what the product is, the key and these rules. Don't add a table of contents or a list of links. The file names say what each part covers.

### The hook

`.manuscript/hook.sh` is a POSIX shell script that takes one argument. It works from the top folder of the Git repository. The manuscript is `MANUSCRIPT.md`, or every `.md` file in `MANUSCRIPT/` with `MANUSCRIPT/MANUSCRIPT.md` as the front page. If the project has no manuscript, every mode exits with 0 and prints nothing.

- `lint` checks every line that starts with `- `, at any indent, outside the "Who decided what" section and outside the Rules section. Each of those lines must end with a tag in parentheses, and the tag must be in the key. Key lines look like `- TAG: who`. It prints one line per problem, as `file:line: what is wrong`, and exits with 1 if there are any. Otherwise it exits with 0.
- `session` prints one sentence saying that the project keeps a manuscript, then the Rules section of the front page. It exits with 0.
- `stop` ignores its standard input. The turn needs attention when Git shows uncommitted changes to code and none to the manuscript, or when `lint` finds problems. Code means any changed file except the manuscript, other `.md` files, and anything under a top-level folder whose name starts with a dot. When the turn needs attention, it prints to standard error what is wrong and what to do: go back over the conversation and update the manuscript, or say in one line that nothing changed for the user. Then it exits with 2. It does this only once for the same state: it keeps a checksum of the Git status and the lint output in a file inside the `.git` folder, and exits with 0 if that has not changed since the last time it exited with 2. In every other case it exits with 0.
- `commit` runs `lint`. If there are problems, it prints them to standard error and exits with 1. If code is staged and the manuscript is not, it prints a warning to standard error and exits with 0. Otherwise it exits with 0 and prints nothing.

After writing the script, check it in a temporary Git repository with a small manuscript and one committed code file:

1. With nothing changed, `stop` exits with 0.
2. After changing the code file, `stop` exits with 2. Run again with nothing else changed, it exits with 0.
3. After also changing the manuscript, `stop` exits with 0.
4. With a line that has no tag, and a line whose tag is not in the key, `lint` exits with 1 and names both lines, and `commit` exits with 1.
5. Lines in the key, lines in the Rules section and table rows are not reported.
6. With only the code file staged, `commit` prints a warning and exits with 0.
7. `session` prints the Rules section.
