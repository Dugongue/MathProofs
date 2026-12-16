# Invariant charges, finite partitions and arithmetic spectra

The starting point is Elliot Glazer's [release of *Lebesgue measurability and a charge on the integers*](https://github.com/elliotglazer/astra-6-3-math/tree/lm-charge-v1.0.0/lm-charge). A charge here is a finitely additive probability on all subsets of the natural numbers, zero on singletons. This definition alone gives neither shift invariance nor a two-valued law.

* [Joint spectra](Spectra.md) characterizes all countable vectors of probabilities attainable on uniformly decidable observations, allowing an arbitrary prescribed marginal on a separate label.
* [Arithmetic complexity](Diophantine.md) gives five sharp classifications for a single fixed system over any nonzero integral bilinear pairing. At mass one the existential test is $\Pi^0_2$-complete and the universal test is $\Pi^0_4$-complete.
* [Geometry](Geometry.md) realizes these tests by intersections with one rational-chain class on a fixed smooth projective variety over every characteristic-zero field.
* [Finite schedules](Averaging.lean) proves signed transfer and fractional coloring in Lean. The three articles above and the rounding theorem below are written proofs.

## What enters from the source

The [manuscript](https://github.com/elliotglazer/astra-6-3-math/blob/lm-charge-v1.0.0/lm-charge/manuscript/charge-and-lebesgue-measurability.pdf) reports two relative consistency results. With every set of reals Lebesgue measurable, adjoining a charge costs no extra consistency strength over ZF. With dependent choice the comparison theory is ZFC plus a strongly inaccessible cardinal. The first construction has $\operatorname{cf}(\omega_1)=\omega$. The second uses chain completions and closure under short sequences, with the inaccessible becoming $\omega_1$. The reverse bound in the second case comes from Shelah's theorem after forgetting the charge.

The difficulty is agreement on overlaps. The [claim inventory](https://github.com/elliotglazer/astra-6-3-math/blob/lm-charge-v1.0.0/lm-charge/verification/CLAIMS.md) separates four steps.

1. Sections 2–3 use complete Boolean algebras with recorded ancestor maps. Amalgamation and symmetry handle measurability. The union of local charge names still needs exact agreement along every recorded occurrence.
2. Sections 4–5 encode tests with marked partitions. Substitution clips replacement intervals at the assigned boundaries, keeping repeated occurrences distinct. This gives associativity and an estimate for the cost of changing one replacement.
3. Sections 6–8 use coherent towers in the substitution semigroup to obtain an idempotent and collapse the possible scalar readings. Once first and second moments of a bounded Hilbert test are input-independent, its variance is bounded by $D^2\sum_J |J|^2$ on successively finer grids. This is at most $D^2$ times the mesh, so the fixed variance vanishes. This is where approximate control can yield exact agreement.
4. Section 9 verifies the premises first by induction at finite height and then on decorated finite truncations. This order avoids assuming the full conclusion at chain limits. Section 10 assembles the consistency and integration consequences.

The release reports author checks and same-family model review. It has no external peer review or formal verification. The arguments here take one charge as input and use no consistency claim. In particular the invariant probabilities built here carry no asserted medial-limit property. In the other direction even a single invariant probability is a charge, so over ZF the existence of the probabilities required for the realization theorem (including nonemptiness for the zero spectrum) is equivalent to Charge. The reported consistency bounds would therefore transfer unchanged.

## Sharp finite rounding for the prescribed charge

At the end of Section 8, item C12, the source uses a grid of $N=2^b$ intervals and bounds the error on unions of cells by $2k/N$ for $k$ Boolean cells. The following calculation gives the exact worst case for any positive grid size. It is the largest-remainder rule applied to total variation.

**Theorem.** With $k\ge1$ positive cells and $N\ge1$ equal slots, the worst, over cell laws, of the smallest possible maximum absolute error on all unions of cells is

$$
\frac{r_*(k-r_*)}{kN},\qquad r_*=\min(N,\lfloor k/2\rfloor).
$$

In particular the error is at most $k/(4N)$. Zero cells can be kept empty.

Write $Np_i=b_i+f_i$ with $b_i$ integral and $0\le f_i<1$. The sum $r=\sum f_i$ is an integer at most $\min(N,k-1)$. Give one extra slot to each of the $r$ largest remainders. Since errors sum to zero, the largest absolute subset error equals the total positive error. In units of slots it is $r-\sum_{i\le r}f_{(i)}$ in decreasing order. The top $r$ have average at least $r/k$ when $r>0$, giving the upper bound by maximizing $r(k-r)$.

For sharpness take all fractions equal to $r_*/k$ and any nonnegative integer parts summing to $N-r_*$. For $k=1$ the claim is immediate. Otherwise all masses are positive. Any allocation has integer deviations from the floors summing to $r_*$. If $h$ of these deviations are positive, their sum is at least $\max(h,r_*)$. Their combined excess over the prescribed slots is at least $\max(h,r_*)-hr_*/k$, minimized at $h=r_*$. This proves sharpness. Each such law occurs for a charge by taking weighted copies of a charge on the residue classes modulo $k$, via $n\mapsto kn+i$.

For just $m$ specified tests one can avoid the exponential Boolean cell count. Their mass vector is a convex combination of the membership vectors of the positive cells. While more than $m+1$ occur, take an affine dependence and move the coefficients along it until a first coefficient reaches zero, preserving the vector. Applying the bound to the survivors gives error at most $(m+1)/(4N)$ on every requested test. Each surviving cell is infinite, so each slot can receive a distinct tag beyond any prescribed threshold by taking the least unused eligible integer. This last compression preserves the specified tests only.

## Finite schedules and variable costs

The Lean result assumes a fixed finite palette with nonnegative costs. At every stage each color supplies a stable set. If each vertex eventually receives its demand up to every positive tolerance, the pushforward mixture gives a finitely additive measure on all families of vertex sets, of the exact total cost, assigning zero to unstable sets and meeting every demand. The signed transfer lemma splits finitely many events and needs no common cutoff across vertices. Lean 4.33.0 reports only propositional extensionality, classical choice and quotient soundness. This formalization does not establish a result about the strength of choice.

For a written extension allow the finite palettes and costs to vary, with total costs tending to $C$. Integrate the stage measure of each family against a charge. The stage values are bounded by the convergent totals. Positivity and finite additivity pass through the integral, total mass becomes $C$, and each eventually valid lower bound passes separately because finite prefixes have mass zero. Thus on a countable graph the minimum total cost of such a finitely additive fractional coloring with unit demands equals the supremum of finite induced fractional chromatic numbers whenever the latter is finite. Indeed restrict by intersection for the lower bound. For the upper bound enumerate the vertices and use optimal colorings of the first $n$ vertices, extending each stable set by no additional vertices. Finite rational linear programs attain rational optima, so the first coded optimal solution suffices. This conclusion concerns finitely additive colorings.
