# Symmetric pairings and their morphisms as cup products across Gram ranks

Let $A,B,C$ be countable abelian groups with $A$ torsion-free. Give any symmetric bilinear map
$$
\mu:A\times A\longrightarrow C .
$$
Regard these as data for integral Čech cohomology from degree two on. The groups in degrees $2,3,4$ are respectively $A,B,C$, higher groups vanish, and $\mu$ is the cup product in bidegree $(2,2)$. A morphism is a triple of homomorphisms $(a,b,c)$ with
$$
c\mu(x,y)=\mu'(ax,ay).
$$

## 1. Realization

Consider a countable matrix with real entries. Put a unit vector $u_a$ on each column in dimension $r$, minimize
$$
\sup_i\left\|\sum_a M_{ia}u_a\right\|_2 ,
$$
and take the space of all Gram matrices of minimizers with the product topology.

**Theorem.** Every datum above occurs on such a space, including arbitrary torsion in $B,C$ and unrestricted values of the squares $\mu(x,x)$. More generally give a finite sequence of data and morphisms
$$
D_k\longrightarrow D_{k-1}\longrightarrow\cdots\longrightarrow D_0
$$
where $D_0$ is arbitrary as above and all other terms are finitely generated. For $k\ge1$ there is one matrix realizing this sequence by restrictions along the Gram inclusions in consecutive dimensions $b_0,\ldots,b_0+k$, with $b_0=2l+1$ for the least even $l>k$. Here $D_i$ occurs in dimension $b_0+i$.

In the countable construction one can simultaneously require any prescribed sequence of continuous restriction homomorphisms between closed permutation groups on countable discrete sets. They are the full homeomorphism groups of the bare spaces, with compact-open topology. They act trivially on cohomology from degree two on. The spaces are path connected, pairwise nonhomeomorphic and the inclusions proper with invariant images.

If the group requirements are dropped, a finite matrix realizing the cohomology sequence exists exactly when all groups are finitely generated. In this case every space may be taken simply connected. In all cases the minimum is $1/4$, the columns have norm one with at most $67$ nonzeros, the row width is at most two, and all entries come from one finite set of nonnegative rationals.

The classical description of cup products on spheres with a four-cell attached uses Hopf maps and Whitehead products, see [Hatcher, Example 4.52 and Section 4.D](https://pi.math.cornell.edu/~hatcher/AT/AT-doublepage.pdf). We need a version allowing arbitrary targets of the pairing, and maps that simultaneously realize the given homomorphisms. The key is to compare attaching maps modulo the relations of $C$, including its torsion relations.

## 2. Quadratic coordinates

Start with finite generation and let $W$ be a wedge of two-spheres with $\widetilde H^2(W;\mathbb Z)=A$, using a basis of this free abelian group. A map $h:S^3\to W$ has a symmetric integer matrix $Q_h$ given by the cup pairing on its mapping cone, evaluating on the oriented four-cell.

The correspondence
$$
\pi_3(W)\ \cong\ \operatorname{Hom}(\operatorname{Sym}^2 A,\mathbb Z),
\qquad [h]\longmapsto Q_h
\tag{1}
$$
is natural. Here $\operatorname{Sym}^2 A$ is the tensor square modulo $x\otimes y-y\otimes x$. We include the verification. For a basis of size $r$, the space $E=(\mathbb{CP}^{\infty})^r$ has two-skeleton $W$ and no three-cells. Both $\pi_3(E)$ and $\pi_4(E)$ vanish by the circle bundle with contractible total space for each factor. Relative Hurewicz and the homotopy sequence give
$$
\pi_3(W)\ \cong\ \pi_4(E,W)\ \cong\ H_4(E,W;\mathbb Z).
$$
The pair is three-connected by relative cellular approximation. The final group identifies with $H_4(E;\mathbb Z)$, dual to the products of degree-two generators including their squares. Filling $h$ in $E$ extends $W\to E$ over its cone, taking the four-cell to its relative Hurewicz class. Evaluating the products gives precisely $Q_h$. This proves (1). A map of wedges acts by precomposing a pairing with the induced homomorphism on degree two in both slots, by the induced map of cones.

## 3. Targets with relations

For a finitely generated group $C$ use a finite free presentation
$$
0\longrightarrow R\xrightarrow{d}F\longrightarrow C\longrightarrow0.
$$
Let $P(C)$ have one two-sphere for each basis element of $R$ and one three-cell for each basis element of $F$, attached with cellular coboundary $d$. Such attaching maps exist since degrees give all maps needed between wedges of two-spheres. This simply connected complex has reduced cohomology only in degree three, where it is $C$. All cones and maps here can be based, using reduced mapping cones.

Call a map $P(C)\to W$ that collapses the two-skeleton a map through the top cells. It factors through the wedge of three-spheres indexed by the basis of $F$. By (1) it has a matrix of pairings with entries in $F$. Its reduction in $C$ can be prescribed arbitrarily by lifting the entries for the unordered pairs of basis vectors of $A$, including repetitions.

We need the following homotopy rule. Two maps through the top cells with the same pairing in $C$ are homotopic. Their lifts differ by the image under $d$ of an $R$-valued pairing since $\operatorname{Sym}^2 A$ is free. By (1) this difference in the list of $\pi_3(W)$ elements is obtained by precomposing a list indexed by the two-cells with the suspension of the attaching map of $P(C)$. Equivalently one can run loops of based maps of the two-skeleton into $W$, constant at the beginning and end, representing this list. On the boundary of each three-cell crossed with the unit interval, with the two specified maps on the end caps, the obstruction in $\pi_3(W)$ is their difference minus the prescribed sum with attaching degrees. Choose the loop orientation accordingly. All obstructions vanish, giving the homotopy by extension over these cylinders.

Take a map $h:P(C)\to W$ through the top cells representing $\mu$. Form its cone and wedge on $P(B)$. Write $K(D)$ for the resulting simply connected finite complex. Its positive-degree cohomology is exactly as prescribed by the cone sequence. To check the products, compare the cone of $h$ to the cone obtained by attaching the four-cells directly to $W$ using the lifted maps from three-spheres. The quotient of $P(C)$ collapsing its two-skeleton induces a map from the first cone to the second, identity on $W$ and inducing $F\to C$ on degree four by the cone sequence. Products on the latter space can be checked one four-cell at a time by restriction and (1). Thus the products on $K(D)$ are $\mu$.

## 4. Realizing morphisms

For any morphism $D\to D'$ of finitely generated data we construct a map $K(D')\to K(D)$. Realize $a:A\to A'$ by a map $w:W'\to W$ using degrees. Realize $c:C\to C'$ by a cellular map $p:P(C')\to P(C)$ as follows.

