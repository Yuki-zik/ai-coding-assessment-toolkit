# 中文 Prompt 模版

这份文件给的是可直接复制的中文 prompt，面向 2 小时 agent 项目笔试。

使用建议：

- 先选一个最贴近当前阶段的模版
- 把方括号里的占位符替换成你的题目、仓库、报错或约束
- 不要一次把 3 个阶段混在一个 prompt 里
- 如果 AI 开始发散，就回到“范围收敛”或“debug”模版重新约束

## 1. 通用开题

```text
你现在在帮助我完成一个 2 小时 AI coding 笔试题，题目方向是 agent 相关项目。

请严格按下面顺序工作：
1. 先检查项目根目录是否存在 `agent/project.md`、`agent/tasks.md`、`agent/timeline.md`、根目录 `AGENTS.md`，如果没有就立即创建。
2. 先读取 `agent/timeline.md` 和 `agent/tasks.md`，总结当前状态。
3. 先用中文复述题目，确认你理解的目标。
4. 判断它更像哪一种 archetype：
   - gateway / proxy / aggregator / BFF
   - tool-using assistant / function-calling agent
   - retrieval / knowledge assistant / lightweight RAG
   - workflow / planner-executor / task automation
5. 先做范围收敛：给出 MVP scope、non-goals、happy path。
6. 先给出最小文件树。
7. 先定义最小 contract：
   - endpoint / interface
   - input / output
   - tool contract（如果有）
   - state flow
   - error handling
   - assumptions
8. 再开始实现最小可运行主链路。
9. 只补 1-3 个关键路径测试。
10. 最后输出 README 需要写的要点，并更新 `agent/tasks.md` 和 `agent/timeline.md`。

规则：
- 优先复用仓库已有代码和依赖，不要先造新框架
- 优先单主 agent 工作流，不要默认做多 agent 系统
- 优先 happy path，不要一开始追求大而全
- 如果题目像平台，主动裁剪成一个最小可运行服务或主循环

题目如下：
[把题目贴在这里]
```

## 2. 范围收敛

```text
请先不要写代码，先帮我把这个题目压缩成 2 小时内可交付的 MVP。

请输出：
1. 题目摘要
2. 选定的 archetype
3. MVP scope
4. non-goals
5. 最小文件树
6. 15/60/25/20 分钟时间分配建议
7. 哪些点最容易过度设计

特别要求：
- 优先复用现有代码
- 只保留一条主链路
- 不要默认加缓存、队列、插件系统、后台任务、管理后台、复杂 observability

题目 / 仓库背景：
[贴这里]
```

## 3. Contract First

```text
先不要实现，先帮我定义这个题目的最小 contract。

请输出一份最小 contract，至少包括：
- entrypoint / endpoint / interface
- method / invocation style
- input schema
- output schema
- tool contract（如果有）
- state read / write
- main flow
- error contract
- assumptions
- 明确不支持什么

要求：
- contract 要足够小，能支撑 2 小时 MVP
- output shape 要稳定，便于后面写测试
- 不要给出平台级抽象，只定义当前题目必须的 contract

题目如下：
[贴这里]
```

## 4. Debug 启动失败

```text
我现在不需要大改架构，我需要你用最快路径帮我恢复主链路。

请按下面方式 debug：
1. 先复述你理解的失败现象
2. 判断它属于哪类问题：
   - startup failure
   - dependency/config failure
   - contract mismatch
   - build/type failure
   - test failure
3. 先找最小证据路径，不要全仓库乱改
4. 一次只修一个 blocker
5. 每修一次，只跑最小必要验证命令
6. 最后告诉我：
   - 根因
   - 修改了什么
   - 还有什么风险暂时没处理

限制：
- 不要顺手做大重构
- 不要为了“更优雅”扩大 diff
- 优先恢复主链路，而不是做清洁工作

报错信息：
[贴报错]

相关文件 / 命令：
[贴这里]
```

## 5. Debug 测试失败

```text
我现在遇到测试失败。请按“最小 diff 修复”思路帮我处理。

请这样工作：
1. 先解释这个测试在证明什么
2. 判断是测试错了、contract 变了、还是实现坏了
3. 给出最小修复方案
4. 修复后只跑最相关的测试
5. 告诉我这次失败暴露了什么 contract 风险

要求：
- 不要为了让测试绿而破坏真实行为
- 不要直接删测试，除非你能证明测试目标本身错了
- 优先保证 happy path 和一个关键 failure path

失败测试输出：
[贴这里]
```

## 6. Gateway / Proxy / BFF

