# Border decompositions of all matrix polynomials with permutation support

These results transfer the graded-module method of Krishnan and Moshkovitz through a degeneration of the polynomial and calculate the full integral ideal imposed by the permutation evaluations. The conclusion depends on the support, so all nonzero coefficient weights are allowed. Geometric border rank and strength use algebraic closure of the coefficient field. The written proofs below apply in every characteristic.

## The theorems

1. **Support-wide border partition rank.** For \(n\ge2\), let \(f=\sum_{\sigma\in S_n}c_\sigma\prod_i x_{i,\sigma(i)}\), with every \(c_\sigma\ne0\). Its geometric border partition rank by rows is exactly \(n\) for odd \(n\) and \(n=2\), and belongs to \(\{n-1,n\}\) for even \(n\ge4\). In the even case, every length-\(n-1\) layout whose closure contains \(f\) is a star of two-element splits, with the three equivalent unordered splits for \(n=4\). The ordinary results of Krishnan and Moshkovitz give the numerical bounds before passing to the border.
2. **Exact prime-size homogeneous border strength for all weights.** If \(n=p\) is prime, the geometric homogeneous border strength of every \(f\) above is \(p\), with factors allowed to mix all \(n^2\) variables. More generally, in any fixed layout of homogeneous border strength whose chosen factor degrees are \(d_1,\ldots,d_r\in\{1,\ldots,n-1\}\), every prime divisor \(p\) of \(n\) satisfies
   \[
   \sum_{j=1}^r p^{v_p(d_j)}\ \ge\ p^{v_p(n)} .
   \]
   The prime in this inequality is an integer divisor of the matrix size. It need not equal the characteristic of the coefficient field.
3. **Exact border rank of elementary multisymmetric tensors in characteristic two.** For \(m\ge d\ge3\), let \(E_{d,m}\) be the row-multilinear form with coefficient one on the injective choices of \(d\) distinct columns out of \(m\). In characteristic two its geometric border partition rank is \(d\) for odd \(d\), and \(d-1\) for even \(d\ge4\). In the even case every minimal border layout is a star as above. Over finite fields of characteristic two this gives an explicit unbounded separation between border partition rank and the bounded analytic rank in the original paper. At \(d=2\) the rank is \(m\) for even \(m\) and \(m-1\) for odd \(m\).

