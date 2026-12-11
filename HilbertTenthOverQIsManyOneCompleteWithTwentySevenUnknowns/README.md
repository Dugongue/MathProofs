# Hilbert's tenth problem over ℚ with 27 unknowns is Σ⁰₁-complete

**Claim.** Every computably enumerable set many-one reduces to HTP₂₇(ℚ). So for every n ≥ 27, HTP_n(ℚ) is Σ⁰₁-complete, creative, and computably isomorphic to the halting set.

**Credit.** The undecidability of HTP₂₇(ℚ) is due to Z.-W. Sun, *27 unknowns for Hilbert's tenth problem over the rationals*, arXiv:2610.20691v5. All of the arithmetic is his. This note adds one observation about his soundness bound and a short computability lemma. The full argument is in [Proof.md](Proof.md), which is about four pages.

## The observation

Sun's reduction is a Turing reduction. For each input a he builds one 27-unknown equation q(a, T) for each cutoff T. If a is in the set, every q(a, T) is solvable. If not, q(a, T) is unsolvable once T exceeds a bound on the index tuples of false certificates, and he searches over T.

That bound comes from the chain in the proof of his Proposition 17.1:

B₀² ≪ 1 + h(R_I) ≪ 1 + h(A) ≪ 1 + |δ|^{24/k} ≪_a 1 + B₀.

The first three implied constants do not depend on the input a. Sun fixes all the arithmetic data before specialising a, and says so after (2.2) and before Proposition 5.1. The input enters only in the last step, through |Q(a, n)| ≪_a B₀^d. Writing that step out gives

|Q(a, n)| ≤ L_Q(a) · B₀^d, with L_Q(a) = Σ_μ |q_μ| (1 + a)^{e_μ},

where the sum runs over the monomials of the source polynomial Q. The chain then gives

**B₀ ≤ c · L_Q(a)**

with one constant c that depends only on the fixed data. The value of c is not known, because Sun's Lemma 3.1 does not assert an effective additive constant.

A many-one reduction only has to exist. For any integer C ≥ c, the map a ↦ q(a, C · L_Q(a)) is computable and is a many-one reduction. We do not know which C works, and the definition does not require that.

## Statements

| Statement | Status |
|---|---|
| Lemma 1.1 (cutoff lemma): a query family that is all-yes on A and all-no off A beyond a threshold gives A ≤_m S whenever a computable function dominates the threshold | Proved |
| Proposition 3.2: in Sun's setting, B₀ ≤ c · L_Q(a) for every false certificate, with c independent of a and of the cutoff | Proved from the statements of arXiv:2610.20691v5 listed in Proof.md §2 |
| Theorem 4.1: HTP_n(ℚ) is Σ⁰₁-complete for every n ≥ 27 | Proved, given arXiv:2610.20691v5 |
| Corollary 5.2: bilinear systems over ℚ with r ≥ 28 unknowns in one group are Σ⁰₁-complete | Proved, given arXiv:2610.20691v5 |
| Lemma 5.1 and Proposition 5.3: HTP_{r−1}(ℚ) ≤_m BLIN_r(ℚ) ≤_m HTP_r(ℚ) | Proved (elementary) |
| An explicit reduction, that is, a known value of C | Open: needs effective versions of Sun's Lemma 3.1 and the height theorem behind it |
| HTP_n(ℚ) for n ≤ 26 | Open; not addressed here |

## What was checked

Each statement of arXiv:2610.20691v5 used in the proof was read in version 5 and is listed with its location in Proof.md §2: Lemma 2.1, (2.2) and the remark after it, Lemma 3.1, (3.6), Lemma 4.1, the data-fixing paragraph before Proposition 5.1, (5.7), (16.1), Proposition 17.1 and (17.2), Propositions 18.1 and 18.2, and the proof of Theorem 1.1 in §20. The points checked were that the implied constants in the first three steps of the chain are independent of the input, that the queries are computable from (a, T) without the height bound, and that the queries are solvable at every cutoff when a is in the set.

Sun's statements themselves are taken as given. This note does not re-verify his paper or its inputs. The note has not been refereed.

## Comparison with recorded bounds

Sun's theorem gives undecidability with 27 existential rational unknowns at unrestricted degree. This note upgrades the same count from undecidable to Σ⁰₁-complete. It does not change the number.

The degree of the query q(a, T) is not bounded independently of the instance: Sun notes in §19 that degrees and branch counts may depend on a and T. So this is a bound on the number of unknowns for polynomials of arbitrary degree. It is not a bound for a family of fixed degree.

## Credits

Z.-W. Sun (arXiv:2610.20691); Z.-W. Sun and J. Xie (Hexagon 2612.00568); M. Bhargava and A. Burungale (arXiv:2611.16130); J. Myhill (isomorphism theorem).
