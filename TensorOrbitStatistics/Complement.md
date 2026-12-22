# Complementary formats and reconstruction from orbit counts

Let $W=k^a\otimes k^b$ over $k=\mathbb F_q$, $N=ab$. Write a tensor as $X:k^c\to W$ with change $(g,h,s)X=(g\otimes h)Xs^{-1}$. Inverting or inverse-transposing a mode as a change of convention leaves the determinant-one question unchanged. A uniform array conditioned to have rank $r$ in this flattening gives a uniform $r$-space $L$ in $W$. The rank probability is
$$
 q^{-Nc}{N\brack r}_q\prod_{j=0}^{r-1}(q^c-q^j),
$$
by counting surjections.

## Exact transport of the random laws

Put $P_L=\operatorname{Stab}_{\mathrm{GL}_a\times\mathrm{GL}_b}(L)$. If $r=c$, every member lifts uniquely to the tensor stabilizer. Write its determinants as $(x,y,z)$, where $z$ is the determinant on $L$. Replace the space by $L^\perp\subset W^*$ and use inverse transpose in the first two modes. With $0<c<N$, the complementary full-column tensor has the same stabilizer up to isomorphism, and determinants transform by
$$
 (x,y,z)\longmapsto(x^{-1},y^{-1},z x^{-b}y^{-a}).
$$
Indeed the last map acts on the dual quotient and the ambient determinant is $x^by^a$. This involution preserves the determinant-one kernel and the index of the image. Annihilation is a bijection on subspaces, so the ordinary and special stabilizer sizes and the splitting number have the same joint distribution. For example, full-column $n,n,n^2-n$ has exactly the splitting law of full-column $n,n,n$. Conditioning on the indicated flattening matters. Full support in the other modes is not assumed in this statement.

If $d=c-r>0$, the last map has arbitrary invertible kernel block and arbitrary off-diagonal block from quotient to kernel. Thus the ordinary and special stabilizer orders are respectively
$$
 q^{rd}|\mathrm{GL}_d||P_L|,\qquad
 q^{rd}|\mathrm{SL}_d||P_L\cap(\mathrm{SL}_a\times\mathrm{SL}_b)|.
$$
The splitting number is the index of $\det_{12}P_L$ in $(k^\times)^2$, since the last charge is free. These formulas give the corresponding complementary laws for any $c'>N-r$ at rank $N-r$, after removal of the indicated kernel factors.

## Recovering all rank strata from total counts

Let $A(c),B(c)$ count ordinary and special tensor orbits. Let $O_G(r),O_S(r)$ count Grassmannian orbits of the corresponding first two groups. Let $D(r)$ count orbits of the first two special groups on nonzero decomposable $r$-vectors in $\bigwedge^r W$. Each sequence on subspaces or vectors is symmetric about $N/2$. For vectors, contraction into a chosen ambient volume form identifies decomposable $r$-vectors with complementary decomposable covectors, equivariantly under determinant-one actions.

For $c\ge1$,
$$
 A(c)=\sum_{r\le\min(c,N)}O_G(r),\qquad
 B(c)=\sum_{0\le r<c,\ r\le N}O_S(r)+1_{c\le N}D(c),
$$
with the first sum starting at zero and the last term omitted outside its range. Indeed surjections onto a fixed space differ by a domain change, freely determinant-correctable when deficient. For full rank the wedge of the ordered columns distinguishes precisely the orbits under special domain changes.

Adjoin $A(0)=1$ and the formal value $B(0)=D(0)=q-1$. Ordinary differences immediately recover $O_G(r)$ for $r>0$. For the special counts put $F(c)=B(c)-B(N-c)$. Symmetry cancels the unknown exterior terms, giving
$$
 F(c+1)-F(c)=O_S(c)+O_S(c+1)\qquad(0\le c<N).
$$
Starting from $O_S(0)=1$ recovers every Grassmannian count and then every exterior count. Thus the totals over formats already determine the individual rank counts, despite the extra orientation data at full rank.

## Recovering the distribution of determinant images

Fix a format and put $D=(k^\times)^3$. For $J\le D$ let $G_J$ be its determinant preimage in the ordinary group. On tuples of length $l\ge1$ of arrays lying in a common ordinary orbit, count orbits under independent $G_J$ changes. Each ordinary orbit with stabilizer image $I$ contributes $[D:JI]^l$ by the coset formula. Use the ordinary orbit count for the zeroth moment. The possible indices divide $[D:J]$, so the moments through one less than the number of divisors recover the frequency of every index by Vandermonde inversion over the rationals. The largest index counts exactly the orbits with $I\le J$. Subgroup inversion over $J$ therefore recovers the complete image distribution under uniform orbit sampling. This is a counting identity and makes no efficiency claim.
