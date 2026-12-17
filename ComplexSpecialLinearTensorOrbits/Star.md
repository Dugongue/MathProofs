# Exact special-linear tensor isomorphism from a star of low-rank slices

We consider [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/abs/2306.03135). Coefficients in the input are Gaussian rationals in binary. All changes of basis are over the complex numbers. We test actual orbits, including nonclosed orbits.

**Theorem.** Fix $k\ge2$, write $d=k+1$, $r=n+k$, and suppose $r>2d$. For a tensor of format $n\times a\times b$ write $T(x)$ for its matrix of linear forms in the first-mode dual coordinates. Let W be the span of its $(d+1)$-minors. The following condition can be recognized deterministically in polynomial bit time.

There are r linear forms $l_i$ such that every n are independent and W is the span of the products $\prod_{i\in I}l_i$ for $|I|=d+1$.

If either tensor meets this condition, ordinary and special-linear equivalence can both be decided deterministically in polynomial bit time. In fact we recover all possible values of the determinant character on ordinary transporters, as either the entire multiplicative group or a polynomial list of algebraic numbers (possibly empty). No decomposition, marking, factorization field or smoothness promise is part of the input.

**Example.** This covers a general sum of $n+k$ simple tensors in format $n\times n\times n$ for $n\ge2k+2$, with k fixed. Generality here is in the summands. This is a special locus in the ambient tensor space. More generally suppose
$$
 T(x)=\sum_{i=1}^r l_i(x)b_i c_i^t
$$
with the stated independence on the first list. If the other lists have Kruskal ranks p and q (every p or q columns independent, respectively) with $p+q\ge r+d+1$, the condition holds. Indeed Cauchy–Binet expresses the minors using the claimed products with coefficient columns
$$
 (\bigwedge_{i\in I} b_i)\otimes(\bigwedge_{i\in I} c_i).
$$
These columns are independent. For fixed I distribute the other indices into two sets of sizes at most $p-|I|,q-|I|$. On each side apply an exterior functional obtained by wedging with the assigned columns and evaluating against a functional nonzero on the resulting wedge for I. Together they kill every other column. This is a sufficient test, not a requirement on a decomposition in the algorithm.

