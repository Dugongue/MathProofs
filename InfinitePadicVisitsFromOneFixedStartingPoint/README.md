# Infinite p-adic visits from one fixed starting point, including nonunit eigenvalues

**Status.** Unconditional written proof. This addresses the infinite-visit part of the nonunit question in *PadicMultipleReachabilityMeetsFourExponentials*. It does not require an effective Subspace theorem, Vojta or p-adic Schanuel.

## 1. Statement

Fix a prime p, including 2. Let M be an algebraic matrix diagonalizable over ℚ_p. Assume that the group of normalized units p^(−v_p(λ))λ from its nonzero eigenvalues has rank at most one modulo torsion. Valuations of the eigenvalues are unrestricted. Let S and T₁,…,T_m be p-adic semialgebraic sets with algebraic parameters specified by polynomials and isolating balls.

**Theorem.** One can decide whether **one fixed y∈S** satisfies

    M^n y ∈ T_j for infinitely many n≥0, for each j.

The visits to different targets need not be simultaneous. In the positive case a point can be given by an algorithm computing its p-adic digits. One cannot in general require an algebraic witness.

The proof separates exact equations by Skolem–Mahler–Lech. It then computes the accumulation sets of the remaining open conditions by testing balls with algebraic centres. A finite descent in semialgebraic dimension makes the same starting point work throughout.

## 2. A uniform test on balls

We need the following fact. Let w be an algebraic nontorsion element of 1+pℤ_p, or of 1+4ℤ₂ when p=2. For a semialgebraic formula Φ(a,q,u) over algebraic parameters one can construct a semialgebraic formula R(a) such that for every **algebraic** tuple a in ℚ_p,

    R(a) ⇔ Φ(a,p^n,w^n) holds for infinitely many n≥0.

The same applies with u omitted. No assertion about this equivalence at transcendental a is made.

By effective Macintyre elimination, write Φ as a Boolean combination of polynomial zero tests and nonzero h-th-power tests. Split n=b+Lt with L divisible by every h. For a given tested polynomial its value now has the form

    Σ_s p^(sLt) f_s(a,(w^L)^t)

in increasing integer slopes s, with polynomial f_s. Negative powers can be cleared before elimination using the nonzero domains. Split the parameter space by which f_s(a,X) vanish identically in X. These are algebraic coefficient tests. Settle identically zero expressions directly.

