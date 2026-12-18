# Analytic rank of bilinear maps along finite-field extensions

**Status.** Written proofs, not independently audited. The exact point counts were also compared with direct enumeration over F_2, F_4, ..., F_64 by two separately written programs (no mismatch). No search of the literature was made for the order-3 statement; the comparison below is with the one paper named.

**What this is.** 11 proved results and one open question on the analytic rank AR and the geometric rank GR of 3-tensors (bilinear maps) over finite fields. They extend Toru Tanaka, *Oscillation of analytic rank along finite-field extensions and a linear separation from geometric rank*, Hexagon 2612.03043, which shows that for tensors of order at least 4 the analytic rank over F_{q^m} need not converge as m grows (contrary to Theorem 4.3 of Chen and Ye, Discrete Analysis 2025:27), and leaves order 3 open.

For a bilinear map B : F^a x F^b -> F^c with zero set Z = {(x, y) : B(x, y) = 0}: AR over a finite field E is (a + b) - log_|E| #Z(E), and GR is the codimension of Z over the algebraic closure.

## File

| File | Contents | Items |
|---|---|---|
| [AnalyticRankOfBilinearMaps.md](AnalyticRankOfBilinearMaps.md) | the convergence criterion, an oscillating 4 x 4 x 4 tensor with exact counts, a family in format 2k x 2k x 2k, the constant in AR <= C·GR, the cases where convergence always holds, exact analytic rank of all 2 x 2 x n types over F_{2^m}, and small oscillating tensors of every order | 12 |

## Selected results

| Result | Item |
|---|---|
| The analytic rank of a 3-tensor converges along F_{q^m} if and only if the zero set has a top-dimensional geometric component defined over F_q. Otherwise liminf = GR and limsup >= GR + 1. | 2 |
| **Order 3 oscillates.** With K = F_{q^2}, the bilinear map B((λ, γ), (u, v)) = (λv, λu + γv^q) on K^2 x K^2 is a 4 x 4 x 4 tensor over F_q with #Z(F_{q^m}) = 3e^4 - 2e^2 for m odd and 2e^5 + 3e^4 - 6e^3 + 2e^2 for m even (e = q^m). So AR tends to 4 along odd m and to 3 along even m, and GR = 3. The two top components are swapped by Frobenius. | 3 |
| The same map over K = F_{q^k} has GR = 2k - floor(k/2), AR -> 2k along gcd(m, k) = 1 and AR -> GR along k dividing m. | 4 |
| The best constant C_3 in AR_F(T) <= C_3·GR(T) for 3-tensors satisfies 4/3 <= C_3 <= 2 for every q (the lower bound was 1). | 5 |
| If GR <= 2, or if some side has dimension at most 3, the analytic rank converges. So 4 x 4 x 4 and GR = 3 are the smallest possible for oscillation; every matrix pencil converges. | 6, 7 |
| If some top component is a product of linear subspaces, then one such is defined over F_q and AR <= GR over every F_{q^m}, not only in the limit. This covers tensors in which each variable of one slot occurs in a single monomial. | 8 |
| Exact analytic rank over every F_{2^m} of the 11 types of 2 x 2 x n tensors over F_2 classified in [ExactQueryComplexityII](../ExactQueryComplexityII/). One type depends on the parity of m and still converges. | 10 |
| For every order d >= 4, a tensor with all inputs of dimension 4 whose analytic rank oscillates between limits 3 and 4. | 11 |

## Open

The exact value of C_3; whether a rational nonlinear top component forces AR <= GR + o(1) at fixed q; the limit of the family in item 4 along intermediate values of gcd(m, k).
