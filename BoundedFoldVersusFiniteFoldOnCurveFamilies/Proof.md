# Bounded-fold versus finite-fold on curve families: proofs

## 0. Setting

A *family* is a finite system P = (P_1, …, P_s) ⊂ Z[a_1, …, a_k, x_1, …, x_m]. Parameters a range over Z^k; the
unknowns x range over a ring R (here R = Z, Q, or a number field K). For a ∈ C^k put V_a = {x ∈ C^m : P(a, x) = 0}
and V_a(R) = V_a ∩ R^m. As in the repository package SolutionCountLadderOnCurveFibres,

    𝓕_1 = {P : dim V_a ≤ 1 for every a ∈ C^k}   (curve families; membership is decidable by elimination).

Define the *fold* of P over R:

    fold_R(P) = sup_{a ∈ Z^k} #V_a(R) ∈ N ∪ {∞}.

P is *finite-fold* over R (FF_R) if every V_a(R) is finite, and *bounded-fold* over R (BF_R) if fold_R(P) < ∞.
BF ⇒ FF always. These are the notions in the Davis–Matiyasevich–Robinson discussion of finite-fold and single-fold
Diophantine representations, restricted to curve families.

Announced inputs (Alpöge and collaborator, announced December 2026, x.com/__alpoge__/status/2130080183470411888; full
proof not yet public), read from the Lean statement files:

- `UniformMordellCount.Statement` = `UniformPoints degreeBound`: for every number field F and every smooth proper
  geometrically integral curve C over F with genus(C) ≥ 2, #C(F) ≤ degreeBound(genus(C) + [F:Q]), where degreeBound is
  an explicit primitive-recursive-in-ack function. Points are F-rational points of the smooth proper model.
- `UniformMordellCountSharp.Count`: the same with ack(11, b + 5) in place of degreeBound(b). Either suffices below;
  write G(b) for whichever is used, and G*(n) = max_{b ≤ n} G(b) (computable).
- `UniformMordellCountSharp.Model` is used only in Remark 4.3.

Nothing else announced is used. Classical inputs: Mazur's torsion theorem; Merel's uniform torsion theorem (with an
explicit bound, Oesterlé, Parent); Faltings is not needed (it follows from the count).

## 1. Over Z: bounded-fold is Σ₂-complete (unconditional)

**Theorem 1.1 (PROVED, unconditional).** On 𝓕_1 over R = Z:
(a) BF_Z is Σ₂-complete; it stays Σ₂-complete on the subclass of families that are finite-fold, with one equation,
two unknowns and genus-0 fibres.
(b) "fold_Z(P) = ∞" is Π₂-complete.
(c) FF_Z is Π₁-complete (SolutionCountLadderOnCurveFibres, Cor. 1.2); "fold_Z(P) ≥ k" is Σ₁-complete.

