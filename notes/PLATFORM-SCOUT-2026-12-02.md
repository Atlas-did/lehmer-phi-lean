# 从 ω≤5 成果转回平台选题

## 本轮范围

线上只读查询：`kind=known&unsolved=1&field=Number Theory&sort=easiest`，两页共 174 个条目。
这只是完整获取了候选元数据，**不表示逐篇读完了 174 个证明**。
快照：`known-unsolved-number-theory.json` 和 `known-unsolved-number-theory-page2.json`。
运行 `python notes/build-platform-shortlist.py` 可从这两份快照生成带证据标记的候选表，
不会再次访问网站或更改平台数据。

## 不能凭标题选择

| 目标 | 核验后的具体障碍 |
|---|---|
| oeis-a003185 | 多项式差分等于 Γ₀(96) 尖点形式空间维数；完整缺口是维数公式 |
| oeis-a063535 | known 标签与声明注释不一致；注释明确指出 AM-GM 只证一个包含方向，反向并未解决 |
| oeis-a389614 | Lean 目标只是展开数列定义的公式，没有表达原文的平面区域最大值；不能当作原题解决 |
| oeis-a327035 | Lean 目标只是 `0 ≤ a n`，其中 a n 是自然数；没有表达原文“四项中最大等于最小两项之和”的内容 |
| oeis-a164734 | 不是直接递推定义，而是从 Kaprekar 二周期分类证明生成函数与递推，工作量明显更大 |
| oeis-a366417 | 模形式的 q 展开系数与椭圆曲线有限域计数关系，不是仅验证前 98 项 |

这些都是本地 statement 的具体检查结果，不是在判断原数学命题为假。
尤其 A389614/A327035 的形式目标即使能用 rfl 或 Nat.zero_le 关闭，也不能据此声称解决原题。

## solution=null 不等于没人提交

GitHub 标题搜索找到了多个尚未合并的证明 PR。明确核验了一个例子：

- [mse-122690 的 PR 161570](https://github.com/lefttosolve2/open-math-agents/pull/161570)：
  state=open、base=main、changed_files=1，文件列表恰为新增 `proofs/mse-122690.lean`。
- mse-4782732、mse-698138、mse-2271294、mo-506109、mo-452461、mo-435725 和
  Erdos697.erdos_697.variants.delta_lt 也有对应标题的开放 PR。
  部分 `/files` 接口返回 500，因此后几项只标为“可能已有竞争提交”，没有谎称完成文件核验。
- 读取 mo-68595 的 raw proof 时 GitHub 返回 429，本轮随后停止请求 GitHub。

本轮没有发布 PR、认领任务、留言或提交审核意见。

## 一条有真实证明链的研究方向：MO 68595

原题：对素数 p，将整数序列 f 做 p 项滑动平均 Fp。如果前 ℓ 次平均均整数值，且 0≤ℓ≤p，
则点态 p 次幂 f^p 的前 ℓ 次平均也均整数值。

已核对来源：

- [原题](https://mathoverflow.net/questions/68595)
- [已接受的回答 516467](https://mathoverflow.net/a/516467)，链接了作者编辑、校对后的证明。
- [论文 PDF](https://darijgrinberg.gitlab.io/algebra/tamarkin-gpt.pdf)
- [论文 TeX](https://darijgrinberg.gitlab.io/algebra/tamarkin-gpt.tex)，本地保存于
  `notes/references/tamarkin-gpt.tex`，SHA256 为
  `2B69D4F17859F759A5E9CBB7F8060A467D16A667644C3EFE8E08B54B551974AF`。

已阅读论文 §§1–3 的主定理、差分判据及核心多项式引理的证明结构，核对主定理与平台声明一致。
这比仅凭 known 标签可靠：有明确文本、引理与闭合路线。

证明链：

1. 用 `1+X+...+X^(p−1) ≡ (X−1)^(p−1) (mod p)` 将迭代平均整性转为有限差分整除条件。
2. 对 R=ℤ_(p) 中的多项式 P，若 p 个连续值之和属于 pR，证明
   `Δ^(k(p−1))(P^p)(0) ∈ p^kR`，其中 1≤k≤p。
3. 关键估值为 `v_p((k(p−1))!)=k−1`；阶乘先贡献 k−1 个 p，
   还要用模 p 的下降阶乘系数论证贡献最后一个 p。
4. 在所需有限区间上用 Newton 插值匹配任意整数序列，将多项式引理转回原命题。

这应视为一个有限差分、Newton 插值和 p 进估值的形式化项目，不能宣传为一晚必成的简单题。

而且已有 [PR 176432](https://github.com/lefttosolve2/open-math-agents/pull/176432)：
state=open、base=main、changed_files=1，head 为
`92cd01af1be21126e1a7d5b2cf57302c671b6a4c`。PR 自述本地 checker 通过；
**这只是作者自述，本轮没有下载到 raw proof，也没有独立验证通过。**

因此不能把它当作无人处理的新首次解决目标。
若后续选择这条学习/研究路线，应先检查已有提交的实际结果，再决定是否有独立且有意义的缺口；
不重复提交相同证明，也不把论文中某个容易引理包装成整个原题的解决。

## 下一步标准

继续寻找完整、忠实且证明成本可控的目标；只有“精确 statement 已核对、文献链已核对、
没有已确认竞争提交或已合并证明、能通过 pinned checker”四项都满足，才把它列为可交付候选。
本轮尚未选出满足全部条件的新首次解决目标，ω≤5 的已有形式化成果也没有被重新算成平台完成。
