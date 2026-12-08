# VojtaBoundedDegreeClausesOnCurvesAndUniformity

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.** Update: the check against Masser (2002) is now done (Result 6). Masser's counterexample does not contradict clause (i).

The input is the file `VojtaConjecture.lean` (L. Alpöge and coauthor, December 2026, statement released without proof). It has two clauses about algebraic points:

- (i) a **bounded-degree clause** (in `vojtaExplicit` and in the first part of `vojtaBothDegrees`). The discriminant enters with coefficient exactly 1, as the additive term logRoot F = log|disc F|/[F:Q]. The exceptional set depends on the degree bound r.
- (ii) a **degree-uniform clause**. There is one exceptional set for points of every degree. The discriminant term is multiplied by a polylogarithm of the degree.

This package does three things. It reads the clauses exactly. It checks them against the known constraints of Levin (2010) on how Vojta's exceptional set depends on the degree. It then extracts consequences for points of bounded degree on curves, and for H10 over number fields uniformly in the field.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Fidelity.** Clause (i) is Vojta's 1998 truncated-counting conjecture for points of degree ≤ r (Conjecture 2.3 of "A more general abc conjecture"), with d(P) replaced by logRoot F, for any F ⊇ k(P). Its exceptional set is **explicit**: the supports of K, D and A, the complement of the atlas, the zeros of σ₀, and the zero and polar loci of every nonzero integer polynomial H(τ) of size ≤ e = max(G(g), T(g + r[k:Q], ⌊1/ε⌋)). This set grows with r. Clause (ii) uses a single set with e = max(G(g), T(g, ⌊1/ε⌋)), independent of the degree, and the error 2^B(B + W)(log 2[F:Q])^B(1 + logRoot F) | PROVED (reading of the Lean text) |
| 2 | **Consistency with Levin.** Levin (2010) shows two things: the exceptional set in Vojta's conjecture with coefficient 1 on d(P) must depend on r (semistable elliptic surfaces), and any degree-uniform version needs a d(P) coefficient ≥ 3/2 (Shioda surfaces with N = 2χ + 2 singular fibres; also with D = 0). Clause (i) lets the set depend on r. Clause (ii) has a multiplier 2^B(B + W)(log 2[F:Q])^B ≥ 2 log 2 > 3/2 on logRoot F. So **neither clause contradicts Levin**. Clause (ii) would be false with multiplier 1, so its polylogarithmic weakening is necessary in kind | PROVED (consistency check; Levin's theorems cited) |
| 3 | **Uniform explicit Mordell with a discriminant term.** Let C/k be smooth projective of genus g ≥ 2. Take D = 0 and A = K. For every F ⊇ k with [F:k] ≤ r and every P ∈ C(F), one of two things holds. Either P lies in an explicit finite set E_r of points of explicitly bounded degree and height, or (1−ε)·h_K(P) ≤ logRoot F + T(g_Δ + r[k:Q], ⌊1/ε⌋) + (8+ε)·log N + 2 log 2. Hence C(F) is computable **uniformly in all F of degree ≤ r**, and the height bound is **linear in logRoot F with leading coefficient (1+O(ε))/(2g−2)** on the degree-one normalised height | CONDITIONAL on VojtaConjecture.lean (`vojtaExplicit`, clause (i)) |
| 4 | **Effective Debarre–Klassen range for smooth plane curves.** Let C ⊂ P² be smooth of degree δ ≥ 4 over k. Then the points of C of degree e over k with 2e < δ − 1 have h_{O(1)}(P) ≤ (logRoot k + log e + c + C_ε)/((1−ε)(δ−3) − (2e−2)). In particular they are finitely many and computable. The proof uses K_C = (δ−3)H exactly, Silverman's bound d(α) ≤ (2e−2)h(α) + log e, and projection from one of e(e−1)+1 fixed points on a conic | CONDITIONAL on clause (i). Unconditionally, Debarre–Klassen gives finiteness for e ≤ δ−2 (δ ≥ 7), but not effectively |
| 5 | **H10 over number fields, uniform in K.** For two-variable equations whose curve has genus ≥ 2, solutions in every K with [K:k] ≤ r are computable from (f, K). The bound depends on K only through logRoot K, linearly, with coefficient about 1/(2g−2) (1/(δ−3) for smooth plane curves). For comparison, the field-uniform bound of `EffectiveMordell.lean` is linear in log|D_K| with coefficient (15δd)^{2·10⁹d}. Clause (i) is therefore sharper in shape by a factor of about [K:Q] | CONDITIONAL (clause (i)); comparison PROVED |
| 6 | **Masser (2002) and the coefficient-1 truncated form.** A recent survey (Zhang, arXiv 2206.09725, §2.2) states that the original form of Vojta's 1998 truncated-counting conjecture for bounded-degree points, which is exactly clause (i), "was shown to be false by Masser". Having read Masser (Proc. AMS 130 (2002) 3141–3150): his Theorem shows H_K > C·D_K·ψ_μ(D_K)·S'_K^κ in every fixed degree n ≥ 2, so the discriminant cannot have exponent exactly 1. He states that H_K ≤ C(δ)(D_K S'_K)^δ is not disproved for any δ > 1. Clause (i) on P¹ minus three points gives H_K ≤ C'(D_K S_K)^{1/(1−ε)}: ε multiplies the whole height, so the exponent is > 1. In Masser's construction the excess over D_K·S_K is o(log H_K), which ε·h absorbs. **Clause (i) is not contradicted**, and Zhang's sentence only applies to the exponent-1 variant. The same argument covers `AbcInequalityFields.SharpInequalityAt` (exponent 1+ε) | RESOLVED: no contradiction (Proof §6) |

## Known versus new

KNOWN: Vojta's conjectures for points of bounded degree (1987, 1998), and Vojta's implication from the untruncated to the truncated form; Levin's dependence of the exceptional set on r and the 3/2 bound; Silverman's discriminant inequality; the Debarre–Klassen theorem; Mahler's discriminant bound.

New here:

- the exact reading of both clauses and of the explicit exceptional set;
- the consistency check against Levin;
- the explicit field-uniform bounds of Results 3–5, which are linear in logRoot;
- the resolution in Result 6: Masser (2002) refutes only the exponent-1 and discriminant-free forms, not clause (i).

## Weakest step

In Result 6, the size of the excess in Masser's construction (o(log H_K)) is derived from his §3 and standard smooth-number estimates; it is not stated in this form in his paper. Masser's own remark that (1.17) is open for every δ > 1 supports it. In Result 3, computing the modulus N for explicit Weil functions is standard, but it was not written out.

## Open questions

1. (Done: Masser (2002) does not hit clause (i) or `SharpInequalityAt`.) Remaining: does the Elkies-support form in clause (i), which is stronger than Masser's (1.17), admit a counterexample exploiting wild ramification with support S_K ≪ S'_K?
2. Is there a counterexample to clause (ii) from infinite class field towers of bounded root discriminant? It would need points with height growing faster than (log degree)^B off one fixed proper closed set.
3. Push Result 4 from 2e < δ−1 to the Debarre–Klassen range e ≤ δ−2 effectively, using Vojta's inequality on Sym^e C.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (VojtaConjecture.lean, EffectiveMordell.lean, AbcInequalityFields.lean). P. Vojta (1987; A more general abc conjecture, IMRN 1998). A. Levin, The exceptional set in Vojta's conjecture for algebraic points of bounded degree (arXiv 1011.6561). D. Masser, On abc and discriminants (Proc. AMS 2002). R. Zhang (arXiv 2206.09725). N. Looper. J. Silverman (1984). O. Debarre and M. Klassen (1994). T. Shioda.
