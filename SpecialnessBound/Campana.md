# Potential density forces Campana specialness under a frame inequality

Let $K$ be a finitely generated field of characteristic zero and $X/K$ smooth, projective and geometrically integral. Suppose that over $\overline K$ some rank-one coherent subsheaf
$$
\mathcal F\subseteq\Omega_X^p,\qquad 1\le p\le\dim X,
$$
has Kodaira dimension at least $p$.

**Theorem.** Assume the frame inequality of Section 1. Then $X(L)$ is not Zariski dense for any finite extension $L/K$.

For number fields this gives the full necessity direction of [ProofAtlas 39](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) with specialness in the stated differential sense. We leave open potential density on special varieties. The arithmetic hypothesis is a classical interpretation of an assertion in the GLn source. We do not independently certify its proof.

The argument gives a uniform height bound on ratios of sections, even over varying number fields. The coefficients in the bound depend on the fixed variety and sections, and the exceptional locus is independent of the point field. Over fields of positive transcendence degree a specialization argument with bounded-degree rational functions replaces Northcott's theorem.

For background see [Campana](https://arxiv.org/abs/math/0110051) and [Abramovich, §§2.2–2.4](https://arxiv.org/pdf/math/0701105), especially his toroidal description of points arising from fibrations. For the truncated counting argument on orbifold bases with specified local intersection conditions see [Abramovich and Várilly-Alvarado](https://arxiv.org/abs/1608.05651). Here the local estimates will come directly from regularity of pulled-back tensor differentials. In particular they include primes where a point reduces onto a divisor of the source whose image has codimension greater than one.

## 1. Arithmetic input

Use [framesTower](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AlgebraicPoints/Main.lean) in the following form. Let $Y$ be a smooth projective variety of dimension $q$ over a number field $k$. Fix a transcendence basis $x=(x_1,\ldots,x_q)$ for $k(Y)/k$ and finitely many nonzero rational functions $u$ on $Y$. For any ordered selection of $q$ of these functions put
$$
J=\frac{d\log u_1\wedge\cdots\wedge d\log u_q}{dx_1\wedge\cdots\wedge dx_q}.
$$
For each place $v$ of a finite extension $E/k$ one may make a different selection with $J_v\ne0$. Use absolute logarithmic heights and absorb the local multiplicities in the absolute values, with $|a|_v=(Nv)^{-\operatorname{ord}_v(a)}$ at finite places.

For each $\epsilon>0$ there are a nonzero polynomial $H(x)$ and a constant $B$ such that for every $y\in Y(E)$ with $x(y)$ finite and $H(x(y))\ne0$,
$$
\begin{aligned}
\frac{1}{d}\left(\sum_v\log|J_v(y)|_v-
 \sum_{\substack{v\ {\rm finite}\\\exists i\colon\ |u_{i,v}(y)|_v\ne1}}\log Nv\right)
&\le \epsilon h([1:x(y)])+
 B\left((1+\log d)^B+\log\operatorname{rd}(E)\right),
\end{aligned}
\tag{1}
$$
where $d=[E : \mathbf Q]$ and $\operatorname{rd}$ is root discriminant. We enlarge $H$ by factors as needed to ensure that all functions and all nonzero determinants are defined and nonvanishing.

To check the specialization use [FramesWith](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AlgebraicPoints/FrameStatements.lean), [Tangent and tangentJac](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/Effective/Statement.lean), [frameSum](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/WeakDiscriminant/Statement.lean), [Exceptional](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/Vojta/Effective/Bound.lean) and [threshold](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/AbcConjecture/NumberFields/AllDegrees/Statement.lean).

Each auxiliary function satisfies a fixed polynomial equation over $\mathbf Z[x]$ obtained by clearing its separable minimal equation over $\mathbf Q(x)$. With one equation per function the additional Jacobian is diagonal, invertible generically. Implicit differentiation gives the indicated determinants. Heights of the auxiliary values are $O(1+h([1:x]))$ by the polynomial root height bound off the vanishing of the leading coefficients. Thus we may take the size parameter large enough to achieve $\epsilon$ in (1). The possible exceptional integer polynomials are bounded in degree and coefficient size, hence finite in number. Exceptional proper closed subsets on $Y$ needed for the argument may also be excluded by enlarging $H$, since their images on the domain of $x$ have dimension less than $q$.

## 2. Forms on a base of dimension $p$

After a finite extension we may use the sheaf and sections over $K$ itself. Replace the sheaf by its reflexive hull, an invertible sheaf on smooth $X$ still mapping injectively to $\Omega_X^p$ by extension across codimension two. Take nonzero sections $s_0,\ldots,s_p$ of its $m$th tensor power with
$$
z_i=s_i/s_0,\qquad i=1,\ldots,p
$$
algebraically independent over $K$, possible by the definition of Kodaira dimension. Put $z_0=1$ and $\eta=dz_1\wedge\cdots\wedge dz_p$ over $K$.

We claim that, as regular tensors written at the generic point,
$$
s_i=a_i\eta^{\otimes m},\qquad a_i=z_i a_0,
\qquad a_0\in K(X)^\times\ \text{algebraic over }K(z).
\tag{2}
$$
For a proof take a finite cover adjoining $m$th roots of the sections in a rational trivialization, normalize and resolve to a smooth projective variety. The roots define regular $p$-forms $\alpha_i$ there. In each local trivialization the new coefficient is integral over the original regular functions by its monic equation, so is regular on the normalization. Regular forms on a smooth projective variety in characteristic zero are closed, for instance by complex Hodge theory after embedding the field of definition in $\mathbf C$.

Now $\alpha_i=b_i\alpha_0$ with $b_i^m=z_i$. Closedness gives $dz_i\wedge\alpha_0=0$. Independence of the $dz_i$ forces $\alpha_0=b\eta$. Closedness again gives $db\wedge\eta=0$, hence $b$ is algebraic over $K(z)$ in characteristic zero. Taking tensor powers yields (2), with $a_0=b^m$ in the original function field by comparison of a nonzero coordinate.

## 3. Toroidalization and the missing prime count

Let $k$ be the number field of constants of $K$, choose a transcendence basis $t=(t_1,\ldots,t_r)$ of $K/k$, and set $T=\mathbf P^r_k$. For number fields $r=0$ and $T$ is a point. Use projective models over $k$ of the inclusion
$$
K(z,a_0)\ \subseteq\ K(X).
$$
By resolution and [Abramovich, Denef and Karu, Theorem 1.1](https://arxiv.org/pdf/1010.6171) take a dominant toroidal morphism $f:W\to Y$ of smooth projective varieties with strict normal crossing boundaries. Start with models on which $Y$ maps to $T\times\mathbf P^p$ by $(t,z)$ and $W$ dominates a spread of $X$ over an open of the normalization of $T$ in $K$, by taking graph closures before resolution. Write $\pi:W\to T$ for the resulting morphism. The dimension of $Y$ is $q=r+p$ and $x=(t,z)$ is a transcendence basis.

With $\omega=dt_1\wedge\cdots\wedge dt_r\wedge dz_1\wedge\cdots\wedge dz_p$ the tensors
$$
\theta_i=f^*(a_i\omega^{\otimes m})
$$
are regular on $W$ over a dense open of $T$. Indeed wedge each factor in (2) with the base volume form. This is independent of the lift of relative differentials since the base forms wedge to zero with every additional base differential. The finite extension $K/k(t)$ is generically étale. Spreading regularity and pulling back through modifications proves the assertion.

Consequently there is a nonzero section $A$ of $\mathcal O_T(l)$ for some $l\ge0$ such that $(\pi^*A)\theta_i$ are regular everywhere, with values twisted by $\pi^*\mathcal O_T(l)$. Take a sufficiently high power of an equation vanishing on the images of the finitely many polar divisors. For $r=0$ take $A=1,l=0$.

On each of finitely many open charts of $Y$ choose regular functions $u_1,\ldots,u_q$ whose differentials form a basis, with $u_1,\ldots,u_e$ cutting out the local boundary components. Write
$$
\lambda=d\log u_1\wedge\cdots\wedge d\log u_e
          \wedge du_{e+1}\wedge\cdots\wedge du_q
        =J^0\omega.
$$
The pullback $f^*\lambda$ has no zeros as a logarithmic $q$-form, and has a genuine simple pole as an ordinary form along every source divisor over the boundary in this chart.

Here is the local check. In the completed toric models the pullback on logarithmic differentials is the map of character lattices extended to the local ring. Its matrix has rank $q$ by dominance in characteristic zero. Equivalently, the wedge of the $q$ pulled-back logarithmic differentials has a unit coefficient. Along any source divisor over the boundary some boundary equation pulls back with positive order. Thus the column of the matrix corresponding to that divisor has a nonzero entry, and can be extended to an invertible $q$-column minor. At its generic point, the wedge therefore has a nonzero residue. This works also for divisors over intersections or over smaller centers.

Write $A_0(t)$ for the affine polynomial representing $A$ in the chart $[1:t]$. In this trivialization the sections
$$
b_i=(\pi^*A)\, f^*(a_i/(J^0)^m)
\tag{3}
$$
have coefficient $A_0(t)a_i/(J^0)^m$ pulled back from the base. On the inverse image of the given chart they are regular sections of $\pi^*\mathcal O_T(l)$ and vanish to order at least $m$ on every component of the reduced inverse image of the boundary. Indeed multiplying (3) by $(f^*\lambda)^{\otimes m}$ gives the regular twisted tensor above. The asserted orders follow at every prime divisor by the pole and nonvanishing calculation, and regularity follows from normality.

## 4. A bound independent of the height along the fibres

Apply (1) on $Y$, including among the allowed functions all the chart functions and their translates $1+u_j$ for $j>e$. Enlarge the exceptional polynomial to include $A_0(t)=0$, the failure of the coordinate identities and any needed zero or pole loci on $Y$. The map to $T\times\mathbf P^p$ is dominant of equal dimensions and proper, so the images of these proper closed sets can be discarded in this way.

For $P\in W(E)$ write $y=f(P)$. Assume $x(y)=(t,z)$ is affine and outside this exceptional set. At a place $v$ choose a chart and use $u_j$ for boundary coordinates. For $j>e$ use $u_j$ or $1+u_j$, taking a unit at good finite places. Then
$$
J_v=J^0/\prod_{j>e}u_{j,v}.
$$
At a good finite place where any selected function is a nonunit, the reduction meets the boundary, so (3) contributes at least $m$ powers of the prime. It follows locally that
$$
\max_i \log|A_0(t)a_i(y)|_v
\le m\log|J_v(y)|_v+l\log\|[1:t]\|_v
   -m\,\mathbf 1_{\rm hit}\log Nv+\log C_v.
\tag{4}
$$
The norm is the maximum on the displayed tuple with local multiplicities. The indicator is used only at good finite places. The constants satisfy $\sum_v\log C_v=O(d)$ uniformly in $E$.

For detail, use a finite cover of $W$ refining the inverse images of the charts, the standard charts of $T$, and local equations of source boundary components. On these charts the pullbacks of the boundary equations are products of powers of local equations times units. Include in a fixed list of regular functions the units and their inverses, the local equations, the pulled-back $u_j$, the coefficients of (3) in the local trivialization, and those coefficients divided by the $m$th power of the product of the reduced inverse boundary equations. The latter functions are regular by (3). At each place a chart can be chosen where these finitely many functions are bounded, with bound one at almost every finite place uniformly over extensions. Indeed in a projective embedding of $W$ first choose the affine chart given by a maximal coordinate. Refine by finitely many principal opens with defining functions generating the unit ideal there. A fixed expression of one in that ideal guarantees a denominator bounded away from zero. Represent the regular functions by polynomials divided by powers of that denominator. These bounds have the asserted normalized sum by the height bounds on finitely many coefficients. This proves (4), since the change from a local trivialization of $\mathcal O_T(l)$ to the affine coefficient multiplies by a power of a homogeneous coordinate of $[1:t]$. Only bounded factors from the nonboundary coordinates are needed.

Sum (4) and divide by $d$. The omitted finite places cost $O(1)$ in normalized distinct-prime weight. The left side gives $h([1:z])$ by the product formula and $a_i=z_i a_0$. The subtraction is precisely what is needed for (1). Taking $m\epsilon<1/2$ and using $h([1:t:z])\le h([1:t])+h([1:z])$ gives
$$
h([1:z])\ \ll\ 1+h([1:t])+(1+\log d)^B+\log\operatorname{rd}(E).
\tag{5}
$$
For $r=0$ this proves the number field assertion by Northcott. Indeed on a dense open the original variety and its modification agree. For fixed $E$ only finitely many tuples occur off the excluded locus and each fibre is proper since $p>0$.

## 5. Specialization over finitely generated fields

Suppose $r>0$. It suffices to treat $K$-points after allowing an arbitrary finite enlargement of $K$ at the start. Over an open in $\mathbf A^r_k$ the normalization $S$ in $K$ is finite étale of fixed degree $D$, and we may present it by one integral generator after localization. For $t=b\in k^r$ in this open every fibre point $s$ has residue degree at most $D$ over $k$ and
$$
\log\operatorname{rd}(k(s))\ll 1+h([1:b]).
$$
Indeed a generating value has this height bound from its defining polynomial. For a field of bounded degree generated by such a value over fixed $k$, the discriminant bound follows by clearing a rational integer denominator of logarithm $O(1+h)$ and using the discriminant of the resulting integral power basis over $k$. A denominator can be obtained by taking the norm of the denominator ideal.

A $K$-point in the comparison open of $X$ gives a rational map $S\dashrightarrow W$ over $T$. Write $z_i(P)\in K$ for its functions and assume $H(t,z(P))\ne0$, where $H$ includes all the exclusions in (5). Consider over $k(t)$ the finite list of rational functions consisting of

* all coefficients of the characteristic polynomial of multiplication by each $z_i(P)$ on $K$ over $k(t)$,
* the nonzero norm $N_{K/k(t)}H(t,z(P))$.

For each $b$ as above avoiding the poles of these functions and the zeros of the norm, all $z_i(P)$ are regular over $b$ by integrality and normality, and the specialized $H$ is nonzero everywhere over $b$. The values in the list are given by the same characteristic polynomials and norm on the fibre, by finite flatness.

At every such fibre point $s$ there is a $k(s)$-point of $W$ with parameters $b,z(P)(s)$. To see this even at an indeterminacy, take a smooth curve germ through $s$ over $k(s)$ whose generic point avoids the indeterminacy and use properness of $W$. Such a germ exists by taking a general line in local étale coordinates at the smooth point, avoiding the tangent cone of the excluded locus. The parameter identities extend because they are regular there and the parameter target is separated. Consequently (5) bounds the heights of all these specialized $z_i(P)$ by $O(1+h([1:b]))$. Elementary symmetric functions and the norm now give, for every rational function $R$ in the list,
$$
h(R(b))\le C(1+h([1:b]))
\tag{6}
$$
with $C$ independent of $P$.

The degrees of all these rational functions are uniformly bounded. Write a nonconstant one as a reduced polynomial fraction and restrict to a general affine line over $k$. The maximum of the degrees is preserved since the line can avoid the common zero set of codimension at least two and its direction can avoid leading-form cancellation. It can also avoid containment in the exceptional locus for $P$. On the line a rational function of degree $e$ has height $e h(u)+O(1)$ in the line parameter $u$. Sending $h(u)$ to infinity in (6) gives $e\le C$.

Finally the forbidden specializations $b$ lie in the zero set of some nonzero polynomial of uniformly bounded degree $M$, using the fixed base exclusions and the numerators or denominators just bounded. Choose a fixed Cartesian grid in $k^r$ with more than $2M+2\lceil C\rceil$ values in each coordinate. At every permitted grid point only finitely many lists can occur by (6) and Northcott. Record a blank at each forbidden grid point. Two lists with the same record are identical as rational functions. For each difference clear denominators and multiply the numerator by the two exclusion polynomials. The result vanishes on the entire grid and has degree at most $2M+2\lceil C\rceil$, hence is zero by interpolation.

Thus there are only finitely many lists, hence finitely many possible $z(P)$ since each coordinate solves a monic equation from the list. These fibres and the locus $H(t,z)=0$ are proper by independence of the $z_i$ over $K$. This completes the proof.

## 6. Orbit consequence

Under the same arithmetic input, let $f$ be a morphism of a quasi-projective variety in characteristic zero, $x$ a point and $V$ a closed subvariety. Every geometric irreducible component of the Zariski closure of
$$
\{f^n(x): n\ge0,\ f^n(x)\in V\}
$$
has a Campana-special smooth projective model. Indeed all the data, the components and projective resolutions can be defined over a common finitely generated field. The orbit points are rational over it. In each component they are dense even after discarding the other components and passing to a dense comparison open of a resolution. Apply the theorem. Specialness can be checked after extension of algebraically closed fields, since any violating subsheaf and finitely many witnessing sections descend to finite type data and specialize with the independence of their ratios preserved on a nonempty open.

In particular [ProofAtlas 161](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) follows under this hypothesis whenever every positive-dimensional irreducible subvariety of $V$ having a special smooth projective model is periodic under $f$. For each positive-dimensional component of the displayed closure, the return times to that component contain the full tail in any residue class modulo its period once a first hit occurs. Point components contribute a singleton or eventually periodic visits by determinism. This is a restriction on the possible exceptional subvarieties in the general dynamical Mordell–Lang problem.
