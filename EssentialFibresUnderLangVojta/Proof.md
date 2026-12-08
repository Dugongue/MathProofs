# Essential fibres of Diophantine representations under Lang–Vojta

## 0. Setting and question

A Diophantine representation of S ⊆ N is U ∈ Z[x, y₁, …, y_m] with x ∈ S ⟺ ∃ ȳ ∈ Z^m, U(x, ȳ) = 0. By NP = D (Yu), every NP set has one whose witnesses can be taken of height ≤ 2^{poly(n)}, n = bit length of x.

Notation.
- V_x = {ȳ : U(x, ȳ) = 0} ⊆ A^m_Q (the fibre).
- W_x = {ȳ ∈ V_x(Z) : |ȳ| ≤ 2^{p(n)}} (polynomial-height witnesses, p fixed).
- Z_x = Zariski closure of V_x(Z) in A^m_Q (the "type (a)" essential fibre, all integral points).
- X_U = {U = 0} ⊆ A^{1+m}_Q (total space) and E_U = Zariski closure of X_U(Z) (the essential total space).

A previous note showed that the whole fibre V_x carries no complexity information: multiplying it by a fixed curve of genus ≥ 2 that has an integral point makes every nonempty fibre non-special without changing witnesses. It asked whether an *essential* fibre is constrained. This note determines what the Lang–Vojta and Bombieri–Lang statements announced in December 2026 (full proofs not yet public) force on Z_x and E_U. The answer is: everything essential is automatically weakly special, for every Diophantine set, decidable or not. So speciality carries no complexity information. The results below hold for every representation, so no choice of equivalence between representations is needed.

Announced statements used, read from their formal statements:

- **(LV)** `BombieriLangConjecture.LangVojtaGenerated`. Let k be a field of characteristic 0, finitely generated over Q, and Y a variety over k given by projective coordinates x₀, …, x_M generating its function field K, all nonzero in K. Let D be the boundary cut out by homogeneous g₁, …, g_s of degree d, with some g_l not vanishing on Y. If Y \ D is of log general type of dimension n > 0 (n + 1 log-pluricanonical forms, logarithmic along D at every valuation of K over k, with algebraically independent ratios), then there is a homogeneous G not vanishing on Y such that, for every field F finitely generated over k and every finite T ⊆ F, the set of points y of Y(F) with G(y) ≠ 0 that are D-integral at every valuation ring of F containing T is **finite**.
- **(BL)** `BombieriLangConjecture...BombieriLang`. For a projective variety V over a number field k whose function field is of general type of dimension n > 0, and every number field F ⊇ k, the F-points of V lie in a proper hypersurface section.

Only (LV) and (BL) are used here. Vojta's height inequality (`VojtaConjecture`) is not needed.

## 1. Polynomial-height witnesses: the closure is trivial

**Proposition 1 (PROVED, elementary).** For every U and every x, the Zariski closure of W_x is W_x itself, a finite set of points.

*Proof.* There are finitely many integer vectors of bounded height, and a finite set of closed points is Zariski closed. ∎

So restricting to polynomial height always changes the closure (unless V_x(Z) is finite already). The fibrewise closure of the polynomial-height witnesses has no geometry: its only content is its cardinality and arithmetic. Geometric content appears only in Z_x, which uses all integral points, or in closures over the whole x-line (Section 5).

## 2. Components of Z_x and E_U

**Lemma 2 (elementary).** Let A ⊆ Y(Q) be a set of rational points with Zariski closure Z = C₁ ∪ … ∪ C_r (irredundant decomposition into Q-irreducible components). Then:
(a) A ∩ C_i is Zariski dense in C_i;
(b) each C_i is geometrically irreducible.

*Proof.* (a) Otherwise Z = closure(A ∩ C_i) ∪ ⋃_{j≠i} C_j, and closure(A ∩ C_i) ⊊ C_i, which contradicts irredundancy. (b) If C_i ⊗ Q̄ = D₁ ∪ … ∪ D_s with s ≥ 2, Galois permutes the D_j transitively. A rational point is Galois-fixed, so it lies in every D_j, hence in ⋂ D_j, a proper closed subset of C_i. That contradicts (a). ∎

