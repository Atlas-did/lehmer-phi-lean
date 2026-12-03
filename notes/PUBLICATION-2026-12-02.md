# 首次公开发布状态

仓库：https://github.com/Atlas-did/lean-lehmer-notes （公开）。

源码分支：https://github.com/Atlas-did/lean-lehmer-notes/tree/publish-small-omega

已发布提交：`105faa8eff90887f74043a11c4f1032486acde9f`，共 22 个文件。
本地检出目录：`D:/MathResearch/repos/lean-lehmer-notes`。
本地已跟踪 `origin/publish-small-omega`，工作区干净。

## 已验证

- 发布包默认目标构建成功，44 条声明通过公理白名单检查，退出码 0。
- 核心结果：任意 k≥2，正整数 n 且 ω(n)≤5 时，kφ(n)≠n−1。
- 完整导出在 Lean 4.36.0 与 4.33.1 / 对应 Mathlib 下均编译和审计通过。
- GitHub 上的源码与本地发布包逐文件核对。

## 尚待完成

更新：用户随后提交表单，已核对 PR #1 创建成功且处于 open：
https://github.com/Atlas-did/lean-lehmer-notes/pull/1 。
以下表单等待记录是历史状态，不再是当前阻塞。

调用 GitHub MCP 创建 PR 工具后，工具仅显示了人工提交表单。
它明确返回“PR has NOT been created yet”，要求用户点击 Submit 后才会创建。
随后核对该 head 分支的 PR 列表仍为空。因此目前没有真实 PR 编号或链接，
不能把创建表单说成创建成功，也不应重复调用创建工具。

带 `.github/workflows/lean.yml` 的批量写入遭 GitHub 返回 403，普通源码推送成功。
CI 工作流保存在公开的 `docs/lean-ci.yml` 中作为模板，远程 CI 尚未启用。
若使用 fine-grained PAT，需要 Workflows 写入权限；经典 PAT 对应 workflow scope。
也可由具有权限的维护者通过 GitHub 页面把模板放入工作流路径。

主分支目前是发布入口说明，完整源码保留在审阅分支等待 PR。
没有向 Left to Solve 或其他上游提交解题 PR，也没有声称解决平台无界目标。

## 2026-12-03 更新

- PR #1（ω≤5 发布包）已合并进 main。
- PR #2（ω≥7 形式化 + 结构约束）已合并进 main。
- PR #3（A037225 反例约束）已创建：https://github.com/Atlas-did/lean-lehmer-notes/pull/3
  - `LehmerA037225.omega_ge_seven_of_dvd`：合数解 ω≥7
  - `LehmerA037225.h4_counterexample_constraints`：H4 反例必为无平方因子、奇、¬3∣、ω≥7
  - 仓库内构建 81 秒通过，AxiomAudit 无 sorryAx。

## Workflow 权限实测

fine-grained PAT 推 `.github/workflows/lean.yml` 被拒绝：
`refusing to allow a Personal Access Token to create or update workflow ... without workflow scope`。
需要在 PAT 上勾 Workflows: Read and write，或在网页手动添加文件。

## 2026-12-03 夜间续

- PR #3 增加了 2-adic 约束：`pow_two_dvd_pred`（2^(ω+1) ∣ n−1）与 `h4_mod_256`（ω≥7 ⇒ 256 ∣ n−1）。
- PR #4（ω≥8）已创建：`eight_le_omega`，404 行，0 sorry，内核 decide 枚举，无 native_decide 公理。
- ω≥9 可行性测试：8 素数前缀界从 p4 起超过 2，候选 490 个；暂不推进。
- 总览见 notes/LEHMER-SUMMARY.md。
