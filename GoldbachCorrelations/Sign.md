# When a large correlation has the favorable sign

Assume the close real zero hypothesis of [Theorem 2](First.md), with $C$ sufficiently large and $c$ sufficiently small. Suppose $r\mid n$, $n$ even and $X/2<n\le X$. Use the first new parameter row of [Section 5](Arcs.md). Write $R$ for the ordered prime-pair count in $I=[X/8,5X/8]$, and $M$ for the normalization in [the signed sieve](Signed.md).

* If $\chi(-1)=1$, then $R>0.367 M$.
* If $\chi(-1)=-1$, then $R\ll(\eta+o(1))M$ for $\eta=(1-\beta)\log X$.

These are conditional statements. The second conclusion allows both zero and positive counts. The dependence of Goldbach counts on the parity of a possible exceptional character has precedent in [Matomäki and Merikoski](https://arxiv.org/abs/2112.11412). The purpose here is to see how the effect passes through the specific signed sieve.

## Proof

The rare-prime argument in Sections 3–4 of [the first-sum proof](First.md) uses a fixed positive $a$ and the first-side sieve inequality. Both apply at $a=0.092$, $b=1/3$, $\theta=\sigma=0.4999$ by the checks in [Section 5](Arcs.md), increasing $C$ in the rare-prime estimate if necessary. For $h=\chi(-1)$ it bounds the count of rough complements with $\lambda(m)=h$ by $O((\eta+o(1))M)$. When $h=-1$ this includes all prime complements, giving the second conclusion.

For $h=1$ we obtain
$$
-A(n)/2\ge (V-e_{\rm mesh}-O(\eta)-o(1))M
$$
from the last inequality of Section 4 of that proof, before weakening its constant. Apply the **ordinary** upper sieve to $U$, the count of primes paired with the specified triples. In Section 3 of the signed sieve omit the odd-factor restriction, keeping the same level $X^\sigma$ and cutoff $X^{\sigma/2}$. This doubles the main term and removes the signed term, giving $U\le (2J/\sigma+o(1))M$. Substitution into equations (3)–(4) there gives
$$
R\ge (2V-J/\sigma-2e_{\rm mesh}-O(\eta)-o(1))M .
$$
The [rational lower enclosure](Tests.md) gives $V-J/(2\sigma)>0.18399$ (the reported integer in millionths is rounded down). Fix the mesh fine enough and then $c$ small enough to retain $0.367$ for large $X$. This argument requires no estimate for $B$. It gives no bound in the general case of an arbitrary even target without the zero and divisibility assumptions.
