# 用 Lean 4 证明素数倒数和的显式梅滕斯界

[English](README.md) · 简体中文

用 $\log\log x+B_1$ 近似小于 $x$ 的素数倒数和，误差有多大？本仓库用 Lean 4 证明了梅滕斯第二定理（Mertens' second theorem）在 $x>e^{100}$ 时的一组显式误差界。证明的中间结果给出了第一切比雪夫函数 $\theta(x)$ 的误差上界，并覆盖端点 $x=e^{100}$。两步推导所需的 ζ 零点定理来自锁定版本的上游库。[Lean 源码](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean) · [内核复核记录](verification/checker.log)

## 证明了什么

令 $L=\log x$，$\theta(x)=\sum_{p\le x}\log p$ 为第一切比雪夫函数，$B_1$ 为 Meissel–Mertens 常数。对每个实数 $x\ge e^{100}$，有

$$
|\theta(x)-x|\le 0.001\,\frac{x}{L^3}.
$$

因此，系数为 $0.085$ 的目标界在同一个闭区间上成立。对每个实数 $x>e^{100}$，素数倒数和满足

$$
-\frac{2.964\times10^{-6}}{L}
\le \sum_{p<x}\frac1p-\log\log x-B_1
\le \frac{6.836\times10^{-6}}{L}.
$$

倒数和采用严格截断 $p<x$。若改为 $p\le x$，当 $x$ 恰为素数时，倒数和增加 $1/x$，其余情形两种求和相等。[θ 强界](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L44) · [系数 0.085 的推论](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L85) · [完整原命题与证明](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L146)

## 方法对比

