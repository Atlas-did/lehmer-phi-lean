# Lehmer 商为二：ω≤5 的统一排除

这里的 ω(m) 是 `m.primeFactors.card`，即不同素因子的数量。

模块源码：`D:/MathResearch/lean/lehmer/LehmerSmallOmega.lean`。
自包含导出：`D:/MathResearch/results/lehmer_small_omega.lean`。

## 最终声明

```lean
theorem totient_ne_of_small_omega {m : ℕ} (hm : 0 < m)
    (hcard : m.primeFactors.card ≤ 5) : 2 * m.totient ≠ m - 1

theorem six_le_prime_factors_card_of_two_totient_eq {m : ℕ} (hm : 0 < m)
    (heq : 2 * m.totient = m - 1) : 6 ≤ m.primeFactors.card

theorem a037225_small_omega (n : ℕ)
    (hcard : (2 * n + 1).primeFactors.card ≤ 5) : (2 * n + 1).totient ≠ n
```

前两个声明无需平方自由或奇数假设，也无需用户提供素因子分解或排序。
正性假设不能省略：Lean 的自然数减法使 `2 * Nat.totient 0 = 0 - 1` 成立。
m=1 已包含在排除范围内，因为 φ(1)=1。
第三个声明中 2n+1 自动为正，覆盖 n=0。

## 证明结构

假设正整数 m 满足方程。由一个素数 p 的平方整除 m 可推出 p 同时整除 φ(m)、m 和 m−1，
因此方程强制 m 平方自由。随后 `primeFactorsList` 是严格递增且无重复的素数列表，
其长度等于 ω(m)，乘积为 m。

对长度至多五的列表逐层分类：

| 长度 | 证明来源 |
|---|---|
| 0 | 空乘积为 1，直接计算 |
| 1 | 素数公式 φ(p)=p−1，p≥2 |
| 2 | `two_mul_totient_mul_ne_sub_one` |
| 3 | `totient_three_primes_ne` |
| 4 | 互素性展开 φ 后使用 `lehmer_four_ordered` |
| 5 | `totient_five_ordered_ne` |

最后对“ω(m)≤5 时矛盾”取逆否得到 ω(m)≥6。
这是一条已有必要条件的初等形式化，不声称新的数学下界，也不证明完整的 Lehmer 猜想。

## 复现

模块方式（Lean 4.36.0 项目）：

```powershell
cd D:\MathResearch\lean\lehmer
lake build LehmerResearch
lake env lean LehmerSmallOmegaAudit.lean
```

刷新单文件导出并生成两个环境的完整审计文件：

```powershell
& D:\MathResearch\notes\export-small-omega.ps1
cd D:\MathResearch\lean\lehmer
lake env lean LehmerSmallOmegaBundleAudit.lean
cd D:\MathResearch\lean\formal-conjectures\formal-conjectures-main
lake env lean LehmerSmallOmegaBundleAudit.lean
```

导出脚本按固定顺序组合 Lehmer2、3、4、5 与 LehmerSmallOmega，只去掉模块 import，
改为单个 `import Mathlib`，保留全部证明。审计文件在导出末尾附加 m=0/1 边界检查、
三个最终定理的 `#print axioms` 和 `#check`。

## 验证记录

2026-12-02，`lake build LehmerResearch`、模块审计、Lean 4.36.0 与 4.33.1 的完整
单文件审计均以退出码 0 完成。三个最终定理的公理列表均恰为
`[propext, Classical.choice, Quot.sound]`，无 `sorryAx`，m=0/1 边界检查均通过。
审计日志：`lehmer-small-omega-modular-audit.log`、
`lehmer-small-omega-4.36.0-audit.log`、`lehmer-small-omega-4.33.1-audit.log`。

单文件导出 SHA256：`33824913E1544494E65B993571D0E28A486C7FDEEE1B888666EF021066F6A7F3`。
4.33.1 第一次运行因旧三因子证明的默认 200000 heartbeat 上限超时；导出头部统一设置
`maxHeartbeats 1000000` 后重跑通过。失败记录保留为
`lehmer-small-omega-4.33.1-initial-timeout.log`，不要把它与最终通过日志混用。

旧证明在完整构建中有 `push_neg` 废弃、冗余 tactic 和模块系统风格 warning；
这些不等同于证明失败，最终公理依赖以审计输出为准。

## 平台边界

本结论只覆盖 ω≤5。平台 `oeis-a037225.R1.H4` 的素因子数不受限制；
因此本文件不能作为该 H4 的完整证明提交，也没有获得其分数。
当前没有创建 PR、认领任务或向平台写入数据。
