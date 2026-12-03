# 末素因子判据：把一个无限分支变成有限证书

目标仍是 A037225 的无界 H2/H4。这里建立可复用的末层判据，
不把有限搜索或一个前缀的排除说成完整问题的解决。

## 精确等价式

设 M>1、p 为素数、gcd(M,p)=1，令 B=kφ(M)、D=B−M。
欧拉函数的乘法公式给出

    kφ(Mp)=Mp−1  ⇔  B(p−1)=Mp−1。

由 M>1 可知 B>M。否则 B(p−1)≤M(p−1)<Mp−1，矛盾。
于是 D 是正整数，整理得到

    (p−1)D=M−1。

反过来，若 B>M 且上述恒等式成立，展开就能恢复原方程。
因此这是充要条件，不是单向估计。

## 直接推论

- D 必须整除 M−1。
- p−1 必须整除 M−1。
- p=1+(M−1)/D；固定 M、k 后至多一个候选 p。
- D≥1，所以 p≤M。
- p−1≥1，所以 D≤M−1，从而 kφ(M)≤2M−1。
- 故 k≤floor((2M−1)/φ(M))；固定 M 后，商 k 也只需检查有限范围。

这里没有限制 M 有几个素因子。M 是末素因子的互素补因子，
也不要求已经按大小排序。

## 形式化的可计算证书

`LehmerExtension.ExtensionCertificate M k` 定义为四项合取：

    M<kφ(M)，D∣M−1，candidate(M,k) 为素数，gcd(M,candidate(M,k))=1。

其中 candidate(M,k)=1+(M−1)/D。
`has_prime_extension_iff` 证明此证书与存在满足方程的素数 p 等价。
`no_extension_of_short_certificate_check` 证明：
若对 k∈[2,floor((2M−1)/φ(M))] 的所有有限证书均判为假，
则对所有自然数 k≥2、所有互素素数 p，方程均无解。

计算可以交给普通 `decide`，不需要 `native_decide`，
也不需要先给 p 设置经验截断。示例文件以 M=15 演示有限证书如何覆盖所有素数扩展。
这只是验证证书接口，不声称该具体三因子情形是新的数学结果。

源码：`lean/lehmer/LehmerExtension.lean`，示例为 `LehmerExtensionExamples.lean`。
二者均在 Lean 4.36.0 / Mathlib 主环境编译通过，退出码 0。
九条核心声明以及完整调用示例的传递公理依赖仅为
`[propext, Classical.choice, Quot.sound]`。
日志分别为 `results/lehmer-extension-audit.log` 和 `lehmer-extension-examples.log`。

## 距离关闭平台还缺什么

虽然每个固定 M 的末层可以完备检查，M 本身仍有无限多个。
必须另证：所有可能前缀可被一个有限、完备的分支过程覆盖，或找出统一矛盾。
仅检查若干 M、仅给 p 设置上限、仅证明每个固定层数能计算，都不能消除这个缺口。

下一步将此判据与素因子不相容性 p∤q−1、模3排除、乘积上下界结合，
研究前缀的可证明剪枝条件。共享目录的 OmegaSeven.lean 未被本轮修改。
