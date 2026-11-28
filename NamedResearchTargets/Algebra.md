# A counting upper bound for bideterminant straightening

## Grochow–Natarajan Open Question 9.2

The question concerns the expansion of one input bideterminant in the standard bideterminant basis. Its individual-coefficient part asks, “Is this problem in \(\mathsf{GapP}\)?” It also asks about testing whether the coefficient is nonzero. [Grochow and Natarajan, *Gröbner bases native to term-ordered commutative algebras*, Open Question 9.2](https://arxiv.org/html/2510.11212v1#S9.SS1) · [FPSAC version, Open Question 5.3](https://abhiramnatarajan.github.io/Files/Misc/hodge-grobner-fpsac.pdf).

**Theorem.** Given an explicitly specified bitableau \(B\) and a standard bitableau \(S\), the integer coefficient of \([S]\) in the straightening of \([B]\) belongs to \(\mathsf{GapP}\). Consequently the vanishing problem belongs to \(\mathsf{C_{=}P}\) and the nonvanishing problem belongs to \(\mathsf{coC_{=}P}\), in particular to \(\mathsf{PSPACE}\).

This answers the \(\mathsf{GapP}\) question and the \(\mathsf{PSPACE}\) membership question. It leaves the paper's hardness conjecture and the unsigned counting questions open.

### A factorization with a bounded range of integer weights

Write \([T]\) for the product of minors specified by the matching columns of a bitableau \(T\). A standard bitableau has strictly increasing columns and weakly increasing rows in both tableaux. Let \(d\) be the number of cells in either tableau of \(B\). Return zero immediately when \(S\) has different row or column content, since straightening preserves these two multidegrees. A repeated label within either column of any minor of \(B\) makes that minor zero. Otherwise one can sort the two columns of each minor and record the corresponding sign. The degree-zero case is immediate. Order-preserving renaming of the row and column labels compresses each alphabet to at most \(d\) labels. The classical straightening theorem gives
\[
 [B]=\sum_{T\in\mathcal T} c_T[T],
\]
where \(\mathcal T\) is the finite set of standard bitableaux with those two contents, and all \(c_T\) are integers. [Désarménien, Kung and Rota, straightening law](https://doi.org/10.1016/0001-8708(78)90077-4).

Substitute \(X=YZ\), with \(d\) intermediate indices in the matrix product. Give the new variables the weights
\[
 w(y_{ik})=(i-d-1)k,\qquad w(z_{kj})=(j-d-1)k.
\]
Consider a minor with ascending row labels \(i_1<\cdots<i_r\) and column labels \(j_1<\cdots<j_r\). Cauchy–Binet expands it as a sum of products of minors using intermediate sets \(K=(k_1<\cdots<k_r)\). For any fixed \(K\), the unique maximum-weight term in each determinant pairs the increasing labels in order. This is the strict rearrangement inequality, since exchanging an inverted pair increases the weight by the product of two positive differences. The resulting combined weight is
\[
 \sum_{p=1}^{r}(i_p+j_p-2d-2)k_p.
\]
Every multiplier of \(k_p\) is negative and \(k_p\ge p\). Hence the unique maximum across all intermediate choices is \(K=(1,\ldots,r)\). The unique top monomial is
\[
 \prod_{p=1}^r y_{i_p,p}z_{p,j_p}
\]
and has coefficient \(1\). Sorting the labels at the outset makes this assertion apply without a sign ambiguity.

The same uniqueness holds for the product of all minors of any standard bitableau \(T\), with top monomial denoted \(m_T\). For each height \(p\), the \(y_{i,p}\) factors give precisely the multiset of labels in row \(p\) of its left tableau. Since that row is sorted, the multiset determines it. The \(z_{p,j}\) factors give the right row in the same way. The row lengths recover the shape. Thus \(m_T\) distinguishes all \(T\in\mathcal T\). Each new variable has integer weight between \(-d^2\) and \(-1\), and each expanded monomial has \(2d\) factors. The range of weights of the \(m_T\) is therefore at most \(2d^3\).

### Inverting without enumerating the tableaux

Let \(A_{S,T}=[m_S]\,[T](YZ)\) and let \(b_S=[m_S]\,[B](YZ)\). Applying these coefficient functionals to the straightening identity gives \(Ac=b\). The diagonal entries of \(A\) are \(1\). If \(T\ne S\) and \(A_{S,T}\ne0\), then \(w(m_S)<w(m_T)\), because \(m_T\) is the unique maximum-weight monomial in \([T](YZ)\).

Set \(C=A-I\). In each nonzero product of entries of \(C\) the successive weights strictly increase. Thus \(C^{2d^3+1}=0\) and
\[
 c_S=\sum_{k=0}^{2d^3}(-1)^k(C^k b)_S.
\tag{1}
\]
This bounds the length of the coefficient computation as a signed count, without any bound on the number of standard tableaux.

To evaluate (1), guess \(k\) and a chain of \(k\) standard bitableaux of the required contents, starting at \(S\) and increasing in weight. At each transition guess one signed Cauchy–Binet term witnessing the indicated extraction \(A_{T_{j-1},T_j}\). Finally guess a signed term from the substituted input bideterminant witnessing \(b_{T_k}\). A term is specified by the intermediate subset and the two determinant permutations for each minor. All of these lists together have polynomial length. Reject a guess if it has invalid indices, tableau rules, contents or extracted monomial. Use a canonical fixed-length encoding for each guess so that there is exactly one witness for every ordered sequence of term choices. Repeated factors cause no difficulty because their positions in the input list distinguish their expansion choices.

For a valid sequence use the product of the determinant signs and \((-1)^k\), restoring the initial sign of \(B\) if required. The two verifier counts, for sign \(+1\) and sign \(-1\), are \(\#\mathsf P\) functions. Their difference is exactly (1), proving the theorem. The same weight argument applies to any fixed-content input for which coefficients of its \(X=YZ\) substitution have a signed polynomial-witness count.

## Exponentially many least common multiples in their generic leading algebra

Grochow and Natarajan also ask in §9.1 whether two standard bideterminants of polynomial degree in an \(n\times n\) matrix can have exponentially many distinct least common standard multiples relative to \(A_{\rm gen}^{bd}\). The answer is **yes**, even when both input tableaux have one row. [Grochow and Natarajan, §9.1 and Theorem 7.1.2](https://arxiv.org/html/2510.11212v1).

Take the standard elements \(f=x_{11}^{n}\) and \(g=x_{12}^{n}\), \(n\ge2\). The product in \(A_{\rm gen}^{bd}\) of standard bitableaux is obtained by multiset union in every row, sorting the rows on each side. This is the leading bideterminant product rule from Theorem 7.1.2. For each multiset \(M\) of \(n\) labels from \([n]\), make a one-row bitableau with left row \(1^n\cup M\) and right row \(1^n\cup2^n\), where \(a^n\) denotes \(n\) copies of \(a\). This is divisible by each input: subtract the corresponding one-row multisets, and the quotient is a valid one-row bitableau. Every common multiple must contain \(n\) copies each of \(1\) and \(2\) in its right first row, so its degree is at least \(2n\). All the constructed common multiples have that degree and are therefore minimal for divisibility. They are distinct and give at least
\[
 \binom{2n-1}{n}\ge 2^{n-1}
\]
least common standard multiples. This resolves the exponential-output question, leaving the general polynomial-delay question open here.

### A counterexample to the width filter and an exact replacement

Algorithm 1 in §7.3 starts by requiring the number of columns of a candidate shape to equal the maximum size of the rowwise multiset unions of the two inputs. Take \(f=[12\mid12]\), the \(2\times2\) minor, and \(g=x_{11}\). Every required row multiset in the algorithm has size one. Thus the width filter requires a single column. Its shape-containment test independently requires a height-two column and a height-one column, so it discards every candidate. But \(fg\) is already a standard bideterminant and is a common multiple in \(A_{\rm gen}^{bd}\). No smaller-degree common multiple is possible: the product rule takes multiset unions of column heights, and hence a common multiple has both column heights. Thus \(fg\) is a least common multiple missing from the algorithm. Also, shape and row-multiset containments by themselves do not imply divisibility. For \(F=[13\mid13]\) and \(G=[12\mid12][23\mid23]\), the sorted residual after removing \(F\) has a column \((2,2)\) on each side, so is not standard. [Algorithm 1 and proof in §7.3](https://arxiv.org/html/2510.11212v1#S7.SS3).

Here is an exact candidate test and a finite corrected enumeration for \(A_{\rm gen}^{bd}\). For a tableau write its cumulative count in row \(r\) through label \(a\) as \(z_{r,a}\). Use these coordinates for both tableaux, identify their final cumulative counts at each row, and identify every initial count with a single zero node. The counts increase along each row and satisfy
\[
 z_{r,a-1}\ \ge\ z_{r+1,a}.
\tag{2}
\]
Indeed the first \(j\) entries of a lower row up to label \(a\) need at least \(j\) strictly smaller entries in the row above. Conversely (2) at the label of each lower entry guarantees the strict column inequality. Thus standard bitableaux correspond exactly to integral potentials satisfying \(z_v-z_u\ge0\) on a fixed directed graph of inequalities, with the zero node anchored. The zero node reaches every node via the prefix-count arcs. Multiplication in \(A_{\rm gen}^{bd}\) adds potentials. Consequently common multiples \(z\) of \(f,g\) are exactly the potentials with
\[
 z_v-z_u\ge \ell_{uv}:=\max\{f_v-f_u,g_v-g_u\}
\]
on every arc. This test incorporates the validity of both residual bitableaux.

For a candidate common multiple, keep all original arcs and insert the reverse of each tight arc. It is a least common multiple exactly when this graph is strongly connected. To prove this, a proper semigroup decrement \(d\) must satisfy
\[
 0\le d_v-d_u\le z_v-z_u-\ell_{uv}
\]
on every original arc, with \(d=0\) at the anchor. On a tight arc \(d\) must be constant, so strong connectivity forces \(d=0\) everywhere. If the graph is not strongly connected, take \(d=1\) on a terminal strongly connected component away from the anchor and zero elsewhere. Such a component exists since the anchor reaches every node. Its indicator is nondecreasing on every arc, and all original arcs on which it increases have positive integral slack. Thus it is a valid nonzero decrement. This proves a test for minimal divisibility polynomial in the matrix dimensions and tableau sizes.

If there are \(N\) nodes and \(L=\max\ell_{uv}\), each coordinate of a minimal solution is at most \((N-1)L\). Follow a simple path from that coordinate's node back to the anchor in the graph with reverse tight arcs. A forward arc cannot decrease \(z\), and a backward tight arc decreases it by at most \(L\). This proves the bound and permits exhaustive, correct enumeration using the minimality test. The argument gives no polynomial-delay bound for the enumeration.

## Flatness for domain pseudo-ASLs

**Theorem.** Let \(A\) be a finitely generated pseudo-ASL over a field \(k\) with its finite distinguished generating set \(H\) and a pseudo-ASL term order. Suppose that \(A\) is a domain. There is a finite-type flat family over \(\mathbb A^1_k\) with special fiber \(A_{\rm gen}\) and constant restriction with fiber \(A\) over \(\mathbb G_{m,k}\). For every ideal \(J\subseteq A\), one can choose this family so that it also induces a flat family from \(A/J\) to \(A_{\rm gen}/LI_{sm}^{\rm gen}(J)\). This proves part (1) of the flatness conjecture for domain \(A\), and part (5) for domain \(A\) with \(A_{lt}=A_{\rm gen}\). [Grochow and Natarajan, §4.1.3 and §9.2](https://arxiv.org/html/2510.11212v1#S9.SS2).

Write \(s*t=LM_{sm}(st)\) on the standard monomials. This gives a commutative monoid with identity \(1\). In fact the domain hypothesis and ATO-2 imply that the leading term of any product comes from multiplying its two leading terms. This proves associativity of \(*\) and proves that \(s<t\) entails \(s*u<t*u\). In particular \(*\) is cancellative. Each standard monomial is an ordinary monomial in \(H\), so multiplication of leading monomials shows that \(H\) also generates the monoid under \(*\).

Its group completion \(\Gamma\) has a total additive order. For monoid elements written additively, set \(s-t<s'-t'\) if \(s+t'<s'+t\). Translation both preserves and reflects the monoid order. Thus replacing either difference by an equivalent one preserves the comparison, which is total and invariant under addition. It extends the monoid order. A totally ordered abelian group is torsion-free, and \(\Gamma\) is generated as a group by the finite set \(H\), so \(\Gamma\cong\mathbb Z^r\). The group element \(\gamma_h\) of each \(h\in H\) is positive by ATO-1 and independence of \(1,h\) as distinct standard monomials. If \(H\) is empty, \(A=k\) and the families can be taken constant.

This also gives a weight characterization for the neighboring term-order question in §9.2 on domains. By the Hahn embedding theorem, a finite-rational-rank ordered abelian group embeds as an ordered subgroup of lexicographically ordered \(\mathbb R^r\). Take the columns of a real weight matrix to be the images of \(\gamma_h\) under this embedding. The order of standard monomials is then the lexicographic order of this matrix applied to their ordinary exponent vectors. Equivalently, the matrices giving such orders are those with lexicographically positive columns and distinct weights on distinct standard monomials for which the maximum weight in the standard expansion of each product \(st\) equals the sum of the weights of \(s\) and \(t\). The constructed matrix has these properties by the monoid rule. Conversely they imply ATO-1 by positivity and ATO-2 by strict translation invariance of lexicographic order. [Kaveh and Manon, §2.1, for the Hahn embedding](https://arxiv.org/pdf/1610.00298).

Filter \(A\) by the spans of standard monomials of degree at most \(\gamma\in\Gamma\). Its associated graded algebra is precisely \(A_{\rm gen}\), including the scalar coefficients of leading terms. Filter \(J\) by its intersections with the same filtered pieces. Its associated graded image in \(A_{\rm gen}\) is the ideal spanned by the classes of the leading terms of elements of \(J\), which is \(LI_{sm}^{\rm gen}(J)\).

Let \(P=k[X_h:h\in H]\), let \(\phi:P\to A\) send \(X_h\) to \(h\), and put \(I=\ker\phi\), \(K=\phi^{-1}(J)\). Give \(X_h\) degree \(\gamma_h\) in \(\Gamma\). Each polynomial monomial maps to an element with exactly that leading degree by multiplicativity. Every standard monomial of \(A\) has a polynomial monomial representative of its own degree. Therefore the filtration on \(A\) is the image filtration from \(P\). If a \(\Gamma\)-homogeneous polynomial maps to an element of smaller leading degree, lift that image by a linear combination of standard monomial representatives of smaller degrees and subtract the lift. The result is in \(I\) and its leading homogeneous part is the given polynomial. This proves that the kernel of \(P\to A_{\rm gen}\) is \(\operatorname{in}_\Gamma I\), where the initial form takes the largest group degree. Likewise, the image of \(\operatorname{in}_\Gamma K\) is \(LI_{sm}^{\rm gen}(J)\): the initial form of a polynomial in \(K\) either maps to zero or represents the leading term of its image in \(J\). Conversely, lift the standard expansion of any element of \(J\) without increasing its degree. Hence
\[
 P/\operatorname{in}_\Gamma I\cong A_{\rm gen},\qquad
 P/\operatorname{in}_\Gamma K\cong A_{\rm gen}/LI_{sm}^{\rm gen}(J).
\]

Refine the comparison by \(\Gamma\)-degree on polynomial monomials by any ordinary monomial order for ties. This gives an ordinary monomial order: comparisons are preserved by multiplication, and \(1\) is first because the generator degrees are positive. The well-ordering then follows from Dickson's lemma. Take finite ordinary Gröbner bases for \(I\) and \(K\) in this refined order. There is an integral functional \(u\colon\Gamma\to\mathbb Z\) positive on all \(\gamma_h\) and preserving all strict group comparisons among monomials within each of the chosen basis polynomials. Indeed the finite list of positive elements to preserve cannot have a nontrivial nonnegative rational linear dependence, since clearing denominators would make a positive sum zero in the ordered group. In \(\mathbb R^r\) its convex hull therefore avoids zero, since a nonempty solution set for a rational system of linear equalities and weak inequalities contains a rational point. Separate this finite convex hull strictly from zero, approximate the separating functional rationally, and clear denominators.

Set \(w_h=u(\gamma_h)>0\). Refining the order by \(w\)-degree with the same tie breaker leaves the leading monomials of both Gröbner bases unchanged. They remain Gröbner bases in the new order: division leaves a remainder in the span of the same standard polynomial monomials, whose residue classes were independent modulo the corresponding ideal in the old order. For an ideal element this remainder must vanish. In either refinement, taking the largest degree in such a division shows that the initial ideal for the degree alone is generated by the initial forms of the chosen basis. Indeed, no subtracted term can have larger degree than the dividend, and keeping only terms at the dividend's largest degree gives the required expression. The chosen basis polynomials have identical \(\Gamma\)- and \(w\)-initial forms, so \(\operatorname{in}_w I=\operatorname{in}_\Gamma I\) and \(\operatorname{in}_w K=\operatorname{in}_\Gamma K\).

Finally the Rees algebra for the ordinary \(w\)-filtration of \(A\) is \(\bigoplus_{d\ge0}F_d A\,t^d\subseteq A[t]\). It is generated by \(t\) and the elements \(h t^{w_h}\), and is flat over \(k[t]\) by torsion-freeness over a principal ideal domain. After inverting \(t\) it is \(A[t,t^{-1}]\), and reduction modulo \(t\) is \(P/\operatorname{in}_w I\). The identical construction for \(A/J\) is a quotient of this Rees algebra by the induced filtration and has special fiber \(P/\operatorname{in}_w K\). Thus the two families have the asserted generic and special fibers. The proof uses no homogeneity assumption on the original defining ideal or on \(J\).

This application uses the established valuation-degeneration machinery of Kaveh and Manon. In their minimum-degree convention, the negative of the leading degree is a valuation with one-dimensional leaves, and \(H\) is a finite Khovanskii basis because its classes generate \(A_{\rm gen}\). The statements here identify this machinery with the prescribed pseudo-ASL term order, give its lexicographic weight description, and preserve the additional prescribed quotient in the same one-parameter family. Priority for these applications to the named questions is provisional. [Kaveh and Manon, §§2, 3 and 6](https://arxiv.org/abs/1610.00298).

## Tate–Grochow Open Question 2.8 was already settled

This question asks for the complexity of testing perfect reconstructibility of an explicit set of strings from all two-coordinate projections over a fixed alphabet of size at least three. It is **coNP-complete** by Georg Gottlob's Theorem 4.4, which proves coNP-completeness of testing \(k\)-decomposability for tri-valued relations for each fixed \(k\ge2\). At \(k=2\), his reconstructed relation consists of the tuples whose every pair of coordinates belongs to the corresponding projection. This is precisely Tate and Grochow's reconstruction. Gottlob also includes lower-arity projections, but the unary conditions follow from the pair conditions when there are at least two positions. The cases with fewer positions are trivial. A larger fixed alphabet gives the same lower bound by leaving its extra symbols unused. Non-reconstructibility is in NP by the single witness string and pair tests. [Tate and Grochow, Open Question 2.8](https://arxiv.org/html/2511.17707v1#S2) · [Gottlob, Theorem 4.4 and Appendix C](https://arxiv.org/pdf/1103.1604).

## Scope and literature

The bideterminant upper bound is an informal proof. Classical straightening and triangularity methods already use auxiliary variables and Capelli operators. The point needed here is a polynomial bound on the length of strict comparisons for an extraction matrix with diagonal \(1\), combined with an explicit signed verifier for each entry. No prior \(\mathsf{GapP}\) bound for the specified coefficient was located in the checked literature. [Clausen, dominance and straightening](https://doi.org/10.1016/S0195-6698(84)80004-9).

Exact finite checks verified 770 leading monomials, 480 straightening reconstructions in the original matrix polynomial ring, and 11,916 least-common-multiple tests against direct enumeration. No formal verification is claimed.

The two versions of Grochow's whole-polytope path projection question remain open in this work. The previous Hamiltonian-face reductions do not apply directly to every path. The exact padded odd-skew determinantal complexity question likewise remains open here. [Grochow, Open Question 5.3](https://theoryofcomputing.org/articles/v013a018/v013a018.pdf) · [Determinant boundaries and gaps in determinantal complexity, §20](https://arxiv.org/html/2611.03554v1#S20).
