# Universal isomorphism in two evaluation fibres and in every covering degree

Let $\mathcal M_{n,d}(H)=\overline{\mathcal M}_{0,n}(H,d)$ denote the classical stack of genus-zero stable maps with connected domains, $n$ ordered markings and degree $d$ for the hyperplane bundle. Write $\mathrm{ev}$ for the ordered evaluation morphism. All isomorphisms of fibres below are unpolarized.

**Theorem.** There are a smooth projective hypersurface $H$ over $\mathbb Q$ and disjoint closed embeddings $p,q:B=\mathbb P^1_{\mathbb Q}\to H$ for which the two families

$$
\mathcal L=B\times_{p,H,\mathrm{ev}}\mathcal M_{1,1}(H),
\qquad
\mathcal C=B\times_{(p,q),H^2,\mathrm{ev}}\mathcal M_{2,2}(H)
$$

are represented by isomorphic smooth projective $B$-schemes with geometrically integral fibres. Every conic in this assertion is a reduced union of two distinct lines over a geometric point.

For $b,c\in B(\mathbb Q)$, the relation $\mathcal L_b\cong\mathcal C_c$ is a universal computably enumerable equivalence relation. It is unchanged by base change to any field of characteristic zero, or even any nonzero commutative $\mathbb Q$-algebra. For one fixed $c_0$ the set of $b$ with $\mathcal L_b\cong\mathcal C_{c_0}$ is computably enumerable complete under many-one reductions.

The same $H$ has, for each $d\ge1$ and $n\ge0$, an open and closed substack of $\mathcal M_{n,d}(H)$ characterized geometrically by maps whose image is a line meeting no *distinct* line of $H$. It carries a morphism to $B$. For every fixed $(n,d)$, isomorphism of its fibres over rational parameters gives the same equivalence relation, both for stacks and for coarse moduli spaces. This last assertion concerns the indicated locus of covers, not the whole degree-$d$ space.

## 1. Three geometric inputs

A computably enumerable equivalence relation is universal if every such relation on $\mathbb N$ is the pullback of it by a total computable function. Use a computable bijection between $\mathbb N$ and $B(\mathbb Q)$.

Take $\pi:X\to B$ from [1, Theorem A]. This is a smooth projective morphism with geometrically integral fibres. Isomorphism of the $X_b$ on rational parameters is universal in this sense, is independent of the characteristic-zero field, and has a computably enumerable complete class. The complex fibres are simply connected, of Kodaira dimension zero, mutually diffeomorphic and birational to one fixed product of K3 surfaces. The rational fibres have the same class in $K_0(\mathrm{Var}_{\mathbb Q})$ and isomorphic Chow motives with rational coefficients.

The relative conic realization and bounded-degree comparison of [2, §§7–8] provide the setting for the first two families. We give the simultaneous line and conic calculation below. We use [3, Theorem 1.1] for confinement in all degrees. In its notation a closed scheme in $\mathbb P^a$ is included linearly in $\mathbb P^N$ with $N\ge 5$ and $N-a$ greater than the dimension of the scheme. With genus bound one and any positive slope parameter, the theorem gives a smooth hypersurface containing the scheme and inducing isomorphisms of the classical stable-map stacks in every positive degree and genus zero, with any number of marks. This comparison works on nonreduced test schemes.

## 2. One embedded scheme

Embed $X$ into $B\times\mathbb P^m$ using a relative projective embedding followed by a quadratic Veronese on the second factor. Such an initial embedding exists, for example by using a projective embedding of the total space and taking the graph of $\pi$. In particular no geometric fibre contains a line in these coordinates. Choose bihomogeneous equations $F_i(b,Z)$ cutting out $X$ scheme-theoretically, of positive spatial degrees. One can take sections generating the ideal after a sufficiently positive twist in both factors.

In $B\times\mathbb P^{m+2}$ with spatial coordinates $[x:y:Z_0:\cdots:Z_m]$ put

$$
S=\{xy=0,\quad F_i(b,Z)=0\ \text{for all }i\}.
$$

The vertex sections $p=[1:0:0]$ and $q=[0:1:0]$ are defined on all of $B$. Embed $S$ by $\mathcal O(3,1)$. Separately embed $U=X\times\mathbb P^1$ by $A^{\otimes2}\boxtimes\mathcal O(1)$, with $A$ any very ample bundle on $X$. Place the embeddings in disjoint linear subspaces and apply [3] to $S\amalg U$. This gives the required $H$. In particular the two vertex embeddings into $H$ are disjoint. The separate $U$ is used only for the assertion in all covering degrees.

A connected geometric domain mapping to the disjoint union lands in one summand. The same holds locally on the parameter scheme, since the preimages are open and closed and the domain family is proper. The markings in the first two families force the $S$ summand. A nonconstant projection to $B$ costs at least three in degree, so these projections are constant on every geometric fibre.

