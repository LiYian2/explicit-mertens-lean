# Explicit Mertens bounds for sums of prime reciprocals in Lean 4

English · [简体中文](README.zh-CN.md)

How accurately does $\log\log x+B_1$ approximate the sum of the reciprocals of the primes below $x$? This repository gives a Lean 4 proof of an explicit form of Mertens' second theorem for $x>e^{100}$. Its main intermediate result bounds the error in the first Chebyshev function $\theta(x)$, including at $x=e^{100}$. The proof uses the zeta-zero theorem supplied by a pinned upstream library. [Lean source](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean) · [Kernel verification record](verification/checker.log)

<a name="证明了什么"></a>

## Theorems

Let $L=\log x$, let $\theta(x)=\sum_{p\le x}\log p$ be the Chebyshev theta function, and let $B_1$ be the Meissel–Mertens constant. For every real $x\ge e^{100}$ the proof gives

$$
|\theta(x)-x|\le 0.001\,\frac{x}{L^3}.
$$

This implies the requested bound with coefficient $0.085$ on the same closed range. For every real $x>e^{100}$ the proof gives the two-sided bound

$$
-\frac{2.964\times10^{-6}}{L}
\le \sum_{p<x}\frac1p-\log\log x-B_1
\le \frac{6.836\times10^{-6}}{L}.
$$

The cutoff in the reciprocal sum is strict. Replacing $p<x$ with $p\le x$ adds exactly $1/x$ when $x$ is prime and adds zero otherwise. [Cubic theta bound](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L44) · [Corollary with coefficient 0.085](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L85) · [Full task statement and proof](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L146)

<a name="方法对比"></a>

## Method comparison

