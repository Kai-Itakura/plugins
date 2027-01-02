import { readFileSync } from "node:fs";
import { dirname, join } from "node:path";
import { fileURLToPath } from "node:url";
import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

const here = dirname(fileURLToPath(import.meta.url));
const pstack = join(here, "..", "pstack");
const adapter = join(here, "adapter.md");

// pstack/ is an unedited copy of upstream, so the adapter goes in the system prompt, not in the skills.
export default function (pi: ExtensionAPI) {
  let inUse = false;

  pi.on("before_agent_start", (event) => {
    // `/skill:<name>` expands to text that holds the skill's path, and so does a subagent brief that points at pstack.
    // The model sometimes skips a file it is told to read, so give it the whole adapter then.
    inUse ||= event.prompt?.includes(pstack) ?? false;

    const intro = `The pstack skills in ${pstack} are written for Cursor.`;
    event.systemPromptOptions.sections.pstack = inUse
      ? `${intro} Apply this adapter whenever you follow one.\n\n` +
        readFileSync(adapter, "utf8").replaceAll("<pstack>", pstack)
      : `${intro} Before you follow one, read ${adapter} once per session. ` +
        "It maps Cursor's tool, subagent, model, and path names to Pi.";
  });
}
