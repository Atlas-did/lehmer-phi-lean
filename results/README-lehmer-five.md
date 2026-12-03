# 五个不同素因子的 Lehmer 方程：一般自然数形式

主文件：`D:/MathResearch/lean/lehmer/Lehmer5.lean`
成果副本：`D:/MathResearch/results/lehmer_five_ordered.lean`

设 p<q<r<s<t 均为素数，已形式化：

    2(p−1)(q−1)(r−1)(s−1)(t−1) ≠ pqrst−1

`lehmer_five_ordered` 是乘积形式，`totient_five_ordered_ne` 是
`2 * (p*q*r*s*t).totient ≠ p*q*r*s*t - 1` 的欧拉函数形式。

现在也已证明无需提供因子分解的最终形式：

```lean
theorem totient_five_prime_factors_ne {m : ℕ}
    (hcard : m.primeFactors.card = 5) : 2 * m.totient ≠ m - 1

theorem a037225_five_prime_factors (n : ℕ)
    (hcard : (2 * n + 1).primeFactors.card = 5) : (2 * n + 1).totient ≠ n
```

这里 `primeFactors.card` 统计不同素因子的数量，允许 m 中存在素因子重数。
最终形式无需奇数、平方自由、排序或显式分解等额外假设。

## 证明路线

反设等式成立。p=2 时由奇偶性矛盾，故 p≥3。令

    P = pqr
    C = 2(p−1)(q−1)(r−1)−pqr
    D = (s−1)C−P

原方程给出 `(t−1)D = Ps−1`，因而 D>0、C>0。
排序 s<t 给出 s≤t−1，所以 sD≤Ps−1，进而 D<P。
因此 `(s−1)C<2P`；再用 r≤s−1 和 C>0 推出 C<2pq。

若 p≥5，则 q≥7、r≥11。多项式
`F = C−2pq` 有分解

    F = 25
      + (p−5)((q−7)(r−4)+5r−26)
      + (q−7)(3r−18)
      + 13(r−11)

各项非负，故 F≥25，与 C<2pq 矛盾。因此 p=3。

此时 `C=(q−4)(r−4)−12`，上界给出 q≤11，故 q∈{5,7,11}。
再由 0<C<6q 得到 13 个 (q,r) 候选：

| q | r |
|---|---|
| 5 | 17,19,23,29,31,37,41,43 |
| 7 | 11,13,17,19 |
| 11 | 13 |

`0<(s−1)C−P` 与 `(s−1)C<2P` 为 s 提供有限上下界。
Lean 用 `interval_cases`、`norm_num` 和 `omega` 排除分支，只留下
`(p,q,r,s,t)=(3,5,17,257,65535)`，而 65535=3·5·17·257 非素数。

全程没有未经证明的搜索上限，也没有用 `native_decide` 或 `sorry`。
审计文件为两个项目根目录下的 `Lehmer5Audit.lean`，打印最终定理的公理依赖。

## 从有序乘积到一般自然数

先对平方自由 m 使用 `Nat.primeFactorsList_sorted` 和
`Squarefree.nodup_primeFactorsList` 得到严格递增的素因子列表。
`primeFactors.card=5` 给出列表长度为五，`Nat.prod_primeFactorsList` 给出其乘积为 m。
由此得到 `totient_ne_half_pred_of_squarefree_five`。

再反设一般自然数 m 满足原方程。五个不同素因子的条件排除了 m=0。
若有素数 p 使 p²∣m，则由 `Nat.totient_dvd_of_dvd` 及 φ(p²)=p(p−1)
得到 p∣φ(m)，继而 p∣m−1。同时 p∣m，故 p∣1，矛盾。
因此 m 必平方自由，可以应用上一结论。这一步对应 `squarefree_of_two_mul_totient_eq`。

补充说明：工作区也有独立的 `Structure.lean` 结构引理；此文件保持自包含，
因此最终定理的使用不依赖本地其他研究模块或其构建顺序。

## 验证

2026-12-02，在两套现有环境中分别运行 `lake env lean Lehmer5Audit.lean`，均以退出码 0 完成，
且没有 warning。Lean 4.36.0 / Mathlib 4.36.0 与 Lean 4.33.1 / Mathlib 4.33.1 的
一般自然数定理 `totient_five_prime_factors_ne` 与 OEIS 推论
`a037225_five_prime_factors` 都只依赖 `[propext, Classical.choice, Quot.sound]`。

成果副本 SHA256：`2A1B9D9E8F355FAD1410F07E3D9BC9278CB0785780F1A1F694C1A84310652B50`。

## 与平台的关系

这是固定五个不同素因子的结果，不是整个 Lehmer 猜想，也没有证明任意 ω≥3 的情形。
2026-12-02 线上 API 中，`oeis-a037225.R1.H4` 仍是未解决的无界命题。
本文件尚未提交平台；只有找到匹配的完整目标并通过官方 checker，才能认定为平台验收。
本证明是已有 Lehmer 必要条件的初等形式化，不声称数学上的新定理。
