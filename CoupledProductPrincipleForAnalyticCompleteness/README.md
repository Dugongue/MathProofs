# The coupled-product principle for Σ¹₁-complete Diophantine problems

**Status: written proof, not independently audited.**

Several Diophantine problems are now known to be $\Sigma^1_1$-complete, which puts them strictly above every arithmetical set: entire functions on $\mathbb C^2$ or $\mathbb C_p^2$ with exponential-type constants, their Kronecker-tilted variants, and Witt vectors over $\mathbb Z$ with Verschiebung. This package isolates the common mechanism as an abstract theorem. It also proves the matching cap: when the factors are compact or saturated, a shift coupling cannot go beyond $\Pi^0_1$. Finally it settles negatively the question of whether ordinal ranks of unsolvable instances are governed by the shape of the system.

## Results

| # | Statement | Status |
|---|---|---|
| Thm A | A Diophantine *sequence coding* (integer sequences, with the polynomial relations between $d_k$, $d_{k+1}$ expressible) gives $\Sigma^1_1$-hardness; with a $\Sigma^1_1$ presentation, completeness | PROVED |
| Thm B | Sufficient product form: homomorphisms $\rho_k$ with Diophantine common kernel, Diophantine integer-valued elements realising every sequence, and a Diophantine shift | PROVED |
| Instances | $\mathcal O(\mathbb C^2)$ + exponentials (checked against Thm B, index set $\mathbb N$ via a sum-of-four-squares padding); $\mathcal O(\mathbb C_p^2)$ + $s(z_j)$; Kronecker tilts; $(\mathbb Z^{\mathbb N},+,\cdot,\text{shift})$; $W(\mathbb Z)$ with $V_2$ (Thm A only) | PROVED (from the cited packages) |
| Thm C | $A$ $\aleph_1$-saturated or compact, with decidable existential theory $\Rightarrow$ H10$(A^{\mathbb N},+,\cdot,\text{shift})\in\Pi^0_1$. Covers $\mathbb C^{\mathbb N}$ and $\mathbb Z_p^{\mathbb N}$ | PROVED |
| Prop D | $\mathbb F_q^{\mathbb N}$ with shift: decidable (subshifts of finite type) | PROVED |
| Prop E | $\mathbb R^{\mathbb N}$: an explicit system that is finitely solvable but unsolvable, so saturation is needed in Thm C | PROVED; complexity of $\mathbb R^{\mathbb N}$ OPEN |
| Prop O | For every $\Pi^1_1$-norm on unsolvable instances, a single fixed-shape family (one integer coefficient varies) is cofinal in the ranks; so no shape invariant bounds the rank, and ranks attached through reductions depend on the coding | PROVED (negative answer for shape invariants) |

**The dichotomy.** For products coupled by a shift: finite factors give decidable problems; compact or saturated factors give at most $\Pi^0_1$; factors in which $\mathbb Z$ is Diophantine give $\Sigma^1_1$-complete problems.

## Known versus new

* KNOWN: Kleene's $\Sigma^1_1$-completeness of ill-founded trees; DPRM; $\Pi^1_1$-norms (Moschovakis, *Descriptive Set Theory*, Ch. 4); decidability of $\mathbb Z_p$ (Ax–Kochen, Ershov); emptiness of subshifts of finite type; uncountable categoricity of $\mathrm{ACF}_0$. The tiling analogue of the coupling (Harel's recurring domino problem, J. ACM 1986) is the combinatorial precursor.
* Elementary and probably folklore: $(\mathbb Z^{\mathbb N},+,\cdot,\text{shift})$ is $\Sigma^1_1$-complete; we did not find it stated.
* NOT FOUND IN THE LITERATURE (searches December 2026): the abstract principle for rings, the saturation/compactness cap and the cofinality statement for Diophantine instances.

## Open questions

1. Complexity of H10$(\mathbb C^{\mathbb N},\text{shift})$ and H10$(\mathbb Z_p^{\mathbb N},\text{shift})$: decidable, or $\Pi^0_1$-complete?
2. H10$(\mathbb R^{\mathbb N},\text{shift})$, where Proposition E rules out the compactness argument.
3. Is there an intrinsic, coding-free ordinal rank on unsolvable Diophantine instances over $\mathcal O(\mathbb C^2)$ with exponentials?
4. A converse to Theorem A: does every $\Sigma^1_1$-complete H10 interpret a sequence coding?

## Credits

S. C. Kleene; M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich; Y. N. Moschovakis; J. Ax, S. Kochen, Yu. Ershov; D. Harel; N. Garcia-Fritz, H. Pasten, L. Lipshitz, T. Pheidas (Pell rigidity used in the $p$-adic instance); D. Lind, B. Marcus (symbolic dynamics).

Files: [Proof.md](Proof.md).
