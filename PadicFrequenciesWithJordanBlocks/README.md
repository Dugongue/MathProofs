# Exact p-adic visit frequencies with Jordan blocks and arbitrary unit rank

Fix an odd prime $p$. Let $M$ have algebraic entries in $\mathbb Q_p$ and split characteristic polynomial there. There is no diagonalizability assumption and no restriction on the number of multiplicatively independent eigenvalues or on their valuations. Let $S$ and finitely many targets be semialgebraic over algebraic parameters in $\mathbb Q_p$, specified by equations and isolating balls. For each starting point $y\in S$ record the joint membership string of $M^n y$ in the targets.

**Written theorem.** For every $y$, even transcendental, each string has count in $0\le n<N$ of the form
$$
N\delta(y)+O_y(\log(2+N)),
$$
with $\delta(y)$ rational. It has positive frequency exactly when its times contain an infinite arithmetic progression. These assertions are unconditional.

Assume also [p-adic Schanuel as asserted in OpenAI's December 12 release](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/build/main.tex). One can compute the entire set of joint frequency vectors as a finite union of images of Presburger sets in $\mathbb N^k$ under maps
$$
(n_i)\longmapsto c_0+\sum_i c_i p^{-n_i}
$$
with rational vector coefficients. In particular one can decide polynomial constraints over the rationals on the frequencies, optimize rational polynomial objectives over a nonempty source and decide attainment. Under just the weak logarithm independence input, a frequency vector may require a **transcendental** initial point already for two independent units. This differs from the [diagonalizable one-unit theorem](../ExactVisitFrequenciesForPadicLinearDynamics/).

## Analytic leading expressions

Use semialgebraic elimination to write the targets using polynomial zeros and membership in nonzero $h$th powers. Remove a finite prefix to kill nilpotent zero-eigenvalue blocks. On each of finitely many progressions $n=b+Lt$ choose $L$ divisible by the power-test exponents and by $p-1$. The Jordan formula for a nonzero eigenvalue uses $\binom{n}{j}\lambda^{n-j}$. Remove the valuation from each $\lambda$ and raise the remaining unit to $L$ to get an element of $1+p\mathbb Z_p$. Thus each tested polynomial has the form
$$
\sum_s p^{sLt} f_s(y,t)
$$
with integer slopes. Each $f_s$ is polynomial in $y,t$ and finitely many $(u^L)^t=\exp(t\log(u^L))$ for algebraic units $u$. In particular it is restricted analytic in $t\in\mathbb Z_p$ for fixed $y$.

Select the least slope for which $f=f_s(y,\cdot)$ is not identically zero on this disk, or use the constant zero test result when none exists. On the disk require every selected $f$ to be nonzero, and evaluate each original test on its selected $f$, retaining the constant answers. This defines the predicted sets for the strings. They are open in the disk and partition it except for finitely many zeros by Strassmann. The removed slope powers are $h$th powers at integer times.

For fixed $y$, the predicted answers agree with actual ones for all sufficiently large integer $t$ with $v_p(f(y,t))\le Lt/2$ for each selected expression. Indeed after division by the least slope power the remaining summands have valuation at least $Lt-O_y(1)$ by compactness. The ratio to $f$ thus differs from one by valuation greater than $2v_p(h)$, sufficient by Hensel. Near each zero $a$ on the disk the valuation of $f$ is a constant plus its multiplicity times $v_p(t-a)$ by the local power series expansion. Off such neighbourhoods the valuation is bounded. Hence the possible errors lie, up to a finite set, among times satisfying
$$
v_p(t-a)\ge c t-C
$$
for finitely many $a$ and some $c>0$. Two such times $t<t'$ for one $a$ have $t'-t\ge p^{ct-C}$ and therefore eventually at least double. This gives the logarithmic error bound.

## Why ordinary semialgebraic counting suffices

We use two facts from p-minimality, as in [Cluckers, Theorem 6 and the discussion of subanalytic structures](https://arxiv.org/abs/math/0206197). Unary sets definable in the restricted analytic field are semialgebraic, also in elementary extensions. The induced structure on tuples in the value group is Presburger. Both properties apply to the reduct with restricted exponential.

Thus for every fixed $y$ the predicted subsets of the time disk are semialgebraic, possibly with nonalgebraic parameters. A one-variable cell decomposition splits each into points and shells about centres $a$, with valuation $j=v_p(t-a)$ in an interval and in a residue class, and a fixed nonzero power coset condition on $t-a$. One can take centres in the disk for nonconstant valuations. For a centre outside it the valuation is constant and the power condition cuts out a finite union of balls. Each allowed shell is a bounded number of residue balls modulo $p^{j+C}$, with a constant number of unit residues by the power coset and Hensel lifting. Its integer count differs from length times Haar measure by a bounded amount. Up through $j\le\log_p N$ this costs $O_y(\log(2+N))$ in total. Deeper shells about one centre lie in a ball containing at most one integer of the interval and of expected count at most one. Individual points cause bounded error. The measures are rational geometric sums. Average over the progressions to get the claimed formula.

A nonempty predicted set contains a ball where all active valuations are constant. All sufficiently large integer times in that residue class have the required answer. Conversely an arithmetic progression implies positive lower density. This proves the progression criterion.

## Effective uniformity

By [Mariaule, Theorem 4.3](https://arxiv.org/pdf/1408.0900#page=16) under the stated hypothesis we can decide sentences of the restricted exponential ring. Field arithmetic is interpreted by fractions, and each constant $\log(u^L)/p$ is specified uniquely in $\mathbb Z_p$ by its restricted exponential. The choice of leading slope uses only a universal test on the disk. Hence all the predicted families are definable in this decidable language.

We explain why an effective analytic cell-decomposition algorithm is unnecessary. For a unary family $\Phi(y,t)$ enumerate semialgebraic formula templates $\psi(t,z)$ over the prime field with slots for all parameters. For each $y$ some template satisfies
$$
\exists z\ \forall t\ \big(\Phi(y,t)\leftrightarrow\psi(t,z)\big).
$$
A **finite** list suffices uniformly. Otherwise compactness would give an elementary extension and a parameter avoiding every template, contrary to p-minimality. Search for such a finite list by deciding the corresponding sentences. Keep the displayed equivalences as constraints on the auxiliary parameters, simultaneously for all strings and progressions.

Apply ordinary semialgebraic cell decomposition with parameters to these finitely many templates, intersecting with the time disk. The cell shapes above are uniform, with centres and interval endpoints depending definably on parameters. Alternatively enumerate finite lists of these shell and point descriptions with slots for centres, endpoints and coset representatives, checking disjointness, equality and coverage by the same decision procedure. Compactness again gives a finite list since ordinary cell decomposition holds in elementary extensions. For shells use fixed representatives of the finitely many power classes and split valuation indices modulo the power exponent. A nonempty shell range contributes a rational multiple of $p^{-j_0}$ minus the corresponding multiple at the first excluded index beyond the range, omitting that term for an infinite range. Here $j_0$ is the first allowed index. These indices are nonnegative with centres in the disk.

The possible tuples of indices satisfying all parameter constraints are definable in the induced value group, hence Presburger. Find a description by enumerating Presburger formulas and deciding equivalence, representing integers as valuations of nonzero field elements. This proves the representation. For optimization use the [one-unit argument, §4](../ExactVisitFrequenciesForPadicLinearDynamics/). After expansion one sorts exponents and separates clusters across gaps larger than the logarithm of the sum of absolute integer coefficients. The first nonzero cluster decides the sign. Compactifying exponents by infinity gives computable closure strata and rational extrema, with attainment tested on the original sets.

## A frequency with no algebraic witness

Take $p=3$, $M=\operatorname{diag}(4,7,1)$, starting points $(1,1,y)$ with $y\in1+3\mathbb Z_3$ and the target
$$
|x_1-13|_3\ne |x_2-x_3|_3 .
$$
Both $4$ and $7$ have difference from $1$ of valuation one. Consequently $t\mapsto4^t$ and $t\mapsto7^t$ map the disk bijectively onto $1+3\mathbb Z_3$, scaling distances by $1/3$. Put $a=\log_3(13)/\log_3(4)$. The two distances agree for every time if $y=7^a$. For any other $y$ they differ on a neighbourhood of $a$, giving positive frequency. Thus frequency zero forces that unique $y$.

If it were algebraic, the four logarithms would satisfy
$$
\log_3(y)\log_3(4)=\log_3(7)\log_3(13).
$$
The three logarithms of $4,7,13$ are linearly independent over the rationals by prime factorization and injectivity on principal units. Under [weak p-adic Schanuel for algebraic logarithms](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-conjectures-of-Leopoldt-and-Gross-Kuzmin-December-11-2026/build/main.tex#L205-L223), if the fourth logarithm is independent this equation is impossible. If it is a rational linear combination, substitution leaves a nonzero polynomial in the three independent logarithms, again impossible.
