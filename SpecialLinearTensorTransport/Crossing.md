# A sharp defect threshold for equivariant matrices on cubes

Two approaches to special-linear tensor isomorphism use matrices built from the tensor. An inverse can supply missing dual indices, as in [Extraction](Extraction.md). A small kernel and cokernel can carry the error terms in a determinant identity, as in [Orientation](Orientation.md). We give a common obstruction to extending these approaches to large equal-sided cubes. It applies even if the matrix entries need only be equivariant **as functions on finite-field points**, and even if the desired rank is achieved at just one input.

## 1. Statement

Let $k=\mathbb F_q$, let $V_1,V_2,V_3$ be independent $n$-dimensional spaces, and put
$$
 A=V_1\otimes V_2\otimes V_3,\qquad G=\prod_{i=1}^3\mathrm{GL}(V_i).
$$
A letter is $V_i$ or $V_i^*$. Our words are tensor products of exterior powers of letters. Their length is the sum of the exponents. The empty word is $k$. Allow **arbitrary finite direct sums and equivariant direct summands** of words of length at most $h$. In particular this includes ordinary tensor words, and the exterior powers themselves are allowed in small characteristic without any splitting hypothesis. Symmetric powers obtained by symmetrizing in invertible factorial degrees are included as summands.

Take two such representations $P,Q$ and any function
$$
 F:A\longrightarrow\operatorname{Hom}(P,Q),\qquad
 F(gT)P(g)=Q(g)F(T)
 \tag{1}
$$
for the finite group. Let $D$ bound the total degree of each entry in its unique reduced polynomial representative, in which each variable has exponent below $q$. Assume
$$
 h\ge1,\qquad n\ge 8\max(2,h)^4,\qquad
 D+2h<(n-2h)(q-1).
 \tag{2}
$$
Write the two defects for the dimensions of the kernel and cokernel.

**Theorem.** If both defects are strictly below $n^2-n$ at one tensor, the rank is constant on all tensors. More precisely, after adjoining the identity of a fixed representation, equivariant polynomial changes of source and target with polynomial inverses carry $F(T)$ to the stabilized $F(0)$. The kernel and cokernel families are thus equivariantly isomorphic to their constant families at zero.

* If both defects are below $n$, those constant defect spaces are trivial representations. In this case $P$ and $Q$ have identical determinant characters, and stabilization can be omitted.
* In the square case under the first bound the determinant is constant. If $F$ is invertible anywhere, its inverse everywhere is a polynomial equivariant. In particular passing to this inverse gives no access to any rational functions with essential denominators.

The rank threshold is exact. Take the direct sum of $T:V_1^*\to V_2\otimes V_3$ and its transpose. This square matrix has both defects $n^2-n$ on all full first flattenings, and vanishes at zero. The smaller threshold for trivial defects is also exact, as seen from the zero endomorphism of $V_1$.

All conclusions hold over a coefficient extension with the same finite input points, provided the representations there are formed by the stated operations on the extended words. This allows extension-field coefficients, restriction of scalars and fixed linear combinations such as traces back to $k$. Section 6 treats determinant twists.

