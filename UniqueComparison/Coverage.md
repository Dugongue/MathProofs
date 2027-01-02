# Certifying completeness of a flag table

This gives a **total language in UP** for ordinary and special-linear tensor comparison. Here the domain condition itself has a unique certificate. There is no supplied symmetry group, order, flag, number of Sylows or connectedness promise. The conditions are bounds on the sizes of successive orbits and the degrees needed to exclude omissions. The latter test does not require guessing a polynomial identity.

The proof combines the strict flag group of [Algebra](Algebra.md), the orbit selection of [Components](Components.md) and bounded-degree polynomial consequences. We include a graph version. In contrast to a negative test on two unrelated objects, all the polynomial identities used here concern self-comparisons of **one** object.

## 1. The domain

Fix a finite field $k=\mathbb F_q$ of characteristic $p$, constants $b\ge1$, $D\ge2$, and a fixed polynomial bound $B(n)\ge1$ in the source length. Write the dense tensor as a pencil $T:V\to\operatorname{Hom}_k(X,Y)$. Use the ordinary label image
$$
H=\{f\in\mathrm{GL}(V):\ \exists g\in\mathrm{GL}(X),\ h\in\mathrm{GL}(Y),
\ T(fv)g=hT(v)\text{ for all }v\}.
$$
Take positive dimensions. Named spaces and the order of the slots are fixed. Put $F$ equal to the power flag of any Sylow $p$-subgroup of $H$ as in [Algebra, §1](Algebra.md), written in increasing order
$$
0=F_0<F_1<\cdots<F_t<F_{t+1}=V.
$$
Put $H_i=\{f\in H:fF_j=F_j,\ 1\le j\le i\}$, so $H_0=H$. For each internal position let
$$
\mathcal L_i=H_{i-1} F_i .
$$

We require the following three bounds.

1. All jumps of $F$ are at most $b$.
2. Each $|\mathcal L_i|\le B(n)$.
3. For each $i$, the test of §2 with the actual list $\mathcal L_i$ succeeds at degree $D$.

There is no bound on the product of the list sizes. All three conditions are invariant under changing the Sylow. The first two follow by conjugacy and the third is checked below.

**Theorem.** Recognition of this domain, and its conjunction on the source with isomorphism to a given target, belong to $\mathsf{UP}$. One may require any prescribed nonzero triple of determinants in the comparison. With the domain required on both sides, either polarity conjoined with that requirement belongs to $\mathsf{UP}$. There is then one verified transcript giving the actual number of maps, including zero. The results use the [bounded diagonal block theorem](../TensorDeterminantsBeyondTriangularLabels/Blocks.md) over the fixed field.

## 2. Certifying the absence of an omitted image

Given a proposed list $\mathcal L$ at position $i$, take polynomial variables for the three homogeneous comparison matrices and their inverses. Impose both inverse identities, the pencil equation on a basis of $V$, and the linear equations $fF_j\subseteq F_j$ for $j<i$. For each listed subspace $W$ of dimension $\dim F_i$, use the linear map
$$
a_W(f)=(V\longrightarrow V/W)\circ f|_{F_i}
\ \in\ \operatorname{Hom}(F_i,V/W).
$$
Introduce an independent variable $\lambda_W$ in its dual space and impose
$$
\lambda_W(a_W(f))=1.
$$
The equation can be satisfied for an actual $f$ exactly when $fF_i\ne W$, because any nonzero vector admits a linear functional taking value one on it. The variables for different exclusions are separate.

Add field equations $z^q-z=0$ on every scalar variable. Use fixed bases throughout. Test whether $1$ belongs to the linear span over $k$ of all monomial multiples of the individual equations of total degree at most $D$, writing each equation with zero right side. A successful test proves there is no omitted image. An actual omission gives a simultaneous zero, on which every element of the span vanishes. Thus the test is sound at every degree, including when the proposed list is empty. Its cost is polynomial since the number of variables is polynomial and $D$ is fixed. The verifier uses canonical linear algebra, with no choice of a representation of 1.