For fixed algebraic a and a nonzero leading f, the value f(a,(w^L)^t) vanishes at most finitely often and otherwise has valuation O_a(log(2+t)) from above. Factor the univariate polynomial over algebraic numbers. A nonzero root β of valuation zero uses [Yu's p-adic logarithmic-form estimate](https://doi.org/10.1515/FORUM.2007.009) for (w^L)^t β^{-1}−1. Other roots give constant valuations. Nontorsion guarantees at most one equality per root. The omitted terms after removal of the smallest slope have valuations at least Lt plus a constant. Thus eventually the entire expression is nonzero and its ratio to its first term is an h-th power for every required h by Hensel's lemma. The removed power of p is itself an h-th power.

For this residue b require all retained leading polynomials to be nonzero at a common u, and impose the original Boolean tests on their values. This is open in u. Quantify u over the semialgebraic ball 1+p^{v_p(w^L−1)}ℤ_p. The sequence (w^L)^t is dense there by the logarithm and exponential isometries, and every nonempty relative open set is visited infinitely often. Taking the disjunction over b constructs R. With the unit absent the same argument uses constant leading terms. Crucially no threshold depending on a has to be placed in R.

## 3. Removing pointwise equations

By diagonalization and passage to progressions, the visit formula at positive times becomes semialgebraic in y,p^n,w^n with n now the progression index. Indeed a common positive power kills the finite torsion and puts all unit parts in the logarithm neighbourhood of §2. A multiplicative basis of the resulting group is effective by standard number-field unit algorithms. Zero eigenvalues disappear after time zero.

For each target choose a progression and one disjunct of a quantifier-free formula which should hold infinitely often. Take the finite disjunction over these choices. Split all polynomial tests into zero and nonzero cases, so each chosen disjunct consists of equalities and open conditions. Each equality at fixed y has the form

    Σ_{a,b} c_{ab}(y)(p^a w^b)^n = 0,

with like terms combined. Distinct bases have no quotient a root of unity, by valuation and nontorsion. Thus the [Skolem–Mahler–Lech theorem](https://pub.math.leidenuniv.nl/~evertsejh/dio14-9.pdf) in characteristic zero implies that infinitely many hits force all the coefficients to vanish at y. This applies to arbitrary y∈ℚ_p, including transcendental y. Conversely those coefficient equalities suffice for every time. Include the condition y∈S in each visit formula before this splitting.

We are left with a closed algebraic set X of simultaneous coefficient zeros and open semialgebraic conditions A_{j,n} in y for the various targets, each given uniformly using p^n,w^n. We seek a point of X lying in infinitely many A_{j,n} for every j.

## 4. Effective accumulation and dimension descent

For any closed semialgebraic X obtained in the procedure put

    D_j(X) = ⋂_{N≥0} closure_X( ⋃_{n≥N} (X∩A_{j,n}) ),
    D(X)   = ⋂_j D_j(X).

We claim that these closed sets are effectively semialgebraic over algebraic parameters. Use the basic clopen balls B(c,b)=c+bℤ_p^d for b≠0. Apply §2 to the formula

    ∃ z∈X∩B(c,b) with z∈A_{j,n},

taking a=(c,b). It supplies a semialgebraic test R_j(c,b) correct on all algebraic ball parameters. Then

    y∈D_j(X) ⇔ y∈X and ∀c,b (b≠0 and y∈B(c,b) ⇒ R_j(c,b)).

Here is the point that allows the unrestricted quantifier. Every ball has rational representatives c₀,b₀. All algebraic representatives of that same ball give the same answer by §2. The property B(c,b)=B(c₀,b₀) is semialgebraic over rational parameters. If a conflicting representative existed, the nonempty semialgebraic discrepancy set over algebraic parameters would contain an algebraic point, a contradiction. This last fact follows from model completeness of p-adically closed fields, or from taking a small elementary subfield of p-adic algebraic numbers via Henselization. Thus the test is correct on all balls even though the original parameter lemma was only asserted at algebraic inputs.

If D(X) is empty, reject. If it has nonempty relative interior U in X, each tail union in the definition is relatively open and dense on U. The Baire theorem applies since U is open in the closed, complete metric space X. The intersection of the countably many tails over all j,N is nonempty there. Accept.

Otherwise replace X by D(X). Every successful point survives this replacement, and every point successful on the smaller set is successful on the larger. If nonempty, the replacement strictly lowers semialgebraic dimension, since a semialgebraic subset of equal dimension contains a nonempty relatively open set by p-adic cell decomposition. The empty and relative-interior tests are first-order. Hence iteration terminates.

In the accepting case the Baire argument can be made effective. Start with a rational ball meeting X whose intersection with X lies in U. Cycle through targets, increasing the required time lower bound. Search for a later time and a nested rational clopen ball of smaller radius meeting X and contained relative to X in that time's open condition. Density and openness ensure success at every step. All tests are semialgebraic and radii can be forced to tend to zero. Completeness yields the requested computable point.

## 5. Why algebraic starting points do not suffice

Take M=diag(w,p,1), S={(1,1,y):y∈ℤ_p} and target

    |x₁−x₃|_p < |x₂|_p.

The visits require |w^n−y|_p<p^(−n). In the ball 1+p^{v_p(w−1)}ℤ_p the union of these open balls for n≥N is dense for each N, by density of the tail of w^n. Their limsup is therefore residual there. Yet for every algebraic y the same logarithmic-form bound as in §2 gives at most finitely many visits. This example also precludes replacing the proof by an enumeration of algebraic source points.
