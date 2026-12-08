# Honest Diophantine definitions of the integers in number rings: NP = D over O_K, O_{K,S} and K

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.** This package uses no announced statement. Its conditional results are conditional on NP = D over Z in the honest form, which is a theorem: J. Yu, hexagon 2612.00279, and a second proof in [ShortProofNPEqualsD](../ShortProofNPEqualsD/), Theorem 2 with guard (ii).

NP = D over Z says that every NP set of integers is the set of x for which one fixed polynomial has an integer zero, and then one of polynomially many bits. The companion package [ShortSolutionsPolynomialRings](../ShortSolutionsPolynomialRings/) proved NP = D over F_q[t] (q odd) and over Z[1/N], and reduced NP = D over Q to one question: is Z *honestly* Diophantine in Q? This package does the same for rings of integers, rings of S-integers and number fields, and shows how these questions are ordered.

*Honest* (from the companion package): L ⊆ R is honestly Diophantine over R if one fixed polynomial F over R satisfies: for x ∈ L, F(x, ·) has a zero in R of length polynomial in the length of x; for x ∉ L, F(x, ·) has no zero in R of any length. Length = bits of the coordinates in a fixed Z-basis (with a common denominator over K).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For R = O_K, O_{K,S} (S finite) or K: **NP = D over R ⟺ Z is honestly Diophantine in R** | PROVED given honest NP = D over Z |
| 2 | **Descent.** If K ⊆ L, then Z honestly Diophantine in O_L (resp. L, O_{L,S_L}) implies the same in O_K (resp. K, O_{K,S}) | PROVED, unconditional |
| 2' | Hence NP = D over any number field L implies NP = D over Q; NP = D over Q is the weakest of all "NP = D over a number field" statements | PROVED given honest NP = D over Z |
| 3 | For every finite set S of primes of K: O_K is honestly Diophantine in O_{K,S}. Hence **NP = D over O_K implies NP = D over O_{K,S}** | PROVED (Hasse–Minkowski over K, Raghavan's small-zero bound, quaternion algebras); generalises the Z[1/N] theorem of the companion package |
| 4 | NP = D over K ⟺ (NP = D over O_K and O_K is honestly Diophantine in K) | PROVED given honest NP = D over Z |
| 5 | **Rounding lemma.** For every number field K: α ∈ O_K is in Z iff α ∈ Z + N·O_K for some integer N > 2·max_σ abs(σ(α)) | PROVED, unconditional (discriminant argument) |
| 6 | **Exact reduction for totally real K.** Z is honestly Diophantine in O_K iff (a) the order relation α ∈ Z + N·O_K is honestly Diophantine, uniformly in N, for N in some honestly Diophantine set of rational integers that has an element in [2^n, 2^{cn}] with witnesses of poly(n) bits, for every n | PROVED (Siegel's four-squares theorem plus Raghavan for honest positivity) |
| 7 | Is Z honestly Diophantine in O_K for any K ≠ Q? Equivalently NP = D over O_K | **OPEN**. Every published definition of Z in O_K certifies an integer by an index in a rank-one group, which costs at least a constant times abs(x) bits (companion package [IndexCertificatesOfIntegersAreExponentiallyLong](../IndexCertificatesOfIntegersAreExponentiallyLong/)) |

## Known versus new

KNOWN: Diophantine definability of Z in O_K for all K (Denef, Denef–Lipshitz, Pheidas, Shlapentokh, Videla, Poonen, Cornelissen–Pheidas–Zahidi, Mazur–Rubin; all K: Koymans–Pagano 2024 and Alpöge–Bhargava–Ho–Shnidman 2025); Weil restriction; quaternion trace sets and local integrality (as in Poonen's and Koenigsmann's definitions of Z in Q); Siegel's theorem that totally positive elements are sums of four squares in K. New, as far as two web searches and the repository index show: the honest (short-witness) versions, the ordering of the NP = D statements over number rings (Theorems 2', 3, 4), and the reduction in Theorem 6 of the open case to a single relation, membership in the order of conductor N.

## Weakest step

Theorem 3 needs a polynomial small-zero bound for isotropic quadratic forms over a number field (Raghavan, Mathematika 22 (1975)); it is quoted, not re-derived. Theorem 6 uses the same bound for Siegel's four squares. Everything else is linear algebra and local class field theory at a single prime.

## Open questions

- Is the order Z + N·O_K honestly Diophantine in O_K, uniformly in N, for a single real quadratic field? By Theorem 6 this is all that is missing for NP = D over O_K.
- Ascent: does Z honest in O_K imply Z honest in O_L for L ⊇ K? It would follow from O_K being honestly Diophantine in O_L, a short-witness form of the Denef–Lipshitz conjecture.
- Is O_K honestly Diophantine in K for some K? For K = Q this is the open question of the companion package.

## Credits

J. Yu (NP = D, hexagon 2612.00279). Denef, Denef–Lipshitz, Pheidas, Shlapentokh, Videla, Poonen, Mazur–Rubin, Koymans–Pagano, Alpöge–Bhargava–Ho–Shnidman (Z Diophantine in O_K). Siegel (sums of squares in number fields), Raghavan (small zeros of quadratic forms over number fields), Hasse–Minkowski. Context: L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (not used here).

Full text: [Proof.md](Proof.md).
