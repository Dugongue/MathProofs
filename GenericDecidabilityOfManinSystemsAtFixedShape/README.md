# Generic decidability of Manin's bilinear problem at a fixed shape

Status: written proof, not independently audited.

Manin's bilinear problem QBLIN(B) asks whether a system Σ a^{(q)}_{ij} B(u_i, v_j) = c_q has an integer solution. It is Σ⁰₁-complete for every nonzero bilinear map B. This package studies random systems.

The shape is fixed: r_L left unknowns, r_R right unknowns, s rows. The coefficients (a, c) are uniform in a height box [−H, H]^N, and densities are taken as H → ∞.

## Results

| # | Statement | Status |
|---|---|---|
| 1.4 | Wide shapes (r_R ρ_B ≥ ps + 1, r_L ≥ m' + 1; ρ_B is the minimal rank in the pencil of coordinate forms of B). Off a proper Zariski-closed set, a system is solvable over Z iff it is solvable over Z_ℓ for the finitely many primes ℓ of a computable set S(a). Every right side is locally solvable at all other primes. There is no real condition. | PROVED |
| 1.5 | Hence QBLIN(B) is generically decidable at every wide shape, with exceptional density O(1/H). | PROVED |
| 1.6 | The density of solvable systems at a wide shape is Π_ℓ σ_ℓ. For primes ℓ outside a finite set depending on B, 1 − σ_ℓ ≤ 2ℓ^{−(r_R ρ_B − ps + 1)}. The density tends to 1 as r_R → ∞ for B = uv and for multiplication in orders of number fields. | PROVED |
| 2.1 | Overdetermined shapes (ps > δ, the dimension of the image of the Gram map; for example ps ≥ r_L m' + r_R n'). Almost no system has a complex solution. The density of solvable systems is 0, every ℓ-adic local density is 0, and the problem is generically decidable. | PROVED |
| §3 | Seed "many rows: unsolvable for local reasons mod Q or over R". | KILLED as stated: no fixed modulus gives a density-one obstruction; the obstruction is complex emptiness |
| §3 | Seed "few rows: almost all solvable". | TRUE only as r_R → ∞; at a fixed shape the density is Π σ_ℓ < 1 |
| §4 | Shapes between the two regimes (for B = uv: max(r_L, r_R) ≤ s ≤ r_L + r_R − 1). | OPEN in general; see the companion package on rank-one systems |

## What is known and what is not

- The tools are known: the fibration over the left unknowns (linear in the right unknowns), Ekedahl's sieve, and Ax–Kochen–Ershov for local decisions.
- The circle method for systems of bilinear forms (Schindler 2014; Hochfilzer 2023) counts solutions under nonsingularity hypotheses and needs many more variables. It is not used here.
- The theorems above, applied to random Manin systems, were not found in the literature.

## Weakest step

The exact product formula in 1.6 uses that ℓ-adic local solvability sets have boundary of measure zero (Denef's cell decomposition). The positive lower bound for the density does not need it.

## Open questions

1. The intermediate band, where the complex solution set has positive dimension but the wide-shape fibration fails.
2. Whether the hypothesis κ = r_R ρ_B − ps + 1 ≥ 2 can be lowered to κ ≥ 1.
3. Average-case running time (Levin) of the decision at wide shapes. The local decisions are quoted without complexity bounds.

## Credits

Ekedahl's sieve (T. Ekedahl; B. Poonen; M. Bhargava). Ax–Kochen and Ershov. Generic-case complexity: Kapovich, Myasnikov, Schupp, Shpilrain. Earlier repository packages: BilinearDiophantineUndecidability, RandomBoundedBilinearSystemsSharpThreshold, GenericDecidabilityOfStandardEncodings, GenericDecidabilityAtFixedShape.
