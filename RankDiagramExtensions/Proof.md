# Exactly which module diagrams occur under the full homeomorphism groups?

At any fixed cohomological degree at least two, countability and continuity are the only restrictions in the problem below. In particular the group acting on cohomology can be the entire group of automorphisms, a proper closed subgroup, or a group with a prescribed kernel. The spaces are compact metrizable, and cohomology throughout is Čech cohomology.

## 1. Classification

Let $P$ be a nonempty countable poset with finite principal lower sets, $k\ge1$, and $T=P\times\{0,\ldots,k\}$ with the product order. Write $b=2l+1$ with $l$ the least even integer greater than $k$. At $t=(p,j)$ we use the Gram matrices of minimizers in dimension $b+j$ for
$$
\sup_i\left\|\sum_a M_{ia}u_a\right\|_2,\qquad \|u_a\|_2=1,
$$
with one matrix per $p$. Write $Z_t$ for this space with product topology. Use vertical inclusions and horizontal embeddings by column reindexings, with images invariant under every homeomorphism of the target. Require the reindexings to compose literally, preserve identity arrows, work in all levels and preserve exact rank.

Prescribe closed permutation groups $G_t$ on countable discrete sets with the pointwise convergence topology and continuous restriction homomorphisms $\phi_{st}:G_t\to G_s$ for $s\le t$, satisfying identities and composition. These must be the full homeomorphism groups with compact-open topology and the maps given by restriction. At each level prescribe an abelian group $A_t$ with left $G_t$-action by automorphisms. Give homomorphisms $a_{st}:A_t\to A_s$ satisfying identities and composition, and
$$
a_{st}(g x)=\phi_{st}(g)a_{st}(x).
$$

**Theorem.** Fix any $n\ge2$. The module diagram occurs as the groups $\check H^n(Z_t;\mathbb Z)$, with restriction maps and the action $g\cdot x=(g^{-1})^*x$, if and only if each $A_t$ is countable and its action is continuous for the discrete topology on $A_t$.

The following additional conclusions hold simultaneously.

* The countable matrices have unit columns with at most $67$ nonzeros each, at most two nonzeros per row, and entries from a single finite set of nonnegative rationals. The minimum is $1/4$. All spaces are path connected and pairwise nonhomeomorphic. The embeddings are proper for strict comparisons.
* Let $F(A)$ be the free abelian group on the underlying set of $A$ and $R(A)$ the kernel of evaluation $F(A)\to A$. In degrees $j\ge2$ all integral cohomology is given naturally by
$$
\check H^j(Z_t;\mathbb Z)=
\begin{cases}
0 & j<n,\\
\bigwedge^{j-n+1} F(A_t)\ \big/\ \bigwedge^{j-n+1} R(A_t) & j\ge n .
\end{cases}
$$
All products of two classes of degrees at least two vanish.
* For $n\ge3$, simultaneously for every integer $m\ge2$, the connecting maps
$$
\check H^{n-1}(Z_t;\mathbb Z/m)\ \xrightarrow{\ \beta_m\ }\ \check H^n(Z_t;\mathbb Z)
$$
are exactly the inclusions $A_t[m]\hookrightarrow A_t$ of elements annihilated by $m$. Also $\check H^n(Z_t,Z_s;\mathbb Z)$ for $s\le t$ identifies by its map to absolute cohomology with $\ker a_{st}$.

The necessity argument uses only compact metrizability. In the constructive direction, the issue is obtaining strict composition before the passage to geometry. Choosing an individual decomposition of each group would not ensure compatibility with arbitrary morphisms and actions.

## 2. Necessary conditions

For a compact metric space, a sequence of finite open covers of mesh tending to zero is cofinal. Finite nerves have countable integral cohomology, so the direct limit is countable.

For any class represented at a finite cover, choose a finite refinement with each member's closure contained in its assigned older member. All homeomorphisms sufficiently uniformly close to the identity carry each of those closures into the same assigned member. Hence the same map of nerves computes the identity pullback and their pullbacks at that refinement. The stabilizer of the class contains a neighborhood of the identity, proving continuity.

## 3. A compact model without choices of lifts

For a countable abelian group $E$ put
$$
D(E)=\operatorname{Hom}(E,\mathbb R/\mathbb Z)
$$
with the topology of pointwise convergence. This closed subspace of a countable product of circles is compact metrizable. For free $E$ there is a natural ring identification
$$
\check H^*(D(E);\mathbb Z)\cong\bigwedge^* E .
$$
An element of $E$ gives the class of the circle coordinate evaluating at that element. This is additive since circle addition pulls the generator back to the sum of the two generators. In any basis the identification follows from the finite torus formula and passage to finite coordinate sets. Indeed finite covers pulled back from finite subproducts are cofinal by compactness and the product topology, and their nerves are unchanged by pullback since the projections are surjective. The coordinate description proves naturality even for homomorphisms not preserving the chosen bases.

