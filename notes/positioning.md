# 定位与文献核对（重要）

## 一、文献事实

MathWorld（Lehmer's Totient Problem）原文：

> In 1932, Lehmer showed that such an n must be odd and squarefree,
> and that the number of distinct prime factors omega(n) must satisfy omega(n) >= 7.
> This was subsequently extended ...

这里的 n 满足 φ(n) ∣ n − 1。

## 二、对我们结果的推论

我们的方程 kφ(n) = n − 1（k ≥ 2）等价于 φ(n) ∣ n − 1，
因此 Lehmer 的 ω ≥ 7 直接蕴含：

- 解必为奇数（Lehmer 1932 已证）
- 解必无平方因子（Lehmer 1932 已证）
- ω ≤ 6 时无解（我们证到 ω ≤ 5，弱于文献的 ω ≥ 7）

**结论：小 ω 族在数学上不是新结果，是已知定理的弱推论。**

## 三、这份工作的真实价值

1. 形式化：Mathlib 与 FormalConjectures 均无 Lehmer totient 问题的必要条件形式化
   （FC 只有开放猜想 LehmerTotient.lehmer_totient）。
2. 自包含：不依赖 Carmichael 数理论，证明初等、可读。
3. 可验证：全部定理经 Lean 内核检查，公理仅为 propext / Classical.choice / Quot.sound。

## 四、不能声称的

- ❌ 解决 Lehmer 猜想
- ❌ 新的小 ω 定理
- ❌ 接近 A037225 的 H2/H4（我们的 ω≤5 是文献 ω≥7 的推论，且不能去掉 ω 限制）

## 五、可以声称的

- ✅ 形式化了 kφ(n)=n−1 在 ω≤5 时无解（任意 k≥2）
- ✅ 形式化了「解必奇、无平方因子」两个必要条件
- ✅ 给出了初等、自包含的证明与内核验证记录

## 六、有真正价值的下一个形式化目标

Lehmer 的 ω ≥ 7 本身：文献明确、无 Lean 形式化、结论强于我们现有全部结果。
难点：需要 Carmichael 数性质与素数计数估计。
