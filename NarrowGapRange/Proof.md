# The cost of a narrow gap interval

Fix $0<a<b$. Let $R_*(a,b)$ be the infimum of dependence ranges over stationary simple point processes on the line which are almost surely unbounded in both directions with every consecutive gap in $(a,b)$. Dependence range $R$ means independence of the restrictions to Borel sets at distance greater than $R$.

**Theorem.** There is an absolute constant $C$ such that

$$
\frac{ab}{2(b-a)}\le a\left\lceil\frac{a}{b-a}\right\rceil
\le R_*(a,b)\le C\frac{ab}{b-a}.
$$

The upper bound also holds with reflection invariance imposed.

**Proof.** Put $k=\lceil a/(b-a)\rceil-1$. Then $kb<(k+1)a$. No two points can be at distance in $(kb,(k+1)a)$, since a sum of at most $k$ successive gaps is at most $kb$ and any longer sum exceeds $(k+1)a$.

Every nonempty open interval has positive probability of being hit. Otherwise countably many translates covering the line would almost surely all be empty. If $R<(k+1)a$, choose a distance strictly between $\max(R,kb)$ and $(k+1)a$. Two sufficiently short open intervals centered that far apart would have independent hit events but could never both be hit. This proves the middle inequality. The first follows from $\lceil x\rceil\ge(1+x)/2$ for $x>0$.

For the upper bound use the [finitely dependent net construction](../FiniteRangeNets/Proof.md) with $m=2ab/(b-a)$. Its gaps $u$ satisfy $m<u\le2m$ and its dependence range is at most $C_1m$ with an absolute $C_1$. Subdivide each gap into as many equal parts as the least integer strictly above $u/b$. This integer is below $u/a$ because $u(1/a-1/b)>2$. The new gaps are in $(a,b)$. This rule is local within $2m$ of the observation set and commutes with translations and reflections. The resulting dependence range is at most $(C_1+4)m$, as required. $\square$
