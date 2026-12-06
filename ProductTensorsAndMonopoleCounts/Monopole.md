# A sharper degree bound for connected-sum monopole counts

The four-coordinate charge in OpenAI’s monopole construction permits a smaller degree bound than the one in Proposition 12.2. For a fixed tuple with lower total-charge bound \(-L\), the bound \(5L+1\) can be replaced by \(3L\). On spins of odd lens spaces the resulting bound can be chosen independently of the lens-space order. This gives a single set of powers of natural density one on which the curvature conclusion holds simultaneously for infinitely many different underlying topological manifolds. [OpenAI, polynomial degree theorem and geometric applications](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/D-thm.tex)

## The charge estimate

Let \(M\) be an oriented rational homology four-sphere with odd-order first homology, and let \(Z_1,\ldots,Z_k\) be oriented homotopy four-spheres. Use the comparison problems and corrected classes \(C\) of the monopole construction, including the reference factor \(S=S^4\). Choose an integer \(L\ge1\) such that the sum of the four coordinates of each charge in each single problem is at least \(-L\).

**Theorem 1.** In Theorem 4.1 of the monopole paper one can choose a rational extension \(\nu\) simultaneously satisfying, for each such tuple and its chosen bound \(L\),
\[
\deg_{\rm total}\,\nu\!\left(M\#(\#^{n_1}Z_1)\#\cdots\#(\#^{n_k}Z_k)\right)\le3L .
\]
The choice is subject to the same prescribed clean degrees and cyclic-factor identities as in that theorem.

**Proof.** Proposition 11.3 and the proof of Proposition 12.2 represent a mixed difference of order \(r\) at zero by evaluating the coefficient of \(q_*=(-1,-1,-1,0)\) in
\[
8C_M\prod_{i=1}^r(C_{Z_{j_i}}-C_S).
\]
Fix a decomposition of \(q_*\) among the \(r+1\) positions. Write \(s_i\) for the sum of the four coordinates at position \(i\), counting \(M\) as position zero. For each of the first three coordinates one may retain a tag from a position negative in that coordinate. One must also retain a tag from a position with negative \(s_i\). These conditions suffice to forget all other tags without changing the scalar contribution. They can be met since each of the three target coordinates is negative and \(\sum_i s_i=-3\). Lemma 12.1 gives two consequences after forgetting a tag. At an ordinary base factor any negative coordinate kills its coefficient. At a difference factor the coefficient at zero also vanishes, because the two homotopy-sphere factors both have untagged zero-charge coefficient one. Thus every unretained difference which contributes has \(s_i\ge1\), and an unretained base has \(s_0\ge0\). [OpenAI, Proposition 11.3](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/D-cohom.tex) · [OpenAI, Lemma 12.1 and Proposition 12.2](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/D-app.tex)

If some position has both \(s_i<0\) and a negative entry among its first three coordinates, choose that position for both requirements. At most two further tags are needed. The retained positions contribute at least \(-3L\); at least \(r-3\) differences each contribute at least one. Therefore \(-3\ge-3L+(r-3)\), or \(r\le3L\).

Otherwise every possible witness for a negative first, second, or third coordinate has nonnegative coordinate sum. Keep up to three of these and one negative-total witness. Their total contribution is at least \(-L\), and at least \(r-4\) unretained differences remain. Consequently \(-3\ge-L+(r-4)\), or \(r\le L+1\le3L\). This treats every decomposition and proves vanishing above order \(3L\).

For clarity about the extension, impose these stronger mixed-difference equations along with the paper’s clean-degree and cyclic-factor equations. For every finite set of equations its combined comparison diagram realizes all the original prescriptions and, by the argument just given, the new vanishings. The unknowns are the values on oriented diffeomorphism classes. A rational linear relation amongst the left sides uses only a finite set of equations, so the same relation holds among the right sides. The prescriptions thus define a rational linear functional on their span in the free rational vector space on those classes. Extend it to the whole space. For a tuple, discrete Newton expansion expresses its function as \(\sum_\alpha (\Delta^\alpha f)(0)\prod_i\binom{n_i}{\alpha_i}\), and only \(|\alpha|\le3L\) remain. This proves the theorem for a single common extension.

**Sharpness of the counting argument.** At the level of the charge and witness rules above, \(3L\) cannot be lowered. Give the base charge zero. Use three differences of charges \(-Le_A,-Le_B,-Le_C\), and \(L-1\) further differences of each of the positive charges \(e_A,e_B,e_C\). The sum is \(q_*\) and there are \(3L\) differences. Each negative site uniquely witnesses its coordinate, and a retained site also witnesses the negative total. Every other site has charge sum one. This integer example tests the argument only; it supplies no nonzero geometric coefficient of that order.

## Uniformity across spins of lens spaces

Write \(E\) for the homotopy sphere with nonzero clean degree used in the monopole paper. For positive odd \(n\), let
\[
M_n=\partial\big((L(n,1)\setminus\operatorname{int} B^3)\times B^2\big),
\qquad P_n(r)=\nu(M_n\#(\#^r E)).
\]
Use one pair of reference punctured problems for \(E,S^4\) and the same integer lower bound \(-L\) for both. The paper constructs a positive-scalar-curvature cylindrical problem on each \(M_n\) with the unmodified Dirac equation. The spinor vanishes, its ASD charges are coordinatewise nonnegative, and the positive-charge correction terms preserve this property. These choices enter the finite diagrams as in §12, using comparisons by paths when different occurrences need different perturbations. This supplies the same lower bound for all the tuples with base \(M_n\). [OpenAI, §12, “The factor from a cyclic fundamental group”](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/D-app.tex)

**Theorem 2.** Put \(D=3L\). Each \(P_n\) has degree at most \(D\), and at most \(D-1\) positive integers \(r\) have \(P_n(r)=0\). From *any* infinite set of positive odd indices one can choose infinitely many distinct \(n_j\) and one set \(R\) of positive powers with
\[
\#\{r\le N:r\notin R\}=O_D(\log(2+N))
\]
such that, for every \(j\) and \(r\in R\),
\[
\nu(M_{n_j}\#(\#^r E))\ne0,\qquad
Y(M_{n_j}\#(\#^r E))\le-8\sqrt2\,\pi .
\]
More generally, for every prescribed nondecreasing \(g\colon\mathbb N\to[0,\infty)\) tending to infinity, the rows and \(R\) can be chosen so that at most \((D-1)(1+\lfloor g(N)\rfloor)\) powers through \(N\) lie outside \(R\). One may keep \(R\) of density one even when \(g\) grows quickly. For each fixed \(n_j\) the indicated powers give pairwise distinct oriented smoothings of \(M_{n_j}\). Distinct indices have different fundamental-group orders.

**Proof.** Theorem 1 gives the simultaneous bound. The source’s Theorem 4.1 and Corollary 4.2 give \(P_n(0)=0\), \(P_n(1)=\eta_{M_n}\nu(E)\ne0\), with \(\eta_{M_n}\) odd, and the stated curvature estimate for any nonzero degree. Each set \(B_n\) of positive integer roots has size at most \(D-1\). If two oriented smoothings at different powers in one row were diffeomorphic, adding successive copies of \(E\) would make the nonconstant polynomial \(P_n\) eventually periodic, which is impossible. This last separation argument is in the source paper. [OpenAI, Theorem 4.1, Corollary 4.2 and proof of Theorem 1.1](https://github.com/openai/math/blob/14ea6cac63e09eabec378c78c21b8c106640cc33/preprints/Polynomial-monopole-degrees-and-infinitely-many-exotic-four-spheres-December-4-2026/build/D-thm.tex)

Start with the prescribed infinite set of indices. While some integer outside a retained set \(B\) occurs in infinitely many of their \(B_n\), add it to \(B\) and keep only indices containing it. This procedure stops after at most \(D-1\) additions. In the resulting infinite family every \(B_n\) contains \(B\), and each integer outside \(B\) occurs in only finitely many \(B_n\). Choose distinct \(n_j\) recursively with \(B_{n_j}\setminus B\) disjoint from \([1,2^j]\); only finitely many indices are excluded at each step. Take \(R\) to be the complement in the positive integers of the union of these exceptional sets, including the common set \(B\). Up to \(N\), only the common set and the first \(\lfloor\log_2 N\rfloor\) selected rows can contribute, and each contributes at most \(D-1\) integers. This proves the bound and the simultaneous conclusions.

For the stronger count, the same selection works with any prescribed increasing integer thresholds \(H_j\) in place of \(2^j\). Only the common set and rows with \(H_j<N\) can contribute an excluded power through \(N\). Choose \(H_j\ge2^j\) strictly increasing and large enough that \(g(H_j)\ge j\). Monotonicity gives \(j\le g(N)\) for every contributing row. This proves the displayed count with the same density-one conclusion. The subsequence is existential. The choice of the common set tests infinite recurrence among root sets, and the argument supplies no procedure to decide those tests or compute the selected rows.

## Recovery from shifted counts

There is a finite observation rule along each such row. Given its polynomial \(P\) of degree \(d\ge1\), \(d\) consecutive counts \(P(r),\ldots,P(r+d-1)\) determine the unknown starting multiplicity \(r\). Indeed, \(\Delta^{d-1}P(r)\) is a linear function with nonzero slope \(d!\,[t^d]P(t)\); its value is a known integer-weighted combination of those \(d\) observations. The coefficients of \(P\) itself can be calibrated from values at \(0,\ldots,D\). The order \(d\) is optimal for this general polynomial observation rule even subject to \(P(0)=0,\ P(1)\ne0\). For \(d\ge2\) and an integer \(a>d\), take \(P(t)=\binom{t-a}{d}-\binom{-a}{d}\) as a rational polynomial. Its first difference at zero is \(\binom{-a}{d-1}\ne0\), but its two length-\((d-1)\) windows starting at \(a\) and \(a+1\) coincide. For \(d=1\) one observation suffices and the empty observation has the same value for every start. This sharpness concerns polynomial sampling and does not prescribe the monopole polynomial of a specific smoothing.

These are written deductions using the monopole paper’s comparison, forgetting and evaluation theorems. The degree estimates depend on the selected geometric charge bounds. No numerical value for the bound \(L\) or individual non-clean monopole counts is required here.
