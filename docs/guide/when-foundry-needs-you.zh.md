# Foundry 什么时候需要你

> [English](./when-foundry-needs-you.md) · 中文

Brief 一经批准，Foundry 就会自己往下做。只有本页列出的情况才会停下来问你。每一种都会出现在 **Inbox**（**New goal** 旁边的托盘图标，上面有数字）和 goal 页面上。如果你设置了通知，还会收到 Telegram 或 Discord 消息：**Needs you** 开关管 Inbox 里的所有事项，**Interview round**、**Brief ready**、**Goal finished**、**Delivery**、**Usage pause** 和 **New version** 各有自己的开关。见 [Settings → Notifications](./settings.zh.md#notifications)。用 Telegram 时，消息上还带着回答用的按钮，回复这条消息就是用文字回答：见 [Answering from Telegram](../operate/notifications.md#answering-from-telegram)。设置了机器人的 Discord 也带同样的按钮：见 [Answering from Discord](../operate/notifications.md#answering-from-discord)。

每张 Inbox 卡片的 **details** 里是完整的报告。这个框可以滚动；报告较长时，**Open full**（两个斜向箭头的图标）会在更大的窗口里显示它，并带 **Copy**。

goal 运行时你看到的其它信息都属正常，不需要你做什么。本页后半部分解释这些信息。

## Foundry 停下来的十种原因

每一种都是一张卡片，卡片顶部是一条黄色横条，和所有等你处理的事一样：表示停下原因的图标、用大字写明是什么停了下来、已经等了多久，以及一句白话说明；不在任务里显示时，还会写明是哪个 goal、哪个任务。接着是详情，再下面是你的回答要带上的内容（提示和额外尝试次数，或者新的限额）。按钮在卡片底部：左边是 AI 帮忙，右边是你的回答，主要的那个在最右边。回答之后，底部会写明选了什么。Foundry 自己关闭的事项（因为 goal 被重启、恢复或取消，它的任务被跳过，它的交付重新运行或已经完成，或者被拦下的命令所属的会话已经结束）会标为 **closed**，底部写明是哪一种，例如 *Closed: the goal was restarted*；goal 的 Activity 以及 Telegram 和 Discord 消息里也这样写。

### 某一部分做不完

**Inbox：** *Retries exhausted* ——"used N of M attempts; Must checks still failing"。

Foundry 把一个任务试了好几次，验收检查仍然没过。

走到这一步之前，Foundry 会自己先要一次诊断：一条 *Suggestion*，和 **Suggest a hint** 给你的一样，有诊断、建议的做法和一条提示，由一个只读会话读过失败的检查和代码后写出。上一次尝试没有进展（在两次尝试都被评判过的检查里，失败的和更早的某次尝试一样多，或者更多；启动不了的检查也算一项失败）、或者下一次就是这个任务的最后一次尝试时，它会在下一次尝试之前要一条，那次尝试会拿到它的提示。尝试次数用完后，如果还没有哪条 Suggestion 看过最后那次尝试，它会再要一条；如果最新的这条建议带着一条还没有任何尝试用过的提示重试，任务就带着这条提示再多试一次，只此一次。只有做不到这一点，或者这一次也失败了，这一项才会交给你。每个任务最多两条 Suggestion，加上这一次尝试，都算在 goal 的预算里；费用预算只剩不到 50 美分、或者用量上限让编码智能体暂停时，不会去要（剩得更多时，它最多只花剩下的那些）；Suggestion 从不发通知。任务抽屉会把每一条显示在它读过的那次尝试下面（[任务内部](./while-it-runs.zh.md#任务内部)）。Settings 可以关掉这一点：[New goal defaults](./settings.zh.md#new-goal-defaults) 下的 **Suggestion before a blind retry**。

这时这一项会在 **AI diagnosis** 下带着最新的一条 Suggestion，并有一行像 "Foundry asked for a diagnosis before asking you, after attempt #3, when the task was out of attempts." 这样的说明。它的提示已经填好，按 **Retry with hint** 就能用。如果已经有尝试带着这条提示跑过，卡片会写 "Its hint was already tried"，只把提示显示出来，不会填进去：另写一条，或者再要一条新的。你按 Retry 换来的那次尝试也不会再拿到已经试过的提示；你自己写了提示时，它只带着你的话去跑。

你可以：

- **Suggest a hint** —— Foundry 读任务、失败的检查和上一次尝试，用大白话说明原因，并填好一条提示。你看过后按 **Retry with hint**。它会被告知各次尝试已经用过哪些提示；如果它还是给了其中一条，卡片会说明，什么也不填。
- **Let AI handle it** —— 同上，但如果结论是"带着这条提示重试"，就直接执行。已经有尝试用过的提示从不执行：卡片只把它显示出来。

同一条事项会出现在 Inbox、goal 概览和任务抽屉里。你正在写的提示、extra attempts 的选择和正在进行的分析，在这几个界面之间切换时都会保留。
- 自己 **Retry with hint** —— 写下要换的做法（"用现有的日期工具函数""测试文件在 tests/ 不在 spec/"），写进提示框，并在 **extra attempts** 里选再给几次尝试。
- **Skip task (dependents continue)** —— 跳过它继续。依赖它的任务照样运行，最终审查会评估整体结果。如果它是在 goal 的文件夹里做的，它在那里留下的未完成的工作会先被拿掉，后面的任务不会在它上面继续做。如果没法安全地拿掉（上面又提交了别的东西，或者 git 拒绝），这些工作会留着，活动日志会写明原因，跳过照样生效。
- **Abort goal** —— 停掉整个 goal。它会以 failed 结束；目前的工作留在它的分支上。

一个任务允许两次或更多尝试时，它的最后一次尝试会用预设里的 **Complex tasks** 模型来跑。你额外给的每一次重试也一样，Foundry 凭它的 Suggestion 自己多给的那一次也一样。Settings 可以关掉这一点：[最后一次尝试换用 Complex tasks 模型](./settings.zh.md#最后一次尝试换用-complex-tasks-模型)。

同样的卡片上如果写着 "The engine itself hit an error (not the model)"，说明 Foundry 自己的代码在这个任务上连续出错了三次。这不是 AI 的错。把原因修好后再重试，或者跳过这个任务。

同样的卡片上如果写着 "Two tasks have work in the goal's folder that has not landed, one on top of the other"，说明这个 goal 是旧版 Foundry 跑的：两个任务都在 goal 的文件夹里留下了未完成的工作，一个叠在另一个上面，只要另一个的工作还在，哪个都没法并入。跳过或重启其中一个（上面没有别的提交时，它的工作会被拿掉），然后对另一个按 **Retry with hint**。

标题为 *Could not start* 的卡片，说明编码代理根本没能启动会话：它读不了的配置文件、没装好的程序、失效的登录。卡片会引用编码代理说的原话，并说明该修什么。这次没有用掉尝试次数，也没有跑检查；任务会等着。同一个 goal 里在这期间也没能启动的任务，都由这一张卡片代表：它们各自等着，不会再各出一张卡片。把原因修好（缺登录或缺安装、或者配置文件里要改的那一行，Setup 页面会显示），然后按 **Retry**：所有在等的任务都会再试一次，而且不会多给尝试次数，因为本来就没有用掉。原本正要恢复的会话（带着你的回答、一次调整，或者要接着把活干完）会照原样恢复，就像从来没停过一样。任务抽屉里那个会话的那一行下面，也会显示同样的原话。如果卡片还在等的时候 goal 就完成或失败了，卡片会关闭，显示 *Closed: the goal ended*（取消 goal 时，它和其他卡片一起关闭，显示 *Closed: the goal was cancelled*）。会话启动之后才失败的，算作一次普通的尝试。

### 两个部分改了同一段代码

**Inbox：** *Retries exhausted*，带一个 **merge conflict** 标签 —— 列出文件和每次合并失败的原因。

两个任务改了同一段代码，Foundry 没能自动合在一起。按 **Resolve manually →** 查看每个文件的两边：选一边、编辑结果或用你的编辑器打开，然后按 **Finish merge**。也可以 *Retry with hint*（"两边都保留，新字段放在旧字段后面"）、*Skip task (dependents continue)* 或 *Abort goal*。

另一个任务未完成的工作占着 goal 的文件夹时（见[任务状态](#任务状态)），**Resolve manually** 和 **Finish merge** 会等着，并说明在等哪个任务：这时落地的解决结果会被并进那个任务的提交里。你已经开始的解决会原样保留；等那个任务并入、被跳过或重启后再完成它。

极少数情况下，合并尝试的检查失败后（或者检查还在跑时 Foundry 停了），它的 commit 撤不回来，因为有别的程序占着进度文件夹里 git 的锁（比如编辑器在刷新 git 状态）。这时 goal 会暂停，这一项会写明哪个分支还带着那个 commit。在你回答之前，没有东西会落在它上面，也没有任务会把它合进自己的分支：这期间完成的任务会等着落地。回答时 Foundry 会先把这个 commit 撤回；如果 git 仍然拒绝，回答会被拒绝，并告诉你该怎么做：手动 reset 那个分支，或者在后面已经有其它 commit 时用 `git revert` 撤销它。**Resolve manually** 和重启 goal 开始之前也会先这样处理。

### 最终审查没通过

**Inbox：** *Retries exhausted*，不带任务名 —— 列出没通过的检查和审查意见。

全部都做完了，但审查发现合在一起的结果仍不满足某些验收检查，而且它自己的修复轮也没解决；或者失败的是你跳过任务时已经接受的检查，这些检查在问你之前不会有修复轮（见下文）。

在这件事到你面前之前，会先有第二个会话 **Challenger** 复核一遍：它读代码，试着推翻审查员给出的每一项失败。它能推翻的失败（要指出是哪个文件表明这项失败不成立），就算通过。它维持的失败，或者它拿不准的，仍然算失败，这张卡片也正是因此出现。上一次审查通过、这次却失败的 Must 检查，在为它建修复任务之前，也会先这样复核一遍。失败的命令、没人能核实的检查和 Stretch 检查不会被复核。

![Challenger 复核过的最终审查：它维持的失败列在 Failing 下，带着失败所依据的文件和会出什么问题；它推翻的列在 Passed on a Challenge 下；最后是 Challenger 的结论](images/inbox-challenge.png)

每个失败的检查会先写审查员的理由、失败所依据的文件和行号，以及会出什么问题、影响到谁；然后是 Challenger 的回答和它所依据的文件；Challenger 同意的标着 **upheld**。被它推翻的失败列在 **Passed on a Challenge** 下，**The Challenger concludes:** 后面是它写给你的话。它给出回答并维持了某项失败时，卡片的第一句会说第二次复核同意标着 upheld 的那些失败，Telegram 或 Discord 消息也会这么说。它想推翻却没指出文件、或者理由不足以让检查通过的失败，以及它没有回答的失败，同样保留，但不算它同意：它们标着 **stands**，名字下面写着原因（"The reviewer's reason did not hold, but the check's own words are still not met"，或 "The Challenger gave no answer for it"）。编码智能体因用量上限暂停时、或者 goal 的预算已经花完时，不会运行 Challenger；没有给出回答的 Challenger 会维持每一项失败：这时卡片会写明为什么没有复核结果。[Settings → New goal defaults](./settings.zh.md#new-goal-defaults) 里的 **Challenge failing reviews** 可以关掉这次复核。

卡片会写明这是第几次审查；Claude Code 的 goal 还会写出到目前为止一共花了多少，以及上一轮修复加上它的审查花了多少——大约就是再跑一轮的花费。如果这次没通过的检查和上次不一样，卡片会用黄色提示：每一轮都在找新的不足，而不是修好同样的问题，再跑一轮多半解决不了。这时就接受结果，或者在提示里写清楚到底还剩什么。

- **Retry with hint** 把审查意见变成修复任务（附上你的提示），跑完后再审查一次。修复轮跑过之后，按钮会写出那一轮的花费：**Another fix round (~$80)**，不含 Challenger 的花费：下一轮只有在它的审查又失败时才会再用到 Challenger。goal 页面上的 **Resume…** 也做同样的事，你写的那句话就是提示。
- **Accept as-is (finish goal)** 放弃这些检查，直接完成 goal。Brief 上选好的文档仍然会写，而且在交付之前写好。
- **Abort goal** 停掉这个 goal；它会以 failed 结束。

你已经接受失败的检查，在再问你之前不会再花修复轮。你在任务的 *Retries exhausted* 事项上跳过它时，如果它的某个 Must 检查当时没通过或无法核实，而最终审查发现同一个检查仍然失败（就是那个检查本身，或者 goal 的某个检查在同一个文件夹里跑同一条命令），就不会为它建修复任务。如果没有别的失败，卡片会马上出现，标题是 *Checks you accepted fail again*，写着 "The final review fails only on checks you accepted when you skipped a task."。details 里逐一写出这样的检查：*you accepted this failing when you skipped task "…"*（当时无法核实的写作 *as unverified*），并把你跳过任务时它输出的最后几行和它现在输出的最后几行并排列出：像 `bun test` 这样覆盖整个 goal 的检查涵盖每个任务，所以它现在也可能因为别的原因失败，两者的差别就会显示出来。**Accept as-is (finish goal)** 和这里的任何失败一样接受它；**Retry with hint** 为它建一个修复任务。同一次审查里的其它失败照常有修复轮：修复任务会被告知别动这个已接受的检查，也不以它作为自己的检查；之后的审查会再来问你，并写明你跳过的是哪个任务。如果你对那个任务回答的是 **Retry with hint** 而不是跳过，就什么都没有接受；在别的事项上（比如一个请求）跳过它也一样。（关掉 **Unverified checks** 时，这样的检查照以前一样有修复轮。）

### 没人能核实的检查

**Inbox：** *Checks could not be verified*，不带任务名 ——"Nothing failed, but nobody could judge the Must checks below."

全部都做完了，也没有失败的检查，但有些 Must 检查无法核实：没有什么能评判它们。要么审查员没给出结论，要么它们的命令启动不了，因为这台电脑上缺了它需要的东西。审查员没给结论时会先再问一次，除非它的会话是因为自己的费用上限、时间上限或用量上限而结束的：再开一个会话也会同样结束，原因里会写明。这样的检查既不算通过也不算失败，所以不会为它建修复任务。卡片会逐一列出它们，写明属于哪个任务、原因是什么。你可以：

- **Judge again**：重新跑这些检查的命令，只就它们再问审查员。不做新的工作，其它结果都保持不变。
- 先写一条提示，同一个按钮就变成 **Fix task with this hint**：建一个带着你这条提示的修复任务（"把 csvlint 装成 dev 依赖"），之后整个 goal 再审查一次。
- **Accept as it is**：goal 以 done 结束，这些检查保持未核实，goal 页面会在 **Accepted with** 下写明是哪些（见[无法核实的检查](./getting-the-result.zh.md#无法核实的检查)）。Activity 会写明它为什么 done：*accepted with checks that could not be verified*，不会说有检查失败；带着失败的检查被接受的 goal 会这样写，两种都有就两种都写。
- **Abort goal** 停掉这个 goal；它会以 failed 结束。

如果审查同时也发现了失败的检查，出现的是 [最终审查没通过](#最终审查没通过) 那张卡片，**Could not be verified** 列在 **Failing** 旁边：它的回答用来修好失败的检查，其它检查留给下一次审查再评判。

任务里某个检查的命令启动不了时，会先交回给 worker。它先算一次失败，worker 会被告知这意味着什么：如果这个任务本该提供缺的东西（要安装的依赖、任务要创建的脚本、可执行权限），就提供它；如果是这台电脑缺这个工具，就照实说明；绝不能改检查本身。worker 不会为了这个工具、或者要不要去掉这个检查而停下来问你：它照实说明，然后把其余的事做完。worker 的 [Pre-check](./while-it-runs.zh.md#pre-check) 也可能带上同一段说明：如果它的回答已经这样告诉了 worker，而 worker 随后自己结束了，那就算它的那一轮。那一轮之后仍然启动不了，这个检查就是无法核实，任务带着 **landed unverified** 标记落地（见[任务内部](./while-it-runs.zh.md#任务内部)）；最终审查会在完成的结果上再跑一次，仍然启动不了时，才用这张卡片问你一次。超时的检查不在此列：它和其它失败一样算失败。

[Settings → New goal defaults](./settings.zh.md#new-goal-defaults) 里的 **Unverified checks** 可以关掉这一切：关掉后，没人评判的检查和以前一样，在最终审查时算失败，在任务审查时算通过。

### 它想在你电脑以外做事

**Inbox：** *Wants to leave the workspace*。

某个会话想推送代码、创建或合并 pull request、发布版本、发布包、部署、修改 git 远端，或者运行 `terraform apply`、`kubectl apply`、`docker push`、`aws s3` 这类云工具，被 Foundry 拦下了。**Approve & run once** 替它把这条命令执行一次；**Deny** 继续拦着。只要提出请求的会话还能接着做下去就会执行，包括它在等待的时候（等你回答它的请求、等用量恢复、等暂停结束、等它的检查跑完）：一旦那个会话彻底结束、它的任务被跳过，或者它的任务已经开始了新的尝试，命令就不会执行，Foundry 会告诉你，这一项随之关闭（*Closed: the session that asked had ended, so the command was not run*）。重启 goal 时，关于要重新运行或被跳过的任务的这类事项也会关闭，和它们的其他事项一样。（推送和开 PR 通常由 Foundry 在交付时按你选的策略自己完成 —— 见 [拿到结果](./getting-the-result.zh.md)。）

### 某个工具被拒绝了

![按编码智能体区分的工具恢复 — 演示数据](images/inbox-providers.png)

**Inbox：** *Tool denied* ——"The agent could not use one of the tools it needed."

一个任务用完了所有尝试，而且对应编码智能体拒绝了这个任务需要的某个工具（不是上面那些命令）。照原样再试，还会以同样的方式失败。你可以像上面一样用 **Suggest a hint** 或 **Let AI handle it**，也可以 **Retry with hint**（比如"不用网页搜索也能做"）、**Skip task (dependents continue)** 或 **Abort goal**。

如果被拒绝的工具属于一个你还没允许 goal 使用的 MCP server，这一项会写明是哪个 server，并提供 **Allow this server and retry**：它只修改这个 goal 所属编码智能体的权限，然后重试任务。每张卡片标明编码智能体，Extensions 链接也会打开同一编码智能体；读取权限失败时，不会提供授权按钮。Codex 的 Foundry guard 会回报被拒绝的 MCP 工具名称，不保留工具参数。见 [MCP servers](./settings.zh.md#mcp-servers)。

### 预算用完了

**Inbox：** *Budget exceeded*。

goal 达到了你设的费用或时间上限。按 **Raise budget**（留空就翻倍）或 **Abort goal**。Codex 只提供时间上限，不提供美元上限；AI 诊断使用 ChatGPT 配额，不承诺美元费用限制。

### 交付停下来了

**Inbox：** *Delivery stopped* —— 停在哪一步、为什么，并写出失败的检查，比如 "Deploy preview — Deployment was blocked"，每个都附链接。

工作已经做完，但推送或合并 pull request 没有成功。处理审查评论的修复任务让检查过不了时，也会停在这里（见[有人审查 pull request 时](./getting-the-result.zh.md#有人审查-pull-request-时)）。先修好原因（链接里有说明），然后：

- **Resume delivery** 从第一个还没合并的 pull request 继续：已合并的跳过，开着的保留，修复 CI 的次数重新计算。要先改设置（比如不再等 CI），就在 **Delivery settings** 里改好再按 **Save**。
- 如果你自己完成了交付，就按 **Mark as delivered**。Foundry 会先读 pull request：已经合并的，就按合并完成（更新你自己的文件夹并清理 goal）；否则只记为由你完成。

如果你自己在 GitHub 上合并了 pull request，Foundry 会在几分钟内（或你打开 goal 时）发现，并关掉这一项。不是 Foundry 能读取日志的 CI 检查 —— 比如部署集成的状态 —— 不会派修复任务去"修"；Foundry 会停下来告诉你是哪个检查。常见原因：部署集成只接受其团队成员的提交。见 [Settings → Git & delivery](./settings.zh.md#git--delivery) 里的 **Commit author**。

### 它需要只有你能给的东西

**Inbox：** *Needs something from you* —— 任务要什么、为什么、去哪里拿（链接、步骤、格式），下面有文字框、文件和链接的上传槽，以及 **Send what I gave**、**Continue without it** 或 **Skip task**。**goal 页面：** 同一张卡片，还有 **You will provide** 列表。

worker 只会为它自己找不到、也决定不了的东西停下来：你的真实 3D 模型、logo 文件或照片、某个服务的密钥、只有你能做的决定。**Unverified checks** 打开时，检查需要、而这台电脑上没有的工具不在此列（见[没人能核实的检查](#没人能核实的检查)）。做到一半的工作会保留，不消耗尝试次数，任务等着。你在 Clarify 时承诺之后会给、且选了 **wait for it** 的材料，等需要它的任务就绪时，Foundry 会自己来要，不会先启动 worker（见 [You will provide](./approving-the-brief.zh.md#you-will-provide)）。

- **Send what I gave**：文件和链接成为 goal 的附件，标上是回应这个请求的；同一个会话带着它们和你的话继续。
- **Continue without it**：没有这东西；任务用占位或替代品继续，并在总结里说明。
- **Skip task**：和别处一样，后面的任务继续。

在 Telegram 或 Discord 里回复的文字算作你的话；文件要在页面上传。只剩等你这一件事时，goal 显示为 **blocked**，计时停止。

### 里程碑可以看了

**Inbox：** *Have a look*，带 **Continue** 和 **Look & give feedback →**（打开 goal 页面）。**goal 页面：** 一张 *Have a look — task name* 或 *Have a look — the final walkthrough* 卡片，写着要看什么，并带正在运行的预览。

goal 会在三种情况下暂停让你看：

- **最终走查**，在所有任务完成之后。卡片会列出每个功能最新的录制，失败的排在前面。
- **没有脚本的里程碑完成时。**
- **某个里程碑的脚本在 Foundry 修过一次之后还是失败时。** 卡片会显示失败的录制和它的运行日志。

你回应之前不会开始别的任务。goal 页面上有预览（启动、停止、打开）、开了自检时的截图，以及目前生成的文件。

- 看着没问题就按 **Continue**。
- 或者写下你看到的，按 **Turn into a plan**。Foundry 会提议这段话变成什么 —— 后续任务的*提示*、针对缺失或错误之处的*修复任务*（修完这个里程碑会再停一次让你检查），或者之后每个任务都必须遵守的*决定*。它猜错了就改一下类型，然后按 **Confirm & continue**。

一个里程碑最多停两次。第二次时卡片标题是 **Second look — task name**；这时你写的内容都会作为提示，goal 也不会再在这里暂停。最终走查时已经没有剩下的任务能接收提示，所以你在那里写的内容总是会变成修复任务，第二次也一样。

### 开始之前：Brief 上的问题

**位置：** Brief 页面，goal 开始之前。它们不会进入 Inbox。

计划里有个问题没法从你的仓库里找到答案。选一个建议答案（第一个是 Foundry 的推荐），或者自己填。如果你的回答改变了计划，批准前先按 **Revise with answers**。

### goal 页面上还有：访谈轮

Brief 出来之前，goal 页面可能显示 **Round N — K questions**。这不是出问题：Foundry 在规划之前问只有你能决定的事。选一个选项（第一个是推荐）或自己填；**Accept all recommended** 一键答完这一轮；**Enough — write the Brief** 停止提问。见 [回答访谈](./answering-the-interview.zh.md)。

## 不需要你处理的信息

### 任务的实时日志

下方美元费用、轮数和原生 sub-agent 示例对应 Claude。Codex 将美元费用及模型轮数标为不可用，使用工具调用上限，并由 Foundry 单独运行 Planner 会话，不开启原生子代理委派。

| 你看到 | 意思 |
|---|---|
| `● session 1a2b3c4d · claude-…` | 一个会话开始了。同一次尝试里出现第二个 `●` 表示会话被续接（*continuation*），保留已有上下文。 |
| 工作完成后出现 `[reviewer] …` | 任务审查员在检查改动。 |
| `[reviewer] ✗ Output does not match required schema …` | 审查员的结论格式不对，会重新发送。无害。 |
| goal 页面上，**Goal review…** 日志上方出现 **Goal reviewer** 和 **Challenger** | 最终审查有 Must 检查没通过，第二个会话 Challenger 正在读代码，试着推翻每一项失败，然后它才会到你面前或变成修复任务。日志跟着它走；点 **Goal reviewer** 看审查本身的日志。见[最终审查没通过](#最终审查没通过)。 |
| `■ success · $0.420 · 7 turns — …` | 会话结束了。破折号后面是 worker 最后说的话；点这一行可以看全文。 |
| `■ error_max_turns`、`■ error_max_budget_usd`、`■ killed_timeout`（加粗） | 会话碰到了上限。在任务的 worker 会话里，这一行以 *the engine resumes this session* 结尾：Foundry 会给它新的额度续接，最多两次，然后才开新的尝试。`error_max_budget_usd` 指的是**每个会话的 Claude 费用上限**（Settings → Models & limits），不是 goal 的预算：goal 预算设成不限，单个会话到了这个上限还是会停。 |
| `⏳ rate limit rejected` | 会话所用账号达到用量上限。Foundry 暂停该编码智能体并稍后重试，或者转到它的下一个账号继续（[多个账号](./costs-and-usage.zh.md#多个账号)），另一个编码智能体仍可继续；重试时间不保证额度已经恢复。之后这个任务会续接原来的会话，不占重试次数。 |
| `⏱ sub-agent still working · 3m 30s` | 一个助手会话还在忙。这一行在更新时，日志长时间没动静是正常的。 |
| `[claude-code:unrecognized_model] …` | 你的 Claude Code 比你选的模型旧。会话照常工作；更新 Claude Code 就不会再出现。 |

### 任务状态

任务依次经过 **pending**（等它依赖的任务）→ **ready** → **running** → **observing**（检查和审查）→ **merging**（并入 goal 的分支）→ **done**。一次尝试失败后，任务会从 **observing** 回到 **ready**，准备下一次尝试。

| 你看到 | 意思 |
|---|---|
| *ready · "X runs alone (not parallelizable): it starts once Y finishes — a wait for quiet, not a dependency"* | Brief 说这个任务必须单独跑，所以它要等到这个 goal 没有其它任务在跑才开始。Y 只是此刻正在跑的任务，并不是依赖：任务图里没有从 Y 连过来的线，这个任务标着 **runs alone**。 |
| *ready · "X waits for Y: both touch …"* | 两个任务声明了同样的文件；这个在等，免得互相冲突。 |
| *ready · "X runs alone and waits for the goal's folder: Y has work there that has not landed (it waits for you)"* | Y 正在 goal 的文件夹里做事，或者还没并入就在那里停下了：它在等你回答，或者等下一次尝试。它未完成的工作已经提交在那里，等 Y 并入时，它开始以来的所有提交会合成 Y 的一个提交，所以这期间别的任务都不在那个文件夹里做事或并入。回应 Y 的 Inbox 事项（**Retry with hint**、**Skip task**）或重启它。可以和别的任务同时跑的任务这期间照样在自己的文件夹里做，从 Y 的工作之前的 goal 分支开始；Y 自己也照样在 goal 的文件夹里接着做，和这些任务同时进行。委托出去的步骤会等着再开始（*"X waits to start its delegated goal: …"*）。 |
| *observing*，任务面板写着 *not landed yet: it passed its checks and waits to land behind Y …* | 同样的原因：X 通过了检查，这时 Y 的工作占着 goal 的文件夹。它等着的时候不占名额，也没有会话，所以暂停或更新都不用等它，面板也不提供 **Stop and retry**；重启 Foundry、**Resume** 或 **Stop** 都不会动它，它的工作一样也不会重做（**Restart** 会让它从头开始）。Y 并入、被跳过或重启之后它马上并入，和任何并入一样占一个名额，但 goal 暂停、正在暂停或被取消期间不会。goal 暂停或被取消时通过检查的任务也会这样等着，面板写着 *not landed yet: it passed its checks and lands once the goal goes on*。 |
| *ready · "retry 2/3"* | 上一次失败后的正常新尝试。很快就会开始运行。 |
| 一次尝试失败后 *observing* 了几分钟 | Foundry 正在下一次尝试之前要一条 Suggestion，最多四分钟（见[某一部分做不完](#某一部分做不完)）。任务面板写着 *its Suggestion is being written*，Tasks 标签写着 *writing a diagnosis*，Activity 标签也会写出来，例如 *asking for a Suggestion before attempt 3*。 |
| *ready*，但一直没开始 | 任务面板会在尝试列表下面写出原因（*not started yet: …*）。没有任何东西挡着它时，按 **Start now**。如果挡着它的只是调度上的谨慎（名额已满、它要单独跑、或另一个任务正在改同样的文件），**Start now** 也会出现：对话框会说明现在开始的代价，你确认后它在自己的 worktree 里开始。goal 暂停或受阻、用量额度暂停、预算用完、或里程碑在等你时，不能强行开始。 |
| *running*、*observing* 或 *merging*，一直没动静 | 三分钟内没有活跃会话时，任务面板会提供 **Stop and retry**：任务正在跑的检查会先停下，然后任务回到 **ready**，不用重启 Foundry。合并或任务在两个会话之间跑的检查还在时限内工作时不会提供这个按钮，面板改为显示它正在跑什么。等着并入的任务也不会提供：它并没有卡住。Foundry 正在为它写诊断时也不会提供。如果在这期间停下了任务，这条诊断不计入次数，会在下一次尝试之前重新要：*its Suggestion was stopped by you: it is asked again before the next attempt*。 |
| *running · "continuation 1: …"* | 同一个会话在碰到上限或检查仍未通过后被续接。不算重试。 |
| 长时间 *merging* | Foundry 正在把任务并入 goal。如果这期间另一个任务改了同样的几行，会先由一次合并尝试解决冲突，再在结果上跑 must 检查：goal 自己的、已经落地的任务的，以及这个任务自己的，相同的命令只跑一次。只有某个检查失败时，Foundry 才会回到合并前的代码再看一次，原本就失败的检查不算在这次合并头上。如果 goal 有很长的端到端测试套件，这一步要花几分钟。任务面板会在尝试列表下面写出正在跑什么，例如 *merging: checks 23/59 · Existing e2e suite still passes (4m)*。 |
| *done · "no changes to commit"* | 这些改动已经在 goal 的分支上了。 |
| *done* 并带 **landed unverified** | 任务落地时有个检查无法核实：它的审查没给结论，或者它的命令启动不了，告知 worker 之后也一样。任务算完成；最终审查会再看这个检查，只有仍然没法评判时才来问你。 |
| *blocked* | 有事需要你 —— 看 Inbox。 |
| *skipped* | 你跳过了它；后面的任务继续。 |
| *failed · "dependency failed"* | 它依赖的某个任务失败了，所以它没法运行。 |

### 尝试标记

| 你看到 | 意思 |
|---|---|
| `#3 ↻1` | 第 3 次尝试，续接过一次。费用和轮数是累计的。 |
| `could not start` | 编码代理根本没能启动这个会话（见上面的 *Could not start* 卡片）。它没用掉尝试：任务的次数（比如 **attempt 1 of 3**）不算它，也没有跑检查。 |
| `interrupted` | 尝试期间 Foundry 重启了；它会自己续接，不占用重试次数。 |
| `aborted` | 这次尝试等着继续的时候，任务被重启了：它向你要过东西，或者被用量上限、暂停、取消或 Foundry 重启停下。任务用新的尝试从头开始；这个会话不会再续接。 |
| 尝试结果旁边的一个闪光图标 | Foundry 在这次尝试之后要了一条 Suggestion，或者这次尝试是 Foundry 凭它的 Suggestion 自己多给的。这次尝试的面板会写明是哪一种。 |
| `passed` 但任务仍在 merging | 工作已通过检查，正在并入 goal。 |

## 只有人能发现的问题

- **各自都对、合起来不对的改动。** 两边各自的测试都过了，但组合起来是错的。最终审查和它的修复任务通常能发现；发现不了的话，里程碑的检查或最终结果会暴露出来。
- **任务改了它没声明的文件。** Foundry 事先看不到这种重叠；如果自动合并失败，这个冲突会作为合并冲突交给你。
- **本来就失败的测试套件。** 任务照样能并入，但套件不通过 goal 就完成不了 —— 最终审查会建修复任务，或者由你来修。
