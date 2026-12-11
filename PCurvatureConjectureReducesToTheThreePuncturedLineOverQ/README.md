# The p-curvature conjecture reduces to the thrice-punctured line over ℚ

**Status: informal, not independently audited.** No computation is used as proof. The Grothendieck–Katz conjecture is **not** claimed in any new case beyond the elementary rank-one statement of Row 4.

**Question.** Where does the Grothendieck–Katz p-curvature conjecture (GK) sit in the hierarchy? Does the Σ¹₁ compiler, and in particular its Frobenius/Witt-vector form (D. Ganz, Hexagon 2612.00734; DiophantineProblemsOverWittVectors; FrobeniusAloneOverWittVectors), give a hook?

**Answer.** GK is a Π⁰₂ sentence. The hypothesis "ψ_p = 0 for almost all p" is Σ⁰₂, and the conclusion (trivialised on a finite étale cover) is Σ⁰₁ in general and decidable on curves. By Lefschetz, two applications of Belyi's theorem, and pushforward along finite étale maps (which commutes with p-curvature), GK over number fields is **equivalent to GK for connections on ℙ¹ ∖ {0, 1, ∞} defined over ℚ**, i.e. to GK for scalar linear differential operators with coefficients in ℚ(x). The quantifier "for almost all p" cannot be weakened to "for a density-one set of primes of K" when K ≠ ℚ: there is a rank-one counterexample. Over ℚ, in rank one and genus zero, density one does suffice. The Witt-vector hook fails in a precise way: Dwork integrality of solutions at every prime (membership in W(ℤ)) and Frobenius structures detect *nilpotent* p-curvature, not vanishing. The Legendre equation has a solution in 1 + xℤ[[x]] and nonzero p-curvature at every odd p.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For (X, M, ∇) over a number field, "ψ_𝔭 = 0 for almost all 𝔭" is Σ⁰₂; "M is trivialised by a finite étale cover" is Σ⁰₁ (decidable on curves by Singer's algorithm); a GK instance is Π⁰₂; GK is a Π⁰₂ sentence | PROVED |
| 2 | Barrier: GK implies that the Σ⁰₂ hypothesis set equals the trivialisable set, which is decidable for curves. So no hardness theorem for the hypothesis set can be proved without refuting GK. The compiler can act only as a refutation strategy | PROVED (elementary) |
| 3 | **GK for all smooth varieties over number fields ⇔ GK for vector bundles with connection on ℙ¹_ℚ ∖ {0, 1, ∞} ⇔ GK for operators L ∈ ℚ(x)[d/dx]** | PROVED (uses Katz's regularity theorem, the Lefschetz theorem for π₁ of quasi-projective varieties, Belyi, Deligne's Riemann–Hilbert correspondence) |
| 4 | Rank one on open subsets of ℙ¹: ψ_p ≡ Σ (a_i^p − a_i)(x − x_i)^{−p} (regular singular case). (a) Over K = ℚ(i), ∇ = d − i dx/x has ψ_𝔭 = 0 for all degree-one primes 𝔭 (Dirichlet density 1 among primes of K) and infinite monodromy. (b) For rank one on open subsets of ℙ¹_ℚ, ψ_p = 0 on a set of rational primes of Dirichlet density 1 already implies finite monodromy | PROVED (elementary; likely known to experts) |
| 5 | Witt-vector test: the Legendre solution F(16x) = Σ binom(2n,n)² xⁿ lies in 1 + xℤ[[x]] ≅ W(ℤ), so it satisfies Dwork's congruences at every p. Yet ψ_p ≠ 0 for every odd p, because the residue at 0 is nonzero nilpotent N and ψ_p(x∂)|_{x=0} = N^p − N = −N. Frobenius structures and Witt integrality cannot imply finite monodromy | PROVED (NO-GO for the Frobenius/Witt hook as a route to GK) |
| 6 | GK over ℚ with the hypothesis weakened to "density one set of rational primes" | OPEN (true in rank one, genus zero, by Row 4b) |

## What the Σ¹₁ method did and did not give

* **Step 1.** There is no infinite witness. Every object in GK is a finite algebraic datum, and the only unbounded quantifier block is "∃N ∀p > N", which makes GK Π⁰₂. A pasted Σ¹₁/Π¹₁ signature is a CORRECTION.
* **Step 2.** Nothing to compile at Σ¹₁. By Row 2, a hardness theorem for the natural family would refute GK.
* **Step 3.** The Frobenius/Witt-vector side is a genuine hook, but it hooks the wrong property. The natural Witt-vector datum attached to a connection is integrality of its solutions in W(ℤ) = 1 + xℤ[[x]] (Dwork's lemma), or a Frobenius structure at each p. Both are compatible with infinite monodromy (Row 5). They correspond to *global nilpotence*, which is Katz's setting for Gauss–Manin connections, where Hodge theory then upgrades nilpotence to vanishing. Vanishing of p-curvature is a strictly stronger "Frobenius-descent" condition (Cartier: ψ_p = 0 iff M mod p is a Frobenius pullback). The reductions of Row 3 are what the method's "deploy geometry" step actually produced.

## Known cases (recalled; theorem numbers not reopened)

Katz (Gauss–Manin connections and their subquotients, 1972; regularity and rational exponents under the hypothesis); Chudnovsky–Chudnovsky (rank one on curves); Bost and André (connections with solvable monodromy / solvable differential Galois group, via algebraicity of formal leaves); Farb–Kisin (certain locally symmetric cases); Esnault–Groechenig (rigid connections); rank-two results on generic curves by Patel–Shankar–Whang.

## Prior art for Row 3

Reduction of GK to curves is standard (Katz, André). We did not find the further reduction to ℙ¹ ∖ {0, 1, ∞} over ℚ written down. It uses only Belyi's theorem twice, compatibility of p-curvature with étale pushforward, and pushforward along Spec K → Spec ℚ. We expect experts know it.

## Open questions

1. Row 6 in general rank, and the analogous strengthening "upper density one".
2. Is there a hook from big Witt vectors that sees *vanishing* rather than nilpotence? For example: λ-ring structures on the ring of horizontal sections over the finite étale cover, compatible with Cartier descent at every p.
3. Row 3 shows that GK concerns only operators over ℚ(x). Is it equivalent to a statement about operators with singularities in {0, 1, ∞} and bounded order?

## Credits

A. Grothendieck, N. Katz, P. Deligne, G. Belyi, D. and G. Chudnovsky, J.-B. Bost, Y. André, B. Farb, M. Kisin, H. Esnault, M. Groechenig, A. Patel, A. Shankar, J. Whang, M. Singer, B. Dwork, H. Hamm, Lê D. T., M. Goresky, R. MacPherson, P. Cartier. Compiler framework: D. Ganz, Hexagon 2612.00734, and the companion Witt-vector packages.

Files: [Proof.md](Proof.md).
