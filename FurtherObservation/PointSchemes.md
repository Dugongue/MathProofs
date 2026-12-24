# Switching, modular Eulerian matrices and the realization of point schemes

## Switching at every modulus

Higashitani and Ueyama prove equality of two orbit counts for prime moduli and for moduli coprime to the number of variables. They explicitly expect the equality for modulus four and every number of variables in [Example 4.10 of *Combinatorics of graded module categories over skew polynomial algebras at roots of unity*](https://arxiv.org/pdf/2409.10904#page=13), [Arkiv för Matematik 63 (2025), 253–277](https://doi.org/10.4310/arkiv.2025.v63.n2.a3). We prove this expectation, remove both arithmetic restrictions, and give an orbit formula with a prescribed point scheme.

Let $`R=\mathbb Z/\ell\mathbb Z`$ with $`\ell\ge 2`$. Matrices have zero diagonal and satisfy $`m_{ji}=-m_{ij}`$. A switch at $`v`$ subtracts one from the off-diagonal part of row $`v`$ and adds one to the off-diagonal part of column $`v`$. Write $`s_{\ell,n}`$ for the number of classes of $`n`$ by $`n`$ matrices under switches and simultaneous permutations of rows and columns. Write $`t_{\ell,n}`$ for the number of simultaneous permutation classes of matrices whose row sums are zero in $`R`$. These are the modular Eulerian matrices.

**Theorem A.** For every $`n\ge 1`$ and every $`\ell\ge 2`$,
```math
 s_{\ell,n}=t_{\ell,n}.
```
The conclusion holds with any subgroup of the permutation group. Before taking permutation orbits, the two sets have equal numbers of fixed points for each permutation, even when restricted to elements of any specified additive order in the switch quotient and in the Eulerian subgroup respectively.

Consequently over an algebraically closed field of characteristic zero the number of standard graded skew polynomial algebras on $`n`$ generators at $`\ell`$-th roots of unity, counted up to equivalence of graded module categories, equals $`t_{\ell,n}`$. This last implication uses [Higashitani and Ueyama, Theorem 3.8](https://arxiv.org/pdf/2409.10904#page=8) with parameters $`\omega^{m_{ij}}`$ for a fixed primitive $`\ell`$-th root $`\omega`$.

**Proof.** More generally let $`G`$ be any finite simple graph with a group $`\Gamma`$ of graph automorphisms. Label oriented edges by $`x_{ij}\in R`$ with $`x_{ji}=-x_{ij}`$. Denote the group of labelings by $`L`$. Set
```math
 B=\{(a_j-a_i)_{ij}:a\in R^{V(G)}\},\qquad
 C=L/B,\qquad
 E=\{y\in L : \ \sum_{j\sim i} y_{ij}=0\text{ for every }i\}.
```
Switches generate $`B`$. This formulation includes the signed graph case $`\ell=2`$, for which see [Zaslavsky, *Characterizations of signed graphs*, following Corollary 8](https://people.math.binghamton.edu/zaslav/Tpapers/csg.jgt.pdf#page=5).

Fix a primitive complex $`\ell`$-th root $`\zeta`$. The pairing
```math
 (x,y)\longmapsto \zeta^{\sum_{\{i,j\}\in E(G)}x_{ij}y_{ij}}
```
uses either orientation once on each edge. It identifies $`L`$ equivariantly with its complex character group. It is independent of orientation and separates elements by testing individual edge coordinates. An element $`y`$ annihilates $`B`$ precisely when every vertex sum vanishes, by testing a single switch at each vertex. Thus $`E`$ is naturally the character group of $`C`$.

For $`g\in\Gamma`$ a fixed character of $`C`$ factors through $`C/(g-1)C`$. A finite abelian group and its complex character group have the same size, by decomposition into cyclic groups. Therefore
```math
 |E^g|=|C/(g-1)C|=|\ker(g-1\mid C)|=|C^g|.
```
Averaging proves the orbit assertion, with the complete graph giving the stated matrix theorem. Equivalently the complex permutation representations are isomorphic by Fourier transformation.

For each divisor $`d`$ of $`\ell`$, multiplication by $`\ell/d`$ embeds labels modulo $`d`$ as the labels killed by $`d`$. It identifies the corresponding Eulerian subgroup with $`E[d]`$. It also identifies the switch quotient modulo $`d`$ with $`C[d]`$. To see this, fix a spanning forest. Every class has a unique representative zero on the forest, by solving for vertex potentials from a root in each tree. The remaining labels are independent coordinates and the coefficient embedding operates on them separately. The embedding itself is equivariant without a choice of forest. Apply the fixed-point proof modulo $`d`$ and subtract the counts for proper divisors by induction. This proves the order refinement, with modulus one denoting the trivial group.

Equality of counts does not imply that each switching class contains an Eulerian matrix. For the complete graph the row sums $`r_i`$ after adding a potential change to $`r_i+\sum_j a_j-na_i`$. In particular when $`n=\ell=4`$ a labeling with just one nonzero unoriented edge of weight one has unequal row sums, whose differences are invariant under switches.

## Prescribed point schemes at a fixed modulus

For nonzero parameters $`q_{ij}`$ with $`q_{ii}=1`$ and $`q_{ji}=q_{ij}^{-1}`$ consider the relations $`x_ix_j=q_{ij}x_jx_i`$. The point scheme is the union of coordinate linear spaces cut out by the squarefree cubics $`u_i u_j u_k`$ for which $`q_{ij}q_{jk}q_{ki}\ne 1`$. The **point hypergraph** $`H`$ consists of the complementary triples, the coordinate planes present in the scheme. See [Belmans, De Laet and Le Bruyn, Theorem 1](https://arxiv.org/pdf/1509.07312#page=2) and [Higashitani and Ueyama, Theorem 1.1](https://arxiv.org/pdf/2610.05311#page=1).

Here is also a chart verification valid in any characteristic. For consecutive points $`u,v`$ the multilinear relations are $`u_i v_j=q_{ij}u_j v_i`$. On the chart $`u_i=1`$ the coordinate $`v_i`$ must be invertible in a local frame, since otherwise all $`v_j`$ vanish in a residue field. Normalize $`v_i=1`$. Then $`v_j=q_{ij}u_j`$ and the remaining relations are
```math
 (q_{ik}-q_{jk}q_{ij})u_j u_k=0.
```
These generate exactly the restrictions of the stated cubic ideal. Indeed for a triple excluding $`i`$ with triangle product different from one, at least one of the three triangles formed with $`i`$ also has product different from one. The diagonal rescaling giving $`v`$ preserves the equations, so the sequence continues uniquely on the same chart. These are precisely the point module equations, obtained by writing the generator actions between successive rank-one graded pieces. The formulas identify the scheme on every chart.

Use $`C,E`$ of the complete graph. For an oriented triangle $`F`$ let $`b_F`$ be its unit circulation around the three edges, an element of $`E`$. For triples $`K`$ let $`D_K`$ be the subgroup of $`E`$ generated by their circulations. For a prescribed hypergraph $`H`$ let $`\Gamma`$ be its automorphism group, let $`\overline H`$ be its set of nonfaces, and write $`\langle g\rangle J`$ for the union of the translates of a set of triples $`J`$ under powers of $`g`$.

**Theorem B.** In the characteristic-zero setting of Theorem A, the number of graded module category equivalence classes at modulus $`\ell`$ with point hypergraph isomorphic to $`H`$ is
```math
 \frac{1}{|\Gamma|}\sum_{g\in\Gamma}
 \sum_{J\subseteq\overline H}(-1)^{|J|}
 \left|\left(E/D_{H\cup\langle g\rangle J}\right)^g\right|.
```
The formula requires no freeness of the modules in the summands.

**Proof.** The triangle product for $`q_{ij}=\omega^{m_{ij}}`$ is one precisely when $`[M]\in C`$ annihilates $`b_F`$. It is unchanged by switches. After fixing the labeling of $`H`$, the remaining permutations are exactly $`\Gamma`$. For $`g`$-fixed switch classes the conditions imposed by $`J`$ are equivalent to those imposed by $`\langle g\rangle J`$. The annihilator of $`D_{H\cup\langle g\rangle J}`$ in $`C`$ is the character group of the displayed quotient by the perfect pairing. Apply the fixed-point argument of Theorem A, inclusion-exclusion on nonfaces, and the orbit counting formula. This proves the result.

## Realization without a modulus bound

For a 3-uniform hypergraph $`H`$ on $`V`$, write $`L_H`$ for the subgroup of the free abelian group on oriented edges of the complete graph, with reversal negating an edge, generated by the integral boundaries of faces. Set
```math
 G_H=C_1(V;\mathbb Z)/L_H,\qquad
 T_H=\operatorname{tors}(G_H),\qquad
 u_F=[\partial F]\in G_H .
```
Choose one orientation per triple. The character criterion of [Higashitani and Ueyama, Theorem 2.2](https://arxiv.org/pdf/2610.05311#page=5) is immediate from the parameter equations. Edge parameters define a homomorphism to $`k^\times`$, and the face equations are precisely factorization through $`G_H`$. Each nonface must then map away from one. Their [Theorem 5.16](https://arxiv.org/pdf/2610.05311) also settles the six-vertex case, including the octahedral exception to adequacy. The results below concern the full range of possible torsion constraints and individual deletions on general surfaces.

**Theorem C.** Let $`k`$ be algebraically closed of characteristic $`p`$, allowing $`p=0`$. Put
```math
 \mathcal D=\{F\in\overline H:u_F\in T_H\}.
```
For a positive integer $`m`$ let $`m_{p'}`$ be its largest divisor prime to $`p`$, with $`m_{0'}=m`$. Then $`H`$ occurs over $`k`$ exactly when
```math
 N_p(H)=\sum_{J\subseteq\mathcal D}(-1)^{|J|}
 \left| T_H/\langle u_F:F\in J\rangle\right|_{p'}>0 .
```
Moreover $`N_p(H)`$ counts the irreducible components of the **labeled parameter locus** with its reduced structure.

**Proof.** Write $`G_H=T_H\oplus\mathbb Z^b`$. For a character of $`T_H`$ the remaining parameters run over a $`b`$-dimensional torus. Any $`u_F`$ with nonzero free component imposes only the avoidance of a proper closed subset, since its associated Laurent monomial is nonconstant. Finitely many such subsets cannot cover the irreducible torus. Thus each character separating the torsion tests contributes one nonempty irreducible open subset of a component. The components for different torsion characters are disjoint and relatively closed. A finite abelian group of order $`m`$ has $`m_{p'}`$ characters over $`k`$, by the cyclic case. Inclusion-exclusion gives the formula. In particular the count refers to parameters before identifying permutations or switches.

## Arbitrary finite lists of torsion tests

**Theorem D.** Given any finite abelian group $`A`$ and any finite list $`a_1,\ldots,a_h`$ of its elements, there exists a 3-uniform hypergraph $`H`$ with
```math
 T_H\simeq A,\qquad
 \mathcal D=\{F_1,\ldots,F_h\},\qquad
 u_{F_i}=a_i
```
under that identification and suitable orientations. The marked triangles have disjoint vertex sets. In particular, all finite problems of separating specified elements of a finite abelian group by one character occur in the point scheme realization problem.

**Proof.** We first construct a finite, connected, two-dimensional simplicial complex $`X`$ with $`H_1(X;\mathbb Z)=A`$ and disjoint embedded circles of length three representing the given elements. Begin with a bouquet of polygonal circles, one for each cyclic factor in a decomposition of $`A`$. Add an auxiliary generator of order one if needed. Impose each order relation by attaching a disc following the appropriate number of turns around its generator. To mark an element, take a closed edge walk representing the corresponding sum of generators and attach a cylinder along that walk, leaving the opposite boundary free. A null walk may be replaced by a walk followed by its reverse. Insert backtracking if necessary so that all walks have at least four edges and none of their individual edges is collapsed.

For clarity, each walk $`v_0,\ldots,v_m=v_0`$ has a separate polygon of fresh vertices $`w_0,\ldots,w_{m-1}`$. Use triangles
```math
 \{v_i,v_{i+1},w_i\},\qquad
 \{v_{i+1},w_{i+1},w_i\}
```
with cyclic indices. Even when bottom vertices or edges repeat, this is a simplicial mapping cylinder. Its vertical and diagonal edges involve fresh vertices, and the two bottom endpoints of each strip are distinct. For an order relation cone off its top polygon with a new vertex. For a marking, continue the cylinder by a triangulated annulus from its top polygon to a fresh three-edge circle. Such an annulus is obtained from a triangular prism's side by subdividing the outer boundary edges and retriangulating those adjacent triangles. No marked circle is filled. The cylinder retracts to the attaching graph, and each cap imposes just its specified relation on first homology. These facts give the asserted group and marked classes, also for repeated elements.

We next arrange that the only unfilled three-cycles in the one-skeleton are the marked circles. Preserve the subcomplex $`B`$ consisting of those circles. Subdivide every edge outside $`B`$ once and cone each triangle's subdivided boundary to its own fresh center. This is a subdivision of $`X`$. Among old vertices the only remaining edges belong to $`B`$. No two edge midpoints are joined and no two triangle centers are joined. A clique of size three containing an edge midpoint and no center is impossible since the two old endpoints are no longer adjacent. A clique containing a center has as its other two vertices neighbors along that triangle's subdivided boundary, since the only surviving old edges of the triangle are precisely its edges in $`B`$. It therefore bounds a face. The remaining cliques of size three are precisely the marked circles.

Take $`H`$ to consist of all faces of this subdivision. The edge quotient using only its one-skeleton fits into the exact sequence
```math
 0\longrightarrow H_1(X;\mathbb Z)
 \longrightarrow C_1(X;\mathbb Z)/\operatorname{im}\partial_2
 \longrightarrow \operatorname{im}\partial_1\longrightarrow 0 ,
```
where chains use the subdivision. The last group is free. Passing to the complete graph adds an independent free summand on the missing edges, since no face uses any of them. Thus the torsion is exactly $`A`$. Every nonface except a marked circle has a missing edge, on which its boundary has coefficient $`1`$ or $`-1`$. Its class has infinite order. The marked circles retain precisely the assigned classes, proving the theorem.

**Consequences.**

* The realizability spectrum over algebraically closed fields is either empty or consists of characteristic zero and all but finitely many positive characteristics. Every such spectrum occurs. Indeed $`N_p(H)`$ counts separating characters with orders prime to $`p`$, and these characters also exist in characteristic zero. Given a finite set of forbidden primes use the direct sum of the corresponding groups of prime order and mark one generator in each. For the empty spectrum mark zero.
* Arbitrarily many torsion tests may be jointly indispensable, even though each proper subset is simultaneously separable. In characteristic zero take $`A=(\mathbb Z/q\mathbb Z)^2`$ for a prime $`q`$ and mark one nonzero vector on each of its $`q+1`$ lines. Every nontrivial character kills one of the lines and any line can be its kernel. These examples satisfy every separate nonvanishing test in the integral quotient. Here dropping a test means leaving the status of its triangle unspecified.
* For a prime $`q`$ and a list of columns of a matrix over $`\mathbb F_q`$, use those columns as the markings in the additive group of the ambient vector space. In characteristic different from $`q`$, choose a primitive $`q`$-th root to identify characters with linear functionals. If marked triangles are left unspecified and all other statuses fixed, the possible lists of their triangle products are exactly the evaluations of one linear functional on the columns, written multiplicatively. The torus argument works for every functional. Thus every linear code over a prime field occurs as the jointly observable list of exponents on disjoint triangles.

## A criterion for any set of deleted surface triangles

Let $`K`$ be a finite simplicial triangulation of a connected closed surface, of either orientability. Delete an arbitrary set $`D`$ of triangles, keeping the vertices and all edges. Let $`H`$ consist of the remaining triangles. A **missing cycle** here is a simple three-cycle in the original one-skeleton whose triangle is absent from $`H`$. This includes the boundaries of deleted faces. For each such cycle $`C`$ cut the original surface along $`C`$, before deleting anything. Each triangle interior belongs to just one resulting piece. Call a piece intact when it contains no deleted triangle interior.

**Theorem E.** The hypergraph $`H`$ occurs over an algebraically closed field of characteristic $`p`$ if and only if neither of these situations occurs.

1. Some missing cycle separates the surface and has an intact orientable piece on at least one side.
2. The characteristic is two, the original surface is nonorientable, and some missing cycle leaves a connected, intact, orientable surface after cutting.

For orientable surfaces this gives the exact test for each individual deletion set, including when the original triangulation has separating nonfacial three-cycles. Compare the uniform deletion criterion in [Higashitani and Ueyama, Theorem 3.12](https://arxiv.org/pdf/2610.05311#page=8).

**Proof.** A nonface using an edge outside the original triangulation has infinite order as before. For any missing cycle $`C`$, the subgroup of integers $`m`$ such that $`mC`$ is the integral boundary of a chain on retained faces determines its order. Give all deleted faces coefficient zero. Across every edge outside $`C`$ the two adjacent coefficients must cancel with the orientation signs. On each cut piece these equations propagate throughout the triangles, since paths in the interior can be chosen to cross edges away from vertices. A deleted face forces zero everywhere on its piece. So does inconsistent orientation transport, since over the integers a coefficient equal to its negative is zero. On each intact orientable piece the possibilities are exactly the multiples of its oriented fundamental chain.

In the separating case each such chain contributes $`C`$ or $`-C`$. Hence the class is zero in case 1 and has infinite order in all other separating cases. For a connected cut, a nonzero chain is possible only if the piece is intact and orientable. For a two-sided curve the two boundary copies have opposite induced directions on $`C`$ if the original surface is orientable, and the same direction otherwise. Indeed opposite directions are precisely the condition for the orientation to glue. For a one-sided curve the single boundary covers $`C`$ twice. Thus for a connected cut the class has order two in the nonorientable situation of case 2 regardless of the field, and infinite order in all remaining situations.

It remains to check simultaneous separation. If an order-two class occurs then $`D`$ is empty and the original surface is nonorientable. In that case the torsion subgroup of the edge quotient is cyclic of order two. To see this, the complete graph adds only free summands, so use the boundary matrix on the original triangulation. The cokernel of its transpose has a generator for each triangle. Each edge identifies the adjacent generators up to sign. Connectedness reduces to one generator, and a reversing orientation loop gives twice that generator equal to zero. Sending every generator to one modulo two proves that its order is exactly two. An integer matrix and its transpose have the same nonzero Smith factors, so their cokernels have isomorphic torsion subgroups. Consequently all order-two tests are passed by one character taking the nonzero torsion element to $`-1`$ whenever $`p\ne 2`$. In characteristic two no such character exists. The remaining infinite-order tests are handled together by Theorem C.
