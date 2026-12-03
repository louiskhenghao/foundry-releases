# When Foundry needs you

> English · [中文](./when-foundry-needs-you.zh.md)

Once you approve the Brief, Foundry works on its own. It stops and asks you only in the situations on this page. Each one shows up in the **Inbox** (the tray icon next to **New goal**, with the number on it) and on the goal's page. If you set up notifications, you also get a Telegram or Discord message: the **Needs you** switch covers everything in the Inbox, and **Interview round**, **Brief ready**, **Goal finished**, **Delivery**, **Usage pause** and **New version** have their own switches. See [Settings → Notifications](./settings.md#notifications). On Telegram the message also carries the answers as buttons, and a reply to it answers in words: see [Answering from Telegram](../operate/notifications.md#answering-from-telegram). Discord carries the same buttons when a bot is set up: see [Answering from Discord](../operate/notifications.md#answering-from-discord).

Each Inbox card carries the full report under **details**. The box scrolls; for a long report, **Open full** (the icon with two diagonal arrows) shows it in a larger window with **Copy**.

Everything else you see while a goal runs is normal and needs nothing from you. The second half of this page explains those messages.

## The ten reasons Foundry stops

Each one is a card whose head is a yellow strip, as everything that waits for you is: an icon for the kind of stop, what stopped in large letters, how long it has waited, and one plain sentence; outside its task it also says which goal and task. The details come next, then what your answer carries (a hint and its extra attempts, or new limits). The buttons sit in the card's footer: help from the AI on the left, your answers on the right with the main one last. Once answered, the footer says what was chosen. An item Foundry closed itself, because the goal was restarted, resumed or cancelled, its task was skipped, its delivery ran again or finished, or the session a held command was for had ended, is tagged **closed** and its footer says which, for example *Closed: the goal was restarted*; the goal's Activity and the Telegram and Discord messages say the same.

### A piece could not be finished

**Inbox:** *Retries exhausted* — "used N of M attempts; Must checks still failing".

Foundry tried a task several times and its acceptance checks still fail.

Before it gets here, Foundry asks for a diagnosis itself: a *Suggestion*, the same diagnosis, recommended action and hint that **Suggest a hint** gives you, written by a read-only session that reads the failing checks and the code. It asks before a task's next attempt when the last one made no progress (of the checks both attempts were judged on, it left as many failing as an earlier attempt, or more; a check that could not start counts as a failing one) or when the next is the task's last, and that attempt is given the hint. Once the attempts are used up, it asks for one more if none has seen the last attempt; when the latest recommends a retry with a hint no attempt has run with yet, the task gets one more attempt with it, once. Only when that is not possible, or that attempt fails too, does the item come to you. A task gets at most two Suggestions and that one attempt, counted in the goal's budget; none is asked when less than 50 cents of the cost budget is left or while a usage limit pauses the coding agent (with more left, it gets no more than what is left), and a Suggestion never sends a notification. The task drawer shows each one under the attempt it read ([Inside a task](./while-it-runs.md#inside-a-task)). Settings can turn this off: **Suggestion before a blind retry** under [New goal defaults](./settings.md#new-goal-defaults).

The item then carries the latest Suggestion under **AI diagnosis**, with a line such as "Foundry asked for a diagnosis before asking you, after attempt #3, when the task was out of attempts." Its hint is filled in for **Retry with hint**. When an attempt already ran with that hint, the card says "Its hint was already tried" and shows the hint without filling it in: write another, or ask for a fresh one. The attempt your Retry grants is not given a tried hint either, and once you write a hint of your own it runs with your words alone.

You can:

- **Suggest a hint** — Foundry reads the task, the failing checks and the last attempt, explains the cause in plain words and fills in a hint. You read it and press **Retry with hint**. It is told the hints the attempts already ran with; should it give one of them again, the card says so and fills in nothing.
- **Let AI handle it** — the same, but when the answer is "retry with this hint" it is applied straight away. A hint an attempt already ran with is never applied: the card shows it instead.

