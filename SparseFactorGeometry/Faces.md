# Two large factors force many terms

For a nonzero polynomial $F$ let $\rho(F)$ be the affine dimension of its exponent support over the rationals, equivalently the dimension of its Newton polytope. Write $s$ for its number of terms, $N=\rho(F)>0$ and $d$ for its largest individual degree. Units in a Laurent ring are immaterial.

**Theorem.** Over a field of characteristic zero or characteristic greater than $d$, every factorization $F=GH$ satisfies

$$
 \min(\rho(G),\rho(H))\le 64s/N. \tag{1}
$$

The same holds over every extension. In particular for $N^2>192s$ there is a unique absolute factor of dimension greater than $64s/N$, it occurs once, and the product of all the other factors has dimension at most $64s/N$. The argument also works in characteristic $p\le d$ if every residue class of support vectors modulo $p$ has size at most $N/8$.

## Summand vertices

Suppose $r=\min(\dim A,\dim B)>64s/N$ where $A,B$ are the Newton polytopes of $G,H$. Their sum $P$ is the Newton polytope of $F$, since maximal-weight face polynomials multiply. We have $s<N^2/64$ and $N>64$. Each vertex $v$ of $P$ uniquely decomposes as $a_v+b_v$ by exposing it. Each summand vertex occurs in this way, by choosing a generic functional in its exposing cone.

On each side mark summand vertices occurring at least $N/8$ times. There are at most $8s/N$ marked values on each side. Let $c$ count vertices for which neither summand value is marked. Then $c>r/3$. To prove this, quotient the common ambient vector space by the span of all marked values on both sides and both summands at the $c$ vertices. The dimension lost is at most $16s/N+2c$. If $c\le r/3$, both projected summands have dimension at least $r-16s/N-2c>r/12>1$. But the projected sum is contained in the convex hull of the union of the two projections, since at every original vertex at least one projected contribution is zero. This is impossible. Pick one nonzero vector from each projected polytope that are not on opposite rays. Some linear functional is positive on both. Its maximum on the sum strictly exceeds its maximum on the union.

## Finding a triangle

An edge whose relative interior contains a support point can be charged to that point. Hence the number of incidences of such edges with vertices is at most $2s$. Among the $c$ vertices above, choose $v$ incident with at most $2s/c<6s/r<3N/32$ such edges. Fewer than $N/4$ neighbors of $v$ keep either one of its two summand values fixed.

Call a ray of the vertex figure good when the corresponding incident edge has just its two endpoints in the support and both summand values change along it. In the small-characteristic variant also exclude edges whose endpoints agree modulo $p$. The latter exclusion costs at most $N/8$ edges. In the other cases it costs nothing. Thus fewer than $15N/32$ vertices of the vertex figure are excluded.

This figure is an $(N-1)$-polytope with at least $N$ vertices and minimum graph degree at least $N-1$. It therefore has more than

$$
 \frac12\cdot\frac{17N}{32}\left(\frac{17N}{32}-1\right)>N^2/64>s
$$

edges between good vertices. These correspond to two-dimensional faces through $v$. If such a face does not consist of a triangle with just its three vertex terms, it contains another support point outside the two incident edges. Distinct such faces cannot share a charged point, since their intersection is a face containing $v$ of dimension at most one. Consequently at least one triangle has exactly its three support terms.

The triangle polynomial is absolutely irreducible up to Laurent units by the [simplex argument](../SparseFactorTests/Threshold.md). Indeed in positive characteristic at least one difference is nonzero modulo $p$, ruling out even a Frobenius power. Both summands contribute a nonpoint face, since both change on an incident edge. The product identity for face polynomials contradicts this irreducibility, proving (1).

## Collecting factors

Put $R=64s/N$. Dimensions are subadditive under products and cannot decrease on adding a factor. When $N>3R$, if all primes had dimension at most $R$, multiplying them in any order until the first dimension above $R$ would give a product of dimension at most $2R$ with complement of dimension greater than $R$, contrary to (1). Once a larger factor exists its entire complement has dimension at most $R$. This also proves uniqueness and multiplicity one. Over a perfect ground field the distinguished absolute prime descends after normalization because its associate class is Galois invariant.

Small characteristic really matters. Over $\mathbb F_p$, take $L=X_1+\cdots+X_n$. Then $L^p-L$ has $2n$ terms and affine dimension $n$, while its distinct linear factors $L-a$ all have dimension at least $n-1$. This example violates (1) for large $n$.