For conjugate flags, conjugate the three matrix variables by a self-comparison inducing the conjugacy, and similarly for their inverses. The comparisons of subspaces identify the quotient spaces and give the inverse dual changes on the $\lambda$ variables. The defining equations in each family are carried into linear combinations of those in the corresponding family, in both directions and at the same degrees. In particular $(\sum c_j z_j)^q-\sum c_j z_j=\sum c_j(z_j^q-z_j)$ over $k$. Linear substitution preserves the degree caps on the multipliers. Hence the degree test is intrinsic under that conjugacy.

One can alternatively fix in advance a version that tests only equations through degree $D$ with no field equations. The same argument applies. No completeness at fixed degree for arbitrary tensors is assumed.

## 3. Verifying all lists and removing all choices

Guess the flag alone in unique subspace encodings and verify that it is a Sylow power flag by the normalizer test of [Components, §2](Components.md). This uses only bounded jumps. In particular the strict label group is computed, its power flag is required to agree, and the full flag stabilizer has index prime to $p$ over the strict group. The flag is therefore a genuine one even on an input outside the domain.

Guess each sorted list without repetitions. For every $W$ in the list at position $i$ supply a label map $u_{i,W}\in H_{i-1}$ sending $F_i$ to $W$. Check membership in $H$ deterministically by the bounded diagonal block theorem with label map fixed, a coset of the trivial group. Check the indicated images directly. Require the tests of §2 for the submitted lists. At this stage all lists must be exact. In particular we have transversals
$$
H_{i-1}=\coprod_{W\in\mathcal L_i}u_{i,W}H_i.
$$
The choices of transversal elements still have to be made unique.


Use fixed lexicographic orders on the canonical encodings of subspaces. For any current label $u$, the possible next images of $F_j$ under $uH_{j-1}$ form exactly the list $u\mathcal L_j$. Minimizing that image leaves the coset $u u_{j,W}H_j$ for the chosen entry $W$. Thus successive minimization of a suffix of flag images gives an intrinsic least suffix, even using arbitrary provisional transversals.

For every submitted $u_{i,W}$ require that its remaining flag images are exactly the least suffix starting from $u_{i,W}H_i$. This coset consists of **all** attainable maps fixing the preceding subspaces and giving the stated image at $i$, independently of the submitted representative. Once the whole image flag is specified, the bounded block theorem on those two flags produces a deterministic comparison representative. Use fixed adapted bases, the full flag-preserving subgroup in those bases, and a fixed ordering of determinant triples. Require the submitted label to equal the label of this representative. The routine's inputs depend only on the flags and original pencil. This forces every table entry uniquely. Conversely the intrinsic least extensions with those representatives give a passing simultaneous table, since the minimizations use only exact orbit lists.

Finally apply the same greedy procedure to the full flag starting with the identity. Require the proposed flag itself to be the least image. Since all Sylow flags are conjugate under $H$, exactly one flag passes on the domain. Off the domain, the checks force a genuine Sylow flag, the true lists and all three bounds, so no certificate passes. This proves the recognition claim. The order is available from
$$
|H|=|H_t|\prod_i|\mathcal L_i|
$$
with the last stabilizer computed on the full flag.

## 4. Both comparison claims

With a source certificate guess only a target flag of the same dimensions. Require an ordinary comparison carrying the verified source flag to it. Use a deterministic such label $u$ from the bounded block call. Check by greedy minimization starting with $uH$ that the target flag is the least attainable one. This coset is exactly the full set of ordinary comparison labels. Hence on an ordinary positive instance precisely one target flag passes.

