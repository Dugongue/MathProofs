# The Hilbert property and simultaneous rank jumps from four branch vertices

## Statement

Let $G$ be a simple 3-edge-connected bipartite cubic graph of girth at least six, with $n$ vertices in each part. The labelled realization space $X$ over $\mathbb Q$ requires distinctness in each sort and incidence exactly on the edges. We use *A graph criterion for dense rational realizations of cubic configurations* and *Independent boundary coordinates for separated thetas*. In particular a theta satisfying the boundary conditions there has three paths of length at least five, is induced, has distinct mutually nonadjacent exterior neighbours at its internal vertices, and leaves a nonempty connected graph on deleting it and those neighbours.

Assume the following.

* $G$ contains an induced subdivision $D$ of $K_4$. Its six paths between branch vertices have length at least five.
* The internal path vertices have distinct exterior neighbours and the set $S$ of these neighbours is independent. The graph $H=G-(D\cup S)$ is connected and nonempty.
* There is a theta as above entirely in $H$, satisfying its boundary conditions in $G$.

A thin subset of the rational points of an integral variety is contained in a finite union of proper closed subsets and rational images of dominant generically finite maps of degree greater than one from integral varieties. The Hilbert property means that the whole set of rational points is not thin.

**Theorem.** Under these assumptions $X$ has the Hilbert property over $\mathbb Q$. On a nonthin set of rational realizations, all six elliptic curves obtained by deleting one path interior from $D$ and varying the resulting theta have rational rank at least five. In fact each has rank strictly greater than its generic rank.

The rank jumps can be imposed simultaneously for any further finite list of elliptic fibrations of $X$ defined over $\mathbb Q$, in each case using smooth projective generic fibres with rational origin and including birational models. All assertions persist on every nonempty Zariski open. They also hold after normalizing a projective frame for the configuration fibrations described here.

**Random configurations.** Combining this result with *Long subdivisions of the complete graph on four vertices in random cubic configurations* and *Many induced thetas in almost every cubic configuration* gives the Hilbert property for asymptotically almost every cubic configuration. For every fixed $0<\gamma<1$ one may impose the rank jumps for all six projections of each of $\lfloor n^\gamma\rfloor$ disjoint subdivisions simultaneously. Each subdivision has a distant theta by the last section of the subdivision argument. This counts specified projections, without asserting inequivalence up to automorphisms. For the finitely many theta fibrations supplied in each such configuration by *Independent boundary coordinates for separated thetas*, one gets simultaneous ranks at least five on a nonthin set. The same holds with every extra collinear point triple and every extra concurrent line triple excluded. Indeed, the cut and disjoint-theta hypotheses for nonemptiness of that open hold with probability tending to one by the graph estimates and the graph criterion.

## Six theta fibrations on one surface family

For an edge $e$ of the unsubdivided $K_4$, remove the internal vertices on its path in $D$, obtaining $T_e$. The remaining two branch vertices have degree three. They are joined directly by one path and via the two former ends of $e$ by the two other paths. This is an induced theta with paths of length at least five.

Its exterior neighbours consist of the elements of $S$ associated to retained paths and the first and last internal vertices on the removed path. These two new neighbours are distinct and nonadjacent by length. Their own outside neighbours lie in the omitted part of $S$. The remaining graph beyond this theta and its neighbours is obtained from $H$ by restoring the omitted part of $S$ and then the middle vertices of the removed path. Each restored exterior neighbour has its two other neighbours in $H$. Each restored path vertex attaches to its own exterior neighbour. Thus the required connectivity and all the boundary conditions hold. The distant theta in $H$ has no edge to $T_e$.

The graph criterion and separated-theta theorem therefore give geometric irreducibility, dominance to the exterior of each $T_e$, and an elliptic generic fibre of rank at least four. Put $W=\mathcal R(G-D)$ for the exterior flag space of $D$. It is smooth, rational and geometrically irreducible by the proper-subgraph argument. For $d$ vertices of $D$ there are $d+2$ internal edges and $d-4$ edges to $S$, so $\dim W=n-2$. The exterior of $T_e$ adds just one path interior to $W$. Its first object can vary in a pencil and all subsequent ones are forced by successive joins and meets. It is a nonempty open in a projective-line bundle over an open of $W$. This proves dominance of $X\to W$.

