# 研究日志

## 2026-12-02 夜

### 主线：Lehmer 型方程 2φ(m) = m − 1 的小 ω(m) 情形

目标：证明三个/四个不同素数的乘积不满足 2φ(m) = m − 1。

#### 两素因子（已完成）

2(p−1)(q−1) = pq − 1  ⟺  (p−2)(q−2) = 1  ⇒  p = q = 3，与 p ≠ q 矛盾。

- 定理：`two_mul_totient_mul_ne_sub_one`
- 推论：`totient_mul_ne_half_pred_odd`（奇素数形式，对应 A037225 的 ω=2 情形）
- 注意：p = 2 时原命题为假（φ(14) = 6 = (14−1)/2），所以必须假设奇数。

#### 三素因子（已完成）

关键恒等式：

    (r − 2) · ((p − 2)(q − 2) − 2) = 2p + 2q − 3

分类：p=3 → (q−4)(r−4)=11；q=3 对称；p,q ≥ 5 → (p−4)(q−4) ≤ 13，穷举。

- 定理：`lehmer_three_primes_ne`、`totient_three_primes_ne`

#### 四素因子（已完成，有序形式）

令 P = pqr，D = 2(p−1)(q−1)(r−1) − P，则原方程等价于

    (s − 1) · D = P − 1

由 D > 0 与 D < pq 推出二次不等式

    q²(p−2) − q(5p−4) + (2p−2) < 0

p ≥ 5 时左边 ≥ 8 > 0，矛盾；故 p = 3，进而 q ≤ 10 得 q ∈ {5,7}；
再枚举 r：q=5 时 16 < r < 31，仅 r = 17 给出 s = 255（非素数）；q=7 时无解。

- 定理：`lehmer_four_ordered`

### 五素因子（有序形式，已完成）

设 p < q < r < s < t 为五个不同素数，令

    P = pqrs
    D = 2(p−1)(q−1)(r−1)(s−1) − pqrs

若满足 2φ(Pt) = Pt−1，则有尾项恒等式

    (t−1)D = P−1

已在 `Lehmer5.lean` 形式化为 `lehmer_five_key`。因 t > 1，恒等式给出 D > 0；
再令 C = 2(p−1)(q−1)(r−1) − pqr，按 s 展开得到

    D = (s−1)C − pqr

Lean 定理 `lehmer_five_positive_coefficient` 已验证 C > 0；结合排序还可推出 `C < 2pq`。
因此 p ≥ 5 与素数下界 q ≥ 7、r ≥ 11 冲突，必有 p=3。再由系数上界得 q≤11，
故 q∈{5,7,11}。有限分类后只剩候选 (p,q,r,s,t)=(3,5,17,257,65535)，但 65535 非素数。

- 定理：`lehmer_five_ordered`，五个不同素数按升序排列时 Lehmer 方程无解
- 推论：`totient_five_ordered_ne`，`2 * (p*q*r*s*t).totient ≠ p*q*r*s*t - 1`
- 验证：Lean 4.36.0 与 4.33.1 均编译通过；两个最终定理的公理列表均为
  `[propext, Classical.choice, Quot.sound]`。没有 `sorry`、`native_decide` 或 warning。
- 完整证明路线见 `results/README-lehmer-five.md`；平台规则复核见 `notes/PLATFORM-STATUS.md`。

后续已去掉显式排序及平方自由假设：`totient_five_prime_factors_ne` 只需
`m.primeFactors.card=5`，便得到 `2*m.totient≠m−1`。
方法是先对平方自由 m 的有序无重复素因子列表提取五个因子，
再用原方程强制 m 平方自由，处理一般自然数。
`a037225_five_prime_factors` 给出 `φ(2n+1)≠n` 的五因子特例。
两个一般形式在 Lean 4.36.0 与 4.33.1 上均退出码 0，且公理依赖均为
`[propext, Classical.choice, Quot.sound]`，无 warning。

对小于 500 的奇素数取有序五元组做了直接枚举筛查，没有发现满足原方程的解。
该计算仅用于寻找模式，不构成无界情形的证明；无界有序情形由上述 Lean 定理完成。

平台方向复核：A253187.conjecture_1.R1.H1 的证明文件已存在于平台仓库
`proofs/OeisA253187.conjecture_1.R1.H1.lean`，不是可重复提交的新成果；本地 n ≤ 500 的
`native_decide` 证明也不符合平台 checker 的禁用项。A212496 的 n > 500 分支因已知反例而为假。