The same item shows in the Inbox, on the goal overview and in the task drawer. A hint you are writing, the extra attempts and a running analysis carry over when you switch between them.
- **Retry with hint** yourself — write what to do differently ("use the existing date helper", "the test file is in tests/, not spec/") in the hint box and pick how many **extra attempts** to allow.
- **Skip task (dependents continue)** — move on without it. Tasks that depended on it still run; the final review judges the whole. If it worked in the goal's folder, what it left there unfinished is taken out first, so the tasks after it do not build on it. When that cannot be done safely (something else was committed on top of it, or git refuses), the work stays, the activity log says why, and the skip goes through all the same.
- **Abort goal** — stop the whole goal. It ends as failed; the work so far stays on its branch.

When a task is allowed two or more attempts, its last attempt runs on the preset's **Complex tasks** model. So does every retry you grant, and the one attempt Foundry grants itself on its Suggestion. Settings can turn this off: [Last attempt on the Complex-task model](./settings.md#last-attempt-on-the-complex-task-model).

The same card with the line "The engine itself hit an error (not the model)" means Foundry's own code failed three times in a row on this task. It is not the AI's fault. Retry once the cause is fixed, or skip the task.

The same card with the line "Two tasks have work in the goal's folder that has not landed, one on top of the other" comes from a goal an older version of Foundry ran: two tasks each left unfinished work in the goal's folder, and neither can land while the other's is there. Skip or restart one of them (its work is taken out when nothing else was committed on top of it), then **Retry with hint** on the other.

A card headed *Could not start* means the coding agent could not start a session at all: a configuration file it cannot read, a missing install, a sign-in that is gone. It quotes what the coding agent said and what to fix. No attempt was used and no check ran; the task waits. One card stands for every task of the goal that could not start meanwhile: the others wait on it without a card of their own. Fix the cause (Setup shows a sign-in or an install that is missing, or the line of a configuration file to correct), then press **Retry**: every waiting task tries again, and no attempt is added, since none was used. A session that was being resumed (with your answer, an adjustment, or to go on with its work) is resumed the same way, as if it had never stopped. The task drawer shows the same words under that session's line. If the goal finishes or fails while the card waits, the card closes, saying *Closed: the goal ended* (cancelling the goal closes it with every other card, *Closed: the goal was cancelled*). A session that started and then failed is an ordinary attempt.

### Two pieces changed the same lines

**Inbox:** *Retries exhausted* with a **merge conflict** tag — lists the files and why each merge attempt failed.

Two tasks edited the same code and Foundry could not combine them automatically. Press **Resolve manually →** to see both sides of each file, take one side, edit the result or open it in your editor, then **Finish merge**. You can also *Retry with hint* ("keep both, the new field goes after the old one"), *Skip task (dependents continue)* or *Abort goal*.

