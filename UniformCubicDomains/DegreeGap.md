# The degree gap for uniform cubic bounds

Let $C$ be a smooth projective connected curve of genus $g\ge1$ in characteristic zero over an algebraically closed field. Write $e=2g+k$ with $k\ge1$. We study the full affine scheme of tuples of sections of $L$ of degree $e$ satisfying a smooth cubic form in $n$ variables, with base points allowed.

## 1. The obstruction at small gaps

For every $g,k$ there is a curve and line bundle as above for which the expected integral complete intersection assertion **requires**
$$
 (n-3)k>2g .
$$
This applies to every smooth cubic for $n\ge9$. In particular the threshold at degree $2g+1$ must grow at least linearly with genus. The linear dependence in [the arbitrary-domain bound](../HigherGenusMaps/ArbitraryDomain.md) has the right order at that degree.

Indeed take a smooth double cover $\pi:C\to\mathbf P^1$ branched at $2g+2$ distinct points, an effective divisor $D$ of degree $k$, and
$$
 L=\pi^*\mathcal O(g)\otimes\mathcal O(D).
$$
Multiplying pulled-back sections by the canonical section of $D$ gives a linear subspace of dimension $g+1$ in the full space of dimension $g+k+1$. On this subspace the equations on tuples are precisely the binary degree-$g$ equations, because pullback and multiplication by the cube of the fixed section are injective. The resulting closed locus has dimension at least
$$
 n(g+1)-(3g+1)
$$
by the number of equations. The expected dimension of the whole scheme is $n(g+k+1)-(5g+3k+1)$, smaller by $2g-(n-3)k$. In case of equality the closed locus is proper, since $L$ is generated and one may multiply a section nonvanishing at a point of $D$ by any nonzero vector on the cone. Thus even equality precludes integrality in expected dimension.

## 2. Products of subspaces

Put $V=H^0(L)$, $W=H^0(L^2)$, and
$$
 M=\max(3,1+g/k).
$$
For arbitrary subspaces $H,J\subset V$ of codimensions $a,b$, respectively, the span of their products satisfies
$$
 \operatorname{codim}_W(HJ)\le M(a+b).
$$

If either subspace vanishes use $2e+1-g\le3(e+1-g)$. Otherwise assume $a\le b$. When $a\ge k/2$, the product has dimension at least $\dim H+\dim J-1$ by taking distinct orders of vanishing at a point and using the elementary sumset bound on the integers. Its codimension is at most $g+a+b$, as required.

Suppose $a< k/2$. Choose a general effective divisor $D$ of degree $g$. The bundle $B=L(-D)$ is general of degree $g+k$, since effective degree-$g$ divisors dominate the Picard variety. Also $H^1(\mathcal O(D))=0$. For **every** effective divisor $E$ of degree $a+1$ we have $H^1(B(-E))=0$. Indeed otherwise $B\simeq K_C(E-F)$ for an effective $F$ of degree $g-k+a-1$. Negative degree is impossible, and otherwise the possible bundles have dimension at most
$$
 (a+1)+(g-k+a-1)=g-k+2a<g.
$$
Thus $B$ is nonspecial and every such $E$ imposes independent conditions.


Inside $H^0(B)$ the subsystem $H\cap H^0(B)$ has codimension at most $a$, dimension at least $k+1-a\ge2$ and base divisor $F_0$ of degree at most $a$ by the preceding independence. Remove that divisor and choose a generating pencil in the resulting system by taking a second section avoiding the finitely many zeros of the first. Multiplying by $V$ fills $H^0(L^2(-D-F_0))$ by the pencil trick since $H^1(\mathcal O(D+F_0))=0$. Replacing $V$ by $J$ loses at most $2b$ dimensions. A section of $J$ nonvanishing on the general $D$ times $H$ fills all restrictions on $D$, since $\dim H\ge g$ and general points impose independent conditions successively on any linear series up to its dimension. Thus the total loss is at most $a+2b$.

We also need a product of subspaces $H\subset V$ and $J'\subset W$ of codimensions $a,b'$. Inside $H^0(L^3)$ its codimension is at most $5(a+b')$. If $H=0$ use $3e+1-g\le5(e+1-g)$. If $\dim H=1$ use $3e+1-g\le5(e-g)$, valid since $e\ge2g+1$. Otherwise the base divisor of $H$ has degree at most $2a$ by Riemann–Roch in the nonspecial case and Clifford in the special case. Remove it and use a generating pencil times $W$, with vanishing of $H^1$ for $L$ twisted by the base divisor. Replacing $W$ by $J'$ loses at most another $2b'$.


## 3. The exact criterion for a uniform bound

For **any** nonempty collection of integer pairs $(g,e)$ with $g\ge1$ and $e>2g$, the following are equivalent.

1. The ratios $g/(e-2g)$ are bounded above.
2. Some fixed variable threshold guarantees integral complete intersections of expected dimension for all smooth curves, all line bundles of the indicated degrees and all smooth cubics in that many or more variables.
3. Such a threshold exists even requiring terminal singularities and normal integral ordinary jet schemes in every order.

Indeed §1 proves necessity. For sufficiency use the [rank and critical locus argument](README.md) with the following constants, taking $M$ in §2 uniformly over the collection. Take an integer
$$
 m\ge20(1+4M)+2,\qquad n\ge m^2+m .
$$

Here are the details of how the bounds change. Use subscripts $N$ for tensoring spaces with the truncated series of length $N$, and write $U=H^0(L^3)$. For $P\subset V_N$ of codimension $a$ take the layers of the order filtration, whose codimensions sum to $a$. In $P^2$ use layers $(i,i)$ for order $2i$ and $(i,i+1)$ for order $2i+1$. Each input layer occurs at most four times with multiplicity. Thus §2 gives loss at most $4Ma$ in $W_N$. Similarly for $P\subset V_N,Q\subset W_N$ each of codimension $r$, using the same pairs gives loss at most $20r$ in $U_N$ since each list uses any one index at most twice.


For $\lambda\in U_N^*$ of pairing rank $r$ the tangent variations preserving rank annihilate the product of the two kernels, so the rank stratum has dimension at most $20r$. Rank zero implies $\lambda=0$. At a general point of a maximal component of the critical locus of $x\mapsto\lambda(x^3)$ its tangent space $H$ satisfies $\lambda(H^3)=0$ by the second derivative argument in [§3 of the rank proof](README.md). Thus the pairing sends $H$ into the annihilator of $H^2$, giving
$$
 r\le (1+4M)\operatorname{codim} H .
$$
In the linear model $\sum_{i=1}^m y_i x_i^2$ the incidence of the $x_i$ with a nonzero annihilating functional of rank $r$ consequently has dimension at most
$$
 m\dim V_N +20r-m\lceil r/(1+4M)\rceil\le m\dim V_N-2 .
$$
This is the required gain two. The linear fibre count, restriction and degeneration of smooth cubics and terminality argument of [the same proof](README.md) apply unchanged. This proves the equivalence. The numerical upper bound here is sufficient, with no claim of optimality.

For diagonal smooth cubics the same conclusion already holds for $n\ge2m$. After scaling the variables, pair the first $2m$ cubes and set the others to zero. In each pair use $(x_i+y_i)^3+(-x_i+y_i)^3$, whose terms of least degree in the $y$ variables give $6y_i x_i^2$. The same degeneration applies. Thus for this class the sufficient and necessary variable bounds have the same order of growth in $1+g/k$.
