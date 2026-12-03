# reduction 扫描结果 + A253187 步验证

## 扫描

- reductions 总数：18,668
- 对应 catalog 中 open 题：2,061
- 带数字界的候选：5,619
- H1 是简单有界 ∀ 的：17（其中多数可行或不可行两极化）

## 已完成：A253187.conjecture_1 的有限范围

命题（Zhi-Wei Sun，open）：a(n) > 0 对所有 n 成立。
平台 reduction 拆法：H1 = n ≤ 150，H2 = n > 150。

我们验证了更强的范围：

    theorem a_pos_of_le_500 : ∀ n ∈ Finset.Icc 0 500, 0 < a n := by native_decide
    theorem reduction_H1 : ∀ n : ℕ, n ≤ 150 → 0 < a n

编译：69 秒（native_decide，内核可信计算）。
文件：D:/MathResearch/lean/formal-conjectures/formal-conjectures-main/A253187Step.lean
      D:/MathResearch/results/a253187_finite_range.lean

## 不可行的候选（原因）

- OeisA160324（0 < a n, n ≤ 1e6）：a(n) 定义是三重循环 O(n^1.5)，单点算不动。
- OeisA80101（a n ≤ 2, n ≤ 1e5）：a 用 Nat.nth Nat.Prime，第 10^5 个素数要线性搜索。
- OeisA262824（四个变量的表示，n ≤ 4999）：H1 是无界存在量词，无 Decidable 实例，需自写搜索+证明。

## 教训

平台的 reduction 里混着失效和不可计算的条目：
A212496 的目标已被证伪（conjecture_2 是否定式），旧 reduction 编译不过。
提交前必须先验证 reduction 对当前定义仍然成立。
