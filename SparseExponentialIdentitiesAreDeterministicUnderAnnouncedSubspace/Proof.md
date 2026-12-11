# Proofs

Label: given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 13 (EffectiveSubspace, through Theorem A of LinearHeightUnitEquationsAndTheSubspaceComplexityMap) and 1 (ExtendedRiemannHypothesis, only in the ledger of §4). Theorems 3 and 4(b) are unconditional. Derivations proved here.

## 0. Objects

A *sparse exponential sum* with m terms over s bases is

  F = Σ_{i=1}^m c_i Π_{j=1}^s a_j^{E_{ij}},

with nonzero integers c_i, a_j and integer exponents E_{ij} (negative allowed), all in binary. n is the input length. Evaluating a sparse polynomial f(X_1, …, X_s) = Σ c_i X^{E_i} at an integer point a is the same object. The exact value can have 2^{Θ(n)} digits.

ZT_m: decide F = 0. LEQ_m: given c_i, a_j and *affine* integer forms ℓ_{ij}(k) = ⟨λ_{ij}, k⟩ + κ_{ij} in t parameters, decide whether some k ∈ N^t (or Z^t) satisfies Σ_i c_iΠ_j a_j^{ℓ_{ij}(k)} = 0.

Theorem A (statement 13), over Q: if x ∈ (Z_S^*)^m solves Σ b_ix_i = 0 with no vanishing proper subsum and max h(b_i) ≤ H, then h(x_1 : ⋯ : x_m) ≤ U_m(1)(1 + H + Σ_{p∈S} log p), with log₂ U_m(1) ≤ (32m)^{3m+68}·2^7.

**Coprime base.** From a_1, …, a_s one computes in deterministic polynomial time pairwise coprime integers q_1, …, q_u ≥ 2 with every |a_j| = Π_l q_l^{f_{jl}} (factor refinement, Bach–Driscoll–Shallit, cited by name; elementary: replace two non-coprime numbers x, y by g = gcd(x, y), x/g, y/g and iterate). Then each power product is ±Π_l q_l^{g_l} with g = fE linear in the exponents, and for ρ = ±Π q_l^{g_l}:

  (1/2)Σ_l |g_l| log q_l ≤ h(ρ) = max(Σ_{g_l>0} g_l log q_l, Σ_{g_l<0} |g_l| log q_l) ≤ Σ_l |g_l| log q_l.  (∗)

Put S = {primes dividing some a_j}. Then Σ_{p∈S} log p ≤ Σ_j log|a_j| ≤ n, with no factoring needed.

## 1. Theorem 1 (ZT_m ∈ P for fixed m, given 13)

Put x_i = Π_j a_j^{E_{ij}} ∈ Z_S^*, b_i = c_i (height ≤ n), and Y := U_m(1)(1 + 2n).

