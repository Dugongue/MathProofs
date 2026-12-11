# Proofs

Conventions. P is a finite point set in a plane over a field F. For F ordered, p, q ∈ P are *visible* if no point of P lies in the open segment (p, q). V(P) is the visibility graph. A line is *ordinary* if it contains exactly two points of P, and *3-rich* if it contains exactly three. P is in *general position* if no three of its points are collinear.

## 1. Status and the correction (S, C)

Each line of the status table in README.md was checked in the paper named there. In particular:
- arXiv 0904.0262 (Abel, Ballinger, Bose, Collette, Dujmović, Hurtado, Kominers, Langerman, Pór, Wood), §1.4. It states that Kára et al. proved k ≤ 4 and that Addario-Berry et al. proved (5, 4). Its Theorem 3 says that, for every ℓ ≥ 2, every finite set of at least ES(f(ℓ)) points has ℓ collinear points or a 5-hole. Here ES is the Erdős–Szekeres function and f(ℓ) is an explicit function printed there. Theorem 5 deduces the conjecture for k = 5 and all ℓ: the corners of a minimum-area 5-hole inside a 5-hole are pairwise visible.
- arXiv 2608.19468 (Bonnet), Theorem 1: every finite set of at least 10^{11055931} points has 4 collinear points or 6 pairwise visible points. It relies on Theorem 2 there, due to Hujter and Kisfaludi-Bak (arXiv 1410.7273): 2311 points force 4 collinear points or χ(V(P)) ≥ 6.
- arXiv 2609.25727, Theorem 1.1: for every fixed H with χ(H) ≤ 5, large sets with no 4 collinear points contain H in V(P). The abstract adds the case χ(H) = 6 with a colour-critical edge, and 7 points with at most one non-visible pair.

So the prompt's three proposed targets are settled or superseded: (6, 4) by Bonnet, (5, 5) by Abel et al., and N(5, ℓ) by Barát et al. (Θ(ℓ²)).

## 2. T1: general position over any field

**Theorem T1.** Let F be any field, ℓ ≥ 3, and P ⊂ F² with |P| = n and no ℓ collinear points. Then P has a subset in general position of size s ≥ √(2n/(ℓ − 1)).

*Proof.* Let S ⊆ P be inclusion-maximal in general position, with s = |S|. Take x ∈ P \ S. By maximality S ∪ {x} has three collinear points, and they must include x, so x lies on a line through two points of S. Each of the C(s, 2) lines spanned by S contains at most ℓ − 1 points of P, hence at most ℓ − 3 points of P \ S besides the two in S. Therefore

  n − s ≤ (ℓ − 3)·s(s − 1)/2.

For ℓ = 3 this gives s = n. For ℓ ≥ 4 it gives n ≤ s + (ℓ − 3)s(s − 1)/2 ≤ (ℓ − 1)s²/2, since s + (ℓ − 3)(s² − s)/2 ≤ (ℓ − 1)s²/2 ⇔ (5 − ℓ)s ≤ 2s², which holds for all s ≥ 1 and ℓ ≥ 4. ∎

(The count only uses that two points span one line, so it holds in every projective plane, Desarguesian or not.)

## 3. T2, T2′: the ordinary-line analogue fails

Let C be an irreducible plane cubic and let G be a finite subgroup of its group of nonsingular points, with the group law normalised so that three points of C (with multiplicity) are collinear iff they sum to 0. Two models are used:

- **Elliptic.** E: y² = x³ + 1 over ℝ (or any smooth cubic over ℂ), with origin the flex O at infinity. E(ℝ) is connected, so E(ℝ) ≅ ℝ/ℤ, and for every n the n-torsion of E(ℝ) is cyclic of order n. Over ℂ, E(ℂ) ≅ (ℝ/ℤ)² also contains ℤ/n.
- **Cuspidal.** C: y = x³ in the affine plane over a field F. For t₁ ≠ t₂ the line through (t₁, t₁³) and (t₂, t₂³) is not vertical. If it is y = mx + c, the abscissas of its meets with C are the roots of x³ − mx − c, whose sum is 0 in every characteristic. So the third meet has parameter t₃ = −t₁ − t₂, counted with multiplicity, and three distinct points of C are collinear iff t₁ + t₂ + t₃ = 0. Take G = (F_q, +), i.e. all q affine points of C over F_q.

**Lemma 3.1.** Let P = G (embedded in an affine chart, after a projective change of coordinates moving a line that misses G to infinity, in the elliptic case). Then P has no 4 collinear points. For distinct a, b ∈ P the line ab is ordinary iff b = −2a or a = −2b. Otherwise it is 3-rich, with third point −a − b.

