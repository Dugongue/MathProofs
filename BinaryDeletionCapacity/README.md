# Binary deletion capacity and the unique stationary input

**Proposed solution by convergent series for independent review.** For [ProofAtlas 172, December 13 edition](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json), the unknown is the average-error Shannon capacity for every real deletion probability $0<d<1$. A surviving bit keeps its order. Neither terminal sees the mask. We write $p=1-d$ throughout.

## The answer

Count the ways each output word embeds in each input word of length $n$. Starting from unit weights, apply the explicit product rule in [the capacity theorem](Capacity.md) exactly $n$ times. Let $L_n(p)$ be the base-two logarithm of the resulting total weight. Then

$$
 C_{\rm del}(d)=p+\sum_{j\ge1}
 \frac{L_{2^j}(p)-2L_{2^{j-1}}(p)}{2^j}.
$$

The series converges absolutely and uniformly. Stopping at size $n=2^J$ gives $L_n/n$, with signed remainder between $-H(\operatorname{Bin}(n,p))/n$ and $1/n$. The proof gives codes with error tending to zero below this value and a strong converse above it. At fixed nonzero error strictly below one, the largest log message count differs from $n C_{\rm del}(d)$ by $O(\sqrt n\log(2n))$, uniformly in $d$.

A second [polynomial answer](Spherical.md) uses integer arithmetic to generate rational coefficients independently of $p$. At dyadic $m\ge2$ the lower and upper polynomials are nested, have degree at most $4m-3$ and differ by $312/m$ everywhere. Their midpoint has uniform error at most $52/m$. These bounds concern degree. Generating the polynomials is expensive.

[Zhang and Yang](https://hexagonmath.org/pdf/2612.02064v1) already give an explicit series for the value. We make no claim of first resolution. The formulas here specify the whole function and require no unknown optimizing distribution. They do not give an elementary closed form or compete with specialist numerical estimates. No independent refereeing, formal verification or change of Atlas status is claimed.

## What determines an optimal input?

For each $0<p<1$ exactly one stationary binary input law attains capacity in mutual information rate. The same weights that give $L_n$ recover every word probability of that law by averaging internal frequencies. Section 5 of the capacity theorem gives a stopping bound. Section 6 quantifies how few atypical messages can be decoded correctly near capacity.

1. [Stationary sources and switching](Source.md) gives the original argument in a clarified edition. If two different optimal sources existed, a sender could switch between them at random positions. The output reveals enough information about those positions to exceed the finite-block upper bound. This also gives a price-integral formula for the value.
2. [Review of the seven sections](Review.md) checks selection, conditioning, hidden positions, entropy signs, the copy-channel extension and the codeword conclusion. The review found no fatal gap. It specifies how to avoid equality tests at computable real grid boundaries.
3. [Stable inversion and long-range rewards](Inverse.md) gives a second proof by composing small thinnings and using a grid of switch positions. It treats continuous rewards whose accumulated variation within a fixed input word grows sufficiently slowly.
4. [Finite-scale uniqueness](Uniform.md) replaces the ergodic limit at the switches by explicit finite estimates. It gives an a priori block size even when the candidate sources are nonergodic. The bound is extremely large.

The uniqueness assertion concerns stationary laws. It does not assert a unique codebook. The value proofs are independent of this uniqueness assertion.

[Reproducible calculations](Checks.md) include exact finite identities, certified enclosures of individual terms, and numerical checks of the entropy accounting. They do not replace the general arguments.