*Algorithm.* For each pair i ≠ i', compute the exponent vector g^{(ii')} of x_i/x_{i'} in the coprime base. Join i and i' by an edge iff Σ_l |g_l^{(ii')}| log q_l ≤ 2Y + 1. Evaluate the left side to absolute precision 1/4 with poly(n)-bit logarithms; a misjudged comparison can only occur within 1/2 of the threshold, so every pair with Σ ≤ 2Y is joined and no pair with Σ > 2Y + 2 is joined. For each connected component C, fix i_C ∈ C and compute σ_C := Σ_{i∈C} c_i·(x_i/x_{i_C}) exactly. Accept (F = 0) iff σ_C = 0 for every C.

*Polynomial time.* Along a path of length ≤ m − 1 in C, (∗) gives h(x_i/x_{i_C}) ≤ (m−1)(2Y + 2), and |g_l| ≤ (m−1)(2Y+2)/log 2 for every coordinate. So each ratio is a rational number with O_m(n) digits, and σ_C is computed exactly in polynomial time.

*Correctness.* If every σ_C = 0, then F = Σ_C x_{i_C}σ_C = 0. Conversely, if F = 0, split the terms into minimal vanishing subsums. In a block β, Theorem A gives h(x_i : i ∈ β) ≤ Y, so h(x_i/x_{i'}) ≤ Y and, by (∗), Σ|g_l| log q_l ≤ 2Y for i, i' ∈ β: the block is a clique and lies inside one component. So every component is a union of blocks, each component sum vanishes, and σ_C = 0. ∎

**Remarks.** (i) The running time is poly(n)·U_m(1)^{O(1)}: polynomial while (32m)^{3m+68} = O(log n), that is for m up to about log log n/log log log n. (ii) The same proof works over a fixed number field K with bases and coefficients in K: replace the coprime base by the S-unit log-embedding (Lemma 0.1 of ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers) and use Theorem A over K.

## 2. Theorem 2 (LEQ_m ∈ NP for fixed m, given 13)

*Certificate.* A partition of {1, …, m} into blocks; in each block β a base b_β; for each i ∈ β a sign and a vector γ_i ∈ Z^u with ‖γ_i‖_∞ ≤ 3Y, where Y := U_m(1)(1 + 2n) (the coefficients c_i have height ≤ n, and Σ_{p∈S} log p ≤ n; the affine constants κ_{ij} sit inside the S-units, not in the coefficients); and a parameter vector k.

*Verification.* (1) For each block, ρ_i := ±Π_l q_l^{γ_{il}} (polynomial size) and Σ_{i∈β} c_iρ_i = 0. (2) k satisfies the linear equations f(ℓ_{i·}(k) − ℓ_{b_β ·}(k)) = γ_i for all i ∈ β, and the sign of Π_j a_j^{ℓ_{ij}(k) − ℓ_{b_β j}(k)} equals the certified sign (a linear congruence mod 2 in k). (3) k ∈ N^t if required.

*Small k.* The system in (2)–(3) is a system of linear equations and congruences with polynomial-size coefficients. If it has a solution in N^t (or Z^t), it has one of polynomial bit length (Papadimitriou's small-solution bound for integer programs, or Hermite normal form over Z^t; cited by name). So the certificate is polynomial.

*Soundness.* Under (2), x_i(k) = ρ_i x_{b_β}(k) for i ∈ β, and every block sum is x_{b_β}(k)Σ c_iρ_i = 0.

*Completeness.* For a solution k, split into minimal vanishing subsums. Theorem A with coefficients c_i (height ≤ n) and S-units x_i(k) gives h(x_i(k)/x_{b_β}(k)) ≤ Y, hence |γ_{il}| ≤ 2Y/log 2 ≤ 3Y by (∗). ∎

For fixed (m, s, t): every admissible γ_i lies in the image lattice Λ = f^T Z^s ⊆ Z^u, of rank r ≤ s. Choose r coordinates on which the projection of Λ is injective (a nonzero r × r minor). The γ_i with ‖γ_i‖_∞ ≤ 3Y then number at most (6Y+1)^r, and they are listed by solving a linear system for each point of the projected box. So there are polynomially many certificates, and each linear system in fixed dimension t is solved in polynomial time (H. W. Lenstra's integer programming in fixed dimension, cited by name). Hence LEQ_m ∈ P for fixed (m, s, t). (The coprime base size u itself need not be bounded in terms of s.)

## 3. Theorem 3 (hardness and the gap at m ≤ 3, unconditional)

(a) **LEQ_2 is NP-hard** already for s = 1, a_1 = 2, over N^t. Reduce unbounded subset sum (∃k ∈ N^t: Σ w_jk_j = W, NP-complete, Lueker, cited by name): take c_1 = 1, ℓ_1(k) = Σ_j w_jk_j, c_2 = −1, ℓ_2(k) = W. Then 2^{ℓ_1(k)} = 2^{ℓ_2(k)} iff Σ w_jk_j = W.
(b) **ZT with m in the input is in coRP**, unconditionally. Pick a random prime p from [2, 2^{cn}], reject if p | Πa_j, and evaluate F mod p by repeated squaring (negative exponents through inverses mod p). A nonzero F = A/B in lowest terms has |A| ≤ 2^{2^{O(n)}}, so it has at most 2^{O(n)} prime factors, a negligible fraction of the primes up to 2^{cn} for suitable c.
(c) ZT_2 is in P unconditionally (c_1x_1 = −c_2x_2 is a comparison of exponent vectors in the coprime base, after checking the coefficient ratio). For ZT_3 the same component algorithm works with Baker–Győry bounds for three-term S-unit equations in place of Theorem A (cited by name, not opened); their dependence on |S| is exponential, so this gives polynomial time only for a bounded number of bases.

## 4. Ledger (joint use with statement 1)

Which announced statement removes which randomised step:

| Randomised step | Removed by | How |
|---|---|---|
| Zero test of a sparse exponential sum with a fixed number of terms (Theorem 1); fixed-order Skolem and bounded Skolem (FixedOrderSkolemIsInPolynomialTimeUnderAnnouncedSubspace) | 13 | heights: non-degenerate cancellation forces small ratios |
| Choosing primes or prime ideals in a Chebotarev set of a field of polynomial log-discriminant; least power nonresidues | 1 | effective Chebotarev (AnnouncedERHAndTheRandomisedStepsOfRecentPackages, ledger rule G) |
| Zero test of a general arithmetic circuit (EqSLP, PIT) | neither | the 41 statements contain no hitting-set statement |
| Factoring polynomials over F_p | neither | quasi-polynomial under 1 (Evdokimov), no polynomial bound |

Statement 13's role is new: AnnouncedERHAndTheRandomisedStepsOfRecentPackages listed identity-testing randomness as untouched by any of the 41. The sparse-exponential sub-case is touched, by 13 rather than by 1. The two mechanisms are disjoint. Statement 1 certifies *nonvanishing modulo small primes* (an existence statement about primes). Statement 13 certifies *nonvanishing over Q* (a size statement about cancellation). Neither replaces the other: 13 says nothing about primes, and 1 gives no lower bound for |F|.

## 5. Self-check

- Theorem A is applied to blocks with ≤ m terms, over Q (d = 1), with S the primes of the bases. Only Σ_{p∈S} log p ≤ n is used, never the primes themselves.
- The precision argument in Theorem 1 errs only in the safe direction: true blocks are always joined, and joined pairs have controlled height.
- Theorem 2's NP bound relies on the linearity of Y in n. With m in the input, Y is doubly exponential in m, and only the 2-EXPTIME-type bounds of the LinearHeight package survive.