| 来源 | θ 估计与适用区间 | 怎样得到素数倒数和 |
| --- | --- | --- |
| Axler（2024），命题 1 与定理 5 | 从 $x\ge 1{,}757{,}126{,}630{,}797$ 起，θ 误差严格小于 $0.024334\,x/L^3$。这是文献中的无条件估计。 | 对 $p\le x$，绝对误差至多为 $\frac{0.024334}{3L^3}(1+\frac{15}{4L})$。在本题范围 $x>e^{100}$ 内，从左取极限即可得到 $p<x$ 的版本。[命题 1](https://math.colgate.edu/~integers/y34/y34.pdf#page=2) · [定理 5](https://math.colgate.edu/~integers/y34/y34.pdf#page=5) |
| crescent12138 的 Lean 首解 | 对 $x>e^{100}$，先通过模 1 的平凡 Dirichlet 特征得到 ζ 函数的半平面非消失性，再用 Schoenfeld 估计和指数展开的第 12 阶项，得到 θ 误差 $\le 10^{-6}x/L$。 | 通过 Abel 求和把 θ 界转为严格截断的倒数和界，单独控制 $1/x$。[首解源码](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/100577b962bf2b2194a8d3b2dc8afe800b23f14d/lean/Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L7-L131) |
| 本仓库 | 对 $x\ge e^{100}$，上游定理 `riemannHypothesis` 直接给出 ζ 函数的半平面非消失性。将 $\psi$ 的误差和高次素数幂的贡献合计估为 $2\sqrt{x}L^2$，再用指数展开的第 15 阶项得到 $0.001\,x/L^3$。 | 由 $L\ge100$ 得 θ 误差 $\le 10^{-7}x/L$，可代入同一个 Abel 估计。[严格截断的推导](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L110-L142) |

两份 Lean 证明导入相同的五个模块。共同使用的 Schoenfeld 估计为 $|\psi(x)-x|\le\sqrt{x}\,L^2/(8\pi)$，其中 $\psi$ 是第二切比雪夫函数。它要求黎曼 ζ 函数在 $\operatorname{Re}(s)>1/2$ 且 $s\ne1$ 时非零，此条件由上游库中的定理提供。在共同区间上，用本仓库的 θ 上界除以首解的 θ 上界，得到 $1000/L^2$。例如 $L=200$ 时，比值为 **1/40**。[锁定库中的零点定理](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/6a0aa37480d5adfde9ff79044a874bde9c31457b/lean/Migrated/lsernau/grh-lean/grh_show_term/src/Main.lean#L4-L13) · [形式化的 Schoenfeld 估计](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/6a0aa37480d5adfde9ff79044a874bde9c31457b/lean/Conjectures/Goldbach/RhSchoenfeldPsi.lean#L15491) · [素数幂贡献](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/6a0aa37480d5adfde9ff79044a874bde9c31457b/lean/Conjectures/Goldbach/ExplicitPsiSubTheta.lean#L21)

对**素数倒数和**，两份 Lean 证明得到的最终不等式相同。按源码中实际取的三项误差上界，首解合计 $2.1\times10^{-6}/L$，本仓库合计 $2.2\times10^{-6}/L$，因为端点项 $1/x$ 在本仓库中单独占了 $2\times10^{-6}/L$。Axler 对倒数和给出的误差则按 $L^{-3}$ 衰减，适用起点也更早。[首解的三项常数](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/100577b962bf2b2194a8d3b2dc8afe800b23f14d/lean/Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L119-L128) · [本仓库的三项常数](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L131-L142) · [Axler 定理 5](https://math.colgate.edu/~integers/y34/y34.pdf#page=5)

## 证明来源与首解

哥德巴赫研究台的任务编号为 `L-goldbach-cut-db37fed14c3ae7a60e30791f`，Lean 定理名为 `Conjectures.Cuts.Taskdb37fed14c3ae7a60e30791f`。研究台于 2026 年 11 月 30 日 17:06 开放 GRH 库。**crescent12138** 首先用库中的 ζ 零点定理完成本题，于 12 月 1 日 00:18 获得 Jenkins 验收。本仓库沿用这条线索，给出了另一种 θ 误差推导，于 12 月 2 日通过同一项目检查器的本地内核复核。时间均为北京时间（UTC+8）。[开放依赖的提交](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/da00c4e59eadd024cde432dade169c6cebc454d9) · [首解的 Jenkins 裁决](https://github.com/CGandGameEngineLearner/goldbach-proofs/runs/141994460202) · [本地核验通过的源码版本](https://github.com/LiYian2/explicit-mertens-lean/commit/fcf2a84721e56a05bea50c98610032d48ef89593)

## 复核

验证环境为 **Lean 4.36.0**、mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` 和下方锁定的上游版本。项目检查器将编译所得定理与冻结命题核对，重放了 **65,236 个常量**，列出的公理为 `propext`、`Classical.choice` 和 `Quot.sound`。完整本地复核用时 17 分 56 秒，进程组峰值内存为 14.20 GB。[冻结命题](verification/statement.txt) · [检查器输出](verification/checker.log) · [导出的 KProof](verification/proof.kproof) · [SHA-256 校验值](verification/SHA256SUMS)

已有编译好依赖的上游工程时，从本仓库根目录运行以下命令。第一条编译本仓库的源文件并重放该模块。第二条还用上游的 `checklemma` 重放依赖并核对冻结命题。脚本使用独立的临时输出目录，确保上游检出中存在同名首解模块时，检查器仍加载本仓库的源码编译结果。

```bash
./verify.sh ../goldbach-mertens-check/lean
./verify.sh ../goldbach-mertens-check/lean --full
```

从头准备依赖需要 Git、Elan 和 Bash。以下命令从本仓库根目录运行。首次构建包括 803 个 GRH 模块，可在空间充足的目录保存这份检出，供后续复核复用。在使用 systemd 的 Linux 上，可先执行 `systemd-run --user --scope -p MemoryMax=14200000000 -p MemorySwapMax=0 bash`，让这个 shell 下的构建与核验共用一个内存硬限。

```bash
git clone --no-checkout https://github.com/CGandGameEngineLearner/goldbach-proofs.git ../goldbach-mertens-check
git -C ../goldbach-mertens-check switch --detach 6a0aa37480d5adfde9ff79044a874bde9c31457b
(
  cd ../goldbach-mertens-check/lean
  export LEAN_NUM_THREADS=2
  lake env lean --version
  lake exe cache get
  lake build +Main +Conjectures.Goldbach.RhSchoenfeldPsi +Conjectures.Goldbach.ExplicitPsiSubTheta \
    +Conjectures.Cuts.Task6a8e353356cd9be8910d6a57 +ResearchSupport.Defs checklemma
)
./verify.sh ../goldbach-mertens-check/lean --full
```

## 引用与参考文献

引用本仓库时可使用 **LiYian2（2026），*Explicit Mertens bounds for sums of prime reciprocals in Lean 4***。引用文件记录了公开使用的作者账号、仓库地址和参考文献。[机器可读引用信息](CITATION.cff) · [核验通过的源码版本](https://github.com/LiYian2/explicit-mertens-lean/commit/fcf2a84721e56a05bea50c98610032d48ef89593)

1. Christian Axler (2024). *Effective Estimates for Some Functions Defined over Primes*. Integers **24**, A34. [论文原文](https://math.colgate.edu/~integers/y34/y34.pdf) · [DOI](https://doi.org/10.5281/zenodo.10943995)
2. Lowell Schoenfeld (1976). *Sharper bounds for the Chebyshev functions θ(x) and ψ(x). II*. Mathematics of Computation **30**(134), 337–360. [DOI](https://doi.org/10.1090/S0025-5718-1976-0457374-X)
