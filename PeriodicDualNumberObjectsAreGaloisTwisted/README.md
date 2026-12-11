# Periodic dual-number objects are Galois-twisted

**Summary.** The counterexample of Hexagon 2612.01270 (Tang) to the strong no loop conjecture is built from a module V over a finite algebra E with three properties:
- its stable endomorphism ring is a twisted ring of dual numbers R = D[t; τ]/(t²);
- it sits in a periodic exact sequence 0 → V → V ⊕ P → V → 0 whose maps are t;
- maps from V into projectives extend along that sequence.

We isolate this configuration ("periodic dual-number object") and prove three things:
1. **Twist law.** On a finite-dimensional algebra over any field, such an object forces τ to act nontrivially on the centre of D. Over an algebraically closed field it cannot exist at all.
2. **Where Tang's example comes from.** It is the Frobenius-twisted cusp D⟨⟨t², t³⟩⟩ ⊂ D[[t; τ]] with its normalisation, truncated and then deformed. Twisted cusps carry the configuration for every τ, including complex conjugation over ℝ.
3. **The deformation is necessary.** Plain truncations of a twisted cusp always double the stable endomorphism ring, for every τ.

Through Igusa–Liu–Paquette, a consequence in singularity theory: the stable category of maximal Cohen–Macaulay modules over the cusp k[[t², t³]] (k algebraically closed) admits no fully faithful triangle functor into the stable category of any finite-dimensional self-injective algebra.

## The law

A *configuration* with data (D, τ) is a tuple (E, V, ψ, P) where:
- E is a finite-dimensional k-algebra and P is projective;
- (a) End‾(V) = D ⊕ ψ̄D, with ψ̄d = τ(d)ψ̄ and ψ̄² = 0;
- (b) 0 → V → V ⊕ P → V → 0 is exact, with V → V components ±ψ;
- (c) maps from V to projectives extend along the first map.

For self-injective E, (c) is automatic and (b) is a triangle V →t V →t V → ΣV.

- **Thm 1 (realisation, abstracted from 2612.01270 §§4–5).** A configuration yields A of finite global dimension with A ↠ R(D, τ), and hence a simple L with End = D, pd L < ∞ and Ext¹(L, L) ≠ 0.
- **Thm 2 (twist law).** If Z(D)/k is separable, then τ|_{Z(D)} ≠ id. Over k̄ there is no configuration.
- **Cor 2.1.** The cusp's MCM stable category has no fully faithful triangle functor into a finite self-injective stable category.
- **Thm 3 (twisted cusps).** For O_τ = {Σ a_i t^i : a_1 = 0} ⊂ Ō = D[[t; τ]]:
  - Hom_O(Ō, O) = t²Ō and End_O(Ō) = Ō;
  - 0 → Ō →(t·, t²·) Ō ⊕ O →(t·, −incl) Ō → 0 is exact, and maps into O extend along it;
  - End‾(Ō) = R(D, τ).
- **Remark.** Tang's (E, V) at x = δ = 0 is exactly (O/s⁸, Ō/s⁸) for D = F₈ and τ = Frobenius. τ³ = 1 is what makes his b = t³ linear.
- **Thm 4 (doubling).** For every τ and N ≥ 2, End‾_{O/s^N}(Ō/s^N) has D-dimension 4, not 2.
- **Lemmas 5–6 (real case).** A counterexample with a quadratic endomorphism field follows from any algebra B with an involution θ swapping two finite-pd simples joined by an arrow. No monomial B works.

## Instance table

| Known result | How the law recovers it |
|---|---|
| Igusa–Liu–Paquette 2011: strong no loop over algebraically closed fields | τ = id forces no configuration (Thm 2), which is the contrapositive used in Cor 2.1 |
| NoLoopsOnlyInGaloisTwistedComponents (ee36323): finite pd kills the untwisted part | The extension carried by R is untwisted exactly when τ|_F = id (Lemma 2) |
| Tang, Hexagon 2612.01270: counterexample over F₂ with End = F₈ | A configuration with τ = Frobenius. Its source is the deformed Frobenius-twisted cusp (Remark, Thm 3) |
| Cusp k[[t², t³]]: the normalisation has stable End k[t]/(t²) and is Ω-periodic (Yoshino, AR theory of A₂ curves) | Thm 3 with τ = id: the configuration exists in the infinite (MCM) world |
| k[x]/(x⁴), M = k[x]/(x²): stable End k[x]/(x²), ΣM = M, but the cone of x is M₁ ⊕ M₃ (AR sequence) | Consistent with Thm 2: the periodic triangle fails exactly as forced |
| Bautista–Smalø: no loops in AR quivers of Artin algebras, versus the loop in the AR quiver of the A₂ curve | Analogue at the level of triangles: Cor 2.1 |

