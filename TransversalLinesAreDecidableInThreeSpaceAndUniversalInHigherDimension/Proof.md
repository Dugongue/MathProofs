# Proofs

Status: PROVED (unaudited), apart from the item marked CONDITIONAL and the open questions.

Notation. K is a field. A partial r × n matrix A has prescribed entries A_ij for (i, j) in a set E. For a column j put J_j = {i : (i, j) ∈ E}. Let c_j ∈ K^r be the vector with coordinates A_ij on J_j and 0 elsewhere, and D_j = span{e_i : i ∉ J_j}. COMPL_2(K) asks for a completion of rank ≤ 2. ROWS_r(K) is COMPL_2(K) restricted to r rows. POLY(K) is solvability of integer polynomial systems over K. Lines in P^{r−1} = P(K^r) are 2-planes P ⊂ K^r.

## 1. The dictionary (Result 1)

**Theorem 1.** A has a completion of rank ≤ 2 over K iff there is a 2-plane P ⊂ K^r with c_j ∈ P + D_j for every column j.

*Proof.* (⇒) Let N be a completion of rank ≤ 2, and let P be a 2-plane containing its column space (enlarge if the rank is < 2). The j-th column a_j of N lies in P and agrees with c_j on J_j, so c_j − a_j ∈ D_j and c_j ∈ P + D_j. (⇐) Write c_j = p_j + d_j with p_j ∈ P and d_j ∈ D_j. The matrix N with columns p_j has rank ≤ 2. Its entries on J_j are those of c_j, since d_j vanishes there. ∎

**Schubert form.** Let Λ_j = P(⟨c_j⟩ + D_j) and Δ_j = P(D_j). If c_j ∉ D_j (the column has a nonzero prescribed entry), then c_j ∈ P + D_j iff P ∩ (⟨c_j⟩ + D_j) ⊄ D_j. So the line ℓ = P(P) meets Λ_j at a point outside Δ_j. The set of such lines is the difference of two Schubert varieties for the flag Δ_j ⊂ Λ_j, a Schubert cell (locally closed). If c_j ∈ D_j, the column imposes nothing. Every Schubert variety of Gr(2, r) is a linear section in the Plücker embedding. So the solution set is a constructible subset of Gr(2, r) whose pieces are open in linear sections.

For a column with |J_j| = 3, Λ_j has codimension 2 and the closed condition is one Plücker-linear equation. If the column's rows are i, k, l, it is c_i p_{kl} − c_k p_{il} + c_l p_{ik} = 0 (expand det[u_i u_k u_l]-type minors of the r × 3 matrix [U | c_j]).

## 2. Universality (Results 2 and 3)

**Result 2.** By RankTwoCompletionAndTheUnitsOfTheRing, Theorem 2 and Corollary 4, for every field K with at least 8 elements COMPL_2(K) and POLY(K) are polynomial-time equivalent, with prescribed entries in {0, 1}. Theorem 1 is a polynomial-time translation in both directions. So the transversal-line problem with 0/1 vectors c_j is polynomial-time equivalent to POLY(K). The consequences are then the known status of POLY(K):
- ℚ (Bhargava–Burungale 2611.16130);
- every number field (Bhargava–Burungale 2612.08971 with abc over K, Alpöge statements 5–6). The implication "abc over K ⇒ ℤ Diophantine in K" is theirs;
- F_q(t) (Pheidas for odd q, Videla for q even), and global function fields (Shlapentokh, Eisenträger), as cited;
- ℚ(t) and ℝ(t) (Denef);
- ℝ (∃ℝ-complete, since POLY(ℝ) is the existential theory of the reals; the reduction is polynomial time);
- ℂ(t): equivalent to the open H10(ℂ(t)).

**Result 3.** Over ℚ, RankTwoRationalMatrixCompletionIsUndecidable (GenericGadgets, Theorem A′) gives one fixed partial matrix pattern P(α, β) with two varying integer entries whose rank-2 completability is Σ⁰₁-complete. The same construction applies to every infinite field of characteristic ≠ 2. It applies in particular to a number field K, for a fixed parametric system that is Σ⁰₁-complete over K (ℤ Diophantine in K composed with a universal Diophantine family over ℤ). Let N(K) be the number of rows of the resulting pattern. By Theorem 1, the transversal problem in P^{N(K)−1} for this one configuration, with the parameter in two prescribed coordinates, is Σ⁰₁-complete. ∎

## 3. Row reduction (Result 4)