Consider the inclusion $R(A)\to F(A)$ and its dual
$$
u_A:D(F(A))\longrightarrow D(R(A)).
$$
Both groups before dualization are free, by the subgroup theorem for free abelian groups. On integral cohomology the pullback in every degree is injective. Indeed on exterior powers this follows after tensoring with the rationals, since the source is torsion-free.

Let $C(A)$ be the mapping cone of $u_A$. Concretely adjoin $D(F(A))\times[0,1]$ to $D(R(A))$ by the map at zero and collapse the end at one to a point. The compact mapping cone exact sequence in reduced cohomology now gives
$$
\widetilde{\check H}^{\,i+1}(C(A);\mathbb Z)
\cong \bigwedge^i F(A)/\bigwedge^i R(A)
\qquad(i\ge1).
$$
Indeed the pair with $D(R(A))$ has quotient the suspension of $D(F(A))$ and the boundary map is suspension of $u_A^*$ up to the common sign convention. Both tori are connected and $C(A)$ has zero first cohomology. All positive-degree classes lift from the suspension, so their products vanish.

Let $X(A)$ be the $(n-2)$-fold suspension of $C(A)$, using no suspension when $n=2$. A homomorphism $a:A\to B$ sends the basis term $[x]$ to $[a(x)]$, hence maps relations to relations. By precomposition on characters this gives a commuting square of compact spaces in reverse direction. Use the identity on the cone and suspension parameters. These maps
$$
X(a):X(B)\longrightarrow X(A)
$$
preserve identities and composition contravariantly on the nose. They give the prescribed homomorphism on degree $n$ since $F(A)/R(A)=A$ naturally. For a group acting on $A$ use $X(g^{-1})$ as the action of $g$. This is continuous. Each free expression and each relation uses finitely many elements with open stabilizers, so the action on the coordinates of either character group is continuous. The action descends through the compact quotients. For example a converging sequence of group elements and space points can be tested along convergent subsequences of representatives in the compact presentations.

## 4. Full groups and rank

Use $X(A_t)$ with arrows $X(a_{st})$. The equivariance equation holds by composition, including for homomorphisms with kernel. Apply the theorem of *Prescribing the action of every homeomorphism across Gram ranks*. Its input is exactly a compact metrizable diagram with compatible actions of the given closed permutation groups, with finite principal lower sets. It realizes the group restrictions on bare Gram spaces with the numerical and geometric properties asserted above, inducing a natural equivariant ring identification in degrees at least two. Thus the exterior quotient formulas and products transfer unchanged.

When $n\ge3$ the group one degree below $n$ vanishes over the integers. The exact sequence of the coefficient maps $\mathbb Z\xrightarrow{m}\mathbb Z\to\mathbb Z/m$ therefore identifies the indicated connecting map with the inclusion of the kernel of multiplication by $m$. The corresponding assertion for pairs follows from their cohomology sequence in the same way. Both identifications are natural. This proves the theorem. $\square$

## 5. Consequences

For a single countable group $A$ as above take $G=\operatorname{Aut}(A)$ with pointwise convergence. This is a closed permutation group since preserving addition is a closed condition on permutations. Use the same data at two successive levels with identity restrictions. Every cohomology automorphism in degree $n$ is realized by exactly one homeomorphism of the top space, which automatically preserves the lower space. This identification is topological. More generally one may prescribe a closed subgroup in place of the full automorphism group. Even a nonclosed image occurs if it is specified by a continuous action of a closed permutation group. For instance take the countable discrete group of permutations of finite support on $\mathbb N$ acting by basis permutations on the free abelian group on $\mathbb N$. It is a closed permutation group by its own regular action. Its image on the abelian group has in its closure every permutation of the basis.

A second application uses just one matrix. Take any finite chain complex of countable abelian groups
$$
A_k\xrightarrow{d_k} A_{k-1}\longrightarrow\cdots\longrightarrow A_0 .
$$
Use its full group of chain automorphisms, closed on the disjoint union of its terms since preserving the summands, operations and differentials is closed. Use this group at every level with identity restrictions, the given actions on the terms and the differentials on consecutive arrows. All longer comparison maps on degree $n$ are zero. Thus the complex itself, with the full simultaneous action, is the sequence of degree-$n$ restrictions between successive Gram ranks. For $n\ge3$ each cycle group at positive index $j$ equals the relative group for levels $j,j-1$. Its boundary subgroup is the image of the restriction from level $j+1$ under this identification, with zero at the top. This realizes the homology modules as natural subquotients even for complexes with infinite torsion.