## New cases (proved)

- Twisted cusps over every (D, τ), in particular ℂ⟨⟨t², t³⟩⟩ ⊂ ℂ[[t; conj]] over ℝ, carry the configuration with R = ℂ[t; conj]/(t²) (Thm 3).
- Plain truncations never work, for any τ (Thm 4). This explains why 2612.01270 needs the nilpotent x and the derivation δ.
- The cusp singularity category has no finite self-injective model (Cor 2.1).

## Results

| Statement | Status |
|---|---|
| Thm 1: configuration ⇒ finite gl. dim. A ↠ R(D, τ) and a simple with Ext¹ ≠ 0 | PROVED, using the construction of 2612.01270 §§4–5 as claimed there |
| Thm 2: twist law; no configuration over k̄ | PROVED (uses Thm 1 and Igusa–Liu–Paquette via ee36323) |
| Cor 2.1: cusp MCM stable category not embeddable in finite self-injective stable categories | PROVED, conditional on 2612.01270 §§4–5 |
| Thm 3: twisted cusps carry the configuration, every τ | PROVED |
| Tang's (E, V) at x = δ = 0 is the truncated Frobenius-twisted cusp | PROVED (coordinate check) |
| Thm 4: plain truncations double the stable End | PROVED |
| Lemma 5 (descent from a θ-symmetric algebra), Lemma 6 (monomial obstruction) | PROVED |
| Strong no loop over ℝ (quadratic endomorphism field) | OPEN, reduced to a finite deformation of ℂ⟨⟨t², t³⟩⟩ or a non-monomial θ-symmetric algebra |

Status: written proof, not independently audited.

**Score: 5/10.** The law ties a refuted named conjecture (strong no loop) to commutative singularity theory: periodic dual-number objects live in singularity categories but not in finite stable categories unless Galois-twisted. It explains the shape of Tang's construction. It does not settle the real case.

## Not-a-renaming check

None of the instances alone implies Cor 2.1 or Thm 4. Igusa–Liu–Paquette says nothing about stable categories or the cusp. Tang's paper does not identify its algebra as a twisted cusp or show that the deformation is necessary. Bautista–Smalø concerns irreducible maps, not triangles with a dual-number endomorphism ring.

## Open questions

1. Is there a finite configuration with data (ℂ, conj), i.e. a deformation of ℂ⟨⟨t², t³⟩⟩/(s^N) that kills ε₁, ε₂? This would refute strong no loop over ℝ.
2. A non-monomial algebra with an involution swapping two finite-pd simples joined by an arrow (Lemma 5)?
3. Is Thm 1 reversible: does every strong no loop counterexample come from a configuration?
4. Which other Gorenstein singularities (A_{2m} curves, twisted forms) carry periodic dual-number objects, and do all their finite models require twists?

## Credits

- Hexagon 2612.01270, Q. Tang, *A counterexample to the no loop and strong no loop conjectures* (Sections 4–5 used as claimed there).
- K. Igusa, S. Liu, C. Paquette, *A proof of the strong no loop conjecture*, Adv. Math. 228 (2011).
- O. Iyama, *Finiteness of representation dimension*, PAMS 131 (2003). J. Rickard, *Morita theory for derived categories*, JLMS 39 (1989).
- E. L. Green, D. Happel, D. Zacharia, projective resolutions over monomial algebras. R. Bautista, S. O. Smalø, *Nonexistent cycles*, Comm. Algebra 11 (1983). Y. Yoshino, *Cohen–Macaulay modules over Cohen–Macaulay rings* (1990). H. Knörrer, *Cohen–Macaulay modules on hypersurface singularities I*, Invent. Math. 88 (1987).
- Builds on NoLoopsOnlyInGaloisTwistedComponents (ee36323).
