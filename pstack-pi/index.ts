import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

const here = dirname(fileURLToPath(import.meta.url));
const pstack = join(here, "..", "pstack");
const adapter = join(here, "adapter.md");

// pstack/ is an unedited copy of upstream, so the pointer to the adapter goes in the system prompt, not in the skills.
export default function (pi: ExtensionAPI) {
  pi.on("before_agent_start", (event) => {
    event.systemPromptOptions.sections.pstack =
      `The pstack skills in ${pstack} are written for Cursor. Before you follow one, read ${adapter} once per session. ` +
      "It maps Cursor's tool, subagent, model, and path names to Pi.";
  });
}
