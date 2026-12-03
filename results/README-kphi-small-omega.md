# 任意商 k≥2 的 ω≤5 统一排除

模块源码：`D:/MathResearch/lean/lehmer/KPhiSmallOmega.lean`。
只依赖 Mathlib 的完整导出：`D:/MathResearch/results/kphi_small_omega.lean`。
本文件不修改 KPhi.lean，而是复用已有 k=2 的 LehmerSmallOmega 结果。

## 声明

```lean
LehmerK.totient_lower_bound {n : ℕ} (hn : Odd n)
    (hcard : n.primeFactors.card ≤ 5) : 384 * n ≤ 1001 * n.totient

LehmerK.k_totient_ne_of_small_omega {n k : ℕ} (hk : 2 ≤ k) (hn : 0 < n)
    (hcard : n.primeFactors.card ≤ 5) : k * n.totient ≠ n - 1

LehmerK.totient_not_dvd_pred {n : ℕ} (hn : 1 < n) (hcomposite : ¬ n.Prime)
    (hcard : n.primeFactors.card ≤ 5) : ¬ n.totient ∣ n - 1

LehmerK.six_le_prime_factors_card {n k : ℕ} (hk : 2 ≤ k) (hn : 0 < n)
    (h : k * n.totient = n - 1) : 6 ≤ n.primeFactors.card
```

还有 `LehmerK.a037225_small_omega`：在 `(2n+1).primeFactors.card≤5` 的前提下，
同时证明合数时 φ(2n+1)∤2n，以及 φ(2n+1)≠n。
这是 A037225 两个声明的受限版本，不是平台无界目标的完整证明。

## 证明路线

### 1. 五个奇素因子的统一乘积界

排序后前五个奇素数下界为 3、5、7、11、13。
分别使用

    2p≤3(p−1), 4q≤5(q−1), 6r≤7(r−1), 10s≤11(s−1), 12t≤13(t−1)

相乘得 5760·pqrst≤15015·(p−1)(q−1)(r−1)(s−1)(t−1)，即

    384·pqrst≤1001·(p−1)(q−1)(r−1)(s−1)(t−1).

较短的素因子列表用同一界处理缺少的尾项；空列表与单因子另行验证。
排序和素性还用于排除第四个候选 9，从而保证第四因子至少 11、第五因子至少 13。

### 2. 去掉平方自由限制

对不同素因子的乘积 R=∏p 和 A=∏(p−1)，上述列表界给出 384R≤1001A。
Mathlib 的欧拉乘积公式为 φ(n)R=nA。将列表界乘以 n，再用 R>0 消去 R，得到

    384n≤1001φ(n).

因此这一界适用于所有满足条件的奇数，而不只平方自由数。

### 3. 逼出 k=2

若 n>2 且 kφ(n)=n−1，φ(n) 的偶性强制 n 为奇数；这一步无需假设 k≥2。
若进一步 k≥3，则 3φ(n)≤n−1，与 384n≤1001φ(n) 矛盾。
所以 k≤2，结合 k≥2 得 k=2，调用已有 `totient_ne_of_small_omega` 即可。
n=1、2 直接检查，n=0 必须排除。

### 4. 从等式到整除

若 φ(n)∣n−1，取商 k。n>1 排除 k=0；若 k=1，则 φ(n)=n−1，迫使 n 为素数，
与合数前提矛盾。因此 k≥2，可应用统一等式排除定理。

这是一条已知 Lehmer 必要条件的初等形式化，不声称新的数学下界。

## 复现与验证

```powershell
cd D:\MathResearch\lean\lehmer
lake build KPhiUniform
lake env lean KPhiSmallOmegaAudit.lean
& D:\MathResearch\notes\export-kphi-small-omega.ps1
lake env lean KPhiSmallOmegaBundleAudit.lean
cd D:\MathResearch\lean\formal-conjectures\formal-conjectures-main
lake env lean KPhiSmallOmegaBundleAudit.lean
```

模块构建与模块审计已通过，五条核心结论均只依赖
`[propext, Classical.choice, Quot.sound]`。完整导出已在 Lean 4.36.0 与 4.33.1
两套环境中核验通过，均为退出码 0，五条核心结论公理依赖一致。
日志前缀为 `results/kphi-small-omega-`。
旧证明带有废弃 tactic、冗余 tactic 和模块风格 warning；没有把 warning 当成证明失败。

导出审计还检查三个真实边界：n=0 可满足等式，k=1 的素数可满足等式，
素数的 φ(n) 确实整除 n−1。因此正性、k≥2、合数条件不可随意省略。

## 平台状态

此处仍限制 ω≤5，尚未通过官方无界目标的 checker，也没有向平台提交解题 PR。
GitHub MCP 已可用。用户已选择公开发布到自己的 `Atlas-did/lean-lehmer-notes`；
发布包位于 `D:/MathResearch/repos/lean-lehmer-notes`，独立构建与 44 条公理审计均已通过。
22 个文件已发布到公开分支 `publish-small-omega`，提交为
`105faa8eff90887f74043a11c4f1032486acde9f`。
创建 PR 的 MCP 工具尚在等待用户提交表单，不能声称 PR 已创建。
CI 工作流写入被令牌权限拒绝（403），已公开配置模板，远程 CI 尚未启用。