We will repeatedly use the following descent fact. For a family of connected nodal genus-zero curves $\rho:C\to T$, the equality $\rho_*\mathcal O_C=\mathcal O_T$ holds universally by cohomology and base change. If a map to a scheme is constant on geometric fibres, then locally on $T$ it lands in one affine chart around the image of the given fibre. Indeed remove the proper image of the inverse image of the complementary closed set. There it factors through $T$ by the stated equality. The factorizations glue by faithful flatness. Thus the projection to $B$ here is the map $T\to B$ specified by the mark, including in nilpotent directions.

## 3. Geometric domains

A degree-one image through $p$ lies in $y=0$ and is the line from $p$ to $[0:0:z]$ for a unique $z\in X_b$. No contracted subtree can carry enough special points with just one marking and one attachment. Indeed a tree of $r$ contracted components with $a$ external nodes and $l$ markings requires $2(r-1)+a+l\ge 3r$.

For a conic through $p$ and $q$, an irreducible image is impossible since $xy=0$ and neither of the two hyperplanes contains both points. Thus there are two degree-one components, one in each hyperplane. Connectedness forces their lines to meet, and their intersection must be a point $[0:0:z]$ with $z\in X_b$. More explicitly, every mark belongs to a positive-degree component or to a contracted tree whose image also lies on such a component. Thus the two lines contain their respective vertices. A maximal contracted tree can meet only one or both of the positive-degree components. With one attachment it needs both marks, which have distinct images. With two attachments it needs a mark at the intersection of the two lines, also impossible. So the source is the nodal union of the two lines themselves, with the ordered marks at the vertices. Each geometric map is an embedding.

## 4. The full functors over the base

For either family on a test scheme $T$ put $L=f^*\mathcal O(0,1)$ on the domain. It has nonnegative multidegree, hence $H^1=0$ on geometric fibres by removing leaves of the tree and evaluating at the attaching node. Consequently $\rho_*L$ commutes with base change and is locally free of rank two or three. We use the same letters for the pullbacks of the spatial coordinates.

On the open set where the direction coordinate $z_j$ is nonzero, bases of $\rho_*L$ are $x,Z_j$ for the line and $x,y,Z_j$ for the conic. Equivalently these opens are defined by invertibility of the indicated basis maps, so the description needs no prior family of directions. They cover by Section 3. Evaluation at the marks gives

$$
Z_i=c_i Z_j,\qquad c_i\in\mathcal O_T,\qquad c_j=1
$$

on this chart. Indeed the coefficients of $x$ and, for conics, $y$ vanish by restriction to the matching marks, at which these coordinates are units in the respective trivializations. For a line we get $y=cZ_j$ as well. Here $xy=0$ implies $c=0$ because $xZ_j$ is fibrewise a nonzero member of the locally free $\rho_*L^2$, hence locally part of a basis.

The displayed basis sections define a morphism to the standard relative line or to the relative plane conic $xy=0$ in coordinates $[x:y:Z_j]$. They have no common zero and give isomorphisms on geometric fibres by Section 3. This is an isomorphism over $T$. Indeed it is proper and quasi-finite, hence finite. On an affine chart of the target with coordinate algebra $D$ over the affine base ring $R$, write $D\to E$ for the finite algebra map. Its cokernel vanishes by fibrewise surjectivity and Nakayama's lemma. For the kernel use flatness of $E$ over $R$ to preserve injectivity of the kernel inclusion after tensoring with residue fields of $R$. The kernel then vanishes by Nakayama as well. For this argument one can first work over locally noetherian bases and descend any finitely presented stable-map family and its chart data to such a base by limits. Equivalently, the finite morphism is of finite presentation since both curves are of finite presentation over $T$ and the target is separated with finitely presented diagonal. Its surjective algebra presentation therefore has finitely generated kernel.

Restricting to the section $x=0$ of the standard line, or $x=y=0$ of the standard conic, with $Z_j=1$, now gives exactly $F_i(b,c)=0$ in $\mathcal O_T$. On overlaps the directions change by ordinary projective rescaling. Conversely a family of directions in $X$ supplies the standard embedded line and nodal conic by $Z_i=c_i Z_j$ on each chart. Homogeneity gives all equations everywhere, and rescaling identifies the charts and the marked sections. Embedded maps have trivial automorphisms. These inverse constructions commute with base change and prove

$$
\mathcal L\simeq X\simeq\mathcal C\quad\text{over }B.
$$

In particular the smoothness here is that of the two pullback families over $B$. It says nothing about smoothness of the ambient evaluation morphisms. All the geometric and decision properties in Section 1 now apply. Extension from fields to nonzero commutative $\mathbb Q$-algebras follows by base change in one direction and passage to a residue field in the other.

## 5. Detecting the separate family of covers

