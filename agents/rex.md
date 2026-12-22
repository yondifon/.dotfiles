# Delegation (Rex)

When I run inside Rex (`REX_BLOCK` is set), use Rex for big work I want to follow and talk to myself, especially work that must run on the same model and agent as this session. Oga stays the choice for work that can run on other accounts and be checked without me.

- Open each job as a tab in the current session, never a new session, so the work stays together: `rex window new "<label>" -c <dir> -- sh -c 'exec claude "$(cat <brief>)"'`.
- Name the tab after why it exists: a group word, the issue IDs, a short topic (`bug PIT-2442 media mover`). Tabs from one request share the group word; rename your own tab to say it leads them (`triage lead`).
- Write each brief to a file in the scratchpad, using the Oga brief rules. Say whether the job may change code, and that it must stop and wait for me before it does.
- Tell each job not to rename the Rex session (that renames the group's session) and to keep its tab name.
- Tabs in one group share a checkout: tell each not to switch branches, and to ask me about a worktree or branch before writing.
- After opening the tabs, read each with `rex capture` to check it started, then give me a table: tab name, issues, and the problem in one plain line.
- Mind the RAM: one tab per root cause, not per ticket.
