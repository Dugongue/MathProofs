# The curve layer of Hilbert's tenth problem over global function fields

**Status: informal, not independently audited. Revised 2026-12-10.** Theorem 1(a) is proved unconditionally (the Frobenius-orbit argument was rewritten; orbits are full, not periodic). Theorem 1(b) and the genus ≥ 2 non-isotrivial part of 1(c) are proved modulo EH_p: effectivity of the constant in the characteristic-p height inequality of Kim (Compositio 105, 1997), cited from opened sources (arXiv math/0210330, 1905.02795, 1805.10897). The first version's recalled description of Szpiro's bound is withdrawn. *Second revision (12-10):* two opened sources state that Szpiro's characteristic-p height bound (Astérisque 86, 1981) is explicit and effective: Voloch's survey (Cortona 1994) and Pacheco–Pazuki arXiv 1208.5610, §1. The bound depends on a semistable model, which is computable after a finite extension. So EH_p is Szpiro's theorem as reported there. Only the explicit formula is unread, because the original was not obtainable (Proof, §3). Theorem 2 is proved modulo the Tate conjecture for divisors on elliptic surfaces over finite fields, and is unconditional on the families listed.

## Setting

K is a global function field: the function field of a smooth projective geometrically integral curve B over a finite field F_q, of any characteristic p (including 2 and 3). CL_K asks: given a quasi-projective curve over K by equations, does it have a K-point? R_K is the function E ↦ rank E(K) on elliptic curves over K. Over global function fields E(K) is finitely generated for every E, including constant and isotrivial ones (Lang–Néron, together with finiteness of the constant field).

## Main results

**Theorem 1 (curve layer ≡ ranks).**
(a) *Isotrivial curves of genus ≥ 2.* For C/K isotrivial of genus g ≥ 2, with constant model D over the constant field F' (order Q) of a splitting extension L/K with group G: C(K) ≅ D(F')^G ⊔ {Φ^m ∘ h : m ≥ 0, h ∈ H^G}, where Φ is the absolute Q-Frobenius of D, H is the finite computable set of non-constant morphisms of inseparable degree < Q, and H^G its fixed points under the twisted Galois action. The fixed-point condition does not depend on m. Point existence (also on punctured curves) is decidable unconditionally.
(b) *Non-isotrivial curves of genus ≥ 2.* C(K) is finite (Samuel), and computable modulo EH_p (Kim's inequality h ≤ p^e(2g − 2)d + O(√h), with p^e the inseparable degree of the moduli map).
(c) Hence CL_K ≡_T R_K modulo EH_p, uniformly in K; unconditionally CL_K ≡_T R_K ⊕ F_K^{ni} (point sets of non-isotrivial genus ≥ 2 curves). The reduction R_K ≤ CL_K is truth-table (ℓ-covering probes, ℓ ≠ p), and CL_K ≤ R_K uses (a), (b), Hasse's theorem for conics and descent in genus one. Without (b): CL_K^{≤1} ≡_T R_K, and the isotrivial part of genus ≥ 2 is decidable.

**Theorem 2 (where the layer is decided).** One uniform algorithm computes R_K(E), and hence decides every curve whose genus-one Jacobians are among such E, on the locus where Sha(E) is finite. That locus is the same as where R = ord_{s=1} L(E,s), and the same as where the Tate conjecture T¹ holds for the elliptic surface of E over F_q. This includes, unconditionally:
- every isotrivial E (Milne: BSD for constant abelian varieties, transported to isotrivial twists [recalled]);
- every E whose elliptic surface is rational or K3 (the Tate conjecture for K3 surfaces over finite fields);
- Ulmer's curves y² + xy = x³ − t^d over F_p(t) with d | p^f + 1 (Ulmer, Annals 155, 2002), which have unbounded rank.

**Corollary 3 (placement of undecidability).** Hilbert's tenth problem is undecidable over every global function field (Pheidas 1991 for F_q(t), q odd; Videla 1994 for characteristic 2; Shlapentokh and Eisenträger for all global function fields [recalled]). By Theorems 1 and 2, if T¹ holds for elliptic surfaces over finite fields, this undecidability is carried only by varieties of dimension ≥ 2. Unconditionally, it is not carried by curves of genus 0, by isotrivial curves, or by curves whose Jacobians lie in the families above.

## Corollary table

| Prior result | How it is a special case |
|---|---|
| Genus ≤ 1 layer over F_q(t) ≡_T rank, decidable mod T¹ (ours, CurveLayerMovingInvariantsAndBrauerFiniteness `30ff991`, Theorem A(c), C(3)) | Theorem 1(c) with genus ≥ 2 added, for every global function field |
| Tate, Milne, Kato–Trihan: rank = analytic rank ⟺ Sha finite ⟺ T¹ | Theorem 2 |
| Samuel 1966: non-isotrivial curves of genus ≥ 2 over function fields have finitely many points; Kim 1997 (after Szpiro 1981): height inequality in characteristic p | Theorem 1(b), modulo effectivity EH_p |
| Isotrivial curves in characteristic p can have infinitely many points (Frobenius twists of a constant curve) | Theorem 1(a) describes them exactly |
| Pheidas, Videla, Shlapentokh, Eisenträger: H10 undecidable over global function fields | Corollary 3 locates it in dimension ≥ 2, conditionally |
| **New.** CL_K ≡_T R_K for every global function field, uniformly | Theorem 1(c) |
| **New.** Point existence on isotrivial curves of genus ≥ 2 over global function fields is decidable, with an explicit finite-orbit description | Theorem 1(a) |
| **New.** The full curve layer over F_q(t) is decidable modulo T¹ for elliptic surfaces over F_q and EH_p | Theorems 1, 2 |

## How this fits the moving-invariant principle

The function-field analogue of the number-field decomposition CL ≡_T R ⊕ F (`30ff991`) loses its second summand modulo EH_p: Faltings sets are computable in characteristic p (non-isotrivial: effective heights, modulo EH_p; isotrivial: full Frobenius orbits, unconditionally). So the only moving invariant is the rank, and its computability is exactly the Tate conjecture for divisors on elliptic surfaces over the finite constant field: Brauer finiteness one level down. Over number fields, effective Mordell is a second, independent obstacle; in characteristic p its analogue EH_p is expected to be a matter of bookkeeping, not a conjecture.

## Open questions

1. Is R_K computable for all E over F_q(t) without T¹? Equivalently by Theorem 1: is CL_{F_q(t)} decidable?
2. What is the lowest dimension carrying the undecidability of H10(F_q(t))? Theorem 1 says ≥ 2 modulo T¹. Is there an undecidable family of surfaces?
3. Separable-closure variant: the same questions over K^{sep} ∩ (finite extensions of bounded degree).

## Credits

Lang–Néron; Samuel; Szpiro; Kim (height inequality in characteristic p); Kebekus–Pereira–Smeets and Healey–Hindes (accounts of it); Voloch; Tate; Milne; Kato–Trihan; Ulmer; Grothendieck (L-functions over function fields); Nygaard–Ogus, Maulik, Charles, Madapusi Pera, Kim–Madapusi Pera (Tate conjecture for K3 over finite fields); Albert–Brauer–Hasse–Noether; Deligne–Mumford (automorphism schemes); Pheidas; Videla; Shlapentokh; Eisenträger.
