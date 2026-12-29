# Hidden products of local Frobenius multiplication tensors

Let $k=\mathbf F_q$. Consider a raw bilinear tensor whose source is an independent change of bases of multiplication in
$$
 A=\prod_{i=1}^s A_i,
$$
with the $A_i$ associative unital local Frobenius algebras over $k$. The target is arbitrary. Seek one comparison with all three determinants prescribed. In covariant tensor coordinates invert the two input prescriptions when passing to bilinear maps.

Let $w$ be the largest width from *Odd primitive multiplicities in twisted Frobenius algebras* among the factors. Thus $w=0$ in characteristic two, and in odd characteristic it counts only the stated odd-length multiplicities on self-paired odd-order twists. Let $t$ be the maximum number of factors of the same dimension over $k$. Write $L$ for the input length including the field description.

**Theorem.** There is a deterministic reduction to one ordinary three-tensor comparison over $k$ of size and construction time polynomial in
$$
 L+2^w+\min(q,2^t).
$$
In particular at fixed $q$ there is no bound on the number of repeated or distinct factors if $w=O(\log L)$. With variable $q$ the construction is polynomial for $w,t=O(\log L)$, even when the total number of factors is much larger. The large-field construction requires no polynomial factorization hypothesis.

## 1. The splitting cost and how to avoid it

For a bilinear map $\beta$ compute by linear equations its centroid, the triples satisfying
$$
 \beta(Px,y)=\beta(x,Qy)=R\beta(x,y).
$$
For multiplication with a unit, substitution of the unit shows that these are exactly multiplications by the same central element on all three spaces. Independent changes of bases conjugate the three components separately. Each local center is commutative local, since a central element invertible in the algebra has central inverse.

The subalgebra $B$ fixed by $q$-Frobenius in the centroid is $k^s$. Indeed in a local center the residue of a fixed element belongs to $k$, and a nilpotent fixed by Frobenius vanishes. We have multiplication tables for $B$ and its actions, but no distinguished primitive idempotents.