Here a layout fixes the multidegrees of each pair of factors. The prior determinant-specific Chow argument proves the border rank of the determinant and the homogeneous strength at prime size. The geometric transfer below applies to arbitrary nonzero permutation coefficients. The starting ordinary rank results and the use of graded modules are due to [Krishnan and Moshkovitz, STOC submission 631, §§3, 5–6](https://github.com/sigact-stoc/stoc2027/releases/download/papers-1/631.pdf). [Determinant-specific border results](../HeadlineResearchProofs/DeterminantBorderRank.md)

## 1. Keep the graded support when the product representation degenerates

Choose the grading to be the row grading or the total-degree grading. Write \(b=\deg f\), and let \(d_j\) be the degree or multidegree of the first factor of the \(j\)-th pair. For a target in the border of a fixed layout, there is a discrete valuation ring \(R\) with fraction field \(L\) and residue field the algebraically closed coefficient field \(k\), and a polynomial \(f_R\) with special fiber \(f\) and generic expression \(\sum_j g_jh_j\) in the chosen layout. This is the algebraic curve selection argument for the polynomial factor map. Take the normalization of an integral curve through the target meeting its open image, then, if necessary, normalize in a finite extension giving the factors at the generic point. For a tensor in the image use a constant family. A finite union of layouts is enough for fixed length. Zero summands can be omitted. [Curve selection for fixed layouts](../HeadlineResearchProofs/DeterminantBorderRank.md#from-border-membership-to-a-discrete-valuation-ring)

Put \(P_R=R[x_{ij}]\) and \(P_L=L[x_{ij}]\). On the exterior algebra with generators indexed by the \(r\) factors, use the operator that wedges with \(\sum_jg_je_j\) and contracts with the covector of coefficients \(h_j\), and add the two operations. Its square is \(f_L\) times the identity in every characteristic, by the contraction identity. In particular each of the resulting even-to-odd and odd-to-even blocks is injective, and the cokernel \(M_L\) of the even-to-odd block is killed by \(f_L\).

For an index subset \(I\) give its free generator shift
\[
v_I=-\sum_{j\in I}d_j+\lfloor |I|/2\rfloor b .
\]
The even-to-odd operator is homogeneous of degree zero with these shifts: adding an index has coefficient \(g_j\), and removing one has coefficient \(h_j\). The resulting length-one free resolution shows that the graded Hilbert numerator of \(M_L\) is
\[
\sum_{I\text{ odd}}z^{v_I}-\sum_{I\text{ even}}z^{v_I}.
\tag{1}
\]
Negative shifts cause no problem, as the numerator is a Laurent polynomial.

Let \(F_R\) be the free module with the odd shifts. Put \(N_R=F_R\cap\ker(F_L\to M_L)\) inside \(F_L\), and \(M_R=F_R/N_R\). The submodule \(N_R\) is graded and finitely generated by Noetherianity. The natural injection \(M_R\to M_L\) makes each piece torsion-free over \(R\), and each graded piece is finitely generated over \(R\). Its rank is the dimension of the corresponding piece of \(M_L\), since tensoring the whole presentation with \(L\) recovers \(M_L\). Every piece is therefore free over \(R\). Also \(f_RM_R=0\), by its image in \(M_L\). The special fiber \(M\) is killed by \(f\) and its Hilbert numerator is exactly (1), by equality of the graded dimensions. This is the degeneration step.

## 2. Refine the grading and calculate the permutation evaluation ideal

Refine the module \(M\) to one \(M^\sharp\) graded by both rows and columns. Present \(M\) as a quotient of a finite free module on homogeneous shifted generators and give each generator an arbitrary compatible row-column shift. In each fixed coarse degree take leading multihomogeneous terms of the relation submodule for a lexicographic order on the extra degrees. Each coarse component has only finitely many degrees. The coarse Hilbert dimensions are preserved by taking associated gradeds of these finite filtered spaces. Multiplication by a multihomogeneous monomial preserves the ordering, so the leading subspaces form a graded submodule. The polynomial \(f\) is row-column homogeneous, and \(f\) times each multihomogeneous free element was already a homogeneous relation. Thus \(f M^\sharp=0\).

Let \(Q(z,a)\in\mathbb Z[z_i^{\pm1},a_j^{\pm1}]\) be the row-column Hilbert numerator of \(M^\sharp\). For each permutation \(\sigma\), evaluate at the \(0,1\) permutation matrix with nonzero entries \(x_{\sigma(j),j}\). This evaluation is homogeneous after assigning regraded degrees \(e_i-e_{\sigma(j)}\) to \(x_{ij}\). Take a finite homogeneous free resolution of \(M^\sharp\), which exists over the polynomial ring over \(k\). Tensor it with the residue field at this matrix and use the regrading. The resulting complex is acyclic because \(f\) is nonzero there and kills the resolved module, so the localized module is zero and all its Tor groups with the residue field vanish. The alternating sum of graded dimensions is therefore zero. The free shifts identify that alternating sum with the evaluation \(a_j\mapsto z_{\sigma(j)}^{-1}\) of \(Q\). This proves the integral identities
\[
Q(z,z_\sigma^{-1})=0\qquad(\sigma\in S_n).
\tag{2}
\]

These identities have an explicit integral ideal. Over \(A=\mathbb Z[z_1^{\pm1},\ldots,z_n^{\pm1}]\), the common kernel of the permutation evaluations on the Laurent variables \(a_j\) is
\[
J=\big(e_i(a)-e_i(z^{-1})\mid 1\le i\le n\big).
\tag{3}
\]
Indeed the quotient by the displayed differences is the ordered splitting algebra of \(\prod_i(T-z_i^{-1})\). Adjoin its first root by a monic degree-\(n\) equation, divide by \(T-a_1\), and continue. This iterated presentation is equivalent to the elementary symmetric equations, since both specify an ordered complete factorization. It is free of rank \(n!\) over \(A\), and the roots are units since their product is a unit. Over the fraction field of \(A\) the polynomial has distinct roots and the iterated algebras split as the product of the \(n!\) permutation evaluations. Freeness over \(A\) gives injectivity into the generic fiber. This proves (3) over the integers, independent of the characteristic in which \(M\) was defined.

Forgetting the column grading sets \(a_j=1\). Thus in the row case the numerator (1) belongs to
\[
\big(e_i(z)-\textstyle{\binom ni}\mid 1\le i\le n\big).
\tag{4}
\]
The elementary symmetric relations with \(z^{-1}\) give exactly (4) since \(e_n(z)=1\) and \(e_i(z^{-1})=e_{n-i}(z)/e_n(z)\). In the total-degree case further set all \(z_i=t\). The resulting ideal is generated by \(\binom ni(1-t^i)\) for \(1\le i\le n\). In both cases the ideal identifies the degree-\(b\) monomial with 1. Consequently the alternating sum in (1) reduces, up to a Laurent unit, to the product \(\prod_j(1-z^{d_j})\) or \(\prod_j(1-t^{d_j})\), respectively. This follows by expanding the product and removing the floor term in the shift using the degree-\(b\) relation.

## 3. Border partition rank and the layout

In (4) substitute \(z_i=1-x_i\). The generators \(e_i(1-x)-\binom ni\) are triangular integer combinations of \(e_1(x),\ldots,e_i(x)\), with leading coefficient \((-1)^i\) on \(e_i(x)\). Hence the ideal becomes the homogeneous coinvariant ideal. The lowest-degree term of the product obtained above is, up to a unit sign,
\[
\prod_{j=1}^r\sum_{i\in S_j}x_i ,
\]
where \(S_j\) is the row subset on one side of split \(j\). It vanishes in the coinvariant ring. The Laurent localization introduces no extra relation: \(\prod_i(1-x_i)=1\) already holds modulo its elementary symmetric relations, so each \(1-x_i\) is invertible there.

For \(r<n\), assign the \(n\) distinct complex \(n\)-th roots to the positions and substitute \(x_i=s\alpha_i\) in \(\mathbb C[s]/(s^n)\). Thus every assignment must have a zero partial sum on some \(S_j\). For a subset of prescribed size \(j\), \(2\le j\le n-2\), double count adjacent swaps between zero-sum and nonzero-sum subsets of the roots. Each zero-sum subset has \(j(n-j)\) such swaps. From a nonzero-sum subset with sum \(z\), there are at most two correcting swaps, since the two endpoints of the swap lie in the intersection of a circle with its translate by \(z\). For odd \(n\) there is at most one: the two possible ordered pairs are related by negation and reversal, and both cannot consist of odd-order roots. Therefore the fraction of zero-sum subsets is at most \(2/(j(n-j)+2)\) when \(n\) is even and \(1/(j(n-j)+1)\) when \(n\) is odd. Singletons and their complements never sum to zero. For odd \(n\ge5\) the total probability of \(n-1\) events is less than 1. For even \(n\) each event has probability at most \(1/(n-1)\), with equality only for pairs or their complements. This proves the lower bounds, with \(n=2,3\) following directly from the singleton test. Row slicing proves the upper bound \(n\).

If an even layout attains \(n-1\), every event has maximum probability and all the events are disjoint. Choose pair sides. Two disjoint pairs can simultaneously receive opposite root pairs, so the corresponding edges must meet. Repeated edges are excluded. A family of pairwise intersecting edges is a star or a triangle. There are at least five edges for \(n\ge6\), forcing the whole star. When \(n=4\) the triangle and stars give the same three unordered splits. This applies to the generic expression of any boundary point of a given layout, regardless of the Laurent poles in its factors.

## 4. Prime-size strength and the multisymmetric family

Reduce the total-degree ideal after (4) modulo an integer prime \(p\mid n\), and write \(n=p^a m\) with \(p\nmid m\). The identity \((1+s)^n=(1+s^{p^a})^m\) over \(\mathbb F_p\) shows that the least positive index with nonzero binomial coefficient is \(p^a\), and all nonzero indices are divisible by \(p^a\). The ideal is therefore generated by \(1-t^{p^a}\) over \(\mathbb F_p[t^{\pm1}]\). Since \(1-t^d\) has vanishing order exactly \(p^{v_p(d)}\) at \(t=1\), the claimed inequality follows for every admissible layout. When \(n=p\) all factor degrees are between 1 and \(p-1\), so at least \(p\) terms are required. Row slicing gives exactly \(p\). The reduction modulo \(p\) takes place in the integer ring of characters, so there is no requirement on the original field.

For \(E_{d,m}\), restrict to the first \(d\) columns. The restriction has full permutation support. Border partition rank cannot increase under this linear restriction, and restriction preserves membership in a fixed layout closure. This gives the claimed lower bounds and the star condition. In characteristic two, the Krishnan–Moshkovitz formulas give \(d\) terms for odd \(d\ge3\) and \(d-1\) terms for even \(d\ge4\), hence give the same upper bounds for geometric border rank. Their analytic rank bound applies for \(m\ge d\ge3\). At \(d=2\) use ordinary matrix rank, since the matrix rank strata are defined by minors. The coefficient matrix is \(I+J\), where \(J\) is the all-ones matrix. A kernel vector must be a multiple of the all-ones vector, and that vector is in the kernel precisely when \(m\) is odd. [Krishnan–Moshkovitz, Theorem 1.2 and §4](https://github.com/sigact-stoc/stoc2027/releases/download/papers-1/631.pdf)
