# Degree sets of random 3-manifolds onto lens spaces

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

## Question

Take a random closed 3-manifold M in the Dunfield–Thurston model: a random Heegaard splitting of genus g with gluing map a random walk of length L in the mapping class group, with L → ∞ and then g → ∞. What is the set of degrees D(M, N) of maps M → N, and how is it distributed? The model is the 3-dimensional counterpart of the random intersection forms and random cubic forms that govern maps to CP² and CP³ in dimensions 4 and 6.

## Results

Here p is an odd prime, x = 1/p, η_p = ∏_{j≥1}(1 + p^{−j})^{−1}, and G, H are the Rogers–Ramanujan functions G(x) = Σ x^{n²}/(x;x)_n and H(x) = Σ x^{n²+n}/(x;x)_n.

| # | Statement | Status |
|---|---|---|
| 1 | D(M, L(p,q)) = { d : dr ≡ pλ_M(x,x) mod p for some x ∈ H₁(M) with px = 0 }. Here λ_M is the linking form and r/p the self-linking of a generator of H₁(L(p,q)) | KNOWN (Hayat-Legrand–Wang–Zieschang); proof included, with the p-torsion condition made explicit |
| 2 | Only the exponent-p Jordan block of (H₁(M)_p, λ_M) matters. With n₁ its rank, D is pZ if n₁ = 0, pZ plus one square class of residues if n₁ = 1, and Z if n₁ ≥ 2 | PROVED |
| 3 | lim P(D(M, L(p,q)) = pZ) = η_p H(1/p) | PROVED from cited Sawin–Wood and Clancy–Kaplan–Leake–Payne–Wood |
| 4 | lim P(D(M, L(p,q)) = Z) = 1 − η_p G(1/p) | PROVED (same inputs) |
| 5 | lim P(D = pZ ∪ {d : χ(d) = ε}) = ½η_p(G − H)(1/p) for each sign ε | PROVED (same inputs) |
| 6 | For d prime to p, lim P(d ∈ D(M, L(p,q))) = 1 − ½η_p(G + H)(1/p), independent of q. This includes the probability of a degree-one map onto L(p,q) | PROVED (same inputs) |
| 7 | For every N with b₁(N) ≥ 1: lim P(D(M, N) = {0}) = 1. "Is D(M, N) ≠ {0}?" is decided generically, errorless, in polynomial time | PROVED from cited Dunfield–Thurston |
| 8 | If dim H₁(N; F_p) = k, the limiting probability that M has a map onto N of degree prime to p is ≤ C p^{−k(k+1)/2} | PROVED (same inputs as 3) |
| – | p = 2; joint statistics over several primes (L(n,q) with n composite) | OPEN |

**Exact picture.** For lens-space targets the worst case is already in P: Smith normal form plus a quadratic form over F_p. So the random model contributes exact statistics rather than a complexity drop. Generically, the degree set is pZ: the probability η_p H(1/p) is 1 − 1/p + O(p^{−2}). It is all of Z only with probability of order p^{−3}. For targets with b₁ > 0 the degree set is generically {0}.

## Known versus new

Known: the degree criterion of row 1 (Hayat-Legrand, Wang and Zieschang; also in a survey by Wang and Zieschang), the model and b₁ = 0 almost surely (Dunfield and Thurston), the distribution of homology with linking pairing (Sawin and Wood), the cokernel distribution of random symmetric p-adic matrices (Clancy, Kaplan, Leake, Payne and Wood), MacWilliams' count, and the Rogers–Ramanujan identities. Not found in the literature: rows 2–8. That covers the Jordan-block reduction of the degree set, the limiting probabilities in terms of Rogers–Ramanujan functions, and the bound for higher p-rank targets.

## Weakest step

Using the symmetric p-adic matrix model to compute the Sawin–Wood measure. The two cited limit formulas have the same shape 1/(|G||Aut(G, λ)|), and their constants agree by Euler's identity ∏(1 + x^j) = ∏(1 − x^{2i−1})^{−1}. A normalisation misread in either source would change the numbers, not the structure.

## Open questions

1. The case p = 2, where Jordan splittings are not diagonal.
2. Joint limits over several primes, i.e. degree sets onto L(n,q) for composite n, and onto general rational homology spheres.
3. Degree sets onto hyperbolic targets with b₁ = 0, where homology gives only necessary conditions.

## Credits

N. M. Dunfield and W. P. Thurston; W. Sawin and M. M. Wood; J. Clancy, N. Kaplan, T. Leake, S. Payne and M. M. Wood; C. Hayat-Legrand, S. Wang and H. Zieschang; F. J. MacWilliams; L. J. Rogers and S. Ramanujan; L. Euler.
