# Generator-free determinant systems over finite fields

Status: informal, for review. Written proof, not independently audited. Conditional results depend on a statement announced without proof. Chen–Grochow–Qiao–Tang–Zhang Open Question 1.9 (whether special-linear tensor isomorphism reduces to ordinary tensor isomorphism, arXiv 2306.03135) remains open.

Several earlier special-linear tensor isomorphism (TI_SL) results over finite fields were proved under P = BPP. This package determines exactly where randomness enters and removes it where possible. It also shows what the announced Extended Riemann Hypothesis buys.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Systems of multiplicative equations over several explicitly presented extensions of F_q (embeddings, norms, integer powers) are decidable in **deterministic** polynomial time. The proof uses no generator, no factoring of q^e − 1 and no hypothesis. Each ℓ-part of F_{q^e}^× lives in the subfield of degree ord_ℓ(q)·ℓ^{v_ℓ(e)}. Lenstra's deterministic field isomorphism moves everything into one cyclic group of known order. Smith form and power tests then decide. | PROVED, unconditional |
| 2 | The prescribed-determinant decision on the intrinsic squarefree-trace class and the constructive transport for all a × b × 2 tensors (both previously under P = BPP) are deterministic polynomial time with a univariate factoring oracle over F_p | PROVED, unconditional |
| 3a | Consequently both are deterministic polynomial time whenever the characteristic is polynomially bounded, including every fixed characteristic with q = p^k growing | PROVED, unconditional (Berlekamp) |
| 3b | For all finite fields they are deterministic N^{O(log N)} | CONDITIONAL on `ExtendedRiemannHypothesis.Statement` (via Evdokimov) |
| 4 | The geometric-rank-frame reduction TI_SL ≤ TI (previously over a fixed field, when q^{dim 𝓛} ≤ N^C for the pointwise-fixing algebra 𝓛) extends to growing fields, with the same bounds as 3a/3b. Coset membership is done without computing any element order in F_q^×. | PROVED relative to the earlier fixed-field proof; 3b part CONDITIONAL |
| 5 | Norm character identity: x is an ℓ-th power in F_Q iff its norm to any F_{Q'} with ℓ ∣ Q' − 1 is. With a Kummer tower and Lenstra's algorithm, ℓ-th nonresidues of F_{p^n} reduce deterministically to nonresidues of F_{p^m}, m = ord_ℓ(p) | PROVED |
| 6 | If ℓ ∣ p − 1, ℓ-th roots in every F_{p^n} are deterministic poly(N, ℓ). So over prime fields all norm lifts and binomial roots of the constructive pencil theorem are deterministic. In general the cost is (m log p)^{O(m)}. | CONDITIONAL on `ExtendedRiemannHypothesis.Statement` (Bach, Adleman–Manders–Miller, Buchmann–Shoup) |
| — | ℓ ∤ p − 1 with ord_ℓ(p) unbounded: no deterministic poly(ℓ, log p) nonresidue algorithm is obtained. The obstruction (small principal primes in Q(ζ_ℓ), class number exponential in ℓ) is written out. | OPEN |

## Known versus new

Lenstra's isomorphism theorem, Kannan–Bachem Smith form, Berlekamp, Evdokimov, Bach, Adleman–Manders–Miller and Buchmann–Shoup are classical. Lemma 5 and the Kummer-tower lifting are elementary and close to constructions of Bhargava–Ivanyos–Mittal–Saxena (2017). New here: the generator-free decision of mixed-field multiplicative systems (removing the P = BPP hypothesis from that lemma), the exact list of randomness uses in the earlier conditional theorems, and the growing-field version of the geometric-frame reduction.

## Weakest step

Result 4. It relies on the claim that the fixed size of F_q was used in exactly four places in the earlier written proof. Each is replaced explicitly, but the remaining steps were taken from that proof, not rederived.

## Open questions

- Decision on the squarefree-trace class without splitting étale algebras. That would make it deterministic polynomial for all q with no factoring at all.
- Deterministic ℓ-th nonresidues in F_{p^m} with m = ord_ℓ(p) unbounded, under ERH.
- Every result here concerns restricted classes. The unrestricted reduction (Open Question 1.9) is untouched.

## Credits

Chen, Grochow, Qiao, Tang, Zhang (Open Question 1.9). H. W. Lenstra Jr. (finite-field isomorphism, 1991). Kannan–Bachem (1979). Berlekamp (1970). Evdokimov (1994). Bach (1990). Adleman–Manders–Miller (1977). Buchmann–Shoup (1996). Bhargava–Ivanyos–Mittal–Saxena (2017). Announced statement: L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz, file `ExtendedRiemannHypothesis.lean`; full proof not yet public.

[Proofs](Proof.md)
