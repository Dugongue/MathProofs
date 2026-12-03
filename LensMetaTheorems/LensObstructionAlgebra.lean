import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring

/-!
# Lens compositional results for extension, deletion, and geometric constraints

The same cellwise obstruction data supports several different computational questions. Ordinary extension asks for the zero obstruction vector. Weighted deletion asks for a vector of minimum support. A geometric realization can in addition give a prescribed place for every residual obstruction. The results below compare the feasible families before taking any optimum.

| Problem family | Exact model or realization | Consequence |
|---|---|---|
| Stable extension and integrally vanishing first Whitehead pairing | The set of possible boundary obstructions is an affine coset. At dimension $2k$, universal affinity characterizes vanishing of the integral pairing. | Weighted nearest codeword over elementary abelian obstruction groups and an exact projected affine description even for nonzero pairing. |
| Nonzero first Whitehead pairing, of finite or infinite image | An adjoint ring and one primitive central idempotent realize every finite-domain constraint by a single final Whitehead test. | Every constraint subset, weighted violation optimum, finite-valued cost, and nested pair of promise relations transfer. In the finite nondegenerate quotient the construction also realizes partition functions. |
| Rationally split targets with residual finite congruence data | A finite choice of lower labels determines an integral affine residual lattice. | Weighted deletion is a mixed finite and integer constraint problem. When the relevant homotopy groups are finite, it is an ordinary finite weighted constraint problem. |
| Primary top obstruction on a manifold or other source of top-facet incidence at most two | Support minimization in a graph incidence image with signed transport. | Exact weighted minimum by component coinvariants and a cheapest simplex per nonzero residual component. |
| Three sheets at an editable facet | Sparse linear equations realized by glued oriented balls. | Exact nearest-codeword hardness even at bounded local degree. In even dimensions this also holds for nowhere-zero sections of pullbacks of $TS^d$. |
| Codimension-one homology and covering sections on manifolds | Dual graph gradients, with translation or permutation transport. | Exact realizations of group difference games and arbitrary permutation games on closed orientable manifolds. |
| Two-dimensional extension into a connected target | Group-word constraints over its fundamental group. | Within virtually nilpotent fundamental groups, the top-deletion problem has polynomial, NP-complete, and computably enumerable complete cases. |
| Perturbation of rational PL equations | A sphere-map extension family indexed by allowed zero cells. | Exact root localization at unit radius and a common polynomial-size list of radius breakpoints. |

The [affine and finite-congruence proofs](StableObstructionSpectrum.md), [constraint realization](ExactConstraintRealization.md), [face-incidence theorem](PrimaryObstructionIncidence.md), [manifold duality](ManifoldDuality.md), [group equations](GroupEquationDeletion.md), and [spatial robustness](SpatialRobustness.md) give precise hypotheses and constructions. These results distinguish the geometry of the obstruction data from the choice of objective. A tractable ordinary-extension test can coexist with hard minimum support. The incidence theorem locates a separate tractable regime for that objective, even when the represented coefficient group is nonzero.

## Postnikov comparison preserves the entire family of deletions

Let $q:Y\to Z$ be a map of simply connected CW targets, and assume $q$ induces isomorphisms on $\pi_i$ for all $i\le d-1$. For any marked pair $(X,A)$ of dimension at most $d$ with map $f:A\to Y$, every choice of deleted open $d$-simplices outside $A$ permits an extension of $f$ if and only if it permits an extension of $qf$. More strongly, the attainable top boundary obstruction vectors computed from maps on the lower skeleton correspond under the induced isomorphism on $\pi_{d-1}$.

For the lift, take an extending map into $Z$ and lift its restriction to the lower skeleton using the mapping-path fibration of $q$, relative to the lift already prescribed on $A\cap X^{(d-1)}$. The homotopy fiber is $(d-2)$-connected, so there is no obstruction in these dimensions. The resulting map on the lower skeleton composes with $q$ to a map homotopic relative to the prescribed subcomplex to the original restriction. A retained top boundary becomes nullhomotopic in $Z$ since the original map fills it. Injectivity on $\pi_{d-1}$ makes it nullhomotopic in $Y$. Fill those top simplices and retain $f$ on the marks. Conversely, compose an extension with $q$. The same lower-skeleton argument without a top filling requirement identifies the possible obstruction vectors. In dimension two this assertion holds for connected CW targets with an isomorphism on $\pi_1$, using paths and boundary loops. This comparison applies to any nonnegative weights and any set of prohibited deletions. In particular the exact family depends on the $(d-1)$-st Postnikov stage of an ordinary target, in the same sense in which the original Lens classifications depend on that stage.

## Orbitwise extension and relative homotopy

For a free simplicial action of a finite group $H$, assume the cell orbits have an ordinary simplicial quotient, using an equivariant subdivision if necessary. Equivariant maps into a space with an $H$-action are exactly sections of the associated bundle over the quotient. A fixed equivariant map on the prescribed subcomplex is the corresponding prescribed section. Deletion in whole cell orbits is thus exactly the quotient section deletion problem with orbit weights. In a primary obstruction dimension the monodromy on the first obstruction group is precisely the local transport in the incidence theorem. This gives the polynomial incidence-two algorithm on a quotient of that type. For a converse independent of the action on the target, the free source $H\times X$ induces any ordinary marked instance, and restricting an equivariant map to $\{1\}\times X$ recovers it. All deletion families correspond, with a factor $|H|$ only if individual cells carry unit weights and the budget counts cells instead of orbits.

For maps $g_0,g_1:X\to Y$ with a prescribed homotopy on $A\subseteq X$, consider the minimum number of top simplices of $X$ over whose interiors the homotopy may be unavailable. The equivalent extension instance is the cylinder $X\times I$ with the ends and $A\times I$ prescribed. Each optional top prism has its entire boundary outside the deleted interior. Triangulate the prisms compatibly. When a prism is omitted, removing a single top simplex of its triangulation is enough, since the punctured prism retracts onto its boundary. In the reverse direction charge each removed top simplex to its unique prism. The minimum weighted loss is identical when each simplex inherits its prism weight. This brings the stable affine and finite-congruence descriptions to localized relative homotopy decisions, including classifying homotopies for fixed bundles and the path assignment from a prescribed starting point.

## Exact cost from a final relation check

Suppose a relation is represented by a constraint gadget with a shared input assignment, private auxiliary variables and a final relation. Require that the auxiliary equations before the final check can be satisfied for every shared input. Require that adding the final check is possible exactly for inputs accepted by the represented relation. On a family of separate gadgets having exactly this interface, dropping at most one final check per failed relation realizes a source assignment at its exact cost. Conversely, any deletion set can damage at most as many distinct gadgets as deletions, and each intact gadget forces its relation. Giving each check in a gadget its source relation's weight gives the same argument for weights. This is the common mechanism used by the primitive-idempotent Whitehead construction, the sparse linear systems, and the word equations. The specific constructions prove the interface directly.

If the auxiliary assignment is uniquely determined in a finite quotient, summing symbolic weights over the quotient assignments also preserves the partition function. The finite-image Whitehead construction verifies this hypothesis with canonical Boolean coordinates in the quotient. Its counting statement concerns assignments to that finite quotient. The proof of the primitive-idempotent Boolean operations and the single observation test is independently checked in [LensObstructionAlgebra.lean](LensObstructionAlgebra.lean). The geometric and complexity compositions are written proofs.

# Affine obstruction spectra for top-simplex deletion

Fix \(k\ge 2\), a finite \((k-1)\)-connected simplicial target \(Y\), and a dimension bound \(d\ge 3\). An input consists of a finite simplicial pair \(S\subseteq X\) with \(\dim X\le d\), a simplicial map \(f:S\to Y\), and binary-encoded nonnegative rational weights \(w_e\) on the \(d\)-simplices outside \(S\). All lower simplices and \(S\) are retained. A deletion removes the open top simplex and retains its boundary. Write \(A=\pi_{d-1}(Y)\).

**Affine spectrum theorem.** If \(d\le 2k-1\), or if \(d=2k\) and the integral first Whitehead pairing \(\pi_k(Y)\times\pi_k(Y)\to A\) vanishes, all possible obstruction vectors for extending \(f\) across the \(m\) eligible top simplices form either the empty set or one affine coset in \(A^m\). In polynomial time one can detect emptiness or compute an offset and a list of generators of the subgroup in that coset. The optimal deletion cost equals the minimum weighted support of a vector in the coset. Every coset vector describes a feasible deletion by its support. From a feasible deletion set one can compute, by integral linear algebra, a coset vector whose support is contained in that set. At \(d=2k\), this uniform affine property holds exactly when the integral pairing vanishes. For an arbitrary pairing the affine description and algorithm apply after projecting the obstruction vectors to \(A/W\), where \(W\) is the subgroup generated by the first Whitehead products.

**Nearest-codeword equivalence.** If \(A\cong\mathbb F_p^r\) with \(r\ge1\) and the affine spectrum theorem applies without projection, the weighted deletion problem on feasible lower data and weighted nearest codeword over \(\mathbb F_p\) reduce to each other in polynomial time. Costs scale by a fixed factor in the direction from deletion to nearest codeword and are unchanged in the reverse direction. Both reductions convert feasible solutions with the corresponding cost bounds. The proof below also gives a mixed finite and integer optimization description for targets admitting a finite congruence comparison.

## From top simplices to an obstruction spectrum

Put \(B=X^{(d-1)}\) and \(T=S\cap B\). A map \(g:B\to Y\) agreeing with \(f\) on \(T\) gives a vector
\[
\mathcal O(g)=\bigl([g|_{\partial e}]\bigr)_e\in A^m
\]
indexed by eligible \(d\)-simplices. Orient each \(\partial e\) once and identify its homotopy classes with \(A\). This identification is unambiguous for unbased maps because \(Y\) is simply connected. The vector depends only on the unbased homotopy class of \(g\), and the classes of maps that can agree exactly with \(f|_T\) are the fiber of the restriction map over \([f|_T]\), by homotopy extension.

Each eligible \(e\) fills exactly when its coordinate is zero. Given \(g\) with literal boundary values, a marked \(d\)-simplex is already filled by \(f\), since its whole boundary lies in \(T\). The remaining balls are independent and can be filled on their common boundaries by the chosen \(g\). Thus deleting the support of \(\mathcal O(g)\) suffices. Conversely, an extension after a given set of deletions restricts to such a \(g\) on \(B\), and its spectrum vector has zero coordinates on every retained eligible simplex. This proves the exact weighted support formula whenever the spectrum is known. For \(d\le 2\), path connectedness and simple connectedness give no top-cell obstruction for \(d=1\) and \(d=2\), respectively. The case \(d=0\) is immediate.

## The stable affine group and its computation