The boundary coordinates of $S$ vary independently at the generic point of $W$. Here is the application of the proof of *Independent boundary coordinates for separated thetas*. Replace the first theta there by $D$, and use the distant theta in $H$ for the second. The cycle and its independent leaves used in that proof are disjoint from $D$, since the distant theta has no edge to $D$. Their complement is connected and contains $D$. Every component of that complement after further deleting $D$ has an edge to $D$, so the generic restriction to cycle and leaves is still dominant. In the incidence Jacobian with the columns of $S$ removed, any nontrivial dependence still propagates through the connected graph $H$. The argument varying a single leaf excludes that dependence exactly as in the separated-theta theorem. This gives the claimed dominance onto the product of the planes of $S$.

## A complete intersection of four trilinear forms

Over $\mathbb Q(W)$ assign one projective-line coordinate $z_e$ to each of the six paths. It records the first internal label in its pencil, on orienting the path arbitrarily. Every subsequent internal label follows by projectivities. At each end the adjacent internal label therefore defines a line in the plane of that branch vertex, varying projectively in a pencil. If the branch vertex is a line label, its plane is a dual plane. The centre of the pencil is the exterior neighbour of the adjacent internal vertex.

For each of the four branch vertices $v$ the three lines at its ends must concur. The determinant giving that condition is a trilinear form $F_v$ in the three $z_e$ incident to $v$. Where the lines are distinct, their common point recovers the required branch label. Thus the generic legal fibre of $X\to W$ identifies with a nonempty open of

$$
 Y=\{F_v=0\ \text{for the four branch vertices}\}
   \ \subset\ (\mathbb P^1)^6.
$$

**Generality of the equations.** Up to changes of the six projective-line coordinates, the four equations vary densely in the product of their four projective spaces of trilinear forms. We check this over the algebraic closure.

The six path relations vary densely among independent rank-two matrices up to scale. This follows from the dominance onto the neighbour coordinates and the single-path calculation in Lemma 3 of the graph criterion. For fixed centres at the two ends of a path, the matrix determines the projectivity matching the two pencils. Indeed its image line parametrizes the pencil at the second end and its kernel gives the centre at the first end. The induced map from the quotient by that kernel is the desired projectivity. Thus the relative projectivities are general and independent. Allowing changes of the six $z_e$ as well gives general independent identifications of the twelve end pencils with the respective path coordinates. This argument asserts density after allowing coordinate changes, which is sufficient for invariant open conditions such as smoothness.

At a branch vertex the three centres are generically noncollinear by dominance. Put them at the coordinate points. The determinant of three line vectors through these points takes the form

$$
 u_1u_2u_3+v_1v_2v_3
$$

in suitable coordinates $[u_j:v_j]$ on the three pencils. This form has dense orbit under independent changes of the three coordinates. To see this, view a general trilinear form as a pencil of two-by-two matrices. Its determinant has two distinct roots. The corresponding rank-one matrices span the pencil and have independent left factors and independent right factors, since the determinant does not vanish identically. Using them as the two slices and changing the other two bases gives the displayed form. Independence at the twelve ends now proves the generality assertion.

**The surface is K3.** On the product $P=(\mathbb P^1)^6$ let $D_v$ denote the divisor class with degree one on the three factors incident to $v$ and zero elsewhere. Each system is base-point-free. By Bertini, four general equations as above have smooth successive intersections of the expected dimensions wherever nonempty. Nonemptiness here also follows from dominance of the legal fibre and the generality argument. Equivalently, the product of their classes is nonzero, by assigning four distinct edges to four incident vertices in a cyclic order. The complete intersection is a smooth projective surface with trivial canonical bundle, since each edge occurs twice.

For any nonempty proper subset $I$ of the four vertices, the bundle $\mathcal O_P(-\sum_{v\in I}D_v)$ has a factor of degree $-1$ on an edge crossing the cut of $I$. It is acyclic by the product formula for cohomology. The full subset gives degree $-2$ on all six factors, with cohomology only in degree six. Thus the Koszul resolution gives geometric $h^0(\mathcal O_Y)=1$ and $h^1(\mathcal O_Y)=0$. This proves geometric connectedness and the K3 assertion. In particular $Y$ is geometrically integral and the above open identification is birational.

