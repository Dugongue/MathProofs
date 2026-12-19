# Plain Hilbert's tenth problem over 𝔽_q(t) and 𝔽_q((t))

**Status: written proof, not independently audited. Updated 2026-12-18: the main open question is now settled in the literature (see the status update below).**

> **Status update (2026-12-18).** Plain H10(𝔽_p(t)) is **undecidable**, and in fact c.e.-complete. For rational function fields 𝔽_q(t) this is due to A. Fehm (arXiv 2612.11560: a parameter-free existential definition of 𝔽_q[u] in 𝔽_q(t) for every nonconstant u). D. Goel extended it to every infinite finitely generated field (Hexagon 2612.04094v1, Corollary B; Theorem C gives the DPRM property, with and without parameters, for every global function field). Consequences for this package are proved in [PlainHilbertTenthFixedUnknownsBrauerManinTestsAndCubicChains](../PlainHilbertTenthFixedUnknownsBrauerManinTestsAndCubicChains/):
> - Open question 1 is answered: **undecidable**. By Proposition 2.2, it is undecidable whether an affine 𝔽_p-variety without 𝔽_p-points contains a geometrically integral curve of genus 0 over 𝔽_p, already in a fixed ambient 𝔸^N.
> - A fixed number N of unknowns suffices, with only the degree growing. Since every fragment with bounded number of unknowns *and* bounded degree is finite in characteristic p, this matches Theorem 4.2: hard instances must have large degree relative to p.
> - Open question 3 is answered: **yes**. H10(𝔽_p(t)) and H10(𝔽_{p^k}(t)) are both c.e.-complete, hence computably isomorphic.
> - Section 5: H10(𝔽_p(t)) ≤_m Th∃(𝔽_p((t)), t) fails whenever the target is decidable. That is the case for the ∃₃-fragment unconditionally, and for the whole theory under (R4) or resolution. The reverse reduction exists iff Th∃(𝔽_p((t)), t) is c.e.
> - Still open: the three-unknown case (Open question 2). Proposition 3.1 gives 3 ≤ N_p, where N_p is the least undecidable number of unknowns.
>
> The original text below is kept as written. Its statement that the problem is open is superseded by this update.

"Plain" means systems with integer coefficients and no constant for t. When this package was written, whether plain H10(𝔽_p(t)) is decidable was open, and this package did not settle it. It isolates where the difficulty can lie and proves that, at bounded complexity and large characteristic, plain solvability in 𝔽_q(t), 𝔽_q((t)), or any field in which 𝔽_q is relatively algebraically closed is the same as solvability in 𝔽_q. Full statements and proofs are in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 2.2 | X is solvable in 𝔽_q(t) iff X has an 𝔽_q-point or contains a geometrically integral curve of geometric genus 0 over 𝔽_q. | Proved (folklore-level, via Lüroth) |
| 2.3 | H10 is the same for 𝔽_q(t), 𝔽_q(t_1..t_n), the perfect closure of 𝔽_q(t), and every genus-0 function field over 𝔽_q. | Proved |
| 2.5 | H10(𝔽_p) ⊊ H10(𝔽_p(t)) ⊊ H10(𝔽_p((t))), with decidable ends. The second gap comes from an elliptic curve with its 𝔽_p-points removed. | Proved |
| 3.1 | Systems whose zero set has dimension ≤ 1, in particular all systems in ≤ 2 unknowns, are decidable over 𝔽_p(t). | Proved |
| 3.2 | One quadratic equation f = 0 is solvable in 𝔽_p(t) iff f is geometrically irreducible or has an 𝔽_p-zero. | Proved |
| 4.2 | Collapse: for q > q_0(n, d), computable, a system in n unknowns of degree ≤ d is solvable in K iff it is solvable in 𝔽_q, for every field K ⊇ 𝔽_q in which 𝔽_q is algebraically closed (𝔽_q(t), 𝔽_q((t)), function fields, …). | Proved (explicit Lang–Weil + descent; non-effective form follows from PAC ultraproducts) |
| 4.3 | For each system X, 𝔽_p(t)-solvability equals 𝔽_p-solvability for p ≥ p_0(X). "Solvable in 𝔽_p(t) for almost all p" and "for infinitely many p" are decidable (Ax). | Proved |
| — | Plain H10(𝔽_p(t)) for a fixed p. | **Undecidable (c.e.-complete)**: Fehm, arXiv 2612.11560; Goel, Hexagon 2612.04094v1, Corollary B and Theorem C. A fixed number of unknowns suffices (see the status update). It was listed as open when this package was written. |
| — | Th∃(𝔽_p((t)), t). | **Open** in general. Decidable under resolution (Denef–Schoutens) or (R4) (Anscombe–Dittmann–Fehm); the ∃₃-fragment is decidable unconditionally (Anscombe–Fehm 2026 preprint, used as cited). |

## What is known and what is new

Known: the equivalence of the existential theory with t and the parameter-free ∀¹∃-theory, for 𝔽_q(t) and (in the valued language) 𝔽_q((t)) (Anscombe–Fehm, *Universal-existential theories of fields*). We found the same endomorphism argument and do not claim it. Also known: Pheidas and Videla (undecidability with t), Anscombe–Fehm 2016 (decidability without t for 𝔽_q((t))), Ax (almost all 𝔽_p), and the PAC argument behind the non-effective form of 4.2.

Possibly new: the explicit threshold in 4.2 and its consequence that every plain hard instance at a fixed p must be large relative to p; Proposition 3.2; and the strict chain 2.5 as stated. The proofs are short, and partial overlaps in the literature are likely.

No many-one reduction in either direction between plain H10(𝔽_p(t)) and Th∃(𝔽_p((t)), t) was found. Section 5 explains why the natural candidates fail.

## Open questions

1. ~~Decide plain H10(𝔽_p(t)).~~ **Answered: undecidable** (Fehm; Goel, Hexagon 2612.04094, Corollary B). Equivalently, the existence of an 𝔽_p-rational curve on an affine 𝔽_p-variety without 𝔽_p-points is undecidable.
2. The three-unknown case (surfaces in 𝔸³). Still open. More generally: find the least N_p with an undecidable N_p-unknown fragment (3 ≤ N_p < ∞).
3. ~~Is H10(𝔽_p(t)) ≤_m H10(𝔽_{p^k}(t))?~~ **Answered: yes.** Both are c.e.-complete, hence computably isomorphic. The reduction is abstract, not a direct field transfer.
4. A single-exponential (or polynomial) threshold in 4.2.
5. Unconditional decidability of Th∃(𝔽_p((t)), t) beyond three quantifiers.

## Credits

A. Fehm (arXiv 2612.11560: undecidability of the plain problem over 𝔽_q(t)); D. Goel (Hexagon 2612.04094v1: every infinite finitely generated field, DPRM for global function fields); S. Anscombe and A. Fehm (existential and universal-existential theories, the ∃₃-fragment); S. Anscombe, P. Dittmann and A. Fehm (axiomatisation under (R4)); J. Denef and H. Schoutens; T. Pheidas; C. Videla; J. Ax; J. Heintz (Bézout inequality); A. Cafure and G. Matera (explicit Lang–Weil); M. Fried and M. Jarden (PAC fields); J. Lüroth; C. Chevalley and E. Warning.