**Theorem 4.** Let K be computable. From an r-row instance A one computes finitely many pairs (m, Y), each with m ≤ r − 3 and Y ⊆ A^m a constructible set (a finite union of sets {f_1 = ⋯ = f_s = 0, g ≠ 0} with f, g ∈ K[x_1..x_m]). A is completable iff some Y has a K-point.

*Proof.* We use the factorisation form. A completion N of rank ≤ 2 is N = U Wᵀ with U ∈ K^{r×2} and W ∈ K^{n×2}. P = column space of U. Write u_i ∈ K² for the rows of U. Right multiplication of U by g ∈ GL_2(K) does not change P, so U matters only up to GL_2(K).

*Step 1 (guesses).* Guess the set Z of zero rows of U. Row i can be zero only if every prescribed entry in row i is 0; delete such rows. For the other rows write u_i = λ_i ũ_i, where ũ_i is a fixed representative of a point x_i ∈ P¹(K) and λ_i ∈ K*. Guess the partition of the remaining rows into classes of equal points. Guess whether there are at least three classes.

*Step 2 (normalisation).* If there are at least three classes, choose three of them (a guess). PGL_2(K) is sharply 3-transitive on P¹(K), so after acting by g ∈ GL_2(K) these points are ∞ = [1:0], 0 = [0:1] and 1 = [1:1]. The other classes give m ≤ r − 3 points. Guess which of them equal ∞ (none, by the partition) and use the affine chart x ↦ [x:1] for the rest. If there are at most two classes, normalise them to ∞ and 0. Then there are no free points (m = 0).

*Step 3 (scales are linear).* With μ_i = 1/λ_i, column j is solvable iff there is w ∈ K² with ũ_i · w = A_ij μ_i for all i ∈ J_j. Let B_j(x) be the |J_j| × 2 matrix with rows ũ_i. Its entries are polynomials (of degree ≤ 1) in the free points. The condition is

  diag(A_ij)_{i ∈ J_j} μ_{J_j} ∈ column space of B_j(x),

which for fixed x is a linear condition on μ. So the admissible μ form a linear subspace W(x) ⊆ K^{r′} (r′ = number of nonzero rows). We need μ ∈ W(x) with every μ_i ≠ 0, and equality and inequality of points as guessed. K is infinite (for finite K enumerate). So such μ exists iff W(x) is not contained in any coordinate hyperplane {μ_i = 0}.

*Step 4 (constructibility).* W(x) is the kernel of a matrix M(x) whose entries are polynomial in x: stack, for each column, the equations "orthogonal to the left kernel of B_j(x)", using the rank strata of B_j(x). "W(x) ⊄ {μ_i = 0}" says that some vector of W(x) has μ_i ≠ 0. On each stratum where rank M(x) is constant this is a minor condition, and the strata are cut out by vanishing and nonvanishing of minors. So the set Y of x satisfying all guessed conditions is constructible, and an explicit description is computable. Each step is reversible: a K-point x of Y together with a μ ∈ W(x) with nonzero coordinates gives U, and then w_j gives W. ∎

## 4. Three-space (Results 5 and 6)

**Result 5.** For r ≤ 4 the sets Y of Theorem 4 lie in A^m with m ≤ 1. A constructible subset of A¹ is either finite or cofinite. A cofinite subset of an infinite field has K-points. A finite one is a set of roots of computable polynomials, and we must decide whether one of them lies in K. This is possible by hypothesis: number fields (factorisation), finite fields, F_q(t) and ℚ(t) (factorisation over computable fields with a splitting algorithm), real algebraic numbers. For r ≤ 3, m = 0 and only linear algebra remains. ∎

**Result 6 (arbitrary flags in P³).** Let K be a number field and let each condition be a Schubert cell in Gr(2,4) for an arbitrary K-rational flag: the line meets a given subspace, possibly with an excluded smaller subspace. The closure of each cell is a linear section of the Klein quadric G = Gr(2,4) ⊂ P⁵. So the solution set is X = (G ∩ L) ∖ (Z_1 ∪ ⋯ ∪ Z_t), with L linear and each Z_k ∩ L a linear section of G.

The variety G ∩ L is either a linear space (L ⊂ G) or a quadric hypersurface q = 0 in L. Decompose:
- Rank of q ≥ 3: the quadric is geometrically irreducible. If it has a smooth K-point it is K-rational and its K-points are Zariski dense, so X(K) ≠ ∅ iff X is nonempty geometrically (Gröbner bases). Whether a smooth K-point exists is decided by Hasse–Minkowski. Otherwise the K-points lie in the vertex, a K-linear space, and we repeat inside it.
- Rank 2: two hyperplanes of L, either both K-rational (two linear spaces) or conjugate (K-points in their intersection, a linear space).
- Rank 1: one hyperplane.

