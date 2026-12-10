# A tower law for the curve layer of Hilbert's tenth problem over function fields

**Status: informal, not independently audited.** Theorem 1 (tower reduction) and Theorem 2 (unconditional decided regions) are proved, using classical inputs listed below; inputs quoted from memory are marked [recalled] in Proof.md. Corollaries 3–5 are proved modulo the named hypotheses.

## Statement

Let k be a field of characteristic 0 with a computable presentation, a factorisation algorithm for polynomials over finite extensions, and a computable algebraic closure k̄ (number fields; finitely generated fields of characteristic 0; ℚ̄; and every field obtained from these by finitely many purely transcendental steps). Let K = k(t).

- CL_F: given a quasi-projective variety of dimension ≤ 1 over a field F (by equations), does it have an F-point?
- NS_k: given a Jacobian elliptic surface X → P¹ defined over k, return ρ(X_{k̄}) (equivalently, by Poonen–Testa–van Luijk 1210.3720, the Gal(k̄/k)-module NS(X_{k̄})).

**Theorem 1 (tower law).**
(a) CL_{k(t)} ≤_T CL_k ⊕ NS_k, uniformly in k.
(b) CL_k ≤_m CL_{k(t)} (k is algebraically closed in k(t)).
(c) If k is algebraically closed, NS_k ≤_tt CL_{k(t)}, so CL_{k(t)} ≡_T NS_k.

The oracle CL_k is consulted only for curves over k(t) that are, after a computable change of model, constant curves C₀ ×_k k(t); the oracle NS_k only for curves whose Jacobian is non-constant over k̄(t). The reduction sorts every input curve into one of these two kinds.

**Theorem 2 (unconditional regions over k(t), k not algebraically closed allowed).**
(a) Rational points of curves of genus ≥ 2 that are non-constant over k̄(t) are computable, with no oracle.
(b) Point existence on genus-one curves over k(t) whose Jacobian is non-constant over k̄(t) and whose elliptic surface has χ ≤ 2 (rational or K3) is decidable, with no oracle.
(c) Genus 0 is decidable relative to conics over k (Faddeev residues).

**Corollary 3 (iterated towers).** CL_{k(t₁,…,t_n)} ≤_T CL_k ⊕ NS_k ⊕ NS_{k(t₁)} ⊕ … ⊕ NS_{k(t₁,…,t_{n−1})}. Each NS-oracle is computable on the locus where the Tate conjecture for divisors holds over the finitely generated field of definition (Poonen–Testa–van Luijk).

**Corollary 4 (Denef's ℚ(t)).** H10(ℚ(t)) is undecidable (Denef 1978). If Sha(E)[p^∞] is finite for one p for every elliptic curve E/ℚ, effective Mordell holds over ℚ, and T¹ holds for elliptic surfaces over number fields, then CL_{ℚ(t)} is decidable: Denef's undecidability is then carried only by varieties of dimension ≥ 2. Unconditionally, the regions of Theorem 2 are decided over ℚ(t).

**Corollary 5 (Kim–Roush's ℂ(t₁,t₂)).** H10(ℂ(t₁,t₂)) with coefficients in ℤ[t₁,t₂] is undecidable (Kim–Roush 1992). With inputs over ℚ̄(t₁,t₂): CL_{ℂ(t₁,t₂)} ≤_T NS_{ℚ̄} ⊕ NS_{ℚ̄(t₁)}, so modulo T¹ for elliptic surfaces over finitely generated fields of characteristic 0 the curve layer over ℂ(t₁,t₂) is decidable, and Kim–Roush's undecidability is carried by varieties of dimension ≥ 2.

## Corollary table

| Prior result | How it is a special case |
|---|---|
| CL_{ℂ(t)} ≡_T ρ (ours, CurveLayerMovingInvariantsAndBrauerFiniteness `30ff991`; HilbertTenthForCurvesOverCtAndPicardNumbers `4f70b1b`) | Theorem 1(c), k = ℚ̄ |
| CL_K ≡_T R_K ⊕ F_K for number fields (ours, `30ff991`) | supplies CL_k in Theorem 1(a) for k a number field |
| Residue inheritance H10(F) ≤ H10(L) for fields L with a valuation of residue field F (ours, HilbertTenthResidueCores `6b99cfd`; HilbertTenthOverFieldsLaws `62fe6c4`) | Theorem 1(b) is the curve-layer instance for L = k(t); Theorem 1(a) shows the curve layer of k(t) is *not* just that of k: NS_k is added |
| Effective Mordell over function fields (Manin, Grauert; explicit: Tan alg-geom/9502011) | Theorem 2(a), extended from k̄(t) to k(t) |
| Denef 1978 (ℚ(t)); Kim–Roush 1992 (ℂ(t₁,t₂)) | Corollaries 4 and 5 locate their undecidability in dimension ≥ 2, conditionally |
| **New.** Tower law CL_{k(t)} ≤_T CL_k ⊕ NS_k | Theorem 1 |
| **New.** Over ℚ(t) (and every number field k(t)), unconditional decision for genus ≥ 2 non-isotrivial-over-k̄ curves and for genus-one curves with non-constant rational or K3 Jacobian surface | Theorem 2 |

## Why it matters

Over a function field the answer set of the curve layer moves in two independent directions: with the arithmetic of the constants (constant curves, invariant CL_k) and with the geometry of the total space (non-constant curves, invariant NS of the surface). The tower law says these are the only two directions, and each transcendental step adds exactly one Néron–Severi oracle one dimension up. This turns the classical undecidability theorems over ℚ(t) and ℂ(t₁,t₂) into statements about which dimension carries them, and it predicts that H10(ℂ(t)), if undecidable, must be so through surfaces or higher-dimensional varieties over ℂ(t), never curves, unless Picard numbers of elliptic surfaces are uncomputable.

## Open questions

1. For k a number field, is NS_k ≤_T CL_{k(t)}? The ℚ̄ proof uses finiteness of Selmer groups over ℚ̄(t), which fails over ℚ(t). Ranks over k'(t) for growing finite k'/k converge to the geometric rank but with no computable modulus.
2. Characteristic p: the analogue over F_q(t₁,t₂) needs the structure of points on isotrivial curves (Frobenius orbits), not treated here.
3. Is there a surface over ℂ(t) whose point-existence problem is provably not reducible to Néron–Severi and Brauer data of threefolds (a failure of the moving-invariant principle in dimension 2)?

## Credits

Tsen; Faddeev (exact sequence for Br k(t)); Lang–Néron; Shioda–Tate; Manin, Grauert; Tan (Crelle 461, 1995); Poonen–Testa–van Luijk (Compositio 151, 2015; 1210.3720); Grothendieck (Brauer group); Denef (Trans. AMS 242, 1978); Kim–Roush (J. Algebra 150, 1992); Madapusi Pera (Tate conjecture for K3); Bhargava–Burungale 2611.16130.