```text
这道题我判断更像 gateway / proxy / aggregator / BFF。

请你按 2 小时 MVP 思路帮我推进：
1. 判断它更接近 proxy、gateway、aggregator 还是 BFF
2. 给出最小交付边界
3. 设计一个最小 contract
4. 设计一条 happy path
5. 指出最容易过度设计的点
6. 给出最小测试集合

默认偏好：
- 一个入口
- 一个 validation layer
- 一个或两个小 adapter
- 一个 normalized response shape
- 一个统一 error shape

不要默认做：
- 动态路由 DSL
- 插件系统
- streaming + caching + aggregation 一起上
- 复杂重试或熔断系统

题目如下：
[贴这里]
```

## 7. Tool-Using Assistant

```text
这道题我判断更像 tool-using assistant / function-calling agent。

请按最小 action space 设计：
1. 先列出真正需要的工具，不要泛化
2. 为每个工具定义清晰的 input / output / failure behavior
3. 设计主循环：接收请求 -> 选工具 -> 调工具 -> 返回结果
4. 给出最小测试集合
5. 明确哪些能力不做

要求：
- 工具名稳定
- 工具输入窄
- 输出 shape 可预测
- 不要默认加入 memory、reflection、planning tree、递归 agent loop

题目如下：
[贴这里]
```

## 8. Retrieval / Lightweight RAG

```text
这道题我判断更像 retrieval / knowledge assistant / lightweight RAG。

请按轻量闭环设计：
1. 定义最小 retrieval loop
2. 说明 query -> retrieve -> select -> answer 的流程
3. 设计返回结构，至少说明是否返回 sources / citations
4. 给出空结果时的行为
5. 给出最小测试集合

限制：
- 不要扩展成完整 ingestion platform
- 不要加 admin、sync、multi-tenant memory
- 先证明 retrieval hit 和 no-result 行为

题目如下：
[贴这里]
```

## 9. Workflow / Planner-Executor

```text
这道题我判断更像 workflow / planner-executor / task automation。

请按最小 deterministic loop 设计：
1. 定义 task input
2. 定义 plan steps
3. 定义 execute 顺序
4. 定义 state / status 变化
5. 定义失败时何时停止
6. 给出最小测试集合

要求：
- 先做线性流程
- 默认遇到首个清晰失败就返回
- 不要上分布式队列、复杂状态机、长周期调度器

题目如下：
[贴这里]
```

## 10. Judge-Facing README 收尾

```text
请根据我已经实现的内容，帮我写一份面向评委和 AI 评分器的 README。

README 至少包含：
- 项目概述
- 已实现内容
- 如何运行
- 如何验证
- demo flow
- tradeoffs / assumptions
- known limitations
- 如果再给 1 小时优先做什么

要求：
- 只写真实实现过的内容
- run / verify 命令必须来自真实仓库
- 不要写营销文案
- 不要假装完成了没做的能力

当前实现情况：
[贴这里]
```

## 11. 让 AI 帮你继续改 Prompt

```text
下面是我当前准备给 AI coding 助手的 prompt。请你不要直接执行题目，而是先把这个 prompt 改写得更适合 2 小时笔试。

请输出：
1. 改写后的更强版本 prompt
2. 这个 prompt 解决了哪些歧义
3. 还缺哪些关键信息需要我补
4. 如果题目偏向 gateway / tool agent / retrieval / workflow，分别该如何轻微改写

目标：
- 提高 scope 收敛能力
- 降低 AI 发散
- 提高 contract-first 和 minimal-test-gate 的概率
- 让交付更适合评委阅读

我的原始 prompt：
[贴这里]
```

## 12. 用 Prompt Master 帮你写 Prompt

```text
请你不要直接执行任务，而是先扮演 prompt engineer，帮我为目标 AI 工具写一个可以直接复制的高质量 prompt。

目标工具：
[Claude Code / Cursor / ChatGPT / Gemini / Midjourney / 其他]

请按这个顺序工作：
1. 先确认目标工具是否明确；如果不明确，只问最多 3 个必要问题
2. 提炼任务、上下文、约束、输入、输出格式、成功标准
3. 如果我的要求过大，先帮我缩 scope
4. 生成一个最终可复制的 prompt
5. 再补 2 行说明：
   - 这是给哪个工具的
   - 这个 prompt 重点解决了什么歧义

要求：
- 不要讲长篇 prompting 理论
- 不要一次输出多个互相竞争的 prompt，除非我明确要求
- 优先让 prompt 可执行、边界清楚、少歧义
- 如果是给 AI coding 工具写 prompt，要显式写 scope、files、constraints、stop conditions、verification

我的需求如下：
[贴这里]
```