### 支线结果

- Mersenne 除数与 Wieferich 判据：`sq_dvd_mersenne_iff_isWieferichPrime`（自包含移植）
- A253187：a(n) > 0 对 n ≤ 500，native_decide 原生计算验证，强于平台 reduction 的 150；
  此验证方式不满足平台的公理白名单要求（此前“内核验证”的表述需更正）。
- A212496：324 < n ≤ 500 的有限验证（该猜想后来被 MoTr21 证伪，旧 reduction 已失效）

### 环境

- FormalConjectures (Lean 4.33.1) 已在本机构建成功，8,987 个编译任务
- 平台自带证明可在本地编译验证

## 2026-12-02 晚（续）

### 五素因子（用户侧推进，已验证）

Lehmer5.lean / Lehmer5Audit.lean：均编译通过，0 sorry、0 axiom。
结构：key 恒等式 → 系数为正 → 系数上界 → 最小素数 = 3 → 第二素数 ≤ 11
→ tail bound 引理 → 有限枚举（q ∈ {5,7,11}，r ≤ 45，s ≤ 510，t = 65535 矛盾）。

### 结构性引理（新增）

    prime_dvd_totient_of_sq_dvd : p 素数 → p^2 ∣ n → p ∣ φ(n)
    squarefree_of_two_totient_eq : 0 < n → 2φ(n) = n − 1 → Squarefree n
    odd_of_two_totient_eq      : 0 < n → 2φ(n) = n − 1 → Odd n

含义：任何解都无平方因子且为奇数，因此「ω(n) ≤ k 无解」的结论
可以只对相异素数乘积陈述，不必另行排除重复因子。

### 统一 ω≤5（模块与双版本单文件均已验证）

新增 `LehmerSmallOmega.lean`，复用 Lehmer2/3/4/5，统一得到：

    totient_ne_of_small_omega : 0<m → ω(m)≤5 → 2φ(m)≠m−1
    six_le_prime_factors_card_of_two_totient_eq : 0<m → 2φ(m)=m−1 → 6≤ω(m)
    a037225_small_omega : ω(2n+1)≤5 → φ(2n+1)≠n

完整导出 `results/lehmer_small_omega.lean` 只 import Mathlib，保留所有证明；
由 `notes/export-small-omega.ps1` 从五份源码自动生成。
`lake build LehmerResearch` 及三项模块公理审计通过。
Lean 4.36.0 / 4.33.1 的完整导出审计均退出码 0，三个最终定理公理均为
`[propext, Classical.choice, Quot.sound]`，无 `sorryAx`。
旧三、四因子证明仍有废弃或冗余 tactic warning，未将其写成“无 warning”。

边界：m=0 因 ℕ 截断减法确实满足方程，所以统一定理必须保留 m>0；m=1 不满足。
4.33.1 初次导出默认 heartbeat=200000 时三因子证明超时，头部统一调为 1000000 后重跑通过。
细节、最终日志与失败日志区分见 `results/README-lehmer-small-omega.md`。

只读平台筛选：totient known 查询完整返回 36 条，其中 33 已解，剩下三个涉及巨大下界或
渐近分布；本轮没有把任何一条称为“容易可交付”。Mersenne/Wieferich 判据也已有平台证明。
尚未向平台提交任何新证明；ω≤5 结果仍不能关闭无界 H4。

### 平台选题再次侦察

完整保存 known+unsolved+Number Theory 的两页元数据，共 174 个唯一条目；
对其中 13 个条目记录了具体证据标记，不等于完整审阅 174 个证明。
新增 `notes/build-platform-shortlist.py`，离线生成 `notes/platform-shortlist-assessed.json`。
具体报告见 `notes/PLATFORM-SCOUT-2026-12-02.md`。

重要排除：A389614 的目标只展开定义，A327035 的目标只断言自然数非负；
A003185 实际包含模形式维数，A063535 的 known 标签与声明中的开放状态说明不一致。
多个初等候选有开放证明 PR，不能把 solution=null 误读为无人提交。

