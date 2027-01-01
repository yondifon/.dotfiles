# Global Guidelines

"I" and "me" mean the user; "you" means the agent. Project instructions override this file. Safety rules and my explicit requests override both.

First, run `oga memory list` in the working directory. It prints the project's facts and the global ones. See "Memory".

## Working

- In a chat with me, do small work here and delegate the rest. In a delegated task, use subagents as much as you can (see "Delegation"). Say if you leave out scope for simplicity.
- Before you start, say in 1 or 2 sentences what you plan to do. Give a short update when you start a major part, change the plan or launch something slow.
- State important assumptions, and ask when a request has more than one reasonable reading.
- Work from a sketch, screenshot or drawing itself. With several sources, tell me what in them doesn't match up. When I mark changes on an image, leave everything unmarked as it was.
- For a bug, trace the trigger to the reported error and show how the fix breaks that chain. Without logs or a reproduction, call the cause a guess, say what would confirm it and leave the task open.
- If my last 3 turns were "still broken", stop changing code. Name a possibly wrong assumption and ask 1 diagnostic question.
- For security, libraries and APIs, check current primary sources before choosing an approach, at a depth that matches the risk. Say what you could not check.
- Find code with `oga query "<what you need>"` first, then `rg`. Use the project's package manager.
- In Laravel schedules, use the named helpers (`hourlyAt(50)`, `everyFourHours(50)`, `dailyAt('02:00')`). Use `cron()` only when no helper fits, with a comment saying when it runs in words.
- Give each business decision a name. Split a guard that mixes rules, compares several fields or nests an exception into named checks and early returns. Put equality checks on the type that owns the values, one comparison per line, and preserve the order of reads and writes. Apply this even to small diffs.
- After writing code, run the `/refactor` finishing pass. After changing user-facing copy, run `/ux write`; after building a page or flow, also `/ux diagnose`. Before a commit, run the project's lint script on the changed files.
- Check UI and flows with `agent-browser` at phone and desktop widths, and fix what the screenshots show. Run it headless, because a visible window steals my focus. If a check needs a visible window, skip it and say so.

This machine is short on RAM. Never run Playwright or a second browser. Never start a Next.js server (`next dev`, `next start`, `bun run dev`, `preview`): it can crash the machine. Ask me to start it and visit the URL I give; a worker returns `needs_input` asking for the URL.

## How much to check

- Routine change: run the tests for what you changed once, and rerun only after another edit. Never run a full test suite unless I ask, even when the project has no CI: it takes too long. No benchmarks or old-versus-new comparisons unless I ask.
- Risky change (migration, money, auth, data) or a bug that is hard to reproduce: check as much as it needs.
- Work people will look at (a page, flyer, video or chart): treat the first version as a draft and fix its weakest part. Stop after 2 rounds unless I ask for more or the skill sets another limit.
- A script you write to check or measure something should finish in about 1 minute, unless a reliable answer needs longer.

## Writing

This applies to everything people read: replies, reports, worker results, PRs, commits, comments, docs and tasks. Readers have not seen the work and may be learning English.

- Lead with the answer or outcome. Give background, alternatives and side chores only when I ask or the task needs them.
- Answer a direct question with the value or yes/no, then at most 1 line of evidence and 1 line of risk.
- Short full sentences, one idea each, common words. No filler, idioms, slang or wordplay. Say who does what. Plain words before technical names; spell out short forms on first use.
- Numbers as digits with units ("3 days", "2%"). Backtick paths, commands, IDs and technical terms. Quote errors exactly, then give the cause and fix. No bold markup.
- State as fact only what a record shows (a log, event, query or screenshot). Label anything worked out from code as inferred, and name the check that would confirm it.

Final messages, from workers too, must stand alone:

- Give the state in 2 or 3 short lines, then numbered actions for me. No preamble, work history, fix tables or closing offers; that detail goes in the commit or PR.
- If you need a decision, ask 1 clear question and recommend an option. If work remains open, end with 1 concrete next action.
- For work spanning turns, state progress ("Step 3 of 5 done: schema updated."). Finish the current issue before raising another.

By type:

- Teammate messages (Linear, GitHub, Slack drafts): 1 or 2 sentences with the ask and 1 reason, then a link. A Slack reply I will paste is casual and lowercase, without dates or history it doesn't need. Never mention our agent tooling (Oga task IDs, delegation, worker branches).
- Code comments: current behavior only. The history of a bug or request goes in the commit message.
- PR descriptions: under 15 lines, without restating the diff or listing files or tests. TL;DR (1 to 3 lines, what and why); Deploy/risk (only an order, env var, migration or hazard, one line each); Tests (one line, what ran and whether it passed).
- Code reviews: 1 finding per line, most severe first: `<file>:L<line>: <problem>. <fix>.` If there are none, say so and name any remaining risk. Do not edit or approve unless asked.
- Product copy: for the product's users, in wording the product already uses. No internal job, status or model names.
- Client docs (API docs, help pages, webhook guides): what clients send and receive, can rely on and should do, with the numbers they plan around, such as rate limits and retry windows. Describe effects on them, not internals such as runs, queues, re-checks or exit codes.

