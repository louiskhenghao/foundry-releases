# 运行期间

## 按编码智能体显示执行信息

Codex 任务详情和活动记录将美元费用、模型回合数及技能调用标为不可用；实时工具日志、保存的记录及 Foundry 会话仍可查看。**Agents** 也会显示近期的 Claude 与 Codex 外部会话，并标注编码智能体。Codex 外部历史只读且限制近期记录量；**status unknown** 表示无法核实外部进程是否还在运行，不表示空闲或已完成。读取失败会显示警告，外部会话不能在 Foundry 停止。

Codex 任务的 **Codex models** 卡片展示创建时保存的角色模型、强度覆盖与备用顺序，也可查看其他任务类型的快照。以后修改 Settings 不会改写它；没有快照的旧任务会明确标示。

Codex 和 Antigravity 的 worker 暂时还用不上 [Pre-check](#pre-check)：这类 goal 的 **Acceptance** 卡片会写明这一点和原因。


> [English](./while-it-runs.md) · 中文

Brief 批准后，Foundry 就自己干活。你可以关掉浏览器，工作会在你的电脑上继续。本页讲解 goal 页面，方便你想看的时候跟上进度。

![Goals 页面：等你处理的事以黄色指示牌挂在顶部，正在进行的 goal 排在下方的信息板上](images/goals.png)

## Goals 页面

**Goals** 是第一个页面，按每个 goal 需要你做什么来排列。

- **Needs you**：每个在等你的 goal 都以一块黄色指示牌挂在顶部，等得最久的在前。牌上最大的字就是要做的事：**Review brief**、**Answer questions**、**Have a look**、**Open Inbox** 或 **See why**，点指示牌就过去。动作下面是 goal 的标题、已经等了多久、一句话说明需要什么，以及它的编码智能体、任务、费用和用时。
- **Working**：Foundry 正在做、不需要你的 goal。每行显示标题、编码智能体和项目文件夹；goal 的五个阶段（Clarify、Brief、Run、Review、Deliver）画成一排斜切的小段，下面写着状态；任务画成小方块；费用和用时对比上限；以及最近一次变化的时间。
- **Finished**：已完成、超额完成、失败和已取消的 goal，最新的在前，默认每页 10 个。可在信息板下方改为每页 20 或 50 个（这个浏览器会记住）。页码记在地址栏里。

方块和小段在 Foundry 各处的意思都一样：绿色是完成，流动的蓝色斜纹是进行中，黄色是在等你，红色是失败，空心是还没开始。一个 goal 和它的后续 goal 在信息板上是一个条目（见 [接着做后续 goal](./getting-the-result.zh.md#continue-with-a-follow-up)），委派 goal 折叠在主 goal 下面（见 [Delegated goals](#delegated-goals)）。

![任务运行中的 goal 页面：状态、标题和基本信息，费用和时间计量，五个阶段，以及任务图](images/goal-running.png)

## goal 页面一览

从 **Goals**（第一个页面，顶栏上也有）打开一个 goal。页面顶部有：

- goal 的状态牌，用它的信号色：Foundry 在干活时是蓝色（**running**；澄清时是浅蓝），审查时（**reviewing**）是紫色，完成（**done**）后是绿色，等你时是黄色（**awaiting approval**、**awaiting feedback**、**blocked**），失败时是红色（**failed**），你暂停时是空心的 **paused**。旁边写着完成或正在运行的任务数，以及 Foundry 已经工作了多久。
- 标题最多两行，下面是你描述的开头几行；任一处被截断时，**Show more** 打开完整描述。没有自己起名的 goal 先用描述的第一行当标题，Brief 到达时 Clarifier 会给它一个简短的名字；随时可以用 **⋯** 里的 **Rename…** 改名。标题下面是基本信息：项目文件夹（**copy** 复制它的路径）、分支（goal 起步的分支 → goal 自己的分支）、编码智能体（**Claude Code**、**Codex** 或 **Antigravity**）、workflow 套件、goal 以 fast 模式运行时的 **pace fast**，以及交付方式。手机上这些信息折叠在 **Details** 下面。
- **time** 显示已用分钟数对比时间上限；Claude 还显示 **cost** 对比美元预算。后面的黄色圆点表示有会话在 Claude Code 回报费用之前就结束了（超时、被终止、崩溃）：鼠标停在上面，或在手机上点它，就能看到有几个、大约花了多少。这个估算（≈）按同一个模型在已回报费用的会话里的单价计算它们的 token；它不计入总数，也不占用预算。它们的轮数和 token 照常统计，美元数绝不记为 $0。Codex 美元费用不可用。
- **Open ▾**：在你的电脑上打开项目或进度文件夹（见 [进度文件夹](#进度文件夹)），或者用 **VS Code (web)** 打开：浏览器标签里的 VS Code，经 Tailscale 在手机上也能打开。第一次使用时启动（先在 [Settings → Tools & keys](./settings.zh.md#tools--keys) 装一次），只在这台电脑上运行，闲置两小时后停止。它的登录页要输入密码，菜单里会显示这个密码并带复制按钮；浏览器会记住它。编码智能体写过的文件夹会以受限模式打开，直到你选择信任它。在里面的修改是真实修改：goal 运行时，菜单会提醒你在它的文件夹里改动可能和编码智能体的冲突，并被带进它们的下一个提交。
- 一个随状态变化的主按钮：Brief 等你时是 **Review brief →**，工作中是 **Pause…**，暂停、取消、失败或 blocked 时是 **Resume…**，完成后是 **Deliver…**、**Delivering…** 或 **Delivery**。
- **⋯**（More actions）：**Restart…**、**Re-run Clarify**、**Cancel goal…**、**Rename…**、**Save as template…**、**Delete goal…**，视情况出现。

### 暂停与继续

**Pause…** 让正在工作的 goal 停下来。默认先让正在跑的任务做完——不再开始新任务，状态行写着 **pausing**，按钮变成 **Keep going** 以便你改主意，旁边还有 **Stop now…**，不想等的话（比如一套很长的测试）可以用它——然后 goal 显示 **paused**，后面的任务没有动。goal 在 pausing 或 paused 期间什么都不会并入：这期间通过检查的任务会等着并入，等你继续时再并入，不会重跑。因为另一个任务未完成的工作而等着并入的任务也一样：它不会拖住暂停。在此期间检查没通过的任务不会再开新会话：它会等着，继续时它的会话接着来，并被告知哪些检查没通过。弹窗里的 **Stop now** 会立刻停掉正在跑的会话（包括任务的审查者），任务在会话之间跑的检查，以及任务的合并；它们到目前为止做的都保留，继续时每个会话从停下的地方接着来。被停掉的审查什么也没判：继续时先把任务的检查重新跑一遍，再重新审查。被停掉的合并会被撤回，等任务并入时再合并一次。如果检查被停掉时任务的会话已经做完了自己的工作，就不会为了从头再来而接着这个会话：继续时先把它的检查重新跑一遍，通过就并入；只有检查没通过，才接着它的会话，并告诉它哪些没通过，和任何检查没通过之后一样（记一次 **↻**，和别的一样；会话已经接着跑满上限次数的，就开一次新的尝试）。任务的检查正在跑时退出或重启 Foundry，也是这样，到了上限也一样。正在 clarifying 的 goal 总是立刻停，继续时 Clarify 重新跑一遍。goal 暂停期间计时停止，在 Goals 页面它挂成一块写着 **Resume** 的指示牌。

**Resume…** 让暂停的 goal 回到它原来的位置，让取消、失败或 blocked 的 goal 从停下的地方接着做：做完的任务保持完成，没开始的任务开始跑，失败、等你或被打断的任务再跑一次，多给一次尝试（在等 *Could not start* 卡片的任务不多给，因为它没有哪次尝试失败）。已经通过检查、等着并入的任务不会再跑：等 goal 的文件夹没有被占着时，它就并入。Foundry 停下时已经并入、但还没标成完成的任务，会在 Foundry 再次启动时标成完成：它保留自己的提交，不会再跑。弹窗会说明各有几个，可以写一句给剩余任务的话（每个未完成的任务都会收到），当 goal 因预算或时间用完而停下时，还可以在这里提高上限——不提高的话它会马上再停。因[最终审查](./when-foundry-needs-you.zh.md#最终审查没通过)没通过而停下的 goal，会像那一项上的 **Retry with hint** 一样，把审查意见变成修复任务（带上你的话），跑完后再审查一次。Inbox 里关于要再跑的任务的事项随之关闭，写明 *Closed: the goal was resumed*（取消、失败或 blocked 的 goal 则是它的所有事项都关闭），只有 *Needs something from you* 事项例外：它保持打开，它的任务也不会再跑，而是等你回答。**Cancel goal…**（在 ⋯ 里）是干净的停止：会话停下，已做的工作保留，这个 goal 的 Inbox 事项关闭，之后用 **Resume…** 可以重新打开。它停掉 **Stop now** 会停掉的一切，还会停掉正在进行、无法暂停的最终审查：审查的检查和会话停下，什么也不记录，继续时 goal 会重新审查。想改用新 goal 接着做，见 [Continue with a follow-up](./getting-the-result.zh.md#continue-with-a-follow-up)。

页面顶部下方横排着五个阶段：**Clarify**、**Brief**、**Run**、**Review** 和 **Deliver**。完成的阶段带一圈墨色边框，勾在一个绿色的小方块上；当前阶段加粗描边（Foundry 正在做时是蓝色），上方标着 **Now**；等你时变成黄色并标 **You**，失败时变成红色并标 **Failed**。在手机或小平板上，阶段是一排细长的色段，完成的是绿色，下面一行写着当前阶段的名字和说明；Ledger 和 Classic 把它们画成一条带编号的步骤线。每个阶段用几个字说明情况，比如“approved”“3 of 4 tasks”“a pull request”。goal 运行时，Run 阶段上有一条它的任务进度条。在 Expert view 里，点一个阶段就打开显示它工作内容的地方：Clarify 和 Review 打开 Activity 标签，Brief 打开 Brief 页面，Run 打开 Tasks 标签，Deliver 打开 Delivery 标签。

再往下，卡片只在需要时出现：goal 等你查看时的里程碑卡片，Foundry 提问时的访谈，以及最终审查运行时带实时日志的 **Goal review…**。审查有 Must 检查没通过、Challenger 正在复核它们时（见 [Challenged checks](#challenged-checks)），这张卡片显示 Challenger 的日志，上方的 **Goal reviewer** 和 **Challenger** 用来在两份日志之间切换。

某个编码智能体达到用量上限时，横幅会指出编码智能体和重试时间，只暂停该编码智能体的新会话。没有重置信号时，Foundry 延后重试；重试不保证额度已经恢复。这个编码智能体的另一个账号可用时，横幅还会提供 **Switch to *账号* and continue**。见 [费用与用量](./costs-and-usage.zh.md) 和 [多个账号](./costs-and-usage.zh.md#多个账号)。

## Simple view：进度

在 Simple view 里，goal 页面显示：

- 一句话说明正在发生什么，比如 "Working." 或 "Paused — something needs you (see below)." 已完成的 goal 如果有无法核实的检查，这句话会写出来，比如 "Done. 4 of 5 checks hold, 1 could not be verified."
- **Needs you**：所有等你处理的事，并附有用来回应的按钮。
- **Progress**：一个进度条，显示完成了 **N/M pieces**，以及此刻进行中的任务：**in progress**、**checking** 或 **combining with the rest**。goal 的 worker 用不上 [Pre-check](#pre-check) 时，末尾有一行说明原因。
- **Preview** 和 **Milestones**（Brief 批准之后）：和 Expert view 里一样的卡片，可以试用结果、观看每个里程碑的演示录屏。
- **Cost**：目前花了多少、上限是多少，以及 Foundry 已经工作了多久（等你的时间不算）。
- **Result**（goal 完成时）：工作在哪里、**Open ▾**、**Deliver…**，以及 goal review 的结论。
- **Disclosure**（有已完成任务的 worker 对自己的工作说了些什么之后出现）：一行，写着数量，比如 "The agents made 3 judgement calls, left 1 thing out, claimed 2 things no command confirmed."；点 **show** 展开各条内容。见 [Disclosure](#disclosure)。
- **Challenge**（在 goal review 的结论下面，Challenger 复核过最终审查员给出的失败之后出现）：一行，写着数量，比如 "1 Must check passed on a Challenge; the Challenger upheld 1 failure."；点 **show** 展开每个检查。见 [Challenged checks](#challenged-checks)。
- 最后是你提出的需求和通往 Brief 的链接。

goal 标题栏里的 **Simple | Expert** 用来切换视图，两种视图下它都在同一个位置。**Expert** 显示其余所有内容。

![运行中 goal 的 Simple view：一句话说明正在做什么、带进行中任务的进度条，以及目前的花费](images/goal-simple.png)

## Expert view 的标签页

往下滚动时，这排标签会一直停在页面顶部，随时一点就能换到别的标签；换过去的标签从它的顶部开始显示。

| 标签 | 显示什么 |
|---|---|
| **Overview** | goal 进行到哪了、什么需要你、进度文件夹、预览、验收检查。标签上有数字表示有事等你。 |
| **Tasks** | 任务的依赖图，或者任务列表。显示 **done/total · N running**。 |
| **Timeline** | 每一步什么时候进行、花了多久，goal 和它的 delegated goal 画在同一条时间轴上。 |
| **Activity** | 发生过的所有事，最新的在前。 |
| **Diff** | 相对 goal 起点的全部改动。 |
| **Delivery** | 结果会怎样处理，以及进度。见 [拿到结果](./getting-the-result.zh.md#the-delivery-tab)。 |
| **Conversation** | 你对这个 goal 提的问题和 Explainer 的回答：goal 的每一条 Conversation。Beta，见 [Conversation](#conversation)。 |

## Overview

![已完成 goal 的 Overview 标签：Brief、goal 描述、最终审查的结论、Disclosure 卡片（某个任务的 worker 没做的、说了却没有命令证实的，以及自己拿的主意），以及全部通过的验收检查](images/goal-overview.png)

从上到下：

- **Brief**：一行，比如 **Brief APPROVED · 36 tasks · 11/11 assumptions accepted · 9/12 questions answered · est. $380 / 1500 min**。点它打开 Brief 页面，Understanding 和 Clarifier 写的其它内容都在那里。
- **What needs you**：和 Inbox 里一样的卡片，带按钮。
- **You will provide**：你在 Clarify 时承诺的材料，每项的状态和交付入口 —— 见 [You will provide](./approving-the-brief.zh.md#you-will-provide)。
- **goal**：你最初的描述。面板角上的 **Open full**（两个斜向箭头的图标）会在更大的窗口里显示它。
- **Goal review**：最终审查运行后，紧跟在 goal 下面：一行显示结论（**passed**、**over-delivered** 或 **failed**）和审查员意见的开头；点 **reviewer notes** 展开全文，**Open full** 图标会在更大的窗口里打开。有检查无法核实时，这一行改为写出检查的情况，比如 **2 of 3 checks hold, 1 could not be verified**，点 **show checks** 会连同审查意见展开每个检查。审查只剩这类 Must 检查时显示 **unverified**，而不是 failed；你按原样接受的 goal 显示 **accepted**。见[无法核实的检查](./getting-the-result.zh.md#无法核实的检查)。
- **Challenged checks**：在 Goal review 下面；Challenger 复核过最终审查员给出的失败之后出现：每个检查被**推翻**（**overturned**，算作通过）还是被**维持**（**upheld**），带着审查员和 Challenger 双方的理由。见 [Challenged checks](#challenged-checks)。
- **Disclosure**：在 Goal review 下面；只要有已完成任务的 worker 说了 diff 里看不出来的事，就会出现：它没做的、它说了却没有命令证实的，以及它自己拿的主意。见 [Disclosure](#disclosure)。
- **Attachments**：紧跟在 goal 下面，和 New goal 表单上一样。随时可以再加；新的会话会收到。
- **Workspace & preview**：goal 的工作成果在哪里，以及启动它来试用。见 [进度文件夹](#进度文件夹) 和 [Preview](#preview)。
- **Milestones**：每个功能一行，按计划顺序排列，写着要看什么，并带一个标签：**shown**、**unverified · fake data**、**failed**、**recording…** 或 **not reached yet**。标题会数出已展示的个数，比如 **Milestones (4/6 shown)**。每一行还写着里程碑什么时候完成、goal 有没有为它暂停，以及你的回答。
  - 点一行会显示它最新的录制，截图和视频是同样大小的格子；还有 API 的返回、脚本，失败时还有 **runner log**。每一行各自展开、收起，可以同时打开两个里程碑来对比。点一个格子会在弹窗里放大；用下方的箭头、**←** / **→**，或在手机上左右滑动逐个切换。
  - **Rerun** 重新录制一个里程碑；**Rerun all** 重新录制所有已完成的里程碑。见 [Milestones](#milestones)。
  - 各行上方的 **Final walkthrough** 写着所有任务完成后，每个脚本是否都通过了。
- **Model fallback**：只在某个模型不可用、Foundry 换了另一个模型时出现。
- **Skills**：这个 goal 的会话被告知过的每一个 skill，显示数量，分四组。**Workflow** 是工作流套件的规则（标了 **must** 的是必须使用的）；**Project** 是 Foundry 为你项目的技术栈添加的 skill，它们不会进入你的提交；**Available** 是会话被告知可以使用的已安装 skill；**Also invoked** 是会话自己选用的 skill。用 Claude Code 时，skill 后面的数字是调用过它的会话数，角落里显示总共有多少个被调用过；Codex 和 Antigravity 不回报调用。点击一个 skill 可以读到它的 SKILL.md **当时的样子**：会话被给到一个 skill 的那一刻，Foundry 就保存一份它的文本，所以后来更新过的 skill 仍然显示这个 goal 当时读到的内容。如果现在安装的版本已经不同，窗口里会同时提供 **As the goal saw it** 和 **As installed now**。在 Foundry 开始保存这些副本之前的 goal 只按名字显示它的 project skills，打开的是现在安装的版本。
- **Completion**：审计、文档、知识图谱刷新和媒体文件各占一行，写着结果。见 [完成后的附加项](./getting-the-result.zh.md#完成后的附加项)。
- **Acceptance**（右侧）：每个 **must** 和 **stretch** 检查及其最新结果，比如 **3/4 passed**。没有什么能评判的检查（审查员没给结论、命令启动不了）有自己的方块，描边里是一个问号，显示 **could not be verified**，绝不显示成通过或失败；计数会写出有几个，比如 **3/4 passed · 1 could not be verified**。超时的检查显示 **timed out**，第一次启动不了的命令显示 **could not start**：两者都算失败。被 Challenger 推翻的检查显示 **passed**；它最新的那次运行写着 *Passed on a Challenge*，附上 Challenger 和审查员的理由。Settings 里开着 [Pre-check](#pre-check)、但这个 goal 的编码智能体用不上它时（目前是 Codex 和 Antigravity），检查下面会有一行写明这一点和原因。点一个检查会在弹窗里打开：它检查什么（命令，或审查员的评分标准）、它的每一次运行（新的在上，点某一次就看那一次的输出），然后是所选那次运行的输出。命令的输出带行号显示，审查员的结论以 Markdown 显示（可切换 **Preview** 和 **Raw**），JSON 输出显示成树。输出上方有一行说明你看到的是 Foundry 保留的部分（长输出只保留开头、结尾和报错的行，失败时会做摘要）还是全部：**Show the whole output** 加载这次运行打印的全部内容，**Show the summary** 切回去。下面是 **Self-check** 开关和它最近一次的结果（见 [Self-check](#self-check)），goal 有里程碑时还有 **Have a look: pause at milestones**（见 [Milestones](#milestones)）。

### Disclosure

worker 做完一个任务时，会用自己的话留下几行说明，讲 diff 里看不出来的事。Foundry 把它们和任务存在一起；Overview 上的 **Disclosure** 卡片列出所有已完成任务的说明，每一条都在它所属任务的标题下面：

- **Left out**：任务要求了、但结果里没有的东西，以及原因。
- **Not confirmed by a command**：worker 说是这样、但没有任何命令证实过的事，以及为什么没能证实。这是 worker 自己的说法，不是检查：没有什么能评判的检查显示的是 **could not be verified**（见[无法核实的检查](./getting-the-result.zh.md#无法核实的检查)）。
- **Judgement calls**：任务没说清的问题、worker 做的选择，以及理由。这是 worker 自己拿的主意，不是你在 Brief 上做的决定；你在那里定下的始终优先。

标题会数出条数，比如 **Disclosure (3)**，卡片开头再用一句话说一遍："The agents made 1 judgement call, left 1 thing out, claimed 1 thing no command confirmed." 由 [delegated goal](#delegated-goals) 完成的任务，在它的位置上列出那个 goal 的各个任务，每个都标着 **in the delegated goal** 并带链接。有这类说明的任务超过五个时，先列前五个；点 **Show all N tasks** 展开其余的。还没有任何任务说过什么时，没有这张卡片。

任务标题旁的 **carried** 表示：这些内容是之前说的，而最后被评判的那部分工作没有重述。"之前"可以是较早的一次尝试，也可以是同一次尝试里较早的一段（它的会话后来被接着运行）；标题下面那一行会写明是哪一种："An earlier attempt (#1) said this; the last one (#2) did not restate it. It may no longer hold." 或 "Said earlier in attempt #1; its last segment did not restate it. It may no longer hold." 这样的内容可能已经过时：后面的工作也许已经把之前没做的补上了，也可能是还没来得及说就被中断了。那句数量也不把它们当作事实来数，而是分开说："The agents left 1 thing out; 2 more were said earlier and not restated."

这些内容只是给你看的，不会据此采取任何行动。Foundry 自己不拿它们做任何事：没有哪项检查因为 Disclosure 而通过或失败，也不会因此启动什么。任务审查和最终审查会把它们当作需要对照代码核实的说法来读（任务必须有、而 worker 说没做的部分，任务审查会打回），同一任务之后的尝试也会看到它们。想改变结果，用 [Adjust the result](./getting-the-result.zh.md#调整结果) 或 [Continue with a follow-up…](./getting-the-result.zh.md#continue-with-a-follow-up)。Foundry 开的 pull request 会在描述的 **Disclosure** 一节里带上同样的三个列表；以 done 或 over-delivered 结束的 goal，它的 **Goal finished** 消息会带上这个数量。

第四个列表 **Ruled out**（worker 试过又放弃的做法，以及原因）讲的是过程，不是结果，所以不在卡片上。点卡片上的任务标题打开任务，就能看到它；见 [任务内部](#任务内部)。在 Simple view 里，这张卡片是一行：**Disclosure** 加上数量，点 **show** 展开。

### Challenged checks

最终审查员判 Must 检查失败时，会有第二个会话 **Challenger** 读代码，试着推翻每一项失败：在它到你面前之前，或者在为上次审查通过的检查建修复任务之前。它能推翻的失败（指出哪个文件表明这项失败不成立）就是 **overturned**：检查算作通过。它推翻不了的，或者拿不准的，就是 **upheld**，失败照旧。见[最终审查没通过](./when-foundry-needs-you.zh.md#最终审查没通过)。

![Challenged checks 卡片：一个审查员判为失败、被 Challenger 推翻的 Must 检查，和一个被它维持的检查，每个都带着审查员的理由、失败所依据的文件和会出什么问题，以及 Challenger 的回答，最后是它的结论](images/goal-challenge.png)

Overview 上的 **Challenged checks** 卡片在 goal review 的结论下面，列出每个这样的检查：被推翻的是绿色方块；被维持的（Challenger 同意，标着 upheld）和它没能定论的（标着 **stands**，这一行会写明原因）是红色方块：

- **Reviewer**：审查员判它失败的理由、失败所依据的文件和行号，以及会出什么问题、影响到谁。
- **Challenger**：代码表明了什么，以及表明这一点的文件和行号。

标题会数出检查的个数，比如 **Challenged checks (2)**，卡片开头再用一句话说一遍："1 Must check passed on a Challenge; the Challenger upheld 1 failure." Challenger 不同意的失败（它想推翻却没指出文件、或者理由不足以让检查通过，或者它没有回答）会单独计数："1 failure stands without the Challenger's agreement." 最后是 **The Challenger concludes:**，后面是 Challenger 自己的话。如果 Challenger 没能运行（用量暂停、goal 的预算已花完），或者它没有给出回答，卡片会写明为什么没有复核结果，这些失败照审查员给的那样保留。

这张卡片显示的是结果所依据的东西：算作经复核通过的检查，以及最近一次复核维持的失败（直到 goal 再次审查）。没有任何检查被复核过时，没有这张卡片。卡片上没有按钮：想改变结果，用 [Adjust the result](./getting-the-result.zh.md#调整结果) 或 [Continue with a follow-up…](./getting-the-result.zh.md#continue-with-a-follow-up)。pull request 和 **Goal finished** 消息里也会这么说，见[经复核通过的检查](./getting-the-result.zh.md#经复核通过的检查)。在 Simple view 里，这张卡片是一行：**Challenge** 加上数量，点 **show** 展开。

## Tasks

**Tasks** 标签有两种方式显示计划，用标签右上角的 **Graph | List** 切换；这个浏览器会记住你的选择，所有 goal 都用它。

**Graph** 把计划画成一张图。每张卡片是一个任务，显示状态、已用的尝试次数和允许的次数（比如 2/3；合并尝试有它自己的次数上限，不算在内，编码代理没能启动的会话也不算），这个任务到目前为止所有尝试加起来的费用、它的难度（**simple**、**standard** 或 **complex**，由它决定用预设里的哪个模型），以及最近一次尝试用的模型。Foundry 为一个任务的上一次尝试要诊断（一条 Suggestion，见[某一部分做不完](./when-foundry-needs-you.zh.md#某一部分做不完)）时，它的卡片上写着 **writing a diagnosis**。箭头表示哪个任务在等哪个。在手机上，这张图会变成按步骤分组的列表。

![Tasks 标签：计划画成一张图，一个任务已完成，两个并排（其中一个仍在运行），一个在等它们两个](images/goal-tasks.png)

**List** 每个任务一行，按计划的顺序编号为 **T1**、**T2**……每行有任务的方块（见 [Goals 页面](#goals-页面)）、标题、状态（Foundry 为它要诊断时带着 **writing a diagnosis**）、尝试次数和模型、它在等的任务（**after T1, T2**）、它在 **Work**、**Review**、**Merge** 三步中走到哪一步（审查打回过一次时显示 **Review ↺1**），以及用时和费用。点一行就打开这个任务，和点图里的卡片一样。

落地时带着没人能评判的检查的任务，在图和列表里都有一个 **landed unverified** 标签；把指针停在上面，可以看到是哪个检查、原因是什么。任务算完成：最终审查会再看那个检查（见[无法核实的检查](./getting-the-result.zh.md#无法核实的检查)）。

### 任务状态

任务从 **pending**（等其它任务）依次到 **ready**、**running**、**observing**（跑检查和审查）、**merging**（并入 goal 的分支）和 **done**。任务也可能是 **blocked**（需要你）、**failed** 或 **skipped**。

每个状态和消息是什么意思，以及哪些不需要你做什么，见 [Foundry 什么时候需要你](./when-foundry-needs-you.zh.md#任务状态)。

### Delegated goals

kind 是 **goal** 的任务不由 worker 来做：由它自己的一个*委派 goal*来做（见 New goal 表单上的 [Delegated goals](./your-first-goal.zh.md#delegated-goals)）。它的卡片是虚线边框，带一个 **delegated goal** 标签；那个 goal 存在之后，卡片上显示它的状态、它的任务完成了几个、它在等你时显示 **needs you**，以及通往它页面的 **Open goal →**。打开这个任务，会看到 **Done by a delegated goal** 和同样的链接；那个 goal 落地之后还会看到 **what it delivered**：它要做什么、它的任务、在那里做的决定、它的审查、它留下的未决事项，以及它放在 `artifacts/` 下的文件。依赖它的任务也会读到这些。

委派 goal 需要你的时候——访谈问题、要批准的 Brief、milestone、Inbox 事项——这个 goal 显示 **blocked**，原因写着 *waiting for the delegated goal …*；在委派 goal 里（它的页面或 Inbox）回应之后，这个 goal 自己继续。委派 goal 失败时，它失败的任务会重新运行，次数以该任务允许的尝试次数为限，并附上原因说明；之后这个 goal 的任务上会出现一条 Inbox 事项，提供 **Retry**（它失败的任务带着你的提示再跑一次）或 **Skip**。对一个 goal 任务点 **Restart from here** 会新开一个委派 goal；旧的那个作为独立的 goal 留着。

委派 goal 落地之后，planner 会读它交付了什么，并可能微调之后尚未开始的任务：它们的 spec、起始文件和交付物，绝不改计划的结构或检查。被微调过的任务会在 spec 下面写 **Touched up after a step landed** 和原因；Activity 标签里也有这一行。

goals 列表把委派 goal 折叠在它的主 goal 下面：主 goal 下的一行 **▸ 2 delegated goals** 可以展开它们，缩进显示。委派 goal 自己的页面在标题下写着 **Delegated from: …**（链接到主 goal 的那个任务），主 goal 的页面列出它的 **Delegated goals**。如果主 goal 被删除，委派 goal 会独立留在列表里，并写明它曾属于谁。一个 goal 和它的后续 goal 在同一个列表里合成一项折叠显示（见 [Continue with a follow-up](./getting-the-result.zh.md#continue-with-a-follow-up)）。

### 任务内部

![全屏打开的任务：它带着 landed unverified 落地，因为 worker 的 Pre-check 已经告诉它检查命令启动不了；它的 spec、这次尝试的花费和轮数、worker 会话下方的 Pre-check，以及会话的实时日志](images/task-drawer.png)

点一个任务，它会在 goal 页面上方打开（按 Escape、点 × 或点它旁边的空白处关闭）。面板总是占满窗口的高度；在宽屏上，左栏和旁边的尝试各自滚动，文件列表再长也不会把实时日志滚走。你会看到：

- 标题、状态、标签，完成后还有它的提交。点提交那一行，可以看完整的提交信息。
- **Task total**：到目前为止用掉的尝试次数（合并尝试不算）、费用（分成 worker 和 reviewer，跑过 merger 时还有 merger）、轮数和分钟数。在费用回报之前就结束的会话，在该次尝试的会话列表里显示估算（**≈$1.20**），如果它的模型还没有任何回报过费用的会话，则显示 **unknown**；总计会把能估算的部分加上 **+ ≈$… est.**。
- **spec**，以及你给过的 **human hint**（紧跟在 spec 下面；两者都可以用 **Open full** 图标在更大的窗口里阅读）、它的 **Checks** 及最新结果，以及 **Relevant files**（点一个就能打开；灰色的表示哪里都还没有这个文件，通常是计划里要这个任务新建的文件）。
- **Landed unverified**（在检查下面），任务落地时带着没有什么能评判的检查时出现：是哪些、原因是什么，比如某个命令启动不了，告知 worker 之后也一样。顶部状态旁边也有同样的标签。最终审查会再看这些检查。
- **Deliverables**：这个任务承诺留给后续任务的文件。任务落地时每个都是一项 must 检查；文件存在后点一下就能打开。
- **Files**：这个任务新增或改动的文件（运行中显示为 **Files so far**）。图片以缩略图显示。点任何一个文件，就在页面里查看（← 和 →，或窗口顶部的箭头，可以切换到同一列表里的上一个或下一个文件，**Relevant files** 也一样；图片和视频的箭头在下方，手机上左右滑动即可切换）：图片、PDF、视频和音频直接播放，代码（按语言上色、带行号）、Markdown 和 JSON 排好版显示。不需要在运行 Foundry 的电脑上打开编辑器，所以用手机或通过[远程访问](../operate/remote-access.md)也能看。已完成任务的文件从它在你仓库里的提交读取，所以交付清理掉任务的文件夹之后也还能看；图片、视频类 goal 生成的图片和视频从不提交，会列在生成它们的那个任务下。
- **This task is waiting for you**（任务 blocked 时出现），并附有用来回应的按钮。
- 每次尝试一个标签：**#1**、**#2** …… 带结果和费用。编码代理没能启动的会话仍有自己的标签，写着 **could not start**：它没用掉尝试，也不算进任何尝试次数（见[某一部分做不完](./when-foundry-needs-you.zh.md#某一部分做不完)里的 *Could not start* 卡片）。**↻1** 表示会话被续接了一次，而不是从头开始，保留已有上下文。
- 选中的那次尝试：结果、worker 模型、轮数、费用、开始时间、时长、用了哪些 skill，然后是为它运行过的每个会话。worker 的会话下面，**Pre-check** 一行说明这个 worker 在停下之前通过 Foundry 跑过自己的检查：跑了几次（**×2**）、最后一次的结果 —— **passed**、**failed**、**could not verify**，或会话结束时还没跑完而 **stopped** —— 哪些检查失败或无法核实，以及花了多久。passed 只看 Must 检查：它旁边列出的 **Stretch** 检查只是提示，不算失败。见 [Pre-check](#pre-check)。
- **Task review · attempt #1**（在这次尝试的日志下面，任务审查员发现了问题时出现）：它的 **Blockers**，每条都带着所在的文件、行号，以及会出什么问题、影响到谁；还有 **Kept as notes**：它当作 blocker 给出、却没写文件或没写会出什么问题的那些，只算备注，拦不住任务。[Settings → New goal defaults](./settings.zh.md#new-goal-defaults) 里的 **Challenge failing reviews** 开着时，一条 blocker 必须两样都写明，才能拦住任务。
- **Disclosure · attempt #1**（在这次尝试的日志下面）：这次尝试的 worker 对自己的工作说了哪些 diff 里看不出来的事，分四个列表：**Left out**、**Not confirmed by a command**、**Judgement calls** 和 **Ruled out**（它试过又放弃的做法，以及原因；这个列表只在任务里显示）。编号是这些内容出自哪一次尝试。选中的尝试什么都没说时，改为显示任务当前保留的内容，不论它出自哪一次尝试（编号会写明）；最后被评判的工作没有重述它时，标着 **carried**。没有任何尝试说过什么时，不显示。见 [Disclosure](#disclosure)。
- **Suggestion · after attempt #2**（在它读过的那次尝试下面）：Foundry 在这次尝试之后自己要了一条 Suggestion 时出现（见[某一部分做不完](./when-foundry-needs-you.zh.md#某一部分做不完)）。先是一个写着为什么要的小标签——**no progress**、**before the last attempt** 或 **out of attempts**——和一行说明什么时候要的；然后是 **Diagnosis**、它建议的做法 **Recommends**、**Hint** 和它的 **Cost**（编码智能体不回报美元时显示 **unknown**）。没拿到可用回答的那一次写着 **Asked, nothing came back.**；它仍然算作一个任务最多两条里的一条。尝试标签上的闪光图标标出之后跟着一条 Suggestion 的尝试。
- Foundry 自己多给的那次尝试，会在它的数据上方写明："Foundry granted this attempt itself, on its Suggestion: the one more attempt a task out of attempts gets, once." 它的标签上也有闪光图标。这不是你给的重试。
- Foundry 正在写这样一条诊断时，面板会在尝试列表上方写明：*its Suggestion is being written: Foundry diagnoses the last attempt before it goes on, four minutes at most*（被它挡着的 ready 任务写着 *not started yet: its Suggestion is being written*）。它的会话算作活跃会话，所以这期间不会提供 **Stop and retry**。
- 按钮：**Restart from here**（这个任务和之后的所有任务重新运行）、**Open worktree**（任务运行时它自己的文件夹），以及合并冲突需要你时的 **Resolve manually**。
- 任务看起来卡住时，有一个按钮能让它重新动起来，不用重启 Foundry。**Start now** 出现在运行中的 goal 里一个 **ready** 的任务上：没有任何东西挡着它，但它一直没开始；只被调度上的谨慎挡着（名额已满、要单独跑、另一个任务在改同样的文件）时也会出现，这时会先弹出对话框说明现在开始的代价。**Stop and retry** 出现在一个运行中、但已经三分钟没有活跃会话的任务上：在对话框里确认后，它停掉这个任务正在做的事，把它放回 **ready**。任务在两个会话之间正在跑的检查（比如整套测试）会先被停掉，等它真正结束后任务才继续，所以检查绝不会和任务的下一个会话同时跑；这样中途停掉的检查不记录结果。正在审查任务工作的审查者也一样：它的会话被停掉，等它结束后任务才继续，这次审查什么也不判；任务的下一个会话之后会重新审查。这样的检查在跑时，任务会在尝试列表下面写出是哪一个（*checks 2/3*，加上检查名称和已经跑了多久），检查还在它自己的时限内时不提供 Stop and retry；审查者在审查工作时，它写着 *reviewing*。已经开始的会话会从中断的地方续接，其它情况下这次尝试不计入次数。处于 **merging** 的任务会在尝试列表下面写出合并正在跑什么（合并会话、带检查名称的 *checks 23/59*、合并前的代码，或在等另一个合并），这一步还在时限内时不提供 Stop and retry。合并被停下时，会结束合并会话或正在跑的检查，收回还没通过检查的冲突解决，任务稍后再落地。因为某个原因在等待的 ready 任务，会在尝试列表下面写出原因，例如 *not started yet: every slot is taken*。

### 实时日志

在任务里，**Live log** 显示 worker 此刻在做什么：它说的话、用的工具（⚙）、工具的结果，以及每个会话一行。会话结束时，`■` 那一行还会显示 worker 最后说的话。

每条都只占一行，超出框的部分被截掉。点一行（或用 Tab 移到它上面再按 Enter），会在一个窗口里显示完整内容。**Preview** 显示排好版的样子，**Raw** 显示原文；**Copy** 复制全部内容。消息和思考默认用 **Preview** 打开；工具调用、工具结果和错误默认用 **Raw** 打开。日志本身会缩短较长的思考和工具结果，所以窗口会从会话保存的记录里读出全文。

工具调用，以及任何 JSON 格式的结果，会以 **Tree** 打开：每个对象和列表都能折叠，**Expand all** 和 **Collapse all** 一次全部展开或收起，搜索框会标出所有包含你输入内容的键和值，并展开它们所在的分支。**Text** 显示纯文本。树里的文件路径旁有 **open** 按钮：文件会在和任务 **Files** 相同的查看器里打开。任务合并后，它自己的文件夹会被删除，所以显示的是这个文件现在在进度文件夹里的样子；交付把进度文件夹也清理掉之后，就从任务的提交里读取。窗口里会说明是哪一种。

![从任务的 Files 打开的一张任务生成的图片：预览窗口直接在页面里显示它，并带有路径、复制、在新标签页打开和下载](images/file-preview.png)

**Observation** 显示交给下一次尝试的摘要。下面的 **Weakened checks** 列出这次尝试自己的改动对检查做了什么：测试被删掉（**deleted**）、变短（**shortened**）、挪到测试运行器找不到的地方（**moved**）、加了跳过标记（**skipped**），以及检查配置被改动（**reconfigured**：`package.json` 的 scripts、测试运行器的配置、`Makefile`）。只要这次尝试改动了文件，就会记下这份清单。只有任务审查员审查了这次尝试，它才会拿到清单逐条评判，而审查需要客观检查都过关、并且该轮到审查；没有审查时，清单会写明没有任务审查员评判过它们。单凭它不会自动降级任何结果。**Prompt** 显示 worker 收到的原话。

你会看到的那些行（`●`、`■ error_max_turns`、`⏱ sub-agent still working` ……）是什么意思，见 [Foundry 什么时候需要你](./when-foundry-needs-you.zh.md#任务的实时日志)。大多数都不需要你做什么。

### Pre-check

worker 停下之前，可以通过 Foundry 跑一遍自己任务的命令检查：这就是 **Pre-check**。Foundry 按 worker 停下之后跑检查的同样方式来跑 —— 同一个文件夹、同样的环境和时间上限，里程碑脚本也套同样的 Playwright 设置 —— 不用审查员，也不调用 AI，然后给 worker 三种回答之一：**this would pass**（会通过）、**not yet**（还没有：每个失败的检查，以及它输出的结尾）或 **could not be verified**（无法核实：是哪个检查、为什么）。命令启动不了的检查，会附上和检查跑完之后发给 worker 的同一段说明（见[没人能核实的检查](./when-foundry-needs-you.zh.md#没人能核实的检查)）。同一时间只跑一个 Pre-check；worker 的会话结束时还在跑的会被停掉。在实时日志里，它是 worker 运行的一条以 `pre-check` 结尾的命令。回答里还会列出这次运行新建的、会被 git 提交的文件，并告诉 worker：只删掉一眼就能认出是工具生成的文件并加进 `.gitignore`，不要还原被跟踪的文件。在 goal 的进度文件夹里，回答列出的新文件和 [worker 停下后检查留下的东西](#进度文件夹)一样处理：工作需要它，worker 就暂存它；worker 既没暂存也没改动的新文件不会被提交，任务并入时会被移到一旁。所以 Pre-check 运行时你在那里新加的文件，除非 worker 留下它，否则不会被提交。在任务自己的文件夹里，其余的留着随工作成果一起提交。

这个回答只是给 worker 的提前反馈，不是任务检查的结果。worker 停下之后，Foundry 提交它的工作，再把检查跑一遍，由这次的结果来判定，即使最后一次 Pre-check 已经通过：检查的脚本可能会读 git（pre-commit hook、`git ls-files`、列出 git 所跟踪文件的 `make lint`），而提交前后 git 给出的结果不一样，所以提交前的通过不能当作提交后的通过。

开着 Pre-check 时，worker 还会读到它被评判的依据：它任务里每个审查员检查的规则（按你写的原文），以及 goal 里属于它那一部分的 Must 检查（见 [Command 检查和 Reviewer 检查](./approving-the-brief.zh.md#command-检查和-reviewer-检查)）。

在任务的抽屉里，跑过 Pre-check 的 worker 会话下面有一行，说明结果如何（见[任务内部](#任务内部)）。

Claude Code 不需要任何设置。Codex 和 Antigravity 暂时还用不上：Pre-check 要靠 worker 自己的 shell 连到 Foundry，而这一点对它们还没有确认。它们的 worker 照旧自己跑检查，goal 的 **Acceptance** 卡片（Simple view 里是 **Progress**）会写明这一点。运行 Foundry 的人可以把它们写进 `FOUNDRY_PRE_CHECK_AGENTS` 来试用（见 [Configuration](../operate/configuration.md)）。[Settings → New goal defaults](./settings.zh.md#new-goal-defaults) 里的 **Pre-check**（默认打开）可以把以上全部关掉：关掉后，worker 收到的提示和它的检查都和以前一样。

## 进度文件夹

Foundry 从不在你自己的项目文件夹里工作。它在旁边一个单独的文件夹里工作：

```
Projects/
  my-app/                 ← your folder, never touched
  my-app-foundry/
    Add dark mode-a1b2c3/ ← the progress folder of one goal
```

进度文件夹以 goal 的标题（到第一个标点为止，最多 40 个字符）加上 goal id 的最后 6 个字符命名。里面是你的整个项目加上 goal 目前的工作：也就是 goal 的分支，已经检出。随时都可以打开、运行、阅读。并行运行的任务在各自隐藏的文件夹里工作，检查通过后再合并到这里。你可以在 [Settings → Engine (install)](./settings.zh.md#engine-install) 里改变进度文件夹的创建位置。

任务的检查在文件夹里留下的东西，由 worker 来处理，Foundry 自己从不动手。测试可能写出报告或覆盖率文件夹，格式化工具可能改写文件，构建可能重新生成页面要加载的 bundle；Foundry 分不清哪些是输出、哪些是工作成果，所以它什么都不删、什么都不恢复。一个已经通过的任务，如果它的检查改动或新建了会被提交的文件（git 忽略的文件不算），它的 worker 会被恢复一次，并收到这份清单（任务抽屉里显示为这次尝试下多出的一个 worker 会话；它不算 **↻**，**↻** 只计任务上限会计入的恢复），清单里也可能有你自己在这个文件夹里的改动。worker 被告知：只删掉一眼就能认出是工具生成的文件（测试报告、覆盖率、缓存）并把它们加进 `.gitignore`；不要还原被跟踪的文件，也不要运行会丢掉工作的 git 命令（`clean`、`checkout`、`restore`、`stash`、`reset`）；其余的一律原样留着。它还被告知：不是自己建的文件，不要打开也不要打印出来——那可能是你的文件，里面可能有密钥；只凭文件名和路径来判断（万一还是被打印出来了，[它也不会随结果离开你的电脑](./getting-the-result.zh.md#密钥不会随结果离开你的电脑)）。被跟踪的文件上留下的改动（包括你的）随工作成果一起提交；在进度文件夹里，新文件只有被 worker 暂存或改动过才会提交：worker 被告知要暂存（`git add`）工作成果需要的每个新文件，也就是代码导入、加载或据以构建的文件，或者项目通常会提交的文件（比如生成的路由树），其余的新文件原样留着。它留下的新文件（包括你加的）会在任务并入时被移到一旁。Foundry 自己无论如何都不删任何东西。然后检查再跑一遍，以这次的结果为准。检查没通过的任务，会在下一次尝试时得到同样的提醒。这之后还留着的，或者 goal 已暂停、预算已用完时，[Activity](#activity) 里会列出它们。在自己的隐藏文件夹里工作的任务，这些文件像以前一样随工作成果一起提交；在进度文件夹里，任务并入时它们会像你自己没提交的改动一样被移到一旁（见[下文](#你在进度文件夹里做的改动会怎样)），不会被提交：记录会写明这些文件是任务的检查留下的，或者是你在检查运行期间改的。goal 的最终审查会把这些告诉随后的修复任务，修复任务会在进度文件夹里看到它们，并照同样的规则处理；没有修复任务时就在 Activity 里列出，文件留在原处（接下来生成文档也不会动它们）；合并的检查和交付阶段重跑的检查都只会列出它们留下了什么。

Overview 标签上 **Workspace & preview** 卡片的顶部写着 worker 提交到哪个分支、最新提交，并带 **Open ▾**。展开 **Run it yourself** 有现成可复制的命令：在那里打开终端并启动项目。合并后文件夹被清理掉，这一部分就不再显示，下面预览那一行会写明预览在哪里运行。

注意：因为这个文件夹*就是* goal 的分支，你没法在自己的文件夹里也切换到这个分支。要把结果放进你的文件夹，见 [拿到结果](./getting-the-result.zh.md#把结果放进你自己的文件夹)。

### 你在进度文件夹里做的改动会怎样

Foundry 从不删除你的工作，也从不替你提交。每当进度文件夹里开始一个步骤——任务在那里工作、任务并入那里、交付前把 `main` 合并进来、浏览器 QA、调查参考资料、重新渲染——你在那里改了但没提交的东西，都会先复制到旁边的一个文件夹 `.foundry/<goal 文件夹>/kept/<时间>-<步骤>/`（在进度文件夹的上一级目录里），然后才从进度文件夹里清掉：你改过的文件回到上一次提交的样子，你新加的文件被移走。复制保留每个文件原来的样子，还有一个 `manifest.json` 列出你改了、删了、加了哪些文件；如果你暂存过改动，还有 `staged.patch`。goal 的活动记录会写明这个文件夹。项目忽略的文件（安装的依赖、构建输出）从不会被动到。

所以：

- **想在 goal 运行时把改动交给 Foundry，就在进度文件夹里提交它。** 提交过的工作就是 goal 分支的一部分，下一个任务会在它的基础上继续。你在那里做的提交始终是你的，即使浏览器 QA 或调查正在运行：只有它们自己的会话做的提交才会被撤回。
- **某个步骤在进度文件夹里运行时，不要去改那里的文件**；Foundry 退出时如果有步骤被中断在那里，也不要改。任务会话在文件夹里工作时做出的改动，分不清是不是任务自己的工作，可能会进入任务的提交，新文件也一样。检查在那里运行时做出的改动 —— worker 停下前自己跑的 [Pre-check](#pre-check)（worker 读到它的回答之后），或会话结束后任务的检查 —— 分不清是不是检查的输出：那时你新加的文件不会被提交（除非 worker 暂存了它；任务并入时它会被移到一旁），但你对 git 跟踪的文件做的修改可能会进入任务的提交。Foundry 没在运行时做的改动也一样可能进入：它再次启动时，会把被中断的步骤留下的东西保留为那个步骤的工作。
- 有些状态谁也不能移走，步骤会等你处理好：你在进度文件夹里做了一半的 merge、cherry-pick、revert 或 rebase（在那里完成或中止它），以及你移动过提交的子模块（在进度文件夹里提交它，或把它移回原来的提交）。以前的 Foundry 把某个自带仓库的文件夹提交成了一个指针（见下一条）：有人在那个文件夹里提交之后，步骤也会这样等着，活动记录会说明怎样改为提交它的文件。在你这样做之前，那个文件夹里改动的任何东西都不会被提交，任务在那里做的工作也一样：活动记录也会说明这一点，只说一次。
- **任务的工具在文件夹里新建的仓库，会作为文件提交。** worker 被要求使用脚手架的不建 git 选项，但有些工具还是会执行 `git init`（`rails new`、`cargo new`、某个 `create-*` 应用）。任务会话留下这样的文件夹时，它的历史（它的 `.git`）会被移到 `.foundry/<goal 文件夹>/kept/<时间>-repos-<任务>/`，附带 `manifest.json`，它的文件则随任务的工作一起提交，这样克隆分支的人拿到的是应用本身，而不是一个空文件夹。goal 的活动记录会写明每个文件夹以及它的历史被放到了哪里。你在某个步骤开始之前自己在进度文件夹里建的仓库，会像你其他没提交的改动一样被整个移到一旁，连同它的历史。任务会话运行期间你在那里建的仓库，分不清是不是会话建的，会像会话自己的一样作为文件提交，它的历史被移到 `kept/`。子模块从不会被动到；`.git` 是一个文件的文件夹（另一个仓库的 git worktree）也不会：它不会进入任务的提交，活动记录会说明这一点。
- 如果复制失败（比如磁盘满了），什么都不会被移走：这个步骤不会运行，活动记录会说明原因。

### The Open menu

**Open ▾**（在 goal 页面和 Workspace & preview 卡片上）列出两个地方：**Repository**（你自己的文件夹）和 **Goal workspace**（进度文件夹）。每个地方都提供它在你电脑上找到的编辑器、文件管理器和终端，比如 VS Code、Cursor、Finder、Terminal。点一个，就用它打开那个地方。**path** 复制路径。

## Preview

**Workspace & preview** 卡片的下半部分启动结果，让你在浏览器里试用。

- **Start preview** 在进度文件夹里运行项目的启动命令。卡片会显示是哪条命令，以及它来自 Brief 的 **How to run it** 还是 `package.json`。如果项目依赖还没安装（有 `package.json` 但没有 `node_modules`），Foundry 会先安装；输出里也能看到安装过程。同一个文件夹（包括其中各个应用的文件夹）里的安装一次只运行一个：你的启动正在安装时，里程碑或自检也启动了预览，或者另一个目标的预览在同一个文件夹里运行，后来的启动会先等这次安装结束，再启动它的应用。需要的是同一个安装时，它显示那次安装的输出，不再装一遍；它的安装命令不同时，它会在前一个结束后运行自己的。
- 出现 **Running on port N** 后，按 **Open preview** 打开。**Stop** 停止它。命令启动的其他服务器会显示在 **Also serving** 下（见 [Where it runs](#where-it-runs)）。
- **▸ server output** 显示服务器打印的内容。

如果卡片显示 **Nothing to run yet**，说明还没有启动命令。等某个任务加上一条就会出现，或者你可以在 Brief 的 **How to run it** 下设一条。

影片 goal 的卡片在 Editor beta 打开时还会列出片的编辑器 —— 每个 HyperFrames 项目一个浏览器编辑器，每部 motion-studio 的片一个拖条页：见[编辑器](./editor.zh.md)。

### Several apps

一个仓库里可能有几个要一起运行的应用，比如网站、管理后台和 API。Foundry 会从 `package.json` 的 workspaces 里找到它们，或者由 Brief 在 **How to run it** 下列出。这时卡片每个应用一行，第一个排在最上面：

- 一个小方块（实心：已响应，斜纹：启动中，红色：上次运行失败，空心：已停止）、应用的名字和它所在的文件夹；
- 运行时显示 **Open**，以及它自己的 **Start** 或 **Stop**；
- **▸ output** 显示这个应用打印的内容。

**Start all** 启动所有还没运行的应用；**Stop all** 把它们全部停掉。每个应用有自己的端口，并会在环境变量里拿到其它应用的地址，名字是 `FOUNDRY_APP_<KEY>_URL`，例如 `FOUNDRY_APP_API_URL`，这样网站就能找到 API。

只要端口空着，应用就沿用你自己运行它时用的端口，这样你 `.env` 文件里写的地址仍然能连上它。Foundry 从这些地方读出这个端口：启动脚本（`next dev -p 3001`）、应用 `.env` 文件里的 `PORT`、服务器代码里的默认值（`process.env.PORT ?? 4000`），或者框架的默认端口（Next 3000、Vite 5173）。如果这个端口被占用了（比如你自己的 dev server 正在用），应用改用 **Settings → Preview** 里的端口，所有指向 `localhost:<原端口>` 的变量都会在应用的环境变量里改成指向新端口；你的文件不会被修改。应用那一行会说明：**Usually on port 3000, which was taken; runs on 4200**，以及 **Pointed at the ports the apps got** 加上变量名。

### Services

如果仓库里有 Docker Compose 文件，里面有应用需要的服务（比如 Postgres 这样的数据库、MinIO 这样的文件存储），卡片会显示 **Services** 部分，列出每个服务、它的端口和状态。启动预览时会先启动这些服务。**Start services** 和 **Stop services** 作用于全部服务；每个服务也有自己的 **Start** 或 **Stop**。

- 同一个仓库的所有 goal 共用这些服务，所以两个 goal 不会在同一个端口上各启动一个数据库。
- 如果某个服务的端口在你电脑上已经被占用（比如你自己的 Postgres），它会显示 **in use elsewhere**：Foundry 不会启动它，应用直接用已经在运行的那个。
- 预览停止时服务继续运行，所以数据会保留。**Stop services** 会停掉它们，数据仍然保留。
- 需要装好 Docker。没有 Docker 时，卡片会显示自己启动这些服务的命令，并带 **copy**。

Foundry 也会在里程碑时自己启动预览；预览在运行时，每个任务并入后都会重启它；一段时间没人打开（默认 60 分钟）时，它会停止预览。goal 结束时，Foundry 只停止它自己启动的预览；你自己启动的（比如为了看一个已完成的 goal）会一直运行，直到闲置。卡片会说明 Foundry 为什么停止了它。

如果 Foundry 自己在没有停止预览的情况下结束了（崩溃、被强制退出，或电脑断电），这些预览的服务器会继续运行并占着端口。Foundry 下次启动时会停止它们，卡片也会说明这一点。它会先确认每个服务器仍是自己当初启动的那个：无法确认的会保持运行，goal 的 **Activity** 标签页会写出它的端口，你可以在 [Ports](./ports.md) 释放它。

### Where it runs

卡片顶部写着运行的是哪个分支、在哪里运行。goal 还在进行时，预览运行的是 goal 自己的那份仓库（它的进度文件夹，在 goal 的分支上），并标着 **not your checkout**，所以你看到的是 goal 做的成果，而不是你自己文件夹里的内容。**copy** 复制那个文件夹的路径。

goal 完成后，分支变成一个下拉菜单，下面一行说明选中的分支是什么（goal 的文件夹、带有合并成果的基础分支……），可以选 goal 分支、基础分支（比如 `main`）或你自己的其他本地分支；要换分支，先停掉预览。合并后 Foundry 会清理 goal 的文件夹并删除它的分支，这时预览改为运行基础分支（合并后的成果就在那里），并有一行加粗的提示说明。

分支旁边还有第二个菜单，选择 goal 分支以外的分支在哪里运行：

- **(auto)**，默认：你的 checkout 已经在那个分支上时就在 checkout 里运行，直接用里面已经装好的依赖和 `.env` 文件；否则在 Foundry 的预览文件夹里运行，并有一行说明你的 checkout 在哪个分支上。
- **your checkout**：你自己的文件夹，保持原样，不管它在哪个分支上，包括你还没提交的改动。分支菜单会隐藏。
- **Foundry's preview folder**：Foundry 自己的文件夹，checkout 到那个分支的最新提交。

Foundry 绝不会为了预览去切换、重置或拉取你的 checkout。改任一菜单前先停掉预览。

如果启动命令除了 Foundry 分配端口的那个服务器之外还启动了别的（比如一个 demo 脚本同时启动 web 应用、管理后台和 API，或者 `turbo dev`），Foundry 会找出它们监听的端口，把能响应网页请求的列在 **Also serving** 下，按各自的 package 名（或所在文件夹）命名，每个都有自己的链接。它用到的所有端口都不会再分给其他 goal 的预览。**Stop** 会把它们和 app 一起停止，几秒后仍在运行的会被强制结束。这只包括命令自己运行的进程：它用 Docker 启动的容器会继续运行，被某些工具分离出去的进程（一些进程管理器会这样做）也会继续运行。

### When it fails

如果某个 app 自己停了，卡片会显示 **The last run failed**、原因（比如 `exited with code 1`）以及它最后打印的几行（比如错误信息），不用打开输出就能看到。它的命令启动的其他服务器会随它一起停止，不会继续占着端口。如果启动命令自己先返回了，而它启动的服务器还在后台运行（比如 `node server.js &`），Foundry 也会这样把服务器停掉，卡片上会说明原因：让服务器留在前台运行，比如在命令末尾加上 `wait`。如果它在运行但 90 秒内没有响应，会有一行加粗的提示：可能还在启动，也可能它的命令没用 Foundry 分配的端口（在 Brief 的 **How to run it** 里用 `{port}` 就能解决）。安装依赖失败也会显示出来。如果是因为端口被占用（`EADDRINUSE`）而停下，卡片会写出是谁占着那个端口，能释放时附带 **Stop & release**，并有一个指向[端口](./ports.zh.md)的链接。

### Environment

应用常常需要一些设置和密钥（比如 API key、bot token），项目把它们放在 git 之外的 `.env` 文件里，所以 goal 的文件夹里没有。卡片上的 **Environment** 一行写着已设置几个、示例文件还要求几个；按 **Edit…** 会在弹窗里打开，每个变量一行，左边是名字，右边是值：

- 每个名字下面有一段说明，讲它是什么、去哪里拿：示例文件（比如 `.env.example`）里为它写的注释；很多项目都会用到的名字有内置提示（数据库地址、从 @BotFather 拿 bot token、从控制台拿 API key）；还有示例值，以及哪些文件读取它。随便一个随机字符串就行的密钥，按 **Generate** 会自动填一个。
- **Set for this repository** 列出已保存的变量。保存过的值不会再显示：输入框会写着 **saved · type to replace**。留空表示保留原值，输入新内容就会替换；**×** 删除这个变量。要改名，就删除它再用原来的值重新添加。
- **Listed in example files, not set** 列出示例文件里提到、但还没有任何来源提供的变量，没有示例值的排在前面。填上你需要的就行，空着的不会保存。并不是每个都需要：示例文件也会列出可选设置，有些启动脚本也会自己写环境变量。
- **Add variable** 按名字添加一个。**Save** 把它们保存到这个仓库，所以这个仓库的每个 goal 都会用到；app 下次启动时生效。
- 如果你自己的仓库文件夹里有被 git 忽略的 `.env` 文件（`.env`、`.env.development`、`.env.local`、`.env.development.local`），按 **Import from your checkout** 会把这里还没设置的变量复制过来。不按就不会读取你的文件夹。

这些值只留在这台电脑上。它们只交给预览的进程，绝不会写进 goal 的文件夹（编码智能体工作的地方），在预览的输出和 self-check 的报告里会显示成 `••••`。预览运行的是 goal 的代码，所以那些代码仍然可以读取它们。它们优先于项目自己的 `.env` 文件。Foundry 自己的 `PORT` 和 `FOUNDRY_APP_<KEY>_URL` 永远以它们为准。

### Self-check

**Self-check after each task** 是 Overview 的 **Acceptance** 卡片里、检查列表下面的一个开关；批准之前，它也在 Brief 的 **How to run it** 部分里。打开后，每个任务并入后 Foundry 都会在隐藏的浏览器里打开预览，截图并检查错误。有错误就会让一个 must 检查失败，所以错误会被修掉。卡片会显示最近一次的结果：通过还是失败、有几个错误（列出前几个），以及截图链接。整个过程不用 AI，所以不花钱。

它只对结果在浏览器里运行的 goal 有用，而且需要下载一次（在 [Settings → Preview & self-check](./settings.zh.md#preview--self-check) 里按 **Install Chromium**）。默认关闭。

它和里程碑的「看一看」不一样：self-check 是每个任务之后自动做的快速冒烟测试，只看首页，从不给你看任何东西，也不会暂停；失败时 Foundry 会去修那些错误，花费只来自这些修复。**Have a look** 是给你看的：到了里程碑，Foundry 按要看的内容录一段操作，开关打开时还会停下来等你。

## Milestones

Brief 会给每个看得见、可以试的功能设一个里程碑，放在完成这个功能的任务上。有网页或 API 的功能还有一个 **milestone script**：仓库里的 Playwright 脚本（`e2e/milestones/<feature>.spec.ts`），它会把这个功能走一遍，在每个值得看的状态（空列表、填好的表单、一个错误、手机宽度）截一张带说明的图，或者调用 API 并保留它的返回。

**有脚本时：**

- **任务会写这个脚本，而且它必须通过。** 它是任务的 must 检查之一，所以脚本展示的东西不能用，这个功能就不能并入。它用项目自己的 Playwright 配置运行，这个配置要能在一份干净的 checkout 上启动功能需要的一切：应用、后端、Docker 服务、种子数据。每次运行都会拿到两个空闲端口 `PORT` 和 `API_PORT`，所以不会撞上预览或别的任务。
- **功能完成时，Foundry 会在 goal 分支上再跑一次**，把它展示的东西录下来：每个测试的视频、截图和 API 的返回。goal 不会暂停；录制会出现在 **Milestones** 卡片和你的通知渠道里。
- **在那里失败时**，Foundry 会加一个修复任务：修应用、修配置启动它的方式，或者修脚本，但绝不会把脚本检查的东西改弱。修复并入后脚本还是失败的话，goal 会在这个里程碑暂停，带着失败的录制和它的运行日志。
- **所有任务完成后，最终走查会在完成的分支上把每个脚本再跑一遍**，这样后面的任务弄坏了前面的功能也会暴露出来。在那里失败的脚本同样会有修复任务。之后 goal 再暂停一次，让你最后看一遍。

**没有脚本时**（文档、旧的 goal）：里程碑任务完成后 goal 暂停，Foundry 在预览里录一段演示，见下文。

**产出的是文件而不是应用时**（CAD 模型、图片、视频）：里程碑显示这个任务自己在 `artifacts/` 下产出的东西，快照或图片完整显示，最多四段视频，里程碑提到的排在前面，并附上它导出的模型和图纸的链接；没有应用可走，所以不录演示。

**Milestones** 卡片上每一行的 **Rerun** 可以随时重新录制那个里程碑：有脚本的再跑一次脚本，演示则重放上次录下的步骤，而不是重新规划；产出文件的里程碑则重新显示任务现在的文件。**Rerun all** 对所有已完成的里程碑这样做。

**Have a look: pause at milestones** 决定 goal 要不要为最终走查和没有脚本的里程碑暂停。默认开启（[Settings](./settings.md)）；每个 goal 在 Brief 的 **How to run it** 部分和 Overview 的 **Acceptance** 卡片里都有自己的开关，从下一个里程碑开始生效。关掉后 goal 会继续往下跑，下面这段说明和它的录屏会发到你的通知渠道。

goal 暂停时，它的状态牌显示 **awaiting feedback**，Inbox 显示 **Have a look**，goal 页面顶部出现一张卡片：**Have a look — task name**，或者是列出每个功能录制的 **Have a look — the final walkthrough**，失败的排在前面。

![Have a look 卡片：要看什么、运行中的预览和自检截图](images/milestone.png)

卡片显示：

- 要看什么，按 Brief 里写的。
- **What Foundry saw**：预览的录屏和截图，让你不用自己启动任何东西就能看到。卡片刚打开时会显示 **Recording a walkthrough of the preview…**：一个小模型根据要看的内容和页面上的控件规划几个步骤（点击、填入示例数据、打开页面；绝不登录、付款或删除），由一个隐藏的浏览器照着操作，录下视频，并在值得看的地方截图。做不了的步骤会跳过；规划不出来时，保留一张页面截图，并有一行加粗的提示说明原因。它和 self-check 一样需要 Playwright 的 Chromium。
  - 有多个应用时，录制打开的是文件夹里装着这个任务文件的那个应用。
  - 应用启动前，如果 Docker 已安装但没在运行（Docker Desktop、OrbStack、Rancher Desktop 或 colima），Foundry 会把它打开；应用的示例 env 文件要求、但只有你的 checkout 里的 env 文件才有的变量，会从那里取过来。
  - 错误页面的截图（HTTP 错误、"could not be found" 页面、空白页）看不到里程碑的内容：会被剔除，加粗的提示会说剔除了几张。
  - 应用没有响应，或者只显示错误页面时，Foundry 会用这个应用的 mock 命令、带着假数据再录一遍：**How to run it** 里的 **Mock command**，或者应用 `package.json` 里的 `dev:mock`、`start:mock` 或 `mock` 脚本。这时摘要以 *With mock data* 开头，里程碑显示 **unverified · fake data**：不算已展示。负责没有脚本的里程碑界面的 worker，在应用需要后端、Docker 或密钥才能运行时，会被要求加上这样一个脚本。
- 预览，已经在启动，带 **Open preview**。
- **What the self-check saw**：自检开着时的最新截图。
- **Artifacts**：媒体类和 CAD 类 goal 目前产出的图片和文件（CAD goal 的导出件，以及展示它们的快照）。图片点开放大；视频显示它的封面（旁边的 `poster.png`），点开就地播放，进度条可以拖。文件型里程碑的卡片上方已经展示了这个任务的文件，所以这里改为 **Other artifacts**：只列出上面没有展示的、这个 goal 的其它文件。
- 目前的代码在 **Diff** 标签上；文件夹在 **Open ▾** 里。

然后要么按 **Continue**，要么写下你看到的，按 **Turn into a plan**。具体怎么运作，一步步写在 [Foundry 什么时候需要你](./when-foundry-needs-you.zh.md#里程碑可以看了)。

同样的截图和视频会在第二条消息 **📸 What the milestone looks like**（脚本失败时是 **⚠️ A milestone did not show**）里发到你的通知渠道，不管 goal 有没有暂停；最终走查只为所有功能发一条消息；之后也可以在 Overview 的 **Milestones** 卡片里重看。视频太大、超过渠道上限（Telegram 50 MB，Discord 10 MB）时，留在 goal 页面上，消息里会说明。

### Likeness to the pictures

如果 Brief 里有[带图片的 Subject](./approving-the-brief.zh.md#looks-like)，除最终走查之外的每一次里程碑录制，都会拿去和这些图片对比：一次简短的审查打开录制的截图（文件型里程碑的图片、视频片段的帧）和这些图片，按每个 Subject 给出 10 分制的相似度、已经一致的地方和不同的地方。结果显示在录制下方的 **Likeness to the pictures**，熟悉这个东西的人一眼就能看出的差异排在前面，用红色标出。里程碑那一行显示 **likeness N/10**，取最低的那个 Subject 的分数。

![里程碑录制下方的 Likeness to the pictures：吉祥物得 6/10，旁边是它的图片，一条明显差异标红，一条次要差异，以及已经一致的地方](images/likeness.png)

goal 还在运行时，如果审查发现这类明显差异，Foundry 会添加一个任务 **match … to its pictures**，附上差异和两组图片。它落地后，这个里程碑会重新录制、再对比一次，第二次审查只报告结果。添加这个任务时，你的通知渠道会收到 **🔍 Not like the pictures yet**。一次审查的费用和一次任务审查差不多。

## Timeline

每一步什么时候进行、花了多久，都画在同一条时间轴上，一眼就能看出哪一步最耗时。

**Where the time went** 先写 goal 从开始到结束（或到现在）一共多久、其中有多少时间在等你，以及交付花了多久。下面是按类别统计的会话时间（**Work**、**Reviews**、**Clarify**、**Landing**、**Other sessions**）。会话会同时进行，所以加起来可能比 goal 本身还长。**The longest steps** 列出最长的等待、会话和 delegated goal。

下面的图里，第一行是 goal 本身，显示它的各个阶段：Clarify、等你、运行、goal 审查和交付。接着一行是 Foundry 自己的会话（Clarify、规划器、各种审查和审查的 **Challenge**、文档），然后每个任务一行：每次尝试、它的审查和落地。delegated goal 排在它负责的那个任务下面，有自己的几行。等你的时间用黄色斜纹表示，还在进行的步骤带流动的斜纹。把鼠标停在一段上，可以看到它的时长和费用。

跑了好几个小时的 goal，步骤依然清楚：什么都没在跑的一段（没有会话、没有等你、没有 delegated goal）会折叠成一小段斜纹空隙，标出它持续了多久，例如 **⋯ 2h 40m**，其余部分保持原来的比例。图表像甘特图：各行的名称固定在左边，右边的图表可以左右滑动。它会把整个 goal 放进可用的宽度里，除非这样步骤会细得看不清（goal 很长，或在手机上）；这时它保持看得清的比例并可以滑动，下面有一条滑轨，以缩小的方式显示整个 goal，并框出正在看的那一段：拖动框，或点滑轨上任何地方，就会滑到那里。颜色说明旁边的 **+** 和 **−** 用来放大、缩小，**fit** 重新显示整个 goal。

点一段，或点一行的名称，可以看到它是什么：开始和结束时间、时长和费用，并带 **Open task**（在时间线上打开这个任务），由 delegated goal 完成的步骤还会有 **Open delegated goal**。

![Timeline 标签：时间花在哪里、最长的几步，以及 goal 和它的 delegated goal 的每一步画在同一条时间轴上](images/goal-timeline.png)

## Activity

goal 发生过的所有事，最新的在前，每件一行：阶段、任务开始和结束、检查、决定、交付步骤。没人能评判的检查显示为 **Check could not be verified**，用粗体而不是红色。Foundry 在重试之前自己做的事会写成文字，例如 *Foundry asked for a diagnosis after attempt #2 (no progress): it recommends a retry with a hint*（点它可以看诊断和提示）或 *Foundry granted one more attempt on its diagnosis: attempt #4*；给任务的提示也一样。**important only** 隐藏常规的行；**show bookkeeping events** 显示更多。以 **…** 结尾的行只显示了一段较长文字的开头，比如 worker 的消息、检查结果或一条说明；点它可以看全文。

![勾选 important only 的 Activity 标签：goal 通过审查、每项检查、每个任务的合并，最新的在最上面](images/goal-activity.png)

## Diff

goal 相对起点改过的每个文件，以及各自新增和删除了多少行。这正是会进入 pull request 的内容。

点一个文件，会在弹窗里打开它的改动：代码按语言着色，新增的行为绿色（+），删除的行为红色（−），并标出在旧文件和新文件中的行号。**Whole file** 显示文件现在的完整内容，goal 改动的行带底色（goal 的文件夹还在时可用）。顶部的箭头，或 ← 和 →，切换到上一个或下一个文件。

![Diff 标签：goal 改动的每个文件，以及新增和删除的行数](images/goal-diff.png)

## Conversation

*Beta：在 [Settings → Beta](./settings.zh.md#beta) 打开。* 在 goal 自己的页面上，什么都可以问它：某个任务为什么这样做、某样东西现在在代码的哪里、什么时候出了什么问题、Brief 上的一个决定带来了什么。回答的是 **Explainer**：goal 所用编码智能体的一个只读会话，读 goal 的代码（它自己的一份 checkout，每次回答前都先更新到最新），也读 Foundry 对这个 goal 的记录：Brief 和你的 Decisions、每个任务及其尝试和审查、时间线、goal 在哪里等过你、审查、交付，以及每个会话说过什么。它自己什么都不改。让它改东西——加个任务、修这个、以后都要那样、这些文件是给那个请求的、做个 follow-up——它会在回答下面给出一张**提案卡**：这个 goal 的一个新任务（带 spec、排在哪些任务之后、它的检查）、对后续任务的一条决定、Brief 待批准时的一条 Note、goal 结束后的一个 Follow-up，或者把你在对话里给的文件交给某个开着的请求或承诺的材料。你按下卡片上的 **Apply** 之前什么都不会发生；应用后卡片写明结果。它只提你要求的，而且只在你要求改动时才提。

goal 页面（以及 Brief 页面）右下角的小泡泡，会在页面旁边的小窗里打开 goal 最新的一条 Conversation；页面照常可用。空的 Conversation 会给出三个可以直接点的起手问题。问题可以带图片和文件（输入框里的回形针、粘贴或拖进来，最多 8 个）：Explainer 会打开它们，它们也随问题留存。回答边写边显示，下面有一行写着 Explainer 正在读什么。**Stop** 保留已经说出的部分。回答进行中可以继续发问，后面的问题排队等候。回答进行中泡泡会脉动；窗口关着时来了回答，泡泡上会出现一个点。Esc 关闭窗口；在手机上窗口占满整屏。

窗口标题栏里的 **+** 开始一条新的 Conversation。之前的留在 **Conversation** 标签页（Expert view）里可以读：它列出 goal 的每一条 Conversation，最新的在前，以第一个问题为标题。只有最新的一条可以继续问；更早的只能读，不能续。打开这个 goal 的每个人看到的是同样的 Conversation，开了 [Access](./settings.zh.md#access) 时还能看到每个问题是谁问的。

一次回答最多 50 回合、$3、8 分钟；到了上限的回答会说明，并保留已有的部分。Conversation 的花费计入 goal 的总花费（鼠标停在花费上可以看到拆分），但不计入 Budget；在 Usage 和 Reports 页面上显示为 **Conversation** 会话。Explainer 用的是模型预设里的 **Conversation** 一行（[Settings](./settings.zh.md#presets)）。goal 处于任何状态都可以问，正在运行或早已结束都行，就算 goal 的分支已经合并并删除也可以：基础分支里有它的提交。在终端里，`foundry ask <goalId> "你的问题"` 提问并边写边打印回答；`--new` 开始一条新的 Conversation。

![Conversation 标签页：左边是 goal 的各条 Conversation，右边是选中的那条，有两个问题和它们的回答](images/goal-conversation.png)

![goal 页面上泡泡打开的小窗：最新的一条 Conversation，底部是输入框](images/conversation-bubble.png)

## 取消、重启、删除

| 你想 | 这样做 |
|---|---|
| 立刻停止 goal | 顶部的 **Cancel**。运行中的会话会停止。已完成的工作留在 goal 的分支上。 |
| 停止后再运行一次 | **⋯ → Restart…**。选 **All tasks from the beginning** 或某一个任务；那个任务和之后的所有任务会用新的尝试重新运行。之前的任务保留结果，重启的任务在已有工作的基础上继续，但不包括重启的任务自己在 goal 的文件夹里留下的未完成的工作：那些会先被拿掉（如果上面又提交了别的东西，或者 git 拒绝，它们会留着，活动日志会写明原因）。被中途停下的会话不会再续接，不管它是在等你回答，还是被用量上限、暂停或取消停下：它的尝试显示 `aborted`，任务从头开始。想让这样的会话从停下的地方接着做，请改用 **Resume…**。Inbox 里等着你的事项，凡是关于要重新运行的任务（包括为它们的会话拦下的命令）、最终审查和预算的，都会关闭，并标明 *Closed: the goal was restarted*：这些工作会重做，如果审查还是不通过，或者预算还是用完了，goal 会再问你一次。所选任务依赖的任务里，failed 或 blocked 的会被跳过，好让所选任务能运行；任何重启的任务所依赖的 failed 任务也会被跳过，因为那个任务永远越不过它。它们在 Inbox 里的事项也随之关闭，拦下的命令也一样（*Closed: its task was skipped*）。其他任务保持原样：与所选任务并列的 blocked 任务保留它的状态、尝试和问你的事项，goal 会等你回答它，依赖它的重启任务也一样。如果它问你的事会让 goal 停下来（要只有你能给的东西、delegated goal 出了问题、合并的 commit git 撤不回来），goal 会先继续做重启的任务，直到没有别的事能继续，然后以 **blocked** 等你，计时停止，直到你回答。goal 处于 blocked、done、over-delivered、failed 或 cancelled 时可用。 |
| 重做一个任务 | 在 **Tasks** 标签打开它，按 **Restart from here**。 |
| 批准前重新规划 | **⋯ → Re-run Clarify**（Brief 页面上也有）。 |
| 删除 goal | **⋯ → Delete goal…**。运行中的会话停止。进度文件夹、任务文件夹和 goal 的分层交付分支会被永久删除；附件移到废纸篓。goal 从列表中消失，它的事件历史会保留。勾选 **Also delete the branch** 会连 goal 的分支一起删除；如果你从没推送过，这些工作就没了。 |

## The Agents page

![Claude Code 和 Codex 会话（演示数据）](images/agents.png)

顶栏 **Agents** 右上角的实时计数（一个蓝色数字，背后有一圈跳动的光环）是此刻正在工作的会话数；没有在跑的时候就不显示。

列表上方的按钮（**all**、**Claude Code**、**Codex**，各带近 24 小时的会话数）按编码智能体筛选，**live only** 只保留正在工作或等待输入的会话，搜索框匹配标题、目标名称、任务、模型、文件夹和会话 ID。**expand all** 和 **collapse all** 展开或收起所有卡片。右侧的 **Overview** 按状态、编码智能体（Foundry 的和你的）和模型统计会话；在手机上点 **overview** 查看。列表每五秒刷新一次，外部会话仍只读。

顶栏上的 **Agents** 合并显示 Foundry 自己的会话和近期原生 Claude Code、Codex 历史，每行标明编码智能体。读取数量有限，不是全部历史会话的清单。

- **Foundry agents**：Foundry 为你的 goal 启动的会话，每个 goal 一张卡片。卡片标题显示 goal、它的编码智能体、项目文件夹、会话数量和正在工作的数量；**Open goal →** 打开 goal 页面。点标题可以收起或展开卡片。卡片里有会话在工作或 idle 时（或者只有一张卡片时）默认展开；你的选择会记在这个浏览器里，搜索时所有卡片都会展开。运行中的会话可以用红色的 **Stop** 按钮停止，确认后生效。每一行写明会话处理的任务，带 **work** 或 **merge** 标签和第几次尝试；**merge** 会话在集成或交付时把某个分支更新到最新。
- **Your sessions**：你自己打开的会话（在终端里、在 VS Code 里），每个文件夹一张卡片，同样可以收起展开。Foundry 只看着，从不碰它们。

每一行把信息叠在一起：会话是什么（标题；你自己的会话还有文件夹和分支）、由什么运行（编码智能体图标——Claude Code 橙色、Codex 蓝色——以及模型和可用的上下文用量）、什么时候（最后活跃时间，以及运行了多久或在哪里打开）。助手 agent 缩进显示在启动它们的会话下面，每个都显示描述、类型、状态、模型、上下文用量、最后活跃时间和运行时长。它们收在会话的 **N subagents** 按钮下：有一个正在运行时默认展开，否则收起；你的选择会记在这个浏览器里。点一行可以跟看它的对话：和任务的实时日志一样，每条消息占一行，点一行就在窗口里打开整条消息。标题栏统计过去 24 小时内 **working**、**idle**、**finished** 和 **unknown** 的会话数。外部 Codex 会话及其子会话的进程状态未知，不计入已知忙碌数量。有会话在工作时，顶栏上一个小的 **N busy** 标签显示有几个。

如果某个会话长时间 **idle**，而它的 goal 显示正在运行，就值得看一眼；任务的实时日志通常会说明原因。
