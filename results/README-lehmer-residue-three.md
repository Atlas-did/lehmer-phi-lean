# A037225 的模 6 索引限制

源码：`D:/MathResearch/lean/lehmer/LehmerResidueThree.lean`。
依赖已构建的 `LehmerObstructions`、`KPhi` 与 `KPhiSmallOmega`，不是独立导入 Mathlib 的文件。

本轮已形式化：

    n>0 且 2φ(n)=n−1 ⇒ 存在素因子 p≡1(mod3)，并且 n≡1(mod3)。

证明使用上轮的 3∣n 分支排除。若所有素因子都不模3等于1，
则它们只能模3等于2；由平方自由性 φ(n)=∏(p−1)≡1(mod3)，
结合等式会强迫 n≡0(mod3)，与 3∤n 矛盾。
得到一个 p≡1(mod3) 后，3∣φ(n)，从方程得 n≡1(mod3)。

按平台 A037225 的索引 t 表述：

    φ(2t+1)=t ⇒ 6∣t。

其中模3条件给出 3∣t，φ 的偶性给出 2∣t；t=0 的边界单独排除。
从而 6∤t 时，φ(2t+1)≠t，没有 ω 上界。

最终封装还给出：若等式成立，则

    6∣t，2t+1≡1(mod12)，ω(2t+1)≥6，且有素因子 p≡1(mod3)。

编译：主项目中 `lake env lean LehmerResidueThree.lean`，退出码 0。
五条核心声明公理依赖仅为 propext、Classical.choice、Quot.sound；
没有使用 sorry、native_decide 或新增公理。
日志位于 `results/lehmer-residue-three-audit.log`。

这属于已知必要条件的初等形式化，不声称新的数学限制。
尚未排除 t 为6的倍数时的全部情况，也不能关闭平台 H4 或一般整除 H2。
