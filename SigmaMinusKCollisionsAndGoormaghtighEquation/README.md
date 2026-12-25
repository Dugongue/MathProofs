# Collisions of $\sigma_k(n)/n^k$ and a generalised Goormaghtigh equation

Status: written proof, audited once; not peer-reviewed.

## Summary

Z.-W. Sun conjectured (OEIS A001157) that for every $k\ge2$ the fractional parts of $\sigma_k(n)/n^k$ are pairwise distinct. Since $1\le\sigma_k(n)/n^k<2$, this says exactly that $r_k(n)=\sigma_{-k}(n)=\sum_{d\mid n}d^{-k}$ is injective: there are no "$k$-friendly" pairs for $k\ge2$.

We prove the conjecture for several large families of pairs: pairs whose gcd is a unitary divisor of both (so all coprime pairs and all pairs of squarefree numbers), pairs of opposite parity, pairs differing in divisibility by $3$ (or, for $k\ge3$, by $5$ or $7$) when the smaller primes occur equally, and pairs one of which divides the other. We give a solitude criterion that certifies an integer has no partner at all, describe the structure forced on any collision, and reduce the two-prime case to an exponential equation which contains a special case of the open Goormaghtigh conjecture on repunits in two bases. Finally, collisions, if any exist, occur on a set of positive density.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 1.1 | $1\le r_k(n)<2$, so the conjecture is injectivity of $r_k$ | [Proof](Proof.md), §1 |
| Theorem 2.1 | No collision when $\gcd(m,n)$ is unitary in both; in particular for coprime or squarefree pairs | [Proof](Proof.md), §2 |
| Corollary 2.2 | Structure of a reduced collision (common primes, denominators, valuation balance) | [Proof](Proof.md), §2 |
| Theorem 3.1 | If $p^k\nmid\sigma_k(n)$ for every prime $p\mid n$, then $n$ is $k$-solitary | [Proof](Proof.md), §3 |
| Theorem 4.2 | Colliding numbers have equal parity; equal divisibility by $3$ given equal $2$-parts; for $k\ge3$ also by $5$ and $7$ given equal smaller parts (**new for $5,7$**) | [Proof](Proof.md), §4 |
| Lemma 5.1 | $v_2$ and $v_\ell$ of $\sigma_k(q^e)$ for even $k$ | [Proof](Proof.md), §5 |
| Proposition 6.1 | Two-prime collisions are equivalent to $\frac{x^{\alpha+E}-1}{x^E-1}=\frac{y^{\beta+E'}-1}{y^{E'}-1}$ with $x=p^k$, $y=q^k$ | [Proof](Proof.md), §6 |
| Theorem 6.2, Corollary 6.3 | Collisions with $m/n=q^i/p^j$ and their link to Goormaghtigh's equation; Sun's conjecture implies a special case of the Goormaghtigh conjecture | [Proof](Proof.md), §6 |
| Proposition 7.1 | Collisions, if any, occupy a set of positive lower density | [Proof](Proof.md), §7 |

## What is new

The general-$k$ statements above are, to our knowledge, new, though several are short. Known: for $k=1$ the classical theory of friendly and solitary numbers (Greening's criterion); criteria of the same type for generalised abundancy indices [De1]; and, for $k=2$, the gap $(\pi^2/8,5/4)$ in the range of $\sigma_{-2}$ [De2], which is equivalent to the parity statement of Theorem 4.2 for $k=2$. The extension of Theorem 4.2 to the primes $5$ and $7$ for $k\ge3$ is new here.

## Open questions

- The conjecture itself, already in the two-prime case (Proposition 6.1).
- The family $m/n=q/p$, equivalent to $\sigma_k(q^a)\ne\sigma_k(p^b)$ for distinct primes; by Corollary 6.3 a full proof would settle a case of the Goormaghtigh conjecture.
- For which primes $p$ (as a function of $k$) does $R_k(p)<p^{-k}$ hold? Each such prime extends Theorem 4.2.

## References

- [De1] C. Defant, An extension of the abundancy index to certain quadratic rings, arXiv:1506.05416.
- [De2] C. Defant, On the density of ranges of generalized divisor functions, Notes on Number Theory and Discrete Mathematics 21 (2015); arXiv:1506.05432.
- [Go] R. Goormaghtigh, L'Intermédiaire des Mathématiciens 24 (1917), 88.
- [Gr] M. G. Greening, criterion for solitary numbers, Amer. Math. Monthly 84 (1977), problem section.
