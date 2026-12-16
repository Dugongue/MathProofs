# Simultaneous archimedean and arithmetic conditions

Fix a finite abelian $E/K$, $n=[E:K]$, and start at $m$ with $E\subset L_m$. For $x\in L$ of normalized trace one over $K$, $L\supset E$, put
$$
b_E(x)=\frac{\operatorname{Tr}_{L/E}x}{[L:K]}.
$$
This has ordinary trace one and is unchanged on passing to a larger ambient field. We impose arithmetic conclusions at **each block** of [The exact number of marks](Optimal.md), without changing its matrix, its number of marks or its limiting assertions.

## Theorem

Each row $x$ of the block may be required to satisfy the following. Write $b=b_E(x)$, $b_T=\operatorname{Tr}_{E/T}b$ for $K\subseteq T\subseteq E$.

* All conclusions of [Linear bounds](Short.md), §4, hold for these $b_T$. In particular sums have the sharp positive power thresholds and products admit the stated independent exponents.
* The exact value $b$ starts an infinite trace-coherent system as in [Simultaneous Laurent products](Infinite.md), with $E$ as its specified finite region. The systems for the rows can be chosen together so that the cofinite exponent conclusion there holds even for products **mixing different rows**. As there, choose the primal side throughout or the dual side throughout. Index the exponent sets by row and normalized form.

The same assertions hold for one normalized mark at the end of a single increment in [Deforming every embedding](Absolute.md). In this case, after the archimedean approximation one may simply append at most $2(n-1)$ primes, or $n$ in the cyclic case $n>1$, with arbitrarily small further error. No additional primes are needed for $n=1$ in this single-mark assertion.

In a cofinal sequence take $E$ to increase through any exhaustion. Then at every sufficiently late stage the finite assertions hold for **every subfield of any given finite abelian extension**. A separate infinite extension of the trace data is provided at each stage. There is no assertion of trace coherence between successive approximants.

## 1. Which local tests are needed?

Work first with one row. Use the finitely many split test primes and open conditions of [Linear bounds](Short.md), §4. Include also the following conditions, one prime for each distinct new translated normalized form in [Simultaneous Laurent products](Infinite.md), §1, at the first step $K\subset E$. For each side separately arrange that form to have valuation one, with all the other forms of that side units. These extra conditions can be imposed with **every resolvent a unit**.

Indeed in split coordinates of trace one, a chosen nonconstant form with coefficient function $q$ of mean one can be set to zero while avoiding all other distinct zeros and all resolvent zeros. The forms are pairwise nonproportional after the identifications in that proof. A nontrivial resolvent cannot be proportional to this form, since its coefficient function has mean zero. These assertions persist on the affine hyperplane, because a linear form vanishing everywhere on the trace-one hyperplane vanishes identically. Choose algebraic coordinates there and an algebraic trace-zero direction increasing the chosen form at rate one. Perturb by $p$ times that direction at a sufficiently large split prime $p$. For tests on the dual side do this in dual coordinates and take the dual back. In unnormalized resolvents duality is inversion with index reversal, so this preserves units and the residue templates are algebraic and fixed before choosing $p$.

For several rows impose the separating tests for one row at a time, using distinct primes. At its separating prime require the forms of every other row on that side to be units as well. Generic trace-one vectors with all resolvents nonzero suffice, by avoidance of finitely many proper hyperplanes, using dual coordinates where appropriate. At tests for sharp thresholds and powers use identical prescriptions on every row. All vector prescriptions are modulo finite powers of $p$. The only positive depth required for nontrivial resolvents is the common depth of §4 of [Linear bounds](Short.md). For a single mark that article applies directly with the additional finite templates, proving the asserted cost. Its error bound holds at every embedding by the house estimate of [Deforming every embedding](Absolute.md).


## 2. Independent tests at successive marks

We now strengthen the block conclusion to **both** sides of the sharp threshold theorem, as in [Linear bounds](Short.md), §5. The single-mark cost for this strengthening is $3(n-1)$, or $n+1$ in the cyclic case $n>1$, by [Simultaneous Laurent products](Infinite.md), Theorem 2. We explain how to keep the different rows independent even at the separating primes. The argument below has no bound on the number of primes used during archimedean approximation.

