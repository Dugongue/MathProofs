# Counting candidate supports

Use the [rank hypothesis](README.md). Fix an index $i$ with $r=r_i>0$. Enumerate only positive-weight neighbors. At most $2(k+1)(k+3)$ neighbors of weight greater than $r/(2k+2)$ occur in any candidate of weight at most $(k+3)r$. Guess them by direct enumeration.

For $1\le d\le r/(2k+2)$ let $m_d$ be the number of available neighbors of weight $d$. We claim

$$
m_d\le r/d+3k+p^{(3k+3)d}.
$$

Choose $t=\lfloor r/d\rfloor-2(k+1)$ of these spaces, unless fewer are available, in which case the claim holds. Quotient the total span by their sum. The ambient dimension left is at most $r-td+k<(2k+3)d+k\le (3k+3)d$.

At most $k$ remaining spaces lose dimension. Otherwise adding $k+1$ of them to the chosen $t$ produces a family of weight at most $r$ with rank deficit at least $k+1$. Among the full-dimensional projections there cannot be $k+1$ disjoint pairs with nontrivial intersection, since adding these $2k+2$ spaces to the chosen ones gives the same contradiction. Delete the endpoints of a maximal matching of intersecting pairs. At most $2k$ spaces are removed, and the rest have disjoint nonzero vector sets. Counting vectors gives the claim.

Put $c=3k+4$. The number of subsets of small neighbors with weight at most $(k+3)r$ is at most

$$
p^{c(k+3)r}\prod_d(1+p^{-cd})^{m_d}.
$$

The logarithm of the product is bounded by $\sum_{d\ge1} ((r/d+3k)p^{-cd}+p^{-d})=O_k(r)$. Thus there are at most $p^{O_k(r)}$ possibilities, polynomial in $n$. Traverse subsets by adding neighbors in increasing index order up to the weight bound. Together with the large neighbors and all choices of $i$, this proves polynomial total size.

## A sound coverage test

Generate these sets, removing duplicates. Retain only supports of size at least three satisfying the positive-edge and weight conditions at every index and the flow dimension bound in [the theorem](README.md). Form the deletion span and list all flows outside it that are nonzero at every internal edge. Test whether the padded flows span the full $Z$ on all indices.

Under the hypotheses the test passes by induction on support size. In general a pass on both inputs suffices. All selection conditions depend only on the spaces, their dimensions and the flow equations, so genuine isomorphisms preserve the lists. The subset gadgets and duality force a lift whenever the lists span. This uses neither binarity nor the rank premise after a successful test.

To keep the procedure polynomial on arbitrary inputs first test the displayed numerical bound on every small-weight bucket. A failure means this criterion is unavailable. Otherwise the same counting estimate applies. An unavailable criterion does not prove nonisomorphism.
