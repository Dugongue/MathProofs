# Goldbach with one prime-side correlation

**Goldbach remains open.** This package presents written research arguments, numerical certificates and finite experiments. The analytic arguments need independent review. The programs do not constitute formal Lean verification. No priority claim is made.

## What changed

The [single-sum argument](Single.md) changes how a distinguished prime enters a modulus factorization. Together with the [stronger switched sieve](Products.md), this removes the second signed correlation from one sufficient condition. Let $X/2<n\le X$ be even, $I=[X/8,5X/8]$, and $M=\mathfrak S(n)|I\cap(n-I)|/\log^2 X$. Count ordered prime pairs with both entries in $I$ by $R$. For each prime $p\in I$ with $m=n-p\in I$, keep $m$ only if all its prime factors are at least $X^{0.115}$. Let $k$ count its prime factors at most $X^{0.357}$ with multiplicity. Sum $(-1)^{\Omega(m)}(1-k/2)$ over the retained pairs to obtain $D$.

The proposed pointwise bound for sufficiently large targets is
$$
R\ge0.020M-D/2.
$$
In particular **$D<0.04M$ would suffice**. A second version uses a weighted Liouville sum over divisors on the prime side with no roughness restriction on the input. Neither version proves its sufficient condition at every target. Section 4 of the single-sum note proves a typical bound and discusses an additional estimate under GRH.

| Question tested | Result and limitation |
|---|---|
| Could the preceding zero-prime extremizers survive stronger arithmetic constraints? | [The revised concentration bounds](Products.md) exclude both extremizers. At the fourth root they give a mean above $0.40534$ and below $0.602884+0.419R/S$. The remaining constraints still admit zero prime mass. |
| Can roughness improve? | The same argument gives a prime plus at most two factors each at least $X^{0.2683}$ for sufficiently large even targets. The separate cutoff $X^{0.28}$ allows **three** factors. |
| Can two switched counts cancel a possible exceptional character? | [Mixed switching](Mixed.md) pairs two- and three-factor populations with opposite signs. This avoids excluding a progression for that character in a typical count. An exceptional set of targets remains. |
| Can prime pairs at all digit children supply the parent? | [Witness transfer](Transfer.md) proves that a fixed sublinear menu using linear comparisons and congruences succeeds on a vanishing fraction of uniformly sampled child tuples. A search for specially chosen witnesses is outside the obstruction. |

For context [Ratliff, version 2](https://zenodo.org/records/20377091) reports a global exponent $0.2665-\epsilon$. The proposed $0.2683$ calculation relies in particular on the new split and the use of [Lichtman's large-residue dispersion bound](https://arxiv.org/pdf/2309.08522#page=20). Those steps merit separate review before treating the numerical comparison as an established improvement. [Huang and Li](https://arxiv.org/abs/2005.03811) and a [recent preprint on Liouville correlations](https://zenodo.org/records/21581938) give related conditional approaches. No fixed-shift result is used to infer pointwise cancellation for the moving reflection $n-p$.

## Stress test of the explicit inequality

The program window.py tests **the sufficient input** $D<0.04M$ using finite targets. The asymptotic theorem gives no effective starting threshold. Every target below had an ordered prime pair by direct counting.

| $X$ | Strict test passes | Test fails | Unclassified by rounding | Minimum ordered pairs |
|---:|---:|---:|---:|---:|
| 16,384 | 3,996 | 100 | 0 | 52 |
| 65,536 | 16,098 | 285 | 1 | 175 |
| 262,144 | 65,230 | 304 | 2 | 572 |

At $X=262144$ the even target $132422$ gives $D=39$ and 678 ordered pairs. This is a failure of a sufficient test. It shows why trying to prove the raw sign bound at every small scale would be misguided. The data give no extrapolation to arbitrary scales.

The calculation packs coefficients into base $2^{32}$ for exact integer convolution. The signed input uses twice the weights and a common nonnegative shift, removed by a prefix count. No carry is possible since the coefficients of the product are bounded by $2X\log_2 X$. A second product counts prime pairs directly. Integer powers implement both rough cutoffs. For the infinite constant in $\mathfrak S$ the program bounds the omitted prime product below by the product over all integer denominators from 10000 onward, which telescopes to $9999/10000$. A series with geometric tail encloses $\log 2$. Direct summation cross-checks three targets per scale.

## Reproduction and dependencies

[Programs and extraction instructions](Programs.md) supply the five experiments and five required Universal Engine modules. Use Python 3.11 or later, with assertions enabled. The earlier notes linked from the proofs are included for definitions and intermediate results. Their constants refer to the earlier weights. The engine verifies finite implications, exact examples and numerical enclosures. The analytic input, including the Type II reduction, is justified in the written arguments.

For independent review, begin with the modulus split in Section 1 of [Single](Single.md) and Sections 2–4 of [Products](Products.md). The switched upper constant in Products uses the basic split only. The new split strengthens the ordinary prime side. The proof dependencies therefore do not require assuming the conclusion of either argument.