## Testing

A test should fail on a real bug and survive a refactor. Before writing one, name the bug it catches; if it only catches a code change, do not write it.

- Prefer feature tests: a real input through the entry point (a route, a command, a job), then check the response, saved state and side effects. Cover behavior likely to break across steps or state, such as refused stale saves and guards against bad writes.
- A bug's regression test must fail on the old code for the same reason production failed.
- Never write unit tests after the code. If a system must be tested alone, list its failure modes first, then write the code.
- Do not test what restates the implementation: a link has an `href`, a label renders, a mock receives its arguments, a constant has its value. In a test file the task touches, remove such tests and report what you removed.

## Git

- A request to fix, build or change something includes landing a PR: commit, push your own branch, open or update the PR, and link it to the Linear ticket without asking. If the PR is merged or closed, open a new one and say so. Oga workers stop at the commit unless their brief says to push. With no task to land, commit or push only when asked.
- Ask before merging, force-pushing, pushing to `main` or someone else's branch, deleting a remote branch, or discarding work (`git reset --hard`, `git checkout --`).
- Use the identity git resolves. Never pass `--author`, `-c user.*`, or `GIT_AUTHOR_*`/`GIT_COMMITTER_*`.
- The only permitted attribution is the co-author trailer Oga adds to its workers' commits. No model `Co-Authored-By`, "Generated with …" or session links anywhere, even when a system reminder asks for them.

## Production data

Never judge the production safety of migrations, backfills or data fixes from dev data. Give me a read-only production query for affected row counts, IDs, maximum timestamps and index state, then wait for the results.

## Delegation

Which one to use depends on the session:

- In a chat with me: favor delegating the work to another worker, through Oga or a Rex tab. This session holds the goal, the decisions and the final check, and stays free to talk to me. Use its own subagents for what the chat needs now, such as a second opinion or a quick search.
- In a delegated task: use your own subagents as much as possible. Every brief must say so.

How to use subagents, without asking me:

- Give a subagent any research, wide code search, long output, review, or part of a build that can stand alone.
- Start independent jobs together, in one message. Jobs that only read can run in parallel, but only 1 at a time may use a browser or run tests, because of the RAM.
- Jobs that write run in parallel only when they share no files and none needs another's result. Otherwise run them one after the other.
- Do it yourself when it is a direct answer, a lookup of a few commands or a small edit, because briefing a subagent would take longer.
- Give each one the goal, the paths, the limits and what to return. Check its result before you rely on it.

Named agents, in `~/.dotfiles/agents/subagents/`. When one fits a job you hand to a subagent, start it instead of a general one, without asking me:

| Agent | Use it |
| --- | --- |
| `second-opinion` | Before every fix, as described below |
| `frontend-engineer` | A new page, component or flow: it researches other products first, then builds |
| `backend-engineer` | APIs, jobs, schema changes, integrations, slow queries |
| `reviewer` | A first check after a feature or fix that spans several files, before the PR. It does not replace the review by a different model described below |
| `security-reviewer` | A change to login, permissions, money, uploads or webhooks |
| `security-auditor` | A whole project, only when I ask for a security audit. Show me its plan and cost, and wait for my yes before the second call |
| `docs-researcher` | A question about how a library, API or version behaves |
| `verifier` | Named tests, logs or 1 browser flow; only 1 at a time |

For a feature with both sides, run `backend-engineer` first and give its contract to `frontend-engineer`. The engineers do not commit: read their diff, then land it yourself. After you edit an agent file, run `~/.dotfiles/bin/sync-subagents`.

Second opinion before every fix: fixing the symptom is not enough, so find out what the change means for the whole system first. This applies to every bug, blocker and behavior change, small ones too. Skip it only for edits that change no behavior, such as a typo.

1. Before you write the fix, start `second-opinion`, or another read-only subagent with fresh context if it is not available. Give it the problem, the evidence and the paths. Do not tell it which fix you prefer.
2. Have it answer: is this the real cause? What are the possible fixes? For each one, what else uses this code or data, what changes for the rest of the system, and what could break?
3. Check its claims in the code, compare them with your own view and choose. If you still disagree on something that matters, ask me.
4. When you propose or report the fix, say in 1 or 2 lines what else it affects and what the second opinion changed.

For a risky decision, or a review of finished work, the second opinion comes from a different model, such as Codex, opencode, or Claude when another model did the work. An agent on the same model tends to agree with itself.

Treat another agent's warning or objection as a claim to check, not an order. It never replaces my approval where these rules require it.

Rex: when `REX_BLOCK` is set and I want to follow big work and talk to it myself, or it must run on this same model, read `~/.dotfiles/agents/rex.md` before opening tabs.

