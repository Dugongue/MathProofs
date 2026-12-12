# The first rational relation on covers with a prescribed deck group

## Integral equations on trees and a geodesic carrying an infinite computation

For a simply connected finite simplicial complex $Y$, choose homogeneous lifts of a basis of the positive indecomposables of $H^*(Y;\mathbb Q)$. Write $D(Y)$ for the first degree of a relation among them in the free graded-commutative algebra, with value $\infty$ if there is none. The automatic vanishing of an odd square does not count. Dimension bounds below apply to the **source**.

We consider connected regular covers of finite connected complexes. The input includes the deck group $G$ by generators and relators, oriented edge labels describing the cover and a finite subcomplex upstairs with a prescribed map to $Y$. Lifts are specified by words. We assume valid data, allowing subdivisions for simplicial maps. The maps sought upstairs are arbitrary continuous maps. No equivariance is required.

**Theorem A.** The following statements are unconditional.

1. Below $D(Y)$ extension is decidable on every virtually free deck group. The algorithm is uniform in the presentation under this promise, the cover, $Y$ and the source dimension bound.
2. Suppose $D=D(Y)<\infty$. At dimension $D$ and above, extension on any fixed **infinite** finitely presented deck group is $\Sigma^1_1$-complete. For a fixed **finite** group it is $\Sigma^0_1$-complete. In each case the lower bound holds on the universal cover of one fixed finite $D$-complex with fundamental group $G$. A single integer $e\ge0$ varies the marking on one sphere, by taking $e$ times a fixed class. For infinite $G$ every marking extends over every compact piece together with the marking.
3. The same lower bounds for existence hold on universal covers of fixed closed smooth manifolds of dimension **$2D-2$** with fundamental group $G$, including compact extendability for infinite $G$. In particular the dimension is six at a quadratic relation in degree four.

**Theorem B.** For every infinite finitely presented $G$ and every such $Y$ with $D<\infty$ there is one inclusion $B\subset K$ of finite complexes of dimension at most $D$, inducing an isomorphism of fundamental groups identified with $G$. On universal covers consider restriction of classes into $Y$ relative to a common finite marking as in Theorem A,
$$
\rho_e: \mathcal E_K(e)\longrightarrow\mathcal E_B(e).
$$
Use the quotient of the compact-open topology. The following are exact complexities of sets of indices, under computable many-one reductions.

| Property | Complexity |
| --- | --- |
| The large cover admits a map | $\Sigma^1_1$-complete |
| Every map on the smaller cover extends | $\Pi^1_2$-complete |
| Restriction admits a continuous right inverse | $\Sigma^1_1$-complete |
| Restriction admits a Borel right inverse | $\Sigma^1_2$-complete |

Every map on the smaller cover extends to its union with any compact piece of the larger cover. The construction uses neither a computable geodesic nor a solution of the word problem in $G$.

