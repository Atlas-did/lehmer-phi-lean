# Lehmer 方程三素因子情形：已证（编译通过）

    theorem lehmer_three_primes_ne {p q r : ℕ}
        (hp : p.Prime) (hq : q.Prime) (hr : r.Prime)
        (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r) :
        2 * ((p - 1) * (q - 1) * (r - 1)) ≠ p * q * r - 1

    theorem totient_three_primes_ne ... :
        2 * (p * q * r).totient ≠ p * q * r - 1

文件：D:/MathResearch/lean/lehmer/Lehmer3.lean（约 200 行，0 sorry）
      D:/MathResearch/results/lehmer_three_primes.lean

## 证明结构

1. lehmer_three_key：把原方程化成
     (r-2) * ((p-2)*(q-2) - 2) = 2p + 2q - 3
   用 nlinarith 从原方程推出。

2. 排除 p、q、r 等于 2（奇偶性）。

3. p = 3 情形：推出 (q-4)(r-4) = 11，
   用界 q,r ≤ 15 + interval_cases 穷举，
   (5,15)、(15,5) 由素性排除，其余由 omega。

4. q = 3 情形：对称。

5. p,q ≥ 5：由 key 得到 D ≥ 1 且 (p-4)(q-4) ≤ 13，
   故 p,q ≤ 17，穷举 5..17 的素数对，omega 关闭。

6. totient 形式由 Nat.totient_mul 与互素性得到。