At a separating prime prescribe unit template resolvents for every constituent mark, mapping by $\Gamma$ to the desired rows. For each nontrivial frequency the linear map has full row rank over $K$ by the basis construction. Its kernel contains $(q_j)_j$ with no zero entry. Thus any given algebraic right hand side has algebraic lifts with all coordinates nonzero, by avoiding finitely many values on a line. Lift subsequent corrections to the desired finite precision by a fixed right inverse. Outside finitely many primes the chosen coordinates are units and the right inverse and $\Gamma$ are integral. Trivial coordinates stay one. At every power test use the same prescriptions on every constituent mark, so all rows meet that test by the row sums.

Start with the normalized trace of $a_m$. For each successive mark prescribe the ratio of its desired resolvents to the preceding ones, beginning with those of $a_m$. The first ratio is a unit template or has the indicated common positive or negative depth. Every subsequent ratio is a unit template, equal to one at the common power tests. Use [Linear bounds](Short.md), §§1 and 5, for every step with all these finitely many algebraic leading arrays. Take sufficient extra precision before division at nonzero depths. More explicitly, work first with exact local targets and their ratios, then approximate the finitely many factors so closely that all products satisfy the open conditions. All splitting data, including the normal closure of $L_m$, can be specified before choosing the test primes. Take them outside the support of $m$ and the discriminant of $K$, and large enough for all exclusions. At each step the factors realizing the prescribed ratio can have arbitrarily large norms, hence arbitrarily small total reciprocal norm.

## 3. Keeping congruences during large deformations

The archimedean target is still on the **original** $X_m$. We must also realize specified reciprocal sums in each class of $G_m$ while leaving the resolvents on $\operatorname{Gal}(E/K)$ unchanged to the chosen precisions. For $n>1$ choose a nonzero rational $c$ so that
$$
1+c(Z^n-1)
$$
has $n$ simple nonzero roots. Include them in the splitting data. No root is one. For all test primes match these roots in any order to $n$ positions. For each class $h\in G_m$ use groups of $n$ fresh primes in that same class whose norms match these positions modulo the test prime powers. On every lower frequency, writing $z=\chi(h)^{-1}$, the multiplier of such a group is congruent to
$$
\prod_i\frac{t_i-z}{t_i-1}=1+c(z^n-1)=1.
$$
The Chinese remainder theorem and Chebotarev allow the choices since the test primes are unramified in the normal closure of $L_m$, as in [Linear bounds](Short.md), §3. The first position alone supplies divergent reciprocal sums. Choose finitely many first positions to approximate each prescribed sum, then complete each group with primes so large that their total further contribution is arbitrarily small. No loss of precision accumulates in products of units congruent to one. For $n=1$ use unrestricted primes.

All these primes can be taken above a common cutoff and disjoint across steps. The bounded extra lists for the prescribed ratios do not affect the limits in Lemma 1 of [Deforming every embedding](Absolute.md). For strict growth and absolute primitivity use that article's Lemma 2 with its splitting field enlarged to contain the normal closure of $E$. Such primes have trivial Frobenius on $E$, so do not affect any test. The normality repairs in [The exact number of marks](Optimal.md) may also use primes splitting in $E$. Indeed every character from $E$ already survives by the tests, and any other offending character is nontrivial on the kernel of restriction to $E$. The resulting tuples have all the desired properties.

## 4. Mixed Laurent products

At the starting level the separating primes give joint multiplicative independence modulo torsion of all the distinct translated normalized forms, indexed also by row, on each side separately. Ignore the constant one. At every later step of [Simultaneous Laurent products](Infinite.md) perform the construction on the product of the trace fibers for the rows. Distinct new forms in different rows depend on disjoint variables and are nonconstant, so the same valuation-one hyperplane argument separates them. Require all old values to be units at the fresh primes as before. The dual fiber isomorphisms act separately in each row. All other conditions are already imposed on one row at a time. This proves the required joint independence by considering the last stage of a relation.

The polynomial argument of §§3–4 there uses only this independence and the field attached to each factor. In particular, even if several rows contribute the same field, assigning identity deltas to the free factors still restricts the fixed product to the subgroup fixing the compositum of the free fields. Thus the entire argument, including cofinite exponent sets and the finite-exception result for two singleton factors, holds with row indices attached. $\square$
