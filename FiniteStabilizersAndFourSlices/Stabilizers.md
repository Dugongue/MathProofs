# Exact finite étale stabilizers in three consecutive dimensions

**Theorem.** Let $A$ be a finite étale group scheme of order $a$ over a field $K$. There is a concise absolutely indecomposable three-tensor of format $(n-1,n,n+1)$ with even $n$ whose scheme stabilizers for independent basis changes are

$$
\operatorname{Aut}_{\mathrm{GL}}(T)=\mathbf G_m^2\times A,\qquad
\operatorname{Aut}_{\mathrm{SL}}(T)=A.
$$

For $a\ge2$ one may take $n=2a+4$ over infinite fields, and $n=O(a(1+\log_q a))$ over $\mathbf F_q$. For $a=1$ take $n=14$. No restriction on characteristic or divisibility of $a$ is needed.

## A graph with labels

Work first over a separable closure. Write $H$ for the geometric group with its Galois action. The following graphs have nonzero weights on edges and zero entries elsewhere, including the diagonal. Galois acts on indices by its action on $H$ and fixes auxiliary vertices. The weights transform equivariantly.

**Infinite field.** Give each $s\in H$ a distinct nonzero label $w(s)$. On each Galois orbit choose a primitive element of the fixed field of the point stabilizer in a finite Galois splitting extension. Its conjugates label that orbit. Translations by elements of $K$ avoid the finitely many labels already used. Take classes $L_x,R_y$ indexed by $H$, with all cross edges of weight $w(x^{-1}y)$. Add $b$ adjacent to all of $L$, $c$ adjacent to all of $R$, and the path $c,d,e$. All added edges have weight one.

The support determines the leaf $e$, then $d,c$. Removing $d,e$ leaves a connected complete bipartite graph minus the edge $bc$, so $b$ is the unique missing neighbor of $c$ in the opposite part. Both classes are preserved. Every vertex has a unit edge carried to a unit edge by every support automorphism. Weight preservation now forces the same permutation $h$ on the two classes by the identity label, then $h(xs)=h(x)s$. The group is exactly left translation, acting evenly. The maximum degree satisfies $2\Delta<n-1$. Vertices $L_1,d$ have disjoint neighborhoods of size at least two away from the pair and leave another $L$ vertex unused.

**Finite field.** Choose an odd $t\ge3$ with $q^{t-1}\ge 2a+2$, minimal subject to these conditions. Use an equivariant injection $H\to\overline K^{t-1}$ with coordinates $w_2,\ldots,w_t$. Indeed for $Q=q^{t-1}$, among the $Q^s$ tuples fixed by the $s$-th Frobenius power at most $\sum_{j=1}^{\lfloor s/2\rfloor}Q^j$ have smaller period. Thus at least $a$ points of each required exact period are available, enough to assign whole orbits.

Use $s=2t$ classes indexed by $H$, named $L,R^1$ and $L^i,R^i$ for $2\le i\le t$. Put unit matchings between $L$ and $R^1$, between $L$ and each $L^i$, and between $R^1$ and each $R^i$. Between $L^i_x$ and $R^i_y$ put weight $w_i(x^{-1}y)$, omitting zeros. Each class has its own anchor joined to all its vertices. Attach separate pendant paths to the anchors of lengths $2,4,\ldots,2s$, extending the last by twelve. All anchor and path edges are unit. Then

$$
n=s(a+1)+s(s+1)+12 .
$$

Repeated removal of leaves leaves the classes and anchors since every vertex there has degree at least two within that subgraph. Distinct path lengths fix the anchors, hence the classes. The matchings force a common permutation and the tuple labels force translation. There are an even number of copies. Every vertex has a designated unit edge carried to a unit edge. We have $\Delta\le a+t+1$ and $2\Delta<n-1$. Two vertices at distances two and six on the longest path have the required separated neighborhoods.

**Trivial group.** A tree with a central vertex and branches of lengths one, two and ten, all unit, has all the same required properties. Use the two indicated positions on the long branch.

## A simplex in one mode

Write $C$ for the symmetric adjacency matrix and $v_i$ for the coordinate classes in $V=K_{\rm sep}^n/K_{\rm sep}{\bf1}$. Use a second space with basis $e_i$. Take as third-mode slices

