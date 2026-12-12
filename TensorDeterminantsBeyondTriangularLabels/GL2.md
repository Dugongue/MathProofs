# Reducing two-dimensional label factors by Frobenius-related pencils

The following sufficient criterion applies even to a matrix algebra $\operatorname{Mat}_2(E)$ with $[E:k]$ unbounded. The point of using two embeddings at once is that each individual pencil can have constant rank at every geometric point.

## 1. Setup and results

Fix $k=\mathbb F_q$. Let a supplied unital algebra $\Lambda\subseteq\operatorname{End}_k(V)$ have radical $I$. In addition to the factors allowed in [Mixed.md](Mixed.md), allow factors
$$
 S_\nu=\operatorname{Mat}_2(E_\nu),\qquad E_\nu=\mathbb F_{q^{d_\nu}} .
$$
As there, the label map is a fixed isomorphism times a unit of $\Lambda$. Absorb that isomorphism into the target and record its determinant. The equation is $hA(v)g^{-1}=B(fv)$ with $f\in\Lambda^\times$.

For each additional factor use a copy $W_\nu$ of its natural simple module $E_\nu^2$ in $\{v\in V:Iv=0\}$. The other factors act by zero there. Require such a copy and a nonempty rank-drop set from Section 2 on it. The copy can be specified, or found by matrix units on the indicated annihilator. One may try any polynomial list of copies, including invariant subspaces in a supplied or recovered marking. Any successful choice on the source can be used for both comparisons since the allowed maps preserve every $\Lambda$-submodule. No matching of the different simple copies has to be guessed.

**Theorem.** Under these hypotheses the following results hold for the complete set of simultaneous determinant triples.

1. For a bounded number of additional factors, there is a deterministic polynomial-time algorithm without an oracle.
2. For any number of factors there is a deterministic polynomial-time Turing reduction to ordinary tensor isomorphism over $k$.
3. The oracle is unnecessary for any number of factors if, for each one, the chosen rank-drop set either consists of one point or has between three and a fixed constant $C$ points. A bounded number of exceptions subject to the general nonemptiness condition is allowed.

All dimension and pencil tests below are polynomial in the explicit input size for fixed bounds. These are informal proofs. A general $\operatorname{Mat}_2(E)$ action need not satisfy the rank hypothesis.

## 2. Intrinsic tests on two embeddings

Suppress $\nu$, let $E=\mathbb F_{q^d}$ and work over $E$. In $W\otimes_k E$ the $d$ two-dimensional components are indexed by embeddings, in cyclic order. Choose coordinates on the first one and use successive Frobenius transforms as coordinates on the others. The label action of a matrix $F\in\mathrm{GL}_2(E)$ in these coordinates is by $F,F^{[q]},\ldots,F^{[q^{d-1}]}$, with brackets denoting entrywise powers. Write $A_i(x)$ for the tensor restricted to component $i$, a matrix pencil in the column vector $x=(x_0,x_1)^{\mathsf T}$ over $E$. We can choose any component to be first.

In addition to $A_0(x)$ one may test the two pencils together, vertically or horizontally, using
$$
 \begin{pmatrix} A_0(x)\\ A_j(x^{[q^j]})\end{pmatrix},
 \qquad
 \begin{pmatrix} A_0(x)& A_j(x^{[q^j]})\end{pmatrix},
 \quad 1\le j<d .
$$
Use shifts with $q^j$ bounded by a fixed polynomial in the input size. Replacing $x$ by a scalar multiple preserves the ranks by separate row or column scaling. Their geometric rank-drop sets in $\mathbb P^1$ are the points where the rank is strictly below generic rank. Indeed the two arguments transform compatibly since $(Fx)^{[q^j]}=F^{[q^j]}x^{[q^j]}$. Vertical stacking uses the same input map and a repeated output map, and horizontal stacking uses the repeated input and one output map. Thus for any allowed transporter $F$ maps the entire chosen set of $A$ onto that of $B$. This is also independent of the chosen initial basis up to a projective change.