The method combines compound matrices, finite configurations and a determinant test on a linear intertwiner space. For related algebraic decomposition methods see [Domanov and De Lathauwer](https://arxiv.org/abs/1501.07251). We recover a configuration of hyperplanes in the slice coordinates and never need to pair individual tensor summands across all three modes.

## 1. Reading the points from one degree of equations

Under the condition, the common projective zeros of W are the points $p_S$ indexed by the d-subsets S of $[r]$, where precisely the forms in S are nonzero. Indeed at least $r-d=n-1$ forms must vanish and any n are independent. Conversely every $n-1$ vanish at a unique point, which is on no further hyperplane. Let $N=\binom rd$.

The degree-d products indexed by S form a basis of the space of degree-d forms, since their evaluations are diagonal and its dimension is N. In degree $d+1$ the quotient by W has dimension N too. To see this, multiply each basis product by the entire space of linear forms. The $n-1$ forms with indices outside S multiply it into W, leaving at most one dimension for each S. Evaluation shows that all N dimensions are needed.

For any linear form z, multiplication by z gives a square matrix from degree d to this quotient. Reject a wrong dimension. Find a form u whose matrix is invertible and a form v whose multiplication matrix composed on the left with the inverse u-matrix has simple spectrum. On the desired class these conditions say that u avoids the N points and $v/u$ separates them. Try coefficient vectors $(1,t,\ldots,t^{n-1})$ at successive integers. Each forbidden point or pair excludes at most $n-1$ choices, so polynomial lists suffice.

In evaluation coordinates all normalized multiplication operators are diagonal, with diagonal entries $z(p_S)/u(p_S)$. Require the operators for coordinate variables to commute with the separating one. Obtain their entries as polynomials in that operator by linear algebra on its first N powers, which span its centralizer because the spectrum is simple. This describes the candidate points without adjoining their roots. Their coordinate algebra is the univariate polynomial ring over the base field modulo the characteristic polynomial of the separating operator. Require distinct valid points normalized by u and vanishing on W. The verification below rules out spurious configurations.

## 2. Reconstructing the original hyperplanes

Join two points when their projective line contains at least $d+1$ of the points. This is exactly the Johnson graph on d-subsets. Indeed let $h=|S\setminus T|$. In the injective coordinate system given by the r forms, the line uses $d+h$ positions. For a point of support d, exactly h of these positions must vanish. A position vanishes at only one point on the line, so at most $(d+h)/h$ such points occur. For $h>1$ this is less than $d+1$. For $h=1$ the points supported on d of the $d+1$ positions all lie there, since the other $n-2$ hyperplanes cut out that line.

We give a bounded-tuple procedure to reconstruct the labels, including the details needed when the points are algebraic. In the Johnson graph, cliques are contained in stars (all sets containing a fixed $(d-1)$-set) or tops (all sets inside a fixed $(d+1)$-set). Indeed, relative to an adjacent pair a common neighbor either contains their intersection or lies inside their union. A neighbor exclusively of one kind is not adjacent to a neighbor exclusively of the other. Consequently a clique of size $d+1$ with no further common neighbor is exactly a top, since stars have size $r-d+1>d+1$.

Order a top as $S_0,\ldots,S_d$ where $S_j$ omits label j of its union U, using local names. For any vertex T compute $s_j=d-\operatorname{dist}(S_j,T)=|S_j\cap T|$ by shortest paths. Then
$$
 1_{\{0\in T\}}=\frac1d\sum_j s_j-s_0 .
$$
The points with indicator zero span the hyperplane of the omitted label 0. They lie in it, and choosing n forms including that label gives $n-1$ independent dual basis points in it. Every label occurs. Thus these intrinsic tests recover the unordered set of forms up to scaling. In particular every tensor transporter must respect this set contragrediently on the slice variables.

## 3. Exact arithmetic without a splitting field

We detail how to perform the incidence computations. Throughout, a reduced finite point algebra is a product of number fields, with one coordinate per geometric point after extension to the complex numbers. A squarefree univariate representation is enough. For any fixed number j of points use its j-fold tensor product. It has dimension $N^j$ and is reduced since after scalar extension it is a product of copies of the ground algebraic closure.

* Coordinate equalities or vanishing of minors are tested componentwise. For an element f the indicator of its zero set is the identity on the kernel of multiplication by f and zero on its image. These are complementary by reducedness. Apply this projector to the unit. Boolean operations on indicators are arithmetic.
* To count completions of a tuple, take the partial trace over the extra factors, that is, sum over the extra point coordinates. On a product of copies of the field this is ordinary summation. Thus existence is a nonzero test. This handles collinearity counts, paths up to length d, top tests and the displayed membership rule. Reject failed required distances or nonbinary indicators on the selected tops. Each operation uses only boundedly many point slots.
* With the top fixed as a parameter, find its hyperplane by solving for the linear forms whose evaluations multiplied by the zero-membership indicator vanish in the extra point algebra. Equating coefficients in a basis of that extra algebra gives linear equations over the algebra of selected tops. Require a one-dimensional solution on every component. One can split the parameter algebra into fields by factoring a separating polynomial. A separating linear combination of basis elements is found by the same moment-curve bound as in §1, since different embeddings differ on some basis element. Express the basis back in powers by linear algebra.

Normalize the resulting hyperplane vectors by one common rational linear functional avoiding all of them, again by integer trials. Choose a second functional separating the distinct normalized vectors. For a trial take the squarefree part of the characteristic polynomial of its value in the top algebra and test if all vector coordinates are polynomials in that value. This succeeds precisely when equal trial values imply equal vectors, by interpolation or scalar extension of the linear system. This gives a squarefree point algebra for the **distinct** vectors. Require its dimension r.

Finally verify directly that every n forms are independent and that W equals the claimed span. For independence compute the kernel of the matrix of r columns in rational coordinates as described in §4, and test instead every complementary k-row minor of a kernel basis on distinct k-tuples. The complementary minors vanish together by projecting the kernel to these k coordinates. For the span, form the degree-$(d+1)$ product on distinct tuples in the point algebra and take its coefficient vectors in any base-field basis of that algebra. After scalar extension these span exactly the products on individual tuples. Equality of spans is a rank test. This proves recognition even on negative inputs.

All steps so far have polynomial bit cost for fixed k. Use exact linear systems by minors or fraction-free elimination, characteristic polynomials by interpolation and deterministic polynomial-time [number-field factorization](https://doi.org/10.1137/0214015). The tuple dimensions and matrix sizes are polynomial. There are boundedly many successive stages of linear algebra and bounded-slot joins for fixed k. At each stage determinants of polynomial order on polynomial-bit entries have polynomial bit length, as do powers of polynomial exponent, by expansion or the norm bound for products in a fixed multiplication table of polynomial bit size. Trial parameters have polynomial size and each trial starts from unchanged data. In particular we do not factor a polynomial successively over a tower containing all its roots.

## 4. A short list of first-mode changes

Let A be the $n\times r$ matrix of normalized column vectors of the forms over a splitting field. A Gale matrix G has size $r\times k$ and columns a basis of $\ker A$. Its rows give r projective points in dimension $k-1$, any k independent. They are distinct since $k\ge2$. To compute this in the point algebra B of the r labels with coordinate functions $a_i\in B$, take the kernel of
$$
 b\longmapsto(\operatorname{Tr}_{B}(a_i b))_{i=1}^n.
$$
In split coordinates this is precisely A. A rational basis of the kernel gives k coordinate functions on the labels.

If a projectivity matches the original configurations under a permutation, the same permutation matches their Gale points by a projectivity. This follows by taking kernels of the equation relating the column matrices by left multiplication, permutation and invertible diagonal scaling. An ordered $k+1$ distinct Gale points form a projective frame. Thus it suffices to try all pairs of ordered frames and their unique matching projectivity. The number is at most $r^{2k+2}$. Use the algebra of the two frame tuples and split it into fields as in §3. Solve for projectivities in each component by the usual frame equations. Over that field the matching relation on all labels is computed by vanishing of two-row minors expressing proportionality in Gale coordinates. Test that every label has exactly one partner in either direction by partial traces.

For each surviving permutation solve the linear system for an original n-dimensional map sending every source column into the corresponding target line. The equations are the two-row minors for a variable matrix times the source column and the target column, multiplied by the matching indicator and expanded in the pair algebra. Require an invertible solution. If one exists the linear solution space is one-dimensional, since a map preserving the lines of a projective frame, even if singular, is scalar. Indeed it is diagonal on the first n and the last has no zero coordinates. Thus the procedure requires no generic search in a matrix space. With $T$ viewed as an element of the first space tensored with matrices, the forms are first-space vectors. The resulting matrices R act on that space, so the slice substitution is $x\mapsto R^t x$.

## 5. Completing each candidate and reading the determinant

Let the target be U and let $V=(R\otimes I\otimes I)T$. Solve
$$
 P V_i=U_i Q
$$
for all slices, with P of size a and Q of size b. This is the morphism space H between the two representations of a quiver with two vertices and n parallel arrows. Invertible solutions give the remaining changes $P,Q^{-t}$. We include a deterministic pointwise test so no bound on the number of arrows is needed.

Let E be the endomorphism space of V and J the reverse morphism space from U to V. For $f\in H$ compute the rank of
$$
 E\to J^*,\qquad e\mapsto [g\mapsto\operatorname{tr}(gfe)]
$$
using the sum of the traces at the two vertices. Start at zero. While possible increase this rank by adding t times one member of a fixed basis of H, trying integers from 0 through $\dim E+1$. At termination accept an ordinary completion precisely if the resulting f is invertible.

To prove the test, only consider the case when an isomorphism exists and identify U with V using any such isomorphism for the argument. Then H and J identify with E. The trace pairing on E has radical exactly its Jacobson radical. Indeed that nilpotent ideal pairs to zero. On a composition series of the faithful E-module given by the two vertex spaces together, trace is a sum of ordinary matrix traces with positive multiplicities on every simple factor. Every factor occurs since otherwise a lift of its identity would act strictly triangularly and be nilpotent, impossible in the quotient. Characteristic zero makes the induced trace pairing nondegenerate. This argument can be read after scalar extension to the complex numbers.

Thus the measured rank is $\sum_j m_j\operatorname{rank} f_j$ in the semisimple quotient $\prod_j M_{m_j}$. If f is not a unit, in some singular block one basis direction must send some kernel vector outside the image, since the basis spans the full quotient. A minor one size larger then has nonzero linear term in t in adapted bases. Other block ranks do not decrease for generic t. Hence the measured rank increases generically. A nonzero minor of the measured map has degree at most $\dim E$, so the integer trials find an increase. The number of steps is at most $\dim E$. Coefficients of f stay small in the fixed basis since only bounded integer increments are made polynomially often.

Write $l=\operatorname{lcm}(n,a,b)$. For an invertible solution record
$$
 \eta=\det(R)^{l/n}\det(P)^{l/a}\det(Q)^{-l/b}.
$$
Every other solution for this R is obtained by composition with a unit of E. Check on a basis of E whether
$$
 (l/a)\operatorname{tr}(e_a)-(l/b)\operatorname{tr}(e_b)=0 .
$$
If it fails the character on the units has full image by exponentiating a direction with nonzero derivative. If it holds, the character is constant one because the unit group is connected (a nonempty open subset of an affine space) and the differential vanishes everywhere by translation. Thus this candidate contributes either the whole group or just $\eta$. Changing R by a scalar can be compensated by the reciprocal scalar on P without changing the recorded value.

Take the union over candidates, including all embeddings of the finite coefficient fields. Values can be listed by defining polynomials with all their roots, using multiplication matrices. A special-linear transporter exists precisely when the union contains one. Necessity follows from determinants. For sufficiency split each general-linear matrix into a scalar and a determinant-one matrix. The product of the scalars has l-th power one, and all l-th roots are products of n-th, a-th and b-th roots. Thus the scalar factors can be chosen to have product one. This step uses complex solutions.

The algorithm is polynomial for each fixed k. If only one input is initially known to satisfy the condition, recognition on the other is necessary by invariance of the minor span. The procedure therefore decides this restriction of the special-linear problem even without a TI oracle. It gives the corresponding many-one reduction by outputting a fixed ordinary yes or no pair. It does not bound the general case with growing k, treat k equal to one by the Gale argument, or decide descent of a complex solution to the input field.

## Interaction with Bell pairs

For the labelled Bell padding of [Bell pairs and special-linear tensor orbits](ComplexInvariants.md), suppose the cores are supplied in the above class and the padded mode sizes have least common multiple L. For any transporter with value $\eta$, the extended transporter has character $\eta^{L/l}$. The cancellation and determinant correction theorem there shows that special-linear equivalence of the padded tensors is equivalent to the existence of a recorded value satisfying $\eta^{L/l}=1$. Indeed a core scalar ambiguity in $\mu_L$ has exactly such an l-th power, and every scalar whose l-th power satisfies that equation is in $\mu_L$. Thus the same finite list answers all labelled padding queries on these cores. No recovery of a hidden padding is assumed.


## 6. The first overcomplete cube, including repeated relation entries

Here is a separate solution for k equal to one, where the Gale points of a frame all coincide. Assume $n\ge4$ and a cube expressible as
$$
 T=\sum_{i=1}^{n+1}a_i\otimes b_i\otimes c_i
$$
with the first two lists projective frames (any n independent) and the last spanning with Kruskal rank at least four. This includes general sums in the stated format. The same conclusions on recognition, decision and determinant values hold in polynomial bit time.

The compound criterion applies since $n+4=r+3$. Sections 1–3 work for $d=2$, $r>4$. Thus the first list of lines is intrinsic. At the point for the pair $i,j$ the slice has column space $\langle b_i,b_j\rangle$ by independence of the two right factors. Intersect these spaces over j different from i to obtain the line of $b_i$. This recovers the second frame already paired with the first. Concretely it suffices to intersect the spaces for two distinct partners. Over the point algebra of labels, the pair point is found by annihilating all columns but the two, using the mask for the other labels as in §3. Intersections can be computed on ordered triples of distinct labels and, after normalization, checked to depend only on i by comparing on pairs of triples. This uses bounded tuple sizes.

Normalize each of the two frames to have column sum zero. Namely normalize representatives by a common avoiding functional, compute the single relation by the trace construction and multiply the columns by their corresponding nonzero coefficients. The result is unique up to one common scalar per frame. The $a_i\otimes b_i$ are independent. Indeed a relation contracted at a pair gives a relation between two independent $b$ vectors with nonzero evaluation factors. Thus the third vectors are uniquely determined in these normalizations. Recover them by linear equations over the input field with unknown coordinate functions in the point algebra, summing products by trace. Check all frame conditions, the tensor identity and the third-list rank and four-column tests. These give a recognition procedure.

Denote the three normalized column matrices by A, B, C. Choose a nonzero vector v spanning the kernel of C, represented in the same point algebra. Use primes for the second tensor. An equivalence must permute the first two frames simultaneously, since the paired lines came from the slice spaces. For a permutation matrix $\Pi$ sending source labels to target labels define maps by
$$
 P A=A'\Pi,\qquad Q B=B'\Pi,\qquad R C=C'\Pi.
$$
The first two are well defined and invertible. The third exists and is invertible exactly when $\Pi v=\kappa v'$ for a nonzero scalar $\kappa$. These maps give a transporter. Conversely any transporter has this form up to three common scalars of product one by frame uniqueness and independence of the paired products. In particular the determinant product is unchanged by those scalars.

It suffices to enumerate $\kappa$ as the ratio of a nonzero entry of v to a nonzero entry of $v'$, using one pair of labels. Compare the multisets of entries of v and $\kappa v'$ via characteristic polynomials of multiplication in their point algebras. If equal and all entries distinct, matching by equality is unique and Section 4's linear systems, now imposing the exact column identities, compute all three maps.

For repeated entries there is a way to avoid choosing one of factorially many matchings. Append to each of A and B the constant row $1/r$, and to C any row h with $hv=1$. Denote the square matrices by $\widehat A,\widehat B,\widehat C$ and write D for the product of their determinants. Do likewise in the target. Then
$$
 \det P\det Q\det R=(\det\Pi)\frac{D'}{\kappa D}.
$$
Indeed the extended changes of basis for A and B have bottom-right entry one and upper-right block zero. For C the bottom-right entry is $\kappa$ by evaluating on v. Taking determinants gives the formula. Both signs occur by swapping equal entries. Compute $D^2$ without ordering the labels, as the product of the three determinants of $\widehat A\widehat A^t,\widehat B\widehat B^t,\widehat C\widehat C^t$. Entries of these matrices are traces of products, and h can be chosen by a single trace equation. Thus the squared value determines both possible answers, including when v has zero entries. The special-linear test is membership of one in the determinant-product set, as above.

In particular this and the fixed-$k\ge2$ result cover general sums of $n+k$ simple tensors in every fixed positive excess for $n\ge2k+2$. They do not assume the summands are defined over the coefficient field.


## 7. A polynomial bound on the residual finite ambiguity

For tensors in the theorem with $k\ge2$, let P be the image of the ordinary stabilizer under the character of §5. Either P is the full multiplicative group or
$$
 |P|\ \mid\ r(r-1)\cdots(r-k).
$$
Indeed the subgroup acting projectively trivially on the distinguished mode has either trivial or full character by the fixed-matrix calculation. In the finite case the character therefore factors through the projective first-mode image. That finite group acts faithfully on the labels, and freely on ordered $(k+1)$-tuples of distinct labels. Fixing such a tuple fixes a Gale frame pointwise, hence fixes every label and then the original projective map. Count the orbits on ordered tuples. In the case of §6 the analogous bound is $|P|\le2r$. For a fixed source nonzero relation entry there are at most r ratios, with at most two signs per ratio.

For a cube of side n the ordinary orbit consequently splits into special-linear scalar classes with equivalence $sT\sim tT$ precisely when $(s/t)^{n|P|}=1$ for nonzero s and t if P is finite. Indeed the character on the scalar change in one mode is $(s/t)^n$ and the finite subgroup P consists of all roots of unity of its order. When P is infinite there is one class. This connects the decision result to the stabilizer periods studied in [Every stabilizer period on polystable complex tensor cubes](ComplexStructure.md). No closed-orbit assumption is required here.
