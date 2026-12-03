# A212496 H1：有限范围已验证（编译通过）

    theorem sqrt_lt_a_of_range (n : ℕ) (h1 : 324 < n) (h2 : n ≤ 500) :
        Real.sqrt (n : ℝ) < (OeisA212496.a n : ℝ)

证明方式：native_decide 对 176 个 n 逐一核验 0 < a(n) 且 n < a(n)^2，
再用 Real.sqrt_lt' 转成 sqrt 不等式。

文件：D:/MathResearch/lean/formal-conjectures/formal-conjectures-main/A212496H1.lean
      D:/MathResearch/results/a212496_finite_range.lean

## 重要发现

平台里的 conjecture_2 现在是**否定式**：
  theorem conjecture_2 : ¬ ∀ n, 324 < n → √n < a n
（category research solved，MoTr21 给出反例 n = 702469704523413，a(n) = 26504145）

所以旧 reduction R1（H1 → H2 → conjecture_2）已经失效：
编译当前 FC 时 TestReduction.lean 报错，因为目标已是 False。

H1 本身仍是真的，且已用内核计算验证——但它不再是证明某个未解命题的一步。