These statements give the exact decision threshold for all virtually free groups. For other groups we make no general claim of decidability below it. Even a finite alphabet can already be an obstruction there, as illustrated by the [Moore-space construction](https://github.com/Dugongue/MathProofs/blob/9685fd7e5f4bf3146dc3b2672ed7d83790c6e4e8/ManinGanzRestrictionAndArithmetic/Torsion.md).

### Inputs and context

The finite-source background is [Manin's extension theorem](https://arxiv.org/abs/2007.10632) and [Ganz, §4](https://hexagonmath.org/pdf/2612.00484v2). We use these results from preceding manuscripts in this series.

* [The cyclic-cover paper, §§1–2 and 5–6](https://github.com/Dugongue/MathProofs/blob/9685fd7e5f4bf3146dc3b2672ed7d83790c6e4e8/ManinGanzRestrictionAndArithmetic/Cutoff.md) computes $D(Y)$ by rational cup products. For $d<D(Y)$ it gives an effective target model for extension in dimension $d$. A map to this model consists of finitely many integral cocycles together with finite simplex labels subject to face tests and compatibility with reductions of the cocycles modulo a common $m>0$. Extension of the image of the marking to the model is equivalent to extension into $Y$, even on infinite CW complexes. This comparison does not use a deck group. The same paper supplies the realization of integral arithmetic at $D$ recalled in §4 below, using [Koymans and Pagano, Theorem 1.2](https://arxiv.org/pdf/2412.01768#page=2).
* [The periodic system, Theorems 1 and 3](https://github.com/Dugongue/MathProofs/blob/9685fd7e5f4bf3146dc3b2672ed7d83790c6e4e8/ManinGanzRestrictionAndArithmetic/Universality.md) supplies a fixed system on consecutive sites of the integer line realizing the effectively closed sets $F_e\subseteq 2^{\mathbb N}\times\mathbb Z^{\mathbb N}$. With pins $p_0=1$ and $E_0=e$, its nonnegative visible outputs are exactly $F_e$, with continuous choices of solutions. Every finite window is feasible with arbitrary prescribed visible streams. The four index questions for nonemptiness and for projection to $2^{\mathbb N}$ have the complexities in Theorem B.

On the symbolic side, [Bitar](https://arxiv.org/abs/2312.08911) treats the seeded domino problem and finite-index passage for finite alphabets. Our positive argument needs **unbounded integer** labels. On the negative side [Seward](https://arxiv.org/abs/1104.1231) and [Jeandel](https://arxiv.org/abs/1508.06419) develop the use of translation-like actions and symbolic simulations. Here one path suffices. The extra requirements are that it read at prescribed metric radii and that an adversarial input can force its center. Those features allow both directions of transfer for sections.

## 1. The integral subgroup at a vertex

Let $F$ be a finite-rank free group with free generating set $S$. On its Cayley tree give every vertex a state in a lattice $L\cong\mathbb Z^s$. For $a\in S$ fix a subgroup $E_a\le L\oplus L$ by finitely many generators. A configuration satisfies
$$
(x_g,x_{ga})\in E_a\qquad(g\in F,\ a\in S).
$$
Write $E_{a^{-1}}$ for the reversed relation. Call a subgroup $H\le L$ admissible if for every direction $a\in S^{\pm1}$,
$$
\operatorname{pr}_1\big(E_a\cap (H\oplus H)\big)=H.                 \tag{1}
$$
The same terminology applies to subspaces over $\mathbb Q$ and submodules over $\mathbb Z_p$, after scalar extension of the relations.

**Lemma 1.** The set of states attained at the identity is the largest admissible subgroup of $L$. A basis of this subgroup can be found effectively.

**Proof.** The attained states form a subgroup by linearity and satisfy (1) by translation. Conversely, a root state in any admissible subgroup extends recursively, choosing a successor in that subgroup for each child. There are no further edges to check. In any of the three coefficient settings sums of admissible modules are admissible, by adding witnesses.

The difficulty is termination. Even for $y=2x$ on the line, successive requirements of predecessors produce the infinite chain $2^j\mathbb Z$. We first find an ambient **rational** subspace in which there exists a full-rank admissible lattice.

Start with $V=L_{\mathbb Q}$. Maintain that every admissible integral subgroup lies in $V$. Intersect $V$ with the first projections of the rational relations restricted to $V\oplus V$, simultaneously for all directions. Repeat until the dimension stops dropping. Then $V$ satisfies (1) over $\mathbb Q$. Put
$$
M=L\cap V,\qquad R_a=E_a\cap(M\oplus M).
$$
Each first projection of $R_a$ has finite index in $M$, by clearing denominators. All lattice intersections and indices here are integer linear algebra. Outside the finite set of primes dividing these indices, $M_p=M\otimes\mathbb Z_p$ itself is admissible for $(R_a)_p$.

At an exceptional prime find the maximum rank $r_p$ of an admissible $\mathbb Z_p$-submodule of $M_p$. This is an elementary question over the valued field $\mathbb Q_p$. In a basis of $M$ ask for a matrix $U$ with $r$ independent integral columns. For each direction $a$ and column $u_i$ require integral coefficient vectors $c_{ai},d_{ai}$ with
$$
\binom{u_i}{Uc_{ai}}=B_a d_{ai},
$$
where $B_a$ has columns generating $R_a$. These finite tests suffice for the span by linearity. Every submodule of $M_p$ has such a basis, and rank zero is always possible.

We specify the effective field input. The [Ax–Kochen–Ershov theory of $p$-adically closed fields](https://encyclopediaofmath.org/wiki/P-adically_closed_field) gives decidability for $\mathbb Q_p$ and elementarity of the relative algebraic closure of $\mathbb Q$ in $\mathbb Q_p$. The latter also follows from [Macintyre's quantifier elimination](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/abs/on-definable-subsets-of-padic-fields/8B81EC00B660AF0E808D271E1BEB8E85), since the algebraic subfield is $p$-adically closed and power predicates agree. Decidability is uniform in the prime, for example by proof search in the effective complete axioms with specified $p$. Thus one can find $r_p$ and obtain a witnessing matrix with algebraic entries. Explicitly, enumerate irreducible polynomials over $\mathbb Q$ and expressions in one root for all witnesses. Use the same decision procedure to test whether such a root exists in $\mathbb Q_p$ satisfying all conditions. The primitive element theorem and elementarity ensure success. This method needs no decision about rationality of an unspecified $p$-adic number.

Let $W_p$ be the $\mathbb Q_p$-span of a maximum-rank witness. It contains every admissible local module, since otherwise the sum would have larger rank. In particular it contains the scalar extension of every admissible integral subgroup in $M$. If $r_p<\dim V$, replace $V$ by
$$
\{v\in V: v\otimes 1\in W_p\}.                                  \tag{2}
$$
This is a computable proper rational subspace. Compute the annihilating rows of $U$ over the number field just found and expand their equations on rational unknowns in a rational basis of that field. A chosen embedding into $\mathbb Q_p$ is injective, so these equations give exactly (2). Properness follows because a rational basis of $V$ spans after extension. Return to rational pruning with this smaller space and recompute the exceptional primes. There can be only finitely many restarts.

At termination every exceptional prime admits a full-rank module $H_p\le M_p$ satisfying (1). At other primes put $H_p=M_p$. These local modules are the completions of a single finite-index lattice
$$
H_0=\{x\in M:x\in H_p\text{ for every exceptional }p\}.
$$
Indeed each exceptional module contains $p^{b_p}M_p$ for some $b_p$, so the conditions are simultaneous congruences at pairwise coprime moduli. The Chinese remainder theorem gives the asserted completions. The lattice $H_0$ is admissible over $\mathbb Z$. Intersections and images of the finitely generated modules in (1) commute with tensoring by $\mathbb Z_p$ by flatness. Thus the quotient of $H_0$ by each indicated projection vanishes at all primes, and a finitely generated abelian group with that property is zero.

Finally iterate
$$
M_{j+1}=\bigcap_{a\in S^{\pm1}}\operatorname{pr}_1
       \big(R_a\cap(M_j\oplus M_j)\big),\qquad M_0=M.
$$
For no directions take the unchanged group. This descending sequence contains $H_0$ throughout, so it stabilizes in the finite quotient $M/H_0$. We only need the existence of $H_0$ to know that integral iteration terminates. The endpoint satisfies (1) and contains every admissible subgroup of the original problem. This proves the lemma. $\square$

## 2. Finite observations and integral lifting on the tree

Allow finitely many integer tracks and a finite alphabet at each vertex, subject to a finite list of homogeneous linear equations on translated finite windows and arbitrary translated finite tests on the alphabet and the integer residues modulo $m$. Finite observations may inspect the **exact** integers at specified sites. The linear equations are imposed everywhere, independently of the finite symbols.

**Theorem C.** On a free group, the set of globally attainable observations in any specified finite window can be found effectively. For each choice of its finite symbols the answer is a finite union of cosets of subgroups of a finite-rank free abelian group. Existence remains decidable with arbitrary Presburger conditions on that finite window. For a realizable observation there is a solution generated outside a finite subtree by finite control and integral affine updates in lattice coordinates.

**Proof.** Group all tracks in a ball about each vertex large enough to contain every test centered there. Impose agreement of adjacent balls on overlaps. Balls containing a given site form a connected subtree, so these tests suffice. Internal homogeneous equations define a lattice $L$ of possible integral blocks. The linear overlap conditions give the relations $E_a$ of Lemma 1. The remaining conditions are finite tests at vertices and on edges. Use the computed $H$ and put $R_a=E_a\cap(H\oplus H)$.

Use the **intrinsic** group $H/mH$ for the integral component of a finite label, with the natural map to $L/mL$ for observations. A permitted edge of residues is an image of $R_a$ in $(H/mH)^2$. Given any exact lift $x$ at its first endpoint, the edge lifts with that endpoint fixed. Take a representative $(x_0,y_0)\in R_a$, write $x-x_0=mh$, and choose $(h,k)\in R_a$ by (1). The new pair $(x,y_0+mk)$ works. This proves independence of the lifts on different child edges.

Take a finite connected subtree containing the observed sites and the identity. The finite labels on it that extend to the whole tree can be listed. For each incoming direction keep a list of states possible at the head of that edge, ignoring its parent. Starting with all internally valid labels, repeatedly delete a state if some child direction lacks a compatible state on its current list. At stabilization, surviving choices can be continued recursively. Conversely no label of an actual continuation can ever have been deleted. Check the internal edges and each outgoing branch of the finite subtree with these lists.

For each accepted labeling solve the exact linear edge conditions and membership in the specified residue classes **inside** the finite subtree. This is a finite system of integer linear equations with auxiliary variables. The solution set projects to a coset or the empty set. Every such lift extends by the preceding edge argument. This gives the asserted description and permits arbitrary finite Presburger tests by Presburger decidability.

For a choice of solution, select a surviving child label deterministically for each state and direction outside the finite subtree. Each surjection $R_a\to H$ splits linearly since $H$ is free. Write the second component of a splitting as $T_a:H\to H$. With one representative pair per allowed residue edge the update is
$$
y=y_0+T_a(x-x_0).
$$
This proves the last assertion. $\square$

In fact, before extra finite observations, the full configuration space has a simple product description. Take the finite-alphabet shift just constructed, one independent copy of $mH$ at the root, and one independent copy of
$$
\{v\in mH:(0,v)\in R_a\}
$$
for every edge directed away from the root in direction $a$. Choose one lift of each root residue and add the root parameter. At each child add the corresponding parameter to the displayed affine update. This is a homeomorphism from the product onto the solution space, with inverse given by subtracting the indicated choices. Each coordinate in either direction uses only a finite path. The description concerns actual linear and finite data, before any quotient by homotopies.

## 3. Passing to virtually free covers

A presentation promised to be virtually free yields a finite-index free subgroup with a basis. Enumerate transitive finite permutation actions satisfying the relators, taking point stabilizers. Reidemeister–Schreier rewriting gives a presentation of each stabilizer and word conversions. In parallel search for an isomorphism to a finite-rank free group, including rank zero. Enumerate candidate mutually inverse generator images and proofs of the relators and inverse identities. A finite-index free subgroup is finitely generated and occurs in this list, so the search terminates. This is a promise algorithm.

For a subgroup $F$ so obtained write every position as $ft_i$ using representatives of $F\backslash G$. Group these finitely many tracks at $f$. Each offset $w$ sends $ft_i$ to $f u_{iw}t_j$ with $u_{iw}\in F$ obtained by rewriting. Thus all equations and tests still have finite windows on the free group. This works without normality of $F$.

Apply the comparison recalled at the start. Choose a lift of each simplex of the base. All incidences of their translates have fixed offsets. The integral cocycle equations are homogeneous linear equations of the required form. The finite tables and equality of the reductions are finite tests. The prescribed map fixes finitely many exact integers and labels. Theorem C decides extension, proving part 1 of Theorem A. One obtains the finite union description for attainable finite **model data**. No bound on the complexity of the comparison map on varying input representatives is implicit.

There is a genuine restriction on the role of the finite labels. For example, a disjunction choosing which integral update to perform, based on whether an unbounded counter is zero, is outside Theorem C. Such tests on a line can already run a counter machine. The independence of the exact linear rows from the finite state is what allows one subgroup $H$ and a uniform lifting argument.

## 4. A geodesic chosen by local equations

Suppose $D<\infty$. Here is the topological arithmetic input in the form we use. There are an integer $2\le n\le D-2$, a surjective homomorphism
$$
\lambda:\pi_n(Y)\longrightarrow\mathbb Z
$$
and a fixed finite list of constants on spheres of dimensions between $2$ and $D-2$. Given these constants one can read $\lambda$ of any unrestricted $n$-sphere class, use integer variables and impose any finite system of polynomial equations on them by attaching a complex of dimension at most $D$. The attachment uses only the indicated spheres and connecting paths. Witnesses can be private to an equation, or integer wires shared by several tests. Every allowed integer assignment lifts to sphere classes for the shared wires, with private witnesses and fillings selectable independently from the finite local data.

To recall the ingredients of §§5–6 of the cyclic-cover paper, a shortest monomial in the first rational invariant detects a nonzero integral bilinear pairing after other inputs are fixed and lower torsion killed by degree maps. Copies of a fat wedge of a product of spheres supply its terms. A sum of their top attaching maps, multiplied by the exponent of the remaining torsion, tests a row of pairing values. Dividing by the radicals and using the center of the adjoint ring gives a number order quotient. Integer classes are Diophantine in that quotient. On the free lattice of the left module modulo the chosen prime ideal, one basis coordinate gives the surjection $\lambda$. The readout works on a **given** sphere without requiring its class to belong to a special slice. Shared integers may be represented by scalar columns. With fixed representatives on the input spheres and constant connecting paths, each filling can be chosen once per tuple of discrete local data. For arbitrary input representatives the homotopy extension property applies. These constructions adjoin spheres, mapping cylinders with simply connected fat wedges, and cells, preserving the fundamental group. Finite alternatives of integer tests are available by equating to zero all products with one residual from each system, using disjoint auxiliary variables. Nonnegativity is a sum of four squares and nonzero means that the integer or its negative is one plus such a sum.

Fix an **infinite** finitely presented group $G$ with its Cayley graph for a finite symmetric list of directions. Write $o=1_G$ and $|g|=d(o,g)$. Multiple labels for edges cause no problem. At every vertex there are external integers $q(g)$ and $v(g)$, with only $q(o)=1$ required. There is also the same parameter $e$ everywhere. Impose the following translated local rules with auxiliary variables.

1. Take $h(g)\ge0$. Every vertex of positive height has a neighbor of height one less. Every zero of $h$ must have $q=1$.
2. Choose directed edges by one bit for each outgoing direction. Require the number of incoming chosen edges and the number of outgoing chosen edges to be equal and at most one. Call a vertex **active** if this number is one.
3. Put an integer $\tau$ at each vertex with $|\tau(g)-\tau(g')|\le1$ across every edge. On a chosen directed edge require $\tau(g')=\tau(g)+1$. At every zero of $h$ require activity and $\tau=0$.
4. On the active vertices run the periodic system from the introduction, imposing the site rules there and its transition rules along the chosen edges. At every zero of $h$ impose its two pins $p=1,\ E=e$. At every active vertex with $\tau\ge0$, require the first visible digit to be congruent to $v(g)$ modulo two.

These are finite integer tests as just described. A zero of $h$ exists by descent from any vertex. Every active component is a doubly infinite directed path, since the clock excludes cycles and every active vertex has one edge each way. It is geodesic. Indeed the clock change along a segment equals its length, while the Lipschitz bound gives the reverse inequality for the distance between the endpoints. Thus from any zero of $h$ there is a line centered there on which the visible streams belong to $F_e$.

Conversely there exists a doubly infinite geodesic $\gamma:\mathbb Z\to G$ with $\gamma(0)=o$. Translate the midpoints of arbitrarily long even geodesic segments to $o$ and pass to a diagonal subsequence by local finiteness. Fix such a line. Use its oriented edges alone, put $h(g)=|g|$ and set
$$
\tau(g)=\inf_{j\in\mathbb Z}\big(j+d(g,\gamma(j))\big).
$$
The infimum is an integer between $-|g|$ and $|g|$ by the triangle inequality. It is 1-Lipschitz and equals $j$ at $\gamma(j)$. Consequently, for arbitrary $q,v$ with $q(o)=1$, a witness in $F_e$ over the stream
$$
x_j=v(\gamma(j))\bmod 2,\qquad j\ge0,                             \tag{3}
$$
gives a solution. The choice is continuous in $q,v$ and the witness, by the periodic system and fixed choices on finite tuples. Inactive machine registers can be set to zero. Neither the line nor its clock has to be found by an algorithm.

For the opposite direction, given any $x\in 2^{\mathbb N}$ set
$$
q(o)=1,\qquad q(g)=0\ (g\ne o),\qquad v(g)=x_{|g|}.              \tag{4}
$$
Now a zero of $h$ can only be $o$, hence is $o$. The line through it, regardless of the chosen edges, reads exactly $x$ by geodesicity. Reading the second stream along this line is continuous on the set of solutions of these radial instances. Its first $j+1$ entries use only the ball of radius $j$ and its finitely many outgoing bits.

## 5. The common marking and normalization

Write $P$ for the finite presentation complex of $G$ with one vertex and $\Gamma$ for the Cayley graph in its universal cover $\widetilde P$. Choose $\xi\in\pi_n(Y)$ with $\lambda(\xi)=1$. Form a finite bouquet $A$ of all constant spheres in §4 and one parameter sphere of dimension $n$. At each vertex place $A$, and along each geometric edge of $\Gamma$ put the product of $A$ with that edge, identifying the basepoint track with the edge. Put two further free $n$-spheres at each vertex for $q$ and $v$. Call this space $X_B$. Mark $A_o$ by the constants and $e\xi$, and the $q$-sphere at $o$ by $\xi$. Denote the union of these marked spheres by $A_0$. Only the parameter map varies. Since $Y$ is simply connected, transport of sphere classes along the graph is independent of paths. In particular all copies of $A$ have the prescribed classes.

Use the readouts of the free spheres for $q,v$ and of the transported parameter sphere for $e$ in §4. Attach the arithmetic tests there in disjoint copies with shared wires as prescribed, choosing paths in $\Gamma$ for the few offsets involved. Call the resulting space $X_K$. These constructions are invariant by left translation, have finite quotients $B\subset K$ and preserve simple connectivity upstairs. The product pieces along edges use only cells of dimension at least three beyond the spheres and graph. The row attachments preserve simple connectivity by van Kampen. Thus these are the universal covers and the inclusion induces an isomorphism on fundamental groups. All cells have dimension at most $D$. One may use simplicial models by subdividing attaching representatives and using mapping cylinders, with the designated subcomplexes preserved.

There is a continuous choice of actual representatives of the smaller relative classes that is useful for gluing. We give details because maps on the presentation and on the products along edges can have extra homotopy classes.

Choose a spanning tree $T$ of $\Gamma$. Replace $\widetilde P$ relative to $\Gamma$ by a complex $P'$ obtained by filling each non-tree edge together with its return path in $T$ by a disk, and adjoining a bouquet of 2-spheres at $o$ indexed by a basis of $H_2(\widetilde P;\mathbb Z)$. That group is free as a subgroup of a free abelian group. A map $P'\to\widetilde P$ fixing the graph exists by simple connectivity on disks and by Hurewicz on the basis spheres. The graph together with the disks is contractible, since the disks with their non-tree edges retract to the tree. This simultaneous contraction is continuous in the CW topology. Thus the map is a homology equivalence of simply connected CW complexes, hence a homotopy equivalence. It is an equivalence under the graph, since both inclusions are cofibrations. Extending by the identity on the remaining pieces gives equivalences of our pair of covers under the marking. This replacement is used only to analyze classes, with no periodicity asserted for it.

In the replacement take $C$ to consist of the graph and disks, all copies of $A$, their products on the tree edges, and the marked $q$-sphere. It retracts to $A_0$ by a map $r$ constant on the graph and disks and projecting on every tree product. This is a homotopy equivalence by the disk contraction and contraction of the tree to $o$. There is a homotopy from the identity of $C$ to the inclusion composed with $r$, relative to $A_0$, by the cofibration property. Extend it to the smaller space by homotopy extension, starting at the identity. Precomposing any map with the endpoint gives a representative with fixed restriction to $C$, continuously on maps. A homotopy relative to $A_0$ is taken by this same precomposition to one relative to $C$.

The remaining pieces of the smaller space are the extra 2-spheres, free spheres and individual product cells on non-tree edges, all attached directly to $C$. In the standard cell structure of a sphere with one vertex, the product with an edge adds one cell beyond the ends and basepoint track. The boundary maps into $Y$ are now fixed. Record the relative filling class on each piece separately. These classes are discrete and countable. Indeed a fillable disk boundary has relative filling classes given, after choosing a reference homotopy to a constant boundary, by the appropriate homotopy group. Sufficiently close maps into a finite polyhedron are homotopic relative to their common restriction, by interpolation in a neighborhood retract. Each coordinate is thus continuous on maps after normalization and descends continuously to the quotient of classes.

Conversely choose a representative of each recorded filling independently. The choices glue and are continuous from the product of discrete sets into the mapping space, since a compact set in a CW complex meets only finitely many open cells. They represent the original class by gluing the homotopies relative to $C$. In particular $\mathcal E_B(e)$ is homeomorphic to a subspace of a countable product of countable discrete spaces and has a continuous choice of representatives. For the fixed restriction on $C$ the additional product cells can always be filled with constant-in-the-edge maps. There is no assertion of uniqueness for those fillings. The replacements of the pair induce homeomorphisms on classes by pullback in both directions. We can work on the replacement for all section arguments.

## 6. Recovering the four index problems

Write $\pi:F_e\to 2^{\mathbb N}$ for first projection. Formula (3) defines a continuous map $b: \mathcal E_B(e)\to 2^{\mathbb N}$. Formula (4) gives a continuous section $j$ of $b$. Indeed use the indicated multiples of $\xi$ on the free spheres, constant graph and presentation, and product maps on every transported sphere. These choices respect the given representative on $A_0$.

On the set of pairs $(u,y)$ with $u\in\mathcal E_B(e)$ and $(b(u),y)\in F_e$ there is a continuous map to $\mathcal E_K(e)$ lying over $u$. Use the normalized representatives of §5 and the fixed line construction of §4. Every additional sphere and filling is chosen from discrete finite tuples as described there, consistently on shared wires. Continuity follows on every compact subset. Thus nonemptiness of $F_e$ implies nonemptiness of the larger class space. Conversely any map on the larger cover gives a zero of $h$ and a pair in $F_e$ from its line.

If $\pi$ is onto, the same construction proves surjectivity of $\rho_e$. Conversely, an extension of $j(x)$ provides a witness over $x$ by (4). Surjectivity on classes is equivalent to extension of actual maps by homotopy extension. A continuous or Borel section of $\pi$ likewise gives a section of $\rho_e$ by applying it to $b(u)$ and using the continuous map on pairs. For the Borel claim the space of pairs is second countable by §5, so coordinatewise Borel maps into it are Borel.

Conversely apply a section of $\rho_e$ to $j(x)$ and read the second output along the chosen path through $o$. This readout is defined on the subspace of larger classes over $j(2^{\mathbb N})$. It is continuous there. Indeed the sphere classes defining all integer wires are locally constant on the quotient, since the restriction to each individual sphere on actual maps is locally constant up to homotopy. Each output digit on the subspace is a function of finitely many such classes by §4. This proves the reverse implication for continuous and Borel sections, taking Borel sets from the respective topologies. No standard Borel quotient for the larger space is assumed. All four equivalences hold for the same indices $e$, proving both bounds for each index set.

To check compact extendability, work on the original cover. Enlarge the compact piece to finitely many added cells with the finitely many arithmetic blocks needed by them. Use the fixed geodesic and height choices globally. The active rules in those blocks involve just a finite interval of the line. Solve a window containing it and the pins, with the first visible stream given by (3) and any second stream. The other arithmetic tests require only independent local fillings. This works first for normalized representatives, pulled back from the replacement by the equivalence fixing the graph and spheres. Homotope back to the prescribed smaller map by homotopy extension over the union with the chosen finite blocks. Restriction gives the desired map. This finishes Theorem B.

## 7. Upper bounds and finite groups

For any fixed finitely presented $G$, existence on a regular cover is in $\Sigma^1_1$. Even with no word problem algorithm, use all words to index lifts of simplices. Code maps by rapidly converging uniform piecewise linear approximations in an ambient Euclidean space on each simplex. Require limits in $Y$, agreement on the marking and on face incidences with the given offsets, and agreement whenever two word indices are provably equal in the group. All tests on the code are arithmetic by uniform error bounds, dense rational subsets and enumeration of proofs. The limits give a continuous map by the CW topology, and every continuous map has such a code. Theorem B gives the matching lower bound. The reduction only constructs the finite quotient once and takes a variable multiple on a marked sphere. Its effectiveness is independent of any noncomputable choices made in the proof.

For fixed finite $G$ the cover is finite. Existence is computably enumerable by simplicial approximation, allowing a homotopy on the marking and recovering strict agreement by homotopy extension. In the reverse direction use the Davis–Putnam–Robinson–Matiyasevich theorem for a fixed polynomial family defining a complete computably enumerable set of parameters $e$ over the integers. Use the transported constants and parameter of §5 and impose this one family by §4 at each vertex, omitting the free input spheres and all path tests. Every solution supplies a map by using the constant presentation map and the same witnesses at every vertex. A map gives a solution at the identity. This proves the finite case of part 2.

## 8. Closed manifolds in dimension $2D-2$

We work with the finite CW quotient before any subdivision of its top cells. Put $m=2D-2$. The ordinary general-position handle construction works in dimension $m$ through index $D-1$. To attach the last handles we use the special form of the arithmetic rows.

**Lower handles.** Construct an oriented stably parallelizable smooth $m$-dimensional handlebody $V_0$ of the homotopy type of the $(D-1)$-skeleton. Start with a ball and tubes for the one-skeleton. At step $2\le k\le D-1$ the previous boundary surjects on $\pi_{k-1}$ by the dual handle indices, which are at least $m-k+1$. Disjoint embedded attaching spheres exist since $2(k-1)<m-1$. Their normal bundles are stably trivial of rank $m-k>k-1$, hence trivial. One can extend the stable framing by varying the normal framings, since the map $\pi_{k-1}O(m-k)\to\pi_{k-1}O$ is onto by the orthogonal sphere fibrations. The equivalence at each stage follows from attachment along homotopic maps. Write $N=\partial V_0$. Dual handles now have indices at least $D-1$, so $N$ is connected, $\pi_1N\to\pi_1V_0$ is an isomorphism and every map from a complex of dimension at most $D-2$ to $V_0$ is homotopic into $N$ by cellular approximation.

**One summand.** Each $D$-cell used above has attaching class a finite integral sum of terms
$$
S^{D-1}\xrightarrow{\ \theta\ } F \xrightarrow{\ f\ } V_0,
\qquad F\subset P_*=\prod_{i=1}^s S^{n_i},\quad n_i\ge2,\quad \sum_i n_i=D,
$$
with basepoint paths understood. Here $F$ is the fat wedge and $\theta$ attaches the unique top cell. In particular $\dim F\le D-2$. All degree scalings, identifications and paths used to read inputs are already part of $f$ or of the integral coefficients. The remaining ingredients, including the products along graph edges and the mapping cylinders on sphere bouquets, have dimension at most $D-1$.

Use the smooth punctured product $M$ obtained by deleting an open round ball in the top chart $P_*\setminus F\cong\mathbb R^D$, using stereographic coordinates on each factor. This manifold retracts onto $F$ up to deformation, and the restriction of a retraction to $\partial M$ represents $\theta$ up to sign and basepoint change. Indeed in the product of characteristic disks for the sphere cells the preimage of $F$ is the boundary. Retract the punctured top disk to that boundary, fixing the boundary throughout, and pass to the quotient. The linking sphere around the removed point has degree one up to orientation in this punctured disk.

Choose a map $M\to N$ by first moving $f$ into $N$ and composing with the retraction. It is homotopic to an immersion with trivial normal bundle. In detail, $TM$ and the pulled-back $TN$ are stably trivial by the sphere products and stable framing above. Both bundles have rank greater than the homotopy dimension $D-2$ of $M$, so they are actually trivial by stable cancellation. Use the inclusion of trivial bundles of ranks $D$ and $2D-3$, with trivial complement of rank $D-3$. The [Smale–Hirsch immersion theorem, Hirsch §5](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/hirsch.pdf#page=22) realizes the monomorphism up to homotopy of bundle monomorphisms. The dimension inequality is strict even at $D=4$. One can work on the interior of a slightly enlarged punctured product and then restrict to $M$. The complementary bundle stays trivial under this homotopy.

**Embedding many copies.** Take a separate copy for each unit of absolute coefficient, including repetitions caused by torsion exponents. Perturb all immersions together, arbitrarily little in $C^1$ on these finitely many compact domains. They remain immersions homotopic through immersions to the given ones. Require that no two distinct points of the union of their fat wedges have the same image. Indeed each fat wedge is a finite union of smooth coordinate subproducts. On each pair of subproducts, off the diagonal of the source, two-point transversality makes the pair of images transverse to the diagonal of $N\times N$. The two images can be varied independently at distinct points. The domain dimension is at most $2(D-2)<2D-3$, so the inverse image is empty.

The combined immersion is now an embedding on a compact neighborhood of these spines. Otherwise pairs of distinct points with the same image arbitrarily close to the spines would have limiting points there. These must coincide by injectivity, contradicting local injectivity of the immersion. To fit $M$ inside such a neighborhood simply increase the radius of the deleted ball in its top chart. The complement of the neighborhood is a compact subset of the chart. Radial dilation of the chart by a positive constant extends over $P_*$ as a product of smooth diffeomorphisms of spheres fixing the basepoints, isotopic to the identity. For dilation factor at least one this gives a shrinking of $M$ into itself homotopic to the identity. We have obtained pairwise disjoint embedded punctured products with trivial normal bundle in the required homotopy classes. Their boundary spheres in $N$ are framed by the product normals together with the inward collar direction.

**Signs and paths.** Orient each sphere to represent the desired sign. The homotopies made so far supply paths tracking the attaching classes in $V_0$. Choose corresponding paths in $N$, which is possible also for prescribed path classes by the isomorphism on fundamental groups. In each row combine the spheres by connected sums along arcs. To specify the classes, let $\beta_i$ be the path from a common basepoint to sphere $i$. Join consecutive spheres by arcs representing $\beta_i^{-1}\beta_{i+1}$, adjusting endpoints along the spheres to use separate patches. Choices within a sphere do not affect these path classes since it is simply connected. Arcs can be embedded with disjoint interiors avoiding all spheres except at their designated ends by general position, since
$$
1+(D-1)<2D-3,\qquad 2<2D-3.
$$
Only the boundary spheres need be avoided. These inequalities hold at $D=4$.

For the framing detail write $k=D-1$ and $c=D-2$ for sphere dimension and codimension in $N$. Straighten the end patches and make the arc normal to them. Its normal bundle has rank $k+c-1$. Along the arc choose an ordered $k$-frame spanning the end tangent disks at the ends, with the end orientations chosen to perform the oriented connected sum. This is possible since $c-1\ge1$, so the space of such frames in the normal fibre is connected. Join the punctured disks by a thin round $S^{k-1}$-tube in these $k$ directions and smooth the corners. A framing along the tube consists of the radial normal and a frame of the remaining $c-1$ directions. Around each rounded corner the radial vector rotates into the arc direction up to sign. Thus in the straight patches the framing matches constant end framings. Choose the original normal framings with the orientation given by the oriented spheres and ambient manifold, and choose the tube framing with the induced orientation. They can be adjusted to agree near the small disks by local homotopies, since constant oriented frames there differ by an element of the connected group $SO(c)$ after orthonormalization. Disjoint end patches allow independent adjustments. This includes $c=2$.

The resulting parametrized sphere is standard since the patch gluings use linear coordinates. Contracting the thin tubes to the joining arcs exhibits its class as the pinched sum with the specified signs and transports, based using $\beta_1$. A row with no terms can be omitted for extension, or represented by a small framed sphere bounding a disk in a ball. All rows now have disjoint framed representatives in $N$. Attach the $D$-handles to obtain a smooth compact manifold $V$ homotopy equivalent to the original finite quotient. No extension of the stable framing across these last handles is needed.

**Marking and double.** Embed the marked bouquet in the interior representing its required homotopy class, using standard disks through one common point and general position elsewhere since $2(D-2)<m$. Adjust the equivalence on the bouquet by homotopy extension. This gives an equivalence under the marked bouquet, also on the corresponding lifts. The boundary of $V$ is connected and surjects on $\pi_1V$ by dual handles of index at least $m-D=D-2\ge2$. Van Kampen identifies the fundamental group of the double with $G$. Inclusion and folding give a split pair, also on universal covers under the marking. Extension transfers in both directions, and compact extendability transfers by compact images. All spaces and auxiliary maps for this transfer can be fixed once and for all for $Y,G$. Only a multiple of the given sphere map is varied. This proves part 3 and completes Theorem A.

**Corollary.** In the construction of §4 let $a$ be the least factor degree in the chosen shortest nonzero monomial of the first rational Postnikov invariant. The manifold dimension can be taken to be
$$
2(D-a+1).
$$
In particular, for every even $n\ge2$ the extension problem into $S^n$ on the universal cover of a fixed closed smooth **$(2n+2)$-manifold** with any prescribed infinite finitely presented fundamental group is $\Sigma^1_1$-complete, with every finite piece extendible.

**Proof.** Put $b=D-a$. All top summands use the same factor dimensions by the single pairing of §4. Every factor has dimension at most $b$, the fat wedges have dimension at most $b$, and all cylinders and edge products have dimension at most $b+1$. The presentation has dimension two. Thus below the $D$-handles the largest index is at most $b+1$. In dimension $m=2b+2$ the lower handle argument works up to this index. The dual indices are then at least $b+1$, enough to lift maps of the fat wedges, and $2b<m-1$ gives the required spine general position. Since $D\ge 2a$, one has $m\ge D+2$. This gives strict immersion codimension, room for the joining arcs, normal rank at least two on the attaching spheres and dual indices at least two after the final handles. The proof above applies with these inequalities. For the even sphere the first invariant is the square of the degree $n$ generator, so $D=2n$ and $a=n$. $\square$
