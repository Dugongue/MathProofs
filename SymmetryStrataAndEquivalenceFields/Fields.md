# Exact genera and common fields of equivalence for consecutive tensor dimensions

We combine the simplex graph construction with the arithmetic of permutation sets. In the examples below the **whole** ordinary and special-linear genera agree, the special-linear stabilizer is finite with trivial scalar kernel, and the dimensions are linear in the number of labels. All tensors are concise and absolutely indecomposable.

## A small model for ordered colors

Let $t_1,\dots,t_k\ge6$, $s=\sum t_i$, $n=2s+2k+8$. There is a rational tensor of format $(n-1,n,n+1)$ with full special-linear stabilizer $\prod_i S_{t_i}$ and ordinary stabilizer the product of that group with the split scalar torus of dimension two.

Take a path of $2k$ anchors. At the successive pairs attach two classes of $t_i$ vertices, each joined to its own anchor, with a matching between the classes of the same pair. Extend the last anchor by eight pendant edges. All weights are one. The unique leaf and its path fix the last anchor. The vertices of degree at least three are exactly the anchors, so their path is fixed pointwise. Thus each pair of classes admits precisely a common permutation. The action on vertices is even. The maximum degree is at most $\max t_i+2$, so $2\Delta<n-1$.

Use the construction of *Exact finite étale stabilizers in three consecutive dimensions*. With $C$ the adjacency matrix, $v_i$ the coordinate classes modulo the all-ones vector, and $e_i$ the coordinate basis, the slices are $v_i\otimes e_i$ and $\sum_{i,j} C_{ji}v_j\otimes e_i$. The vertices at distances two and six on the pendant extension have disjoint two-element neighborhoods away from the pair, leaving an unused coordinate. Thus the rank-one slice lines are precisely the individual coordinate slices. The simplex relation forces a common scalar in the first factor. The column sparsity bound kills any additive constant modulo the all-ones vector and a unit neighbor in each column forces a common second scalar. This is the full list of hypotheses of the cited stabilizer argument. Its tangent calculation and the pairwise coprimality of $n-1,n,n+1$ apply unchanged.

By Galois descent, rational orbits in the geometric orbit correspond in either case to ordered lists of Galois sets of the given sizes. Explicitly the sets give permutation cocycles, which can be trivialized in the ambient special groups by a descended basis of determinant one. Conversely a geometric transporter gives a cocycle in the displayed stabilizer and a change of transporter gives conjugation on the finite factor. Split scalar factors have trivial first cohomology by Hilbert 90. This correspondence commutes with restriction. A local match lies in the same geometric orbit by the transporter equations.

## An exact product and a distance law

Let $t_i=6m_i$. Choose biquadratic fields $E_i$ with cyclic decomposition groups. They may all equal $\mathbf Q(\sqrt{13},\sqrt{17})$, since 13 and 17 are mutual quadratic residues and their discriminants are coprime. Alternatively choose independent fields by pairing $2k$ distinct primes, each congruent to one modulo eight times the product of its predecessors. Dirichlet's theorem gives the primes, and reciprocity gives the local condition even in their compositum.

For $G_i=\operatorname{Gal}(E_i/\mathbf Q)$ let $U$ be the regular set plus two fixed points and $W$ the union of the three transitive two-point sets. Use $m_iW$ as reference in color $i$. The full local genus has exactly $\prod_i(m_i+1)$ classes, given by
$$
a_iU+(m_i-a_i)W,\qquad 0\le a_i\le m_i.
$$
Indeed Frobenius fixed-point counts agree on any local match, hence agree everywhere by Chebotarev on a common splitting field. The action factors through $G_i$ since its kernel on the reference fixes every point on the candidate. Writing $a$ for the regular multiplicity, $b_H$ for the orbit multiplicities with stabilizer of order two and $c$ for the number of fixed points gives $2b_H+c=2m_i$ and $4a+2\sum b_H+c=6m_i$. These force the displayed lists. Conversely every cyclic restriction agrees.

A collection of these classes merges over a finite extension $F$ precisely when $F$ contains a quadratic subfield of every $E_i$ with nonconstant coordinate. Indeed the projected Galois image has to be proper exactly in these colors. Thus with independent fields and $h$ nonconstant coordinates the minimum degree is $2^h$ and there are $3^h$ inclusion-minimal fields, by taking one quadratic choice per affected color. With the same field throughout, every nontrivial collection merges over each of its three quadratic subfields.

## One color, superexponential genus and an exact optimization formula

