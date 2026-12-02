# Directed real closure of rectangular pencils with split limiting spectrum

**Theorem.** Given rational rectangular source and target pencils, decide simultaneous Euclidean directed containment under independent real strict equivalences and a common fixed-dimensional semialgebraic parameter that mixes the two slices of each source by an explicitly given invertible real \(2\times2\) polynomial matrix. The list length, dimensions, Jordan blocks, and left and right minimal indices may grow. The algorithm is deterministic polynomial bit time when every source and target regular spectrum is real projective. The normal rank and both minimal-index multisets may change. The theorem also allows a nonreal source spectrum if that pencil has at least one nonreal eigenvalue whose number of Jordan blocks exceeds the normal-rank drop for the pair. Every target spectrum is still required to be real projective.

The complex full-slice degeneration classification is due to Pervouchine, with strict-equivalence closure criteria due to Pokrzywa and subsequent equivalent formulations. The theorem applies to real Euclidean closures and arbitrary shared restrictions on slice parameters. Its proof uses real split-spectrum strict degenerations and bounded homogeneous proximity tests for the limiting eigenvalue assignment. The real spectrum qualification matters for the strict-equivalence step, as the example in §6 shows. [Pervouchine, §§7–8](https://www.heldermann-verlag.de/jlt/jlt14/pervoula2e.pdf) [Edelman–Elmroth–Kågström, §§2–3](https://math.mit.edu/~edelman/publications/geometric_approach.pdf)

## 1. Kronecker data and the real split strict order

For an \(m\times n\) pencil \(M\), write \(r_M\) for its normal rank, and \(p_M=n-r_M\) for its number of right singular blocks. At \(i\ge0\) let \(R_i(M)\) and \(L_i(M)\) count right and left minimal indices at least \(i\), including zero indices at \(i=0\). At a projective regular eigenvalue \(\lambda\), let \(J_{\lambda,i}(M)\), \(i\ge1\), count Jordan blocks at \(\lambda\) of size at least \(i\). Treat every list as eventually zero. For two integer sequences \(f,g\), write \(f\succcurlyeq g\) when every initial sum of \(f\) is at least the corresponding initial sum of \(g\).

The complex strict-equivalence closure criterion from \(A\) to \(B\) is
\[
\begin{split}
 R(A)+r_A&\succcurlyeq R(B)+r_B,\qquad
 L(A)+r_A\succcurlyeq L(B)+r_B,\\
 J_\lambda(A)+p_A&\preccurlyeq J_\lambda(B)+p_B
                  \quad\text{for every }\lambda\in\mathbb P^1(\mathbb C).
\end{split}                                                    \tag{1}
\]
The added constants are added to every entry. These are comparisons of prefix sums. The tails imply \(r_A\ge r_B\). [De Terán–Dopico, §2.2 and Theorem 2.1](https://gauss.uc3m.es/fteran/papers/2008-1.pdf)

If \(A,B\) are real pencils with only real projective regular eigenvalues, (1) is also sufficient over the reals in the Euclidean topology. The constructive proof of Pokrzywa's theorem represents the complex degeneration by a chain of six elementary replacements in Kronecker blocks. These depend on the regular eigenvalue labels only by equality and distinctness, with separate displayed formulas for infinity. The finitely many intermediate labels that are nonreal and occur in neither endpoint can therefore be relabeled injectively by unused finite real numbers, keeping all existing real labels and infinity fixed. Each elementary perturbation then has real entries for a real nonzero perturbation parameter. In the replacement involving two singular blocks and several distinct regular eigenvalues, the needed coefficients are the coefficients of a product of powers of the finite linear factors, so they too are real after relabeling. Every real pencil in the perturbation with the indicated complex Kronecker type is strictly equivalent over \(\mathbb R\) to its real Kronecker representative. One may see this either directly from real Kronecker form or from the nonzero product of the two change-of-basis determinants on the real linear space of intertwiners. The polynomial cannot vanish identically over \(\mathbb R\) if it is nonzero over its complexification. Composing real closure inclusions along the chain proves the assertion. [Futorny–Klymchuk–Sergeichuk, Theorem I, in particular formulas (5)–(7)](https://arxiv.org/abs/1907.03213)

## 2. The limiting eigenvalue assignment is necessary

Strict equivalence and invertible slice mixing preserve normal rank and all minimal indices of the source. The slice change sends each regular eigenvalue to its corresponding projective fractional-linear image and preserves its block sizes. The first two comparisons in (1) must hold for any successful varying-parameter limit. Indeed, the dimension of the right polynomial kernel in degrees at most \(h\) is
\[
       (h+1)p_M-\sum_{i=1}^{h+1}R_i(M).
\]
It is a finite convolution kernel dimension and is upper semicontinuous. The same holds on the left. These upper semicontinuities give exactly the first two comparisons, since the \(i=0\) term of \(R(M)+r_M\) is always \(n\), and likewise for \(L\).

Consider one successful sequence and pass to a subsequence on which the images of all source eigenvalues converge in the complex projective line. This can be done simultaneously for the finite input list. At a limit point \(\mu\) combine the Weyr columns of every source eigenvalue sent to \(\mu\), and sort them into a single descending list \(J^*_\mu\). The third comparison that must hold is
\[
                 J^*_\mu + p_X\preccurlyeq J_\mu(Y)+p_Y .        \tag{2}
\]
Here is a rank proof applying directly to the given sequence. Make a common fixed projective change avoiding infinity for all finitely many spectral limit points and target eigenvalues, and omit finitely many terms so that all the approaching source eigenvalues are finite there. For a positive integer \(t\), choose the \(t\) largest positive columns from the sorted union at \(\mu\), initially taking \(t\) at most the number of those columns. Within each list break ties so that the chosen columns form an initial segment. Let \(t_i\) be the count chosen from the list of the approaching label \(\lambda_{\nu,i}\). Use the degree-\(t\) cyclic companion pencil with polynomial
\[
                 \prod_i(z-\lambda_{\nu,i})^{t_i}
\]
as a test representation. It converges to the degree-\(t\) companion of \((z-\mu)^t\), that is, a regular Jordan tester of size \(t\).

The dimension of the space of homomorphisms from this tester to the current moving source, after any strict equivalence, is \(tp_X\) plus the sum of the selected column heights. Each right singular block contributes \(t\), and each left singular block contributes zero. To verify this, use the tester as the pair \((I,C)\). In a right block the image rows of the source-vertex map must satisfy \(x_{j+1}=x_j C\) and the first row is free. The target-vertex map is then determined. In a left block the endpoint condition forces the last row to vanish, and the recurrence forces all rows to vanish. Between regular blocks the kernel is the ordinary intertwiner space; over equal eigenvalues its dimension is the minimum of the block sizes, and over different eigenvalues it is zero. This gives the asserted column count. Apply upper semicontinuity of the Hom linear equations to the moving tester and the moving pencil together. At the limit the dimension is \(tp_Y+\sum_{j\le t}J_{\mu,j}(Y)\). This proves (2) for the selected prefix. For larger \(t\) the source Weyr contribution has saturated, while \(p_Y\ge p_X\), so all remaining prefixes hold. The argument may take place over \(\mathbb C\) even for real inputs, since it is used only for necessity.

## 3. Sufficiency for any real limiting assignment

Conversely, suppose a sequence of allowed slice parameters yields an eigenvalue assignment with all projective limits real, and the first two comparisons in (1) and (2) hold. Construct the amalgamated pencil with the same singular blocks as \(X\) and the Weyr lists \(J^*_\mu\). This pencil is in the real closure of the prescribed family. Indeed take an affine projective chart avoiding all the limiting eigenvalues and their target counterparts. Index the original Jordan blocks at each source label by decreasing sizes \(b_{i,1},b_{i,2},\ldots\), padded by zeros. For each row index \(j\) use a cyclic companion block whose polynomial at the sequence parameter is
\[
                      \prod_i (z-\lambda_{\nu,i})^{b_{i,j}} .
\]
The degree-zero polynomial contributes no block. For each term the coordinates \(\lambda_{\nu,i}\) are distinct. Hence the companion direct sum is strictly equivalent to the moving regular part. It is real, since nonreal labels of a real pencil occur in conjugate pairs with matching block-size lists. Those polynomials converge coefficientwise. For a limiting eigenvalue \(\mu\), the exponents in the limit are the rowwise sums of the source block sizes at the labels sent to \(\mu\), and their Weyr columns are the sorted union \(J^*_\mu\). In each term of the sequence one keeps the source singular blocks fixed by strict equivalence, since they are unchanged by the slice mix. Combining this with the companion blocks proves the claimed real degeneration to the amalgamated pencil.

The amalgamated pencil has only real regular eigenvalues. Applying the real split strict-order result of §1 and (2) makes the target a real strict degeneration of this amalgamated pencil. The original family closure is invariant under these strict equivalences, so it contains the target. This construction works independently on each pencil using the same original sequence of slice parameters.

For split source spectra every limiting assignment is real. In the additional nonsplit-source case of the theorem, the conditions used by the algorithm force some nonreal eigenvalue to limit to a real eigenvalue. To check this implies that all limits are real, normalize the real \(2\times2\) slice matrices by their Frobenius norms and pass to a limit. The limit is nonzero. It cannot be invertible, since a real projective automorphism preserves nonreality of the designated eigenvalue. Thus the limit matrix has rank one, with a real image line and a real kernel line. Every source label outside that kernel tends to the real image line, while any source eigenvalue at the kernel line was already real and has only real projective limits. This gives exactly the real limiting assignment needed above.

## 4. Polynomial tests for possible assignments

For each pencil first compute the normal ranks, both minimal-index lists, and all spectral Weyr lists. The polynomial coefficient convolution ranks recover the singular indices by taking finite differences of kernel dimensions. The regular part is extracted by coefficient spans of the right polynomial kernel and annihilators of the corresponding left-dual spans, followed by their subquotient. These operations use only exact rational linear algebra on bounded-degree coefficient systems. On that regular pencil choose an invertible rational coordinate combination and use the invariant factors of its ordinary matrix chart. This recovers the regular eigenvalues as isolated real or complex roots and their block-size lists. One can obtain the lists from nullities of powers of the irreducible factors of the characteristic polynomial. Exact isolation of a complex root uses the two real equations for the real and imaginary parts and a fixed-dimensional real-cell isolation. All these computations have polynomial bit complexity. [Polynomial kernel extraction and rational invariant-factor calculation](https://github.com/Dugongue/MathProofs/blob/e7b0b04d5f753fbd86b90d73b6c7ac0a73862ef8/GrochowUniverseFourthRound/DirectedRegularPencils.md)

Reject if a first or second comparison in (1) fails or if normal rank increases. Put \(\delta=r_X-r_Y=p_Y-p_X\) for the given pencil. In (2), any column height at most \(\delta\) is automatic after the larger columns have been checked. More precisely, keep only those source columns of height \(b>\delta\) and subtract \(\delta\) from each. For each limit point, require every prefix of that adjusted descending list to be bounded above by the corresponding target Weyr-column prefix. This is equivalent to (2), since the discarded columns are subsequent and contribute at most \(\delta\) each. In particular a source eigenvalue whose tallest column exceeds \(\delta\) must be assigned to an actual target regular eigenvalue. Call these the labels subject to testing. No eigenvalue with all columns at most \(\delta\) needs a proximity test.

For each such source label \(\lambda\) and each target label \(\mu\) of the same pencil, test whether the squared projective chordal distance from the transformed \(\lambda\) to \(\mu\) is less than \(\epsilon>0\). With homogeneous vectors \(v=\rho(\theta)(1,\lambda)^\mathsf T\) and \(w=(1,\mu)^\mathsf T\) in fixed finite charts this means
\[
               |\det(v,w)|^2 < \epsilon\,\|v\|^2\|w\|^2 .
\]
If separate fixed coordinates were used initially for source and target regular pencils, pre- and post-compose \(\rho\) with those coordinate changes. The predicate is polynomial in real coordinates, including when \(\lambda\) is nonreal. Each individual pair test eliminates only the isolated algebraic coordinates of that \(\lambda,\mu\), by fixed-dimensional real quantifier elimination. Use rational equations and root-isolating conditions to specify them. This leaves a Boolean combination of rational polynomial signs in \(\theta,\epsilon\), of polynomial size, degree and bit height. This method does not form the potentially large compositum of number fields for all the eigenvalues. [Basu–Pollack–Roy, Algorithms in Real Algebraic Geometry](https://doi.org/10.1007/978-3-662-05355-3)

Take a sign-invariant cylindrical algebraic decomposition, with \(\epsilon\) first, for all the resulting polynomials and the allowed parameter conditions. On each cell over the first positive \(\epsilon\)-interval, check that for each source label subject to testing exactly one target label passes its proximity test. Check its tentative assignment by aggregating the adjusted columns at that target label and testing the stated prefix inequalities. The polynomial number of sign cells and the polynomially many column entries bound the total work in polynomial bit time. Accept if some cell over that interval is feasible and passes.

For a successful real limit, choose the convergent eigenvalue subsequence from §2 and pick \(\epsilon\to0^+\) larger than its maximum squared distance over tested labels. Distinct target eigenvalues have disjoint sufficiently small neighborhoods, so this supplies exactly the prescribed assignments and yields an accepted cell. Conversely, an accepted cell supplies parameters at arbitrarily small positive \(\epsilon\) with a fixed assignment of all tested labels. Pass to a projectively convergent subsequence for the remaining unrestricted labels. Their columns have height at most \(\delta\), so they impose no further constraints. Under either spectral hypothesis of the theorem all limits are real, by §3. The resulting assignment satisfies (2), and §3 proves actual real directed containment.

## 5. Example with changing minimal indices

Use the right singular block \(L_1=( [1\ 0], [0\ 1])\), a \(1\times2\) pencil, and the target \(([1\ 0],[\mu\ 0])\) with real \(\mu\). The target has right index zero and one regular block at \(\mu\), while the source has right index one and no regular part. The family \(([1\ 0],[\mu\ \eta])\), with nonzero real \(\eta\), is strictly equivalent to \(L_1\) and converges to the target. The theorem includes many such transfers and simultaneous rank drops, with the same slice parameter applied across all pencils.

## 6. The real strict order requires a spectral hypothesis

There are rational \(3\times3\) pencils of the same normal rank for which complex strict degeneration holds and real Euclidean strict degeneration fails. Take the real source \(L_1\oplus L_1^\mathsf T\) and the real target
\[
                  \operatorname{diag}\!\left(
                     \begin{pmatrix}z&-1\\1&z\end{pmatrix},0\right).
\]
The source has one right and one left minimal index, both equal to one, whereas the target has both equal to zero and has one size-one regular block at each of \(i,-i\). These data satisfy the complex comparisons (1). The two transfers can attach the distinct labels to different singular blocks in a complex degeneration.

Suppose real rank-two pencils in the source orbit approached the target. Any sufficiently close such pencil has a block expression
\[
                    \begin{pmatrix}R(z)&p(z)\\ q(z)&s(z)\end{pmatrix}
\]
with a \(2\times2\) block \(R\) whose determinant has degree two and remains irreducible over \(\mathbb R\), because its discriminant is close to that of \(z^2+1\). Normal rank two forces the Schur-complement polynomial equation
\[
                        q\,\operatorname{adj}(R)\,p=s\det(R).
\]
At a root \(\alpha\) of \(\det(R)\), the adjugate has rank one, since the root is simple. Vanishing of the scalar product then forces either \(q(\alpha)\operatorname{adj}(R(\alpha))=0\) or \(\operatorname{adj}(R(\alpha))p(\alpha)=0\). Because the coefficients are real, whichever vanishing holds also holds at \(\bar\alpha\). The vector polynomial on that side has degree at most two, so its entries are divisible by \(\det(R)\) with constant quotients. Hence either \(qR^{-1}\) or \(R^{-1}p\) is constant. The Schur equation now gives a nonzero constant left or right kernel vector for the full pencil, respectively. This contradicts the source's two minimal indices of one. The complex closure criterion alone therefore cannot be used for all real strict pencil comparisons.

The proofs are informal. The moving-slice algorithm extends the earlier matching-minimal-index result to arbitrary index and rank changes in the stated spectral regime. Publication priority for the constrained real algorithm and the displayed real/complex counterexample is unverified. [Earlier matching-index algorithm](https://github.com/Dugongue/MathProofs/blob/e7b0b04d5f753fbd86b90d73b6c7ac0a73862ef8/GrochowUniverseFourthRound/DirectedRegularPencils.md)
