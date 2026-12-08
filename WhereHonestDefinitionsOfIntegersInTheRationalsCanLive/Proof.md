# Proofs

F(x, w) ∈ Q[x, w_1, …, w_k], V = {F = 0} ⊆ A^{1+k}_Q, π(x, w) = x, and suppose π(V(Q)) = A with A ⊆ Z infinite (A = Z for a definition of Z). H is the multiplicative height on A^{1+k}(Q), h = log H. *Honest*: there is a polynomial p of degree a with: every x ∈ A has a witness P ∈ V(Q), π(P) = x, h(P) ≤ p(log(abs(x) + 2)). Ω is a set containing one such witness for each x ∈ A. (Bit length and h are polynomially equivalent on Q^{1+k}.)

## 1. The announced statements used

- BombieriLangConjecture.lean, `BombieriLang` (first conjunct of `BombieriLangBound`, first conjunct of `Statement`): for a number field k, a projective variety V over k whose function field is of general type of transcendence degree n > 0, and every number field F ⊇ k, the F-points of V are not Zariski dense (`PointsNotDense`: some homogeneous G ∉ I(V) vanishes on all F-points). Used with k = F = Q.
- LangSilvermanConjecture.lean, `HeightGap`, counting clause: for an abelian variety A of dimension g over a field of degree δ and any subgroup Γ of A(K) of rank ≤ r, #{P ∈ Γ : ĥ_c(P) ≤ T} ≤ B(⌊√(BT)⌋ + 1)^r with B = (2δ)^{ack(32, g)}, for every embedding datum c. Used with δ = 1.

## 2. Theorem 1: support lemma

Let Z̄ be the Zariski closure of Ω, with irreducible components W_1, …, W_m. Since Z̄ = ∪_j cl(Ω ∩ W_j) and each W_i is irreducible and not contained in another component, W_i ⊆ cl(Ω ∩ W_i). So Ω ∩ W_i is dense in W_i, and W_i(Q) is dense.

For each X, the witnesses of the integers of A ∩ [−X, X] lie in the W_i; by pigeonhole one W_i carries witnesses for at least #(A ∩ [−X, X])/m of them, and one index i does so for infinitely many X. If π were constant on W_i, it would carry at most one integer; so for A = Z (or A of positive upper density) and X large, π is nonconstant on W_i. Put W = W_i.

Growth: the witnesses in W of the integers in [−X, X] are distinct points (their x-coordinates differ) of height ≤ B_X := exp(p(log(X + 2))). So N_W(B_X) ≥ (2X + 1)/m. Since log B_X ≤ C (log X)^a, log X ≥ (log B_X / C)^{1/a}, and N_W(B) ≥ exp(c (log B)^{1/a}) for B = B_X. ∎

## 3. Theorem 2: real topology

Let W be any irreducible component of the Zariski closure of V(Q) on which π takes infinitely many values (one exists: finitely many components, A infinite). π: W(R) → R is continuous, and π(W(Q)) ⊆ π(V(Q)) = A ⊆ Z, a closed discrete subset of R. Let C be a connected component of the closure of W(Q) in W(R). π(C) is connected and contained in the closure of π(W(Q)), which is contained in Z; so π(C) is a point. π takes infinitely many values on W(Q), so there are infinitely many components C. W(Q) is dense in W because W is a component of the closure of V(Q). Mazur's conjecture (finitely many components for every variety over Q) fails for W. For an honest definition apply this to the W of Theorem 1, whose Q-points are dense and on which π takes infinitely many values. ∎

## 4. Theorem 3: where π must be constant

Let Y ⊆ V be an irreducible Q-subvariety.

(a) *Y unirational over Q.* Let φ: U → Y be dominant, U ⊆ A^n open. φ(U(Q)) is Zariski dense in Y, and π∘φ is a rational function on A^n taking values in Z on the dense set U(Q). A nonconstant rational function on Q^n takes all values of some real interval on a neighbourhood in R^n, and by density of Q^n it takes non-integer values on U(Q). So π∘φ is constant, and π is constant on the dense set φ(U(Q)), hence on Y.

(b) *Y birational to an abelian variety A, Y(Q) dense.* Let U ⊆ Y, U' ⊆ A be isomorphic dense opens. The closure H of A(Q) in A(R) is a closed subgroup of a compact Lie group, so it has finitely many components, each a compact real-analytic manifold. U'(R) ∩ H is the complement in H of a closed real-analytic subset, so it has finitely many connected components (Łojasiewicz). π is continuous on U(R) ≅ U'(R) and maps U(Q) ⊆ H ∩ U'(R) into Z, so it takes finitely many values on U(Q), which is dense in Y. π^{−1}(finite set) ∩ Y is closed and contains a dense set, so equals Y; Y is irreducible, so π is constant on Y.

(c) *Curves.* A curve of genus 0 with a rational point is unirational (a); a curve of genus 1 with a point is an elliptic curve (b); a curve of genus ≥ 2 has finitely many points (Faltings). So π is constant on every curve with dense rational points.

Hence the W of Theorems 1–2, on which π is nonconstant and Q-points are dense, is not a curve, not unirational, not birational to an abelian variety, and dim W ≥ 2. Also: if W ⇢ C is a fibration whose general fibre over a Q-point is a unirational variety with a rational point (for example P¹), then π is constant on those fibres and factors through C. ∎

