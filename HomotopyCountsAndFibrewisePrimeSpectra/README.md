# Homotopy-class counts and fibrewise prime spectra for finite extension and lifting problems

**Status: written proof, not independently audited.** The upper bounds for rank-logic definability are CONDITIONAL on Hexagon works, at the steps named below. Proofs: [Proof.md](Proof.md). This package continues [FiniteHSpaceExtensionPrimeSpectra](../FiniteHSpaceExtensionPrimeSpectra) and answers two of its open questions.

Setting (as there): Y finite simply connected, d ≥ 3, π_i(Y) finite for i < d and not all trivial, P_Y the primes dividing their orders, W = P_{d−1}Y. FPR_Ω is fixed-point logic with rank over F_p, p ∈ Ω.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | If W is an H-space and an extension exists, then #(homotopy classes rel A of extensions) = N_str · N_loop / N_path, where N_str counts strict simplicial extensions and N_path, N_loop count strict homotopies starting at the constant map (resp. starting and ending there). | PROVED |
| 2 | The number of homotopy classes rel A of extensions is 0 or \|[X/A, W]_*\|: it does not depend on f, and it is a product of primes in P_Y. | PROVED |
| 3 | The bits of that number are FPR_Ω-definable iff W is an H-space and P_Y ⊆ Ω. | "only if" PROVED; "if" CONDITIONAL on Hexagon 2612.00692, Theorem 1 |
| 4 | Fibrewise cyclic polymorphisms: for a fibration over a finite simply connected base with simply connected fibre F of finite homotopy below d whose Postnikov stage is a fibrewise H-space, there are strictly cyclic, strictly idempotent fibrewise maps of every arity l coprime to the primes P_F of π_{<d}(F). | PROVED |
| 5 | Fibrewise spectrum: S(template with pins) ⊆ P_F, with equality, and with the arity criterion "cyclic of arity l iff gcd(l, m_F) = 1", when each p ∈ P_F is seen by a sphere in an actual fibre. | PROVED |
| 6 | Lifting-extension through such a fibration is FPR_Ω-definable if P_F ⊆ Ω. Conversely, definability forces P_F ⊆ Ω (under the sphere-representability hypothesis). Counting versions as in 3. | "if" CONDITIONAL on Hexagon 2612.00676, Theorem 1 (counts: 2612.00692, Theorem 1); "only if" PROVED |

## Ideas

- *Counts.* Strict division makes every homotopy class of extensions a translate of the class of the constant map. The size of that class is a ratio of two strict homotopy counts. Strict counts are what the Hexagon counting theorem defines in rank logic. The cochain model of W is d-coskeletal, so homotopies are instances of dimension ≤ d.
- *Fibrewise.* A fibrewise H-structure can be made strict on a cochain model over the base. The k-invariants are fibrewise primitive, and the relative cohomology of the fibrewise wedge injects. Strict division then supplies the fibrewise loop structure that the counting step needs. The orbit and averaging steps go through verbatim with vertical homotopies.

## Open

- Non-H-space fibrewise case (is the spectrum then all primes?); non-simply-connected bases; infinite homotopy groups.

## Credits

- Hexagon 2612.00676, Qian Peng and Peiwei Wu, *Exact Prime Spectra of Rank Logic for Finite-Domain and Valued CSPs*. Theorem 1 is used as a named condition; only §1–2 were read.
- Hexagon 2612.00692, Qian Peng and Peiwei Wu, *Exact Counting Constraint Satisfaction Problems in Prime-Field Rank Logic*. Theorem 1 is used as a named condition; only §1 was read.
- Published: Grädel–Pakusa, Barto–Opršal–Pinsker, Dyer–Richerby, Immerman–Vardi, May.
