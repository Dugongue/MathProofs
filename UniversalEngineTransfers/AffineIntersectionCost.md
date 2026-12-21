# All affine schemes on one smooth cubic and the exact number of open tests

Let $k$ be infinite and finitely generated over its prime field. Fix an integer $r\ge2$.

**Theorem.** There is a smooth cubic hypersurface $Y/k$ whose full scheme $F$ of largest planes is a finite disjoint union of copies of $\mathbb P^r_k$. Let $f$ be the vector dimension of the common intersection of its largest geometric planes. Use finite simple graphs with two kinds of edges, with no named planes.

| Edge | Condition on the assigned planes | Scheme condition |
|---|---|---|
| Positive | $\dim(U\cap V)=f+1$ | Closed on $F^2$ |
| Negative | $\dim(U\cap V)=f$ | Open on $F^2$ |

Every affine $k$-scheme $X$ of finite type and dimension $d\ge0$ is isomorphic to the entire solution scheme of such a graph. The minimum number of negative edges is exactly
$$
                                   \left\lceil\frac{d}{2r}\right\rceil .
$$
This minimum is attained with negative edges forming a matching and with a connected graph of bounded degree. All positive and negative conditions use just intersections on the **same fixed cubic**, independent of dimension and input equations.

For equations in $n$ affine variables given by arithmetic circuits, a direct translation has linear size in the written circuits and variables, with $\lceil n/(2r)\rceil$ negative edges. This size assertion is separate from the minimum, which uses Noether normalization.

## 1. A general lower bound for open tests

Suppose a conjunction on projective variable spaces of dimension at most $r$ uses arbitrary closed tests and $m$ open binary tests. Let $W$ be the projective scheme cut out by the closed tests. Project $W$ onto the product $P$ of the variable spaces at the endpoints of the open tests, using each endpoint just once. The full solution scheme $X$ is the inverse image of an open $P^\circ$ in that product. The projection $X\to P^\circ$ is proper by base change.

If $X$ is affine, each geometric fiber is both proper and affine, hence zero-dimensional when nonempty. Indeed each regular function is constant on each reduced irreducible component of a proper scheme over an algebraically closed field, so an affine such component is a point. The dimension inequality for fibers now gives
$$
                              \dim X\le\dim P\le 2rm .
$$
This argument also shows that if $d=2rm>0$ at equality, all endpoints must be distinct and have full dimension $r$. It applies to our cubic since the exact positive stratum is closed by [Unlabelled plane graphs](UnlabelledPlaneGraphs.md).

## 2. Each open edge gives two affine charts

Work first with a fixed language on projective spaces of dimension at most $r$, including the line and plane arithmetic of [Finite scheme languages, Section 3](FiniteSchemeLanguages.md). In addition use a closed binary relation on two copies of $\mathbb P^r$ defined by
$$
                                   u_0v_0=0 .
$$
Its open complement forces both points into their affine charts. For each of the $r$ remaining coordinates use a binary cross equation reading $[u_i:u_0]$ into a projective line, and do the same on the other copy. These operations are isomorphisms between the affine chart product with its recorded values and $\mathbb A^{2r}$. Unused slots may be forced to zero.

The arithmetic relations impose addition and multiplication on finite line variables with unique auxiliary values. Fixed finite constants for a generating set of $k$, together with zero and one, give all needed coefficients by arithmetic expressions. Thus a circuit in $n$ affine variables is imposed simply by taking $\lceil n/(2r)\rceil$ disjoint chart pairs and imposing its arithmetic and zero-output equations. For $n=0$ no chart pair is needed. All scalar expressions for the coefficients are counted as part of the written circuit. This proves the direct translation including its scheme structure.

## 3. Reducing to the dimension

Write $X=\operatorname{Spec}A$ and take a [Noether normalization](https://stacks.math.columbia.edu/tag/0CBG)
$$
                             k[t_1,\ldots,t_d]\hookrightarrow A
$$
over which $A$ is finite. This theorem applies to arbitrary nonzero finitely generated algebras, including nonreduced ones. Take $d$ affine slots as above and choose finitely many additional algebra generators $x_j$. Give each $x_j$ just a projective line, without any open test.

For each $x_j$ choose a monic equation over $k[t_1,\ldots,t_d]$ satisfied by that generator. Evaluate its coefficients on the finite parameter slots. Evaluate the monic polynomial by Horner's rule starting with one and require zero output. The multiplication relation used here for inputs $[a:b],[c:d']$ and output $[e:g]$ is $acg=bd'e$, with its exact binary presentation in [Finite scheme languages](FiniteSchemeLanguages.md). It makes multiplication of infinity by one or by infinity uniquely infinite. The addition relation there preserves infinity when the other input is finite. Thus any infinite $x_j$ would produce an infinite final value. Every solution lies on the finite charts, as can be checked on geometric points.

Now impose a finite list of defining equations for $A$ in all these generators and parameters by the same arithmetic. The monic equations were already identities in $A$. On the forced charts the auxiliary values are eliminated by substitution with unit denominators, so the entire solution scheme is precisely $X$. This uses only $\lceil d/(2r)\rceil$ open binary tests. The empty scheme separately has a fixed contradictory closed condition.

## 4. Turning complements into zero excess intersection

Apply the construction of [Unlabelled plane graphs](UnlabelledPlaneGraphs.md) to the fixed language including the closed chart relation of Section 2. There is one modification for an occurrence of its complement. Keep the ordinary path of private argument copies, including all identity tests and all positive type-recognition tests. Between the two designated copies carrying the chart relation replace the positive edge by a negative edge.

The two endpoint types are distinct and have been forced using positive tests alone. On these types intersection dimension is at most $f+1$. The closed locus of dimension $f+1$ is exactly the chart relation scheme. Dimension $f$ is therefore precisely its open complement. All other requirements agree with the earlier construction, including the uniqueness of the auxiliary planes. Each complement uses one negative edge on fresh vertices, giving a matching. The splitting by equality and the connections between the rigid graphs use only positive edges and give the asserted degree and connectedness properties. This completes the proof. $\square$

## 5. Point problems

The direct translation preserves solutions over every extension field and every local algebra, and indeed over all base schemes. It makes the existence of rational points on arbitrary affine systems equivalent for decidability to the signed graph problem on one fixed cubic. For the reverse direction cover the finite product of plane schemes by affine charts. The closed equations are polynomial there, and nonvanishing of a polynomial can be expressed by adjoining its inverse. A finite disjunction of these affine systems suffices. In particular for $k=\mathbb Q$ this equivalence leaves the decidability question open. The dimension formula above concerns exact solution schemes. It makes no lower-bound claim for translations preserving only nonemptiness.
