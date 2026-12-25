# Deterministic conjugacy of matrix codes with trivial trace hull

Status: written proof, audited once; not peer-reviewed.

## Summary

A matrix code is a subspace $\mathcal C$ of $M_n(\mathbb F_q)$. Two codes are conjugate if $S\mathcal CS^{-1}=\mathcal D$ for some invertible $S$. This is the same as isomorphism of $n\times n\times m$ tensors under the action of $\mathrm{GL}_n\times\mathrm{GL}_m$, with $\mathrm{GL}_n$ acting by conjugation.

Suppose the trace form $\operatorname{tr}(XY)$ is nondegenerate on $\mathcal C$, that is, the hull $\mathcal C\cap\mathcal C^\perp$ is trivial. Then the orthogonal projection onto $\mathcal C$ is conjugation-equivariant. It turns the identity matrix into canonical elements of the code, $Z_1=\pi(I)$ and $Z_2=\pi(Z_1^2)$, and in typical cases these pin down the conjugating matrix up to a scalar.

This gives a deterministic polynomial-time algorithm with three properties:
- it never answers incorrectly, and may only decline;
- whether it declines depends on the first code alone;
- it declines on at most a fixed fraction, below one, of uniformly random codes, for every dimension $m$ with $\min(m,n^2-m)\ge12$ and every $n\ge20$.

## Results

| Result | Statement | Where |
|---|---|---|
| Equivariant projection | $Z_r(S\mathcal CS^{-1})=SZ_r(\mathcal C)S^{-1}$ whenever the hull is trivial | [Canonical trace projections](TraceProjection.md), Lemma T2.1 |
| Correctness | Every answer other than *declined* is correct, for every input pair | Theorem T3.1 |
| Density | For uniform codes, $\Pr[\text{not declined}]\ge\rho(m)-6q^{3-\mu}-O((n+1)q^{3-n^2/2})-2\gamma(q)q^{5-n}/(q-1)$, with $\rho(m)=\Pr[\text{trivial hull}]\ge5/64$ | Theorem T5.1, Proposition T4.6 |
| Explicit constant | At least $1/25$ of first inputs are handled when $n\ge20$ and $\mu\ge12$ | Corollary T5.2 |
| Common centralisers | Two uniform matrices have a non-scalar common centraliser with probability at most $\gamma(q)q^{1-n}/(q-1)$ | Proposition T4.3 |
| Codimension one | The projection always declines there, but conjugacy of lines (and of hyperplanes) is decided in randomised polynomial time in the worst case | §T6, Proposition T6.1 |

## New and known

- **New, to our knowledge:**
  - the trace-projection canonical elements and the resulting deterministic algorithm;
  - the density analysis (Theorem T5.1).
- **Elementary, included for completeness:**
  - the reduction from tensors to codes;
  - the centraliser bound $\dim C(X)\le n^2-2n+2$;
  - the counts in Lemmas T4.4 and T4.5;
  - the line case of Proposition T6.1.
- **Cited:**
  - the Feit–Fine generating function for commuting pairs;
  - the orders of the finite orthogonal groups, including MacWilliams's count for the identity form in even characteristic.
- **Known and not re-proved here:**
  - the exact distribution of the hull dimension of a random subspace of a quadratic space; this follows from the classical subspace counts of orthogonal geometry;
  - its limit law, due to Sendrier for the standard inner product. Only the crude bound $\rho\ge5/64$ is proved and used here.
- **Context:** the problem of an average-case algorithm for matrix-code conjugacy in the shape $n\times n\times m$, working for a $1/\Theta(q)$ fraction of first inputs, was posed by Li, Li, Qiao, Tao and Wang. Their algorithm works with codes whose hull is a line. The present algorithm uses the complementary, more frequent event that the hull is zero. It handles a constant fraction, for every $m$ with $\min(m,n^2-m)\ge12$.

## Open questions

1. Can the threshold $\min(m,n^2-m)\ge12$ be lowered to $2$, for instance by using a third canonical element $\pi(Z_1Z_2)$ and a sharper count of the degenerate cases?
2. Can the bound $\rho\ge5/64$ be improved, uniformly in $n$ and $m$, to the limiting value $\prod_{i\ge1}(1+q^{-i})^{-1}$?
3. Is there an equivariant canonical form when the hull is nonzero but small, for instance by combining the projection onto $\mathcal C^\perp/H$ with the hull itself?

## References

- W. Feit and N. J. Fine, *Pairs of commuting matrices over a finite field*, Duke Math. J. 27 (1960), 91–94.
- P. Kleidman and M. Liebeck, *The Subgroup Structure of the Finite Classical Groups*, London Math. Soc. Lecture Note Ser. 129, Cambridge Univ. Press, 1990.
- T. Li, Y. Li, Y. Qiao, D. Tao and Y. Wang, *On the average-case complexity landscape for Tensor-Isomorphism-complete problems over finite fields*, arXiv:2604.00591.
- F. J. MacWilliams, *Orthogonal matrices over finite fields*, Amer. Math. Monthly 76 (1969), 152–164.
- N. Sendrier, *On the dimension of the hull*, SIAM J. Discrete Math. 10 (1997), 282–293.
