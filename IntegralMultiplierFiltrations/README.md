# Universal multiplier filtrations on integral hypersurfaces with sparse singular loci

Let $t\ge1$, $n\ge2t+1$, and prescribe any finite strictly increasing chain of simplicial complexes on $[n]$, starting from the void family. Allow ghost vertices and require every face to have size at most $n-2t-1$. Work over an algebraically closed field of characteristic zero.

**Theorem.** One irreducible polynomial $f$ of individual degrees at most $b$, for some $b\ge3$, realizes exactly the prescribed chain of Stanley–Reisner ideals as $\mathcal J(f^c)$ for $0\le c<2/b$. Its multihomogenization defines an integral hypersurface on $(\mathbf P^1)^n$ whose singular locus has ambient codimension at least $t+1$. In particular $t=2$ gives **normal hypersurfaces**. All jumps can be placed in any prescribed final relative fraction of the interval.

For every fixed $t$, the sharp asymptotic maximum number of jumps in this class is $(1+o(1))2^n$. More explicitly we attain
$$
 2^n-\sum_{j=0}^{2t}\binom nj
$$
against the [universal upper bound](../MultiplierIdealComplex/README.md) of $2^n-1$. Here $b$ is allowed to vary. For $t=1$ this already realizes any finite filtration of simplicial complexes by adding three unused coordinates to the vertex set.

## Construction

Adapt the [deficit construction](../UniversalMultiplierFiltration/README.md). In the chain $\Delta_0,\ldots,\Delta_s$ let $l(T)$ be the entry stage of $[n]\setminus T$, or infinity if absent. Choose rationals
$$
 0<r_1<\cdots<r_s<r_\infty=1/2
$$
sufficiently close to $1/2$ that $n\min r_i>(n-1)/2$ and $(2t+1)\min r_i>t$. Choose a common denominator $b\ge3$. For every nonempty $T$ set $d_T=b r_{l(T)}$ and use the monomials
$$
 g_T=\prod_{i\in T}x_i^{b-d_T}\prod_{i\notin T}x_i^b .
$$
Add all the monomials
$$
 h_W=\prod_{i\notin W} x_i^b,\qquad |W|\le t,
$$
including $W=\varnothing$. Homogenize to common multidegree $(b,\ldots,b)$ and consider the resulting linear system.

## The threshold filtration

At a point let $U$ consist of the zero coordinates. If $U$ is empty, $h_\varnothing$ is a unit. If $1\le |U|\le 2t$, then $d_U=b/2$, so $g_U$ has simple normal crossings with coefficients $b/2$ locally and the base ideal has threshold at least $2/b$. Coordinates at infinity outside $U$ contribute no zeros to these selected sections.

For $|U|\ge 2t+1$ the threshold at this point equals $1/(b-d_U)$. Indeed $g_U$ gives the lower bound. Along the smooth coordinate subspace with coordinates in $U$ zero, every $g_T$ has order at least $|U|(b-d_U)$ since
$$
 |U\cap T|d_T\le |U|d_U .
$$
For $T\supseteq U$ this uses $l(T)\le l(U)$, and otherwise it follows from $(|U|-1)/2<|U|\min r_i$. The added $h_W$ have order at least $(|U|-t)b$ there, sufficient because $|U|d_U>tb$. Blowing up the subspace gives the matching upper bound with discrepancy in log convention equal to $|U|$.

The multiplier schemes below $2/b$ are reduced by the [projection complex theorem](../MultiplierIdealComplex/README.md). The pointwise thresholds therefore identify their ideals exactly. At stage $i$ the time is $1/(b(1-r_i))$, and the support consists of the coordinate subspaces for faces of $\Delta_i$. Restriction to the affine chart gives the claimed Stanley–Reisner ideals. Choosing all $r_i$ sufficiently close to $1/2$ places the jumps as asserted.

## Geometry of the general member

The system has no base points where at most $t$ coordinates vanish, since $h_U$ is nonzero there. The associated rational map is generically finite onto an image of dimension $n$, since on the torus the ratios $h_{\{i\}}/h_\varnothing$ are $x_i^{-b}$.

Resolve the base ideal on a smooth projective variety $Y$. The moving line bundle $L$ is basepoint-free, nef and big by the image dimension. Its general divisor $D$ is smooth and meets every boundary stratum transversally by Bertini. It is connected since $H^1(Y,L^{-1})=0$ by Serre duality and Kawamata–Viehweg vanishing, and $H^0(Y,L^{-1})=0$ by bigness. The restriction sequence thus gives $H^0(D,\mathcal O_D)=k$. Consequently $D$ is integral.

There is no fixed divisor downstairs. Thus the general member is integral, and it is smooth away from the base locus by Bertini, giving the stated singular locus bound. Its restriction to the torus is nonempty since a general member contains no boundary divisor and has positive multidegrees. For $t\ge2$ the hypersurface is regular in codimension one and Cohen–Macaulay, hence normal by Serre's criterion.

In the pullback of that member the moving part $D$ has coefficient one. Since $2/b<1$, it contributes nothing to the floor in the log resolution formula at any of the exponents in question. The entire filtration therefore passes from the base ideal to this one hypersurface.

Finally add the allowed faces one at a time in increasing order of cardinality. The number of these faces is the stated lower bound, proving the asymptotic assertion. $\square$
