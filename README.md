# 从 exp(100) 起的显式 Mertens 界

这个仓库保存了哥德巴赫研究台任务 `L-goldbach-cut-db37fed14c3ae7a60e30791f` 的另一份 Lean 4 证明。研究台于 2026 年 11 月 30 日 17:06 开放 GRH 库。**crescent12138** 用库里的 ζ 零点定理给出线上首解，12 月 1 日 00:18 通过 Jenkins 验收。沿用首解指出的这个入口，本仓库给出了不同的误差推导，于 12 月 2 日通过同一项目检查器的本地内核复核。时间均为北京时间。[开放依赖的提交](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/da00c4e59eadd024cde432dade169c6cebc454d9) · [首解源码](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/100577b962bf2b2194a8d3b2dc8afe800b23f14d/lean/Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean) · [线上裁决](https://github.com/CGandGameEngineLearner/goldbach-proofs/runs/141994460202) · [本地复核记录](verification/checker.log)

## 证明了什么

令 $L=\log x$，$\theta(x)=\sum_{p\le x}\log p$，$B_1$ 为 Meissel–Mertens 常数。对每个 $x\ge e^{100}$，包括左端点，文件证明

$$
|\theta(x)-x|\le 0.001\,\frac{x}{L^3}.
$$

所求的 $0.085\,x/L^3$ 随即成立。对每个 $x>e^{100}$，文件还证明了任务原文规定的双侧不等式

$$
-\frac{2.964\times10^{-6}}{L}
\le \sum_{p<x}\frac1p-\log\log x-B_1
\le \frac{6.836\times10^{-6}}{L}.
$$

这里 $\theta$ 的求和包括 $p=x$，倒数和的求和严格要求 $p<x$。当 $x$ 恰为素数时，这两个截断约定给倒数和带来恰好 $1/x$ 的差异。[θ 强界](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L44) · [系数 0.085 的推论](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L85) · [完整原命题](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L146)

## 方法对比

| 方法 | 起点与中间估计 | 怎样得到倒数和 |
| --- | --- | --- |
| Axler，2024，命题 1 与定理 5 | 从 $x\ge 1{,}757{,}126{,}630{,}797$ 起，θ 误差小于 $0.024334\,x/L^3$。这是文献中的无条件估计。 | 对 $p\le x$ 直接给出绝对误差 $\frac{0.024334}{3L^3}(1+\frac{15}{4L})$。在本题范围内从左取极限即得 $p<x$ 的版本。[论文，第 2、5 页](https://math.colgate.edu/~integers/y34/y34.pdf#page=5) |
| crescent12138 的首解 | 对 $x>e^{100}$，先通过平凡模 1 特征得到 ζ 的半平面非消失，再用 Schoenfeld 估计和指数展开的第 12 阶项得到 θ 误差 $\le 10^{-6}x/L$。 | 把 $10^{-6}$ 代入严格倒数和的 Abel 估计，单独控制 $1/x$。[首解推导](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/100577b962bf2b2194a8d3b2dc8afe800b23f14d/lean/Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L13-L131) |
| 本仓库 | 对 $x\ge e^{100}$，从锁定库的 ζ 零点定理直接排除右半平面零点。将 $\psi$ 的误差和 $\psi-\theta$ 合计估为 $2\sqrt{x}L^2$，用指数展开的第 15 阶项得到 $0.001\,x/L^3$。 | 利用 $L\ge100$ 得到 θ 误差 $\le 10^{-7}x/L$，代入同一个 Abel 估计。[严格截断的推导](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L110-L142) |

两份 Lean 证明使用相同的五个导入。Schoenfeld 估计给出 $|\psi(x)-x|\le\sqrt{x}\,L^2/(8\pi)$，它需要的 ζ 非消失条件由锁定库中的已证定理提供。两者的 θ 上界在共同区间的比值为 $1000/L^2$。例如 $L=200$ 时，本仓库的 θ 上界是首解所列上界的 **1/40**。[锁定库中的零点定理](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/6a0aa37480d5adfde9ff79044a874bde9c31457b/lean/Migrated/lsernau/grh-lean/grh_show_term/src/Main.lean#L4-L13) · [Schoenfeld 估计](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/6a0aa37480d5adfde9ff79044a874bde9c31457b/lean/Conjectures/Goldbach/RhSchoenfeldPsi.lean#L15491) · [素数幂贡献](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/6a0aa37480d5adfde9ff79044a874bde9c31457b/lean/Conjectures/Goldbach/ExplicitPsiSubTheta.lean#L21)

倒数和需要另外比较。两份 Lean 证明最终交付同一不等式。按源码给三项误差实际分配的常数，首解合计 $2.1\times10^{-6}/L$，本仓库合计 $2.2\times10^{-6}/L$，因为本仓库对端点项采用了较宽的 $2\times10^{-6}/L$。Axler 的定理 5 对倒数和本身给出 $L^{-3}$ 阶误差，且起点早得多。[首解的三项常数](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/100577b962bf2b2194a8d3b2dc8afe800b23f14d/lean/Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L119-L128) · [本仓库的三项常数](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L131-L142) · [Axler 定理 5](https://math.colgate.edu/~integers/y34/y34.pdf#page=5)

## 复核

验证环境为 Lean **4.36.0**、Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` 和下方锁定的研究台版本。官方检查器将原始命题与编译所得定理核对，重放了 **65,236 个常量**，仅列出 `propext`、`Classical.choice`、`Quot.sound`。完整复核用时 17 分 56 秒，进程组峰值 14.20 GB。[冻结命题](verification/statement.txt) · [检查器输出](verification/checker.log) · [导出的 KProof](verification/proof.kproof) · [SHA-256 校验值](verification/SHA256SUMS)

已有编译好依赖的上游工程时，从本仓库根目录执行以下命令即可。第一条编译本仓库的源文件并重放该模块。第二条还用上游的 `checklemma` 重放项目依赖、核对冻结命题。脚本为本次编译创建独立的临时输出目录，因为上游已经收录了同名的首解模块。

```bash
./verify.sh ../goldbach-mertens-check/lean
./verify.sh ../goldbach-mertens-check/lean --full
```

从头准备依赖需要 Git、Elan 和 Bash。以下命令从本仓库根目录运行。首次构建包括 803 个 GRH 模块，可在有足够磁盘空间的目录准备并重复使用这份检出。在使用 systemd 的 Linux 上，可先执行 `systemd-run --user --scope -p MemoryMax=14200000000 -p MemorySwapMax=0 bash`，让随后这整个 shell 的构建与核验共用内存硬限。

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
