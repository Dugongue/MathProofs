# Balanced optimal planes for standard graded cubic algebras

**Theorem.** For any field $k$ and any finite-type affine $k$-scheme $X$ there is a smoothable standard graded Gorenstein algebra $A$ of Hilbert function $(1,2r,2r,1)$ such that the following three schemes contain an open subscheme isomorphic to $X\times S$, where $S$ is a principal open of affine space with a $k$-point.

1. The Hilbert scheme of length $2r+1$ subschemes of $\operatorname{Spec}A$.
2. The scheme of common invariant subspaces of dimension $2r+1$ for multiplication by the degree-one generators of $A$.
3. The scheme of pairs of $(2r+1)$-dimensional vector subspaces $(U,V)$ with $\theta(UVA)=0$, where $\theta$ is the coefficient of a fixed top generator.

In the third formulation both planes have the same dimension and their sum is optimal. The symmetric trilinear tensor $(a,b,c)\mapsto\theta(abc)$ has ordinary and symmetric geometric border ranks $4r+2$. The commuting operators in the second formulation are a simultaneous limit of diagonalizable tuples and every product of four of them is zero.

The proof upgrades the [map chart and ideal correspondence](OptimalTensorPlanes.md) to a balanced problem with a standard grading. Care is needed at infinitesimal families, since constant rank on field-valued points alone does not guarantee a scheme-theoretic correspondence.

## 1. Preparing a balanced ideal chart

By [Arbitrary singularities of maps](SmoothableMapSchemes.md) and [the open chart on quotients](OptimalTensorPlanes.md), take $F=B\otimes E$ of dimension $bn$ with a chart of ideals of dimension $(b-1)n$ isomorphic to $X\times S_0$ as there. Here $b=\dim B\ge2$, $n=\dim E$. The algebra is smoothable and admits a perfect multiplication pairing. Adjoin a direct product of $(b-2)n$ copies of $k$, omitting the step if this number is zero. This gives a smoothable algebra $H$ of dimension $2r$, with $r=(b-1)n$, again with a perfect multiplication pairing.

Restrict to ideals of dimension $r$ with zero projection to the added product. This is an open and closed rank condition because the central idempotents split every ideal. Thus we have the same chart in ideals of half dimension in $H$. If desired shrink the auxiliary chart so that its tautological ideal and quotient are both free with specified bases. In fact no shrinking is needed. On the earlier map chart the kernel of $B\otimes E\to E$ is the graph over a fixed complement to $1\otimes E$, and the quotient is identified with $E$.

## 2. The graded algebra

Take a perfect multiplication functional $\lambda$ on $H$ and form the standard graded algebra
$$
          A=k\oplus H\oplus H^*\oplus ks
$$
with $xy=\lambda(xy\,{-})\in H^*$ for $x,y\in H$ (on the right using multiplication in $H$), and $x\xi=\xi(x)s$. Other positive-degree products of homogeneous basis elements vanish. Section 1 of [A single ideal count in a smoothable standard graded cubic algebra](StandardCubicCount.md) proves directly that this algebra is smoothable and Gorenstein, and that multiplication by the element corresponding to $1_H$ identifies the degree-one and degree-two spaces. Call this identification $P:H\to H^*$.

A proper nonzero ideal over a field contains the socle and lies in the radical. Over nonreduced bases these facts require justification. We obtain them on the open used below by forcing enough independent vectors inside the ideal.

## 3. A chart over arbitrary coefficient rings

Consider a locally direct summand $J\subseteq A$ of rank $2r+1$ that is an ideal. On an open choose $r$ local sections $w_i\in J$ whose degree-one projections $v_i\in H$ have an invertible $r$-minor. We require also that the products used below provide an invertible minor at the points in question. Here is a justification that the scalar components of all sections of $J$ vanish on this open, including nilpotents.

For each $w\in J$ write $w=a+v+\xi+ds$. At a field-valued ideal with those independent projections, multiplying by $1_H$ in degree one gives $r$ further independent vectors in degree two modulo $ks$, and the socle is present by nonzero multiplication. Thus at every such point the selected $r$ sections, their products with $1_H$, and a product of some $w_i$ with a degree-two functional nonzero on $v_i$, form a basis of $J$. The quotient $A/J$ has a basis consisting of the unit, $r$ complementary degree-one vectors and their $r$ degree-two images under $P$.

Multiplication by any degree-two element $\eta$ gives the equation $a\bar\eta=-\eta(v)\bar s$ in $A/J$. To see directly that $\bar s=0$, take a chosen section $w_i$ and a degree-two vector $\eta_0$ with $\eta_0(v_i)=1$. The same equation expresses $\bar s=-a_i\bar\eta_0$. Hence for every degree-two $\eta$,
$$
                 a_i(\bar\eta-\eta(v_i)\bar\eta_0)=0 .
$$
Over the residue field the images of all degree-two vectors span dimension $r$. The subspace annihilating $v_i$ has image of dimension at least $r-1$. If $r\ge2$, choose one such vector with nonzero image, lifting it by subtracting its evaluation times $\eta_0$. The resulting image has a unit coordinate locally, and the equation forces $a_i=0$. Hence $\bar s=0$. The equations for arbitrary $w$ then force $a=0$ using any complementary degree-two vector. The construction has $r\ge2$ by the size of the fixed algebra $B$.

It follows that $ks\subseteq J\subseteq\mathfrak m_A$ after extension of scalars. Modulo the socle $J$ now has a basis of the $r$ sections with projections $v_i$ and the $r$ pure degree-two vectors $Pv_i$. Thus its degree-one projection is a rank $r$ subbundle $U$, and its pure degree-two part is exactly $PU$. Ideal closure is precisely $HU\subseteq U$ using the original multiplication of $H$. All remaining choices are graphs of arbitrary maps
$$
                        U\longrightarrow H^*/PU .
$$
Conversely every such ideal $U$ and graph yield an ideal $J$ after including the socle. These constructions are inverse in families.

On the chart of Section 1 this vector bundle is trivial of rank $r^2$. We have therefore obtained the proposed product with $S=S_0\times\mathbb A^{r^2}$.

## 4. Other formulations

The degree-one elements generate $A$, so stability under the corresponding multiplication operators is precisely the ideal condition. Smoothability specializes simultaneously diagonalizable multiplication tuples, and the grading gives the asserted nilpotence. Finally $\theta(ab)$ is perfect, so at equal half dimensions the planes in the third formulation satisfy $V=U^\perp$. The condition $\theta(UVA)=0$ then says $AU\subseteq U$. The constructions work on subbundles and give the same scheme. The perfect contraction and smoothability give the two matching border rank bounds as in [Optimal tensor planes](OptimalTensorPlanes.md). $\square$