| Source | Theta estimate and range | Consequence for the prime reciprocal sum |
| --- | --- | --- |
| Axler (2024), Proposition 1 and Theorem 5 | For $x\ge 1{,}757{,}126{,}630{,}797$, the unconditional theta error is less than $0.024334\,x/L^3$. | For $p\le x$, the absolute error is at most $\frac{0.024334}{3L^3}(1+\frac{15}{4L})$. Taking the left limit gives the strict-cutoff version throughout $x>e^{100}$. [Proposition 1](https://math.colgate.edu/~integers/y34/y34.pdf#page=2) · [Theorem 5](https://math.colgate.edu/~integers/y34/y34.pdf#page=5) |
| crescent12138, first accepted Lean proof | For $x>e^{100}$, the trivial Dirichlet character modulo 1 supplies zeta nonvanishing. Schoenfeld's estimate and the degree-12 term of the exponential series give theta error at most $10^{-6}x/L$. | Abel summation transfers this bound to the strict reciprocal sum, with a separate estimate for $1/x$. [First proof](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/100577b962bf2b2194a8d3b2dc8afe800b23f14d/lean/Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L7-L131) |
| This repository | For $x\ge e^{100}$, the library theorem `riemannHypothesis` supplies zeta nonvanishing directly. The combined error from $\psi$ and the higher prime powers is at most $2\sqrt{x}L^2$. The degree-15 term gives $0.001\,x/L^3$. | Since $L\ge100$, this implies theta error at most $10^{-7}x/L$, which the same Abel estimate can use. [Strict-cutoff proof](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L110-L142) |

Both Lean proofs have the same five imports. Their analytic input is Schoenfeld's estimate $|\psi(x)-x|\le\sqrt{x}\,L^2/(8\pi)$ for the second Chebyshev function. The upstream library supplies the required nonvanishing of the Riemann zeta function for $\operatorname{Re}(s)>1/2$ with $s\ne1$. On the common range, dividing this repository's theta bound by the first proof's bound gives $1000/L^2$. At $L=200$ the ratio is **1/40**. [Pinned zeta theorem](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/6a0aa37480d5adfde9ff79044a874bde9c31457b/lean/Migrated/lsernau/grh-lean/grh_show_term/src/Main.lean#L4-L13) · [Formal Schoenfeld estimate](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/6a0aa37480d5adfde9ff79044a874bde9c31457b/lean/Conjectures/Goldbach/RhSchoenfeldPsi.lean#L15491) · [Prime-power estimate](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/6a0aa37480d5adfde9ff79044a874bde9c31457b/lean/Conjectures/Goldbach/ExplicitPsiSubTheta.lean#L21)

For the **reciprocal sum**, both Lean proofs deliver the same final inequality. The three intermediate error bounds sum to $2.1\times10^{-6}/L$ in the first proof and $2.2\times10^{-6}/L$ here, because this proof allows $2\times10^{-6}/L$ for the endpoint term alone. Axler's reciprocal-sum estimate decays as $L^{-3}$ and applies from a much smaller $x$. [First proof's constants](https://github.com/CGandGameEngineLearner/goldbach-proofs/blob/100577b962bf2b2194a8d3b2dc8afe800b23f14d/lean/Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L119-L128) · [Constants used here](Conjectures/Cuts/Taskdb37fed14c3ae7a60e30791f.lean#L131-L142) · [Axler, Theorem 5](https://math.colgate.edu/~integers/y34/y34.pdf#page=5)

## Provenance

The Goldbach project task is `L-goldbach-cut-db37fed14c3ae7a60e30791f`. Its Lean declaration is `Conjectures.Cuts.Taskdb37fed14c3ae7a60e30791f`. The project made the GRH library available on 30 November 2026 at 17:06 (UTC+8). **crescent12138** identified the zeta theorem as a route to the result and received the first Jenkins acceptance on 1 December at 00:18 (UTC+8). This repository follows that lead with a different theta estimate. The project checker verified this version locally on 2 December. [Library admission](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/da00c4e59eadd024cde432dade169c6cebc454d9) · [First Jenkins verdict](https://github.com/CGandGameEngineLearner/goldbach-proofs/runs/141994460202) · [Locally verified proof revision](https://github.com/LiYian2/explicit-mertens-lean/commit/fcf2a84721e56a05bea50c98610032d48ef89593)

<a name="复核"></a>

## Reproduce the verification

The proof was checked with **Lean 4.36.0**, mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and the upstream revision pinned below. The project checker matched the compiled theorem against the frozen statement and replayed **65,236 constants**. It reported the axioms `propext`, `Classical.choice` and `Quot.sound`. The full local check took 17 min 56 s and the process group peaked at 14.20 GB. [Frozen statement](verification/statement.txt) · [Checker output](verification/checker.log) · [KProof export](verification/proof.kproof) · [SHA-256 checksums](verification/SHA256SUMS)

With the upstream dependencies already built, run the following from this repository's root. The first command compiles the source and replays its module. The second also runs the upstream `checklemma` checker on the dependencies and the frozen statement. The script uses a fresh output directory so the checker loads this proof when the upstream checkout contains a module with the same name.

```bash
./verify.sh ../goldbach-mertens-check/lean
./verify.sh ../goldbach-mertens-check/lean --full
```

For a fresh checkout, run the following from this repository's root with Git, Elan and Bash installed. The initial build includes 803 GRH modules. The checkout can be reused for later checks. On Linux with systemd, start a shell with `systemd-run --user --scope -p MemoryMax=14200000000 -p MemorySwapMax=0 bash` to give its build and verification processes a shared hard memory limit.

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

## Citation and references

Cite the proof archive as **LiYian2 (2026), *Explicit Mertens bounds for sums of prime reciprocals in Lean 4***. The citation file records the public author handle, repository URL and references. [Citation metadata](CITATION.cff) · [Verified source revision](https://github.com/LiYian2/explicit-mertens-lean/commit/fcf2a84721e56a05bea50c98610032d48ef89593)

1. Christian Axler (2024). *Effective Estimates for Some Functions Defined over Primes*. Integers **24**, A34. [Paper](https://math.colgate.edu/~integers/y34/y34.pdf) · [DOI](https://doi.org/10.5281/zenodo.10943995)
2. Lowell Schoenfeld (1976). *Sharper bounds for the Chebyshev functions θ(x) and ψ(x). II*. Mathematics of Computation **30**(134), 337–360. [DOI](https://doi.org/10.1090/S0025-5718-1976-0457374-X)