**Theorem 3 (PROVED from announced LangVojtaGenerated).** Let C be any irreducible component of Z_x, or of E_U, of positive dimension. Then C is not of log general type. Precisely: with C ⊆ A^N_Q embedded in P^N and boundary the hyperplane at infinity, C does not satisfy the hypothesis of (LV). Equivalently, its Iitaka log Kodaira dimension is < dim C.

*Proof.* By Lemma 2, C is geometrically irreducible and C(Z) is Zariski dense in C. Delete any coordinate that vanishes identically on C (C lies in that coordinate hyperplane), so every remaining coordinate is a nonzero function. Apply (LV) with k = Q, K = Q(C), x = (1, y₁, …, y_{N'}), s = 1, d = 1 and g₁ = X₀, so that g₁(x) = 1 ≠ 0. Take F = Q and T = ∅.

For an integral point ȳ ∈ C(Z), the point y = (1, ȳ) lies on the projective closure of C. Check D-integrality at a valuation ring O of Q, which is Q or Z_(p). If y_b ≠ 0 and y_i / y_b ∈ O for all i, the condition requires g₁(y)/y_b = 1/y_b to have valuation ≥ 1, i.e. y_b ∈ O. That holds because y_b ∈ Z.

So if C were of log general type, C(Z) would lie in {G = 0} ∩ C plus a finite set. That is a proper closed subset of C because dim C ≥ 1 and C is irreducible. This contradicts density. ∎

**Theorem 4 (weak speciality; PROVED from announced LangVojtaGenerated and BombieriLang, plus the classical Chevalley–Weil theorem).** For C as in Theorem 3:
(i) There is no dominant morphism φ : C_{Q̄} → B onto a positive-dimensional affine variety B of log general type.
(ii) There is no dominant rational map C_{Q̄} ⇢ Y onto a positive-dimensional variety Y of general type.
(iii) No finite étale cover C' → C_{Q̄} admits a dominant morphism as in (i).

*Proof.* (i) φ and B are defined over some number field F, and φ has coefficients in O_F[1/N] for some N. Then φ(C(Z)) ⊆ B(O_F[1/N]). φ is dominant and C(Z) is dense, so φ(C(Z)) is dense in B. Apply (LV) over k = F, with T a finite set of generators of O_F[1/N] and the boundary of B at infinity: the O_F[1/N]-integral points of B lie in a proper closed set plus a finite set. Contradiction.
(ii) The same argument with rational points and (BL): C(Q) ⊇ C(Z) is dense, and the map is defined on a dense open set, so the image of the points in its domain is dense in Y(F) for a number field F of definition. (BL) says Y(F) is not dense.
(iii) Chevalley–Weil for integral points (KNOWN; Serre, *Lectures on the Mordell–Weil theorem*, §4.2): there are a number field F and a finite set T such that every point of C(Z) lifts to an O_{F,T}-point of one of finitely many twists of C'. So some twist has Zariski-dense O_{F,T}-points, and (i) applies to it. ∎

**Corollary 5 (no proper components; PROVED, elementary).** No positive-dimensional component of Z_x or E_U is proper over Q. It is a closed subvariety of affine space, and a proper connected affine variety is a point. In particular abelian varieties, K3 surfaces and Calabi–Yau varieties, which are special in Campana's sense, never occur as components. The components are affine varieties with Zariski-dense integral points, such as A^k and norm-one tori of real quadratic orders.

**Campana speciality (CONDITIONAL).** Campana's conjecture for integral points (orbifold Lang–Vojta: Zariski-dense integral points ⟹ the pair is special) would give that every component is special in Campana's sense. That conditional statement is not among the announced ones and is not used anywhere else.

## 3. Dimension one: the corrected list

**Theorem 6 (KNOWN: Siegel 1929; precise form over Z in Poulakis, Proc. AMS 131 (2003), and Alvanos, arXiv:0907.2097).** If a component C of Z_x or E_U is a curve, then its normalization C̃ has genus 0 and one of the following holds:
(α) C̃ has exactly one point at infinity, which is then Q-rational, so C̃ ≅ A¹_Q;
(β) C̃ has exactly two points at infinity, conjugate over a real quadratic field, so C̃ is isomorphic over Q to a norm-one torus {X² − DY² = 1}, D > 0 not a square.

*Check of the excluded cases (elementary).* If the two points at infinity are both Q-rational, C̃ = Spec Q[t, t⁻¹] and the coordinates are Laurent polynomials. Finiteness of C̃ → C ⊆ A^N forces poles at both ends. Write t = u/v in lowest terms. Some coordinate with a pole of order b at ∞ has leading coefficient c_b, and clearing denominators shows v divides a fixed multiple of c_b's numerator. Symmetrically, u divides a fixed integer. So t ranges over a finite set. If the points are conjugate over an imaginary quadratic field, the unit group is finite and the same valuation argument applies. Genus ≥ 1, or ≥ 3 points at infinity, give finitely many integral points by Siegel's theorem.

**The seed is corrected.** The run's starting conjecture listed "genus 1 with no point at infinity" among the allowed curves. That case never occurs: an affine curve always has a point at infinity (Corollary 5). The list is exactly (α), (β).

## 4. The no-go

**Theorem 7 (NO-GO; PROVED from announced LangVojtaGenerated and BombieriLang).** For every Diophantine set S ⊆ N — every recursively enumerable set, by the Davis–Putnam–Robinson–Matiyasevich theorem, so including undecidable ones — and every representation U of S, every positive-dimensional component of every Z_x and of E_U is:
- not of log general type;
- weakly special in the senses (i)–(iii) of Theorem 4;
- non-proper (Corollary 5);
- of type (α) or (β) when it is a curve.

Moreover, for the polynomial-height witnesses, the essential fibre (closure of W_x) is a finite set.

*Proof.* Theorems 3, 4 and 6, Corollary 5 and Proposition 1. None of them uses any property of S. ∎

**Reading.** Any proposed invariant of the form "the essential fibre of type (a) is (not) special / (not) of log general type" takes the same value on every Diophantine set, from the even numbers to the halting set. It cannot separate P, NP-complete, UP, FewP or undecidable sets. The trick of multiplying by a genus-≥ 2 curve G = 0 with an integral point does not reach Z_x: V_x × C has integral points V_x(Z) × C(Z), and C(Z) is finite (Siegel). So Z_x only gets multiplied by a finite set of points. Type (a) is therefore stable under that trick, but it carries no information.

Whatever information there is must be in finer data:
1. the counting of points off the exceptional locus (treated in the companion package *UniformWitnessCountsOffTheLangLocus*);
2. the dimension of E_U (companion package *CurveLikeDiophantineSetsAreInP*: if dim E_U ≤ 1 then S_U ∈ P);
3. which weakly special varieties occur, and how the x-coordinate sits on them.

## 5. Status and weakest steps

| # | Statement | Status |
|---|---|---|
| 1 | closure of W_x is finite | PROVED (elementary) |
| 2 | components of a closure of rational points are geometrically irreducible with dense points | PROVED (elementary) |
| 3 | components of Z_x, E_U not of log general type | PROVED from announced LangVojtaGenerated |
| 4 | weakly special (i)–(iii) | PROVED from announced LangVojtaGenerated, BombieriLang + Chevalley–Weil (KNOWN) |
| 5 | no proper components | PROVED (elementary) |
| 6 | curve components: types (α), (β) only | KNOWN (Siegel; Poulakis; Alvanos) |
| 7 | no-go: holds for every Diophantine set | PROVED from announced statements |
| – | Campana special | CONDITIONAL on orbifold Lang–Vojta (not announced) |
| – | starting conjecture "genus 1 with no point at infinity" | KILLED (affine curves are never proper) |

Weakest step: definition fidelity in Theorem 3. The formal (LV) defines log general type through log-pluricanonical forms that are logarithmic at every valuation of the function field. This is read here as Iitaka's log general type of the open variety C = C̄ \ (hyperplane at infinity). For singular C̄ this agrees with Iitaka's definition through a log resolution, but the match was checked by reading the definitions, not by a formal proof.
