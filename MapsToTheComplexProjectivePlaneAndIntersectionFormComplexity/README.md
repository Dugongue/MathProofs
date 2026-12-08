# Maps to CP² of given degree: complexity by smooth versus topological type

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

## Question

For a closed oriented 4-manifold M, the degrees of maps M → CP² are exactly the values x·x of the intersection form, and homotopy classes of such maps correspond bijectively to H²(M). So "is there a map M → CP² of degree n?" is the representation problem for the intersection form.

How hard is this problem, given the form (Gram matrix in binary) and n? And how does the answer depend on smooth versus topological structure (Donaldson versus Freedman)?

## Results

| # | Statement | Status |
|---|---|---|
| 1 | D(M, CP²) = values of Q_M; [M, CP²] ≅ H²(M) | KNOWN (classical), proof included |
| 2 | Indefinite forms: the value set is Z, Z ∖ (4Z+2) or 2Z, determined by type and rank. In P | PROVED (from Serre's classification) |
| 3 | Smooth definite (closed): in P for b₂ ≠ 2. For b₂ = 2 it is the two-squares problem (NP ∩ coNP, P given the factorization) | PROVED (from Donaldson) |
| 3' | Counting degree-n maps #4CP² → CP² (r₄(n)) is equivalent to factoring under randomized reductions | KNOWN-derived (Jacobi; Bach–Miller–Shallit) |
| 4a | Topological definite (closed), rank in the input: in NP | PROVED |
| 4b | For each fixed definite unimodular form: in P | PROVED (Tartakowsky; rank ≤ 7 is diagonal) |
| 4c | Smoothability of a closed simply connected definite topological 4-manifold (form + Kirby–Siebenmann invariant) is in NP ∩ coNP | PROVED (Donaldson + Freedman + Hunkenschröder) |
| 4? | Topological definite closed, rank in the input: NP-hard? | OPEN (seed claim not proved) |
| 5 | Smooth definite 2-handlebodies (rational homology sphere boundary, framed link as input): "class of square n" is NP-complete; the count is #P-complete (2-to-1 from #X3C) | PROVED |
| 6 | With one linear functional (square n and ω-area s): NP-complete and parsimoniously #P-complete already on #k CP² and on CP² # k(−CP²) with ω² > 0 | PROVED |
| 7 | Degree sets between simply connected 4-manifolds (via Duan–Wang): membership in NP for definite sources; degree one from #kCP² onto a definite target ⇔ diagonal target form, in NP ∩ coNP | PROVED from cited Duan–Wang |

**Exact picture.**
- Closed, no functional: indefinite is P; smooth definite is P except rank 2; topological definite is NP with each fixed rank in P, and NP-hardness is open.
- Bounded, or with one area functional: NP-complete even for smooth manifolds.

So the smooth/topological split separates "P" from "NP, hardness open". Once the boundary is allowed to be a rational homology sphere, or a single linear functional is added, NP-completeness holds already for smooth manifolds.

## Known versus new

Theorem 1, the classification, Donaldson, Freedman, Tartakowsky, Jacobi's formula, Bach–Miller–Shallit and Hunkenschröder are known. The complexity statements 2–7 were not found in the literature: searched for NP-completeness of intersection-form representation, degree sets and smoothability complexity. The X3C gadgets are standard integer-programming tricks adapted to these forms.

## Weakest step

- The counting parts of 5 and 6 rely on the cited parsimonious #P-completeness of exact cover by 3-sets.
- 3' relies on the cited Bach–Miller–Shallit reduction.
- 7 relies on the cited Duan–Wang criterion.

## Open questions

1. Is representation by a definite unimodular lattice (rank in the input) NP-hard? Equivalently: is "is there a map M → CP² of degree n" NP-hard for closed topological definite M? The obstacle is an explicit unimodular complement of large minimum (Proof.md, Section 4).
2. The b⁺ ≥ 2 case with one functional (an indefinite inhomogeneous quadric).
3. Complexity of counting r_L(n) (theta coefficients) for topological definite L.
4. Is the two-squares problem (smooth, b₂ = 2) equivalent to factoring?

## Credits

S. K. Donaldson; M. H. Freedman; R. Kirby and L. Siebenmann; J.-P. Serre; J. Milnor and D. Husemoller; W. Tartakowsky; C. G. J. Jacobi; E. Bach, G. Miller and J. Shallit; C. Hunkenschröder; H. Duan and S. Wang; R. M. Karp; H. B. Hunt III, M. V. Marathe, V. Radhakrishnan and R. E. Stearns; M. Eichler.
