# 无素因子个数上界的 Lehmer 结构限制

源码：`D:/MathResearch/lean/lehmer/LehmerObstructions.lean`。
副本：`D:/MathResearch/results/LehmerObstructions.lean`。
此文件依赖主项目中的 `KPhi` 与 `KPhiSmallOmega`，不是仅导入 Mathlib 的完整导出。

## 核心声明

```lean
LehmerObstructions.quotient_mod_three {n k : ℕ}
    (hn : 0 < n) (hk : 2 ≤ k)
    (h : k * n.totient = n - 1) (h3 : 3 ∣ n) : k % 3 = 1

LehmerObstructions.two_totient_ne_of_three_dvd {n : ℕ}
    (hn : 0 < n) (h3 : 3 ∣ n) : 2 * n.totient ≠ n - 1

LehmerObstructions.quotient_two_counterexample_constraints {n : ℕ}
    (hn : 0 < n) (h : 2 * n.totient = n - 1) :
    Squarefree n ∧ Odd n ∧ ¬ 3 ∣ n ∧ 6 ≤ n.primeFactors.card
```

还包括任意素因子 p、q 的不相容性 p∤q−1，及 3∣n 时 k≥4。
主项目内运行 `lake env lean LehmerObstructions.lean`，退出码为 0。
列出的五条审计声明仅依赖 `[propext, Classical.choice, Quot.sound]`。
日志：`results/lehmer-obstructions-audit.log`。

这些是已知必要条件的形式化。H4 中 3∣n 的无限分支可以排除，
3∤n 且 ω≥6 的分支尚未关闭。H2 对任意商仍须考虑 3∣n 且 k≥4，
不能用商二的排除代替全部整除问题。

## 文献核验

`LehmerLiteratureAudit.lean` 独立导入 Mathlib，以实际的 `addOrderOf` 证明
arXiv:2106.11781v1 中 Lemma 2.1 的反例。它不是针对论文主结论的反例。
运行 `lake env lean LehmerLiteratureAudit.lean`，退出码为 0，
最终反例的公理依赖仍只有上述三项；日志为 `results/lehmer-literature-audit.log`。

详见 `notes/LEHMER-RESEARCH-NEXT.md`。本轮未向平台提交新的解题 PR。
共享目录中的 `OmegaSeven.lean` 是另一份正在推进的工作，本轮没有修改。