For prescribed determinants check the desired comparison on these two flags by the bounded block theorem. This restriction loses no solution. If an ordinary comparison and a comparison with the required determinants send the source flag to different flags, these are target Sylow flags. The projection of the target automorphisms with all determinants one is normal in the ordinary label group and of index prime to $p$, because the determinant image has order dividing $(q-1)^3$. Both Sylows are contained in this normal subgroup and are conjugate there. Thus an adjustment matching the desired flag is possible with determinants unchanged. All tests are deterministic after the two flags and the source table are specified.

With both certificates available, simply compare the two selected flags, using the same adjustment. A negative answer is now definitive. For a positive answer count the homogeneous source maps fixing its flag by [Algebra, §5](Algebra.md). Multiply by $\prod_i|\mathcal L_i|$. Indeed the orbit of the flag under the ordinary action and that under the determinant-one action coincide. Each comparison coset has the order of the corresponding homogeneous group. This proves the theorem.

## 5. An unbounded family at constant degree

Let $V=k^n$ with $n\ge2$, and let $J$ be a single nilpotent Jordan block. Take the pencil with columns $v,Jv$. Write the two by two matrix $g$ with columns $(a,b)^t,(c,d)^t$. Eliminating $h$ gives
$$
(cI+dJ)f=(aI+bJ)fJ .
$$
For fixed invertible $g$, if $c\ne0$ these linear equations force $f=0$ by $n$ iterations, since $cI+dJ$ is invertible. Otherwise $d\ne0$ and the linear equations imply $f\ker J^i\subseteq\ker J^i$ for every $i$, by induction. The full label group therefore preserves the kernel flag. Its strict kernel is Sylow since the diagonal image has order prime to $p$. It contains $I+J$ by taking $g=I$ and $h=f$. Consequently its power flag is the complete kernel flag. Every list has one element, whereas the group contains the $q^{n-1}$ distinct upper unipotent polynomials $I+\sum_{i=1}^{n-1}a_iJ^i$.

The omission tests have degree bounded solely in terms of $q$. To see this first substitute a fixed numerical $g$. For singular $g$ the inverse equations give an immediate linear contradiction. For $c\ne0$ the entries of $f$ are in the span of the specialized linear equations, so a diagonal inverse equation yields a contradiction in degree two. In the last case every entry of $a_{F_i}(f)$ is in the span of those linear equations, since it vanishes on their entire solution space, including singular $f$. Multiplication by the exclusion variables gives a contradiction in degree two again.

To combine the specialized proofs multiply each by the indicator $\prod_z (1-(z-z_0)^{q-1})$ of its assignment to the four entries of $g$. In each specialized generator restore the variables of $g$ before multiplication. The change vanishes modulo the four field equations, since the indicator times $z-z_0$ is a multiple of $z^q-z$. The indicators sum to one modulo those same equations. Reduction by the monic field equations never increases total degree. The specialized degree-two proofs just used have multipliers of degree at most one on original equations, so $D=4(q-1)+4$ suffices. This example is meant to verify the bounds explicitly, without any claim that comparison of this particular family requires nondeterminism.


## 6. Permutation version

Here is a related total $\mathsf{UP}$ language for graphs. Fix a polynomial-time rule choosing an unpinned vertex from a colored graph, the current pins and the canonical table of a group fixing those pins. Fix $D$. Apply this rule successively with the **true** groups. At each step, let $v$ be the chosen vertex and $O$ its orbit under the current group. Require a degree-$D$ exclusion of the event that a self-comparison fixing the preceding pins takes $v$ outside $O$.

For clarity one can use a permutation matrix $P$ over $\mathbb F_2$, with Boolean equations, all pairwise products in a single row or a single column at distinct positions zero, and every row and column sum one. Impose commutation with the adjacency matrix, zero entries on color mismatches, and fixed images of preceding pins. Add $P_{w v}=0$ for every $w\in O$. These equations have exactly the intended permutation solutions over the field. Use the same test for 1 in the span of monomial multiples. Alternatively require this test separately for each individual outside image with that image imposed. Fix the version in advance.

