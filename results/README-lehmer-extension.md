# 末素因子有限证书

源码：`D:/MathResearch/lean/lehmer/LehmerExtension.lean`，独立导入 Mathlib。
示例：`D:/MathResearch/lean/lehmer/LehmerExtensionExamples.lean`。
两者的副本也放在 results 目录；示例依赖已构建的 LehmerExtension 模块。

给定 M>1、素数 p 与 gcd(M,p)=1，令 D=kφ(M)−M。
本轮形式化了以下充要条件：

    kφ(Mp)=Mp−1  ↔  D>0 且 (p−1)D=M−1。

因此 p 被固定 M,k 唯一确定；候选为 1+(M−1)/D。
存在素数扩展又等价于一个可计算证书：D>0，D∣M−1，候选为素数且与 M 互素。
最后证明只需检查有限商范围 2≤k≤floor((2M−1)/φ(M))，
若范围内证书全部为假，则该 M 的所有素数扩展均无解。

编译命令：

```powershell
cd D:\MathResearch\lean\lehmer
lake env lean -o .lake\build\lib\lean\LehmerExtension.olean LehmerExtension.lean
lake env lean LehmerExtensionExamples.lean
```

两者均退出码 0；九条核心声明及调用示例公理审计仅有三项标准公理。
没有使用 native_decide、sorry 或新增公理。M=15 的示例用于验证调用链，
不作为新的数学定理或平台首次解决。

尚未解决所有可能 M 的完备覆盖，因此仍不能关闭平台无界 H2/H4。
进一步研究路线见 `notes/LEHMER-LAST-PRIME.md`。
