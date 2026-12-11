# Proofs

## 0. Conventions

A *scheme* S = (P, L, I) is a finite set P of points, a finite set L of lines and an incidence relation I ⊆ P × L. A *faithful realisation* of S in a projective plane Π is a pair of injective maps P → points(Π), L → lines(Π) such that for all p ∈ P, ℓ ∈ L: p I ℓ ⇔ f(p) lies on f(ℓ). Collinearities of declared points on undeclared lines are allowed. This is the semantics of DesarguesForcingAndTheConcurrenceWallAtThree; equivalently, f(S) is a *subconfiguration* of Π in the sense of Hyttinen–Paolini (arXiv 1811.03351, Def. 2.3(1)).

S is a *partial linear space* (PLS) if two distinct points lie on at most one common line (equivalently, two distinct lines share at most one point). Every faithfully realisable scheme is a PLS, since in a projective plane two distinct points lie on exactly one line.

The *incidences* of an element x of a subconfiguration C ⊆ S are the elements of C incident with x. C is *confined* if C ≠ ∅ and every element of C has at least 3 incidences in C. S is *open* if it has no confined subconfiguration (Hall; Hyttinen–Paolini Def. 2.9). The *3-core* of S is the union of all confined subconfigurations; it is itself confined or empty, and it is what remains after repeatedly deleting elements with at most 2 incidences (standard k-core peeling on the bipartite incidence graph; the order of deletions does not matter because the property "has ≤ 2 incidences" is monotone under deletion). So S is open iff its 3-core is empty.

Every projective plane here is non-degenerate (contains four points, no three collinear). In a projective plane all lines have the same cardinality, equal to the number of lines through any point. So in an infinite plane every line has infinitely many points and every point lies on infinitely many lines.

**Lemma 0.1 (avoidance).** Let Π be an infinite projective plane, X a finite set of points, Y a finite set of lines.
(a) Some point lies on no line of Y and is not in X.
(b) Some line passes through no point of X and is not in Y.
(c) For a line ℓ, some point of ℓ is not in X and lies on no line of Y ∖ {ℓ}.

*Proof.* (c) ℓ meets each line of Y ∖ {ℓ} in one point; excluding these and X removes finitely many of the infinitely many points of ℓ. (a) Take a line ℓ ∉ Y (there are infinitely many lines) and apply (c) with Y. (b) is the dual of (a). ∎

## 1. Theorem A (the floor)

**Theorem A.** Let Π be an infinite projective plane and S a scheme in which every point lies on at most 2 lines. Then S is faithfully realisable in Π iff S is a PLS.

*Proof.* Necessity is §0. Sufficiency. List the lines ℓ_1, …, ℓ_k. Choose f(ℓ_1), f(ℓ_2), … inductively: f(ℓ_j) is a line not in {f(ℓ_i) : i < j} that avoids the finite set of points f(ℓ_i) ∩ f(ℓ_{i′}), i < i′ < j (Lemma 0.1(b)). Then the f(ℓ_j) are distinct and no three are concurrent.

Points of degree 2: p on ℓ, ℓ′. Put f(p) = f(ℓ) ∩ f(ℓ′). Since no three image lines are concurrent, f(p) lies on no other image line. Two distinct degree-2 points have distinct pairs of lines (PLS), and two distinct pairs of lines among non-concurrent-in-threes lines meet in distinct points (if the two meets coincided, the three or four lines involved would be concurrent). So the degree-2 points get distinct images with exactly the declared incidences.

Points of degree 1, p on ℓ, in turn: f(p) is a point of f(ℓ) not among the images already chosen and on no other image line (Lemma 0.1(c)).

Points of degree 0, in turn: a point on no image line and not among the images already chosen (Lemma 0.1(a)).

Every declared incidence holds, every non-declared one fails, and all images of same-sort elements are distinct. ∎

Remark. The argument uses nothing about Π except that it is an infinite projective plane. In particular it does not use Desargues or Pappus. This is the precise sense in which the floor is "plane-independent".

## 2. Theorem B (free planes have no wall)

### 2.1 Hall's free completion and the confinement lemma

For a partial plane (a PLS) Q, Hall's free completion (Hyttinen–Paolini Def. 2.6): Q_0 = Q; at odd stages, for every pair of distinct points of Q_{n−1} not joined by a line add a new line incident with exactly those two points; at even stages n > 0, for every pair of distinct lines of Q_{n−1} with no common point add a new point incident with exactly those two lines. F(Q) = ⋃ Q_n.