MO 68595 有原帖已接受回答链接的 Grinberg 编辑证明，主路线是有限差分判据、
下降阶乘系数的模 p 论证、阶乘估值、Newton 局部插值。论文 TeX 已留存并校验哈希。
该题已有开放 PR 176432；本轮只查到 PR 元数据，raw proof 下载遭遇 GitHub HTTP 429，
随后停止 GitHub 请求，没有声称独立验证这个 PR，也没有重复提交。

本轮没有选出同时通过精确命题、文献、竞争 PR 与官方 checker 全部检查的新首次解决目标。

## 2026-12-02 深夜：k 族推广（形式化工作，非新数学）

把 2φ(n) = n − 1 推广成 kφ(n) = n − 1（k ≥ 2）。

### 结构引理（对任意 k）

- odd_of_k_totient_eq：k ≥ 2、n > 2 时解必为奇数
  （n 偶 ⇒ n−1 奇，而 kφ(n) 偶）
- squarefree_of_k_totient_eq：解必无平方因子
  （p² ∣ n ⇒ p ∣ φ(n) ⇒ p ∣ kφ(n) = n−1，但 p ∣ n，故 p ∣ 1）

### ω = 2 无解（任意 k ≥ 2）

k(p−1)(q−1) = pq − 1
⟺ ((k−1)(p−1) − 1)((k−1)(q−1) − 1) = 1
两个非负整数乘积为 1 ⇒ 各为 1 ⇒ (k−1)(p−1) = (k−1)(q−1) = 2
⇒ p = q，与相异矛盾。

### ω = 3 无解（任意 k ≥ 2）

令 D = k(p−1)(q−1) − pq，则 (r−1)D = pq − 1，r ≥ 3 ⇒ 2D ≤ pq − 1。
于是 2k(p−1)(q−1) ≤ 3pq − 1 < 3pq。
若 k ≥ 3，则 6(p−1)(q−1) ≤ 2k(p−1)(q−1) < 3pq，
即 (p−2)(q−2) < 2，与 p、q 为相异奇素数矛盾。
所以 k = 2，化归到已证的 k=2 三素因子定理。

结论：对任意 k ≥ 2，kφ(n) = n − 1 在 ω(n) ≤ 3 时无解。

### 四素因子的 k 族（补充）

同样夹逼：令 P = pqr，D = k(p−1)(q−1)(r−1) − P，
(s−1)D = P − 1，s ≥ 9 ⇒ 8D ≤ P − 1，
⇒ 8k(p−1)(q−1)(r−1) ≤ 9P − 1 < 9P。
若 k ≥ 3：24A ≤ 8kA < 9P，但 105A ≥ 48P ⇒ 24A ≥ 9P，矛盾。
故 k = 2，调用四素因子定理。

结论：对任意 k ≥ 2，kφ(n) = n − 1 在 ω(n) ≤ 4 时无解（四元为有序形式）。

## 当前定理清单（KPhi.lean，354 行，0 sorry）

- k_totient_two_ne（任意 k）
- k_totient_three_ne（任意 k）
- k_totient_four_ordered（任意 k，有序）
- odd_of_k_totient_eq / squarefree_of_k_totient_eq

### 整理

写成研究笔记 notes/kphi-family.md（104 行）：
结构性质、ω=2/3/4 的完整证明、ω=5 的估计与形式化障碍。

ω=5 的 Lean 形式化未完成：五因子乘积不等式在 nlinarith 下超时，
需要把 105A ≥ 48P 一类的链拆成更细的引理。

## 定位更正（2026-12-02 末）

经查文献：Lehmer 1932 已证 φ(n)∣n−1 的解必为奇、无平方因子，且 ω ≥ 7。
本项目的 k 族小 ω 结果是该定理的弱推论，数学上不新。
真实价值在形式化（Mathlib / FC 均无此形式化）。
详见 notes/positioning.md。

## 2026-12-03 凌晨：ω ≥ 7 的初等路线（新）

关键观察：不需要 ω=6 的分类讨论。

- 3 ∉ 素因子集：∏ p/(p−1) ≤ (5·7·11·13·17·19)/(4·6·10·12·16·18) = 1.949044 < 2，
  而 k < n/φ(n) 且 k ≥ 2，矛盾。
- 3 ∈ 素因子集：∏ p/(p−1) ≤ 1.5 × 1.8465 = 2.769694 < 3，故 k ≤ 2；
  k=2 时模 3 分析得矛盾（φ(m) ≡ 0 或 1，而需要 2）。

