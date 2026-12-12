# Using the workflow with Codex

Open this directory as the project root in a fresh Codex session. The root AGENTS.md enables the workflow here. Work normally. Codex reads the writing rules directly before behavior changes.

## Enable another project once

1. Check the instructions Codex already loads for that project, including inherited instructions and any AGENTS.override.md. Skip setup if this workflow is already active.
2. Copy the marked block from [AGENTS.md](AGENTS.md) into the effective project instructions, keeping existing text. Create AGENTS.md at the project root if needed.
3. If the project lacks local rules, set the last line inside the block to the absolute, readable path of this tool's [seed rules](how-it-works/INSTRUCTIONS.md). The first product change makes an independent copy. You can then reset the seed path to the relative default.
4. Start a fresh session at the project root. Confirm the block is in scope and fits within the configured instruction budget. Local rule edits apply on the next read.

To disable, remove only the marked block. To rebuild the integration from scratch, copy only [how-it-works/](how-it-works/README.md) to a clean project and ask Codex to build the tool described there.
