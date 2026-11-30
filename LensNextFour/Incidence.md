# Eleven ternary forbidden minors and three-row magic rectangles

**Theorem.** For graph incidence equations modulo three with nonzero total vertex weight, $K_{3,5}$ belongs to the minor-minimal set in Slofstra and Zhang's Problem 3.9. On connected graphs without two vertex-disjoint cycles the entire list consists of $K_{3,5}$. The same statement holds on connected simple graphs with a vertex cover of size at most three. In both classes the existence of an operator solution is equivalent to the existence of one in dimension 81. Dimension 81 is an upper bound on the witness dimension.

For every prime $p$, the graph $K_{3,2p-1}$ has an explicit finite-dimensional solution with nonzero total weight in dimension $p^{2p-2}$. Every connected graph containing this minor inherits this dimension bound for every nonzero total weight. At odd primes greater than three this statement gives a sufficient minor. The threshold on three-row rectangles at these other primes remains undetermined here.

Eleven distinct global minimal obstructions have explicit finite-dimensional witnesses in §5. A twelfth is localized to an explicit pair in §4. The full ternary forbidden-minor list remains open. All arguments below are written proofs for review. Slofstra and Zhang prove well-quasi-order finiteness of the list, invariance under reorienting edges and redistributing the charge, and the direction of transfer from a minor to a larger graph. [Slofstra–Zhang, §3](https://arxiv.org/html/2412.10305v2#S3)

## 1. An elementary-symmetric-polynomial construction

Write $d=2p-2$, $V=\mathbb F_p^d$, $\omega=\exp(2\pi i/p)$ and $\mathcal H=\mathbb C^{V}$. For a function $f:V\to\mathbb F_p$ and a vector $v\in V$, let
$$
 D_f|x\rangle=\omega^{f(x)}|x\rangle,\qquad T_v|x\rangle=|x+v\rangle,\qquad
 \Delta_v f(x)=f(x+v)-f(x).
$$
Then $D_fT_vD_f^{-1}=T_vD_{\Delta_v f}$. If $\Delta_v f$ is invariant under translation by $v$, the two factors on the right commute.

Let $e_j(x)$ be the elementary symmetric polynomial, with $e_0=1$. Take $h=e_p$ and the $d+1$ directions $v_1,\ldots,v_{d+1}$ given by the coordinate basis followed by $-\mathbf1$. They sum to zero. Form a three-row rectangle with column indexed by $v$ equal to
$$
 A_v=T_v,\qquad B_v=D_{\Delta_v h},\qquad C_v=(D_hT_vD_h^{-1})^{-1}.
$$

The entries in any row commute and have orders dividing $p$. The first and third rows each have product $I$, since translations by all the directions have product $I$. For any coordinate direction, $\Delta_v h$ is independent of the corresponding coordinate by multilinearity. For the final direction use
$$
 e_p(x+s\mathbf1)=\sum_{k=0}^{p}\binom{d-p+k}{k}\,s^k e_{p-k}(x).
$$
Indeed each monomial of degree $p-k$ occurs with exactly the indicated number of extensions of its support. For $d=2p-2$, the $k=1$ coefficient is $p-1$. For $2\le k<p$ the numerator in $\binom{p-2+k}{k}$ contains a multiple of $p$ and the denominator does not. Finally $\binom{2p-2}{p}=1\bmod p$, as follows by taking the coefficient of $z^p$ in $(1+z)^p(1+z)^{p-2}$ over $\mathbb F_p$. Thus over this field
$$
 h(x+s\mathbf1)=h(x)+s(p-1)e_{p-1}(x)+s^p .
$$
As a function of $s$ this is affine on $\mathbb F_p$. Its forward difference along $-\mathbf1$ is invariant along that direction. Consequently $A_v$ commutes with $B_v$ for all columns. Since $C_v=(A_v B_v)^{-1}$, the three entries of each column commute and their product is $I$.

Summing the coordinate differences of $h$ gives $(d-p+1)e_{p-1}=(p-1)e_{p-1}$, by counting which directions generate each degree-$(p-1)$ monomial. Adding the difference along $-\mathbf1$ leaves the constant $(-1)^p=-1$ in $\mathbb F_p$, also for $p=2$. The second row therefore has product $\omega^{-1}I$.

Orient all edges from row vertices to column vertices. A column contributes its ordinary product and a row its inverse. All weights are zero except that of the second row, whose weight is one. Summing the classical equations would give $0=1$. The displayed operators satisfy the quantum equations in finite dimension. For any other total nonzero weight, raise all the entries to the corresponding nonzero power and multiply by scalar $p$th roots to redistribute the weights along a spanning tree. Slofstra–Zhang's central-generator-preserving minor homomorphism pulls this representation back, preserving its dimension. [Slofstra–Zhang, Lemmas 3.1, 3.2 and 3.7](https://arxiv.org/html/2412.10305v2#S3)

## 2. Minimality modulo three

A connected graph embedded in the real projective plane has a planar double cover from the pullback of the sphere double cover. If the pullback is disconnected, the graph is already planar. The planar-cover relation of Slofstra–Zhang gives $J^{2\sum b}=1$. For $p=3$ and nonzero total weight this forces $J=1$, excluding an operator solution on any nonzero Hilbert space. [Slofstra–Zhang, Lemma 3.10](https://arxiv.org/html/2412.10305v2#S3)

Here is a direct embedding argument for all proper minors of $K_{3,5}$. On the cube surface, join each face center to its four corners. The resulting spherical bipartite graph splits the surface into quadrilaterals, one per cube edge. The antipodal involution preserves it and gives a quadrangulation of the projective plane by $K_{3,4}$. The side of size three consists of opposite face-center pairs, and the side of size four consists of opposite corner pairs. Each pair from the three-vertex side occurs as opposite vertices of two quadrilaterals. Indeed the four cube edges incident to the corresponding two pairs of face directions give two antipodal pairs of quadrilaterals. The three unordered vertex pairs use disjoint sets of quadrilaterals. We can draw all three edges among the three-vertex side by choosing one such face for each pair and drawing its diagonal.

Deleting an edge of $K_{3,5}$ leaves $K_{3,4}$ together with a length-two path between two vertices of its three-vertex side. Embed the path along one face diagonal. Contracting an edge leaves $K_{3,4}$ with two edges added between vertices of the three-vertex side. Those edges fit in distinct faces as above. Edge transitivity covers every first deletion or contraction, and vertex deletion gives a subgraph of an edge deletion. Embeddability is preserved by further minors. Hence every proper minor is projective-planar. Section 1 at $p=3$ gives a solution on $K_{3,5}$ itself, establishing its global minimality.

## 3. Two graph classes with complete answers

Let $G$ be connected and simple with a vertex cover $S$ of size at most three. For at least three vertices, enlarge $S$ to size three when necessary. If at least five vertices outside $S$ have degree three, they and $S$ contain a $K_{3,5}$ subgraph. Otherwise begin with the preceding projective embedding of $K_{3,4}$ and the triangle on its three-vertex side. Keep as many of the four degree-three vertices as needed. Vertices outside the cover of degree two are additional paths between two cover vertices. Draw these paths in thin strips beside the corresponding triangle edge, allowing arbitrarily many parallel paths, and remove any unneeded triangle edges afterward. Leaves fit in small vertex neighborhoods. Each resulting graph is projective-planar. This proves the claimed equivalence on the vertex-cover class.

For the second class apply Lovász's structural theorem as stated by Paddock, Russo, Silverthorne and Slofstra. A graph without two vertex-disjoint cycles is obtained from one of four cores by subdividing and attaching trees. The first core has a vertex meeting all cycles and is planar, since its deletion leaves an outerplanar forest and the apex can be joined from the other side of the boundary circle. The second core is a wheel, possibly with parallel spokes, and is planar. The third is $K_5$, which embeds in the projective plane, for example as a subgraph of the antipodal quotient of the icosahedral graph, which is $K_6$. The last core is $K_{3,n}$ with any number of extra edges among the three-vertex side. If $n\le4$, the embedding in §2 accommodates these edges, placing parallel copies in thin strips. If $n\ge5$, the core has a $K_{3,5}$ minor. Attached trees and subdivisions preserve the displayed embeddings or the presence of the minor, respectively. This proves the second characterization, including the finite-dimensional assertion. With zero total weight a connected graph always has a scalar solution by solving along a spanning tree. [Paddock–Russo–Silverthorne–Slofstra, Theorem 5.5](https://www.numdam.org/item/10.5802/alco.292.pdf)

There is also a complete answer for arbitrary complete bipartite graphs. Write $1\le a\le b$. A nonzero ternary charge on $K_{a,b}$ admits a commuting-operator solution exactly when $a\ge4$, or $a=3$ and $b\ge5$. For $a\le2$ the graph is planar, and $K_{3,b}$ with $b\le4$ embeds in the projective plane. All positive cases contain the finite witness $K_{3,5}$ except $K_{4,4}$, for which the minimum-degree-four, girth-four theorem applies. The proof leaves open finite-dimensionality for this one positive pair.

## 4. A second minor localized to a pair

Precisely one of $K_{4,4}$ and $K_{4,4}-e$ belongs to the global ternary list of minimal positive minors. The former has a charged operator solution by the published minimum-degree-four, girth-four theorem. Its one-edge contractions are isomorphic to $K_{1,3,3}$. To embed this contraction in the projective plane, place the six alternating vertices of a $K_{3,3}$ on the boundary of a Möbius strip, joined by their boundary six-cycle. The three missing opposite pairs can be joined by disjoint interval fibers of the strip, choosing the three pairs as the endpoints of three distinct fibers. Cap the boundary with a disk and put the universal vertex and its six spokes there. Its one-edge deletions are all $K_{4,4}-e$, a classical minor-minimal obstruction to projective planarity. Therefore every proper minor of $K_{4,4}-e$ is negative. If that graph is positive it is a second minimal graph. Otherwise $K_{4,4}$ is a second minimal graph. Neither candidate has a $K_{3,5}$ minor, since a minor on the same eight vertices could only delete edges and neither graph has three vertices of degree five. This dichotomy does not choose between the two graphs. [Small cancellation, Theorem 1.3](https://arxiv.org/html/2412.10305v2#S1) · [Glover–Huneke–Wang](https://doi.org/10.1016/0095-8956(79)90022-4) · [Obstruction list, appendix](https://tgt.ynu.ac.jp/negami/tgt/tgt20/abstract/hlineny_tgt20.pdf)

## 5. Eleven explicit members of the global list

The accompanying [certificate data](IncidenceCertificates.json) and [Python checker](IncidenceCheck.py) exhibit finite-dimensional solutions on the eleven connected graphs in the following table. Each graph occurs in the catalogue of minor-minimal projective-plane obstructions. Every proper minor thus fails the ternary operator test by the planar-double-cover argument. This proves global minimality for all eleven. The catalogue is used only to identify the graphs and supply the established graph-theoretic minimality. The operator witnesses were obtained by solving the linear equations below. The ordinal is one-based in Sage's published function p2_forbidden_minors. The graph6 codes fix the exact graphs independently of the catalogue order. [SageMath catalogue and attribution](https://doc.sagemath.org/html/en/reference/graphs/sage/graphs/generators/families.html#sage.graphs.generators.families.p2_forbidden_minors) · [Catalogue source](https://github.com/sagemath/sage/blob/develop/src/sage/graphs/generators/families.py) · [Archdeacon, Hartsfield, Little and Mohar, obstruction list](https://www.sfu.ca/~mohar/Reprints/1998/BM98_AC49_Archdeacon_OuterProjectivePlanarGraphs.pdf)

| Ordinal | graph6 | Vertices | Certificate dimension |
|---:|---|---:|---:|
| 19 | `HFwO]Kf` | 9 | $3^9$ |
| 20 | `I]q?a?n@o` | 10 | $3^8$ |
| 21 | `IHIWuFGo_` | 10 | $3^8$ |
| 23 | `GFzfF?` | 8 | $3^8$ |
| 26 | `H?]ufBo` | 9 | $3^8$ |
| 30 | `Fvz~o` | 7 | $3^{12}$ |
| 31 | `GlfH]{` | 8 | $3^{11}$ |
| 32 | ``Hl`HGvV`` | 9 | $3^{10}$ |
| 33 | `HhcIHmv` | 9 | $3^{10}$ |
| 34 | `IhEGICRiw` | 10 | $3^9$ |
| 35 | `JhEIDSD?ga_` | 11 | $3^8$ |

Ordinal 23 is $K_{3,5}$, for which §1 gives the smaller dimension 81. Ordinal 30 is $K_{1,2,2,2}$, the graph on seven vertices whose complement consists of three disjoint edges and an isolated vertex. Only ordinals 23 and 31 have eight vertices. Their maximum degrees are respectively five and six. The two graphs in §4 have eight vertices and maximum degree four. Thus the global list has **at least twelve distinct members**. Eleven are specified explicitly, and a twelfth lies in the pair in §4.

### Meaning of the certificates

Label the vertices from zero and orient every edge $e=(u,v)$ from its smaller to its larger endpoint. Each certificate supplies $g_e\in V=\mathbb F_3^d$ and a polynomial $h_v$ of total degree at most three on $V$ at every graph vertex $v$. Define
$$
 X_e=D_{h_u}T_{g_e}D_{h_u}^{-1}.
$$
This is a unitary of order dividing three. Sufficient linear conditions on the potentials, once the directions are fixed, are as follows. The oriented sum of the $g_e$ incident to each vertex is zero. For each $e=(u,v)$, the polynomial $\Delta_{g_e}(h_u-h_v)$ is a scalar $c_e$. Then
$$
 X_e=\omega^{c_e}D_{h_v}T_{g_e}D_{h_v}^{-1}.
$$
Consequently all incident operators commute, since up to scalars they are translations conjugated by the same $D_{h_v}$. The vertex weight at $v$ is the sum of the $c_e$ over incoming edges and the total charge is $\sum_e c_e$. The search imposed $\sum_e c_e=1$ over $\mathbb F_3$.

The existence of a solution of this particular cubic form, allowing arbitrary dimensions for the translation space, is recognizable in polynomial time. Regard the edge directions as a vector-valued circulation. Choose a basis of the graph's $\mathbb F_3$ cycle space and assign to $e$ the vector of its coordinates across the basis flows. Every vector-valued circulation is obtained from these universal edge vectors by a linear map, by expanding its scalar coordinate circulations in the chosen basis. Pullback along the same linear map preserves total degree at most three and all the difference equations. Thus it suffices to search in dimension $d=|E|-|V(G)|+1$. Write unknown coefficients for each cubic potential, impose the vanishing of the nonconstant terms in each edge difference and one equation on the total charge, and solve by Gaussian elimination over $\mathbb F_3$. The number of monomials and the dimensions of the linear system are polynomial in the graph size. This criterion concerns solutions admitting a local expression by translations conjugated by cubic phases up to edge scalars. The other families of operator representations remain outside this recognition result.

### Independent replay

The checker reads the data relative to its own file. From the directory containing the two files run

    python IncidenceCheck.py

It decodes each graph6 string, checks coordinate ranges, and constructs the signed operator action from the source potential. It directly checks the cube of each operator, both orders of each pair at a vertex, every signed vertex product, and total charge one. It uses neither the linear solver nor its coefficient expansion for these checks. All phases of these products are polynomials of degree at most two, since one edge contributes a first difference of a cubic and translating an argument preserves the degree bound. The associated permutation of basis vectors is always a translation, independent of the starting point. For the phase tests an exact interpolation set consists of $0$, both nonzero multiples of each coordinate vector, and all $e_i+e_j$ with $i<j$. Evaluating a quadratic on those points determines the constant, linear, square and mixed coefficients over $\mathbb F_3$. Hence passing every test proves the identities on all of $V$. All eleven certificates passed a standard-library Python replay.

### Consequence for planar covers

A hypothetical finite planar $k$-cover of $K_{1,2,2,2}$ satisfies $3\mid k$ by ordinal 30 and Slofstra–Zhang's Lemma 3.10. Van Dobben de Bruyn and Roberson already announced the stronger statement $6\mid k$ at GEMS 2025. This certificate supplies an independent way to check the factor of three. Multiples of six remain possible under these divisibility results, so Negami's conjecture remains open. [Van Dobben de Bruyn, GEMS 2025 abstract](https://www.savbb.sk/conf/gems25/abstracts.html) · [Annor–Nikolayevsky–Payne](https://arxiv.org/html/2412.19560v3)

## Prior work and scope

Van Dobben de Bruyn, van Dobben de Bruyn and Zeman already give explicit finite-dimensional examples at arbitrary prime modulus, and a concrete nine-dimensional ternary rectangle on another support. They also credit earlier 81-dimensional examples of van Dobben de Bruyn and Roberson in work cited as in preparation. The contribution claimed by the arguments here is the precise fixed three-row graph construction, the minimality proof and the two restricted classifications as mathematical deductions. Independent priority for these statements has not been verified. The complete classification outside the two classes and the unrestricted finite-dimensional versus commuting-operator comparison remain open here. [Van Dobben de Bruyn–van Dobben de Bruyn–Zeman, §§1–2](https://arxiv.org/html/2609.20746v1#S2)