Guess just one canonical subgroup table as in [Graphs](Graphs.md), and check its generators are graph automorphisms. Perform the choices and degree tests with that subgroup and its point stabilizers. If every test passes, the proposed orbits of the selected vertices are the true orbits at those pins. Indeed the subgroup supplies inclusion in one direction and the identity excludes every additional image. At the bottom every point is fixed. Ascending by orbit-stabilizer now gives equality of all groups. Thus the rule has in fact followed its path for the true group, even if it depended on the full proposed group at each step.

This proves that recognition of the condition is in $\mathsf{UP}$. Its conjunction with positive graph comparison is also in $\mathsf{UP}$ by checking the least isomorphism modulo the certified source group. There is no need to certify nonisomorphism of arbitrary rigid targets in this one-sided argument.

The test allows different orders of pinning even when some orders give very large orbits. For instance if the rule can always select an entire transitive refined color class as the candidate orbit of its next vertex, all outside images are ruled out already by color. As with the tensor test, these are sufficient cases. There is no general degree bound in this argument.

## 7. Consequence for adaptive postselection

For a deterministic procedure with polynomially many adaptive tensor requests, require that both objects of every request on its truthful path belong to the domain of §1. Use the unique two-sided records of §4 and replay the computation. The first wrong answer cannot pass, and a first off-domain pair has no certificate. Thus either designated output conjoined with this domain requirement is a total $\mathsf{UP}$ language. On the domain one can use the four and three suffixes of [Components, §5](Components.md) for the two exact postselection tests. This gives a single verified transcript before postselection for the stated family. It requires no upper bound on the multiplicity of the actual isomorphisms.


## 8. An intrinsic refinement with exponentially many Sylow flags

One can fix a version of §2 adding linear equations that require preservation of an intrinsically calculated partial flag. Here is a specific rule. Compute the algebra
$$
\mathcal A=\{a\in\operatorname{End}(V):\ \exists c\in\operatorname{End}(Y),\
                  cT(v)=T(av)\text{ for all }v\}.
$$
It is a unital algebra by composition, obtained by projecting a linear solution space. Every label $f$ of a self-comparison normalizes it. Indeed $hch^{-1}$ witnesses membership of $faf^{-1}$ by substituting $T(fv)=hT(v)g^{-1}$. Consequently the successive images of $V$ under powers of the radical of $\mathcal A$ form an invariant flag. Use the fixed-field algebra procedures of [Algebra, §2](Algebra.md). Adding the flag equations preserves soundness and conjugacy invariance. Likewise in §6 one may include all colors obtained by deterministic neighbor-count refinement after pinning, since the true point stabilizer preserves them.

Apply the tensor rule to the parabolic pencil of [Components, §3](Components.md). Here $\mathcal A$ consists of all endomorphisms preserving the given flag $U_j$. Indeed the kernel of the $i$th column is $U_{i-1}$, which must be preserved. Conversely use the induced quotient maps. The strictly block triangular ideal is nilpotent and the quotient is a product of full matrix algebras, so that ideal is the radical. Its powers on $V$ give exactly the original partial flag.

Each internal position of a complete refining flag has a singleton list at even dimension and a list of $q+1$ possibilities at odd dimension. At even dimension the added linear equations already force the only listed image. At odd dimension the alternatives are all lines in the two-dimensional quotient between consecutive even levels, since the independent block group is full. To exclude omissions, specialize the four entries of the corresponding diagonal block to constants. At each assignment the image of the next line is contained in some listed line, even if the vector maps to zero. Together with the linear flag equations this makes $a_W(f)$ vanish for that listed $W$. Its exclusion equation gives a degree-two contradiction. Combine the assignments using the four indicators of §5. Thus the same constant degree bound suffices for the refined test on a family having $(q+1)^r$ possible Sylow flags. The verified table uses only linearly many entries at fixed $q$.