$$
D_i=v_i\otimes e_i,\qquad M=\sum_i w'_i\otimes e_i,\qquad w'_i=\sum_j C_{ji}v_j .
$$

The slices are independent. Indeed each $w'_i$ is independent of $v_i$ because the column has a nonzero entry and an off-diagonal zero. The other supports are full by the $D_i$.

The only rank-one lines in the slice space are the $D_i$. A combination with nonzero $M$ coefficient has two independent columns at the separated pair described above. Modulo the corresponding two $v_i$ the neighborhood vectors remain independent by disjoint supports and an unused coordinate killing the constant relation. For combinations of $D_i$ alone any two nonzero columns are independent.

A preserving pair must therefore act by $\alpha\bar P_\pi$ in the first mode and $e_i\mapsto\beta_i e_{\pi i}$ in the second. Indeed the simplex has just one linear dependence up to scale. The induced action on the quotient by the $D_i$ has a nonzero scalar $\lambda$. Reading the $i$-th column modulo $v_{\pi i}$ and the constant relation gives, for $j\ne i$,

$$
\alpha\beta_i C_{ji}=\lambda C_{\pi j,\pi i}+c_i .
$$

The two lists have a common zero by $2\Delta<n-1$, forcing $c_i=0$. Thus the support is preserved. The designated unit edge at each vertex now gives $\alpha\beta_i=\lambda$. This order of inference is essential. All weights are consequently preserved, all $\beta_i=\beta$, and the third matrix is forced to be $(\alpha\beta)^{-1}(P_\pi\oplus1)$. Conversely these transformations work.

## Scheme structure and descent

Over an algebraic closure take infinitesimal matrices $X,Y$ in the first two factors. In $Xv_i\otimes e_i+v_i\otimes Ye_i$ the $M$ coefficient must vanish. Indeed take a separated tail or distinguished vertex $h\ne i$ among the indicated pair. Its column on the left is a multiple of $v_i$, while $w'_h$ is independent modulo $v_h,v_i$ since it has at least two neighbors and an unused coordinate. Thus $Y$ is diagonal and $X$ preserves each simplex line, giving $X=xI$. The last slice gives $(x+Y_{ii}-z)w'_i\in\langle v_i\rangle$ for one common $z$. Hence $Y$ is scalar. The third infinitesimal matrix is forced by slice independence. Tangent dimension two equals the dimension of the contained scalar torus, so the stabilizer is smooth at the identity and by translation everywhere. The point description therefore gives the full geometric group scheme.

Galois permutes the coordinates in all three spaces and fixes the extra third coordinate. The tensor is invariant for these semilinear actions. Vector-space descent gives a tensor over $K$, and conjugation on translations gives exactly the prescribed Galois action on $H$. All these permutations have determinant one on every mode, including the simplex quotient. On the scalar torus the special-linear equations are $\alpha^{n-1}=\beta^n=(\alpha\beta)^{n+1}=1$. Pairwise coprimality forces both scalars to be one over every test algebra, by Bézout. This proves the stabilizer claims. A nontrivial direct sum would permit a nonscalar connected torus rescaling one summand in two modes reciprocally, contradicting the computed identity component.

## Rational classes

For every field extension $F/K$, rational classes in the respective geometric orbits under both groups identify naturally with $H^1(F,A)$. Indeed the transporter cocycle description identifies them with the kernel of the map from stabilizer cohomology to ambient group cohomology. These smooth groups admit separable descent, and Hilbert 90 and the split determinant sequence make the ambient sets trivial. The split scalar torus contributes nothing. Forgetting determinant constraints gives the identity under these identifications, compatibly with restriction. For global fields the classes locally equivalent to the base object therefore identify with the full locally trivial pointed set of $A$.

This argument builds on the graph realization idea in *The integral graph transporter and realization of finite groups* and the simplex relation in *Exact local genera of simplex tensors and smooth hypersurfaces*. For the descent formalism see J.-P. Serre, *Galois Cohomology*. The present proof uses a weighted graph, a single simplex quotient and three consecutive dimensions.