The wire-counting perspective comes from [OpenAI, *Arithmetic tensor geometry*, §1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/paper.pdf). Here the estimate is elementary and exact. A single common subspace kills every diagram forced to consume a pair of input letters, regardless of the number of copies. For the flattening context see also [Kothari, Moitra and Wein, §2.2](https://arxiv.org/pdf/2411.14344#page=11). Unlike the group projection problem in [Marginals](Marginals.md), the input entries can be used in the matrix itself. The theorem concerns this matrix method only. It leaves unrestricted reductions in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) open.

## 2. Finite-field equivariance forces ordinary diagrams

We first prove a degree bound for the left action of $\mathrm{GL}_b(k)$ on $b$-by-$m$ matrices. A nonconstant invariant function has reduced degree at least $b(q-1)$. Indeed, choose a matrix of minimum rank $r$ where its value differs from the value at zero. Take a basis of its row space. Partition the $b$ row positions into $r$ nonempty sets. In the $i$th set, fill each row with an independent variable times basis row $i$. The value differs from the value at zero exactly when every set has a nonzero variable, and then has the same prescribed value by row equivalence. The indicator of this condition is
$$
 \prod_{S}\left(1-\prod_{j\in S}(1-z_j^{q-1})\right).
$$
It has reduced degree $b(q-1)$, and linear substitution followed by reduction cannot increase degree. This proof works for coefficients in any extension.

First work with individual ordinary tensor words. Curry each matrix block into an output tensor, turning source letters into duals. Write $r_i,s_i$ for the numbers of upper ($V_i$) and lower ($V_i^*$) slots. Evaluate against covectors $\alpha_{ij}$ on the upper slots and vectors $x_{it}$ on the lower ones. The resulting scalar function is invariant under simultaneous changes and multilinear in the tests.

Fix independent covectors in each mode and take them to be the first coordinate functionals. The subgroup acting on the $n-r_i$ unused coordinates in mode $i$ acts by left multiplication on the collection of unused rows of $T$ and of the vectors $x_{it}$ in that mode. All other variables can be fixed. The degree in this collection is at most $D+\sum_i s_i$, so the bound just proved shows independence from the unused rows. Setting them to zero successively in the three modes shows that the answer is a function only of
$$
 B_{jkl}=(\alpha_{1j}\otimes\alpha_{2k}\otimes\alpha_{3l})T,\qquad
 C_{ijt}=\alpha_{ij}(x_{it}).
 \tag{3}
$$
By transitivity the function is independent of which independent covectors were chosen. The entries in (3) are freely specifiable.

This function is linear in the entire row of variables incident with each labelled test slot. For an $x$ slot this follows directly by varying the vector. For an $\alpha$ slot fix all other covectors and take **two** independent extensions together, possible since $n\ge r_i+1$. Prescribe arbitrary rows for the two extensions simultaneously while holding all other rows in that mode fixed. This is possible by prescribing the entries of $T$ and $x$ on the enlarged coordinate system. Evaluation with the sum of the two extensions gives additivity in the row. Scaling gives homogeneity for every nonzero scalar, and additivity gives the value at zero. By uniqueness of reduced polynomials each monomial therefore uses each slot exactly once. We get just the following diagrams.

* A wire pairs one upper and one lower slot of the same mode.
* A copy of $T$ uses one upper slot of each mode.

These labelled diagrams are independent as functions, since the monomials in (3) are distinct. Agreement extends to dependent lists by multilinearity. Indeed, independent lists span the tensor power of the test space, as can be seen by replacing a slot dependent on the preceding independent slots by a linear combination of vectors outside their span, in order from the first slot to the last.

Every diagram is a polynomial equivariant for the algebraic general linear groups. For exterior words precompose with the quotient onto the source exterior powers and postcompose with the injection of each target exterior power into the tensor power by the signed permutation sum. Both constructions work in all characteristics. The resulting coefficients change by the product of the signs under relabellings within the exterior blocks. Conversely the signed orbit sums that occur this way are alternating in each block even in characteristic two. Swapping just two slots of the same block fixes no diagram, since their partners in a wire or in a triple are individually labelled and lie outside that block. Thus terms cancel in pairs on repeated arguments. These identities hold formally, so descent to the exterior words still gives polynomial equivariance over the algebraic closure.

Over the algebraic closure the same diagram description applies to polynomial equivariants without any degree test. In the preceding proof, scaling the unused coordinates over an infinite field immediately eliminates their positive degrees.

For summands, extend a block by zero on chosen complements in the ambient sums and apply the preceding arguments. Constant idempotents selecting the summands are themselves covered at degree zero. The polynomial extension respects the idempotents formally, since each ordinary block is a linear combination of diagrams independent already on finite points. We may now work with polynomial equivariants over the algebraic closure defined over the coefficient field.

## 3. The longest words at degree zero

Fix the current maximum length $j\ge2$. A type records the six counts of letters, ignoring their grouping into exterior powers. A through wire carries an input slot to an output slot of the same letter. A cap contracts two inputs and a cup joins two outputs. At degree zero wires are the only ingredients.

For a type $\tau$ of length $j$ let $\Pi$ be the product of symmetric groups permuting its identical letters. Choose a distinct basis index for each occurrence of a given letter, with all $j$ indices distinct even across letters. On each word of this type, take the span of all permutations of the chosen indices within each letter. Call it $M_W$. As a $\Pi$-module under permutations of the index labels within letters, it is the signed coset module for the subgroup permuting within the exterior blocks. Here the action on labels is a bookkeeping action, and need not arise from one group element on a mode and its dual. Take sums over all copies of the type and denote the resulting space by $M_\tau$.

The following description of constant maps is useful.

1. The part consisting of all-through diagrams between length $j$ words acts separately on each $M_\tau$. Every $\Pi$-linear map between the corresponding signed coset modules is induced by a unique such through map. Composition is respected.
2. A constant map whose through part at length $j$ is zero factors equivariantly through a sum of shorter words.

For the first assertion, before imposing exterior blocks the index module is the regular permutation module. Commuting with left relabelling gives exactly the linear combinations of right slot permutations. For exterior blocks, compose a desired module map with the signed coset quotient on the source and the signed coset injection on the target. The resulting combination of permutations has the within-block signs, and descends as in Section 2. No division by subgroup orders occurs. The through maps compose as asserted since slot permutations on ordinary words just match labels. More explicitly, to compose two exterior maps, expand the first output in a wedge basis and apply the second map on wedges. On tuples of distinct indices the composite preserves the index sets. As a constant equivariant it has only wire diagrams. Its through part agrees with the module composite. There is no cap contribution, because each through map preserves the multiset of indices **separately in each letter**, including on repeated indices. Alternatively, consider the six letters as six independent spaces for the through maps. The same argument of Section 2 with independent groups permits only through wires.

For the second assertion the parts touching shorter words already factor. Between two length $j$ words every remaining wire diagram has a cap and a cup. Group the labelled diagrams into signed orbits under permutations within the source and target exterior blocks. For each orbit record the number of wires of each kind between each pair of blocks. Split each source wedge by exterior coproduct into groups of the recorded sizes, one group per partner block. Contract groups at the two ends of a cap bundle by the determinant pairing. Pass the remaining groups straight through, giving a word of length at most $j-2$. At the target insert the canonical coevaluation tensors for the cup bundles between dual exterior powers and wedge the groups in their prescribed output blocks.

This construction yields exactly the orbit sum up to the sign of a reference ordering. To see the coefficients, test on labelled decomposable inputs and dual outputs. The coproduct and the dual of the final wedge assign labels to groups by signed shuffles. The determinant pairings on the cap, through and cup groups then choose a bijection within each matched pair of groups. Each labelled matching determines the assignments and bijections uniquely. Hence the reference coefficient is a unit even in small characteristic. Taking a direct sum of these factorizations proves the assertion.

In particular the through part of a constant composite is the composite of through parts. A factor through shorter words has zero such part, since on distinct indices a map from length $j$ to shorter words needs a cap. These arguments also show that the through part of a constant idempotent lifts canonically to a through idempotent on the length $j$ words, extended by zero on the others.

## 4. A common kernel for all unwanted diagrams

Fix $T$ and a type $\tau$ at maximum length $j$. Consider a diagram from this type to any word of length at most $j$. Unless it consists entirely of through wires it must use two input slots either in a cap or in one copy of $T$. Indeed, with no cap and at most one incoming slot per triple, each input consumes at least one output. An incoming slot at a triple consumes two. Any unused output would also exceed the budget. The same reasoning applies backwards, with inputs and outputs exchanged.

Use an abstract ordered list of the $j$ letters of $\tau$. On the tensor product of these letters take the span of coordinate tensors whose numerical indices increase strictly along the list, of dimension $\binom nj$. For each pair of positions impose every applicable contraction of those positions.

* the scalar pairing of opposite letters of the same mode,
* evaluation of two dual letters of distinct modes against $T$, retaining its third letter.

At most one applies to a pair. The map for a given pair has rank at most $n\binom n{j-2}$ on this span, because the remaining list is still increasing. Thus the common kernel $U$ has
$$
 \dim U\ \ge\ \binom nj-\binom j2 n\binom n{j-2}.
 \tag{4}
$$
For the reverse argument take the analogous subspace on the dual target, using the transpose of the matrix at the same $T$.

For a single index list the label module $M_\tau$ of Section 3 embeds in the actual sum of words by substituting that list. The images for different increasing lists are independent, since their numerical index sets differ. Consequently this gives an injection
$$
 U\otimes M_\tau\longrightarrow \text{sum of words of type }\tau.
 \tag{5}
$$
Every non-through diagram vanishes here. Indeed, on any fixed labelling the specified pair contraction is zero before permuting or wedging the remaining slots. All-through maps act as the identity on $U$ times their module maps. This is the point of taking the **same** kernel across copies, without multiplying the loss in (4) by a multiplicity.

Suppose $P,Q$ are given by constant idempotents $e,f$ on sums of words, with leading module idempotents $p,q_0$ on this type. Apply the construction to the ambient extension of $F$ by zero. Its through part $a$ maps $\operatorname{im}p$ to $\operatorname{im}q_0$ because it is the through part of $F(0)$. If this map has a nonzero kernel vector, tensoring that vector with $U$ yields a subspace of the actual kernel of $F(T)$ of dimension at least $\dim U$. The idempotent $e$ fixes this subspace by (5). A failure of surjectivity gives the corresponding cokernel bound by transposition. The transpose acts on the dual signed coset modules, as one sees by pairing their distinct-index wedge bases.

For $j\ge3$, (2) gives
$$
 \binom j2 n\binom n{j-2}\bigg/\binom nj
 =\frac{j^2(j-1)^2 n}{2(n-j+1)(n-j+2)}
 \le \frac{2h^4}{n}\le\frac14 .
$$
In particular (4) is at least $n^2-n$. For $j=2$ with two different letters use **all** ordered pairs of indices in place of increasing lists. The label group is trivial and no exterior block of length two can occur for that type. Even repeated numerical indices are allowed, since the single possible contraction is imposed on the whole span. This gives the bound $n^2-n$ again.

The remaining length two types use a single letter twice. At maximum length two they are isolated from all other types and lengths in both directions. Indeed no pair of their slots can be contracted by a cap or a triple, in either direction. Only through maps occur on them, hence all maps there are constant. If their leading maps fail to be isomorphisms the defective dimension is at least $\binom n2$, by the increasing lists with no contractions imposed.

## 5. Cancellation and constant rank

We give the stabilization argument explicitly because in characteristic dividing a factorial the summand categories need not be semisimple. At maximum length two set aside the isolated constant blocks of Section 4. At every other type the through module map on the leading images must be an isomorphism by the assumed two defect bounds. Section 3 realizes this isomorphism and its inverse by through maps between the lifted leading images.

First we explain how to separate the leading image of a constant idempotent $e$ on a sum $W$. Write $p$ also for the lift of its leading idempotent. Put $E=\operatorname{im}e$, $L=\operatorname{im}p$, and let $u:L\to E$ and $v:E\to L$ be the restrictions of $e$ and $p$. Since $vu-I_L$ has zero through part, Section 3 gives
$$
 vu=I_L+AB,\qquad B:L\to R,\quad A:R\to L
$$
with $R$ a sum of shorter words. The maps
$$
 i=\binom{u}{B}:L\to E\oplus R,\qquad
 d=(v,\ -A):E\oplus R\to L
$$
satisfy $di=I_L$. The complementary idempotent $c=I-i\circ d$ on $E\oplus R$, extended by zero to $W\oplus R$, has zero through part. Factor $c=ab$ through a sum $S$ of shorter words. Its image is a direct summand of $S$ since $b$ on that image has left inverse $ca$. We have thus separated $L$ and a shorter summand by adding $R$.

Apply this to both source and target, adjoining the identities on both added spaces to $F$. The extra spaces on the opposite sides are simply carried along as shorter words. The constant term on the two leading images still has the original through module map, since the separating inclusions and projections have the leading idempotents as their through parts. Identify those images by the through isomorphism. In the resulting coordinates the matrix has the form
$$
 \begin{pmatrix}
 I_L+AB+N(T)&H(T)\\
 J(T)&K(T)
 \end{pmatrix}.
 \tag{6}
$$
Here $AB$ now denotes a factorization of the remaining constant part through a shorter sum $R$, and $N(0)=0$.

The operator $N(T)$ is nilpotent for a uniform reason. The central scalar $(tI,tI,tI)$ acts on a word by $t^w$ where $w$ is the number of primal letters minus the number of dual letters. A degree $d$ homogeneous term in $T$ raises this weight by $3d$, by algebraic equivariance. Thus every summand of $N$ strictly raises weight. In particular $I_L+N$ has a polynomial equivariant inverse by the finite geometric series.

Stabilize (6) by the identity of $R$. Elementary triangular changes give
$$
 \begin{pmatrix}
 I_L+N&H&A\\
 J&K&0\\
 -B&0&I_R
 \end{pmatrix},
$$
as one can check by eliminating the last identity. Eliminate the first block instead, using its polynomial inverse. This leaves an invertible block equivalent to $I_L$ and a polynomial equivariant between summands of sums of shorter words. Both defect dimensions at every tensor are preserved. All maps used here are defined over the coefficient field.

Repeat down to length one. Between words of length at most one no triple fits, so the remaining maps are constant. Together with the isolated blocks, this proves stable equivalence to a constant matrix. Evaluating the equivalence at zero and undoing those constant changes gives the asserted equivalence to the stabilization of $F(0)$. For square matrices, taking determinants proves constancy since polynomial changes with polynomial inverses have constant nonzero determinant. Restriction to the kernels and passage to the cokernels give the stated equivariant identifications without any stabilization of the defects.

If both defects are below $n$, the isolated blocks were invertible by Section 4. At length one the constant maps act separately by multiplicity matrices on each letter and on the empty words. A defect on a letter would contribute at least $n$. Thus all remaining defects are trivial representations. The rank exact sequences at zero imply $\det P=\det Q$.

In this small-defect case $F(0)$ also admits an equivariant partial inverse $B_0$ with $F(0)B_0F(0)=F(0)$. Indeed the final constant map has one by the preceding description. Transport it back at zero, then take the original block of the resulting partial inverse for the stabilized map. Split off the kernel and a complement to the image of $F(0)$ using this partial inverse. In these coordinates $F(0)$ has one identity block and zeros elsewhere. The corresponding block of $F(T)$ is invertible by the weight argument, since all splittings are algebraically equivariant. Its Schur complement is zero by constant rank, also over the algebraic closure where the preceding cancellations hold. This proves the unstabilized assertion.

## 6. Variants and consequences for determinant tests

**Prescribed twists.** One can allow arbitrary tensoring of individual words with powers of the three determinant characters, provided
$$
 D+2h<n-2h .
$$
Choose exponents modulo $q-1$. Blocks between distinct twist triples vanish. In fact fix upper covectors as in Section 2 in a mode with a nontrivial character difference. On the unused rows the scalar function transforms by a nontrivial determinant character. Scaling each row separately shows that every reduced monomial must use each unused row in positive degree, which violates the bound. Extension from independent tests works as before. Apply this also to the summand idempotents and then work separately within each twist triple. The rank and stabilization results persist. For defects below $n$, the only defect representations are copies of the prescribed one-dimensional twists. In particular any residual determinant character here is accounted for by those fixed lines.

**Successive inverses.** For untwisted words, start with the low-degree equivariants above, form polynomial combinations equivariant over the algebraic closure and take ordinary inverses whenever they exist at a given input. Keep every matrix to be inverted between summands of words of the stated length bound. At each step the preceding argument over the algebraic closure applies, so the inverse branch either always exists or never exists. Every resulting map is polynomial equivariant. A covariant in $A^*$ would have negative central weight and must vanish. An endomorphism of any one $V_i$ has weight zero, hence is constant, and equivariance makes it scalar. In particular this procedure cannot create the noncommuting mode operators used in [Extraction](Extraction.md) on even a single large cube.

**Scope.** These restrictions apply to a matrix chosen equivariantly on the entire tensor space, even when the success test is local to a single input. They do not cover a choice of matrices depending non-equivariantly on entries, a rational construction defined on only part of the tensor space, or the use of large kernels and images before the first inversion. For instance, the structured cubes of [Equivariants](Equivariants.md) use an image of a space of minors. The rank gap above quantifies why replacing such an image by a square matrix with a logarithmic defect encounters a different problem.