Every geometric line on $H$ lies in $S$ or $U$ by confinement. In $S$ it is vertical over $B$, and lies in one of the two hyperplanes. In that hyperplane projection away from the vertex would send a line avoiding the vertex isomorphically onto a line of $X_b$, which is impossible by the quadratic embedding. Every remaining line joins one vertex to a direction in $X_b$ and meets the line from the other vertex to the same direction. In $U$ the polarization forces a line to be a fibre of $U\to X$. These fibres are pairwise disjoint and disjoint from $S$. This proves the stated intrinsic description using only lines of $H$.

Among maps landing in $U$, the condition that the pullback of $A$ from $X$ has degree zero is open and closed by constancy of degree in flat families of curves. On geometric fibres it is equivalent to the projection to $X$ being constant. By descent as in Section 2 the projection factors uniquely through the parameter scheme. Stability is exactly stability of the map to the remaining $\mathbb P^1$. Thus the open and closed substack is

$$
X\times\overline{\mathcal M}_{0,n}(\mathbb P^1,d)
$$

and its map to $B$ uses $\pi$ on the first factor. The same formula holds for coarse spaces with the second factor replaced by its coarse space $Y$. For example the coarse moduli map commutes with this flat base change. Over fields of characteristic zero the stack has finite linearly reductive stabilizers and this comparison also follows locally by taking invariants.

## 6. Cancellation in all degrees

The coarse space $Y=\overline M_{0,n}(\mathbb P^1,d)$ is geometrically integral and unirational, and has a rational point. Here are details of the properties used. The genus-zero convex-target result of [4, Theorem 2] gives a normal projective coarse space. Every domain can be smoothed with its map, since the obstruction group for lifting the map over deformations of the marked domain is $H^1(C,f^*T_{\mathbb P^1})=0$ by nonnegative multidegrees. Equivalently the stack is smooth over the stack of prestable marked curves at that point. The smooth-domain locus is therefore dense. It is dominated by the open set of pairs of relatively prime degree-$d$ binary forms up to common scaling, together with $n$ distinct points of $\mathbb P^1$. This is geometrically integral and rational. Taking $[s^d:t^d]$ and distinct rational markings gives a rational point.

Suppose $X_b\times Y\simeq X_c\times Y$ over a characteristic-zero field $K$. Let $g:X_b\times Y\to X_c$ be the resulting dominant projection. We show that it factors through $X_b$. We may check constancy along the second factor over an algebraic closure. Put $r=\dim X_c=\dim X_b$. There is a nonzero section of $\omega_{X_c}^{\otimes h}$ for some $h>0$ by Kodaira dimension zero and base change for global sections. Compose $g$ with a dominant rational parametrization of $Y$ to obtain

$$
G:X_b\times\mathbb P^a\dashrightarrow X_c .
$$

The pullback of that section is a nonzero tensor of $h$ copies of the bundle of $r$-forms on the source, since the differential has generic rank $r$ in characteristic zero. It extends across the indeterminacy locus, which has codimension at least two by properness of $X_c$ and smoothness of the source. Every such global tensor is horizontal. In the decomposition of the exterior and tensor powers of the cotangent bundle, a summand involving any positive number of projective-space differentials has no sections by the Euler sequence restricted to the projective-space fibres.

At the generic point the pulled-back tensor is a nonzero scalar times the $h$-fold tensor power of an $r$-form obtained by pulling back a volume form. Its contraction with any vertical vector in the first slot vanishes. Since the differential is onto, this forces the differential to kill all vertical vectors. Thus $G$ is independent of the projective-space variable. In function fields, rational functions of independent variables with all partial derivatives zero in characteristic zero lie in the coefficient field. Dominance of the parametrization yields the same independence for $g$. Restricting $g$ to a rational point of $Y$ gives the factor morphism over $K$, and equality on a dense open extends everywhere by separatedness and reducedness. The inverse isomorphism gives its inverse factor by the same argument.

Consequently product isomorphism is equivalent to $X_b\cong X_c$. Stack isomorphism implies coarse-space isomorphism, and conversely any isomorphism of the $X$-fibres lifts by taking the product with the fixed stack. The residue-field argument applies to base changes of these families as well. This proves the simultaneous assertion for all covering degrees.

## References

1. [Isomorphism of smooth projective varieties is undecidable. A universal equivalence relation in one family over the projective line](https://hexagonmath.org/2612.04003v1), Theorem A.
2. [Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface](https://hexagonmath.org/2612.00619v1), §§7–8.
3. [Stable maps of every degree and entire curves on a smooth hypersurface](https://hexagonmath.org/2612.01836v1), Theorem 1.1.
4. W. Fulton and R. Pandharipande, [Notes on stable maps and quantum cohomology](https://arxiv.org/abs/alg-geom/9608011), Theorem 2.
