# Dimension-free polynomial inequalities are undecidable in one fixed degree

**Status: informal, not independently audited.** Written proofs. The explicit degree bounds depend on published or posted universal Diophantine pairs, cited with theorem numbers below. The existence of some fixed degree depends only on the DPRM theorem.

## Inputs

- **New arXiv input.** S. Debus and R. Schabert, *Hilbert's 17th problem for symmetric functions: undecidability and a counterexample*, arXiv:2611.16690. Their Theorem 2.2 proves that nonnegativity of a rational symmetric function in every number of variables is undecidable, already for homogeneous even functions in Q[p_2, p_4, …, p_46]. Their Theorem 4.2 restates this for the dimension-free trace-inequality cones of Mallick, Gulati and Nechita (arXiv:2609.29471). In their construction the degree grows linearly with the degree of the encoded Diophantine equation, so every instance family has unbounded degree.
- **Second arXiv input.** Z.-W. Sun, *On Hilbert's tenth problem over the integers with few unknowns*, arXiv:2609.01594: Theorem 1.2 (the pair (4, 47) is universal), Corollary 1.1 (∃⁸ over ℕ is undecidable) and Corollary 1.2 (an explicit degree for 8 natural-number unknowns).
- **Our side.** This project's fixed-object programme: undecidability should be pinned to one fixed finite-dimensional object, with only the data varying. Examples are Manin's Conjecture 7.2 for one fixed bilinear form (D. Ganz, Hexagon 2611.00484) and the few-unknowns thresholds H_n and BLIN_r of the decidability-frontier paper (Hexagon 2612.00860). Here the fixed object is the finite-dimensional space Λ_D of symmetric forms of one degree D.

## Theorems

Write Λ_D for the real vector space of homogeneous symmetric functions of degree D. It has dimension equal to the number of partitions of D. Let Ineq^all_D ⊂ Λ_D be the closed convex cone of f with f(x_1, …, x_n) ≥ 0 for every n and every x ∈ ℝⁿ. Let Ineq^psd_d ⊂ Λ_d be the cone of f with f(X) ≥ 0 for every positive semidefinite matrix X of every size. Here p_r(X) = tr(X^r).

**Theorem A (one fixed degree).** Let (δ, ν) be a universal pair, with degree δ and ν unknowns, in the sense of Sun (arXiv:2609.01594, §1). Put L = 2(ν+2)δ + 2.
1. Membership of rational points of Λ_{4L} in Ineq^all_{4L} is Π⁰₁-complete. This holds already for even forms.
2. Membership of rational points of Λ_{2L} in Ineq^psd_{2L} is Π⁰₁-complete.
3. The same holds for every even D ≥ 4L in part 1, and for every d ≥ 2L in part 2.

With Sun's pair (4, 47) this gives **D = 1576 for Hermitian matrices and d = 788 for positive semidefinite matrices**. With Jones's classical pair (4, 58), as cited in Sun §1, it gives 1928 and 964.

**Corollary A′ (entanglement criteria).** For d = 788 there is no algorithm that decides whether a rational combination of the degree-d trace invariants tr_{(σ,τ)}(ρ) holds for every separable state ρ in every pair of local dimensions. This holds already on the image of either embedding ι₊ or ι_Γ. In particular it holds for polynomial inequalities of degree 788 in the moments tr((ρ^{Γ_B})^k) of the partial transpose.

**Theorem B (fixed degree and few power sums together).** There is one degree D₁ such that membership in Ineq^all_{D₁} is undecidable for forms in Q[p_2, p_4, …, p_42]. The same holds for membership in Ineq^psd_{D₁/2} for forms in Q[p_1, …, p_21]. Here D₁ = 4(2·10·δ₈ + 2) with δ₈ = 50048·5⁴⁷ + 11456. This improves the generator bound p_46 (respectively p_23) of Debus–Schabert and also fixes the degree.

**Theorem C (no computable witness dimension).** For non-members f of Ineq^all_{1576}, let n*(f) be the least number of variables in which f takes a negative value. Then n*(f) is not bounded by any computable function of the bit length of f.

**Theorem D (the low end and a reduction).**
1. If D is odd, f ∈ Ineq^all_D if and only if f = 0. If D = 2, then f = αp_2 + βp_1² is in Ineq^all_2 if and only if α ≥ 0 and β ≥ 0.
2. For every D, membership in Ineq^all_D is many-one reducible to the following problem: does an open semialgebraic subset of ℝ^q, given by a rational formula, avoid ℕ^q∖{0}? Here q = max(2, ⌊D/2⌋). So degree D carries at most ⌊D/2⌋ integer unknowns.

