# Matching cubic syzygy summands before lifting the sign

Let $k=\mathbb F_3$, $Q\subset S^2 V$ and $L=Q^\perp\subset S^2(V^*)$. We seek signs on the quotient $S^2V/Q$, or equivalently on $L$ by inverse duality in paired bases. In particular this gives the cubic-kernel sign in *One cubic kernel suffices for unrestricted ternary orientation* when $n=\dim V$ is odd, $\dim L$ even and $VQ=S^3V$. The point is to use the cubic syzygies on the **other** side, even if multiplication there is very far from surjective.

## A permutation test

For a quadratic space $P\subset S^2 B$ write
$$
H(P)=\ker(B\otimes P\longrightarrow S^3B).
$$
Regard its inclusion as an ordered tensor in $B\otimes P\otimes H(P)^*$. Restrict each mode to its minimal support (the span of contractions by the other two modes). Omit a zero tensor. Form its centroid, the triples of endomorphisms acting identically on the tensor when applied separately in their respective modes. Compute all primitive idempotents and use the following list of subspaces per idempotent.

1. Take its images on the first and second supports. Call them $B_i,P_i$.
2. In $B$ also take the support of $P_i$, the span of the images of its polar forms as maps $B^*\to B$.
3. Include the line of any degree-one greatest common divisor of all forms in $P_i$. This step is optional and requires no choice of scalar. When $P_i$ is divided by this common factor also include the resulting space of linear forms.

Apply this both to $(B,P)=(V,Q)$ and $(V^*,L)$. The two signs on $V,L$ can be recovered with polynomially many ordinary tensor isomorphism queries whenever the lists supply compatible flags on those spaces with logarithmic steps. For the quotient sign alone it suffices to flag $L$ alone, or flag $V$ with steps of size $O(\sqrt{\log N})$, where $N$ is input size. In the latter case filter $V^*\otimes V^*$ by the product flag and intersect with $L$, giving logarithmic steps there. Flags may use annihilators, sums, intersections and projections of already matched spaces, with any order chosen on the source and transported to the target. In particular if the $P_i$ for $L$ have logarithmic dimensions and their total codimension in $L$ is logarithmic, this test succeeds without any hypothesis on $V$.

Here are details of the proof and of an adaptive extension. The centroid is a commutative algebra by linear equations. For two triples $a,b$, moving $b$ from the first mode to the second and $a$ to the third permits reversing their order on the first mode, since actions on distinct modes commute. Conciseness gives commutation as matrices. Moving one action at a time now gives closure under componentwise products. The algebra is faithful on each support. Its primitive idempotents can be recovered even without general algebra decomposition: the elements satisfying $x^3=x$ form a linear space, and a basis consists of simultaneously diagonalizable operators with eigenvalues in $k$. Refine into joint eigenspaces by ordinary elimination. Their projectors are polynomials in the operators by interpolation, so belong to the algebra. No further idempotent splitting is possible since every idempotent satisfies the same equation.

Primitive idempotents are permuted under every transporter. Equivalently one may match their mode images, since the joint direct decomposition determines the projectors. The image tensor of each projector lies in the tensor product of its three image spaces by idempotence. The remaining list constructions commute with these matches. In step 3 one may factor a single nonzero quadratic by restricting to its polar support when that support has dimension at most two. Larger rank rules out a linear factor. Check the resulting finitely many candidates on a basis, accounting for a quadratic common divisor when the entire space is a line.

Matching a list uses ordinary tests on the original pair. Mark subspaces by injective arrows and quotient maps by surjections. The maps on the syzygy spaces are forced by inclusions into tensor products, using the ordinary bilinear product to force tensor-product action. One can pack arbitrarily many polynomial-size markings by separate ports and coordinate projections as in *Restricting joint signs to arbitrary tensor subquotients* and [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135).

A useful individualization varies $P$ throughout the process. Once a matched subspace $D\subset B$ has been obtained, run the same test on $P\cap S^2D$ or on the image of $P$ in $S^2(B/D)$. One may also intersect $P$ with the kernel of restriction to any matched subspace of $B^*$, and repeat. This can isolate a syzygy block which did not split in the original tensor. Every new choice is made on the source, using the matched earlier choices to build the target. For any given sequence of polynomial total size producing the indicated flags, the number of tests stays polynomial. Indeed pin list entries successively, testing all possible next images and continuing along one successful branch. For automorphisms fix each prefix in turn and complete one representative for each possible next image. These representatives cover the consecutive stabilizer cosets, even when subsequent lists depend on earlier images. At a completed match use exterior multiplication on each flag step to force its top line, multiply the step signs with the adapted-frame correction, and test the requested signs. The terminal stabilizer and the transversal signs generate the full sign subgroup by descending induction. One feasible transporter translates it. This does not require generating the group of original matrices.

## An infinite family with a nontrivial cubic sign

Take $r\equiv1\pmod4$, $r\ge5$. In $V^*$ take variables $x_i,y_i,z_i$ for $1\le i\le r$, and $s,t$. Put
$$
L=\langle x_i y_i,x_i z_i:1\le i\le r\rangle+
\left\langle s^2+\sum_i x_i^2,\quad
t^2+\sum_i(y_i^2+z_i^2)\right\rangle.
$$
The last two forms ensure zero common radical. Here $n=3r+2\equiv1\pmod4$ and $\dim L=2r+2$ is even.

We verify $VQ=S^3V$ in dual variables. All mixed quadratic monomials except the star edges annihilate $L$, and differences of squares in each of the two diagonal groups annihilate $L$. Every cubic on three distinct variables contains a nonedge. In a monomial $a^2b$ replace $a^2$ modulo $Q$ by another square from the same group, chosen at a vertex different from and nonadjacent to $b$. Each group has more vertices than the size of any closed neighborhood. This argument includes cubes.

The only linear syzygies on $L$ are
$$
z_i\otimes x_i y_i-y_i\otimes x_i z_i.
$$
Indeed the last two quadrics are a regular sequence modulo the star monomials. The first is monic in $s$, and the second remains monic in $t$ after the first quotient. Reducing a linear syzygy modulo the star monomials therefore forces both their linear coefficients to vanish, since a linear form cannot be a nonzero multiple of a quadric in that graded quotient. Among the monomial generators only two edges sharing a vertex have a common cubic multiple, giving exactly the displayed list.

The centroid splits these $r$ summands individually. The summands have disjoint first and second supports and distinct third basis directions, yielding their projectors. Each third support is one-dimensional so there can be no further splitting. Hence the second supports are the desired two-dimensional spaces with total codimension two. The first supports alone give the $y_i,z_i$ planes, of total codimension $r+2$. Taking common divisors also gives the $x_i$ lines, leaving codimension two in $V^*$. Both determinant signs are therefore accessible. The sign on $L$ is genuinely nontrivial: swapping $y_i,z_i$ fixes the extra quadrics and transposes one star pair.

The geometric rank-two locus of quadrics in $L$ contains a projective line for each star. Thus one cannot simply list all its geometric points as a finite set. The syzygy test uses finitely many summands instead. It is a sufficient condition only. When the cubic syzygy tensor vanishes or stays indecomposable and no useful first marking is found, the argument does not give a universal procedure.
