# Lehmer 型方程四素因子情形（有序形式）：已证

    theorem lehmer_four_ordered {p q r s : ℕ}
        (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (hs : s.Prime)
        (hpq : p < q) (hqr : q < r) (hrs : r < s) :
        2 * ((p - 1) * (q - 1) * (r - 1) * (s - 1)) ≠ p * q * r * s - 1

文件：D:/MathResearch/lean/lehmer/Lehmer4.lean（178 行，0 sorry）
      D:/MathResearch/results/lehmer_four_ordered.lean

## 证明思路

设 P = pqr，D = 2(p-1)(q-1)(r-1) - P。原方程等价于

    (s - 1) * D = P - 1

1. s >= 3 => D > 0；又 s >= r+2 => D < pq。
2. 展开 D = r(pq-2p-2q+2) - 2pq + 2p + 2q - 2，
   结合 D>0、D<pq 和 r>q 得到二次不等式

    q^2 (p-2) - q (5p-4) + (2p-2) < 0

3. p >= 5 时左边 = q*((p-2)q-5p+4) + (2p-2) >= 8 > 0，矛盾；故 p = 3。
4. p = 3 时 q^2 - 11q + 4 < 0 => q <= 10 => q ∈ {5,7}。
5. 枚举 r：
   q=5: 16 < r < 31，只有 r=17 整除，得 s=255（非素数）
   q=7: 8 < r < 15，r=11,13 都不整除
6. 全部矛盾。

## 说明

这里证的是有序形式（p<q<r<s）。一般形式（任意四个不同素数）
需要对四元组排序，属于纯技术性的排序引理，数学内容相同。