On a K-linear space the K-points are dense, so nonemptiness of an open subset is geometric. ∎

## 5. Four-space (Results 7–9)

**Result 7.** For r = 5 the sets Y lie in A^m with m ≤ 2. Let K be a number field. Compute the Zariski closure of each Y. If it is A², then Y contains a nonempty open subset of A², which has K-points. Otherwise Y is a finite union of finite sets and of open subsets V ⊆ D of plane curves D. For each D:

- If D is not geometrically irreducible, D(K) lies in the intersection of D with a Galois conjugate component, a computable finite set.
- If D is geometrically irreducible, compute its geometric genus g and a smooth projective model D̃ with the birational map, together with the finite set S of singular points and of points at infinity. Points of V(K) outside S correspond to K-points of D̃ outside a computable finite set T. Points in S are checked directly.
  - g = 0: D̃ is a conic. It has a K-point iff it is locally soluble everywhere (Hasse–Minkowski), and then D̃(K) is infinite. So V(K) ≠ ∅ iff D̃(K) ≠ ∅ or a point of S works.
  - g ≥ 2: Alpöge statements 14–15 (effective Mordell for plane curves) give an explicit bound for the height of every K-point of D. Enumerate them all and check membership in V.
  - g = 1: ask the oracle GO(K) whether D̃(K) ∖ T ≠ ∅.

So ROWS_5(K) ≤_T GO(K). ∎

**Result 8 (CONDITIONAL).** If Ш(E/K) is finite for every elliptic curve E/K, then descent (Manin) decides whether a genus-one curve C/K has a K-point and computes generators of Jac(C)(K). If C has a point, C(K) ∖ T is nonempty iff the rank is positive or one of the finitely many points (torsion translates) avoids T. So GO(K) is decidable and ROWS_5(K) is decidable. The same holds under the weaker hypothesis that the genus-one layer degree g_K (GenusOneLayerTuringEquivalencesAndHypothesisLadder) is 0.

**Result 9.** ROWS_4 is decidable (Result 5), so r*(ℚ) ≥ 5. Result 3 gives r*(ℚ) ≤ N(ℚ). If GO(ℚ) is decidable, Result 7 gives r*(ℚ) ≥ 6. ∎

**Remark (genus ≥ 2 may not occur).** Every curve component of a linear section of Gr(2,5) has geometric genus ≤ 1. A one-dimensional component of L ∩ Gr(2,5) forces dim L ≤ 4. If dim L = 4 and the intersection is proper, it is arithmetically Cohen–Macaulay of degree 5 and arithmetic genus 1. Hence it is connected, and the geometric genera of its components sum to at most 1. If dim L ≤ 3, the restricted Plücker quadrics cut the curve inside a complete intersection of two quadrics of P³, or it is a line or conic. But the curves D in Result 7 are images of pieces of X that may have higher dimension. So we use Alpöge 14–15 rather than this remark to make the reduction unconditional in genus ≥ 2.

## 6. Why P⁴ is not obviously GO-hard (open question 1)

Take five columns with |J_j| = 3 and complementary pairs {a_j, b_j}. Each column gives a decomposable 2-form ω_j = α_j ∧ β_j that vanishes on the plane Λ_j ⊃ ⟨e_{a_j}, e_{b_j}⟩. Let Ω = span(ω_j). If dim Ω = 5 and the section is proper, the closure of the solution set is C = {P : ω(P) = 0 for all ω ∈ Ω}, a codimension-5 linear section of Gr(2,5): a genus-one normal quintic. The decomposable forms in P(Ω) form the dual section C′ = P(Ω) ∩ Gr(2, V*), for general Ω another genus-one quintic (we expect, but have not checked, that it has the same Jacobian). It has the five K-points ω_j, so C′ is a trivial torsor.

Conversely, cyclic pairs {1,2}, {2,3}, …, {5,1} let any five general decomposable forms be written in this coordinate shape: take e_i spanning Λ_{i−1} ∩ Λ_i. So the coordinate P⁴ problem covers exactly the quintics C whose dual C′ has five K-points in general position. If the class of C in H¹(K, E) is a fixed multiple of the class of C′ prime to 5, then every such C has a K-point. The P⁴ question would then become: is rank E(K) > 0, or does a torsion point avoid a finite set? This is still the rank problem, so it gives no unconditional decision. We have not determined the torsor relation, so the question stays OPEN.
