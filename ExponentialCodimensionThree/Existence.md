# Exponential-algebraic closedness through codimension three

**Theorem.** Let $V\subset\mathbf C^n\times(\mathbf C^\times)^n$ be irreducible, free and rotund. If $2n-\dim V\le3$, then $V$ contains a point $(z,\exp z)$ where $V$ is smooth and transverse to the exponential graph.

In particular the existence assertion of [ProofAtlas 269](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) holds for **every $n\le3$**, since rotundity gives $\dim V\ge n$. This does not decide the unrestricted question. We prove Zariski density of the transverse points in most of the cases and give the precise remaining form where the proof gives existence.

Write $\mathbb T^n=(\mathbf C^\times)^n$. Freedom means that no nonzero integral linear form in $z$ and no nontrivial character of $w$ is constant on $V$. For a rational linear subspace $L\subset\mathbf C^n$, project simultaneously modulo $L$ and its subtorus $\exp L$. Rotundity means that the dimension of this projection is at least $n-\dim L$, for every $L$. Dimensions of images mean dimensions of their Zariski closures. See [Gallinaro](https://arxiv.org/abs/2203.13767) for the formulation.

We use the following two results, with their proofs in the linked notes.

* [Counting exponential points over algebraic curves, Theorem 1](../AdditiveExponentialCurves/Counting.md) gives Zariski density of transverse points on every free variety of dimension $n$ with additive projection of dimension one.
* [Exponential points above a moving hypersurface](../MovingExponentialHypersurfaces/Points.md) gives the same conclusion for a free variety of dimension at least $n$ with additive projection dense in a hypersurface $X$, provided $X+S\ne X$. Here $S$ is the common kernel of all integer rows $a$ for which $w^a$ is algebraic over $\mathbf C(X)$ on $V$.

## 1. A slicing principle

Let $X$ be the closure of the additive projection, $d=\dim X$ and $r=n-(\dim V-d)$. Thus $r$ is the codimension of the generic torus fibre. For any free irreducible $V$, one has $d\ge1$ if $n\ge1$.

**Claim.** If $r\le1$, transverse exponential points are Zariski dense, in every dimension.

For $r=1$ choose a smooth point in any prescribed nonempty Zariski open of $V$ at which the additive projection has rank $d$ and lands in the smooth locus of $X$. Also require that the differentials of all the nonconstant functions in the freedom condition be nonzero there. Each condition holds on a dense open in characteristic zero, and the list is countable. Such a choice is possible by Baire's theorem on a complex coordinate neighborhood. Likewise choose a tangent vector where all these differentials are nonzero and whose image in $T_x X$ is nonzero.

Take $d-1$ affine linear cuts in additive space through $x$ whose linear parts on $T_x X$ have common kernel precisely the line of that image. Their pullbacks cut $V$ smoothly at the chosen point. The irreducible component through it still has the chosen tangent vector and is therefore free. Its dimension is $n$, and the closure of its additive projection is a curve by the rank and transverse cut on $X$. The first cited result gives a transverse point of this section in the prescribed open of the smooth locus of $V$. Surjectivity of
$$
 T_{(z,w)}V\longrightarrow\mathbf C^n,\qquad
 (\dot z,\dot w)\longmapsto \dot z-(\dot w_j/w_j)_j
 \tag{1}
$$
already on the section proves transversality in $V$.

For $r=0$ the variety is $X\times\mathbb T^n$. Use the same slice, giving a free additive curve and the full torus. The exponential graph on that curve is Zariski dense in the product by the independence argument in Section 2 of the counting note. Indeed exponentials of integral linear forms with pairwise nonconstant differences are independent over the function field. Transversality at smooth points follows from the free $\dot w$ variables in (1).

## 2. The two projections

For completeness, if $d=n$ then transverse points are Zariski dense as in the dominant projection method of [Aslanyan, Kirby and Mantova](https://arxiv.org/abs/2105.12679). We give the short local argument ensuring (1). Inside a prescribed smooth open take a transverse algebraic slice at a general point of the projection so that the resulting $n$-dimensional branch projects generically finitely to additive space. This just uses linear equations with independent differentials on the fibre. Over a nonempty Zariski open in additive space we can take a finite étale cover from this slice, by shrinking the target and restricting to the component through the point.

For $z=R\xi$ at a generic imaginary center $\xi$, we can write on a smaller complex polydisc
$$
 \log w=A\log t+U(t,\xi),\qquad R=t^{-h},
$$
where $h$ is a positive integer, $A$ an integer vector and $U$ holomorphic up to $t=0$. This is the parameter root extraction in Section 1 of the moving hypersurface note, using the Newton–Puiseux argument of [the GLn project](https://math.mit.edu/~drew/gln/), revision `2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474`, file `ZilberPink/SiegelEffective/PointCount/NewtonPuiseux.lean`, theorem `newton`. Indeed avoid the leading homogeneous parts' zero sets for the exceptional polynomials, kill the finite monodromy over a punctured scale disc by a power substitution, and use the algebraic root bound and Laurent expansion to write each $w_j$ as a power of $t$ times a holomorphic unit after recentering. Take $2\pi i m/R$, $m\in\mathbf Z^n$, close to the imaginary center. Then
$$
 z=2\pi i m+A\log t+U(t,z/R)
$$
is a contraction on a ball of sufficiently large fixed radius around $2\pi i m+A\log t$ for small positive $t$, with derivative $O(1/R)$. The resulting point satisfies (1).

Here is a second observation about projection. After simultaneous unimodular change on $z$ and the characters of $w$ write
$$
 z=(x,y),\qquad w=(u,v),\qquad
 x\in\mathbf C^k,\quad y\in\mathbf C^s,\quad k+s=n.
$$
Suppose $V$ is invariant under all translations in $v$ alone. Thus $V=Z\times\mathbb T^s$, with $Z$ a variety of $(x,u,y)$. Let $B$ be the closure of its projection to $(x,u)$. If transverse exponential points are dense in $B$, then $V$ has transverse exponential points above a dense subset of $Z$.

Indeed start from any nonempty open of $Z$. Shrink to where the map to $B$ is smooth and both varieties smooth. Its image contains a nonempty open in $B$ by dominance. Choose a transverse point $(x,\exp x)$ there and any lift $y$ in our open. Put $v=\exp y$. Equation (1) is surjective in the first $k$ coordinates by smoothness and transversality downstairs, and then in the last $s$ coordinates by varying $v$ alone.

This gives density even in $V$ if no nonzero integral linear form in $y$ is algebraic over $\mathbf C(B)$ on $Z$. In fact to impose a principal open condition on $V$, write the nonvanishing function as a finite Laurent sum in $v$ over regular functions of $Z$. Shrink the open of $Z$ so that coefficients are nonzero there and the finitely many differences of exponent forms in $y$ have nonzero differentials on the fibres. These are available by the assumption and characteristic zero. In the fibre through the lift take an algebraic curve in a direction on which those differentials are nonzero. The same exponential independence as in Section 1 gives a choice on the curve in the principal open. If the Laurent sum was a single term the condition already held.

## 3. Codimension three

We have
$$
 2n-\dim V=(n-d)+r.
$$
Sections 1 and 2 leave only $d=n-1$, $r=2$. Thus $X$ is a hypersurface. By the second cited result we are done with density unless $X+S=X$.

In this last case choose the coordinates of Section 2 with $S$ the $y$ space. The rows defining $S$ form a saturated lattice, so this uses only a unimodular change. Exactly the characters in the $u$ block are algebraic over $X$. Thus the generic torus fibre has dimension at most $s$, and hence $s\ge n-2$. On the other hand
$$
 X=X_0\times\mathbf C^s
$$
for a hypersurface $X_0$ in $\mathbf C^k$. Additive freedom requires $k\ge2$, since a point in dimension one is not free. We conclude that $k=2$, $s=n-2$, and $X_0$ is a free curve.

Now the generic fibre has dimension exactly $s$. Write $Z$ for the closure after forgetting $v$. It has dimension $\dim X$ by algebraicity of $u$, so $V\subset Z\times\mathbb T^s$ is equality by dimension and irreducibility. The projection closure $B$ in $(x,u)$ is free and has dimension at least two by rotundity for $L=S$. Its additive projection closure is $X_0$, of dimension one. Thus its transverse points are dense by Section 1 in dimension two. The lifting observation of Section 2 completes the proof.

The only form left here without an unrestricted density assertion is therefore the full $\mathbb T^s$ factor over this $Z$, when some nonzero integral linear form in $y$ is algebraic over $B$. Even then one can impose any fixed nonempty Zariski open condition on $(x,u,y)$, and the projected solutions are dense in $Z$.

