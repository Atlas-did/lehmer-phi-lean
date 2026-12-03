# Lean 实战笔记

## 1. omega 不认素性

从 `p` 是素数、`p > 3` 推不出 `p ≥ 5`，因为 omega 不知道 4 不是素数。
解法：先取奇数性再交给 omega。

```lean
have hodd : p % 2 = 1 := by
  rcases hp.eq_two_or_odd' with h2 | ho
  · exact absurd h2 hp2
  · exact Nat.odd_iff.mp ho
omega
```

## 2. omega 与非线性原子

`omega` 把 `2 * q * r * s` 当成一个原子，不知道它是偶数，
所以「偶数 = 奇数」推不出矛盾。需要显式证明整除。

解法：写一个小引理，用整除性而不是算术。

```lean
lemma two_mul_ne_sub_one_of_two_dvd {A B : ℕ} (hB : 2 ∣ B) (hBpos : 0 < B)
    (h : 2 * A = B - 1) : False
```

## 3. 从 ℕ 方程转到 ℤ

顺序很重要：

```lean
have hp1 : ((p - 1 : ℕ) : ℤ) = (p : ℤ) - 1 := by omega
have hpqr : ((p * q * r : ℕ) : ℤ) = (p : ℤ) * (q : ℤ) * (r : ℤ) := by push_cast; ring
have h1 : ((2 * (...) : ℕ) : ℤ) = ((p * q * r - 1 : ℕ) : ℤ) := by exact_mod_cast h
rw [Nat.cast_sub hple, hpqr] at h1
push_cast at h1
rw [hp1, hq1, hr1] at h1
```

要点：先 `Nat.cast_sub`（需要 ≥ 证明），再 push_cast，最后 nlinarith。

## 4. nlinarith 不做三因子乘法

`nlinarith` 能处理两个假设的乘积，但推不出 `0 < p*q*r`。
用 `mul_pos` 显式构造：

```lean
have h1 : (0 : ℤ) < (p : ℤ) * (q : ℤ) := mul_pos (by linarith) (by linarith)
exact mul_pos h1 (by linarith)
```

## 5. interval_cases 之后逐个关闭

`interval_cases q <;> norm_num at hq ⊢` 会报「Goal was closed before...」。
改成：

```lean
interval_cases q <;> first | (norm_num at hq; done) | (norm_num; done)
```

或先 `try omega`，剩下的用 `norm_num at hs` 处理。

## 6. 素数事实的规约

`norm_num at hq` 能把 `Nat.Prime 15` 变成 False 并关闭目标；
但对真命题（如 `Nat.Prime 5`）只是化简成 True，不会关闭。
所以批量处理时用 `first | ... | ...` 而不是顺序执行。

## 7. TC 与文件规模

- 单文件超过 200 行时，拆成 key 引理 + 主定理，编译更快
- `set_option maxHeartbeats 1000000` 对 nlinarith 密集的证明有帮助