Take $b\ge2$, $N=2^b-1$ and $t_1=2N$. Use $b$ primes chosen as above to form a multiquadratic extension $E$ with $G=\operatorname{Gal}(E/\mathbf Q)=\mathbf F_2^b$ and cyclic decomposition groups. The reference is the disjoint union of $G/\ker\chi$ for all $0\ne\chi\in G^*$. The full genus is indexed by partitions of $G^*\setminus\{0\}$ into punctured nonzero linear subspaces. In fact the kernel argument again applies. The reference character contains every nontrivial character once and the trivial one $N$ times. A transitive set $G/H$ contributes the characters in $H^\perp$ exactly once. Thus each nontrivial orbit gives one part, and for $s'$ parts add $N-s'$ fixed points. Equality of characters suffices locally since decomposition groups are cyclic.

This gives $\exp(\Theta(N\log N))$ classes. For a lower bound choose $\lfloor N/18\rfloor$ disjoint triples $\{x,y,x+y\}$ and leave singleton parts elsewhere. There are $N(N-1)/6$ triples and a used point rules out at most $(N-1)/2$, so at least $N(N-1)/12$ choices remain at each step. Divide by the factorial of the number chosen. The upper bound $N^N$ holds for all partitions.

For any list of partitions let $\mathcal P$ collect their underlying nonzero subspaces, retaining each just once. The smallest degree over which **all these classes and the reference** merge is exactly
$$
2^{\min\{\dim D\mid D\le G^*,\quad
\dim(P/(P\cap D))\le1\ \text{for every }P\in\mathcal P\}} .
$$
Moreover the inclusion-minimal fields correspond bijectively to the inclusion-minimal feasible $D$.

Indeed set $J=\operatorname{Gal}(E/(F\cap E))$ and $D=J^\perp$. A transitive orbit associated to $P$ breaks on restriction into orbits of size $2^{\dim(P/(P\cap D))}$. The reference has only singleton and two-point orbits after restriction, so the condition is necessary. It suffices because characters still agree, and on an elementary abelian two-group each nontrivial character then counts exactly the multiplicity of the corresponding two-point orbit. Total size determines the remaining fixed points. The subfield $E^{D^\perp}$ has degree $2^{\dim D}$, is contained in $F$, and already suffices. This proves both assertions even among non-Galois extensions.

For example the whole genus merges exactly when $\dim D\ge b-1$, by the partition with one full part. Thus the minimum degree is $2^{b-1}$ and the $2^b-1$ hyperplanes give every minimal field. More generally for any selected collection, the dual formulation maximizes $\dim J$ subject to the alternating forms $\chi\wedge\psi$ vanishing on $J$ for all $\chi,\psi$ in a common part. This follows because two restricted functionals are dependent exactly when their wedge vanishes. It links the common field problem to simultaneous isotropy for a space of alternating forms.

The six-point and partition constructions develop *Four local–global theorems for geometrically diagonal tensors* and *Exact local genera of simplex tensors and smooth hypersurfaces*. For the representation-theoretic background see A. Bartel and T. Dokchitser, *Brauer relations in finite groups*. The alternating-form interpretation uses subspace restriction, independently of the comparison algorithms in *Coupled classical actions and moving alternating forms*.

## Realizing simultaneous isotropy and graph independence

Conversely any collection of decomposable two-forms on $G$ occurs as the constraints for a subcollection of this single genus. Ignore zero forms. For each $\chi\wedge\psi$ take the partition with sole nonsingleton part the punctured plane spanned by $\chi,\psi$. Different partitions may overlap freely. The formula then uses exactly the common totally isotropic subspaces.

In particular put a graph on the $b$ coordinate positions and choose the coordinate wedge for each edge. If its independence number is $\alpha$, the minimum common degree is $2^{b-\alpha}$. An independent coordinate set gives an isotropic subspace of that dimension. Conversely on any feasible $J$ choose $\dim J$ coordinate restrictions forming a basis of $J^*$. No two chosen coordinates can be adjacent, because adjacent restrictions are dependent. This proves equality even when arbitrary linear subspaces and arbitrary finite field extensions are allowed.

For a more precise count, on an inclusion-maximal feasible $J$ take the support $S$ of the nonzero coordinate restrictions. Adjacent nonzero restrictions agree over $\mathbf F_2$, so $J$ is contained in the space of vectors supported on $S$ and constant on each component of the induced graph on $S$. This latter space is feasible, hence equals $J$. Such a space is maximal exactly when $S$ is a dominating set. An outside vertex without neighbors in $S$ can be added freely. Conversely if an outside vertex has a neighbor in $S$, its coordinate must remain zero in every feasible enlargement. Otherwise the two nonzero restrictions on the enlargement would agree, contradicting their different restrictions to the old space. Within $S$ the component equalities already give the largest possible space. Consequently inclusion-minimal common fields are indexed by dominating subsets $S$, and the corresponding degrees are $2^{b-c(S)}$ with $c(S)$ the number of induced connected components. In particular the number of minimum-degree fields counts the dominating subsets with $c(S)=\alpha$.
