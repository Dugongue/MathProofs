# Koras–Russell forms and semi-abelian complements carry no rigid entire witnesses: proofs

Informal written proof, not independently audited.

## 0. Setting

Notation as in the package `OkaFibresAndSemiAbelianTorsorsAreNotRigid`: O = O(C), K = C(z), M = fraction field of O. A witness p ∈ O^n of a system S ⊂ Q̄[z][x_1, …, x_n] has Zariski closure V ⊂ A^n_K. p is *rigid at (Σ, N) in f ∈ K[V]* if every witness p′ with closure in V and the same N-jets as p on the finite set Σ has f(p′) = f(p); f is *transcendental* if f(p) ∉ K. A Diophantine definition of E = {(c, e^{cz})} over O needs witnesses rigid in e^{cz} (`SplitGroupActionsAndRigidEntireWitnesses`, Corollary D).

That package left open: (Q1) is the Koras–Russell cubic elliptic or Oka, and can twisted forms of it carry rigid witnesses; (Q2) semi-abelian G with a divisor D that is not stable under the torus.

Cited inputs.

(C1) **Leuenberger**, (Volume) density property of a family of complex manifolds including the Koras–Russell cubic threefold, Proc. Amer. Math. Soc. 144 (2016), arXiv 1507.03842: the Koras–Russell cubic threefold X_KR = {x²y + x + s² + t³ = 0} ⊂ C⁴ has the density property (proved there for a family of hypersurfaces x²y = a(z̄) + x b(z̄) under conditions on a, b; X_KR is a member). Used as cited.

(C2) For a Stein manifold Y with the density property, complete holomorphic vector fields span T_yY at every point y, and Y is elliptic in Gromov's sense, in particular Oka (Varolin; Kaliman–Kutzschebauch; see Forstnerič's book *Stein manifolds and holomorphic mappings*, and the survey of Forstnerič and Kutzschebauch, arXiv 2111.08802, §8). Used as cited.

(C3) **Log Bloch–Ochiai (Noguchi, 1981)**: the Zariski closure of the image of a holomorphic map C → G_0 into a semi-abelian variety is a translate b + H of a semi-abelian subvariety H. Used as cited.

(C4) **Noguchi, On holomorphic curves in semi-abelian varieties, Math. Z. 228 (1998), arXiv math/9604223**: if G_0 is a semi-abelian variety and D a non-zero effective reduced divisor on G_0, every holomorphic curve f : C → G_0 ∖ D is algebraically degenerate (its image is not Zariski dense). Used as cited.

(C5) The coset theorem (`EntireSectionsOfTwistedToriAreCosets`): the K-closure of an entire section of a K-torus T is t·T′ with T′ a K-subtorus and t ∈ T(K).

(C6) `TwistedFormsAndRigidEntireWitnesses`, Theorem 1: if a connected linear algebraic K-group acts on V, every witness with closure V is non-rigid (at any (Σ, N)) in every f ∈ K[V] that is not invariant under the group.

(C7) `OkaFibresAndSemiAbelianTorsorsAreNotRigid`, Corollary 2(a): if V_L ≅ Y_L over a finite extension L/K for a smooth affine variety Y over C that is Gromov-elliptic, and V is smooth with connected fibres over C minus a finite set, no witness with closure V is rigid in a transcendental function.

## 1. Koras–Russell forms

**Theorem A.** Let Y be a smooth affine complex variety with the density property (for example X_KR, or any member of the family in (C1) to which (C1) applies). Let V be a K-variety, smooth with connected fibres over C minus a finite set, such that V_L ≅ Y_L for a finite extension L/K. Then no witness with closure V is rigid in a transcendental function, at any finite Σ and jet order N. In particular no closure that is a twisted form of the Koras–Russell cubic carries a witness of a Diophantine definition of E.

