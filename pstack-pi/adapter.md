# pstack in Pi

pstack skills use Cursor names. In Pi, read this file once per session, then map each Cursor name in a skill with the tables below. `<pstack>` means the `pstack` folder next to the folder that holds this file. If a Cursor field has no row, drop it and say so. Never pass a field or value the tool schema rejects.

## Tools

| Cursor | Pi |
| --- | --- |
| `Task` | `Agent`, from the `@tintinweb/pi-subagents` extension. If the session has no `Agent` tool, tell the user to run `pi install npm:@tintinweb/pi-subagents`, then do the subagent's work yourself and say so. |
| `AskQuestion` | Ask in plain text, with numbered options. |
| Open a todolist, or copy steps into the todolist tool | Keep the list in your reply and update it at each phase. |
| Run another pstack skill (`/name` or "the **name** skill") | Read `<pstack>/skills/<name>/SKILL.md` and follow it. Most pstack skills are hidden from your skill list, so a missing entry does not mean the skill is absent. When you tell the user to type it, write `/skill:<name>`. |
| `/deslop`, `control-cli`, `control-ui` from `cursor-team-kit` | Read `<pstack>/../cursor-team-kit/skills/<name>/SKILL.md` and follow it. |
| `/loop` | Poll with `sleep` in `bash`, with a timeout. |
| `Grep`, `Glob` | `bash` with `rg`. |

## Subagent fields

`Agent` requires `prompt`, `description`, and `subagent_type`.

| Cursor | Pi |
| --- | --- |
| `subagent_type: generalPurpose` | `subagent_type: "general-purpose"` |
| `poteto-agent`, `comment-sicko` | `subagent_type: "general-purpose"`. Add to the prompt: "Read `<pstack>/agents/<name>.md` and act as that agent." Write the absolute path. |
| `readonly: true` | `subagent_type: "Explore"`. It keeps `bash`, so the prompt also says "do not edit files", and you check `git status` afterward. |
| `readonly: false` | `subagent_type: "general-purpose"` |
| `environment: "cloud"` | `isolation: "worktree"`. Name the branch or commit the worker checks out. |
| `environment: "local"` | Omit. |
| `cloud_base_branch: <b>` | Tell the worker to check out `<b>` first. |
| `run_in_background: true` | Omit. Subagents run in the background by default and notify you when they finish. |
| `resume` | `resume` with the agent ID. |
| `file_attachments` | List the paths in the prompt. |

## Models

| Cursor | Pi |
| --- | --- |
| `<model>-<effort>[-fast]`, such as `claude-opus-5-5-xhigh-fast` | `model: "claude-opus-5-5"` and `thinking: "xhigh"`. Drop `-fast`. |
| A model that `pi --list-models` does not show, such as `gemini-*` with no Google login | Omit `model` so the agent runs on the session model, and say so. |
| `auto` or `inherit-parent` | Omit `model` and `thinking`. |
| The `pstack-models.mdc` rule, `~/.cursor/rules/pstack-models.mdc` | `~/.pi/agent/pstack-models.md`. Pi does not load it for you, so read it before you pick a model. If the file or the role's line is missing, use the skill's default slug. |
| A role value `<model> <effort>`, such as `claude-opus-5-5 high` | `model: "claude-opus-5-5"` and `thinking: "high"`. |

## setup-pstack

Follow its steps with these changes:

- Detect. The detected models are the ones `pi --list-models` prints, each with the efforts `low`, `medium`, `high`, and `xhigh`. Write a real model as `<model> <effort>`. The effort is the last token, so the budget step works as written.
- Defaults. Map each default slug with the Models table. A default whose model is not detected becomes `inherit-parent`.
- Write. Write `~/.pi/agent/pstack-models.md` with no frontmatter, then the comment lines, the `# defaults` and `# budget` lines, and one line per role from step 5. Overwrite the whole file.

## Paths

| Cursor | Pi |
| --- | --- |
| `.cursor/skills/`, `~/.cursor/skills/` | `.pi/skills/`, `~/.pi/agent/skills/` |
| `~/.cursor/plugins/` | The folder that holds `<pstack>` |
| `.cursor/rules/*.mdc`, always-applied rules | `AGENTS.md`. The model rule is the exception. See Models. |
| `https://github.com/cursor/plugins/blob/main/pstack/<path>` | `<pstack>/<path>`. Read the local copy and never fetch it. Give the user the URL when they need a link. |
| Transcripts in `~/.cursor/projects/<slug>/agent-transcripts/` | `~/.pi/agent/sessions/<slug>/*.jsonl`. List `~/.pi/agent/sessions/` and pick the folder named after the workspace path. `$PI_SESSION_FILE` in `bash` is the current session. Read only this workspace's folder. |

## Cursor-only features

Pi has no Cursor Automations, Bugbot, Cursor cloud agents, or built-in PR tool. When a step needs one, put one line in your reply, `Skipped in Pi: <step>. <reason>.`, then go on to the next step. Do not stop, ask, or retry. When a later step needs what the skipped step made, such as a URL or a key, leave a placeholder and name it in the line.

| Cursor | Pi |
| --- | --- |
| Cursor Automations: routines, `update_state` routine calls, `api2.cursor.sh/automations` webhooks, routine wakes, and `SendToUser` secret requests | Skip with the line. |
| Bugbot | Bugbot comments on a GitHub PR are ordinary review threads, so triage them with the forge command that the step gives. Skip a step that starts, waits for, or configures Bugbot when the PR has no Bugbot check or comment. |
| Cursor cloud agents | `environment: "cloud"` maps to a worktree, as in Subagent fields. Skip a step that needs the cloud agent itself, such as its dashboard status or its own machine. |
| A built-in PR tool | Use the forge command that the step gives, such as `gh pr create`. That is not a skip, so write no line. |