Compute generic rank over the univariate function field in the affine chart and choose a nonzero maximal minor. Its degree is bounded by the number of rows or columns times $q^j$. Factor it over $E$, test ranks at a root of each factor and include infinity by a separate rank test. The case of generic rank zero gives the empty set. This determines the points by Frobenius orbits with polynomial degrees, without forming a common splitting field. Compare generic ranks and the lists of orbit lengths on source and target. Reject mismatches. We require a nonempty set on each designated module.

## 3. Reduction after a point match

Fix one source point $\ell$ of residue degree $r$ over $E$ and try the target points of the same degree. A match is a linear condition on the entries of $F$ over $E$, by requiring $F\ell\subseteq\ell'$ in the common degree-$r$ extension. The number of choices is polynomial. Invertibility makes the inclusion an equality.

If $r=1$, the algebra fixing $\ell$ is an upper triangular algebra in adapted coordinates. If $r=2$, after extension the map must preserve both the line and its different Frobenius conjugate. The rational diagonal maps in that conjugate pair form a quadratic field over $E$, by assigning the two conjugate diagonal entries. If $r\ge3$, preserving at least three different lines forces a linear map to be scalar, even without assuming invertibility. In all cases the point-fixing algebra has commutative semisimple quotient. Between two points of degree one or two an invertible map can be chosen by adapting bases, using a vector and its conjugate for the quadratic pair. With at least three conjugates a matching projectivity is unique if it exists, and can be found by the linear equations followed by an invertibility check.

For a choice on every additional factor form the preimage in $\Lambda$ of the product of the new point-fixing algebras and the unchanged factors. Its radical is the inverse image of the product of their radicals, since the old kernel $I$ is nilpotent. A fixed matching matrix on each constrained factor lifts to a unit of $\Lambda$ using a semisimple section. Thus the remaining label condition is exactly one coset of units of the new algebra. Absorb the preliminary change and adjust its determinant. Apply [the mixed theorem](Mixed.md) to the actual tensor pair. Even if other points are not explicitly constrained, every genuine solution must respect the sets, and solutions found under the weaker specified matches are genuine. This proves assertion 1 by taking the union over the polynomially many choices when the number of factors is bounded.

## 4. Arbitrarily many factors with an oracle

Use the disjoint union of the point sets, keeping the factor indices. To describe all permutations induced on the sets we need only one realized base matching and generators of the realized permutation group of the source. Both are obtainable by a polynomial number of ordinary TI queries with specified point matches.

Here are details of the query. Use the fixed-system compiler [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135) for a constant number of tensors of order at most three. A pinned space of dimension $n$ is specified by the first basis vector and the forward shift, forcing the identity. To require $f\in\Lambda^\times$ take $n=\dim V$ and encode the subspace
$$
 \{(a v_1,\ldots,a v_n):a\in\Lambda\}\subseteq V^{\oplus n}
$$
using an input basis $v_1,\ldots,v_n$. A tensor product map from a pinned $k^n$ and $V$ forces the direct sum action of $f$. A subspace is specified by an injection from a new space. Preservation of the displayed subspace is precisely $f\Lambda=\Lambda$, equivalent to $f\in\Lambda^\times$ since $1\in\Lambda$ and $f$ is invertible.

For each required point pair choose a common extension $K_i/k$ for its two lines in $V\otimes_k K_i$. A point on embedding zero comes with such a field, of degree $dr$ in the preceding notation. Different lines of a finite field of the same degree can be written in one model by a field isomorphism. Pin the direct product $\prod_i K_i$ as a vector space and force the action on $(\prod_i K_i)\otimes_k V$ by its tensor product map. Mark the direct sum of the specified source lines and the corresponding target direct sum as subspaces there. This forces all matches individually since the extended action preserves every summand. The size is polynomial, the number of spaces and maps is constant, and there is no large compositum.

For a base comparison fix images one at a time, testing feasibility of each choice with the matches already imposed. For the source group do this also with each successive pointwise stabilizer, completing one permutation above every feasible next image. The completed permutations generate the group by the usual stabilizer chain, since the representatives cover the cosets of the next point stabilizer. Only polynomially many calls are required.