Say an element of Q_n ∖ Q_{n−1} (n ≥ 1) is *born at stage n*; elements of Q are born at stage 0.

**Lemma 2.1 (birth).** (a) Q_{n−1} is a subconfiguration of Q_n: no incidence between two elements of Q_{n−1} is ever added. (b) An element x born at stage n ≥ 1 is incident with exactly two elements born before stage n. (c) Every other element incident with x is born after stage n. (d) Each Q_n, and F(Q), is a PLS. (e) If Q contains four points no three on a common line of Q, F(Q) is a non-degenerate projective plane.

*Proof.* (a) New elements are only ever incident with new or with the two designated old elements. (b) By construction. (c) Elements born at the same stage have the same sort (all lines or all points), so they are not incident with x; elements born before stage n are incident with x only if they are the two designated ones. (d) Suppose distinct points p, q lie on distinct lines ℓ, m. Let n be the largest birth stage among p, q, ℓ, m. If n = 0 all four lie in Q, a PLS: contradiction. Suppose n ≥ 1 and some line, say m, is born at stage n (so n is odd and p, q are born before n, points being born only at even stages). By (b)–(c) the only elements born before n that are incident with m are its two designated points, so {p, q} is the designated pair, i.e. p, q were not joined in Q_{n−1}. If ℓ was born before n, then p, q ∈ Q_{n−1} were joined by ℓ there (incidences are never added later, (a)): contradiction. If ℓ was also born at stage n, the stage added two lines for the same pair: contradiction, one line is added per pair. If instead a point is born at stage n, the argument is dual. (e) Two points of F(Q) lie in some Q_n and are joined in Q_{n+1} or Q_{n+2}; dually for lines; uniqueness is (d). The four given points stay in general position: a line born later through two of them is incident with no further point of Q (by (b)), and lines of Q contain at most two of them by hypothesis. ∎

**Lemma 2.2 (confinement lemma; Hall).** Every finite confined subconfiguration C of F(Q) is contained in Q.

*Proof.* Suppose C ⊄ Q. Let x ∈ C ∖ Q have the largest birth stage n ≥ 1 among elements of C. The incidences of x inside C are elements of C incident with x; by Lemma 2.1(b)–(c) they are among the two elements of earlier stage designated at x's birth, or born after stage n; the latter do not exist in C by maximality. So x has at most 2 incidences in C, contradicting confinement. ∎

**Corollary 2.3 (Theorem B(i)).** If S is a finite open PLS, then S is a subconfiguration of F(S) and F(S) is open.

*Proof.* Lemma 2.1(a) and Lemma 2.2: a finite confined configuration of F(S) would lie in S. ∎

### 2.2 Transfer to every open plane

**Theorem B(ii).** Let Π be an open projective plane. A finite scheme S is faithfully realisable in Π iff S is a PLS and S is open (iff S is a PLS with empty 3-core).

*Proof.* (⇒) A realisation f maps S isomorphically onto a subconfiguration f(S) of Π. If C ⊆ S were confined, f(C) would be a finite confined subconfiguration of Π (incidences inside f(C) are exactly those of C, by faithfulness), contradicting openness of Π.

(⇐) Let S′ be S together with four new points incident with no line. S′ is a PLS and open (a confined configuration cannot contain an element with no incidence, so it would lie in S). The four new points are in general position in S′ (no line of S′ contains any of them). By Lemma 2.1(e) and Corollary 2.3, F(S′) is a non-degenerate open projective plane containing S as a subconfiguration. Hence the existential sentence

 σ_S = ∃ (x_p)_{p∈P} ∃ (y_ℓ)_{ℓ∈L} [ ⋀_{p I ℓ} Inc(x_p, y_ℓ) ∧ ⋀_{¬ p I ℓ} ¬Inc(x_p, y_ℓ) ∧ ⋀_{p≠p′} x_p ≠ x_{p′} ∧ ⋀_{ℓ≠ℓ′} y_ℓ ≠ y_{ℓ′} ]

holds in F(S′). By Hyttinen–Paolini (arXiv 1811.03351, Theorem 1.1, opened) the theory T of open (non-degenerate) projective planes is complete. Both F(S′) and Π are models of T, so σ_S holds in Π, i.e. S is faithfully realisable in Π. ∎