Corollary (KNOWN-IMPLICATION). No Diophantine definition of an infinite subset of Z in Q uses a single witness unknown (V would be a curve).

## 5. Theorem 4: no general-type quotient (conditional on BombieriLang)

Let f: W ⇢ Y be dominant, Y of positive dimension with a projective model Ȳ of general type over Q. W(Q) ∩ dom(f) is dense in W, so its image is dense in Ȳ, so Ȳ(Q) is Zariski dense. This contradicts `BombieriLang` for Ȳ (k = F = Q). Taking f = id: W is not of general type. ∎

This uses only the qualitative clause; the effective clauses (`BombieriLangWith`) bound heights of points outside an exceptional set and say nothing about non-general-type W.

## 6. Theorem 5: growth passes to the base (conditional on HeightGap and a rank bound)

Hypotheses: a dense open W° ⊆ W and a morphism f: W° → Y such that for every y ∈ Y(Q) used, the fibre W°_y is an open subset of an abelian variety A_y of dimension g over Q (a torsor with a point), the heights satisfy h(P) ≥ ĥ_{A_y}(P) − C(1 + h(y)) on the fibre (a Silverman–Tate bound for the family, which holds for a family given by a fixed projective embedding), and rank A_y(Q) ≤ r.

Count the honest witnesses in W° of integers in [−X, X], all of height ≤ T := p(log(X + 2)). Each lies in a fibre over y = f(P) with h(y) ≤ C'T + C'. Its canonical height is ≤ T + C(1 + C'T + C') ≤ C''T. By HeightGap, each fibre contains at most B(√(BC''T) + 1)^r such points. So

(2X + 1)/m − (witnesses off W°) ≤ N_Y(exp(C'T + C')) · B(√(BC''T) + 1)^r.

The witnesses off W° lie in a proper closed subset, and replacing W by a component of it if necessary (induction on dimension) we may assume they are a negligible proportion along the chosen sequence of X. Hence N_Y(exp(C'T)) ≥ X^{1−o(1)} = exp((T/C)^{1/a}(1 − o(1))): Y has superpolylogarithmic growth. If Y is a curve, its genus is 0: genus 1 gives N_Y(B) ≍ (log B)^{rk/2}, genus ≥ 2 finitely many points. ∎

Without the rank bound the argument fails: ranks in a family can be as large as a constant times h(y), and then B(√(BT)+1)^{cT} = exp(O(T log T)) can exceed X.

## 7. Theorem 6: surfaces

Let dim W = 2, W(Q) dense, π nonconstant (Theorems 1–2). Let W̃ be a smooth projective model over Q and κ its Kodaira dimension.

- κ = 2: excluded by Theorem 4.
- κ = −∞, W̃_Q̄ ruled over a curve C of genus ≥ 1: the ruling W̃ ⇢ C is defined over Q (it is the Albanese map / MRC fibration), C(Q) is dense, so C has genus 1 and is an elliptic curve of positive rank. The fibres over Q-points with a rational point are P¹; π is constant on them (Theorem 3), so π factors as g∘f with g a rational function on C, and π takes finitely many values on W(Q) by Theorem 3(b) applied to C. Excluded.
- κ = −∞, W̃ geometrically rational: by Iskovskikh, W̃ is birational over Q to a del Pezzo surface or a conic bundle over a conic. Del Pezzo of degree ≥ 3 with a rational point and conic bundles with a section are unirational (Segre, Manin, Kollár): excluded by Theorem 3(a). Remaining: del Pezzo of degree 1 or 2 and conic bundles without section.
- κ = 0: abelian surfaces are excluded (Theorem 3(b)); K3, Enriques, bielliptic remain.
- κ = 1: the elliptic fibration W̃ → C is canonical, hence defined over Q. If C has genus ≥ 2, Theorem 4 (with Y = C) excludes W. Properly elliptic surfaces over a base of genus 0 or 1 remain.

This is the list in the README. ∎

## 8. Theorem 7: consistency and what does not follow

BB's theorem gives V with π(V(Q)) = Z, so by Theorem 2 some W violates Mazur's conjecture; BB state that their Theorem A gives such a counterexample. The announced statements that concern rational points on positive-dimensional varieties (BombieriLangConjecture, UniformBombieriLang, VojtaConjecture, BombieriLangHeights, BombieriLangHypersurface, the Mordell family) are all statements about general-type or log-general-type varieties or curves of genus ≥ 2, or height inequalities with a canonical-divisor term that is vacuous when K is not big. None of them implies Mazur's conjecture, finiteness of real components, or an upper bound on point growth on K3, Enriques, bielliptic, properly elliptic or rational surfaces. So no announced statement contradicts BB.

For the same reason none of them excludes an honest definition: by Theorems 1–6 an honest definition needs a non-general-type W of dimension ≥ 2 with infinitely many real components of the point closure and superpolylogarithmic growth, and the varieties in the list of Theorem 6 (rational, K3 with dense points, elliptic surfaces over P¹) typically have polynomial growth. NP = D over Q is not decided. ∎

## Status

PROVED (unconditional): Theorems 1, 2, 3, 6 (given 4), 7. CONDITIONAL: Theorem 4 on BombieriLangConjecture.lean `BombieriLang`; Theorem 5 on LangSilvermanConjecture.lean `HeightGap` plus a stated rank hypothesis. OPEN: honest definability of Z in Q.
