# 已知根题的子节点复核

## 覆盖范围与方法

在332个 known/unsolved 根节点的元数据范围内，
扫描本地归约快照，提取到3774个没有本地对应 proof 文件的 H 定义。
索引为 `known-root-local-unproved-steps.json`。
本地无 proof 不代表线上未解决，也不代表没有排队中的 PR。
这只是选题索引，不能当作3774条可交付目标。

## 已核实的选题陷阱

- Erdos142 的 `lower.R8.H2` 把 r_k 对长度k的单调方向写反。
- `lower.R2.H1.R1.H1.R1.H1` 在j=1时已为假；在线 brief 记录了多个先前的 Lean 反例。
  本轮没有重复实现或提交这些已知反例。
- `Erdos10.erdos_10.variants.gallagher.R3.H3` 的渐近初等目标已有开放PR 178364、128491。
- `PartitionParity.bellaiche_nicolas.even.R3.H2` 已有开放PR 158818，brief也记录此前重复认领。
- `oeis-a215486.R1.H2` 仍然是 Lehmer 猜想的无界核心；没有覆盖到现有有限ω结果。

## 临时分配的有限几何节点

ID：Erdos723.erdos_723.variants.leq_11.R1.H2.R2.H3.R1.H2.R1.H2.R1.H1.R1.H2.R1.H2.R1.H2

该节点属于阶10射影平面的归约，固定16个特殊点、72条两割线、两个三重点和一个二重点。
已读精确statement与brief。桌面服务分配时没有提示现成proof_pending；
标题检索发现若干相关reduction PR，不能把它们当作该精确proof的重复提交。
一次相关PR文件读取返回500，随后详情返回503，本轮没有继续反复请求GitHub。

局部精确探索：

- 16个特殊点之间允许的两割线配对恰好72个，每个点的度为9。
- 枚举潜在外部点的匹配描述，得到38168种零重点、1798种单重点、32种二重点候选。
- 没有发现某一对线必然缺少交点的直接局部矛盾。
- 6250种相容的二重点配置全部通过逐条顶线的必要覆盖检查。

进一步构造全局必要精确覆盖模型：39998个0/1变量、2245条交点约束。
SciPy/HiGHS限时45秒求解，最终status=1（Time limit reached），未找到模型，
也没有产生不可行证明或形式化证书。这不证明可行，也不证明不可行。

探索脚本：`explore-plane-leaf.py`、`explore-plane-double-points.py`、
`explore-plane-global-cover.py`。输出JSON均明确属于探索证据。
本轮没有写出该节点的Lean证明、没有提交平台PR；已用too_hard释放临时lease。

## 当前主项目状态

共享目录另一路已完成 `OmegaSeven.lean` 及编译产物，
得到已知经典条件ω≥7；本轮未修改该模块。
后续描述应使用至少七个素因子，而非旧文件中的至少六个。
具体归约到所有前缀的有限覆盖仍未解决。