By Hyttinen–Paolini Corollary 1.4 (opened), Hall's free planes π_n (4 ≤ n ≤ ω) are models of T, so the theorem applies to each of them.

**Complexity.** The 3-core is computed by peeling in time O(|P| + |L| + |I|). The PLS test is a search for two lines through two common points; listing, for every point p, the pairs of lines through p and detecting a repeated pair takes time O(Σ_p deg(p)²) ≤ O(Δ·|I|), where Δ is the maximum point degree. So for bounded point degree (in particular at point-degree 3), realisability in an open plane is linear-time; in general it is polynomial.

**Corollary B.1.** A configuration in which every point lies on at least 3 declared lines and every declared line carries at least 3 declared points is confined (take C = S), so it is realisable in no open plane. This includes every (n_3) configuration: Fano 7_3, Möbius–Kantor 8_3, the three 9_3 (Pappus among them), Desargues 10_3, and all geometric 3-configurations. ∎

## 3. Theorem C (open but not Pappian)

**The Pappus scheme with a short axis, S_Pap.** Points A_1, A_2, A_3, B_1, B_2, B_3, C_1, C_2, C_3. Lines a, b, d and ℓ_{ij} for i ≠ j in {1, 2, 3}. Declared incidences:
- A_i ∈ a, B_j ∈ b;
- A_i, B_j ∈ ℓ_{ij};
- C_1 ∈ ℓ_{23}, ℓ_{32}; C_2 ∈ ℓ_{13}, ℓ_{31}; C_3 ∈ ℓ_{12}, ℓ_{21};
- C_1, C_2 ∈ d.
Every other point–line pair is declared non-incident; in particular C_3 ∉ d, A_i ∉ b, B_j ∉ a.

*Degrees.* A_i, B_j, C_1, C_2: 3 lines; C_3: 2 lines. a, b, ℓ_{ij}: 3 points; d: 2 points. It is a PLS: it is the Pappus configuration 9_3 with its ninth line c = {C_1, C_2, C_3} replaced by d = {C_1, C_2}, and d meets every other line in at most one declared point.

**Theorem C.** S_Pap is open, hence realisable in every open projective plane (Theorem B), and is realisable in no Pappian plane P²(K), K a commutative field.

*Proof.* Peeling: d has 2 incidences; delete it. Now C_1, C_2, C_3 have 2 incidences; delete them. Each ℓ_{ij} now has 2 points; delete them. Each A_i, B_j has 1 incidence; delete. a, b have none; delete. The 3-core is empty.

Suppose f is a faithful realisation in P²(K). The points f(A_i) are distinct and lie on f(a), and none equals f(a) ∩ f(b) because A_i ∉ b is declared; dually for the f(B_j). The lines f(ℓ_{23}) ≠ f(ℓ_{32}) are distinct and both contain f(C_1), so f(C_1) = f(A_2)f(B_3) ∩ f(A_3)f(B_2); similarly f(C_2) = f(A_1)f(B_3) ∩ f(A_3)f(B_1) and f(C_3) = f(A_1)f(B_2) ∩ f(A_2)f(B_1). By Pappus' theorem in P²(K) these three points are collinear. Since f(C_1) ≠ f(C_2) and both lie on f(d), the line is f(d), so f(C_3) ∈ f(d), contradicting the declared non-incidence C_3 ∉ d. ∎

**The Desargues scheme with a short axis.** Two triangles PQR, P′Q′R′ in perspective from O (nine declared 3-point lines OPP′, OQQ′, ORR′, PQ, QR, RP, P′Q′, Q′R′, R′P′ extended by the side meets X, Y, Z as in DesarguesForcingAndTheConcurrenceWallAtThree, Lemma 1.1), plus a declared line e through X and Y, Z declared off e. Peeling removes e, then X, Y, Z (2 incidences each), then the six side lines (2 points left), then the remaining points and rays. It is open, and by the forcing lemma (that package, Lemma 1.1, kernel-checked in DesarguesForcingKernelChecked) X, Y, Z are collinear in every faithful realisation in a Desarguesian plane, so Z ∈ f(e): contradiction. The forcing lemma is stated over fields; over a division ring the same vector computation applies to the left vector space, and we claim only the field case. ∎