To compute determinants above a fixed full permutation, impose all its matches at once. On each factor intersect the linear point conditions, obtaining a space of matrices between the two configurations. A matching unit exists by construction, and an explicit one is obtained from a single line as in Section 3 if there are at most two geometric points, taking both line conditions when there are two rational points. With at least three points use the unique projective map determined by any three, or solve the full linear system over $E$ in dimension four. The pointwise-fixing algebra has commutative semisimple quotient, being a finite-dimensional subalgebra of a triangular algebra over an extension. More explicitly it is a scalar field, a diagonal algebra, a quadratic field, or the one-point triangular algebra above. The preimage construction of Section 3 applies.

Evaluate these determinant sets for the base match, the source identity permutation and the source generator permutations. The images over the source permutations together with that over the identity generate the stabilizer determinant subgroup, since lifts of a permutation differ by the kernel. Translate by one base triple. This proves assertion 2.

## 5. Many factors with a bounded projective stabilizer

First treat any bounded number of exceptions by Section 3. A singleton set is a rational point over its corresponding $E$, so impose that single match as there. For each remaining set of size between three and $C$, list its possible projective matches by testing the at most $C!$ permutations. Use the line equations on $2$ by $2$ matrices as in Section 4. Because at least three geometric lines are present, each feasible permutation corresponds to exactly one projectivity. Reject if none are feasible. Pick one such match per factor, lift their tuple by a semisimple section, and absorb the resulting fixed label change into the target. This leaves the subgroup above the setwise projective stabilizer on each factor. All genuine comparisons are retained. Checking the tensor equation within this subgroup is sufficient.

We explain why this subgroup works in the mixed calculation despite the fact that stabilizing a finite set of lines is generally not an algebra condition. For one factor let $J\subseteq\mathrm{GL}_2(E)$ be the preimage of the set stabilizer $D\subseteq\mathrm{PGL}_2(E)$, so $|D|\le C!$. Increase the common smooth cutoff of [Mixed.md](Mixed.md) past $C!$ and two. Write $E^\times=T_s\times T_l$ for the smooth and remaining parts. There is a retraction of $J$ onto its central large scalar subgroup, given by
$$
 g\longmapsto \left(\operatorname{pr}_{T_l}(\det_E g)\right)^{1/2} I .
$$
The square root here uses the inverse of two modulo $|T_l|$. This is the identity on large scalars. Its kernel $J_s$ projects onto $D$, with kernel the smooth scalars. Thus $J=J_s\times T_l$. To produce generators of $J_s$, take arbitrary lifts of the listed projectivities and divide by the retraction, then add a generator of the smooth scalar group. The smooth order and all required logarithms there are handled by prime-power digits.

With these replacements the proof of the mixed theorem applies as follows.

* The kernel $1+I$ is unchanged before the singleton or fixed-line restrictions. After any such restrictions use the new radical from Section 3. Each $J_s$ has a two-step normal series with bounded top factor and smooth cyclic bottom factor. Use the table of projective permutations for the bounded factor, then smooth scalar coordinates. This gives the same generator, sifting and projection operations as for the bounded and cyclic coordinates in [MixedBlocks.md](MixedBlocks.md), including a normal chain with successive factors bounded or cyclic after the radical. All terms are normal in the whole smooth diagonal group. Intersecting with an arbitrary surviving subgroup preserves these properties. The proof of the splitting lemma uses only these coordinate kernels, not an embedding of $J_s$ in a direct product of its two factors.
* The large diagonal groups commute with all smooth diagonal elements. Their action on the labels has the same finite-field weights as ordinary field multiplication on a space of multiplicity two. Hence the central correction, block recursion and terminal scalar comparisons of Sections 2–4 of the mixed proof apply. The algorithm on the other two modes still uses the original kernel algebra in their endomorphism spaces.
* The output permutation group bounds are unchanged since the additional nonabelian factors have bounded order. All degree and size bounds remain polynomial for fixed $C$. Restoring the preliminary changes gives the desired determinant sets.

