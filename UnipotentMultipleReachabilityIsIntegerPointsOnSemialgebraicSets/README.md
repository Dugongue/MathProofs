# Unipotent multiple reachability is integer points on semialgebraic sets

**Status: informal, not independently audited.**

## Question

For M ∈ Q^{d×d} and semialgebraic S, T_1, …, T_m ⊆ R^d (real algebraic data), ordered multiple reachability OMR_m asks for x ∈ S and times 0 ≤ n_1 < ⋯ < n_m with M^{n_j}x ∈ T_j; MR_m is the case T_1 = ⋯ = T_m. Karimov, Kelmendi, Ouaknine and Worrell (KKOW, arXiv:2403.06515, Theorem III.6) proved MR_9 undecidable in dimension d = 10 with a semialgebraic source and a hyperplane target (d = 19 with an algebraic source), using one unipotent Jordan block. Goel (Hexagon 2612.00955, §8 and Question 8.1(4)) records that for non-diagonalizable maps in dimensions 2 to 9 decidability is open. This package pins the problem exactly for maps whose eigenvalues are roots of unity, and lowers the dimension to 9.

## The comparison problem

SA-INT(m): given a semialgebraic set R ⊆ R^m by a quantifier-free formula with real algebraic coefficients, does R contain a point of Z^m? The variants with N^m and with strictly increasing tuples in N^m are many-one equivalent at the same m (Lemma 0). SA-INT(m) contains Hilbert's tenth problem in m unknowns, and also Diophantine approximation questions such as "is there q > B with |qα − p| < q^{-1-κ}".

## Results

Write J_2 = [[1,1],[0,1]], M_m := J_2 ⊕ I_{m−2} ∈ Q^{m×m} acting on coordinates (X, Y, Z_1, …, Z_{m−2}), and

T_m := {X = 0} ∪ {X = 1} ∪ {X = Z_1} ∪ ⋯ ∪ {X = Z_{m−2}},

a union of m rational affine hyperplanes. Call M quasi-unipotent if all its eigenvalues are roots of unity.

| # | Statement | Status |
|---|---|---|
| A | **Upper bound.** For every quasi-unipotent M ∈ Q^{d×d}, any d, and every m: OMR_m(M, S, T_1..T_m) many-one reduces to SA-INT(m), uniformly and computably | PROVED |
| B | **Fixed-object lower bound.** For every m ≥ 2: SA-INT(m) many-one reduces to MR_m(M_m, S, T_m) with S varying. Matrix and target are fixed; the target is a union of m hyperplanes | PROVED |
| C | **Dimension collapse.** For every d ≥ m, OMR_m and MR_m restricted to quasi-unipotent maps of dimension d, and MR_m for the single pair (M_m, T_m), are all many-one equivalent to SA-INT(m) | PROVED (A + B) |
| D | **Dimension 9.** MR_9 is undecidable for the fixed matrix M_9 = J_2 ⊕ I_7 ∈ Q^{9×9} and the fixed target T_9 (nine hyperplanes), semialgebraic sources. With an algebraic source: dimension 10 (KKOW: 10 and 19) | PROVED from Hilbert's tenth problem in 9 unknowns (as stated in KKOW Prop. III.3) |
| E | **Tier.** OMR_m and MR_m are Σ⁰₁ for every rational M; the problem in D is Σ⁰₁-complete | membership PROVED; completeness PROVED given Jones' universal 9-unknown equation (cited by name, not opened) |
| F | **Hyperplane bound.** If M is unipotent with largest Jordan block of size s and the target is a union of k affine hyperplanes, every orbit visits at most k(s−1) times or infinitely often, and MR_m is decidable for m > k(s−1). So a single hyperplane needs d ≥ s ≥ m+1 for unipotent maps: KKOW's d = m+1 is optimal there, and dimension 9 costs nine hyperplanes | PROVED |
| G | m = 1: MR_1 and OMR_1 are decidable for every quasi-unipotent map in every dimension | PROVED (SA-INT(1) is decidable); probably folklore |
| H | 2 ≤ m ≤ 8: OMR_m for quasi-unipotent maps is decidable iff SA-INT(m) is. In particular a decision procedure would decide Diophantine equations in m unknowns over N | PROVED (C) |

## Corollaries

1. *Exact location of Question 8.1(4) at eigenvalue 1.* For every non-diagonalizable M ∈ Q^{2×2} with eigenvalue 1, MR_2 is equivalent to SA-INT(2), already with the target {X = 0} ∪ {X = 1}, two parallel lines (B with m = 2). So a positive answer to 8.1(4) at such M decides Diophantine equations in two unknowns and the thin-region approximation problems inside SA-INT(2). The plane is analysed further in a companion package of this series.
2. *Any future reduction of the unknown count transfers.* If Hilbert's tenth problem over N is undecidable with ν unknowns, MR_ν is undecidable in dimension ν for (M_ν, T_ν).
3. *Real sources are essential.* If starting points are restricted to S ∩ Q^d, then already M = I_d, m = 1 and T = R^d give Hilbert's tenth problem over Q, which is undecidable (Bhargava–Burungale: Z is Diophantine in Q, arXiv:2611.16130).

## Prior art and credits

KKOW (arXiv:2403.06515) for the undecidability at d = 10 and the idea of reading Diophantine unknowns off visit times of a unipotent orbit; Goel (Hexagon 2612.00955) for the decidable side and Question 8.1; Almagor, Ouaknine and Worrell for the semialgebraic orbit problem (m = 1, d ≤ 3). The use of a union of hyperplanes and of a two-dimensional shear in place of a long Jordan block, the reduction A, and the equivalence C are new here as far as we know. A sibling package in the same series observed independently that d = 9 is reachable with a degree-9 hypersurface target; Theorem D replaces it by hyperplanes and an exact equivalence.

## Open questions

- Dimension below 9. The method needs integer points on semialgebraic sets of dimension ≤ 8 to be undecidable (with any number of coordinates). Is MR_m undecidable for some m in dimension 8?
- Single hyperplane in dimension 9, using a non-unipotent non-diagonalizable map.
- Non-diagonalizable maps whose eigenvalues are not roots of unity, e.g. 2J_2 in the plane: the visit conditions become mixed polynomial-exponential equations F(x, y, 2^y) = 0; no exact equivalence is known.
- Is SA-INT(m) many-one equivalent to Hilbert's tenth problem in some fixed number of unknowns depending only on m?