*Proof.* A line is not a component of the irreducible cubic, so it meets C in at most 3 points counted with multiplicity. That gives no 4 collinear points. The line ab meets C in a, b, c with a + b + c = 0, counted with multiplicity, so c = −a − b ∈ G. The points of P on ab are exactly a, b, c. This is two points iff c ∈ {a, b}, i.e. iff 2a + b = 0 or a + 2b = 0. Projective changes of coordinates preserve collinearity, so they preserve these counts. ∎

Let Γ be the graph on P whose edges are the ordinary pairs. Put f(x) = −2x. By Lemma 3.1, {a, b} ∈ E(Γ) iff b = f(a) ≠ a or a = f(b) ≠ b. Orient each edge as x → f(x), choosing either orientation if both hold. Then **every vertex is the tail of at most one edge**, because f(x) is unique.

**T2′.** |E(Γ)| ≤ n − 1: each edge has a tail, each vertex is the tail of at most one edge, and f(0) = 0 is not an edge. Γ has no K₄: a K₄ needs 6 edges inside a 4-set, but the edges inside the set have their tails inside the set, so there are at most 4. Neither argument uses 3 ∤ n. ∎

**T2.** Suppose |G| is coprime to 3. A triangle {a, b, c} in Γ needs 3 distinct edges with tails in {a, b, c}, one tail at each vertex. So f restricts to a fixed-point-free self-map of {a, b, c}. If f swapped two of the points, the edges {a, f(a)}, {b, f(b)} would coincide and only 2 distinct edges would be left. So f is a 3-cycle and f³(a) = a, i.e. −8a = a, i.e. 9a = 0. Since |G| is coprime to 3, a = 0. But f(0) = 0, a contradiction. So Γ is triangle-free. ∎

Instances:
- ℝ: G = n-torsion of E(ℝ), for every n with 3 ∤ n.
- ℂ: the same with E(ℂ).
- F_q with gcd(q, 3) = 1: the cuspidal model, G = F_q, n = q. Here 9a = 0 forces a = 0 because the characteristic is not 3.
- F_{3^m}: in the cuspidal model f(x) = −2x = x, so no pair of distinct points is ordinary. Every line through two of the 3^m points is 3-rich: the set is a Steiner triple system, so there are no ordinary lines at all. This is a Sylvester–Gallai failure, consistent with characteristic 3.

**Conclusion.** In "k points pairwise joined by ordinary lines" the ordinary-pair graph is triangle-free in these sets. So the ordinary analogue of the conjecture fails already for (k, ℓ) = (3, 4), over ℝ, ℂ and finite fields. Over ℝ ordinary implies visible, so this analogue is stronger than the conjecture. T1 is weaker than it, since a visible clique is in general position (the middle of three collinear points blocks the outer pair). The real sets of T2 lie on a cubic with s = 0 exceptional points. By Sarkar's Theorem 1.2 (arXiv 2605.00918; hypotheses: no k collinear points, all but s points on a real cubic, enough points on the cubic) they contain Ω(n) pairwise visible points. So the same incidence structure carries linear visible cliques over ℝ and no ordinary triangles. Any proof of the conjecture must use betweenness.

## 4. T4: transfer between ordered fields

For an ordered field F let N_F(k, ℓ) ∈ ℕ ∪ {∞} be the least N such that every P ⊂ F² with |P| ≥ N has ℓ collinear points or k pairwise visible points.

For fixed n, k, ℓ let Φ_{n,k,ℓ} be the sentence: for all p₁, …, p_n ∈ F², if the p_i are pairwise distinct then some ℓ of them are collinear or some k of them are pairwise visible. It is a first-order sentence in the language of ordered rings:
- collinearity of p_i, p_j, p_m is det(p_j − p_i, p_m − p_i) = 0;
- for collinear points, p_m lies in the open segment (p_i, p_j) iff ⟨p_m − p_i, p_j − p_m⟩ > 0;
- visibility of p_i, p_j is the conjunction, over m ≠ i, j, of the negation of the previous two conditions;
- the disjunctions over ℓ-subsets and k-subsets are finite.

So Φ_{n,k,ℓ} is a universal sentence: universal quantifiers in front of a quantifier-free formula.

