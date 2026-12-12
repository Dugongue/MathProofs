# Exact visit frequencies for p-adic linear dynamics with one independent unit

**Status.** Unconditional written proof, including p=2. Initial points may be transcendental. The conclusions about frequencies differ from the separate question of infinitely many visits, since an infinite set of times may have frequency zero.

Let M be a matrix with algebraic entries diagonalizable over ℚ_p. Allow arbitrary valuations of its eigenvalues. Assume the multiplicative group of the unit parts p^(−v_p(λ))λ of nonzero eigenvalues has rank at most one modulo torsion. Let S and targets T₁,…,T_m be semialgebraic over algebraic parameters specified in ℚ_p by polynomials and isolating balls.

## 1. Results

Record at each time n the binary string of memberships of M^n y in the targets. For each string σ and **every** initial point y, its count in the first N steps satisfies

    count_σ(y,N) = N δ_σ(y) + O_y(log(2+N)),

where δ_σ(y) is rational. A string has positive density exactly when some infinite arithmetic progression consists of times carrying that string.

One can compute the whole set of simultaneous density vectors as y ranges over S. More precisely it is a finite union of images

    (n₁,…,n_k) ↦ c₀ + Σ_i c_i p^(−n_i)

of effectively given Presburger subsets of ℕ^k, with rational vector coefficients. Every attained vector has an algebraic starting point in S realizing it. For that point every string of density zero occurs only finitely often.

Consequently one can:

* decide arbitrary rational polynomial inequalities on the joint frequencies, including strict inequalities and equalities, for some or every starting point;
* compute exact rational suprema and infima of rational polynomial objectives on a nonempty source and decide attainment;
* decide whether some fixed starting point eventually avoids a specified collection of strings while satisfying prescribed frequency constraints.

## 2. Reducing trajectories to a single p-adic ball

Ignore time zero and split into finitely many progressions. As in the one-time orbit problem, a common power kills all torsion in the unit group and puts the remaining bases in 1+pℤ_p at odd p and 1+4ℤ₂ at 2. Take a multiplicative basis by algebraic-number unit computations. By diagonalization, semialgebraic elimination and expansion, every polynomial tested along one progression is a sum of p-powers in the time variable times Laurent polynomials in one nontorsion unit power. Refine progressions by all nonzero h-th-power predicates in the quantifier-free formulas, so each tested expression has the form

    F(t,y) = Σ_s p^{sLt} f_s(y,w^t)

with integer slopes and h dividing L. Constants from the translation are absorbed in the coefficients. The common unit w may be different after this refinement. In the rank-zero case only constants in place of w^t are needed, and all tests are eventually constant on each progression by the distinct valuations of distinct slopes. The parameter cases there are semialgebraic.

For rank one, split y by which f_s(y,X) vanish identically. This is semialgebraic. For any remaining expression select the smallest active slope and its polynomial f. Construct a predicted test on u in the ball

    B = 1+p^e ℤ_p,       e=v_p(w−1).

Use f(y,u) in place of the whole expression, requiring every selected polynomial to be nonzero. Identically zero expressions were evaluated separately. The resulting sets B_σ(y) are relatively open, semialgebraic, disjoint, and exhaust B up to finitely many points per y. Each factor p^{sLt} removed from a power predicate is an h-th power.

### Error bound even at transcendental starting points

Fix y. On the time set where v_p(f(y,w^t))≤Lt/2, the discarded terms after removal of the smallest slope are negligible for all sufficiently large t, since their valuations are at least Lt plus a constant depending on y. The ratio to the leading term differs from 1 by valuation greater than 2v_p(h), and Hensel's lemma preserves every required power test.

Factor the nonzero Laurent polynomial f(y,X) over a finite extension of ℚ_p, absorbing zero roots into a monomial. A failure of the displayed bound forces, for some root β and some c>0,C,

    v_p(w^t−β) ≥ ct−C.

Constant polynomials need no exceptional times. For two such times t<t′ associated to the same root, the isometry formula

    e + v_p(t′−t) = v_p(w^{t′}−w^t) ≥ ct−C