*Proof.* Y is Stein (affine). By (C2) it is Gromov-elliptic. Apply (C7). For E, Corollary D of `SplitGroupActionsAndRigidEntireWitnesses`. ∎

**Corollary A′ (coefficient families).** For a(z), b(z) ∈ K^×, the family x²y + x + a(z)s² + b(z)t³ = 0 over K is a twisted form of X_KR: over L = K(√a, ∛b) the substitution s ↦ s/√a, t ↦ t/∛b is an L-isomorphism to X_KR ⊗ L. Hence these families carry no rigid witness. The same holds for any form obtained from X_KR by a K̄-automorphism of the ambient A⁴ that is defined over a finite extension of K.

Remarks.
1. The algebraic symmetries of X_KR do not suffice: its locally nilpotent derivations x²∂_s − 2s∂_y and x²∂_t − 3t²∂_y vanish on x = 0 (its Makar-Limanov invariant is C[x]), and the C^*-action λ·(x, y, s, t) = (λ⁶x, λ^{−6}y, λ³s, λ²t) has fixed points. So Corollary 2(b) of the earlier package does not apply; the holomorphic density property is what gives ellipticity. The step is a corollary of (C1)–(C2); no priority is claimed for the ellipticity of X_KR, which is known.
2. Theorem A covers only isotrivial twists. A non-isotrivial family of Koras–Russell type threefolds needs fibre-dominating sprays depending holomorphically on z; this would follow from a parametric version of (C1) and is not proved here.

## 2. Semi-abelian complements of arbitrary divisors (constant models)

Let G_0 be a semi-abelian variety over C, 0 → T_0 → G_0 → A_0 → 0, and D_0 ⊂ G_0 a non-zero effective reduced divisor, *not necessarily T_0-stable*, such that X_0 := G_0 ∖ D_0 is affine. Fix a closed embedding X_0 ⊂ A^n over C.

**Theorem B.** Let p ∈ O^n be a witness with p(z) ∈ X_0 for every z ∈ C. Then:
 (i) the Zariski closure (over C) of p(C) is b + H with H ⊂ T_0 a subtorus and b + H ⊂ X_0;
 (ii) the K-closure of p is V = c + H′_K with H′ ⊂ H a subtorus and c ∈ (b + H)(K);
 (iii) p is rigid in no transcendental function, at any (Σ, N).
In particular no such witness belongs to a Diophantine definition of E.

*Proof.* (i) p : C → X_0 ⊂ G_0 is holomorphic (X_0 is open in G_0 and its coordinates are entire along p). By (C3) the Zariski closure of p(C) is b + H for a semi-abelian subvariety H. Suppose (b + H) ∩ D_0 ≠ ∅. Since p(C) ⊂ b + H misses D_0, b + H ⊄ D_0, so dim H ≥ 1 and (b + H) ∩ D_0 is non-empty of pure codimension one in b + H (locally cut out by one equation that is not identically zero on the irreducible b + H); let D′ be the reduced divisor on H given by its translate by −b. Then z ↦ p(z) − b is a holomorphic curve C → H ∖ D′ with Zariski-dense image, contradicting (C4). Hence b + H ⊂ X_0. It is closed in G_0, hence closed in the affine X_0, hence affine, so H is an affine algebraic group. Its abelian quotient is then both affine (a quotient of an affine group) and complete, hence a point: H is a torus. Its image in A_0 is a complete affine connected group, a point, so H ⊂ T_0.

(ii) The map H → b + H, h ↦ b + h, is an isomorphism of C-varieties whose inverse is the restriction of x ↦ x − b; both are regular. Composing p with the inverse and with an isomorphism H ≅ G_m^h over C gives coordinates of p − b that are regular functions of p, hence entire, and invertible in O (they are units on G_m^h, so their inverses are also regular functions of p). So p − b is an entire section of the split K-torus H_K, and (C5) gives its K-closure as t·H′_K with t ∈ H(K), H′ a subtorus. Translating by b: V = c + H′_K, c = b + t.

