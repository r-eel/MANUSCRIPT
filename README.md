# Manuscript

A manuscript is one file, `MANUSCRIPT.md`, that says in plain English what your product does. Your coding agent writes it and keeps it current: whenever it changes the code, it changes the manuscript in the same commit.

This repository is the set of instructions that teaches a coding agent to do that.

## What a manuscript looks like

```markdown
# Streak

A habit tracker for one person.

## Who decided what
- MR: maya@example.com
- F52: Claude Fable 5.2

## Habits
- A habit has a name of 1 to 40 characters. (MR)
- A person can have up to 12 active habits. (MR)
  - Creating a 13th habit is refused with the message "Archive a habit first". (F52)

## Reminders
- Each habit can have its own reminder time. (MR)
  - With no time chosen, reminders go out at 8:00 pm. (F52)
```

Each line is one thing the product does. The tag at the end of the line says who decided it, and the key at the top says who each tag is:

- **A person's tag** means that person asked for it.
- **An agent's tag** means nobody said, so the agent chose. Maya asked for a limit of 12 habits. She didn't say what happens on the 13th, so the agent decided and signed the line itself.

A line the agent decided sits under the line that made the decision necessary.

The manuscript says what the product does and never how it is built. It doesn't mention programming languages, libraries or databases.

## What it is for

- **Reviewing a change without reading code.** When the agent changes the product, a line or two of the manuscript changes with it. You read those lines:

  ```diff
  -- A person can have up to 12 active habits. (MR)
  +- A person can have up to 20 active habits. (MR)
  ```

- **Seeing who decided what.** Code can't tell you whether a person chose a behavior or the agent picked it. The tags can.
- **Rebuilding.** Another agent can build the product again from the manuscript alone, in any technology.
- **Catching contradictions.** If one line says "all data stays on the device" and another says "a weekly summary is emailed," the agent can find that by reading the manuscript and ask you which one wins.

## How to start

In your project, say this to your coding agent:

> Read https://github.com/robmerki/manuscript and set it up in this project.

The agent creates `MANUSCRIPT.md` in the top folder of your project, next to your README, and installs a small script, `.manuscript/hook.sh`. After that, ask for changes the way you normally do. You don't need to mention the manuscript.

The script is what keeps the manuscript current without anyone remembering to. It works with any coding agent:

- When a session starts, it shows the agent the rules.
- When the agent finishes a turn, it checks whether code changed and the manuscript didn't. If so, it stops the agent once and tells it to go back over the conversation.
- Before a commit, it refuses manuscript lines that have no tag, and warns when code is committed without the manuscript.

To look for contradictions at any time, say:

> Check the manuscript for consistency.

For a complete manuscript and a worked change, see [examples/](examples/).

---

## Instructions for the agent

Everything below this line is written for the coding agent.

### Setup

1. Create `MANUSCRIPT.md` in the project's top folder. In it, write what the product does today, following the rules below. Leave the project's README alone.
2. Copy the whole Rules section below to the bottom of `MANUSCRIPT.md`, so the file carries its own rules.
3. Save [hook.sh](hook.sh) from this repository as `.manuscript/hook.sh` in the project and make it executable. Then connect it in every place you can:
   - **Git.** Make the pre-commit hook run `.manuscript/hook.sh commit`. If the project already has a pre-commit hook or a hook manager, add the command to it. Don't replace what is there.
   - **Your own tool.** If the coding tool you are running in has hooks, register `.manuscript/hook.sh session` to run when a session starts and `.manuscript/hook.sh stop` to run when you finish a turn. `session` prints the rules. `stop` prints a reason and exits with code 2 when the manuscript needs attention, and exits with 0 otherwise.
   - **Standing instructions.** Find the file where this project keeps instructions for coding agents, such as `AGENTS.md`. Add one line telling agents to follow the rules at the bottom of `MANUSCRIPT.md`. Keep everything that is already there. This covers tools that have no hooks.
4. Tell the user which of the three you connected and which you could not.

### Rules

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
