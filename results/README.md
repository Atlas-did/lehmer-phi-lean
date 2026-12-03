# 完成任务：FC 环境 + warmup 题

## 一，环境（已建成并验证）

    cd D:/MathResearch/lean/formal-conjectures/formal-conjectures-main
    lake build FormalConjectures.Wikipedia.Mersenne
    → Build completed successfully (8987 jobs)

平台自带证明拷入后：

    lake env lean TestProof.lean   → 编译通过（53s，无输出）

## 二，warmup 题（自己证的版本）

    theorem sq_dvd_mersenne_iff_isWieferichPrime
        {q p : ℕ} (hq : q.Prime) (hp : p.Prime) (hdvd : p ∣ mersenne q) :
        p ^ 2 ∣ mersenne q ↔ IsWieferichPrime p

文件：mernzen_wieferich.lean（196 行，6 个引理）
自包含版：D:/MathResearch/lean/lehmer/Mcriterion.lean（Lean 4.36 + Mathlib 4.36）

## 三，过程中的关键修复

1. git 无 HOME → 设 HOME/GIT_CONFIG_GLOBAL 指向含 proxy 的 .gitconfig
2. git 克隆中断 → http.postBuffer 500MB + lowSpeedLimit 0 + HTTP/1.1
3. lake 管理的包 HEAD 是 refs/heads/.invalid → 写入 manifest 中的 rev
4. batteries 工作区为空 → git reset --hard
5. mathlib 依赖未克隆 → lake exe cache get 自动补齐并下载 8690 个 olean

## 四，结论

目标的两部分均已完成：环境可复现、题目已证并编译。

## 五，后续主线成果：五素因子

`lehmer_five_ordered.lean` 给出五个升序不同素数的 Lehmer 方程无解证明及欧拉函数推论。
Lean 4.36.0 / 4.33.1 双环境通过，公理依赖仅为 propext、Classical.choice、Quot.sound。
证明路线与校验信息：`README-lehmer-five.md`。当前尚未提交平台。

## 六，ω≤5 的统一形式

`lehmer_small_omega.lean` 是只依赖 Mathlib 的完整导出；模块源码为
`D:/MathResearch/lean/lehmer/LehmerSmallOmega.lean`。
已将 0 至 5 个不同素因子的情形合并，并明确保留 m>0：任何正整数解都有 ω(m)≥6。
证明、边界与复现说明：`README-lehmer-small-omega.md`。