结论：kφ(n) = n − 1 的解满足 ω(n) ≥ 7（任意 k ≥ 2）。

形式化进度（OmegaSeven.lean）：
- two_le_quotient（合数 ⇒ k ≥ 2）
- ratio6_lt_two（1.949044 < 2）
- max_ge_five / seven / eleven / thirteen / seventeen / nineteen

待完成：乘积归纳引理、模 3 情形、主定理。

## 无界结构分支与文献审查

本轮新增 LehmerObstructions.lean：在不限制 ω 的情况下，证明 3∣n 且 kφ(n)=n−1 时 k≡1(mod3)，从而排除 k=2，且 k≥2 时实际 k≥4。另证任意素因子 p、q 满足 p∤q−1，并与 ω≤5 结果封装成潜在反例约束。Lean 编译与核心公理审计通过。

新增 LehmerLiteratureAudit.lean：以 C₂×C₂×C₅ 为反例，证明 arXiv:2106.11781v1 的 Lemma 2.1 所述下界为假。使用 Mathlib 实际元素阶定义，非 native_decide；编译与公理审计通过。这不证明论文的主结论为假，但该证明链不能直接使用。

已核对 Burcsi–Czirbusz–Farkas (2011) 原论文第44页的模3与素因子不相容条件。详细路线与来源见 notes/LEHMER-RESEARCH-NEXT.md。未修改正在推进的 OmegaSeven.lean，也未将新结构定理宣传为关闭平台 H2/H4。

## 末素因子证书与模6索引限制

LehmerExtension.lean 已编译通过：对 M>1、素数 p 与 gcd(M,p)=1，kφ(Mp)=Mp−1 等价于 D=kφ(M)−M>0 且 (p−1)D=M−1。由此得到唯一候选 p=1+(M−1)/D、p≤M，以及有限商界 k≤floor((2M−1)/φ(M))。已实现可计算证书与完备的固定前缀有限检查接口，M=15 的完整调用示例用普通 decide 编译通过；核心公理依赖只有三项标准公理。没有把固定前缀检查宣称为所有前缀的完备覆盖。

LehmerResidueThree.lean 已编译通过：商二潜在反例必有一个模3等于1的素因子，且 n≡1(mod3)。按 A037225 索引 t，得到 φ(2t+1)=t ⇒6∣t，从而排除 6∤t 的无限输入族。新五条核心公理审计通过。共享目录 OmegaSeven.lean 本轮仍未修改。

本轮仍无完整官方节点关闭；精确剩余范围和可计算证书说明见 notes/LEHMER-RESEARCH-NEXT.md、notes/LEHMER-LAST-PRIME.md。

## 2026-12-03 凌晨：ω ≥ 7 形式化完成

定理（OmegaSeven.lean，392 行，0 sorry）：

    LehmerSeven.seven_le_omega :
      ∀ {n k : ℕ}, 0 < n → 2 ≤ k → k * n.totient = n - 1 → 7 ≤ n.primeFactors.card

公理审计：只依赖 propext / Classical.choice / Quot.sound。

证明结构：
- k ≥ 2（合数，two_le_quotient）
- 乘积恒等式 n/φ(n) = ∏ p/(p−1)（squarefree）
- prod_ratio_le：至多 6 个 ≥5 素数的乘积比 ≤ bound k
- bound 6 < 2，bound 5 < 2
- 3 ∤ n：n/φ < 2 ⇒ k < 2 矛盾
- 3 | n：n/φ < 3 ⇒ k ≤ 2，与 four_le_quotient_of_three_dvd（k ≥ 4）矛盾

这是 Lehmer 1932 的经典界 ω ≥ 7，初等证明 + 内核验证。
注意：Burcsi–Czirbusz–Farkas (2011) 汇报已知计算界 ω ≥ 15，故本结果弱于当前最优界，定位为形式化。

## 2026-12-03 凌晨：ω ≥ 8（数学证明）