implies gaps at least p^{ct−C−e}. Beyond a fixed point such times at least double. This contributes O_y(log(2+N)) exceptional times in a prefix. The argument also covers exact coincidences. If y is algebraic these exceptions are finite: at every nonzero unit root use [Yu's effective p-adic logarithmic-form bound](https://doi.org/10.1515/FORUM.2007.009) on w^t/β−1 when nonzero, giving valuation O_y(log(2+t)). Nontorsion permits at most one exact hit per root.

## 3. Counting the predicted visits

The map t↦w^t is a homeomorphism ℤ_p→B with

    v_p(w^t−w^{t′})=e+v_p(t−t′).

Thus every ball in B corresponds to a residue class in ℤ_p, and normalized Haar measure on B pulls back to Haar probability on ℤ_p.

Apply [p-adic semialgebraic cell decomposition](https://ems.press/content/serial-article-files/43304#page=6) with y as parameters to each B_σ(y). It suffices to use the usual cells in u given by a centre a(y), bounds on j=v_p(u−a(y)) and a coset u−a(y)∈λ(ℚ_p^×)^h. Point cells have measure zero and at most one hit. The decompositions can be found by enumeration of semialgebraic formulas for the base partitions, centres and bounds and checking the cell identities by elimination. One may use the decomposition over the p-adic algebraic numbers, a p-adically closed field, and transfer its identities to ℚ_p.

In each nonpoint cell the permitted j form an interval cut by one congruence modulo h. Each permitted shell is a fixed number of balls of radius p^{−j−b}, with b depending only on the power subgroup: h-th powers of units contain 1+p^bℤ_p by Hensel's lemma and the angular part is a union of residue classes modulo p^b. Its normalized measure is a fixed rational constant times p^(−j). Shell indices have a uniform lower bound, because the shell lies in B and has measure at most one. For j≤e+⌈log_p N⌉ each ball contributes its expected count plus O(1) by the residue class description. There are O(log(2+N)) such shells. All larger j lie in a single smaller ball, with O(1) hits and O(1) total expected count. Summing and using §2 proves the asserted error and identifies the frequency as the average of the normalized measures over the progressions.

A nonempty predicted open set contains a ball where every selected leading polynomial has constant finite valuation. All sufficiently large times in the associated residue class therefore give actual hits. Conversely an infinite arithmetic progression has positive lower density. This proves the progression criterion even when exceptional sparse hits are present.

## 4. Computing all vectors and optimizing

The geometric sum of the shell measures is a rational linear combination of p to the negative first permitted index and, for a bounded interval, p to the negative next index after the last permitted one. Empty cells contribute zero. Shift indices by the uniform lower bounds and absorb the shifts into coefficients. The jointly possible index tuples as y varies in S form an effective Presburger set. Indeed existentially quantify y in the graph of the semialgebraic valuation constraints and use the induced Presburger structure on the value group. Equivalently one can enumerate Presburger descriptions and verify them in the field by interpreting each integer as the valuation of a nonzero field element. This proves the claimed representation, keeping all correlations among the cells.

For fixed integer indices the corresponding conditions on y are semialgebraic over algebraic parameters. Every nonempty such set contains an algebraic point by p-adic elementarity. Such points can also be enumerated. The finite-exception assertion of §2 applies to this representative, so density zero means only finitely many hits for it, simultaneously for every zero-density string. This proves the eventual-avoidance decision by setting the relevant densities to zero and imposing the other constraints.

For completeness, the sign of a fixed rational polynomial in the vector coordinates reduces after expansion to the sign of a finite sum Σ_j a_j p^(−L_j(n)), with fixed integral coefficients after clearing denominators and integral linear exponents. Sort the exponents by Presburger cases. Choose an integer gap g with p^g>Σ_j |a_j|. In each consecutive cluster of gaps at most g, split over the finitely many exact gaps. A nonzero cluster sum has magnitude at least p to the negative largest exponent of the cluster, by integrality. The following clusters together have strictly smaller magnitude. Hence the sign is decided by the first nonzero cluster, a Presburger test.

Finally compactify each exponent coordinate by ∞ with p^(−∞)=0. The closure of a Presburger set is computable stratum by stratum: for the proposed infinite coordinates require that for every integer B there is a tuple with all those coordinates above B and the other coordinates fixed. This is again Presburger. The continuous polynomial objective attains its extremes on the resulting finite union of compact images. Every such value is rational. Enumerate the finite tuples on the strata, testing by the sign procedure whether any larger or smaller value exists. The true extrema are reached by this enumeration. Testing equality on the original sets decides attainment.