## Results table

| Statement | Status |
|---|---|
| A: Ineq^all_{4L}, Ineq^psd_{2L} Π⁰₁-complete for any universal pair (δ, ν) | proved (from DPRM and the Debus–Schabert construction, re-proved here with the degree fixed) |
| A with D = 1576 / d = 788 | proved modulo Sun, arXiv:2609.01594, Theorem 1.2 (preprint) |
| A with D = 1928 / d = 964 | proved modulo Jones's (4, 58), as cited in Sun §1 (Jones, JSL 1982, Theorem 4; not opened here) |
| A′: separable trace-invariant cone of fixed degree 788 | proved modulo Sun Theorem 1.2 and the equivalence displayed in §4 of Debus–Schabert, derived there from Mallick–Gulati–Nechita (Prop. 4.3 of 2609.29471, as cited by Debus–Schabert) |
| B: fixed degree D₁ inside Q[p_2, …, p_42] | proved modulo Sun, Corollaries 1.1–1.2 |
| C: witness dimension not computably bounded | proved (from A) |
| D.1: odd D, D = 2 | proved |
| D.2: reduction to lattice points of open semialgebraic sets in ℝ^q | proved modulo Riener's proof of Timofte's half degree principle (arXiv:1001.4464, "Half degree principle" theorem in §1) |
| Least even degree D* with undecidable membership | open: 4 ≤ D* ≤ 1576 |

## Why it matters

Debus and Schabert show that dimension-free nonnegativity has no algorithm. Their instances, however, live in spaces of growing dimension. Mallick, Gulati and Nechita study the cones Ineq_d one degree at a time and leave the description of Ineq^all_4 open (arXiv:2609.29471, end of §2). Theorem A shows that from some explicit degree onward no such description can be effective. One closed convex cone in a fixed finite-dimensional space of rational coefficient vectors already has Π⁰₁-complete membership. This holds even though every finite-dimensional slice of it (fixed n) is semialgebraic and decidable by Tarski–Seidenberg. Theorem C quantifies the failure: the dimension in which a degree-1576 inequality first fails can exceed every computable function of its size. For entanglement detection this means that a fixed-degree family of randomized-measurement criteria cannot be certified dimension-free by any algorithm. That differs from the normalized-trace setting, where dimension-free nonnegativity is decidable (Debus–Schabert, Remark 4.1).

## Prior art

- Debus–Schabert (arXiv:2611.16690) Theorem 2.2: undecidable with unbounded degree. Their Remark 2.7 cites Jin's independent manuscript, which produces non-homogeneous, non-even instances; we have not seen it. They also cite a further manuscript in preparation (Riener–Schabert), which we have not seen.
- Acevedo–Blekherman–Debus–Riener (Found. Comput. Math.): undecidability for several groups of variables. As cited by Debus–Schabert, Theorem 3.12 of their Collect. Math. paper says Ineq^all_d is not semialgebraic for even d ≥ 4. Non-semialgebraicity does not imply undecidability, and does not give it.
- Hatami–Norine: undecidability for graph-homomorphism-density inequalities, with no fixed-size version.
- Repository check: no earlier package treats symmetric or trace inequalities.

## Open questions

1. Is membership in Ineq^all_4 decidable? By Theorem D.2 it reduces to lattice points of open semialgebraic subsets of the plane with special structure.
2. Find the least D*. Theorem D.2 gives an obstacle: undecidability in degree D needs Diophantine-type universality with ⌊D/2⌋ integer unknowns mixed with reals. The encoding here spends about 8δ degrees per unknown.
3. What is the least r such that nonnegativity in all dimensions is undecidable for polynomials in p_1, …, p_r alone? Here the degree is unbounded.

## Credits

Debus and Schabert's construction (labels as multiplicities, rounding lemma, homogenization) is the engine. The only changes are that the degree parameter is frozen and that a universal pair is supplied. Universal pairs: Z.-W. Sun (arXiv:2609.01594) and J. P. Jones (J. Symbolic Logic 1982). Half degree principle: V. Timofte, with the proof of C. Riener (arXiv:1001.4464). Cones: Mallick, Gulati and Nechita (arXiv:2609.29471).
