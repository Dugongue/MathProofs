# Derangement numbers are almost never perfect powers

Status: written proof, audited once; not peer-reviewed.

## Summary

Z.-W. Sun conjectured (OEIS A000166) that the derangement number $D(n)$ is a perfect power for $n>2$ only when $n=4$, $D(4)=9$. We prove that the set of $n$ for which $D(n)$ is a perfect power has natural density zero. Along the way we show that $D(n)$ is never a square for odd $n$, that $p$-adic valuations of $D(n)$ at "non-exceptional" primes $p\mid n-1$ equal those of $n-1$ (so most $n$ are excluded by a single valuation), and that any square $D(n)$ with $n\ne4$ has a rigid shape: $n\equiv4,6\pmod 8$, $n-1=gs^2$ with $g>1$ squarefree, $g\equiv3,5\pmod8$, composed of exceptional primes (those $p$ dividing $1!+2!+\dots+(p-1)!$), and $11\nmid n-1$.

The density-zero theorem combines a sieve over the residue $n\equiv3$ modulo suitable primes (where $D(n)\equiv\pm2$) for each fixed exponent, with a $p$-adic interpolation of $n\mapsto D(n)$ along $n\equiv1\pmod p$ and Strassmann's theorem to control large exponents.

## Results

| Result | Statement | Where |
|---|---|---|
| Lemma 1.1 | $D(r+m)\equiv(-1)^mD(r)\pmod m$ | [Proof](Proof.md), §1 |
| Theorem 2.1 | $D(n)$ is not a square for odd $n\ge3$ | [Proof](Proof.md), §2 |
| Corollary 2.2 | Odd $n$ with $D(n)=y^k$ need $k$ odd, $k\mid v_2(n-1)$ | [Proof](Proof.md), §2 |
| Theorem 3.2 | $v_p(D(n))=v_p(n-1)$ when $p\mid n-1$ and $p\nmid 1!+\dots+(p-1)!$ | [Proof](Proof.md), §3 |
| Proposition 3.3 | Exact $3$-adic and $11$-adic valuations of $D(n)$ on several residue classes | [Proof](Proof.md), §3 |
| Theorem 4.1 | Structure of square values $D(n)$, $n\ne4$ | [Proof](Proof.md), §4 |
| Theorem 5.1 | For each prime $k$, $\{n: D(n)\text{ is a }k\text{-th power}\}$ has density $0$ | [Proof](Proof.md), §5 |
| Proposition 6.1 | $t\mapsto(-1)^{r+pt}D(r+pt)$ is a power series with $v_p(c_m)\ge m$ | [Proof](Proof.md), §6 |
| Theorem 6.3 | $\{n: D(n)\text{ is a perfect power}\}$ has natural density $0$ | [Proof](Proof.md), §6 |

## What is new

Known: Miska [Mi] studied valuations of derangement numbers, introduced the quotient $A(n)=D(n)/(n-1)$, and treated $D(n)=p^k$, reducing it to his conjecture that $3$ and $11$ are the only exceptional primes. To our knowledge the following are new: Theorem 2.1, the square-structure Theorem 4.1, the extension of the valuation method from prime powers to all perfect powers (Theorem 3.2 and its consequences), and the density-zero Theorems 5.1 and 6.3. Theorem 6.3 does not depend on Miska's conjecture.

## Open questions

- Sun's conjecture itself, already for squares with $g=3$, i.e. $n=3s^2+1$.
- Are $3$ and $11$ the only exceptional primes (Miska's conjecture)? Under it, Theorem 3.2 forces $n-1=3^a11^bm^k$ whenever $D(n)=y^k$.
- A quantitative form of Theorem 6.3, i.e. an explicit upper bound for the number of $n\le x$ with $D(n)$ a perfect power.

## References

- [Mi] P. Miska, Arithmetic properties of the sequence of derangements, J. Number Theory 163 (2016), 114–145; arXiv:1508.01987.
- [St] R. Strassmann, Über den Wertevorrat von Potenzreihen im Gebiet der p-adischen Zahlen, J. Reine Angew. Math. 159 (1928), 13–28.