(iii) The split torus H′_K acts on V by translation, over K. Over K̄ this action is simply transitive, so K[V]^{H′} = K. A transcendental f ∈ K[V] is therefore not H′-invariant, and (C6) moves it at any (Σ, N). For E use Corollary D of `SplitGroupActionsAndRigidEntireWitnesses`. ∎

Remarks.
1. With T_0 = 0 (G_0 = A_0 abelian), Theorem B says every entire point of A_0 ∖ D_0 is constant: the pole-free case of Lemma 3 of the earlier package. With A_0 = 0 it says entire curves in (C^*)^m ∖ D_0 lie in torus cosets inside the complement, which is also a consequence of Borel's theorem.
2. The difference from the earlier package: there the divisor had to be a union of torus orbits (D = π^{-1}(D_A)), so the torus acts on X; here the torus need not act on X at all, and the acting group H′ is found inside X from the entire curve.

## 3. What is not proved

1. **Constant models up to K-isomorphism.** If X is only K-isomorphic to X_0 ⊗ K, the transported curve is meromorphic and may meet D_0 or the boundary of G_0 at finitely many points. (C4) needs the divisor to be omitted. The truncated second main theorem of Noguchi–Winkelmann–Yamanoi bounds T_f(r; D̄_0) by O(log r) in that situation, but this does not exclude a Zariski-dense curve when D̄_0 is not big. Open.
2. **Isotrivial after a finite extension.** The witness then lives on a finite branched cover of C; (C3)–(C4) are stated for C. Open.
3. **Non-constant (A, D).** The family big Picard hypothesis (entire sections of hyperbolic fibrations are algebraic) remains open.
4. **Non-isotrivial Koras–Russell type families** (§1, Remark 2). Open.
5. Whether E is Diophantine over O(C): open.

## 4. Weakest steps

1. (C1) and (C2) are used as cited; the deduction "Stein with density property ⇒ elliptic" is quoted from the survey literature, not re-proved.
2. (C4) is used in the form "a holomorphic curve omitting a non-zero effective divisor of a semi-abelian variety is not Zariski dense", applied to the semi-abelian variety H; we did not reopen the proof.
3. (ii) uses that a closed subvariety b + H of X_0 isomorphic to a torus gives unit coordinates along p; this is immediate because the isomorphism and its inverse are regular on b + H.

## 5. References

- M. Leuenberger, (Volume) density property of a family of complex manifolds including the Koras–Russell cubic threefold, Proc. Amer. Math. Soc. 144 (2016); arXiv 1507.03842.
- D. Varolin, The density property for complex manifolds and geometric structures, J. Geom. Anal. 11 (2001). S. Kaliman, F. Kutzschebauch, Criteria for the density property of complex manifolds, Invent. Math. 172 (2008).
- F. Forstnerič, *Stein manifolds and holomorphic mappings*, 2nd ed., Springer 2017; F. Forstnerič, F. Kutzschebauch, The first thirty years of Andersen–Lempert theory, arXiv 2111.08802.
- M. Koras, P. Russell (the cubic threefold); L. Makar-Limanov (its invariant).
- J. Noguchi, Lemma on logarithmic derivatives and holomorphic curves in algebraic varieties, Nagoya Math. J. 83 (1981).
- J. Noguchi, On holomorphic curves in semi-abelian varieties, Math. Z. 228 (1998); arXiv math/9604223.
- J. Noguchi, J. Winkelmann, K. Yamanoi, The second main theorem for holomorphic curves into semi-abelian varieties, Acta Math. 188 (2002).
- Earlier packages of this repository: `OkaFibresAndSemiAbelianTorsorsAreNotRigid`, `SplitGroupActionsAndRigidEntireWitnesses`, `TwistedFormsAndRigidEntireWitnesses`, `EntireSectionsOfTwistedToriAreCosets`.