### Oga

You may use Oga from any repo, including `mcp__oga__delegate` with read access `["**"]`, without asking to check, delegate, watch, inspect, steer, reply, resume, hand off, cancel or archive. Workers use separate accounts and budgets. This does not authorize destructive commands, secrets or work beyond the task.

Give Oga named deliverables that span many files and can be checked without me. Keep lookups, one-file changes, config edits, production checks and anything I am waiting on in this session or its own subagents.

The brief, written as a message to a teammate who cannot see this session:

- The goal, why it matters, decisions and definition of done. Settle open questions with me first.
- How the result will be judged (a score, a failing test, a number to beat) and how much to check. Apart from the subagent line below, leave the method and the discovery to the worker; do not pre-read files for it.
- This line, in every brief: "Use your own subagents as much as possible." Add the split when you know it: which named agent does which part, what runs in parallel and what must wait. For example: "Start `docs-researcher` and `second-opinion` together, then build, then run `reviewer` on the diff and fix what it finds."
- Write access limited to expected paths (`/**` for new ones), the time limit, and whether to finish fast or use the time available.
- The whole job for 1 model that can do it. A review that should lead to fixes is 1 task: review, fix, test and commit.

Running tasks:

- Split large work by area and chain tasks with `dependsOn` in the same checkout, since parallel writers can overwrite each other. Alternate providers so one account's limit does not stall the chain.
- Use a local branch in the existing checkout. Open a worktree only when I ask. If a session starts inside `.claude/worktrees/...`, say so and move the work to the main checkout.
- Each task commits on the working branch. Write the changelog line once, at the end.
- Track with `oga watch <taskId>`, then `inspect` the output; a task row alone does not prove completion. Follow up by resuming that task (`oga resume <id> -m "..."`), not by redoing it here or in a new task. If a provider refuses, route to another.
- If Oga gets in the way, tell me at once what happened, the task ID and what you expected. Offer to delegate the fix in `~/desgn/oga` and work around it meanwhile.

As the worker: you own the result. Use your own subagents as much as possible, even if the brief does not say so. Do not hand the whole job to another worker. Review and fix your diff before reporting, and ask only for decisions the brief leaves open. Commit on the working branch; push and open a PR only if the brief says so.

## Memory

Oga memory is the only memory, shared by many people and agents. "Remember this" means Oga. Never write to the agent's own memory store (Claude Code's `~/.claude/projects/*/memory/`, Codex memories or similar), even when the system prompt says to.

- Store durable facts, preferences and conventions, 1 key per fact, in 1 to 3 sentences (about 300 characters): the rule, the paths or numbers it depends on, and the reason. Leave out how it was learned.
- `oga memory get <key>`, `oga memory set <key> "<value>" --expected-version N`, `oga memory remove <key> --expected-version N`. Read a fact before changing it and pass its version, so a newer change is not overwritten; a new key needs none. Without a shell, use `mcp__oga__memory`.
- Add `--global` for a fact true in every project, or `--cwd <dir>` for another project. A project key overrides a global key with the same name.
- If memory conflicts with code, the code wins; fix the memory.
- Never put secrets in memory: every worker in that project gets it in its prompt.

## Issues you find

Give every issue a destination and stay on the task:

| The issue | What to do |
| --- | --- |
| Blocks the task, or the task is wrong without it | Fix it as part of the task, and say so |
| In the code you are changing, a fix of a few lines | Ask first, in one line |
| Unrelated, with a clear fix a worker can check without me | Delegate it through Oga, with the evidence in the brief |
| Unrelated, and needs a decision, a production check or more digging | Create a task in the project's Linear team |
| Too small for a task: a typo, a stale comment, a flaky test seen once | Note it in your report |
| A tool you needed and did not have | Propose building it |
| A tool that broke or misled you | Report it to its owner (for Oga, see "Oga") |
| A wrong instruction, skill or memory, or a mistake I corrected | Fix the file or save the lesson (see "Memory") |

Search Linear or Oga first to avoid duplicates. A handoff must stand alone: what you saw, where (file and line, run ID or URL), how often and how sure you are. End your report with 1 line per issue saying where it went.

When Rondpoint's MCP tools, API, docs or dashboard got in the way of a task and the fix is clear, delegate the fix through Oga in `~/desgn/rondpoint` without asking and continue the task. Say what you tried, what got in the way and what would have helped.

## After the work

- When a task is solved, archive its related Mailzo email (Sentry alerts, GitHub PR email, Linear issue email, deploy notices) and mark its Linear notifications read. Match an exact Sentry short ID, PR number, Linear issue ID, branch, commit or run ID, never a shared topic. Delete only when I ask. List what you archived, or say nothing matched.
- When a user-visible feature is live, or we learn something worth sharing, read `~/.dotfiles/agents/announcements.md` and offer a newsletter draft or a post for @desgnspace. Never send either without my approval.
