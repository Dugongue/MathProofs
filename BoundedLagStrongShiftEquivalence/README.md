# Bounded-lag strong shift equivalence: decidable over ℤ₊ and over ℤ, so Williams' problem is exactly a lag-bound problem

Status: informal, not independently audited. Elementary. Over ℤ₊ everything is proved in full in `Proof.md`. Over ℤ, the decision procedure uses the decidability of GL_n(ℤ)-conjugacy of rational matrices (Grunewald; Eick–Hofmann–O'Brien).

## The classical problem and its status

Square matrices A, B over a semiring 𝕊 are *elementary strong shift equivalent* (ESSE) if A = RS and B = SR for matrices R, S over 𝕊. They are *strong shift equivalent with lag ℓ* if they are joined by a chain of ℓ elementary steps A = C₀, C₁, …, C_ℓ = B, where the intermediate matrices may have any size. Williams (1973): edge shifts X_A, X_B are topologically conjugate iff A, B are SSE over ℤ₊.

- **Williams' problem, decidability of SSE over ℤ₊, is open.** Boyle, *Open problems in symbolic dynamics*, Problem 19.1(1). Boyle–Schmieding (arXiv 1501.04697, §1): "We still do not know whether the refinement of SE-ℤ₊ by SSE-ℤ₊ is algorithmically undecidable". Jeandel (arXiv 2609.03567, 2026) calls it "the most important open problem of symbolic dynamics".
- Shift equivalence (SE) over ℤ₊ is decidable (Kim–Roush), and so is SE over ℤ. SE does not imply SSE over ℤ₊ (Kim–Roush 1992, 1999; Wagoner).
- Over ℤ, and more generally over a principal ideal domain, SE implies SSE (Williams for ℤ, Effros for PIDs; recalled in Boyle–Schmieding §2). So SSE over ℤ is decidable. Its lag is not controlled by those results.
- Our earlier package StrongShiftEquivalenceArithmeticalPosition shows the following, for irreducible essential pairs. ESSE between essential matrices is decidable. SSE through matrices of bounded size is decidable. SSE is decidable iff there is a computable size bound. That proof uses Williams' decomposition theorem.

## The fit tested

PositivityKillsTheProductReadout: over ℤ₊, a linear readout of a product has finite fibres, and positive bilinear systems are decidable at every rank. Question: does this give decidability of bounded-lag SSE over ℤ₊, locating the difficulty in unbounded lag? And over ℤ, does the rank law make some lag-ℓ SSE problem universal?

## Results

Let σ(C) be the sum of the entries of C. A matrix is *essential* if it has no zero row and no zero column. The *essential core* ess(C) is the restriction of C to the vertices lying on a bi-infinite path of its graph. It is obtained by repeatedly deleting zero rows and columns.

**Theorem 1 (cores commute with elementary steps).** If A = RS and B = SR over ℤ₊, then ess(A) = R′S′ and ess(B) = S′R′, where R′, S′ are R, S restricted to the essential vertices. Hence any lag-ℓ SSE between essential matrices can be replaced by a lag-ℓ SSE through essential matrices only.

**Theorem 2 (size propagation).** If C = RS and D = SR over ℤ₊ with C and D essential, then size(D) ≤ σ(C), σ(D) ≤ σ(C)², and every entry of R and S is at most the largest entry of C.

**Theorem 3 (bounded lag over ℤ₊ is decidable).** For essential A, B and every ℓ, it is decidable whether A and B are SSE over ℤ₊ with lag ≤ ℓ. If they are, there is such a chain through essential matrices C_i with size(C_i) ≤ σ(A)^{2^{i−1}} and σ(C_i) ≤ σ(A)^{2^i}, and symmetrically from B. Lag 1 is in NP.

**Corollary 4 (where Williams' problem lives).** On essential pairs, with no irreducibility assumed, SSE over ℤ₊ is decidable iff there is a computable function λ(A, B) such that every SSE pair is joined by a chain of lag ≤ λ(A, B). This removes the appeal to Williams' decomposition theorem in the earlier size-bound equivalence, because Theorem 1 provides essential chains of the same lag. Since SE-ℤ₊ is decidable, the open part is exactly a computable lag bound on SE-ℤ₊ classes.

**Theorem 5 (over ℤ, nonsingular matrices).** Let A, B ∈ M_n(ℤ) be nonsingular.
(a) A and B are ESSE over ℤ iff B is GL_n(ℤ)-conjugate to the matrix of A restricted to some lattice Λ with A ℤⁿ ⊆ Λ ⊆ ℤⁿ. There are finitely many such Λ, in bijection with the subgroups of ℤⁿ/Aℤⁿ.
(b) Every lag-ℓ SSE over ℤ, through matrices of any size, singular ones included, descends to a lag-ℓ SSE through nonsingular n×n integer matrices. One passes to the quotients by the stable kernels.
(c) Hence, for every ℓ, lag-ℓ SSE over ℤ between nonsingular matrices is decidable, modulo the decidability of integral conjugacy. The minimal lag is computable.
(d) If A, B are SE over ℤ, choose Z[t^{±1}]-lattices Λ, Λ′ representing them in one module with t^kΛ ⊆ Λ′ ⊆ Λ. Then the lattices Λ′ + t^jΛ (0 ≤ j ≤ k) give an SSE of lag ≤ k.

## Results table

| Statement | Status |
|---|---|
| Thm 1: essential cores commute with ESSE over ℤ₊ (same lag) | proved |
| Thm 2: size(D) ≤ σ(C), σ(D) ≤ σ(C)² for ESSE of essential matrices | proved |
| Thm 3: lag-ℓ SSE over ℤ₊ decidable for every ℓ, no irreducibility | proved |
| Cor 4: SSE-ℤ₊ decidable ⟺ computable lag bound | proved |
| Thm 5(a), (b), (d) over ℤ | proved |
| Thm 5(c) | proved modulo decidability of GL_n(ℤ)-conjugacy for matrices in GL_n(ℚ) (Grunewald 1980; Eick–Hofmann–O'Brien, arXiv 1811.06190, abstract and §1) |
| Lag-ℓ SSE over ℤ with singular endpoints | open here |
| Lag-ℓ SSE over ℝ₊ with unbounded intermediate size; lag 1 over ℚ₊ | open |

## Verdict on the fit: partial, and elementary

Over ℤ₊ the fit is real: bounded lag is decidable and the difficulty lies in unbounded lag (Corollary 4). The readout principle alone does not prove it, though. For lag ≥ 2 the middle equations S_iR_i = R_{i+1}S_{i+1} have unknowns on both sides, so they are signed, and Theorem 1.1 of PositivityKillsTheProductReadout does not apply to them. Two further ingredients are needed: the core lemma (Theorem 1), and the observation that positivity bounds the *size* of the next matrix as well as its entries (Theorem 2). With these the statement is folklore-level, but we did not find it in the literature or in our earlier packages, where the converse bound (lag in terms of size) appears.

Over ℤ the fit fails. There is no universality at any fixed lag for nonsingular matrices. The ESSE equations RS = A, SR = B pin every entry of both products. Over ℤ they reduce to finitely many integral-conjugacy problems indexed by the lattices between Aℤⁿ and ℤⁿ (Theorem 5(a)). The rank-law mechanism needs partially prescribed products, and it has nothing to act on.

## Prior art

Williams (SSE, SE, decomposition theorem, SE ⇒ SSE over ℤ); Effros and Boyle–Handelman (SE ⇒ SSE over PIDs and Dedekind domains, as recalled by Boyle–Schmieding); Kim–Roush (decidability of SE; counterexamples); Wagoner; Boyle–Schmieding (NK₁ classification). The lattice description in Theorem 5(a), (d) is the classical dimension-module picture behind SE ⇒ SSE over ℤ. We claim only the finite-lattice formulation of lag-1 and its use for bounded lag. Theorems 1–3 are elementary and very likely known to specialists in some form. Jeandel's 2026 searches restrict to essential matrices, which is consistent with Theorem 1.

## Open questions

1. A computable lag bound for 2×2 primitive pairs that are SE over ℤ₊. This is equivalent to Williams' problem restricted to that class. Baker's family is the test case.
2. Bounded-lag SSE over ℤ with singular matrices. The nilpotent parts constrain the lag.
3. Over ℝ₊: is the intermediate size bounded in terms of the lag? Over ℚ₊: is lag-1 SSE (a positive bilinear system over ℚ_{≥0} of fixed shape) decidable?

## Credits

R. F. Williams; E. G. Effros; M. Boyle, D. Handelman; K. H. Kim, F. W. Roush; J. Wagoner; M. Boyle, S. Schmieding; E. Jeandel; F. Grunewald; B. Eick, T. Hofmann, E. A. O'Brien.