This proves assertion 3. The distinction between one and two points matters for this proof. In a pair of lines a permutation can invert an unbounded diagonal torus, whereas the large kernel in the construction with at least three points is central.

## 6. Examples with no rank drops on individual pencils

Fix $d\ge3$, put $E=\mathbb F_{q^d}$ and take labels $V_0=E^2$ with all allowed maps in $\mathrm{GL}_2(E)$. Over $E$, index the $d$ split components by $i$ modulo $d$. Use input blocks $X_i$ of dimension two and output blocks $Y_i,Y'_i$ of dimension one. Frobenius shifts each family of blocks by one in their displayed bases. These spaces descend to $k$ since fixed coefficients on each cycle are successive conjugates of one element of $E$.

Fix $A_*\in\mathrm{GL}_2(k)$. The slice of the data tensor at $x$ in component $i$ has only two nonzero blocks
$$
 X_i\xrightarrow{x^{\mathsf T}}Y_i,\qquad
 X_{i-1}\xrightarrow{(A_*x)^{\mathsf T}}Y'_i.
$$
These formulas are Frobenius-compatible, so the tensor is rational. Every single component pencil has constant rank two away from zero, including over the algebraic closure. The vertical stack for components $0,1$ has rank four except where its two rows on $X_0$ are proportional. There it has rank three. Its rank-drop set is exactly
$$
 [x]=[A_*x^{[q]}].
$$

There are $q+1$ distinct geometric solutions. The homogeneous equation is the vanishing of the two-column determinant of $x,A_*x^{[q]}$, of degree $q+1$. At a root, a variation transverse to the line has nonzero derivative since the second column has zero derivative and is nonzero on the given line. Thus the equation is nonzero and has no repeated projective root. On this set the $q$-power permutes the points by $A_*^{-1}$, so the residue degree over $E$ is the orbit length for $A_*^{-d}$.

* For $A_*=I$ every point is rational over $E$.
* For odd $q$ take a nonsplit involution in the projective group, for example the matrix with rows $(0,c),(1,0)$ for a nonsquare $c\in k^\times$. It fixes no point of this set, since a fixed point would also be fixed by $q$-Frobenius. For odd $d$ every point therefore has degree two.
* Take multiplication by a generator of $\mathbb F_{q^2}^\times$ on the two-dimensional $k$-space $\mathbb F_{q^2}$. Its projective order is $q+1$. Any nonidentity projective power has the same two nonrational eigenlines, which cannot belong to the displayed set. Thus when $d$ is coprime to $q+1$ all points have degree $q+1$ over $E$.

For rational data with no supplied label restriction use [the intrinsic repeated-summand construction](Application.md). Take any number of independent factors. For each replace the label component $V_0$ by $V_0\oplus V_0$ and distinguish the two copies and the graphs of $I$ and $\xi I$, where $\xi$ generates $E$ as a field over $k$. Regard all four as subspaces of the entire label space, supported on this factor. They are distinct and proper. Give every marked subspace a distinct multiplicity as in that construction, while the data tensors above use just the first copy on each factor, in separate data blocks. The multiplicity gaps recover the ordered kernels and their label matchings intrinsically. A map preserving both copies preserves their direct sum, the identity graph forces both actions equal, and the other graph forces commutation with $\xi$. Thus the label algebra is exactly the product of the diagonal copies of $\operatorname{Mat}_2(E)$. The distinguished first copies can be used in Section 2.

The added elementary summands do not spoil the rank tests. Each marked subspace meets the tested first copy either in that entire copy or in zero. Hence the quotient map on the first copy is zero or injective, also after extending scalars. A marked elementary summand with one-dimensional input therefore contributes constant rank zero or one to an individual pencil and likewise to the vertical stack. The direct sum adds these constants to the data ranks. In particular the intrinsic examples have arbitrarily many unbounded-degree two-dimensional factors, all with constant individual pencil ranks and with the rank drops required in assertion 3. All determinant calculations apply to the whole tensor, including the added summands.