*Proof of T4.* The theory of real closed fields is complete (Tarski), so Φ_{n,k,ℓ} holds in ℝ iff it holds in every real closed field R. Hence N_R = N_ℝ. Every ordered field F embeds, as an ordered field, in its real closure R. Universal sentences pass to substructures, and the embedding preserves the atomic formulas. So Φ holds in F whenever it holds in R, and N_F ≤ N_R = N_ℝ. If the conjecture fails over ℝ for (k, ℓ), then for every n the negation ¬Φ_{n,k,ℓ}, an existential sentence, holds in ℝ. It therefore holds in the real closed field of real algebraic numbers, giving counterexamples with algebraic coordinates. ∎

## 5. P5: projective visibility

In ℝP² a projective line is a circle. For p ≠ q in P, the points p and q cut the line pq into two open arcs. Call p, q *projectively visible* if one of the two arcs contains no point of P.

(a) Suppose P lies in an affine chart ℝP² \ L∞. The affine open segment (p, q) is one of the two arcs (the one not meeting L∞). So affine-visible implies projective-visible.

(b) If the line pq contains at most 3 points of P, then in the cyclic order on that circle any two of them are adjacent, and one arc between them is empty. So with no 4 collinear points every pair is projectively visible. Any k points form a projective clique, and projective (k, 4) holds with N = k.

(c) By (a), affine (k, ℓ) implies projective (k, ℓ) with the same threshold. On a line carrying 4 points in cyclic order a, b, c, d, the projectively invisible pairs are exactly the two diagonal pairs {a, c} and {b, d}. Any affine chart adds a third invisible pair, the pair whose arc meets the line at infinity. ∎

## 6. P6: the dual form

**Definition.** Let A be a finite set of lines in ℝP² and O a point on none of them. For distinct L, M ∈ A with X = L ∩ M, the pencil of lines through X is a circle. L and M cut it into two open arcs, and exactly one of these contains the line XO. Call L, M *O-visible* if no line of A through X lies in the other arc.

**Proposition P6.** For all k, ℓ and N the following are equivalent:
(i) every set of N points in ℝ² has ℓ collinear points or k pairwise visible points;
(ii) for every set A of N lines in ℝP² and every point O on none of them, A has ℓ concurrent lines or k pairwise O-visible lines.

*Proof.* Use the polarity D of ℝP² with D(point (a, b)) = the line y = ax − b, and D(L∞) = O∞, the point at infinity of the vertical direction. As computed directly, the points (a_i, b_i) lie on the line b = ma + c iff the lines y = a_i x − b_i all pass through (m, −c). So D preserves incidence, collinearity becomes concurrency, and x-coordinates of points become slopes of dual lines.

Take P ⊂ ℝ² as in (i). Rotate it so that no two points share an x-coordinate (rotations preserve visibility and collinearity). Then D(P) is a set of N non-vertical lines, pairwise non-parallel, none through O∞. On a non-vertical line, the open segment (p, q) consists of the points whose x-coordinate lies strictly between those of p and q. In the pencil at X = D(line pq), the lines whose slope lies strictly between the slopes of D(p) and D(q) form exactly the arc between D(p) and D(q) that avoids the vertical line through X, which is the line XO∞. So p, q are visible in P iff D(p), D(q) are O∞-visible in D(P), and ℓ collinear points correspond to ℓ concurrent lines.

Conversely, let (A, O) be given. Only finitely many lines through O contain one of the finitely many points L ∩ M (L ≠ M in A), so pick a line L′ through O that contains none of them. L′ is not in A, because O lies on no line of A. PGL₃(ℝ) acts transitively on flags (point, line through it), so some projective transformation τ has τ(O) = O∞ and τ(L′) = L∞. τ preserves incidence, concurrency and the pencil arcs, and it maps O-visibility to O∞-visibility. After τ, no line of A passes through O∞ (so none is vertical and none is L∞), and every intersection point is affine (so no two lines are parallel). Hence τ(A) = D(P) for the point set P = D⁻¹(τ(A)) ⊂ ℝ², whose points have pairwise distinct x-coordinates. The equivalence of the previous paragraph now transfers (i) to (ii) and back. ∎

## 7. Remarks on what does not work

- *Shift attempt.* One might hope that projective (k, ℓ + 1) implies affine (k, ℓ), by adding to each rich line L of P one witness point on L outside conv(L ∩ P), so that projective visibility in the enlarged set equals affine visibility in P. This fails. The generic witness points see each other and almost everything, so they supply large projective cliques by themselves.
- *Edge counting.* See the companion package NoFourCollinearVisibilityStructure: for ℓ = 4, counting edges of V(P) forces K₃ and is exactly blind for K₄.