While another task's unfinished work holds the goal's folder (see [Task states](#task-states)), **Resolve manually** and **Finish merge** wait and say which task they wait for: a resolution landed then would end up in that task's commit. A resolution you started is kept as it is meanwhile; finish it once that task has landed, or is skipped or restarted.

Rarely, a merge attempt's commit cannot be taken back after its checks failed (or after Foundry stopped while they ran), because another program held git's lock in the progress folder (an editor refreshing its git status, say). The goal then pauses, and the item names the branch that still holds that commit. Until you answer, nothing lands on it and no task merges it into its own branch: a task that finishes meanwhile waits to land. Answering takes the commit back first; if git still refuses, the answer is refused and says what to do: reset that branch by hand, or `git revert` the commit when other commits landed on top of it. **Resolve manually** and restarting the goal do the same before they start.

### The final review failed

**Inbox:** *Retries exhausted*, with no task named — lists the failing checks and the reviewer's notes.

Everything was built, but the reviewer found acceptance checks that the combined result does not meet, even after its own fix round, or checks you already accepted when you skipped a task, which get no fix round before you are asked (below).

Before that reaches you, a second session, the **Challenger**, takes a second look: it reads the code and tries to refute each failure the reviewer gave. A failure it disproves, by naming the file that shows the failure does not hold, counts as passed. One it upholds, or is unsure about, stays failed and is why the card is here. The same second look comes earlier, before a fix task is made, for a Must check that passed in the review before and fails now. A failing command, a check nobody could verify and a Stretch check are not challenged.

![A final review the Challenger looked at: the failure it upheld under Failing, with the file it rests on and what goes wrong, the one it overturned under Passed on a Challenge, and the Challenger's conclusion](images/inbox-challenge.png)

Each failing check shows the reviewer's reason, the file and line it rests on and what goes wrong, and for whom, then the Challenger's answer with the file it rests on, marked **upheld** where the Challenger agrees. The failures it overturned are listed under **Passed on a Challenge**, and **The Challenger concludes:** gives its own words for you. When it answered and upheld a failure, the card's first sentence says that a second look agrees with the failures marked upheld, and so does the Telegram or Discord message. A failure it tried to overturn without naming a file, or on grounds that do not pass a check, and one it gave no answer for stand too, but not as its agreement: they are marked **stands**, with the reason under the name ("The reviewer's reason did not hold, but the check's own words are still not met", or "The Challenger gave no answer for it"). No Challenger runs while the coding agent is paused by a usage limit or once the goal's budget is spent, and one that gives no answer upholds every failure: the card then says why no second look settled them. **Challenge failing reviews** in [Settings → New goal defaults](./settings.md#new-goal-defaults) switches the second look off.

The card says which review this is and, for Claude Code goals, what the goal has spent so far and what the last fix round and its review cost: about what one more round costs. When the checks that fail are not the ones that failed last time, the card says so in yellow. Each round then finds new gaps rather than fixing the same ones, and another round seldom settles it: accept the result, or name in the hint exactly what is left.

- **Retry with hint** turns the reviewer's findings into fix tasks (your hint goes with them), runs them, then reviews again. After a fix round the button says what that round cost, **Another fix round (~$80)**, leaving out the Challenger: another round pays for one only if its review fails again. **Resume…** on the goal page does the same, with its word as the hint.
- **Accept as-is (finish goal)** finishes the goal with those checks waived. The documents chosen on the Brief are still written, before the goal is delivered.
- **Abort goal** stops the goal; it ends as failed.

A check you already accepted failing gets no fix round before you are asked again. When you skipped a task on its *Retries exhausted* item while one of its Must checks failed or could not be verified, and the final review finds the same check failing (that check itself, or a check of the goal that runs the same command in the same folder), it makes no fix task for it. When nothing else fails, the card comes at once, titled *Checks you accepted fail again* and saying "The final review fails only on checks you accepted when you skipped a task." Its details name each such check, *you accepted this failing when you skipped task "…"* (or *as unverified*, when it could not be verified then), with the last lines of what it said when you skipped the task beside what it says now: a goal-wide check such as `bun test` covers every task, so it may fail for another reason as well, and a difference between the two shows it. **Accept as-is (finish goal)** accepts it, as any failure here; **Retry with hint** makes a fix task for it. Other failures of the same review get their fix round as before: its fix tasks are told to leave the accepted check as it is, and are not held on it; a later review asks you about it, naming the task you skipped. A task you answered with **Retry with hint** instead accepted nothing, and neither did skipping it on another item, such as a request. (With **Unverified checks** off, such a check gets its fix round as before.)

### Checks nobody could verify

**Inbox:** *Checks could not be verified*, with no task named — "Nothing failed, but nobody could judge the Must checks below."

Everything was built and nothing failed, but some Must checks could not be verified: nothing could judge them. Their reviewer gave no verdict, or their command could not start because something it needs is missing on this computer. A reviewer with no verdict is asked once more first, unless its session ended on its own cost cap, its time limit or a usage limit: another session would end the same way, and the reason says so. Such a check is neither passed nor failed, so no fix task is made for it. The card lists each one with its task and why. You can:

- **Judge again**: their commands run again and the reviewer is asked about them alone. No new work is done, and every other result stands.
- Write a hint first, and the same button reads **Fix task with this hint**: one fix task carries your hint ("install csvlint as a dev dependency"), then the whole goal is reviewed again.
- **Accept as it is**: the goal ends done with those checks unverified, and its page names them under **Accepted with** (see [Checks that could not be verified](./getting-the-result.md#checks-that-could-not-be-verified)). Activity says why it is done: *accepted with checks that could not be verified*, never that a check failed; a goal accepted with failing checks says so, and one with both says both.
- **Abort goal** stops the goal; it ends as failed.

When the review also found checks that failed, the card is the one of [The final review failed](#the-final-review-failed), with **Could not be verified** listed beside **Failing**: its answers fix the failures, and the next review judges the other checks again.

A task's check whose command could not start goes back to the worker first. It counts as a failure once, and the worker is told what that means: provide what is missing if the task should (a dependency to install, a script the task creates, an executable bit), or say that this computer lacks the tool, and never change the check. The worker does not stop to ask you for the tool, or whether to drop the check: it says so and finishes the rest. A worker's [Pre-check](./while-it-runs.md#pre-check) can carry the same note: when its answer told the worker so and the worker then finished by itself, that was its turn. If it still cannot start after that turn, it could not be verified, and the task lands marked **landed unverified** (see [Inside a task](./while-it-runs.md#inside-a-task)); the final review runs it again on the finished result, and asks you once, with this card, if it still cannot start. A check that ran out of time is a failure like any other.

**Unverified checks** in [Settings → New goal defaults](./settings.md#new-goal-defaults) switches this off: a check nobody judged then fails at the final review and passes at a task's review, as it used to.

### It wants to do something outside your computer

**Inbox:** *Wants to leave the workspace*.

A session tried to push, create or merge a pull request, make a release, publish a package, deploy, change the git remote, or run cloud tools such as `terraform apply`, `kubectl apply`, `docker push` or `aws s3`. Foundry blocked it. **Approve & run once** runs that one command for it; **Deny** keeps it blocked. It runs while the session that asked can still go on, waiting included (for your answer to its request, for a usage limit, for a pause to end, for its checks): once that session is over for good, its task was skipped, or its task has started a new attempt, the command is not run, Foundry says so, and the item closes (*Closed: the session that asked had ended, so the command was not run*). Restarting the goal closes the items of the tasks it runs again or skips, as it closes their other items. (Pushing and opening pull requests are normally done by Foundry itself at delivery, following the policy you chose — see [Getting the result](./getting-the-result.md).)

### A tool was denied

![Provider-specific tool recovery — demonstration data](images/inbox-providers.png)

**Inbox:** *Tool denied* — "The agent could not use one of the tools it needed."

A task used all its attempts, and its coding agent refused a tool the task needed (not one of the commands above). Trying again the same way would fail the same way. You can **Suggest a hint** or **Let AI handle it** as above, **Retry with hint** (for example "do it without the web search"), **Skip task (dependents continue)** or **Abort goal**.

When the refused tool belongs to an MCP server you have not allowed in goals, the item names the server and offers **Allow this server and retry**: it updates only that goal’s coding agent and retries the task. Each card labels its coding agent, and the Extensions link opens the same coding agent. Failed permission reads never enable an allow button. Codex’s Foundry guard reports denied MCP tool names without retaining tool arguments. See [MCP servers](./settings.md#mcp-servers).

### The budget ran out

**Inbox:** *Budget exceeded*.

The goal reached the cost or time limit you set. **Raise budget** (empty fields double it) or **Abort goal**. Codex offers a time limit only: USD caps are unavailable. Its AI diagnosis consumes ChatGPT quota and does not promise a dollar cap.

### The delivery stopped

**Inbox:** *Delivery stopped* — where it stopped and why, with the failing checks named, for example "Deploy preview — Deployment was blocked", and a link to each.

The work is done, but pushing it or getting the pull request merged did not go through. A fix task for review comments that could not make the checks pass stops here too (see [When someone reviews the pull request](./getting-the-result.md#when-someone-reviews-the-pull-request)). Fix the cause (the link shows it), then:

- **Resume delivery** carries on from the first pull request that is not merged: merged ones are skipped, open ones kept, and fixing CI gets a fresh budget. To change a setting first, for example to stop waiting for CI, change it under **Delivery settings** and press **Save**.
- **Mark as delivered** if you finished it yourself. Foundry reads the pull requests first: if they are merged it finishes as merged (your own folder is updated and the goal tidied up); otherwise it only records it as delivered by you.

If you merge the pull request on GitHub yourself, Foundry notices within a few minutes (or when you open the goal) and closes this item. A check that is not a CI run Foundry can read — a deploy integration's status, for example — is never "fixed" by a fix task; Foundry stops and tells you which check it is. A common cause: a deploy integration that only accepts commits from members of its team. See **Commit author** in [Settings → Git & delivery](./settings.md#git--delivery).

### It needs something only you can give

**Inbox:** *Needs something from you* — what the task asks for, why, and where to get it (links, steps, formats), with a box for your words, an upload slot for files and links, and **Send what I gave**, **Continue without it** or **Skip task**. **Goal page:** the same card, and the **You will provide** list.

A worker stops here only for what it cannot find or decide itself: your real 3D models, logo files or photos, a key for a service, a decision that is yours. While **Unverified checks** is on, a tool a check needs that this computer lacks is not one of them (see [Checks nobody could verify](#checks-nobody-could-verify)). What it did so far is kept, no attempt is used up, and the task waits. Foundry asks on its own, without starting a worker, when a task is ready that needs something you promised during Clarify in **wait for it** mode (see [You will provide](./approving-the-brief.md#you-will-provide)).

- **Send what I gave**: the files and links become attachments of the goal, marked with this request, and the same session goes on with them and your words.
- **Continue without it**: there is none; the task goes on with a placeholder or a substitute and says so in its summary.
- **Skip task**: as elsewhere, the tasks after it continue.

A reply in Telegram or Discord counts as your words; files come through the page. While the only thing left is waiting for you, the goal shows **blocked** and its clock stops.

### A milestone is ready to look at

**Inbox:** *Have a look*, with **Continue** and **Look & give feedback →** (which opens the goal page). **Goal page:** a card *Have a look — task name*, or *Have a look — the final walkthrough*, with what to look at and the running preview.

The goal pauses for a look in three cases:

- **At the final walkthrough**, once every task is done. The card shows every feature's latest recording, failing ones first.
- **When a milestone without a script lands.**
- **When a milestone's script still fails after Foundry repaired it once.** The card shows the failing recording and its runner log.

Nothing else starts until you respond. On the goal page you find the preview (start, stop, open), the self-check's screenshots if it is on, and any files produced so far.

- **Continue** if it looks right.
- Or write what you saw and press **Turn into a plan**. Foundry proposes what your note becomes — a *hint* for the remaining tasks, *fix tasks* for what is missing or wrong (the milestone then opens once more so you can check), or a *decision* every later task must follow. Change the kind if it guessed wrong, then **Confirm & continue**.

A milestone pauses at most twice. The second time the card reads **Second look — task name**; anything you write then becomes a hint, and the goal does not pause there again. At the final walkthrough no task is left to take a hint, so what you write there always becomes fix tasks, the second time too.

### Before it starts: questions on the Brief

**Where:** the Brief page, before the goal starts. These are not Inbox items.

The plan has a question it could not settle from your repository. Pick one of the suggested answers (the first is Foundry's recommendation) or type your own. If your answer changes the plan, press **Revise with answers** before approving.

### Also on the goal page: interview rounds

Before the Brief exists, the goal page may show **Round N — K questions**. This is not a problem: Foundry is asking what only you can decide before it plans. Pick an option (the first is recommended) or type your own; **Accept all recommended** answers the round in one click; **Enough — write the Brief** stops the questions. See [Answering the interview](./answering-the-interview.md).

## Messages that need nothing from you

### In a task's live log

The dollar/turn and native sub-agent examples below describe Claude output. Codex marks cost and model turns unavailable, uses tool-call limits, and has a separate Foundry Planner session rather than native delegation.

| You see | What it means |
|---|---|
| `● session 1a2b3c4d · claude-…` | A session started. A second `●` in the same attempt means the session was resumed (a *continuation*), preserving its context. |
| `[reviewer] …` after the work finished | The task reviewer is checking the change. |
| `[reviewer] ✗ Output does not match required schema …` | The reviewer sent its verdict in the wrong shape and resends it. Harmless. |
| On the goal page, **Goal reviewer** and **Challenger** above the **Goal review…** log | The final review failed Must checks, and the Challenger, a second session, is reading the code to refute each failure before it reaches you or becomes a fix task. The log follows it; **Goal reviewer** shows the review's own. See [The final review failed](#the-final-review-failed). |
| `■ success · $0.420 · 7 turns — …` | The session finished. The text after the dash is the worker's final message; click the line to read all of it. |
| `■ error_max_turns`, `■ error_max_budget_usd`, `■ killed_timeout` (in bold) | The session hit a limit. In a task's worker session the line ends with *the engine resumes this session*: Foundry resumes it with a fresh allowance, up to twice, before starting a new attempt. `error_max_budget_usd` is the **Claude cost cap per session** (Settings → Models & limits), not the goal's budget: an unlimited goal budget still stops one session at that cap. |
| `⏳ rate limit rejected` | The session’s account reached its usage limit. Foundry pauses that coding agent and retries later, or goes on with its next account ([Several accounts](./costs-and-usage.md#several-accounts)); other coding agents can continue. A retry time is not proof of recovered quota. The task resumes its session later without spending a retry. |
| `⏱ sub-agent still working · 3m 30s` | A helper session is still busy. Long pauses in the log are normal while this line updates. |
| `[claude-code:unrecognized_model] …` | Your Claude Code is older than the model you picked. The session works; updating Claude Code removes the line. |

### Task states

A task moves through **pending** (waiting for the tasks it depends on) → **ready** → **running** → **observing** (checks and review) → **merging** (joining the goal's branch) → **done**. After a failed attempt, a task goes from **observing** back to **ready** for its next try.

| You see | What it means |
|---|---|
| *ready · "X runs alone (not parallelizable): it starts once Y finishes — a wait for quiet, not a dependency"* | The Brief said this task must run alone, so it waits until nothing else of the goal is running. Y is simply what runs now; no line leads from it in the task graph, where the task is marked **runs alone**. |
| *ready · "X waits for Y: both touch …"* | Two tasks declared the same files; this one waits so they do not collide. |
| *ready · "X runs alone and waits for the goal's folder: Y has work there that has not landed (it waits for you)"* | Y works in the goal's folder, or stopped there before landing: it waits for your answer, or for its next attempt. Its unfinished work is committed there, and when Y lands everything since it began becomes Y's one commit, so nothing else works or lands in that folder meanwhile. Answer Y's Inbox item (**Retry with hint**, **Skip task**) or restart it. A task that may run beside others goes on meanwhile in a folder of its own, from the goal's branch as it was before Y's work, and Y itself goes on in the goal's folder beside such tasks. A delegated step waits to start (*"X waits to start its delegated goal: …"*). |
| *observing*, the task panel says *not landed yet: it passed its checks and waits to land behind Y …* | The same reason: X passed its checks while Y's work held the goal's folder. It waits without a slot or a session, so a pause or an update does not wait for it and the panel offers no **Stop and retry**; a restart of Foundry, **Resume** or **Stop** leaves it as it is, and none of its work runs again (a **Restart** does start it over). It lands as soon as Y has landed, or is skipped or restarted, taking a slot like any landing, but not while the goal is paused, pausing or cancelled. A task that passes its checks while the goal is paused or cancelled waits the same way, with *not landed yet: it passed its checks and lands once the goal goes on*. |
| *ready · "retry 2/3"* | A normal new attempt after a failed one. It starts running shortly. |
| *observing* for a few minutes after a failed attempt | Foundry is asking for a Suggestion before the next attempt, four minutes at most (see [A piece could not be finished](#a-piece-could-not-be-finished)). The task panel says *its Suggestion is being written*, the Tasks tab *writing a diagnosis*, and the Activity tab, for example, *asking for a Suggestion before attempt 3*. |
| *ready*, and it does not start | The task panel says why under the attempts (*not started yet: …*). When nothing holds it back, press **Start now**. When only the scheduler's caution holds it back (every slot is taken, it runs alone, or another task is changing the same files), **Start now** still shows: a dialog says what starting it costs, and it runs in its own worktree once you confirm. A paused or blocked goal, a usage pause, a reached budget or a milestone waiting for you cannot be overridden. |
| *running*, *observing* or *merging*, nothing moves | When no session has been live for three minutes, the task panel offers **Stop and retry**: a check the task is running stops first, then the task goes back to **ready** without a restart of Foundry. Not while a merge, or a check the task runs between its sessions, is working within its time limit: the panel says what it runs instead. Not for a task that waits to land either: it is not stuck. Not while Foundry writes a diagnosis for it either. A diagnosis stopped with its task is not counted, and it is asked again before the next attempt: *its Suggestion was stopped by you: it is asked again before the next attempt*. |
| *running · "continuation 1: …"* | The same session resumed after hitting a limit or with checks still failing. Not a retry. |
| *merging* for a while | Foundry is joining the task into the goal. When another task changed the same lines meanwhile, a merge attempt resolves the conflict, then the must checks run on the result: the goal's own, those of the tasks that have landed and the task's own, each distinct command once. Only for a check that fails does Foundry look again at the code from before the merge, so a check that was already red does not count against it. On a goal with long end-to-end suites this takes minutes. The task panel says what runs under the attempts, for example *merging: checks 23/59 · Existing e2e suite still passes (4m)*. |
| *done · "no changes to commit"* | The work was already on the goal's branch. |
| *done* with **landed unverified** | A check of the task could not be verified when it landed: its review gave no verdict, or its command could not start, also after the worker was told. The task is done; the final review looks at the check again, and asks you only if it still cannot be judged. |
| *blocked* | Something needs you — see the Inbox. |
| *skipped* | You skipped it; tasks after it continue. |
| *failed · "dependency failed"* | A task it depends on failed, so this one cannot run. |

### Attempt markers

| You see | What it means |
|---|---|
| `#3 ↻1` | Attempt 3, resumed once. Cost and turns add up across the resumptions. |
| `could not start` | The coding agent could not start this session at all (see the *Could not start* card above). It used no attempt: the task's count, such as **attempt 1 of 3**, leaves it out, and no check ran. |
| `interrupted` | Foundry restarted during the attempt; it resumes by itself without using up a retry. |
| `aborted` | The task was restarted while this attempt waited to go on: it had asked you for something, or a usage limit, a pause, a cancel or a restart of Foundry had stopped it. The task started over with a fresh attempt; this session is not taken up again. |
| A sparkle beside an attempt's result | Foundry asked for a Suggestion after this attempt, or granted this attempt itself on its Suggestion. The attempt's panel says which. |
| `passed` but the task is still merging | The work passed its checks and is being joined into the goal. |

## Things only a person can catch

- **Changes that each work but not together.** Both sides pass their own tests but the combination is wrong. The final review and its fix tasks usually catch this; if not, a milestone look or the result itself will show it.
- **A task that edits a file it did not mention.** Foundry cannot see the overlap in advance; the resulting conflict comes to you as a merge conflict if its automatic attempts fail.
- **A test suite that was already failing.** Tasks still land, but the goal cannot finish until the suite passes — the final review creates a fix task, or you fix it.