## 4. Theorem D (which core decides)

**Lemma D.1.** Let Π be an infinite projective plane, S a PLS and x an element of S with at most one incidence. Then S is realisable in Π iff S − x is.

*Proof.* (⇒) restrict. (⇐) Let f realise S − x. If x is a point with no incidence, choose f(x) by Lemma 0.1(a) off all image lines and distinct from all image points. If x is a point on exactly one line ℓ, choose f(x) on f(ℓ) by Lemma 0.1(c), off every other image line and distinct from every image point. Lines are dual. ∎

So in every infinite plane realisability is decided by the 2-core.

**Lemma D.2.** Let Π be an open plane, S a PLS and x an element with exactly two incidences. Then S is realisable in Π iff S − x is.

*Proof.* (⇐) If S − x is realisable it is open (Theorem B(ii)). A confined C ⊆ S containing x would give x at least 3 incidences in S; so C ⊆ S − x, impossible. Hence S is open and a PLS, so realisable (Theorem B(ii)). ∎

So in an open plane realisability is decided by the 3-core (and it holds iff the core is empty). In a Pappian plane Lemma D.2 fails: C_3 has exactly two incidences in S_Pap, S_Pap is not realisable (Theorem C), but S_Pap − C_3 is realisable in P²(K) for every infinite field K. Indeed, take a faithful realisation of the Pappus configuration 9_3 in P²(K) (classical; it exists over every infinite field) and let f(d) be its ninth line c. The declared incidences of S_Pap − C_3 hold, and its declared non-incidences are non-incidences of 9_3, which hold because the realisation of 9_3 is faithful. If 3-core reduction were valid in a plane Π, then every open PLS would be realisable in Π (peel to the empty core, which is realisable); Theorem C shows this fails in every Pappian plane. ∎

## 5. Theorem E (assembly)

For K an infinite field, exact point-degree-3 realisability in P²(K) is polynomial-time equivalent to Th_∃⁰(K) (DesarguesForcingAndTheConcurrenceWallAtThree, Theorem B, with the flattening repair of FieldClassificationOfTheConcurrenceWallAtThree and the line-size improvement of MinimalCollinearityForcingGadgets). In an open plane the same class is decided by the PLS test and the 3-core test (Theorem B), in linear time, and every exact point-degree-3 scheme whose lines all carry ≥ 3 points is a NO instance (Corollary B.1). Theorem A gives the common floor. ∎

## 6. The orthogonality reformulation

Points of P²(ℚ) correspond bijectively to primitive vectors of ℤ³ up to sign, and lines likewise; p lies on ℓ iff u_p·v_ℓ = 0. A faithful realisation over ℚ of a scheme is therefore the same as a choice of primitive u_p, v_ℓ ∈ ℤ³ with u_p·v_ℓ = 0 for declared incidences, u_p·v_ℓ ≠ 0 otherwise, and u_p ≠ ±u_{p′}, v_ℓ ≠ ±v_{ℓ′}. Point-degree 3 becomes "each u in exactly three zero-constraints". By the field case over ℚ (Σ⁰₁-complete via Bhargava–Burungale) this integral orthogonality problem is Σ⁰₁-complete. This is a reformulation, not a new proof; its content is that the one-term rank-3 standard pairing of the bilinear threshold, restricted to the value 0 and its negation, is the incidence structure of P²(ℚ).

## 7. Self-check

- Theorem A uses only infinitude of Π; the general-position step needs Lemma 0.1(b), proved by duality from (a), which needs a line outside Y — fine since Π has infinitely many lines.
- Lemma 2.1(d) case analysis: the youngest element's two designated older incidences are forced to be the two other elements of the quadrilateral of the same opposite sort; the construction never adds a second line through an already joined pair. Checked for both sorts.
- Theorem B(ii) uses completeness of T exactly once. The sentence σ_S is first-order in the incidence language with two sorts (or one sort with a predicate for points), as in Hyttinen–Paolini.
- Theorem C: the nondegeneracy hypotheses of Pappus' theorem (six distinct points, none at a ∩ b, a ≠ b) are supplied by faithfulness. Characteristic plays no role.
- Not claimed: anything about non-Desarguesian non-open planes (Moufang, Hughes, Moulton); the planar ternary ring of an open plane.