Projection to $z_e$ is the theta fibration for $T_e$ after fixing $W$, since the deleted path interior is precisely the additional exterior coordinate. Its generic fibre on $Y$ is smooth by generic smoothness and is birational to the elliptic curve from the graph criterion, so it is that smooth projective curve. The six projections together give the closed embedding into $P$. In particular **no curve is vertical for all six fibrations**.

## From surfaces to the Hilbert property

Shrink $W$ to a nonempty open and spread out the equations, obtaining a smooth projective family of geometrically integral K3 surfaces over $W$. The K3 computation applies fibrewise. For each coordinate projection, there is a nonempty open of $W\times\mathbb P^1$ over which the curve family is smooth, proper, geometrically integral and of genus one. After shrinking $W$, each such open meets every parameter line over $W$ in a nonempty open. Hence on every remaining surface these are elliptic fibrations in the sense of [Demeio, Theorem 1.2](https://arxiv.org/abs/1808.09808).

For just one of these fibrations take an infinite-order section of the generic elliptic curve, with the origin also supplied by the theta construction. Over a smaller nonempty open of $W\times\mathbb P^1$ they extend to sections of the elliptic scheme and the first seventeen multiples starting at zero are distinct. Shrink $W$ again so that this open meets every parameter line. For every $w\in W(\mathbb Q)$ and every rational parameter in that open over $w$, the specialized point has infinite order by [Mazur's torsion theorem](https://doi.org/10.1007/BF02684339). There are infinitely many such parameters, each yielding a curve with dense rational points. Thus $Y_w(\mathbb Q)$ is Zariski dense on each such K3 surface.

Over $\mathbb C$ a smooth K3 surface is simply connected. Since the locus of curves vertical for every one of the six projections is empty, Demeio's theorem gives the Hilbert property on every $Y_w$ for $w\in W(\mathbb Q)$ on this open. The base is rational, so it has the Hilbert property by Hilbert irreducibility. The [fibration theorem of Bary-Soroker, Fehm and Petersen](https://doi.org/10.5802/aif.2899), Theorem 1.1, gives the Hilbert property on the total space, hence on $X$ by birational invariance.

## Simultaneous rank jumps

We give an explicit thin-exception argument. Let $X\dashrightarrow B$ be any elliptic fibration as in the theorem. Write $K=\mathbb Q(B)$ and $E/K$ for the generic elliptic curve, so $\mathbb Q(X)=K(E)$. The group $E(K)$ is finitely generated by the Mordell–Weil theorem over finitely generated fields. Choose points $P_1,\ldots,P_r$ forming a basis modulo torsion. Over $K(E)$ there is the additional point $P_*$ given by the identity map of $E$.

Take $\ell=17$. The $r+1$ points are independent modulo $\ell$ in $E(K(E))$. Indeed, suppose

$$
 \ell R=aP_*+\sum b_iP_i,\qquad
 0\le a,b_i<\ell.
$$

If $a\ne 0$, then $R$ is a nonconstant rational map $E\to E$, which extends to a morphism. Degree comparison gives $\ell^2\deg R=a^2$, impossible. If $a=0$, the map is constant and defined over $K$ since $E$ is geometrically integral. The basis property now forces every $b_i$ to vanish.

Restrict to a common nonempty open on which the elliptic scheme and the sections are defined after pullback to $X$. For each nonzero coefficient vector above, adjoining a preimage under multiplication by $\ell$ gives a finite étale cover. No component has degree one by the preceding argument. Discard the rational images of these finitely many covers, together with the discarded closed loci. At every remaining rational point the specialized $r+1$ points are independent modulo 17. Rational elliptic curves have no 17-torsion by Mazur's theorem, so their rank is at least $r+1$.

The union of these exceptions over a finite list of fibrations is thin. Its complement is nonthin by the Hilbert property. For each of the six theta fibrations we proved generic rank at least four, giving the stated rank bound.

Finally a frame chart is a product of the normalized space and $\mathrm{PGL}_3$. Thinness downstairs pulls back to thinness of the product by taking products of the defining covers with the group. This gives the Hilbert property downstairs. The pencils and marked divisor classes of the theta constructions transport equivariantly under projectivities. An exterior frame exists generically for these thetas, since the independent exterior neighbours include at least four general point labels. Thus the fibrations descend to normalized charts, with the four independent classes still independent after descent. The same rank argument applies there.

*Status.* Written proof using the two geometric companion results and the cited theorems on K3 surfaces and the Hilbert property.

