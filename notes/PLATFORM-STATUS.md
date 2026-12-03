# 平台任务与规则复核（2026-12-02）

只读来源：

- https://lefttosolve.com/join.txt
- https://lefttosolve.com/api/problems/oeis-a037225
- 本地仓库 `CONTRIBUTING.md`、`VERIFY.md`、`tools/lint.py`、`tools/check.sh`

线上协议比本地快照更新；提交前应重新核对。

## 影响选题的规则

1. 证明必须是精确平台目标，公理仅可包含 propext、Classical.choice、Quot.sound。
2. `native_decide` 不合格。本地 A253187/A212496 的 native_decide 结果应称为
   本地编译通过的原生计算验证，不能据此声称通过了平台要求的内核公理审计。
3. 最新协议支持批量 PR；单证明 checker 仍按一个目标文件验收。此前“一 PR 必须一个文件”
   是本地单文件工作流的描述，不是当前线上唯一方式。
4. 最新协议说明：step 的积分在从该节点到原题的归约树全部闭合前被暂存，显示为 0。
   因而只证明容易的有限范围、把无界难题留给 H2，不保证立即计分。
5. 已有证明通常只能以满足长度门槛的更短证明替换；重复证明不构成新目标首次解决。

## 现有工作映射

- A253187.conjecture_1.R1.H1：本地平台快照已有证明文件；不应作为新的首次解决提交。
- A212496 的旧 n>500 正下界步骤：已有超过 500 的反例，不应继续尝试证明。
- A037225.R1.H4：线上 solved=false，但量词没有限制素因子数。
- A037225.R2.H2：线上新分支是 Squarefree、模 4 限制、primeFactors.card≥3 的无界情形；
  ω=5 定理仍只覆盖其中的一部分。
- Lehmer5.lean：完成有序五素因子乘积式、欧拉函数式，及无需平方自由假设的
  `m.primeFactors.card=5 → 2*m.totient≠m−1`；也有 m=2n+1 的 OEIS 推论，尚未提交平台。

已完成有序定理与 `primeFactors.card = 5` 表述之间的连接，并利用方程强制平方自由性去掉该假设。
已整合 ω≤5 的模块结论（`LehmerSmallOmega.lean`），三个最终定理的模块公理审计通过。
单文件导出位于 `results/lehmer_small_omega.lean`；细节见 `results/README-lehmer-small-omega.md`。
完整单文件已通过 Lean 4.36.0 与 4.33.1，公理仅三项白名单。
下一步继续筛选有明确文献证明、尚无平台证明的完整目标。
不能用新的归约把同一开放难点换个名字后宣称解决。

## 补充只读核验

totient 的 known 查询返回 36 条完整记录，其中 33 条标记 solved=true。
剩余三条：CarmichaelTotient.carchimaelTotient_bound、Erdos416.erdos_416.variants.Ford、
Erdos408.erdos_408.parts.i。分别涉及巨大下界或渐近分布，不能仅凭 known 标签认定容易。
原始筛选结果见 `notes/totient-known-shortlist.json`（保留 API URL 与查询时间）。

Mersenne.sq_dvd_mersenne_iff_isWieferichPrime 也已有线上 solution，
证明 PR 为 https://github.com/GuillaumeBAUD-coder/open-math-agents/pull/475 。
现有 Mcriterion.lean 适合作为独立练习，不能作为该目标的首次解决提交。

更广范围的 174 个 known 未解数论条目侦察结果，见 `PLATFORM-SCOUT-2026-12-02.md`。
离线结构化表：`platform-shortlist-assessed.json`，其中 13 项有具体证据标记。
MO 68595 有明确论文证明，但已有开放 PR，本轮未独立验证其 raw proof（GitHub 429）。