见 notes/omega-eight.md。
关键：ω=7 时若 3|n 则 k≤2 与 k≥4 矛盾；若 3∤n 则 k=2，
前缀论证把 7 元组压到 4 个候选（5·7·11·13·17·19·{23,29,31,37}），
逐一手算均不满足 2φ = n−1。故 ω ≥ 8。
Lean 已形式化：OmegaEight.lean，404 行，0 sorry；
`eight_le_omega : ∀ {n k}, 0 < n → 2 ≤ k → k * n.totient = n - 1 → 8 ≤ n.primeFactors.card`，
公理仅 propext / Classical.choice / Quot.sound。

## mo-181683.R2.H1 完整有限节点（2026-12-03）
官方既有节点 h=1..2048 的完整证明已准备：2047 组因数分解证书 + h=2 单独区间证明。Lean 检验候选枚举完整性、素性、分解乘积与整除排除。单文件492221字节。固定FC提交9097e2f90e66d2f6244209cb1c07f7120d17ec53，官方 tools/lint.py 与本地 tools/check.sh 已通过，verdict accepted，公理仅propext/Classical.choice/Quot.sound。h=2首轮战术收尾错误已独立修复并重跑整个检查。平台PR尚未提交，未宣称官方验收或根题解决；h>2048的H2仍开放。详见 notes/MO181683-FINITE.md。
证明SHA256: D9FA2BFECC8AA9C450EACCC13F390316A58A8210C0544260153BFF47863D3669


## A158110 推到 a_13（2026-12-03 下午）
`a_13` 已加入 OEIS158110.lean（第 14 条，a_0..a_13）：661 位十进制，递推 (n+1)f_{n+1}=Σ l'_i f_{n−i}，l'_12=2^2197（662 位）。
单文件编译 26.2s；`lake build LehmerResearch` 39.4s 通过；`#print axioms OeisA158110.a_thirteen`
仅依赖 propext / Classical.choice / Quot.sound（OEIS158110Audit.lean 同步追加）。
仍未做：a_14（需 2^2744）。

## 平台 step 两条（2026-12-03 下午）
- `oeis-a182049.R1.H1`（29 分）：41! 缺数字 9，故 41 属于该项集合；`unfold H1; decide`。
- `oeis-a101183.R1.H1`（16 分）：个位数 n<10 时 f(n)=2n（f=m+digit sum），k=1 即 n∣f n；`interval_cases n <;> decide`。
两条均固定 FC 提交 9097e2f90e66d2f6244209cb1c07f7120d17ec53、Lean 4.33.1 下通过官方 tools/lint.py，
kernel accepted，公理仅 propext / Classical.choice / Quot.sound。文件在 repos/platform-pending-2026-12-03/proofs/。
- 追加 `oeis-a389835.R1.H1`（29 分）：4366 ∈ S；wt(Fib 4366)=1611 由 decide 算出，1611·e > 4366 用 exp_one_gt_d9 + nlinarith。lint ok，kernel accepted。
- 追加 `oeis-a258173.R1.H1`（15 分，空 walk 权重 1）与 `oeis-a369831.R1.H1`（16 分，24 个 4 阶 Toeplitz 永久值恰有 23 个不同），均 lint ok + kernel accepted。
- 追加 `oeis-a188861.R1.H1`（24 分，n=1 全 16 个二进制阵列避开禁止模式）与 `oeis-a362018.R1.H1`（29 分，327² 的数字不是 2³²⁷ 数字的子序列），均 lint ok + kernel accepted。
- 追加 `oeis-a204844.R1.H1`（29 分，999331 是循环素数但非绝对素数，反例排列 993931=37·26863）与 `oeis-a216539.R1.H1`（19 分，37 无 3 项素数等差收尾），均 lint ok + kernel accepted。
- 追加 `oeis-a307542.R1.H1`（14 分，63274 = 293 + 62981，293 是最小满足 p 与 63274−p 皆素数的 p，且 62981 < 293²），lint ok + kernel accepted。desk 已恢复，随机派单 Erdos857 / arxiv-2309.16252 均为研究级，已 release 两个租约。
- 追加 `oeis-a279040.R1.H1`（22 分，503222 = 2·251611，523 是最小使 503222−523 为素数的 p，且 251611 ≤ 523²）；配 `maxHeartbeats 4000000`。lint ok + kernel accepted。
- 追加两条有限范围算术见证（各 30 分）：`arxiv-2512.22413.R1.H1`（Sierpiński H1，n≤60 逐 (n,i) 给 j，1830 例）与 `arxiv-2602.08286.R1.H1`（Sun x²+ny²，n≤100 给 (x,y)，99 例）。均 lint ok + kernel accepted。
- 追加 `arxiv-2511.05603.R1.H1`（30 分，n≤100 相邻平方数之间至少两个素数，显式见证 + Finset.mem_filter.mpr + norm_num），lint ok + kernel accepted。
- 追加 6 条孪生素数见证类（a214498/a205321/a212487/a212488/a214495/a214496，共 99 分）：逐 n 给 k，form (base^n ± k)·base^n ± 1 孪生素数，norm_num 直接验。均 lint ok + kernel accepted。
- 追加 `oeis-a213883.R1.H1` 与 `oeis-a228144.R1.H1`（各 14 分，10 的幂构造的素数见证，k=1 / k=n+1），lint ok + kernel accepted。
- 追加 `oeis-a261176.R1.H1`（12 分，n≤6 的 Delacorte 最小代价布局，用模拟退火找到：n=6 布局代价恰 10040；Lean 用向量字面量 + decide 验注入/界/cost）。lint ok + kernel accepted。已同步到 GitHub 仓库 oma-pending-proofs。
- 追加 6 条算术见证步骤：a007491(35)、a155860(36)、a103274(32)、a087952(32)、a062251(32)、a065382(32)，共 199 分；全部 interval_cases + 显式见证 + norm_num。累计 29 条 / 670 分，已推到公开仓库 open-math-pending-proofs。