First suppose \(d\le 2k-1\). The source \(B\) has dimension at most \(2k-2\). In this range the sets \([B,Y]\), \([T,Y]\), and \([\partial e,Y]\) are naturally abelian groups, and precomposition gives group homomorphisms. On a sphere the group agrees with its usual homotopy group, by the interchange between the addition of sphere classes and the stable addition induced on mapping classes. Čadek et al. obtain the group structures naturally from the first \(2k-2\) Postnikov stages of \(Y\), and compute the groups with generators represented by simplicial maps into that Postnikov stage. The computation is fully effective. A given map into the stage can be expressed in generator coordinates, and restriction of a simplicial generator followed by this coordinate computation calculates the corresponding homomorphism. The polynomial running time for fixed \(k\) includes these operations, as in their proof of the extension algorithm. The representatives used here are maps into the effective Postnikov stage. [Čadek et al., fully effective groups, Theorem 6.1](https://arxiv.org/pdf/1105.6257#page=32) · [Polynomial Postnikov algorithms, Corollary 1.3 and proof of Theorem 1.4](https://arxiv.org/pdf/1211.3093#page=52)

Let \(R:[B,Y]\to[T,Y]\) be restriction and \(L:[B,Y]\to A^m\) be simultaneous boundary evaluation. If \([f|_T]\) lies outside \(\operatorname{im}R\), the spectrum is empty. Otherwise choose \(x_0\) with \(R(x_0)=[f|_T]\). Then the entire spectrum is
\[
L(x_0)+L(\ker R).
\]
Compute \(R\) and \(L\) on the presented generators. For a specified element of the codomain of \(R\), a preimage and generators for \(\ker R\) are obtained by integer linear equations on free presentations with relation coordinates. Polynomial-time Smith or Hermite normal forms give these data in binary. Evaluating \(L\) supplies the required offset and subgroup generators. The same procedure, restricting a proposed spectrum vector to be zero at retained coordinates, computes a vector compatible with any feasible deletion. This part is uniform in a simplicial \(Y\) under the connectivity promise for fixed dimension bounds. [Kannan and Bachem, polynomial matrix normal forms](https://doi.org/10.1137/0208040)

## The first unstable dimension and the integral Whitehead subgroup

Put \(d=2k\). The unit \(\eta:Y\to\Omega\Sigma Y\) is an isomorphism on \(\pi_i\) for \(i<d-1\) and a surjection on \(\pi_{d-1}\), with kernel \(W\). To verify the kernel integrally, use a CW model of \(Y\) with one vertex and all positive-dimensional cells of dimension at least \(k\). The unit identifies with inclusion into the James reduced product \(J(Y)\simeq\Omega\Sigma Y\). The relative cells start in dimension \(2k\), and the words of length at least three contribute cells only from dimension \(3k\). Relative Hurewicz and the bottom reduced Künneth group of \(Y\wedge Y=J_2(Y)/Y\) give
\[
\pi_{2k}(J(Y),Y)\cong H_k(Y)\otimes H_k(Y).
\]
Hurewicz represents the two tensor factors by \(k\)-spheres. Their James-word product is a map of pairs from \((S^k\times S^k,S^k\vee S^k)\) to \((J(Y),Y)\). The boundary of its top cell yields the Whitehead product of the two sphere maps. Pure tensors generate, so exactness identifies the kernel of \(\eta_\ast\) in degree \(d-1\) with \(W\). The calculation also proves that \(W\) includes the integral torsion contributions. [James, Reduced Product Spaces](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/jamesred.pdf) · [Čadek et al., Whitehead product as an attaching map](https://arxiv.org/pdf/1302.2370#page=18)

Since \(\eta\) is \((d-1)\)-connected and \(\dim B\le d-1\), every map \(B\to\Omega\Sigma Y\) agreeing with \(\eta f\) on \(T\) lifts to \(Y\) up to homotopy relative to \(T\). This follows from the mapping-path fibration of \(\eta\), whose fiber is \((d-2)\)-connected, with the prescribed lift \(f|_T\). Its evaluation on \(\partial e\) lies in \(\pi_{d-1}(\Omega\Sigma Y)=A/W\). Naturality identifies it with the projection of the actual \(Y\)-obstruction. Conversely every \(Y\)-map supplies its projected obstruction in this way. Thus the full projected spectrum equals the loop-target spectrum, including its empty case. For \(W=0\) the spectrum is unchanged under the identification of the coordinate groups.

One can compute the loop-target groups by unreduced simplicial suspension. For any finite source \(U\), write \(S^uU=U*S^0\). There is a natural bijection
\[
[U,\Omega\Sigma Y]\ \cong\ [S^uU,S^uY].
\]
Indeed let \(U_+\) be \(U\) with a disjoint basepoint. Then \([U,\Omega\Sigma Y]=[U_+,\Omega\Sigma Y]_*\), and reduced suspension adjunction identifies this with \([\Sigma U_+,\Sigma Y]_*\). The domain \(\Sigma U_+\) is the quotient of \(S^uU\) identifying its two tips. Taking maps into simply connected \(\Sigma Y\), the restriction that both tips take the target basepoint can be imposed by homotopy extension. Any two such maps that are homotopic can also be homotoped relative to the tips, since the two traced loops can be contracted. This identifies the pointed quotient classes with \([S^uU,\Sigma Y]\). Collapsing the arc over a chosen basepoint of \(Y\) gives a homotopy equivalence \(S^uY\to\Sigma Y\). Under the resulting natural identification, the class of \(\eta g\) for \(g:U\to Y\) corresponds to the unreduced suspension of \(g\). The argument is valid for disconnected \(U\). The empty source gives a singleton on both sides.

Apply this to \(B,T,\partial e\). The target \(S^uY\) is \(k\)-connected and the suspended sources have dimension at most \(2k=2(k+1)-2\). The stable algorithm computes their restriction and evaluation homomorphisms with actual simplicial joins and constant-factor size. The coordinates on the oriented \(S^u(\partial e)\) use \(\pi_d(S^uY)\cong A/W\). This completes the affine computation at dimension \(2k\), with full spectrum when \(W=0\).

More generally, the same reasoning gives an affine spectrum in dimension \(d\) whenever for some fixed \(s\ge0\), the stabilization \(Y\to\Omega^s\Sigma^sY\) induces isomorphisms on all \(\pi_i\) through \(d-1\) and \(d-1+s\le 2(k+s)-2\). For \(s\ge1\), reduced suspension of the quotient identifying the two tips of \(S^uU\) gives the cofiber sequence
\[
S^{s-1}\longrightarrow \Sigma^{s-1}(S^uU)\longrightarrow \Sigma^s U_+,
\]
with \(S^uU\) based at one tip. Maps and homotopies on the initial sphere can be made constant since \(\pi_{s-1}(\Sigma^sY)\) and \(\pi_s(\Sigma^sY)\) vanish. Thus the maps into the loop target are calculated by maps from the iterated unreduced suspension of \(U\) into the iterated unreduced suspension of \(Y\). The quotient of each basepoint arc compares unreduced and reduced suspensions as in the one-suspension case. The assumptions identify the obstruction coordinates and place the final mapping-group computation in the stable range.

## Sharpness of the integral Whitehead condition

Suppose \(d=2k\) and \(\beta\ne0\). Set \(G=\pi_k(Y)\), and fix generating lists \(e_i,f_j\) in the first and second copies of \(G\). Begin with a wedge of \(k\)-spheres, including two free spheres for \(u,v\in G\) and marked spheres for the fixed generators. Consider attaching \(d\)-balls testing
\[
\bigl(\beta(u,f_j)\bigr)_j,\qquad
\bigl(\beta(e_i,v)\bigr)_i,\qquad
\beta(u,v),
\]
using the natural Whitehead attaching classes. The first tuple determines \(u\) modulo the left radical and the second tuple determines \(v\) modulo the right radical. Thus the set of these joint values is the graph of the resulting separately nondegenerate pairing on those quotient groups, with each quotient embedded by its displayed tuple in a finite power of \(A\). The graph contains zero. For \(u,v\) with \(\beta(u,v)\ne0\), it contains the tuples for \((u,0)\) and \((0,v)\), but their sum has the first two tuples of \((u,v)\) and final coordinate zero. It therefore fails to be a subgroup, which also excludes it from being an affine coset.

To transfer this witness to the exact simplicial spectrum, replace every attachment by the face-poset cylinder and cone construction described below. Intersect the simplicial obstruction spectrum with the equations fixing all cylinder top-simplex coordinates to zero. A map realizing a vector in this intersection extends across every cylinder, so the map on each outer sphere represents the original evaluated attaching class. Conversely any assignment on the wedge extends across the cylinders using their retractions, and across the lower skeleton of each cone by retracting a punctured cone ball to its boundary. The missing point can be taken in the interior of any cone top simplex.

For each cone ball \(K\), send its obstruction coordinates to their oriented sum. This gives its outer-boundary class. Indeed the \((d-1)\)-skeleton of a \(d\)-ball is \((d-2)\)-connected by relative cellular approximation. The Hurewicz map in degree \(d-1\) identifies the homotopy class of \(\partial K\) in this skeleton with the sum of the classes of the oriented top-simplex boundaries, by the cellular chain identity. Applying the map from the skeleton to \(Y\) gives the claimed sum in \(A\). Consequently the linear image of the zero-cylinder intersection of the simplicial spectrum is exactly the nonaffine graph. If the simplicial spectrum were affine, the intersection and its linear image would be affine. The witness therefore establishes failure of the uniform affine property on simplicial inputs for every nonzero integral first pairing.

## Exact weighted nearest-codeword reductions

For \(A=\mathbb F_p^r\), write the computed affine space as \(b+H\subseteq A^m\). The support cost counts one \(w_e\) precisely when the \(A\)-block at \(e\) is nonzero. To convert this to scalar weighted Hamming cost, choose one nonzero representative from every one-dimensional subspace of \(A^\ast\), and let \(\Phi\) evaluate all of them, block by block. A nonzero vector of \(A\) has exactly \(p^{r-1}\) nonzero evaluations. Indeed \(p^r-p^{r-1}\) nonzero functionals take nonzero values on it, with \(p-1\) representatives in each dual line. Give every scalar coordinate derived from block \(e\) weight \(w_e\). The linear map \(\Phi\) therefore multiplies all weighted support costs by \(p^{r-1}\), and is injective. The resulting nearest-codeword instance uses linear code \(\Phi(H)\) and received word \(-\Phi(b)\). A codeword reports the corresponding residual support and hence a feasible deletion. A deletion set gives a compatible vector by solving the zero restrictions on retained blocks as above. For fixed \(Y,d\) the dual-line block length is constant.

Conversely take a nearest-codeword instance over \(\mathbb F_p\), with code specified by a generator matrix, received word, and nonnegative coordinate weights. Write its residual coordinates as linear equations \(M_i x=b_i\). Choose \(a\in A\) and a linear projection \(\lambda:A\to\mathbb F_p\) with \(\lambda(a)=1\). Start the source with a wedge of \((d-1)\)-spheres, one per variable and a pinned sphere whose prescribed map represents \(a\). For each row attach a \(d\)-ball along the integer linear combination of sphere inclusions with coefficients given by that row and with term \(-b_i\) on the pinned sphere. The disk fills exactly when \(\sum_j M_{ij}g_j-b_i a=0\) in \(A\), where \(g_j\) are the sphere values. Applying \(\lambda\) gives the scalar row equation. Conversely any scalar assignment lifts via \(x_j\mapsto x_j a\), and every scalar row it satisfies fills.

For explicit polynomial simplicial output, realize each sum of sphere inclusions by a connected sum of fixed signed sphere templates. Each template is a simplicial representative of a degree-one map on a sphere, constant at the basepoint on two disjoint small top simplices. Such a template is obtained by collapsing a ball, choosing two disjoint smaller simplices in its interior, and simplicially approximating. The orientation gives the sign. Remove the interiors of suitable constant simplices, glue consecutive boundary spheres with the connected-sum orientation, and map each summand to its named wedge sphere. Collapsing the connecting boundaries to points gives the usual pinch map, so the resulting \((d-1)\)-sphere represents the desired sum. Use a constant attaching template for a sum with no terms. The number of copies is linear in the list of coefficients, since \(p\) is fixed.

For each simplicial attaching map use the order complex of the two nonempty face posets, with mixed comparisons \(\tau_{\mathrm{target}}\le\sigma_{\mathrm{source}}\) when \(\tau\subseteq g(\sigma)\). It retracts to the subdivided target by sending \(\sigma\) to \(g(\sigma)\), since the resulting composite is pointwise below the identity. The induced map on the subdivided source sphere is homotopic to the attaching map. A mixed chain with least source face \(\sigma\) has at most \(\dim\sigma+1\) target faces and \(d-\dim\sigma\) source faces. Cone off the subdivided source sphere at its free end. The resulting gadget has dimension at most \(d\) and is linear in the attaching template size in fixed dimension. Indeed the target faces of a mixed chain lie inside the image of its least source face, and each source chain is contained in a maximal source simplex of bounded dimension. Distinct row gadgets have fresh non-wedge vertices.

Give every top simplex in row gadget \(i\) weight \(w_i\). If the row is satisfied, the full gadget can be filled. If the row is violated, removing the interior of one cone top simplex suffices. The remaining part of that cone lies in a punctured ball that retracts onto its boundary. Conversely, every intact gadget in a feasible deletion implies its scalar row, and every nonintact gadget accounts for deletions of weight at least \(w_i\). The variables for intact scalar rows can be recovered from the deletion set alone by Gaussian elimination. This proves exact equality of costs and the two feasible-solution conversions. The reverse reduction uses only the obstruction group in degree \(d-1\), so it applies to any fixed \(Y\) with the stated group, including beyond the affine upper-bound hypotheses. [Čadek et al., simplicial realization of cell attachments](https://arxiv.org/pdf/1302.2370#page=16)

The converse also works for any nonzero finitely generated \(A\), with \(\mathbb F_p\) a prime quotient. Choose \(\lambda:A\to\mathbb F_p\) onto and \(a\) over \(1\) as before. For each row add a private sphere with value \(s_i\), with coefficient \(-p\) in that row's attachment. A filling still implies the scalar row by applying \(\lambda\). For the converse, lift scalar variables using their integer residue representatives times \(a\). On a satisfied row the integer residual is a multiple of \(p\), and its quotient times \(a\) supplies \(s_i\). The private choices are independent and leave the exact cost proof unchanged.

## Exact finite and integral optimization for rationally split targets

Suppose for a fixed \(Y,d\) there is a finite congruence comparison
\[
\eta:Y\longrightarrow Q=B_{\mathbb Z}\times_{B_m}E
\]
that is \(d\)-connected, where \(B_{\mathbb Z}=\prod_{2\le j<d}K(L_j,j)\) is in the integral cocycle model, \(B_m\) uses the same groups modulo \(m\), and \(E\to B_m\) is a fixed degreewise finite Kan fibration. The fixed rationally split comparison is supplied by finite-coefficient descent and fiberwise Postnikov truncation. In particular this applies when the rational first Whitehead pairing vanishes at \(d=2k\). A continuous extension in dimension at most \(d\) is equivalent to an exact simplicial extension of the compared boundary map into \(Q\), by connectivity, the Kan lifting property, and homotopy extension. To use ordered simplicial-set models for abstract simplicial complexes, fix a vertex order on \(Y\) and order the vertices of \(S\) first by their images under \(f\), breaking ties arbitrarily. Extend that order to \(X\). Then \(f\) is order preserving, and the original top simplices and weights give the cost.

Choose a face-compatible \(E\)-labelling on the required lower skeleton \(B=X^{(d-1)}\) extending the prescribed labels on \(T=S\cap B\). The projection of each label to \(B_m\) determines residue cochains on \(B\). For a fixed labelling, write each integral lift as \(c_j=r_j+m z_j\) on the \(j\)-simplices, with fixed residue representatives \(r_j\). Enforcing the integral cocycle equations on \(B\) and the prescribed restriction on \(T\) gives an integer affine solution set, which is empty or has an offset and a basis of its translation lattice, computable by integer linear algebra.

Each eligible \(d\)-simplex has a fixed Boolean test on its boundary \(E\)-labels. The test asks whether there is an \(E\)-label for the full simplex which gives those boundary labels and the required residue simplex in \(B_m\). The residue simplex is forced by the lower cochains because all their degrees are below \(d\). The remaining integral condition on that simplex is precisely \((\delta c_{d-1})(e)=0\) in \(L_{d-1}\), since cocycle conditions in every lower degree are already tested on \(B\). If \(e\) lies in the marked subcomplex, both tests succeed with the prescribed \(f\) data. Two distinct top simplices can select their labels independently once their common lower labels and cochains have been fixed.

Thus for this lower labelling the exact cost is the total weight of simplices failing the finite test plus the smallest weighted support of the integral residual vector \(\bigl((\delta c_{d-1})(e)\bigr)_e\) restricted to the simplices passing the finite test. Those residual vectors form an affine coset, as the linear image of the compatible integral affine set. Minimizing over lower labellings is an exact finite and integral optimization description of the problem. The instance is infeasible if all the lower labellings have empty integral affine sets. There is a polynomial-size constraint formulation with one fixed finite label alphabet, integer cochain variables, hard lower compatibility, and the conjunction of the finite test and the integral residual equation as the soft condition at each top simplex. When every \(L_j=0\), the description is a pure finite-domain weighted constraint satisfaction problem. Its hard relations check lower faces and prescribed markings, and each top simplex has one soft boundary relation for admitting an \(E\)-label.

The affine spectra and equivalences above are written proofs. Their computational claims refer to the stated finite group presentations, linear algebra, and fixed finite label tables.

# Exact realization of finite constraints by Whitehead products

**Theorem.** Fix $k\ge2$ and a finite $(k-1)$-connected simplicial complex $Y$ with a nonzero pairing
$$
B\colon\pi_k(Y)\times\pi_k(Y)\longrightarrow\pi_{2k-1}(Y),
\qquad
B(u,v)=[u,v].
$$
There is one fixed finite simplicial complex $A$ and one fixed simplicial map $f:A\to Y$ with the following property. Given a finite-domain constraint instance, construct in polynomial time a finite simplicial complex $X\supseteq A$ of dimension at most $2k$, with one distinct marked top simplex for each constraint. Write $L$ for $X$ with the interiors of all marked simplices omitted. For every subset $F$ of the constraints, $f$ extends continuously over $L$ with the marked simplices of $F$ restored if and only if the constraints in $F$ are simultaneously satisfiable.

Moreover, the minimum number of deletions among *all* open $2k$-simplices outside $A$, keeping their boundaries, equals the minimum number of violated constraints. For nonnegative rational constraint weights, assigning that constraint's weight to each eligible simplex in its block gives exact equality of the two weighted minima. Every source assignment constructs an extension upon omission of the marks of its violated constraints. An extension after arbitrary deletions determines an assignment satisfying every untouched block. When the map is given as an explicit simplicial representative on a refinement, the assignment is recoverable in polynomial time in that representation. A fixed finite template gives linear-size output, and a supplied relation can have any arity when given by a table or by a Boolean circuit on the label bits.

The hypothesis permits both torsion and nontorsion Whitehead products. The construction applies to the specific torsion target with $\pi_2=(\mathbb Z/2)^2$ and $\pi_3=\mathbb Z/2$, and to the integral Whitehead square of $S^2$. The original fixed-target extension construction represents quadratic equations by attaching spheres. The present result preserves every constraint subset and the numeric loss, and uses one simplex to decide the output of a whole private circuit. [Čadek–Krčál–Matoušek–Vokřínek–Wagner, §5](https://arxiv.org/abs/1302.2370)

## An arithmetic interpretation with pinned generators

Write $U$ and $V$ for the two copies of $\pi_k(Y)$ modulo the left and right radicals of $B$. Their induced pairing, still denoted $B$, has zero radicals. The two groups are finitely generated abelian, since the homotopy group is finitely generated. Choose generators $e_i$ for $U$ and $f_j$ for $V$. Each generator is represented by a fixed based map of a $k$-sphere to $Y$. On a wedge of these pinned spheres, these maps form part of the fixed prescribed map. The values of $B$ are independent of representatives in the radical quotients.

Consider the ring
$$
\mathcal R=\{(P,Q)\in\operatorname{End}(U)\times\operatorname{End}(V):
   B(Pu,v)=B(u,Qv)\text{ for all }u,v\},
\qquad
(P,Q)(P',Q')=(PP',Q'Q).
$$
Composition in the second coordinate is reversed because $B(PP'u,v)=B(u,Q'Qv)$. Addition is coordinatewise. Each adjoint is determined by the other through nondegeneracy. The additive group $\mathcal R$ is finitely generated, since the two endomorphism groups are finitely generated abelian and $\mathcal R$ is an additive subgroup. Its center $C$ is a nonzero commutative ring with identity, since $(1_U,1_V)$ is nonzero by $B\ne0$. The use of rings of scalars and their equational interpretations in bilinear maps has a broader algebraic precedent. [Garreta–Miasnikov–Ovchinnikov](https://arxiv.org/abs/1805.02573)

Represent a prospective ring element by a tuple $u_i\in U$, $v_j\in V$. The equations
$$
B(u_i,f_j)=B(e_i,v_j)\qquad(\text{all }i,j)
\tag{1}
$$
force unique endomorphisms $P,Q$ with $Pe_i=u_i$ and $Qf_j=v_j$. Indeed, if $\sum_i a_i e_i=0$, then every $f_j$ pairs to zero with $\sum_i a_i u_i$ by (1), so the latter sum is zero by nondegeneracy. The same argument applies to relations among the $f_j$. The resulting endomorphisms are adjoints since (1) holds on generators. Conversely, an adjoint pair satisfies (1).

For each member $(R,S)$ of a fixed finite additive generating list of $\mathcal R$, also require
$$
B\!\left(\sum_h r_{hi}u_h,f_j\right)=B(u_i,Sf_j),
\qquad
Re_i=\sum_h r_{hi}e_h.
\tag{2}
$$
Express the fixed vector $Sf_j$ as an integral linear combination of the pinned $f_\ell$. The left-hand side of (2) is $B(PR e_i,f_j)$ and the right-hand side is $B(RP e_i,f_j)$. Nondegeneracy gives $PR=RP$, and uniqueness of the second adjoint gives commutation of the pairs. Commutation with the additive generators gives commutation with all of $\mathcal R$. Thus (1)–(2) characterize precisely the wire encodings of $C$.

For an encoded element $x\in C$, denote the left and right generators' images by $u_i^x$ and $v_j^x$. Addition and multiplication are expressed by
$$
\begin{aligned}
z=x+y&\quad\Longleftrightarrow\quad
B(u_i^z,f_j)=B(u_i^x,f_j)+B(u_i^y,f_j) \quad(\text{all }i,j),\\
z=xy&\quad\Longleftrightarrow\quad
B(u_i^z,f_j)=B(u_i^y,v_j^x) \quad(\text{all }i,j).
\end{aligned}
\tag{3}
$$
In the second formula the right side equals $B(P_xP_y e_i,f_j)$. The equivalences follow because the left endomorphism determines the pair. Constants $0,1$ use images of the zero and identity endomorphisms, and subtraction uses the corresponding signs in (3). Each resulting group equation is a sum of a bounded number of signed Whitehead products, with the bound fixed by $Y$.

## Boolean readout by a single product

There is a nonzero idempotent $e\in C$ minimal with respect to $a\le b$ defined by $ab=a$ for idempotents. To see this, start from $1$ and suppose there is an infinite strict descent $e_1>e_2>\cdots$. The ideals $C(1-e_i)$ would then strictly increase. Inclusion follows from $(1-e_{i+1})(1-e_i)=1-e_i$. If $1-e_{i+1}$ belonged to $C(1-e_i)$, multiplication by $e_i$ would give $e_i-e_{i+1}=0$, contradicting strictness. An ascending chain of additive subgroups of the finitely generated abelian group $C$ stabilizes. Consequently a minimal nonzero $e$ exists. For any idempotent $x\in C$, the product $ex$ is an idempotent below $e$, and hence $ex=0$ or $ex=e$. Decode $x$ as bit $0$ or $1$ respectively.

On an idempotent input, $1-x$ is idempotent. Two idempotents $x,y$ have idempotent product $xy$, and $x+y-xy=1-(1-x)(1-y)$ is idempotent as well. Their decoded bits are NOT, AND and OR of the inputs, since multiplication by $e$ is a ring map $C\to eC$ with identity $e$ in the codomain. Thus any Boolean circuit runs on encoded idempotents by (3). One may enforce OR directly by summing its three terms in each equation of (3). The gate for $x^2=x$ forces the input wire to be idempotent. Instantiating the bit $0$ by $0_C$ and the bit $1$ by $1_C$ realizes every ordinary bit assignment.

Since $e\ne0$, its left endomorphism $P_e$ is nonzero. Choose $i_*,j_*$ with $B(P_e e_{i_*},f_{j_*})\ne0$, using the generating lists and nondegeneracy. Add to $A$ one more fixed sphere with class lifting $t_*=Q_e f_{j_*}$ in $V$. The readout of an idempotent output wire $z$ is the single equation
$$
B(u_{i_*}^{z},t_*)-B(e_{i_*},t_*)=0.
\tag{4}
$$
Its left term before subtraction equals $B(P_e P_z e_{i_*},f_{j_*})$, and its fixed right term equals $B(P_e e_{i_*},f_{j_*})\ne0$. Equation (4) therefore holds exactly when $ez=e$, which is exactly decoded acceptance.

## From relations to private circuits

Number a nonempty domain by $0,\ldots,q-1$. Use $\lceil\log_2 q\rceil$ shared wire tuples per source variable. Decode an idempotent bit string as its binary number if this number is less than $q$, and as $0$ otherwise. This is a total surjection. For $q=1$ the unique empty word suffices.

For each constraint, use its own circuit testing the relation on the decoded input labels. Given the list of accepted tuples, take the OR over the list of the AND of each tuple's coordinate equality tests. Equality to a nonzero label is a bit comparison with its binary word. Equality to label zero is the test that the word is zero or at least $q$. These are Boolean circuits of size polynomial in the relation table and label description. Empty relations use the constant false circuit and nullary relations use the appropriate constant. When a predicate circuit is supplied on canonical words, prepend the comparison with $q$ and replace every out-of-range input word by the zero word. This gives the circuit on the total decoding.

All equations for internal wires, gates, input idempotence and input membership in $C$ belong to this constraint's private block. An occurrence of a shared wire is checked by a fresh copy of (1)–(2) and the idempotence equations inside that block, using the same shared spheres. In particular no deletable equation forces a shared precondition for several blocks. The circuit can be completed for every actual source labeling by taking the chosen bit encodings and evaluating each private wire. For any satisfying structural assignment, the bits decoded from a given shared tuple are the same in every block that uses it. The sole test for satisfaction of the source constraint is (4) in that block.

## Simplicial blocks and deletion accounting

Take the wedge of the pinned spheres, shared wire spheres and private wire spheres, with all dimensions equal to $k$. Every pin has a fixed based simplicial representative after choosing a sufficiently fine fixed triangulation of the $k$-sphere. Every group equation above has an attaching map from a triangulated $(2k-1)$-sphere into the subwedge of its indicated variables and pins. It represents the signed sum of the corresponding Whitehead products of sphere inclusions. Since each equation has bounded size, finitely many templates suffice. They are obtained by simplicial approximation of the based products and sums, with variable occurrences substituted by the corresponding wedge inclusions. Repetitions simply fold wedge summands. The map on the wedge assigns an element of $\pi_k(Y)$ to each free sphere. Naturality and bilinearity make the composite with each attaching map represent exactly the corresponding group expression. Thus the composite is null-homotopic precisely when the equation holds. [Čadek–Krčál–Matoušek–Vokřínek–Wagner, §§4–6](https://arxiv.org/abs/1302.2370)

For each attaching map $g:S\to W_0$, use the order complex on the disjoint union of the two nonempty face posets. Keep the internal orders and place $\tau\in W_0$ below $\sigma\in S$ exactly when $\tau\subseteq g(\sigma)$. The order map fixing target faces and sending $\sigma$ to $g(\sigma)$ retracts the cylinder to the subdivided target subwedge. Its composite with inclusion is pointwise below the identity, giving a homotopy relative to that subwedge. On the subdivided source sphere the retraction represents $g$ up to the natural subdivision identification. In a mixed chain with smallest source face of dimension $j$, there are at most $j+1$ target faces and $2k-j$ source faces, so the dimension is at most $2k$. Cone off the private subdivided source sphere. This gives a triangulated PL $2k$-ball. The cylinder and ball for a full equation block allow extension exactly when its equation holds. A fixed simplicial last-vertex map on the pinned wedge subdivision supplies the prescribed simplicial map in the output.

Each constraint block consists of its private wire spheres and these equation complexes, touching other blocks only along the pinned and shared wire spheres of dimension $k$. Mark an arbitrary top simplex in the ball of (4). If its open interior is omitted, any map on the attaching boundary fills the remainder of the ball. Indeed choose an interior point of that simplex. In a PL identification with the standard ball, radial projection from that point retracts the punctured ball to its boundary. The remaining subcomplex lies in the punctured ball. Its boundary map therefore extends over the remaining subcomplex.

A labeling satisfying $F$ extends over all structural equations and the balls of (4) for the constraints in $F$. For other constraints omit their marks and use the punctured-ball filling when their readout is false. Conversely, an extension with marks of $F$ restored satisfies every structural equation and the readout of each restored block. The decoded bits supply a single assignment satisfying $F$. This also proves all instances are feasible after deleting marks of all constraints.

For arbitrary top-simplex deletions, call a block touched when any of its top simplices was deleted. Top simplices lie in unique blocks because their overlap has dimension $k$. An extension forces the equations of every untouched block, including its readout. Each variable incident to an untouched block has consistent decoded bits, and every other variable may receive an arbitrary label. The assignment can violate only touched constraints, and their number is at most the number of deleted simplices. With weights, the sum of their weights is at most the total deletion cost because every top simplex in a block has that block's weight. The forward omission of the marks of the violated constraints attains the reverse inequality. The shared subwedge can be assembled once, and each template is attached along its bounded-size input subwedge. This gives the stated size bounds.

## Witnesses, valued costs, and paired promises

A source assignment yields maps from fixed templates. Use fixed representatives of the classes for $0_C$ and $1_C$ on wire spheres, followed by local calculations in Boolean circuits. For each fixed structural equation template there are finitely many such input states. Choose a fixed null-homotopy whenever its evaluated class vanishes, using the common boundary maps. Puncture the marked ball for each violated readout. Apply relative simplicial approximation to each fixed continuous filling on a ball or punctured ball, preserving its already piecewise-linear boundary map. Choose compatible fixed boundary refinements for the finitely many templates. This gives a polynomial-size piecewise-linear description of an extending map, with subdivision allowed and the prescribed map kept on $A$. A supplied simplicial extension on an explicit refinement can be decoded by computing the homology class of the map on each shared $k$-sphere. Hurewicz gives $\pi_k(Y)\cong H_k(Y;\mathbb Z)$ under the connectivity hypothesis. The radical quotients and the endomorphism $P_e$ use fixed finitely generated abelian group presentations. A wire that validates in an untouched block is decoded by applying $P_e$ to its left generator images and comparing with zero or the images of $P_e$. These calculations take polynomial time in the explicit witness. For a Unique Games input, a deletion set alone also permits recovery by propagating permutations on the untouched graph. The general theorem uses an extending-map witness for recovery on arbitrary CSPs.

For a nonnegative finite-valued cost table with positive values $c_1<\cdots<c_t$, set $c_0=0$. Replace it by the predicates $\operatorname{cost}\le c_{j-1}$ with penalties $c_j-c_{j-1}$, for $1\le j\le t$. A tuple of cost $c_\ell$ violates exactly the first $\ell$ of these predicates, whose penalties sum to $c_\ell$. Apply the weighted construction to these predicates. This preserves every assignment's total cost in the canonical marked deletion construction and preserves the minimum against arbitrary deletions. Unit-weight blocks can replace integer weights by repetition when their total is polynomial in the source encoding.

For a promise CSP with templates $\mathcal A,\mathcal B$ and a specified homomorphism $\varphi:\mathcal A\to\mathcal B$, use common domain $D=A_{\rm lab}\sqcup B_{\rm lab}$ and projection $\pi:D\to B_{\rm lab}$ equal to $\varphi$ on the first part and the identity on the second. Use two tests per occurrence. The strong test accepts the tuples in the relation of $\mathcal A$ on the first part. The weak test accepts the inverse image under $\pi$ of the relation of $\mathcal B$. The homomorphism implies that every strong tuple is weak. Take a domain restoring all weak marks, and a nested larger domain also restoring all strong marks. Extension on the smaller domain is equivalent to $\mathcal B$-satisfiability. Extension on the larger is equivalent to $\mathcal A$-satisfiability, taking arbitrary labels from $A_{\rm lab}$ for isolated variables. A witness on the smaller domain decodes a $\mathcal B$-assignment by applying $\pi$. This gives simultaneous soundness and completeness for the two promise cases. [Barto–Bulín–Krokhin–Opršal, promise CSP formulation](https://arxiv.org/abs/1811.00970)

Every robustness statement above concerns weights or deletion counts at constraint blocks. An extension after $b$ arbitrary eligible deletions yields a labeling violating at most $b$ unit-weight constraints. The marked satisfaction score is $1-D/m$ for $m$ unit-weight constraints and optimal loss $D$. The factor for maximizing the fraction of all simplices retained is a different objective; the circuit has additional structural simplices. The homotopy and circuit arguments here are written proofs.

## Parsimonious quotient assignments and partition polynomials

Suppose the nonzero pairing has finite image. Then $U,V$ are finite, since the maps sending $u$ to the list of all $B(u,f_j)$ and $v$ to the list of all $B(e_i,v)$ are injective with finite codomains. A quotient assignment records one value in $U$ for each left wire sphere and one value in $V$ for each right wire sphere. It counts these tuples once regardless of the choice of representative in $\pi_k(Y)$ or of fillings across attaching balls.

Use canonical bit wires for this construction. In addition to (1)–(2), impose $w^2=w$ and $ew=w$. These equations force $w\in\{0,e\}$ by minimality of $e$. The constant $e$ has fixed generator images, so equations with $e$ use integer combinations of the pinned generators. For each source variable use $q$ canonical bit wires and impose that their sum is $e$ and that their pairwise products vanish. At most one bit can equal $e$, because $e^2=e\ne0$. At least one equals $e$, because their sum is $e$. Thus each label determines exactly one input tuple and vice versa. Include these structural validators in the common domain $L$, also for isolated variables.

Run each private circuit in $\{0,e\}$, using $e-w$ for NOT, $ww'$ for AND, and $w+w'-ww'$ for OR. For typed wires, every gate forces its output element uniquely by (3), and that element determines its entire generator tuple. All constant wires are similarly fixed. Consequently taking the input labels gives a bijection from the quotient assignments satisfying the structural equations and the restored readouts to the source labelings satisfying the corresponding selected constraints. This is a parsimonious count of finite quotient assignments. It counts each such tuple independently of any continuous realization choices or choice of deletions. Finite pairing and ring tables allow verification of a tuple in polynomial time for fixed $Y$.

The same bijection preserves formal monomials. For example, give soft constraint $i$ a formal variable $z_i$ and multiply a quotient assignment's weight by $z_i$ precisely when its readout would fail if restored. The partition polynomial is exactly
$$
Z(\mathbf z)=\sum_a\ \prod_{i\colon\,R_i(a)\ {\rm false}}z_i,
$$
where $a$ ranges over source labelings satisfying any fixed hard constraints. Each source labeling contributes exactly its monomial once. For integer costs $c_i$ given as tables, apply the threshold decomposition and substitute $z_i^{c_j-c_{j-1}}$ at threshold $j$ for constraint $i$. The resulting exponent of $z_i$ equals the cost of that labeling at constraint $i$. The formal monomial formula records multiplicities by quotient assignments even when two labelings have the same cost.

For a permanent polynomial, take $n$ row variables with domain $[n]$ and hard pairwise inequality constraints. The surviving labelings are bijections $\sigma:[n]\to[n]$. For each $(i,j)$, add an auxiliary marked unary readout testing whether row $i$ has label $j$. Leave those readouts optional and give a quotient assignment a factor $t_{ij}$ when that readout accepts. There is one such accepted unary readout for each row. The partition polynomial is exactly $\sum_{\sigma\in S_n}\prod_i t_{i,\sigma(i)}$. Hence these fixed-target quotient partition polynomials include the permanent family and yield VNP-hardness under polynomial projections over coefficient fields of characteristic different from two, by Valiant's permanent theorem. The coefficient field for this formal polynomial can be chosen independently of the torsion in the fixed target. [Valiant, Completeness Classes in Algebra](https://doi.org/10.1145/800135.804419)
## The sphere and torsion examples

For $Y=S^2$, bilinearity gives $B(x,y)=xy[\iota,\iota]$ with $[\iota,\iota]$ of infinite order. The adjoint ring consists of pairs of equal integer scalars, so $C=\mathbb Z$ and $e=1$. The gate construction thus runs in integer arithmetic with idempotence forcing bits. The integral nonnegative constraint encoding for $S^2$ combined all terms into one quadratic attachment. The present construction uses local quadratic gate attachments and one marked readout, and the same method also applies in finite characteristic.

For the target with $U=V=(\mathbb Z/2)^2$ and the nonsingular pairing $B((x,y),(z,w))=xw+yz$ in $\mathbb Z/2$, let $J$ be the matrix interchanging the two coordinates. Every matrix $P$ has the unique adjoint $J^{-1}P^\mathsf{T}J$. The adjoint ring is isomorphic to $M_2(\mathbb F_2)$ through the first coordinate, its center consists of scalar matrices, and $C=\mathbb F_2$. This recovers the binary gate structure in that target.

## Other attaching degrees and the zero pairing

The arithmetic construction uses a nonzero bilinear operation of finitely generated abelian groups. If a finite simply connected $Y$ has a nonzero Whitehead pairing $\pi_a(Y)\times\pi_b(Y)\to\pi_{a+b-1}(Y)$ with $a,b\ge2$, put dimension $a$ on left spheres and dimension $b$ on right spheres. The same equations are realized by balls in dimension $a+b$. The marked subsets and weighted costs have the same exact correspondence. Decoding is computable for explicit refinements using homotopy group algorithms, while the polynomial witness-recovery bound above uses the first-degree Hurewicz isomorphism. [Filakovský–Franek–Wagner–Zhechev, effective representatives of homotopy classes](https://arxiv.org/abs/1706.00380)

At dimension $2k$, the nonzero first pairing gives universal exact realization as proved above. If the first pairing is zero, ordinary relative extension through that dimension is polynomial-time by suspension and the stable-range extension algorithm. In fact suspension is injective on $\pi_{2k-1}(Y)$ when its Whitehead kernel is zero. A suspended extension lifts up to homotopy on the lower skeleton by Freudenthal connectivity, and injectivity makes each remaining top boundary null. Therefore a polynomial-size, polynomial-time all-subset realization of 3-SAT into such a target would put 3-SAT in P by restoring every mark. This concerns the full-subset realization property, which is stronger than hardness of minimizing the number of deleted simplices. [Kawamura, Theorem 2.1](https://www.impan.pl/shop/en/publication/transaction/download/product/88471#page=2) · [Čadek et al., Theorem 1.4](https://arxiv.org/pdf/1211.3093#page=5)

# A sharp face-incidence threshold for localizing primary obstructions

## Statement

For a finite simplicial pair $B\subseteq X$ of dimension at most $d$, a finitely generated abelian local coefficient system $\mathcal A$, and a top cochain $c\in C^d(X,B;\mathcal A)$, consider
$$
\min_{u\in C^{d-1}(X,B;\mathcal A)}
\sum_{\sigma\notin B,\ \dim\sigma=d} w_\sigma\,\mathbf 1[(c-\delta u)_\sigma\ne0],
\qquad w_\sigma\ge0.
$$
The weights are rational. Use explicit fixed group presentations and transport matrices. An editable facet is a $(d-1)$-simplex outside $B$. The relevant incidence counts are its numbers of incident eligible $d$-simplices.

1. With incidence at most two, the optimum is polynomial-time computable, including arbitrary weights and local coefficients. Each component of the graph of two-sided editable facets either has zero residual class or needs support on just its cheapest eligible simplex. A component with an editable boundary facet always has zero residual class.
2. For every fixed $d\ge2$ and every prime $p$, with coefficients $\mathbb F_p$, incidence at most three already realizes nearest codeword with exact unweighted cost. This holds with bounded vertex degree depending only on $d$ and with the whole $(d-2)$-skeleton prescribed. Every fixed approximation factor is NP-hard.
3. For every fixed even $d\ge2$, the same hardness holds for deletion of top simplices to admit a nowhere-zero section of an explicitly prescribed oriented rank-$d$ real bundle, even for pullbacks of the single bundle $TS^d$. On incidence-two sources the primary obstruction problem for these bundles is polynomial-time.

The threshold refers to top-degree support and to editable facets. It gives a geometric separation without changing the coefficient group or the objective.

## Why two incidences suffice for a polynomial algorithm

Regard eligible top simplices as graph vertices. An editable facet incident to two top simplices contributes a column with two entries, each an isomorphism of fibers, including the incidence sign. Equivalently its column imposes the relation identifying the two vertex fibers by one signed transport. At an editable facet incident to just one top simplex, its column eliminates that entire vertex fiber. Facets with no incidence are immaterial.

In each graph component, use the relations of a spanning tree to identify all vertex fibers with a root fiber. Non-tree edges impose the relations $x-hx$ for the resulting signed cycle transports $h$. If there is a one-sided editable facet the quotient group of the component is zero. Otherwise the quotient is the root fiber modulo the subgroup generated by these relations. Both the quotient computation and the test on the image of $c$ use integer linear algebra in finitely generated abelian groups. These computations need only the given transport matrices and do not enumerate walks.

Tree columns can cancel entries outside any chosen vertex, by successively eliminating leaves rooted at that vertex. The quotient is generated by the image of that one vertex fiber, so a nonzero quotient class has a representative on any chosen vertex and no representative with empty support. A zero quotient class has a zero representative. This proves the weighted optimum formula and supplies a cochain certificate by solving the corresponding integer system. For a triangulated manifold with no prescribed data and constant coefficients, this reduces to the top-degree orientation and component formulas. The related codimension-one *homology* problem instead uses the transposed incidence on a dual graph. [Manifold duality](ManifoldDuality.md)

## A bounded-occurrence linear system without loss distortion

Start with an arbitrary linear system over $\mathbb F_p$ and count unsatisfied rows. Write coefficients as short signed sums of units since $p$ is fixed. For a long row introduce private partial sums, imposing the recurrence with rows of arity at most three and checking the final sum against its right side. For any original variable values, the recurrences can all be made true, leaving at most the last row false. If the original row is false, every allocation of its private values must violate at least one row. Thus the minimum violation count is unchanged.

Next replace the occurrences of each variable by distinct terminal variables and add equality rows along the following graph. For $t\ge2$ terminals, each terminal has two private rooted binary trees, with one leaf in each tree for each other terminal. Join the matching leaves for pairs of terminals, separately for the two tree copies. A root joins its terminal by one edge. For $t=1$ add no graph. Every nonterminal has degree at most three, and each terminal has two equality edges and one original occurrence. Every row has arity at most three and every variable has at most three occurrences. All nonzero coefficients are $1$ or $-1$. The graph size is $O(t^2)$.

For any matching of terminal pairs, route two paths per pair using its corresponding trees and matched leaves. These paths are edge-disjoint because every terminal is used by at most one pair and its two trees are separate. If $T$ terminals differ from a plurality label, there is a matching of unequal labels of size at least $\min(T,\lfloor t/2\rfloor)$. When the plurality occupies at least half the terminals, pair every other terminal to it. Otherwise arrange equal labels in consecutive blocks, each of size at most $\lfloor t/2\rfloor$, and pair positions $i$ and $i+\lfloor t/2\rfloor$ for $1\le i\le\lfloor t/2\rfloor$. Each routed path has an unsatisfied equality, giving at least $2\min(T,\lfloor t/2\rfloor)\ge T$ distinct violations. Rounding the whole equality graph to the plurality removes these violations and can create at most $T$ violations in original occurrence rows. Each unchanged terminal keeps its original label, and each changed terminal occurs in one such row. Thus rounding does not increase total cost. Conversely, equal labels on the copies extend any original assignment at its exact cost. This argument works over any additive group, including $\mathbb Z$.

## Turning the sparse system into relative cohomology

For each row construct a triangulated oriented $d$-ball with one boundary facet per occurrence. Call these the port facets. Choose the ports with disjoint vertex sets and separated so that a simplex of the boundary meets the vertices of at most one port. This is possible with a fixed template for each of zero, one, two or three ports by choosing separated neighborhoods on a subdivided boundary sphere and coning it. Each row uses different terminal variables at its ports. For a variable with two or three occurrences, identify its ports by vertex bijections, arranging their orientation signs to give the specified $+1$ or $-1$ incidences. A variable with one occurrence leaves a single port. All nonport boundary facets and the entire $(d-2)$-skeleton are included in $B$. All other facets remain editable.

No vertex occurs in two different ports of a row ball. No simplex can meet two port-vertex sets, so gluings introduce exactly the intended common port faces. In particular the quotient is a simplicial complex. Each port facet has as many incident top simplices as the corresponding variable has occurrences, hence at most three. The other editable facets are interior to their own row ball and have incidence two. Each vertex belongs to at most three fixed-size row templates, giving a uniform bound on its degree.

Put the row's constant on one oriented top simplex in that ball, and zero on the others. Sum the cochain coefficients on all consistently oriented top simplices in each ball. Interior facet columns cancel in this sum. The contribution of the ports is precisely the signed linear form in the row variables. Therefore a violated row forces at least one residual top simplex of support in its ball. Conversely, once the port values are chosen, the connected internal dual graph routes all residual coefficients in the ball to one chosen top simplex by its interior facet columns. This gives exactly one support entry if the row is violated and none otherwise. The support optimum is precisely the system's minimum violation count, with no scaling.

Write an affine code as $t+\operatorname{im}M$ and use the rows of $Mx=-t$. The number of violated rows is the Hamming weight of $t+Mx$. The exact constructions above therefore transfer the deterministic NP-hardness of every fixed approximation factor for nearest codeword over each fixed $\mathbb F_p$, including positive-optimum instances. The NP upper bound for the budget question comes from Gaussian elimination on the retained top rows. [Bhattiprolu–Guruswami–Ren, Theorem 4 and Proposition 13](https://eccc.weizmann.ac.il/report/2025/029/download/)

## Turning the obstruction into a section problem

For an oriented rank-$d$ real vector bundle on a $d$-complex, the unit-sphere fiber is $S^{d-1}$. A prescribed section over $B$ extends over the lower skeleton. Fix such an extension. The boundary degrees on top simplices give the relative Euler cochain. Changing the section on an editable facet relative to its boundary changes its class by an arbitrary element of $\pi_{d-1}(S^{d-1})=\mathbb Z$, and changes the list of top degrees by the corresponding coboundary. Conversely, any two lower-skeleton sections are homotopic over the $(d-2)$-skeleton relative to $B$, by connectivity of the fiber. Align there by the homotopy extension property for sections and compare degrees on the facets. Hence the full set of residuals is exactly the relative Euler cochain coset. A retained top simplex fills precisely when its residual degree is zero. This proves the reduction to the cochain problem, with the exact deletion cost. The same primary-obstruction argument gives the local-coefficient version for nonorientable bundles and higher-connected fibers with abelian first obstruction group. [Hatcher, Vector Bundles and K-Theory, Euler obstruction](https://pi.math.cornell.edu/~Hatcher/VBKT/VB.pdf#page=109)

For the hardness construction, fix an odd prime $p$. Replace every row $\sum_j a_{ej}x_j=b_e$ over $\mathbb F_p$ by the integer row
$$
\sum_j a_{ej}z_j-p\,s_e=2b_e
$$
with a private slack $s_e$. Reducing modulo $p$ and dividing by $2$ recovers every intact field row. Conversely choose $z_j$ twice an integer representative of the corresponding field value and use the integer slack whenever the field row is true. This preserves the exact cost. Apply the sparse arity and occurrence constructions over $\mathbb Z$. All right sides remain even.

Before the final realization, form a map $X\to S^d$ that collapses the entire $(d-1)$-skeleton to a point and has degree $b/2$ on any designated top simplex assigned integer right side $b$. It is based on each top-cell boundary, so the pieces glue. All degrees used are uniformly bounded because $p$ is fixed. This map has a constant-size relative simplicial template per simplex after compatible fixed subdivisions. Mark the constant unit section on $B$ in the fiber over the basepoint. The Euler cochain of the pullback of $TS^d$, with this lower-skeleton section, equals the chosen cochain because $e(TS^d)$ evaluates to $2$ for even $d$. The simplicial model can keep the original base complex and give the classifying map as a map on its separate fixed refinement. If the refined base is used for deletion, the sum of the relative Euler cochain over each old cell is its prescribed Euler number, by naturality and the fundamental chain of the old cell. Use the internal dual tree argument to concentrate residuals. A subdivided editable facet has many columns and their signed sum supplies the old facet variable. Each finer simplex still has incidence at most three across old facets and two in an old cell interior. Both conventions give the original exact cost. This realizes unweighted nearest codeword on nowhere-zero-section deletion for a single fixed bundle model in each fixed even dimension.

# Dual incidence, localization, and deletion on manifolds

Fix an integer $n\ge2$. The dual graph of a triangulated $n$-manifold has one vertex per top simplex and one edge for each facet shared by two top simplices. Coherent orientations make the cellular boundary from top simplices to facets the transpose of the dual graph incidence. A local system inserts transports into the same formula. This gives two different optimization problems, depending on whether the residual is supported on facets or on top simplices.

**Theorem.** The following statements hold for fixed $n$.

1. Weighted codimension-one homology localization with coefficients in an abelian local system is exactly a minimum-violation affine game on the dual graph. The correspondence preserves costs and reconstructs solutions.
2. In every dimension $n\ge2$, every finite permutation game has an exact unweighted realization as a flat cover over a closed orientable simplicial $n$-manifold, with compatibility tested across all dual edges. The count of incompatible facets is minimized at exactly $r_n$ times the minimum input violation count, for a fixed constant $r_n$. For affine games the realization is also a codimension-one homology localization instance with local coefficients. These realizations use $O(|V|+|E|)$ simplices with uniformly bounded vertex degrees. The same constructions support nonnegative weights.
3. Weighted primary top-simplex deletion for a fixed $(n-2)$-connected finite target is polynomial-time on oriented triangulated $n$-manifolds for $n\ge3$. It remains polynomial-time for every fixed simply connected finite target when the prescribed map includes the $(n-2)$-skeleton. The minimum cost is explicit in terms of sums of obstructions over connected components of a relative dual graph. The underlying routing formula also holds for twisted abelian graph incidence.

## Codimension-one localization is an affine game

Let $M$ be a closed oriented triangulated $n$-manifold. Let $\mathcal A$ be an abelian local system (fibers at simplex barycenters, with transport along paths) and let $D$ be an $(n-1)$-cycle with these coefficients. Give each facet $F$ a nonnegative weight $w_F$. Orient the top simplices coherently and orient each facet separately. Let $\sigma_+(F)$ and $\sigma_-(F)$ be the two top simplices with positive and negative incidence with $F$. Write $T_{\sigma,F}$ for transport within the simplex from its barycenter to the barycenter of $F$. If $x_\sigma$ is the coefficient of a top chain $B$, then
$$
(D+\partial B)_F=D_F+T_{\sigma_+,F}x_{\sigma_+}-T_{\sigma_-,F}x_{\sigma_-}.
$$
This coefficient vanishes exactly when
$$
x_{\sigma_-}
=T_{\sigma_-,F}^{-1}T_{\sigma_+,F}x_{\sigma_+}
+T_{\sigma_-,F}^{-1}D_F .
$$
Thus weighted support minimization over homologous representatives equals weighted minimum violations of these affine edge constraints. The equality holds for each chain and labeling, and all representatives arise. A witness chain $B$ can also be computed from a representative over a fixed finite group or a finitely generated abelian group with explicit linear transports, by solving the displayed linear equations with right side $(C-D)_F$. For a manifold with boundary, a boundary facet instead gives a unary constraint on its sole incident top simplex.

The linear transports have trivial holonomy on the boundary of each dual two-cell. In a trivialization near the corresponding codimension-two simplex, the product of the affine transports around that dual cell has translation part equal, up to orientation, to the coefficient of $\partial D$ on the codimension-two simplex. Consequently $D$ being a cycle makes the affine transports flat as well. Conversely a flat affine system with a specified linear part determines such a cycle by reading its translations in simplex and facet frames. Translating the frame at each dual vertex changes the cycle by the boundary of the associated top chain. This is the local-coefficient form of the usual correspondence between flat affine transport and a degree-one cohomology class.

For a finite label set, the same labels and transports can be viewed as a covering space. Selecting a sheet above every top simplex gives a labeling. The facets where the chosen sheets do not agree are exactly the defects counted by the dual game. More generally this sheet formulation applies to permutation covers whose permutations have no affine presentation. Feasibility after prescribing a set of deleted dual edges is tested by trying each root label in each connected component and propagating. For constant integer coefficients and weighted $\ell_1$ mass instead of support, the problem is polynomial-time by a different argument. The matrix $\partial_n$ is the transpose of incidence and is totally unimodular. In the linear program
$$
D+\partial_n B=t^+-t^-,\qquad t^+,t^-\ge0,\qquad
\min\sum_F w_F(t^+_F+t^-_F),
$$
splitting the free top-chain variables into positive and negative parts and adjoining the signed identity preserve total unimodularity. Integral $D$ therefore gives an integral optimum. For fixed finite alphabet size, weighted support minimization on dual graphs of bounded treewidth is also polynomial by retaining the bag labels in a tree-decomposition dynamic program.

## Realizing arbitrary games on closed manifolds

A permutation game on a finite multigraph has a common nonempty alphabet and one permutation per directed edge. Give each input edge weight $w_e\ge0$. For each graph vertex $v$ of degree $d_v$, make an oriented triangulated $n$-sphere with $d_v$ pairwise vertex-disjoint open $n$-simplices removed. Such a sphere can be built as the boundary of a prism over an $n$-simplex with disjoint side facets in separated slabs. Use the standard triangulation of prisms and one side simplex in each of $d_v$ separated slabs. Connect each port to one incident edge end, with two ports for a loop. Barycentrically subdivide the punctured sphere twice. All ports are now copies of the same twice-subdivided boundary of an $n$-simplex. Let $r_n$ denote their number of facets. A degree-zero patch is a sphere.

The two subdivisions ensure that each simplex meets at most one port and every nonport vertex has neighbors in at most one port. For the first condition, the port vertices in a chain of faces belong to the same port, since distinct ports are disjoint. For the second, a nonport vertex after the second subdivision is a simplex of the once-subdivided patch. Each port neighbor corresponds to one of its faces on the boundary, so all such neighbors are in the one port it meets. The boundary triangulation is full on each port vertex set.

Within the patch of $v$, increase the number of facets on each interior coarse facet to at least $L_v$ by successive stellar subdivisions in its relative interior. Each step replaces one facet by $n$ facets and leaves its boundary faces fixed. Keep the port facets unchanged. Fill each coarse $n$-simplex with this refined boundary by the following compatible construction. If the boundary has $\ell$ facets, use $\ell$ concentric product slabs of that boundary with an interval, and cone off the innermost boundary. A total order on the vertices of the boundary gives compatible staircase triangulations of the prisms in every slab. For an ordered facet $a_0,\ldots,a_{n-1}$ the simplices of its prism are
$$
[a_0^0,\ldots,a_i^0,a_i^1,\ldots,a_{n-1}^1] \qquad (i=0,\ldots,n-1),
$$
where superscripts mark the two ends. Their dual graph contains a path joining the outer and inner facet crossing every top prism simplex. It follows that each slab has a connected internal dual graph and each outer boundary facet has a path to every slab using only prisms above that facet. These paths are edge-disjoint over distinct facets. Internal dual edges in different slabs are disjoint.

Identify the two ports for every input edge by one of the orientation-reversing simplicial isomorphisms induced by permuting the vertices of the original $n$-simplex. The refinement preserves the port-incidence properties. A new vertex in a refined coarse facet can neighbor port vertices only in that facet. A new vertex in a coarse-simplex interior can neighbor port vertices only in that coarse simplex. Old vertices gain no neighbors in a new port because the original coarse simplices already contained all edges between their old vertices and the collar joins different levels using fresh vertices. Hence no interior vertex neighbors vertices that are identified with each other in distinct ports. The resulting complex is simplicial. Its local PL models at the joined boundaries are those of two half-balls attached along a boundary ball, giving a closed oriented PL manifold. One can also view it as the boundary of a handlebody formed by thickening each graph vertex to an $(n+1)$-ball and each edge to a $1$-handle. The boundary tube of each handle can be absorbed into collars on the paired ports.

Glue trivial covers above the individual patches by the game permutation on each port and its inverse in the opposite direction. The gluing maps are constant in the port coordinates, and every point of a port has a neighborhood formed by gluing exactly two half-neighborhoods. Hence this gives an actual cover. In these patch frames every internal adjacency has identity transport and every port facet transports by its edge permutation. If the game permutation is affine $x\mapsto \rho_e x+b_e$, glue the linear coefficient system by $\rho_e$. In the head patch frame put the coefficient $b_e$ on the oriented port $(n-1)$-sphere, oriented as the tail patch boundary. This gives a twisted cycle because the coefficient system restricts trivially to that port. The preceding boundary formula gives precisely the affine game with one constraint per facet.

Orienting constraints or choosing gluing order does not affect the support objective. Give seam facets weight $w_e$ and all other facets weight $W=\max(1,\max_e w_e)$. Choose $L_v=r_n d_v+1$. For unweighted inputs all facets have weight one.

To recover labels from an arbitrary top-simplex labeling, first recolor one coarse simplex at a time. Suppose it has $t$ violated internal equalities. If $t\ge\ell$, a constant recoloring removes $Wt$ and can add at most $W\ell$ across its boundary. If $t<\ell$, some slab contains no violated internal equality because the $\ell$ slabs have disjoint internal dual edges. By connectivity all of this slab has one label $a$. Each boundary top simplex with label different from $a$ has a violation on its path to the slab. These paths are edge-disjoint, so at most $t$ boundary facets can become newly violated under constant recoloring to $a$. Each has weight at most $W$. Recoloring therefore never increases total cost.

After coarse simplex rounding, if two labels still occur in a patch, there is an internal coarse facet across which they differ because the coarse dual graph of the patch is connected. Its refined interface contributes at least $WL_v$. Recoloring the entire patch to a constant removes this contribution and can add at most $Wr_n d_v$ across the ports, counting incidences for loops. This decreases total cost. A patch-constant labeling has cost exactly $r_n$ times the weighted input cost. Conversely every input labeling can be extended by making its patch constant. Thus costs and decoding satisfy both directions of the claimed exact reduction. For a finite group, or for a finite permutation alphabet, a feasible set of incompatible facets also suffices for polynomial-time recovery by propagation on the remaining dual graph.

The direct construction has $O(|V|+\sum_v d_v^3)$ simplices, since each patch has $O(d_v)$ coarse simplices and each is filled with $O(d_v^2)$ fine simplices. For linear size, first use exact degree splitting. Replace each degree-$d$ vertex by $N=\lceil\sqrt d\rceil^2$ copies, assigning one distinct copy to each incident edge end. For $N>1$, put five copies of the 8-regular Margulis–Gabber–Galil multigraph on the copies and remove loops. Its adjacency spectral bound $5\sqrt2$ implies that every subset of size at most $N/2$ has at least twice its size in edges to its complement after the fivefold replication. Indeed the unscaled cut bound for a subset of size $s$ is $(8-5\sqrt2)s(1-s/N)$. Put identity constraints of weight $W$ on these internal edges. If $r$ copies differ from a most frequent label, each of the other label classes has size at most $N/2$. Summing their cut bounds shows that at least $r$ internal edges are violated, since each is counted at most twice. Constant recoloring removes these violations and changes at most $r$ original edge incidences, each of weight at most $W$. This preserves the optimum and gives cost-nonincreasing recovery. A constant labeling of all copies recovers the old cost exactly. The split graph has maximum degree $41$ and $O(|V|+|E|)$ vertices and edges. The fixed-degree manifold construction now has linear size and bounded vertex degrees. [Gabber–Galil spectral bound](https://isa-afp.org/browser_info/current/AFP/Expander_Graphs/Expander_Graphs_MGG.html)

For translations on a finite abelian group, disconnected input can first be joined at no extra optimum cost by adding zero-offset constraints on a tree of chosen component representatives. Translating all labels in each component independently makes every added constraint satisfiable and leaves all original differences unchanged. This also gives a connected manifold for the unweighted localization reduction when desired. For arbitrary permutation actions the output is connected whenever the input is connected. In particular binary Min Uncut transfers with exact cost scaling to codimension-one support localization on closed oriented triangulated $n$-manifolds for every fixed $n\ge2$. Each hardness threshold for binary Min Uncut transfers as a threshold at the corresponding constant weight scale.

## Primary top-simplex deletion is divergence minimization

Let $(M,P)$ be a simplicial pair, $M$ an oriented compact triangulated $n$-manifold for $n\ge3$, and $f:P\to Y$ a prescribed simplicial map into a fixed simply connected finite target. A deletion can remove any open top simplex outside $P$ and has a nonnegative rational weight. Assume either that $Y$ is $(n-2)$-connected or that $P$ contains $M^{(n-2)}$.

In the first case choose a common reference extension through the $(n-2)$-skeleton and then through every $(n-1)$-simplex. The connectivity of $Y$ permits every step. Every possible extension on the retained complex can be homotoped relative to $P$ to agree with the reference on the $(n-2)$-skeleton. Construct this homotopy on each unprescribed $j$-simplex for $j\le n-2$ by filling the sphere made by its two disk maps and the homotopy on its boundary. Homotopy extension then carries this change through the rest of the retained subcomplex. In the second case the $(n-2)$-skeleton is already pinned, and each unprescribed $(n-1)$-simplex can be tested independently for a filling. If one fails, no deletion is feasible. Otherwise choose reference fillings. In both cases keep the prescribed maps on $P$.

Write $A=\pi_{n-1}(Y)$. All choices on a free $(n-1)$-simplex with its boundary fixed differ by an element of $A$, and every element can be realized by pinching an $(n-1)$-sphere into its interior. No choices are made in a prescribed face. Since $Y$ is simply connected, these elements use a common coefficient group. Let $o_\sigma\in A$ be the class of the reference map on the boundary of each unprescribed top simplex $\sigma$, using the coherent orientation. Changing the facet maps by the cochain $z$ changes the row of obstruction values to $o+\delta z$. This follows from gluing the two disk maps on each changed boundary facet with opposite orientations and summing the resulting sphere classes in $\pi_{n-1}(Y)$. So the exact deletion cost is
$$
\min_{z\in C^{n-1}(M,P;A)}
\sum_{\sigma\notin P,\ \dim\sigma=n}
w_\sigma\,\mathbf{1}_{(o+\delta z)_\sigma\ne0}.
$$
Every solution with a given obstruction vector extends over all zero entries by filling independently. Conversely every feasible deletion leaves a common skeleton map and must remove the nonzero entries of its obstruction vector.

Build a graph whose vertices are the unprescribed top simplices. A free interior facet has both incident top simplices unprescribed, since $P$ is a subcomplex. That facet gives an edge whose incidence column has coefficients $+1$ and $-1$. Free boundary facets give half-edges to an exterior sink with no constraint. Prescribed facets give no variables. The map $\delta$ is therefore the ordinary signed graph incidence acting on the facet changes.

For each connected component of this graph without a free boundary half-edge, the sum of its obstruction values is invariant under all allowed changes. A spanning tree can move that sum to any one chosen vertex. To do so, eliminate each leaf obstruction along its unique tree edge toward the root, then continue toward the root. A component with a free boundary half-edge can eliminate even its final sum by routing it to the sink. For a closed component with nonzero sum delete one minimum-weight simplex in that component. For components with zero sum or a free half-edge, choose no deletions. Any solution requires a deletion in each of the nonzero closed components, so this algorithm attains the exact minimum weight. The argument needs only that each free facet belongs to at most two top cells with opposite incidence when there are two. It therefore also applies to coherently oriented weak pseudomanifolds.

The reference data are computable in polynomial time for fixed $Y,n$ and simplicial $f$. For each dimension there are finitely many ordered boundary patterns, because prescribed simplicial restrictions take values in a fixed finite complex, and the selected templates in all lower dimensions come from fixed finite lists. Store one extension template for each extendable boundary pattern, plus the group values or nullity tests of the finitely many resulting boundary spheres. These tables are constants of the fixed-target algorithm. In the pinned case the first tests concern only boundary patterns already specified simplicially. Obtaining $o$ and performing the component computations therefore takes polynomial time.

## Twisted divergence and relation to the ordinary formulas

The divergence formula has an algebraic extension independent of obstruction theory. Let each graph vertex carry a finitely generated abelian group $A_v$, and let each edge identify its two groups by an isomorphism. An edge variable adds a value at one end and subtracts its transport at the other. In a connected component choose a spanning tree and use it to transport all fibers to the root group $A_*$. Tree edges realize exactly all changes with zero sum in this frame. A nontree edge changes the total by an element of $(T_\gamma-I)A_*$, where $\gamma$ is its fundamental cycle and $T_\gamma$ is transport around it. Therefore the invariant is the total in
$$
A_*/\sum_\gamma(T_\gamma-I)A_* .
$$
Every attainable change of the total can be made by the nontree edges and then collected at one vertex by the tree edges. The same zero-or-one residual formula holds, with the quotient deciding whether zero is attainable. An exterior sink removes the quotient condition. For explicitly given abelian groups and transports, quotient membership is polynomial by integer normal forms. The ordinary oriented-manifold obstruction algorithm uses constant coefficients as above.

The distinction is the location of the residual. Codimension-one localization minimizes the support of a dual gradient on edges, retaining the graph's compatibility constraints. Primary top-simplex deletion minimizes the support of a dual divergence on vertices, for which a tree can concentrate the residual. General linear deletion on simplicial complexes allows one face variable to contribute to many top cells, so that routing proof need not apply.

## Prior results and verification scope

Borradaile, Maxwell, and Nayyeri already identify binary codimension-one homologous chains with cut completion on weak pseudomanifolds and transport approximation gaps to orientable triangulated surfaces. The realization here treats every fixed dimension, arbitrary permutation covers, and weighted local-coefficient affine localization with exact cost scaling. The integer weighted mass algorithm is the orientable-manifold special case of Dey, Hirani, and Krishnamoorthy's total-unimodularity theorem. The primary obstruction and its change under a coboundary are standard obstruction theory. Here their use is to identify the deletion objective and solve it by the relative dual incidence formula. [Borradaile, Maxwell, and Nayyeri](https://arxiv.org/abs/2003.02801), [Dey, Hirani, and Krishnamoorthy](https://arxiv.org/abs/1001.0338), [Čadek, Krčál, Matoušek, Vokřínek, and Wagner](https://arxiv.org/abs/1211.3093)

# Dimension-two extension deletion and equations in the fundamental group

Fix a finite connected simplicial target $Y$ and a vertex $y_0$, and write $\Gamma=\pi_1(Y,y_0)$. A feasible deletion for a simplicial pair $(X,P)$ with $\dim X\le2$ and prescribed simplicial map $f:P\to Y$ removes the interiors of some triangles outside $P$ so that $f$ extends continuously over the remaining complex. Assign nonnegative weights to the removable triangles. Minimum violation for group equations counts the weights of words that fail to evaluate to $1$ after substituting group elements for the variables. Constants are given as words in fixed generators of $\Gamma$.

**Theorem.** The two minimization problems reduce to one another in polynomial time, preserving optimal cost exactly. For every fixed target the deletion threshold problem is computably enumerable. Within the class of targets with virtually nilpotent fundamental group its complexity is as follows.

| Fundamental group | Minimum triangle deletion |
|---|---|
| Trivial | Every instance has cost zero |
| Nontrivial virtually abelian | Threshold is NP-complete, and every fixed constant approximation factor is NP-hard |
| Virtually nilpotent and not virtually abelian | Threshold is computably enumerable complete, already for budget zero |

The constant-factor hardness holds more generally whenever $\Gamma$ has a nontrivial finitely generated maximal abelian subgroup, contains a nonidentity torsion element, or has an element that is not a $p$th power for some prime $p$. The undecidable branch admits no algorithm with a fixed finite approximation guarantee, even when restricted to positive-optimum instances.

## Exact realization in both directions

In the topological input, orient each edge once, use its inverse for the opposite orientation, and use the target basepoint to label paths. For a pinned vertex $v$ use a fixed path $\gamma_v$ from $y_0$ to $f(v)$. On any edge $uv$ inside $P$ use the constant $[\gamma_u\,f(uv)\,\gamma_v^{-1}]$. On other edges use one variable each. For a triangle outside $P$ impose the product equation $g_{uv}g_{vw}g_{wu}=1$ with the weight of that triangle. There are finitely many possible prescribed edge constants, since $f$ is simplicial into a fixed finite target.

An extension gives variable labels by choosing paths from $y_0$ to the images of the unpinned vertices. Every retained triangle has neutral boundary product because its boundary fills. Conversely a group assignment is realized by placing unpinned vertices at $y_0$ and choosing one path representing each assigned edge class between the given endpoints. Fix the pinned maps on $P$. For a triangle with neutral product, its boundary is null-homotopic and extends over the triangle. Glue these independent fillings and delete precisely the other unprescribed triangles. Thus the correspondence preserves the optimal cost. In particular, deleting all unprescribed triangles is always feasible.

For the opposite reduction, take a wedge of circles for the variables and one fixed marked circle per generator of $\Gamma$. Pin the marked circles to fixed simplicial loop representatives in $Y$. For each equation form a simplicial map of a private circle traversing a circle or its inverse for every letter of that word. Attach its simplicial mapping-cylinder replacement and cone off its outer circle by a triangulated disk. More explicitly, the cylinder is the order complex of the two face posets, where a target face is below a source face if it is contained in the image of that source face. This is a two-dimensional complex. It retracts onto the subdivided wedge by sending each source face to its image face. Inclusion composed with retraction is pointwise below the identity as a map of posets, so the outer circle represents the word in the base. For an empty word use a constant circle map. The size of the construction is polynomial in the total word length.

Assign the weight of an equation to every triangle in its own block. A group assignment extends over all cylinders and over the disks for satisfied equations. In a disk for a violated equation, omit the interior of just one triangle. A punctured disk retracts to its boundary, so the boundary map extends over the disk with the open triangle removed. Conversely each deleted triangle belongs to just one block, since blocks share only the one-dimensional base. An intact block forces the corresponding word to evaluate to $1$. Thus a feasible deletion of cost $b$ implies existence of a group assignment whose violated word weights sum to at most $b$. This proves exactness, also for weights. The prescribed marked wedge and its map can be fixed for the target.

## Finite quotient and abelian equation tests

If $\Gamma$ is trivial, every triangle boundary has neutral product. If $\Gamma$ is finitely generated virtually abelian, choose a normal finite-index free abelian subgroup $B\cong\mathbb Z^r$. To obtain one, take the core of a finite-index abelian subgroup, then take the image under multiplication by the exponent of its finite torsion subgroup. Use a fixed transversal for the finite quotient $\Gamma/B$.

For the NP upper bound, guess the removed triangles and one quotient element for each variable. Reject if the weight bound fails or an intact equation has nontrivial product in the quotient. Write each variable as its chosen transversal element times an unknown vector in $\mathbb Z^r$. Multiplying using the fixed conjugation matrices and transversal correction terms turns each intact equation into an affine integer linear equation in those vectors. Their coefficients have polynomial bit length. Integer linear feasibility is decidable in polynomial time by Smith or Hermite normal form. [Ciobanu, Evetts, and Levine](https://epubs.siam.org/doi/full/10.1137/23M1604679)

## Minimum-violation hardness with a maximal abelian subgroup

Let $H$ be a nontrivial finitely generated abelian subgroup maximal among abelian subgroups of $\Gamma$. Its centralizer is $H$ itself. In fact, an element commuting with every element of $H$ generates an abelian subgroup together with $H$. Thus the equations $[z,h_j]=1$ for a fixed generating set of $H$ force the variable $z$ to lie in $H$. Such an $H$ exists in every nontrivial finitely generated virtually abelian or virtually nilpotent group, since those groups have all their subgroups finitely generated and a maximal abelian overgroup of any nontrivial cyclic subgroup exists.

Take a surjection $\lambda:H\to\mathbb F_p$ for some prime $p$, with $a\in H$ mapping to $1$. Given $m$ linear equations over $\mathbb F_p$, give row $i$ a private slack $s_i$ and use the group word equation
$$
\prod_j z_j^{\widetilde a_{ij}}\ s_i^{-p}\ a^{-\widetilde b_i}=1.
$$
Put the centralizer equations on all $z_j$ and $s_i$, with $m+1$ identical copies of each. If all centralizer equations hold, apply $\lambda$ to recover the original field equation on each intact row. Conversely lift each field value by a power of $a$. Every satisfied row has exponent residual divisible by $p$, so choose its private slack as a corresponding power of $a$. All centralizer equations then hold. There is always an assignment of cost at most $m$, whereas violating a centralizer equation incurs cost at least $m+1$. The optimum is therefore exactly the source violation optimum.

Every fixed factor is NP-hard for this field objective over every fixed $\mathbb F_p$. A nearest-codeword affine subspace $Mx-b$ is one equation $(Mx)_i=b_i$ per coordinate, and minimum support equals minimum violations. The exact reduction and the simplicial realization preserve the thresholds. This yields NP-hardness even at positive optima. Together with the quotient upper bound it yields NP-completeness for nontrivial virtually abelian fundamental groups. [Bhattiprolu, Guruswami, and Ren, Theorem 4](https://eccc.weizmann.ac.il/report/2025/029/download/)

Two other hypotheses give the same lower bound. If $\Gamma$ contains nonidentity torsion, choose a constant $a$ of prime order $p$. Require each variable to have $p$th power one, commute with $a$, and commute with every other variable, duplicating each requirement $m+1$ times. They generate an elementary abelian $p$-subgroup with $a$, and a functional to $\mathbb F_p$ can send $a$ to $1$. Use the displayed soft word equations without the slack factors. If instead $a$ is not a $p$th power in $\Gamma$, keep the slack variables and guard commutation of all variables with each other and with $a$. Their generated subgroup with $a$ is abelian and contains no $p$th root of $a$. The class of $a$ in its quotient modulo $p$ is nonzero, giving the same required functional. Lifting field labels and integral slacks by powers of $a$ satisfies the guards in both constructions.

## Computability and the virtually nilpotent branch

The finite target yields a finite presentation of $\Gamma$. Enumerate deletion sets within the budget, tuples of generator words for the variables, and finite presentation proofs that all retained equations hold. This semidecides the threshold problem for any such target.

For a finitely generated virtually nilpotent group that is not virtually abelian, Garreta, Miasnikov, and Ovchinnikov give an interpretation of a ring of integers of a number field by finite systems of equations over the group. Alpöge, Bhargava, Ho, and Shnidman, and independently Koymans and Pagano, establish a Diophantine model of the integers in each such ring. The Matiyasevich–Robinson–Davis–Putnam theorem therefore gives a computable many-one reduction from a computably enumerable complete problem to group-equation solvability. Any constants of the interpretations can be fixed as generator words for the fixed group. Composing with the simplicial construction gives the claimed completeness at budget zero. [Garreta, Miasnikov, and Ovchinnikov, Corollary 4.29](https://arxiv.org/abs/1805.04085), [Alpöge, Bhargava, Ho, and Shnidman, Corollary 1.2](https://doi.org/10.1007/s00222-025-01392-3), [Koymans and Pagano](https://doi.org/10.1090/jams/1081)

For any fixed finite factor $c$, add one always-false equation using a nonidentity constant and repeat each original equation an integer number of times greater than $c$. Solvable original instances now have optimum one, and unsolvable ones have optimum greater than $c$. Hence a factor-$c$ algorithm on positive optima would decide the undecidable zero-budget problem. The same conclusion holds for the topological realization, whose instances always admit some deletion set.

# Localizing all perturbed zeros by opening cells

## Exact transfer for every choice of cells

Let $X$ be a compact finite simplicial complex, let $f:X\to\mathbb R^n$ be continuous, and use any norm on $\mathbb R^n$. Fix $r>0$. For a set $D$ of top simplices, write $K_D$ for the subcomplex obtained by removing their open interiors. Let
$$
A_r=\{x\mid \|f(x)\|\ge r\},\qquad h_r=f/\|f\|\text{ on }A_r.
$$
Suppose $A_r\cap K_D\subseteq K_D$ is a cofibration, as it is for a rational piecewise linear $f$ and the $\ell_1$ norm. The following are equivalent.

- A continuous $g:X\to\mathbb R^n$ of distance at most $r$ from $f$ has every zero in the union of the open simplices in $D$.
- Such a $g$ exists at distance strictly less than $r$.
- The normalized map on $A_r\cap K_D$ extends to a sphere-valued map on $K_D$.

The equivalence holds for every $D$ simultaneously. Thus any cost on the selected cells, including individual nonnegative weights, has identical optimum in the two formulations. This extends the usual root-existence formulation of robust satisfiability to the full family of places in which zeros may be confined. [Franek and Krčál, §3](https://arxiv.org/html/1402.0858)

For necessity, a segment from $f(x)$ to $g(x)$ at $x\in A_r\cap K_D$ cannot hit zero before its endpoint unless its length exceeds $r$. Its endpoint is nonzero by assumption. Normalize the resulting homotopy. The normalized $g$ is defined on $K_D$, and homotopy extension replaces its restriction by the exact normalized $f$.

For sufficiency let $h:K_D\to S^{n-1}$ extend the normalized map, using the unit sphere of the chosen norm. Put
$$
g_D(x)=h(x)\bigl(\max(\|f(x)\|-r,0)+\epsilon\bigr).
$$
For $x$ in the superlevel set this gives distance $r-\epsilon$ from $f$ when $0<\epsilon<r$. In a neighborhood of that set, $f$ is nonzero, $\|f\|>r/2$, and $\|h-f/\|f\|\|<1/2$. At points of this neighborhood with $\|f\|<r$, taking $\epsilon<r/2$ gives distance at most $\|f\|-\epsilon/2<r$. Off the neighborhood there is a uniform positive gap between $\|f\|$ and $r$ by compactness. Choose $\epsilon$ smaller than that gap. If the superlevel set is empty, the compactness gap alone suffices. The same argument covers an empty retained subcomplex separately by taking $g=f$ on $X$.

The difference $g_D-f$ has norm strictly below $r$ on all of $K_D$. Extend it over each omitted closed simplex by coning its boundary values to the zero vector at an interior point. The norm ball is convex, and all boundaries lie in $K_D$, so the global extension is continuous with the same strict bound. Adding $f$ back gives one perturbation defined on the entire original domain. Every point of the retained subcomplex stays nonzero.

## Converse realization with unit budget

Given a finite simplicial pair $A\subseteq X$ and a simplicial map $a:A\to S^{n-1}$ into a triangulated $\ell_1$ unit sphere, make $A$ a full subcomplex by one barycentric subdivision. The original map on $A$ remains piecewise linear after subdivision. Take the reference values on the vertices of $A$ from $a$, and put the zero vector on the remaining vertices. Extend affinely per simplex to obtain $f$. All vertices belonging to $A$ within any one simplex map into the same sign face of the cross-polytope. Consequently the $\ell_1$ norm is the sum of their barycentric weights, and its unit superlevel set is exactly $A$. The same construction gives rational data from a rational sphere triangulation.

Allow zeros only in designated open top simplices outside $A$. By the transfer above, the least number of such simplices is precisely the minimum top-simplex deletion cost for the sphere extension instance. The initial subdivision does not alter this optimum if one gives each small eligible simplex its parent weight. A map extending outside one omitted original simplex can extend to that simplex with one small open simplex omitted, since the punctured simplex retracts to its boundary. Conversely, deleting any small simplex can make its parent one of the original omissions. These two operations do not increase costs and also preserve the retained lower faces.

Thus all sphere-target results for simplex deletion apply to spatially localized zero removal at a fixed unit perturbation budget. In particular, in the first unstable dimension a sphere with nonzero Whitehead pairing realizes every finite constraint family in this form by the exact constraint theorem. The computably enumerable branch gives no computable constant-factor approximation even on feasible instances with positive optimum. The stable affine theorem gives a nearest-codeword description wherever the sphere obstruction group is elementary abelian. [Constraint realization](ExactConstraintRealization.md) · [Stable obstruction spectra](StableObstructionSpectrum.md)

## A single finite list of radius breakpoints serves all masks

Suppose $f$ is rational piecewise linear and use the $\ell_1$ norm. Refine the triangulation by the sign hyperplanes of the component functions, compatibly with all original faces. Then $\|f\|_1$ is affine on each refined simplex. Keep the original cells as the deletion choices, so each $K_D$ is a subcomplex of this common refinement. For fixed dimensions, this construction uses a polynomial number of rational simplices and vertices of polynomial bit length.

For a threshold $r>0$, the superlevel set in a simplex deformation retracts to the face generated by its vertices of norm at least $r$, by removing the barycentric mass on lower vertices and renormalizing. The retraction and its straight homotopy preserve the superlevel set and agree on faces. The normalized map on the superlevel set is therefore homotopic to its restriction to the resulting high-vertex subcomplex composed with this retraction. Homotopy extension converts either relative extension condition to the other. This proves that, for every retained subcomplex, the existence of the required perturbation depends on $r$ only through which refined vertices have norm at least $r$. In particular the minimum weighted number of cells in which one must permit zeros is nonincreasing in $r$ and constant between successive values of a single finite list of rational vertex norms. The list is independent of the choice of cells and has polynomial size in fixed dimensions. Computing the list does not require evaluating the optimization problem at its breakpoints.
-/

namespace LensObstructionAlgebra

variable {R A : Type} [CommRing R] [AddCommGroup A]

def IsPrimitiveIdempotent (e : R) : Prop :=
  e * e = e ∧ e ≠ 0 ∧ ∀ z : R, z * z = z → e * z = z → z = 0 ∨ z = e

/-- A primitive idempotent restricts each idempotent to a single Boolean coordinate. -/
theorem booleanCoordinate {e x : R} (he : IsPrimitiveIdempotent e) (hx : x * x = x) :
    e * x = 0 ∨ e * x = e := by
  refine he.2.2 (e * x) ?_ ?_
  · calc
      (e * x) * (e * x) = (e * e) * (x * x) := by ring
      _ = e * x := by rw [he.1, hx]
  · rw [← mul_assoc, he.1]

theorem booleanAnd {e x y : R} (he : IsPrimitiveIdempotent e)
    (hx : x * x = x) (hy : y * y = y) :
    e * (x * y) = e ↔ e * x = e ∧ e * y = e := by
  have h : e * (x * y) = (e * x) * (e * y) := by
    calc
      e * (x * y) = (e * e) * (x * y) := by rw [he.1]
      _ = (e * x) * (e * y) := by ring
  rw [h]
  rcases booleanCoordinate he hx with hxp | hxp <;>
    rcases booleanCoordinate he hy with hyp | hyp <;>
    simp [hxp, hyp, he.1, Ne.symm he.2.1]

theorem booleanNot {e x : R} :
    e * (1 - x) = e ↔ e * x = 0 := by
  rw [mul_sub, mul_one, sub_eq_self]

/-- One additive observation detecting the selected primitive idempotent suffices
to check the output of a Boolean circuit on this coordinate. -/
theorem singleOutputTest {R A : Type} [CommRing R] [AddCommGroup A]
    {e x : R} (he : IsPrimitiveIdempotent e) (hx : x * x = x)
    (observe : R →+ A) (hnz : observe e ≠ 0) :
    observe (e * x) = observe e ↔ e * x = e := by
  constructor
  · intro h
    rcases booleanCoordinate he hx with hz | ho
    · rw [hz, map_zero] at h
      exact (hnz h.symm).elim
    · exact ho
  · intro h
    rw [h]

end LensObstructionAlgebra