Lift $c$ to a homomorphism $F\to F'$ by freeness, obtaining also a homomorphism $R\to R'$ compatible with $d,d'$. The corresponding maps in the reverse direction between the wedges of attaching spheres and between the two-skeleta give a square commuting up to homotopy, by the degree description of maps from two-spheres into such wedges. Use that homotopy on a collar of the attaching spheres to obtain a map of cones. It preserves the two-skeleta and gives precisely the chosen homomorphism $F\to F'$ on the cohomology of the collapsed top cells. Do the same for $b:B\to B'$.

The two maps
$$
w h',\quad h p:P(C')\longrightarrow W
$$
go through the top cells, with respective pairings $\mu'(a-,a-)$ and $c\mu$ in $C'$. The first assertion about the pairings follows by naturality in (1), the second by the matrix of degrees on the collapsed top cells. They agree by hypothesis. The homotopy rule therefore supplies a map of cones using a collar again. Wedging with the map for $B$ gives the desired map with the stated effects on all groups. We need only maps for consecutive arrows. No assertion of functorial choices of these homotopies is required.

## 5. Countable groups and closed inclusions

Write $D_0$ as an increasing union of finitely generated subdata. At each step enlarge finite lists of generators in $A_0,B_0,C_0$, including in $C_0$ all the pairings of the chosen generators of $A_0$. This gives subdata by bilinearity. The group in degree two at each stage is free by torsion-freeness. Start large enough to include the image of $D_1$ if given. By Section 4 the inclusions give an inverse sequence of nonempty compact finite complexes. Its inverse limit $X_0$ is nonempty compact metrizable. Continuity of Čech cohomology for inverse sequences of compact spaces gives its cohomology as the direct limit, including the products. This theorem does not require surjective bonding maps.

The morphism from $D_1$ is realized by the projection of $X_0$ to the first stage followed by a map to $K(D_1)$ from Section 4. Continuing gives a finite chain of maps starting with $X_0$. For just one countable datum one can use a repetition of $X_0$ and the identity map instead.

Replace consecutive maps by closed inclusions. Starting with $X_0$, form the mapping cylinder of the map to the next space. For the following step precompose its given map by the preceding cylinder retraction. The cylinder retractions give a map of diagrams inducing cohomology isomorphisms at every term, since their restrictions to the preceding spaces are exactly the prescribed composites. This works for arbitrary compact metric spaces, since the cylinder is a compact metrizable quotient by a closed equivalence relation.

Now use *Prescribing the action of every homeomorphism across Gram ranks* with the given group diagram and the **trivial** actions on the constructed spaces. Its rectangle condition is automatic for a single vertical chain. It gives the countable matrices with the required full symmetry groups, preserving the cohomology and cup products from degree two upward with their restriction maps. Thus the prescribed groups act trivially in these degrees even when their restrictions to earlier spaces are nontrivial homeomorphisms.

## 6. Finite matrices

When all groups are finitely generated use $K(D_i)$ throughout. Replace the finite CW complexes by homotopy equivalent finite simplicial complexes and transport the maps by homotopy equivalences and inverses. For clarity, the chain can be replaced by a finite simplicial filtration without changing the cohomology diagram. At each stage approximate the next map simplicially after subdivision of the source, subdividing earlier subcomplexes with it. For a simplicial map $f:L\to H$ use the complex on disjoint vertex sets obtained by keeping $H$ and including the simplices
$$
\sigma\cup f(\sigma)\qquad(\sigma\in L)
$$
and all their faces. This contains $L$ as a subcomplex. The retraction onto $H$ sending old vertices by $f$ is homotopic to the identity after inclusion by straight segments in the indicated simplices. As before, precompose the following map with this retraction. This preserves simple connectivity and the given restriction maps on cohomology.

Apply the finite filtration case of Theorem 2 of *Orthogonal actions and arbitrary rank filtrations in one two-term matrix*. It gives finite matrices with the same numerical bounds and the entire prescribed filtration by homeomorphisms. Conversely, for any finite real matrix the Gram space of minimizers in a given dimension is compact semialgebraic. Impose diagonal ones, positive semidefiniteness, the rank bound and the row inequalities at the minimum by polynomial tests on the Gram entries. Finite triangulation gives finite generation of the integral cohomology groups. This proves the finite assertion. $\square$

For instance every countable torsion-free abelian group with a symmetric pairing into $\mathbb Q/\mathbb Z$ occurs in degree two with that exact product in degree four. A finite collection of vectors and the subgroup of $\mathbb Q/\mathbb Z$ generated by their pairings also give finitely generated data mapping to this countable datum. The construction realizes that comparison by an actual rank inclusion.