## 2026-12-03 审计与文档同步

- 静态审计发现：根 README 落后（只写到 ω≤5）、暂存清单只列 29 条、oma-fork 工作树异常、两个空仓库。
- 处理：
  - 重写根 README：53 条 / 1252 分、mo-181683、ω≥7/ω≥8、A037225、A158110 a13、仓库地图与验证标准。
  - 暂存清单 29 → 53 条（重新对全部 53 条跑 lint，53/53 ok:true）。
  - 新增 docs/STATUS.md（仓库角色、验证矩阵、审计答复、提交计划、已知缺口）与
    docs/PROOF-INDEX.md（每条证明的 sha256[:12] + lint 状态），随公开仓库推送。
  - oma-fork 明确为 token 来源：仅 .git + proofs，工作树裁剪属预期，不可当完整仓库；
    完整快照用 repos/platform-repo/open-math-agents-main。
  - platform-submit / platform-verify 标注为空保留仓库。
- 未做：全部 53 条今日未重新编译（仅 lint 复跑）；线上 PR 状态未核对。


## 2026-12-03 晚间：提交前完整复核

原53条证明按当前源码哈希全部重跑 lint、Lean 4.33.1 编译、官方同款目标校验、公理审计；全部通过。补完 Erdos382 间隔9–12分解证书（约41秒），当前54条、1280目录权重；间隔≥13仍开放。上游返回该证明路径匹配记录，不能据此声称新增可提交平台节点；完整线上去重受500/502/429与超时影响。

A037225OmegaEight.lean 新增合数整除反例ω≥8、商二正整数解512∣n−1与组合约束三条推论；编译、公理审计通过。现66个主工程源码与成果副本一致；11条关键声明的公理依赖均仅标准三项。补齐总索引、验证矩阵、复现脚本与提交说明。本轮未创建提交、未推送或修改线上PR。


## 2026-12-03：用户授权推送 GitHub

- Atlas-did/open-math-pending-proofs: c4e614ac172ad8f79054e79896e6897783e082a6；远端 SHA 已核对，推送后工作区干净。
- Atlas-did/lehmer-phi-lean: 55f1f83a1b5b164ba32c67f9a374e52c6722468c；远端 SHA 已核对，推送后工作区干净。
使用现有 Git 凭据完成，无需新增 MCP 权限；未提交平台 PR。


## 2026-12-04：A158110 新系数发布，平台提交未完成

A158110 通用递推及 a14（825 位）编译、公理审计通过，研究提交 c701a1adc9e41216a0409c41e6c3d87dd991b2c5 已推送并核对。现68个研究源码副本一致，14条关键声明审计通过，完整构建通过。

mo-181683.R2.H1 最新官方本地 accepted；但 GitHub API/Git/browser 多途径均返回服务错误或超时，PR 未创建。下次先检查远端分支与PR实际状态，不能盲目重复。54条归档中大量目标已在main或排队，不重复发整批。
