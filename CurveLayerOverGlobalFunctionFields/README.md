# The curve layer of Hilbert's tenth problem over global function fields

**Status: informal, not independently audited.** Theorem 1 is proved. One input, Szpiro's effective height inequality for non-isotrivial curves in characteristic p, is quoted from memory and marked [recalled] in Proof.md; the parts of Theorem 1 that use it are labelled. Theorem 2 is proved modulo the Tate conjecture for divisors on elliptic surfaces over finite fields, and is unconditional on the families listed.

## Setting

K is a global function field: the function field of a smooth projective geometrically integral curve B over a finite field F_q, of any characteristic p (including 2 and 3). CL_K asks: given a quasi-projective curve over K by equations, does it have a K-point? R_K is the function E ↦ rank E(K) on elliptic curves over K. Over global function fields E(K) is finitely generated for every E, including constant and isotrivial ones (Lang–Néron, together with finiteness of the constant field).

## Main results

**Theorem 1 (curve layer ≡ ranks).**
(a) *Isotrivial curves of genus ≥ 2.* For C/K isotrivial of genus g ≥ 2, C(K) is a finite set together with finitely many Frobenius orbits {h ∘ Fr^n : n ≡ a (mod E)}. Here h runs over finitely many separable morphisms, Fr is a power of the p-Frobenius, and the period E is computable. This description is computable from C, so point existence (also on punctured curves) is decidable unconditionally.
(b) *Non-isotrivial curves of genus ≥ 2.* C(K) is finite (Samuel) and computable, by Szpiro's effective height inequality [recalled].
(c) Hence CL_K ≡_T R_K, uniformly in K. The reduction R_K ≤ CL_K is truth-table (ℓ-covering probes, ℓ ≠ p), and CL_K ≤ R_K uses (a), (b), Hasse's theorem for conics and descent in genus one. Without (b): CL_K^{≤1} ≡_T R_K, and the isotrivial part of genus ≥ 2 is decidable.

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
| Samuel 1966: non-isotrivial curves of genus ≥ 2 over function fields have finitely many points; Szpiro: effective | Theorem 1(b) |
| Isotrivial curves in characteristic p can have infinitely many points (Frobenius twists of a constant curve) | Theorem 1(a) describes them exactly |
| Pheidas, Videla, Shlapentokh, Eisenträger: H10 undecidable over global function fields | Corollary 3 locates it in dimension ≥ 2, conditionally |
| **New.** CL_K ≡_T R_K for every global function field, uniformly | Theorem 1(c) |
| **New.** Point existence on isotrivial curves of genus ≥ 2 over global function fields is decidable, with an explicit finite-orbit description | Theorem 1(a) |
| **New.** The full curve layer over F_q(t) is decidable modulo T¹ for elliptic surfaces over F_q | Theorems 1, 2 |

## How this fits the moving-invariant principle

The function-field analogue of the number-field decomposition CL ≡_T R ⊕ F (`30ff991`) loses its second summand: Faltings sets are computable in characteristic p (non-isotrivial: effective heights; isotrivial: periodic Frobenius orbits). So the only moving invariant is the rank, and its computability is exactly the Tate conjecture for divisors on elliptic surfaces over the finite constant field: Brauer finiteness one level down. Over number fields, effective Mordell is a second, independent obstacle.

## Open questions

1. Is R_K computable for all E over F_q(t) without T¹? Equivalently by Theorem 1: is CL_{F_q(t)} decidable?
2. What is the lowest dimension carrying the undecidability of H10(F_q(t))? Theorem 1 says ≥ 2 modulo T¹. Is there an undecidable family of surfaces?
3. Separable-closure variant: the same questions over K^{sep} ∩ (finite extensions of bounded degree).

## Credits

Lang–Néron; Samuel; Szpiro; Tate; Milne; Kato–Trihan; Ulmer; Grothendieck (L-functions over function fields); Nygaard–Ogus, Maulik, Charles, Madapusi Pera, Kim–Madapusi Pera (Tate conjecture for K3 over finite fields); Albert–Brauer–Hasse–Noether; Deligne–Mumford (automorphism schemes); Pheidas; Videla; Shlapentokh; Eisenträger.