*Proof.* Upper bounds. #V_a(Z) ≥ k + 1 is Σ₁ (search k + 1 distinct points, infinite fibres included). So
BF_Z ⟺ ∃k ∀a ¬(#V_a(Z) ≥ k + 1) is Σ₂, and its complement is Π₂.

Hardness. Reduce Fin = {e : W_e finite}, which is Σ₂-complete. By the DPRM theorem fix D_e ∈ Z[n, z_1, …, z_r],
uniformly in e, with n ∈ W_e ⟺ ∃z ∈ N^r D_e(n, z) = 0. By Matiyasevich's Diophantine definition of exponentiation fix
E ∈ Z[n, μ, w_1, …, w_q] with μ = 2^n ⟺ ∃w ∈ N^q E(n, μ, w) = 0 (for n ∈ N). Make every parameter range over Z by
replacing each natural-number variable by a sum of four squares of integer parameters. Put

    s(a) = D_e(n, z)² + E(n, μ, w)²,      P_e(a; x, y) = (xy − μ)² + s(a)².

(i) P_e ∈ 𝓕_1: for every complex a, (xy − μ)² + s² is a nonzero polynomial in (x, y), so V_a is a plane curve
(xy = μ ± i s).
(ii) Integer parameters with s(a) ≠ 0: s(a)² ≥ 1 and (xy − μ)² ≥ 0, so V_a has no real point; #V_a(Z) = 0.
(iii) s(a) = 0: then μ = 2^n with n ∈ W_e, and V_a(Z) = {xy = 2^n} = {(±2^i, ±2^{n−i}) (same sign) : 0 ≤ i ≤ n},
exactly 2(n + 1) points.
So every fibre is finite, and fold_Z(P_e) = sup{2(n + 1) : n ∈ W_e} (0 if W_e = ∅), which is finite iff W_e is finite.
e ↦ P_e is computable, giving (a) and (b). The fibres are the genus-0 curves xy = μ (doubled), with one equation and
two unknowns. For (c), "fold ≥ k" contains the Σ₁-complete "some fibre nonempty" (k = 1; DPRM with the gadget of (ii)).
∎

*Remark 1.2.* The fibres in the reduction are split tori G_m (two places at infinity): finite but arbitrarily large
integral point sets come from divisor counting. Theorem 3.1 below shows that over Z this is the only source in genus
0, and that genus 1 is a second source (Example 3.3).

## 2. Over Q: finite counts on curves, and the collapse BF = FF

**Lemma 2.1 (accounting, PROVED).** Let P ∈ 𝓕_1 have m unknowns and total degree ≤ d in x, and put Δ = d^m,
γ = (Δ − 1)(Δ − 2)/2. Let K be a number field of degree σ and a ∈ O_K^k. If V_a(K) is finite then

    #V_a(K) ≤ N(d, m, σ) := Δ + Δ·( Δ² + max( T(σ), G*(γ + σ) ) ),

where T(σ) is Merel's bound for #E(K)_tors over fields of degree σ (T(1) = 16, Mazur), provided the uniform count
G(genus + σ) holds for curves of genus ≥ 2 over K. Over Q: N(d, m) := N(d, m, 1).

*Proof.* By the refined Bézout inequality (Fulton; Heintz) the sum of the degrees of the irreducible components of V_a
over Q̄ is ≤ Δ; so there are ≤ Δ components, each of degree ≤ Δ. Isolated points contribute ≤ Δ. Let Z be a
one-dimensional component.
- Z not fixed by Gal(Q̄/K): pick τ with τZ ≠ Z. Every K-point of Z lies in Z ∩ τZ, a finite set of size
  ≤ deg Z · deg τZ ≤ Δ² (Bézout inequality).
- Z fixed by Galois, so defined over K and geometrically integral. Let ν: Z̃ → Z̄ be the normalisation of the
  projective closure. Z(K) ⊂ Sing(Z)(K) ∪ ν(Z̃(K)). #Sing(Z) ≤ Δ² (a generic linear projection to A² is birational
  onto a plane curve of degree ≤ Δ and injective on the finite set Sing(Z); singular points map to singular points, and
  a reduced plane curve of degree Δ has ≤ Δ(Δ−1)/2 singular points). The geometric genus g of Z̃ is at most the plane
  bound γ (Castelnuovo's bound for a curve of degree ≤ Δ is ≤ γ).
  - g = 0: if Z̃(K) ≠ ∅ then Z̃ ≅ P¹_K and Z(K) is infinite (ν is finite, so infinitely many points of Z̃(K) map to
    points of Z). Since V_a(K) is finite, Z̃(K) = ∅ and Z(K) ⊂ Sing(Z), ≤ Δ² points.
  - g = 1: Z̃(K) finite and nonempty makes Z̃ an elliptic curve of rank 0 over K, so #Z̃(K) ≤ T(σ).
  - g ≥ 2: #Z̃(K) ≤ G(g + σ) ≤ G*(γ + σ) (announced count).
Summing over ≤ Δ components gives the bound. ∎

**Theorem 2.2 (PROVED using the announced UniformMordellCount.Statement, or UniformMordellCountSharp.Count).** For
P ∈ 𝓕_1 with m unknowns and x-degree ≤ d, over R = Q:
(a) FF_Q(P) ⟺ BF_Q(P) ⟺ fold_Q(P) ≤ N(d, m). In particular "fold_Q(P) = ∞" ⟺ ∃a #V_a(Q) ≥ N(d, m) + 1.
(b) BF_Q and FF_Q on 𝓕_1 are Π₁-complete; "fold_Q(P) = ∞" is Σ₁-complete.
(c) The same over a number field K of degree σ (parameters in O_K), with N(d, m, σ), uniformly in K of degree ≤ σ.

*Proof.* (a) is Lemma 2.1 applied fibre by fibre. (b) Upper bound: by (a), BF_Q ⟺ ∀a ¬(#V_a(Q) ≥ N + 1), which is Π₁
(rational points enumerable, distinctness decidable). Hardness, unconditional: for R ∈ Z[a] put

    Q_R(a; x, y) = R(a)·(x² + y² + 1) + y.

For complex a this is a nonzero polynomial (the y term), so Q_R ∈ 𝓕_1. If R(a) = r ∈ Z∖{0}, the fibre is
x² + (y + 1/(2r))² = 1/(4r²) − 1 < 0, with no real point. If R(a) = 0 the fibre is the line y = 0, infinite. So FF_Q(Q_R)
⟺ BF_Q(Q_R) ⟺ R has no integer zero, which is Π₁-complete (DPRM), and "fold = ∞" ⟺ R has an integer zero (Σ₁-complete).
(c) Same proof with Merel and G(g + σ). ∎

**Proposition 2.3 (PROVED, unconditional: what is true without the announcement).** Over Q on 𝓕_1:
(i) FF_Q is Π₁-complete. "Some fibre is infinite" is Σ₁: a fibre is infinite iff some Q-component of geometric genus 0
has a smooth Q-point or some Q-component of genus 1 has a point of infinite order (Faltings excludes genus ≥ 2, and
"infinite order" is "not of order ≤ 12" by Mazur, a finite check once a point is found).
(ii) BF_Q is Σ₂ and Π₁-hard.
(iii) Equivalence: BF_Q = FF_Q on all of 𝓕_1 ⟺ the weak uniformity conjecture over Q (for each g ≥ 2 there is
B(Q, g) with #C(Q) ≤ B(Q, g) for every genus-g curve C/Q). The same over each number field K.

*Proof of (iii).* ⇐ is Lemma 2.1 with B(Q, g) in place of G. ⇒: suppose genus-g curves over Q with unboundedly many
points exist. Every genus-g curve over Q has a birational plane model over Q of some degree δ ≤ δ(g) (map by a
tricanonical system |3K|, of degree 6g − 6 ≥ 2g + 1, which is defined over Q and very ample, then project
generically to P² over Q; the model can be chosen with the coefficient of x^δ nonzero). Plane curves of degree δ whose
coefficient of x^δ is nonzero form an affine space A_δ; the locus Γ ⊂ A_δ of geometrically integral curves of geometric
genus g is constructible and defined over Q (standard; computable by elimination), so Γ = ∪_j (V(I_j) ∖ V(h_j)).
For each j take the family with parameters a ∈ Z^{dim A_δ} (clear denominators) and unknowns x, y, t:

    f_a(x, y) = 0,   I_j(a) = 0,   t·h_j(a) = 1.

Fibres over complex a are empty or the curve f_a = 0 (copied once in t), so the family is in 𝓕_1; every fibre over an
integer a in Γ is a genus-g curve, which has finitely many points (Faltings), so the family is FF. A curve C with
#C(Q) = M has a plane model of degree ≤ δ(g) with ≥ M − δ(g)² rational points (at most δ² points of C̃ lie over
singular points of the model). So one of the finitely many families has unbounded fold: FF but not BF. ∎

So the announced count turns BF_Q on curve families from "Σ₂ and Π₁-hard" into "Π₁-complete with explicit
fold bound", and Proposition 2.3(iii) shows this is exactly the content of uniform boundedness over Q, nothing more.

## 3. Where finite counts are bounded: by genus, over Z and over Q

**Theorem 3.1 (PROVED; the genus ≥ 2 row uses the announced count).** For a family in 𝓕_1 consider the integral
points lying on fibre components of a given geometric genus.

| genus of fibre components | over Q (finite fibres) | over Z (finite fibres) |
|---|---|---|
| 0 | ≤ Δ² per component (only singular points), unconditional | unbounded (Theorem 1.1, xy = 2^n) |
| 1 | ≤ 16 + Δ² per component (Mazur), unconditional | unbounded (Example 3.3) |
| ≥ 2 | ≤ G*(γ + 1) + Δ² per component (announced count) | same bound (Z-points ⊂ Q-points) |

*Proof.* The Q column is Lemma 2.1. The Z column, genus ≥ 2: V_a(Z) ⊂ V_a(Q). Genus 0: Theorem 1.1. Genus 1:
Example 3.3. ∎

**Example 3.3 (PROVED, unconditional).** Genus-1 curve families over Z with finite but unbounded integral point counts.
Let E: Y² = X³ − 2, which has rank 1 with generator P = (3, 5). Write nP = (α_n/δ_n², β_n/δ_n³) in lowest terms. For
M ≥ 1 put u_M = δ_1 δ_2 ⋯ δ_M. The curve E_M: y² = x³ − 2u_M⁶ has the integral points (u_M² X(nP), u_M³ Y(nP)),
1 ≤ n ≤ M, which are distinct, and finitely many integral points in total (Siegel). The fibre c = 0 (cusp y² = x³,
infinitely many integral points) must be excluded: c ≠ 0 ⟺ ∃u, v, w ∈ Z with cu = (2v − 1)(3w − 1). With parameters
(c, u, v, w) and s = cu − (2v − 1)(3w − 1), the family (y² − x³ + 2c⁶)² + s² = 0 is in 𝓕_1 (a nonzero polynomial in
(x, y) for every complex parameter), every integral fibre is empty or the curve E_c with c ≠ 0, so it is finite-fold over
Z, and it is not bounded-fold. Over Q the same family has fold = ∞ (each nonempty fibre is isomorphic over Q to E, of
rank 1), consistent with Theorem 2.2.

**Corollary 3.4.** Over Z on 𝓕_1, BF_Z is Σ₂-complete already on genus-0 families. On families all of whose fibre
components have geometric genus ≥ 2 (a decidable subclass after computing the genus of the generic fibre components and
of the finitely many special fibres), fold_Z(P) ≤ N(d, m) using the announced count, so BF_Z = FF_Z = true there; the
family-level counting questions on this subclass are Σ₁ ("fold ≥ k") and fold is computable from 0′ with finitely
many queries.

## 4. Reverse direction: what this says about the announced statements

**Remark 4.1 (logical form).** UniformMordellCount.Statement is equivalent to a Π₁ arithmetic sentence: number
fields and curves can be enumerated by explicit models, the genus of an explicit curve is computable, and the claim is
that no curve has G(g + [F:Q]) + 1 distinct F-points. So if it is false, a finite counterexample exists; it cannot be
refuted by any non-constructive argument that does not produce a curve and its points. The same holds for
UniformMordellCountSharp.Count.

**Remark 4.2 (consistency).** By Proposition 2.3(iii), any Σ₂-hardness proof for BF_Q on curve families would refute
the announced count; no such proof is known, and the known Σ₂-hardness (Theorem 1.1) lives over Z, in genus 0, where
the announcement says nothing. The best known lower bounds for max #C(Q) in genus 2 (hundreds of points) are far
below ack(11, 8). No tension found.

**Remark 4.3 (the Model part, strong uniformity up to K-isomorphism).** `UniformMordellCountSharp.Model` says: a
genus-g curve over F with more than ack(18, g + 5) points has a plane model P with degree ≤ ack(18, g + 5) and
height(P) ≤ ack(18, g + [F:Q] + 5)·(1 + log |disc F|). By Northcott there are finitely many such P over F, and P
determines the function field, so: for each F and g there are finitely many curves up to F-isomorphism with more than
ack(18, g + 5) F-points, and the list is computable (enumerate the models and count points; exact counts are
computable using the announced EffectiveMordell `Plane`). This is the "strong uniformity" statement of Caporaso–Harris–
Mazur, in the form up to F-isomorphism. Caporaso, Harris and Mazur (corrections, 2021/2022) note that their 1997
argument from Lang's conjecture gives this only up to Q̄-isomorphism; the announced `Model` asserts the F-isomorphism
form directly. For families this was used in the repository package AnnouncedHeightLowerBoundsTorsionAndRanks (item 5).
Consequence for folds: in a curve family over Q whose generic fibre has genus g ≥ 2 and is non-isotrivial, all but
finitely many (computable) fibres have ≤ ack(18, g + 5) points; so the fold over Q is ≤ ack(18, g + 5) outside a
computable finite set of parameters.

## 5. Self-check

- Quantifiers: fold is a sup over integer parameters; the class 𝓕_1 uses complex parameters (decidable membership).
  In Theorem 1.1 the parameters encoding natural numbers are sums of four squares, so all parameters range over Z.
- Theorem 1.1 is unconditional and uses only DPRM and Matiyasevich's exponential definition.
- Theorem 2.2 uses the count for curves over Q (σ = 1) and Mazur. Over K, Merel. Effective constants: N(d, m) is
  computable because G* is.
- Integral vs rational: the Q column of Theorem 3.1 counts Q-points of the affine fibre, including singular ones.
- Weakest step: the accounting in Lemma 2.1 (refined Bézout for systems with arbitrarily many equations, the singular
  point count via generic projection, Castelnuovo's bound); every constant is crude but only finiteness and
  computability of N(d, m) matter. In Prop. 2.3(iii), constructibility of the genus-g locus is cited as standard.