One can split $B$ by adapting [Ye and Zhang, Section 2, the query lemma](https://github.com/xuda-ye-math/Polynomial-Field-Factor#main-result). In a nontrivial component take any nonscalar element. Its minimal polynomial is split squarefree, and interpolation at its roots gives the nonzero idempotents of the partition by its values. Continue on these parts. The sum of the degrees requested from a split-root procedure is at most $2(s-1)$, because these degrees count the edges of a tree with $s$ leaves and no unary internal vertices. This uses the fixed-space and tree argument of that work with a general multiplication table in place of a monogenic presentation. Nilpotent thickness costs no further roots. The intrinsic dimensions, hence $t$, can first be read by the module method below. For the small-$q$ construction scan $k$ to obtain the roots.

Here is a second procedure that uses just the fixed space. In the proof we speak of **coordinates** of $B=k^s$, though no splitting is given to the procedure. Operations in finite free modules over $B$ proceed by ordinary elimination with the following rule. For a prospective pivot $a\in B$, separate the ideals $a B$ and $\operatorname{Ann}_B(a)$ by linear algebra. They are complementary, and projecting $1$ gives their identities. On the first part $a$ is invertible and on the second it vanishes. Split only when both parts are nonzero. The same rule tests a pivot in a product of residue fields, using its annihilator in $B$ for the zero part, and taking the complement in $B$. Compute inverses on the nonzero part by solving linear equations there.

This implements ranks, solving consistent systems, and choosing bases on constant-rank parts. Even for a module initially given by its $k$-basis and $B$-action, present it as a quotient of a free module by mapping generators to that basis and computing the kernel over $k$. The kernel's $k$-basis generates it over $B$. Fiberwise elimination on this presentation gives the asserted bases. The same proof applies to modules over products of fields with one field per coordinate. There are at most $s-1$ nontrivial splits throughout a refining calculation. Values from different parts glue by adding the mutually orthogonal pieces. Crucially, **do not mark pivot partitions**. Regroup the parts by intrinsic numerical data only, and glue the chosen bases for equal ranks. This allows comparisons between coordinates where elimination made different choices.

Require an ordinary comparison of the original tensors as an independent conjunct. Accordingly all correctness arguments may assume the target also has the promised type. Abort malformed constructions by a fixed negative comparison, bounding all refinements and sizes by the indicated bounds. On the promise the ordinary guard ensures that no invalid target can be accepted.

## 2. Splitting off the two unit multipliers

For the small-$q$ method perform the following steps block by block. For the other method use the second procedure of Section 1. The three spaces carry the action of $B$, and $\beta$ is balanced over $B$ with output action on the same coordinate. Separate factors by their common local dimension in these spaces. In each part scan a module basis for the first $u,v$ for which $C=\beta(u,-)$ and $D=\beta(-,v)$ are locally invertible. This works on each coordinate since the nonunits of a local algebra form a proper subspace. Separate the success sets by the determinant pivot rule and glue the choices. The resulting global maps are invertible.

Normalize on the output space by $x*y=\beta(D^{-1}x,C^{-1}y)$. This gives a product of algebras isomorphic to the original factors. Correct the three prescriptions by the endpoint frames. Explicitly multiply the first by $\det D'/\det D$, the second by $\det C'/\det C$, and keep the third, giving $d_1,d_2,d_3$.

Let $e_i$ be the residue degree, $m_i=\dim_k A_i/e_i$, and $m=\gcd_i m_i$. As in Section 1 of the local result, substitution at the unit gives every comparison in the form
$$
 L_u\phi,\quad R_v\phi,\quad L_u R_v\phi
$$
for one algebra isomorphism $\phi$ and independent units $u,v$ of the target. The possible determinants of either unit action are products of arbitrary $m_i$-th powers by the local norm formula. They give exactly $(k^\times)^m$. Hence check
$$
 d_3/d_2,\ d_3/d_1\in(k^\times)^m
$$
by cyclicity. What remains is the single requirement $\det_k\phi=d_1 d_2/d_3$. An algebra comparison permutes the local factors by the primitive idempotents of the center and acts independently inside them.

## 3. A determinant on many unlabeled local factors

For the large-field construction regroup the coordinates by the intrinsic sizes and labels in the local proof. Use the dimension, residue degree, socle twist, the ranks of the filtered pieces in each Frobenius type, and the dimensions in the primitive filtrations actually used. All these labels are preserved by algebra isomorphisms. In characteristic two use only the required data. Reject mismatched multiplicities. Denote by $B_0$ a resulting part of $B$, and by $h\le t$ its dimension over $k$. All local algebras on this part have the same dimension $l$ over $k$.

Perform Sections 1–4 of *Odd primitive multiplicities in twisted Frobenius algebras* with the scalar algebra $B_0$ in place of $k$, using the same $q$. Here are details of this use of the local proof.

* Form the radical by the commutator quotient and the kernel of a sufficiently high $q$-power there. Use the socle and residue constructions on each coordinate. Dimensions and twist labels can be obtained during the calculation by the splitting rule in Section 1. For instance, to recognize a given socle twist, test the identities for a module basis of the residue algebra using that Frobenius power. The common zero locus of finitely many such identities is a direct factor. No generator of a residue field is required.
* The residue algebra is a product of fields of equal degree over their copies of $k$. Fixed subfields of a twist are also computed by kernels. All linear maps, quotients, pairings, powers, trace and norm formulas in the local proof act coordinatewise. Choose free bases as in Section 1, with one common order of the filtration. The determinant lines and the Moore determinants of the local proof use these module bases. Exterior powers over a product of fields are taken over that product, using the usual based wedge maps. The dimension bound incurs a factor $h$ in place of an exponential in the sum of the local widths.
* Name $B_0$ with multiplication and its module actions, allowing its algebra isomorphism $\sigma_0$ to permute coordinates. Require the algebra comparison and the auxiliary maps of the local proof, stopping before its final scalar test. In particular scalar lines there become free rank-one $B_0$-modules here. Every constant or chosen change of coordinates in a multiplier formula is implemented by the corresponding maps on the separate copies of the modules, exactly as at a single coordinate. No chosen basis of $B_0$ is pinned.

Fix the $B_0$-basis of the algebra used for its local determinant. Write the comparison as $M\sigma_0$ on those $l$ coordinates, $M$ over the target product. The outcome of the local construction on a line is
$$
 x\longmapsto (\det M)^j\,\sigma_0(x),\qquad
 j=1\text{ in odd characteristic},\quad j=2\text{ otherwise}.
$$
Indeed one can check this after writing both scalar algebras as products of copies of $k$. Every map respects the idempotent correspondence, so the local formulas force exactly these factors in the chosen bases. Conversely all required auxiliary comparison maps exist by assembling the local extensions, also for nontrivial permutations. This verification uses primitive idempotents only in the proof.

Choose arbitrary ordered $k$-bases in the two copies of $B_0$. Let $\delta=\det_k\sigma_0$ in these bases, and $\eta$ the determinant of the displayed line action in the induced bases. In the expanded bases on the full algebra part, the required $j$-th power of its determinant is
$$
 \eta\,\delta^{lj-1}.
$$
In fact $\det_k(M\sigma_0)=\operatorname N(\det M)\delta^l$, while $\eta=\operatorname N(\det M)^j\delta$, where the norm is the determinant of multiplication in the target scalar algebra. This follows in split coordinates by ordinary block determinants and then in arbitrary bases by change of frame.

Both $\eta$ and $\delta$ are determinants on $h$-dimensional $k$-spaces. Read them by successive exterior multiplication up to the top in cost polynomial in $L+2^t$. Multiply the results over the parts, including the $j$-th power of the ratio of target to source frame determinants for the assembled bases in the output spaces. Test equality to $(d_1 d_2/d_3)^j$ by multiplication on scalar lines. In characteristic two the square determines the scalar. In particular there is no discarded block sign in odd characteristic.

## 4. Arbitrary multiplicities for small fields

Use the explicit splitting of Section 1. Work in assembled bases on the two sides, grouping factors of equal dimension consecutively in the same order. Divide the requested determinant of $\phi$ by the frame ratio. Within a dimension $l$ each possible edge $i\to j$ carries a label $v\in k^\times$ if a local algebra isomorphism has determinant $v$. Test this by the local algebra comparison with its determinant line set to $v$ or its square, as appropriate. These are ordinary guards of size polynomial in $L+2^w$. We give the aggregation proof since treating each edge independently could lose the sign of the matching.

Write the labels additively as elements of the cyclic group of order $q-1$, by listing the group. Assign a formal weight modulo $2(q-1)$ to every labeled edge and every ordered pair of disjoint labeled edges in each dimension class. Impose the following linear requirements.

* A weight vanishes unless all its edges pass their guards. An edge has row and column sums one when also summing over its label.
* With one edge held fixed, summing pair weights over a prescribed different source or different target for the other edge gives the fixed edge weight. Use the same weight under interchange of the two positions.
* Sum the weighted edge labels. For every inversion of an unordered source pair add the corresponding pair weight times the group element representing $(-1)^l$. Impose the required total over all dimensions.

Also require the independent ordinary comparison. A genuine assignment gives these weights by its incidence indicators.

Conversely identify the target with the source using one actual algebra comparison, which exists by the independent guard and the normalization. Subtract its determinant value. This centers all label values by the reference label at their target and reindexes the targets. The edge column rule subtracts the sum of the reference labels. The analogous inversion correction follows because reversal bits add under composition and the total weight entering any unordered target pair is one by the two marginal rules. In the centered system a common reordering on both sides likewise has no effect on the inversion sum, since the two corrections cancel.

Now order factors by their actual algebra isomorphism classes. Within each class take a model and fix identifications with that model. Edge labels are differences of endpoint potentials plus arbitrary elements of the model's determinant subgroup. The potentials cancel by the row and column sums. All remaining weighted contributions from that class belong to its determinant subgroup. Between classes no inversions occur. Within any class of size at least two either parity is available, while a singleton gives no inversion. Realize the indicated parity by a permutation within the class, then adjust a single edge there by any required subgroup element. This realizes the entire sum by one actual comparison.

Use cyclic translation variables, addition relations and decorations guarding a zero variable as in *Hidden sums over finite fields with arbitrary cubic parts*. Each relation has bounded arity with intermediate sums, and even listing all translation sets and all labels costs polynomial in $q$ and the other parameters. Pack by the ordinary named-system construction of *A determinant character in a cubic and in a balanced three-tensor*. The same packing applies in Section 3, over the original field. Choosing the cheaper size parameter proves the theorem.

The result uses independence of the local algebra factors. For a general system, interactions between nominal blocks can prevent the independent parity and label corrections of Section 4.
