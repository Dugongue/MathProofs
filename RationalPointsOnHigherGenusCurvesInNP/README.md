# RationalPointsOnHigherGenusCurvesInNP

**Status: written proof, not independently audited. The results labelled "using announced" rest on theorems announced by L. Alpöge and collaborator in December 2026, whose full proofs are not yet public.**

Alpöge and collaborator announced (December 2026; x.com/__alpoge__/status/2130080183470411888; full proof not yet public; Lean statements in alpo.ge/statements_only.tar.gz) explicit height bounds for the K-rational points of every plane curve of geometric genus at least 2 over every number field K. This package turns those bounds into decision procedures and **reads off their computational complexity**. The bound in the statement `AllDegrees.Mordell` (file EffectiveMordellSharp.lean) is

    h(P_j) ≤ δ^(2^420) · ( H + log|D_K| / d + (1 + log d)^(2^55) ),

where δ is the total degree of the equation G(x, y) = 0, H bounds the absolute logarithmic heights of its coefficients, d = [K : Q] and D_K is the discriminant. It is **polynomial in every input parameter at once**: the d-term (1 + log d)^(2^55) is polylogarithmic in d. The earlier bound `Plane` (EffectiveMordell.lean) has exponent 2·10^9·d and an additive term (15δd)^(4·10^16·d). It is polynomial only for a fixed field degree d, but it is numerically far smaller whenever d < about 10^117.

## Results

Input conventions. K = Q[t]/(f) with f ∈ Z[t] monic irreducible. G ∈ K[x, y] has coefficients written in the power basis with rational coordinates in binary. n is the total input length. RAT≥2 is the promise problem: on input (f, G), with the promise that every absolutely irreducible component of {G = 0} defined over K has geometric genus ≥ 2, decide whether G has a zero in K².

| # | Statement | Status |
|---|---|---|
| 1 | **RAT≥2 ∈ NP**, uniformly over all number fields, all degrees and all heights. A witness is a K-point written in the power basis; its length is O(n^(2^420 + O(1))) | PROVED using announced `AllDegrees.Mordell` (EffectiveMordellSharp.lean) |
| 2 | For each fixed field degree d, RAT≥2 restricted to [K:Q] = d is in NP with witness length O_d(n^(4·10^16·d + O(1))) | PROVED using announced `CurveHeights.Plane` (EffectiveMordell.lean) |
| 3 | All K-points of G can be listed in deterministic time 2^(O(n^(2^420+O(1)))), so the problem is in EXPTIME. For fixed (δ, d) they can be listed in time 2^(O_{δ,d}(n)), the class E | PROVED using announced `AllDegrees.Mordell` / `Plane` |
| 4 | With an NP oracle the full list is produced in time poly(n)·(#C(K) + 1). For fixed genus and fixed d this is FP^NP, because #C(K) ≤ ack(18, g + d + 5) | PROVED using announced `AllDegrees.Mordell` + UniformMordellCountSharp.lean `Count` |
| 5 | **Shape of the bound is optimal.** Any valid height bound B(δ, d, H, D_K) must satisfy B ≥ c·δ·H for infinitely many (δ, H) with d = 1, and B ≥ (log|D_K| − d log d)/(2d(d−1)) for infinitely many K of each degree d ≥ 2. So linear dependence on H and on log\|D_K\| cannot be improved. The open gap is the exponent of δ: 1 from below, 2^420 from above | PROVED, unconditional (Mahler's discriminant inequality, Faltings, explicit families) |
| 6 | Search by height cannot run in polynomial time: by 5, any algorithm that enumerates points up to a valid height bound inspects at least |D_K|^(c/d²) candidates | PROVED, unconditional (corollary of 5) |
| 7 | Complexity table for two-unknown equations over Q: genus 0 in NP ∩ coNP (degree 2 KNOWN; higher degree sketch); genus 1 ≡_T RANK(Q), no complexity bound known; genus ≥ 2 in NP | genus ≥ 2: PROVED using announced `AllDegrees.Mordell`; genus 0: KNOWN / sketch; genus 1 from the earlier package TwoUnknownEquationsAndMordellWeilRanks |

## Known versus new

KNOWN: Faltings (finiteness); Elkies (explicit abc implies effective Mordell); Mahler's inequality |disc f| ≤ d^d M(f)^(2d−2); D_K divides the discriminant of a primitive minimal polynomial; polynomial-time factorisation over number fields (A. K. Lenstra; Landau); Legendre and Holzer–Cassels small solutions of conics. We searched and found no published complexity class (NP, EXPTIME) for rational points on curves of genus ≥ 2. Garcia-Fritz–Pasten and Habegger's survey describe effective Mordell only as an open algorithmic problem.

New here: the observation that the announced `AllDegrees.Mordell` bound is polynomial in all parameters jointly, and Results 1–6.

## Weakest step

Lemma 3 of Proof.md (short witnesses for reducible G): a K-point on a component that is not defined over K lies in the intersection of two conjugate components, and we bound its height polynomially by an arithmetic Bézout / resultant estimate that is quoted, not re-derived. Under the stronger promise that G itself is absolutely irreducible of genus ≥ 2, this lemma is not needed and Result 1 uses only `AllDegrees.Mordell` and Lemma 2 (encoding size).

Definition fidelity: we read Mathlib's `logHeight₁` as the logarithm of the relative multiplicative height H_K(x) = ∏_v max(1, |x|_v)^(d_v). The Lean `absoluteLogHeight` = logHeight₁/[K:Q] is then the absolute Weil height h(x).

## Open questions

1. Is RAT≥2(Q) NP-hard? Is it in P? Neither is known even for genus-2 curves y² = f(x).
2. Is emptiness C(Q) = ∅ in NP? Short certificates of emptiness would follow from an effective form of "the finite descent obstruction is the only one" (Stoll), which is not announced.
3. Can the δ-exponent 2^420 be brought down to O(1)? Lower bound: exponent 1 (Result 5).

## Credits

L. Alpöge and collaborator, announced December 2026 (x.com/__alpoge__/status/2130080183470411888; full proof not yet public), files EffectiveMordellSharp.lean (`AllDegrees.Mordell`), EffectiveMordell.lean (`Plane`), UniformMordellCountSharp.lean (`Count`). G. Faltings; N. Elkies; K. Mahler; A. K. Lenstra; S. Landau; A. M. Legendre; L. Holzer; J. W. S. Cassels; C. Garcia-Fritz and H. Pasten; P. Habegger; M. Stoll. Earlier package in this series: TwoUnknownEquationsAndMordellWeilRanks.
