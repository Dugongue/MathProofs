# Exact three-point tomography and sparse sorted-projection measurements

For a nonzero \(d\in\mathbb R^k\), the sorted projection of a multiset \(X\) is the multiset of \(d\cdot x\) for \(x\in X\). Directions are selected before observing \(X\). Write \(m_k(n)\) for the smallest number of directions for which the resulting lists identify every multiset of \(n\) points in \(\mathbb R^k\). The data are the standard unlabeled one-dimensional projections in discrete tomography. Repeated points and coincident projected values are allowed.

**Theorem.** For every \(k\ge2\),
\[
m_k(3)=2k.
\]
Moreover a nonempty Zariski-open set of \(2k\)-tuples of directions separates all three-point multisets.

Lester and Sørensen asked whether \(m_k(3)=2k\) in §7 of their November 2026 preprint. Their Theorem 1.2 gave the lower bound \(2k\) in all dimensions and their Remark 3.1 recorded exact certificates for \(k=3,4\), in addition to the known planar case. The proof below gives the upper bound for arbitrary \(k\) by organizing the six possible matchings into the two rulings of the determinant quadric. [Lester–Sørensen, §7](https://arxiv.org/html/2611.06470v4#S7)

## 1. A collision with three points has no common point

A list is in general position if every \(k\) directions are independent. Require this nonempty Zariski-open condition. Equality of the sorted projections gives equality of projected sums and therefore equality of the two centroids. Subtract this centroid. If the two multisets have a common point, cancel one copy from both. The two remaining pairs have equal projected lists. Their sums again agree, and after recentering they have the form \(\{u,-u\}\) and \(\{v,-v\}\). For every direction, either \(d\cdot(u-v)=0\) or \(d\cdot(u+v)=0\). At least \(k\) directions satisfy one of these equations because there are at least \(2k-1\) directions. General position implies \(u=v\) or \(u=-v\), so the pairs agree. Thus a collision of distinct triples shares no point.

Given a candidate collision, choose an ordering of each triple and one permutation \(\sigma\in S_3\) of its matched indices for each direction. Any fixed permutation occurring in \(k\) directions would force all of its matched point pairs to coincide. Moreover, each even permutation and each odd permutation have a matched pair in common, because their quotient is a transposition with one fixed point. If \(a\) and \(b\) denote the largest counts of any even and odd permutation, respectively, a disjoint collision has
\[
a+b\le k-1.
\]
The bound also holds when one parity is absent, by applying the first observation to the largest count of the other parity.

## 2. The two rulings in the matching equations

A centered ordered triple in \(\mathbb R^k\) can be seen as a linear map from the direction space \(D=\mathbb R^k\) into the real plane of triples of scalars summing to zero. Identify the latter with a Euclidean space \(\mathbb R^2\) by an orthonormal basis. Write \(\rho(\sigma)\) for the corresponding orthogonal permutation action. If the ordered projected triples are \(x(d),y(d)\), write a matching as \(x(d)-\rho(\sigma)y(d)=0\). Its two scalar constraints have row space \(P_\sigma\otimes d\) in \(\mathbb R^4\otimes D\), where \(P_\sigma=\{(h,-\rho(\sigma)^{\mathsf T}h):h\in\mathbb R^2\}\). In particular \(P_\sigma\) is a two-plane contained in the null cone of
\[
q(x,y)=x_1^2+x_2^2-y_1^2-y_2^2.
\]
The intersection \(P_\sigma\cap P_\tau\) has dimension \(0\) for different permutations of the same parity and dimension \(1\) for opposite parities. Indeed it corresponds to the fixed subspace on the centered plane of their quotient, a nontrivial three-cycle or a transposition, respectively.

Identify \(\mathbb R^4\) with two-by-two matrices by
\[
(x,y)\longmapsto
\begin{pmatrix}
x_1+y_1&-x_2+y_2\\
x_2+y_2&x_1-y_1
\end{pmatrix}.
\]
Its determinant is \(q\). In a two-dimensional space of singular two-by-two matrices, any two independent rank-one matrices must have either their column lines or their row lines in common. If neither line agreed, their sum would have rank two. Thus in the tensor product of two planes \(A\otimes B\), each such matrix space is of the form \(a\otimes B\) or \(A\otimes b\) for lines \(a\subset A\), \(b\subset B\). Different planes of the same form have zero intersection and planes of opposite forms have a line in common. After interchanging \(A\) and \(B\) if necessary, the even planes are \(a_i\otimes B\) for three distinct lines \(a_i\subset A\), and the odd planes are \(A\otimes b_j\) for three distinct lines \(b_j\subset B\). A change of basis on each plane puts its three lines in the form spanned by \(e_1,e_2,e_1+e_2\).

## 3. A matching type occurring at least half as often as its parity

Fix any assignment of matchings to the \(2k\) directions with largest counts \(a+b\le k-1\). Conditions on the directions can be proved nonempty and Zariski open separately for every fixed assignment. The number of assignments is finite.

First suppose one type in a parity with \(O>0\) occurrences has count \(b_0\ge O/2\). Relabel the two rulings so this is the odd ruling and its line in \(B\) is \(b_*\). Let \(W\subset D\) be the span of its \(b_0\) directions. Write
\[
V=\sum_i a_i\otimes E_i\subseteq A\otimes D,
\]
where \(E_i\) is the span of the directions of even type \(i\). The even constraints contain \(V\otimes B\), with tensor factors reordered, and the dominant odd type supplies \(A\otimes W\otimes b_*\).

For generic directions,
\[
V+A\otimes W=A\otimes D.
\]
To see this, put the \(b_0\) dominant directions on distinct coordinate axes spanning \(W\), and let \(r=k-b_0\). The even directions number \(2k-O\ge2r\). Each even type has count at most \(r-1\) because its count plus \(b_0\) is at most \(k-1\). Choose \(2r\) even directions and pair them in distinct types. Such a pairing is possible whenever no type appears more than half the time. Order the directions by type and pair the first half of this ordered list with the second half at offset \(r\). Each block of a single type has length at most \(r\), so a pair never lies in the same block. Specialize the two directions in each pair to the same coordinate axis in the chosen complement to \(W\), with different pairs assigned different axes. Two distinct \(a_i\) lines span \(A\), which gives the equality at this specialization. The equality is a maximal-rank condition on a polynomial matrix, and hence holds on a nonempty Zariski-open set of directions.

Consequently the total row space contains \(A\otimes D\otimes b_*\) on that open set. This is precisely the full set of equations to impose the matching of the dominant type in every direction. Any pair satisfying the proposed pattern agrees as a multiset.

## 4. Both parities have no such type

Assume each positive parity count has its largest type strictly below half of its total. The two parity totals are either both even or both odd, since they sum to \(2k\).

If they are both even, pair the directions within each parity in distinct types by the offset construction of §3. A zero parity count simply contributes no pairs. Specialize each pair onto its own coordinate axis. The two matching planes meet trivially and together span \(A\otimes B\), so the specialized row space is all of \(A\otimes B\otimes D\).

If the parity totals are both odd, each must use all three types. In a parity of total \(2s+1\), each type has at most \(s\) occurrences. Set aside one of each type. The remaining \(2s-2\) directions have at most \(s-1\) of any type, so they can be paired as before. Put the \(k-3\) pairs on separate coordinate axes and use the remaining three-dimensional direction space for the six set-aside directions, one of each type.

For that three-dimensional block, let the even directions of types \(a_1,a_2,a_3\) be \(e_1,e_2,e_3\), and use the ruling coordinates from §2. Use the isomorphism of §2 on the row factors and the induced dual coordinates on candidate annihilators. Identify a candidate annihilator with a linear matrix-valued map \(X\) of the direction space, paired entrywise with the transformed row matrix at each direction. Thus \(a_i\otimes B\) imposes \(a_i^{\mathsf T}X(d)=0\) and \(A\otimes b_j\) imposes \(X(d)b_j=0\). The even equations force its values on the three axes to have forms
\[
X(e_1)=\begin{pmatrix}0&0\\a&b\end{pmatrix},\qquad
X(e_2)=\begin{pmatrix}c&d\\0&0\end{pmatrix},\qquad
X(e_3)=\begin{pmatrix}e&f\\-e&-f\end{pmatrix}.
\]
Assign odd type \(b_1\) to \((1,1,0)\), \(b_2\) to \((1,1,1)\), and \(b_3\) to \((0,1,1)\). The first says that the first column at \((1,1,0)\) vanishes, giving \(a=c=0\). The second says that the second column at \((1,1,1)\) vanishes, giving \(d=-f\) and \(b=f\). The third says that the sum of columns at \((0,1,1)\) vanishes, giving \(e=0\) and \(e+f=0\) after substituting \(d=-f\). These are six unit pivots for the remaining six scalar unknowns. Together with the independent paired axes, this proves full rank in the odd-parity-count case as well.

In the two cases the full-rank specialization proves full rank on a nonempty Zariski-open set. Hence for the given assignment both centered triples must be zero there, which gives the same multiset. Intersect the resulting nonempty open sets for every assignment and the general-position open set. This intersection is nonempty because affine space is irreducible. Every tuple of directions in this intersection separates the triples. In particular, rational tuples exist by Zariski density.

## 5. The lower bound

For completeness, take any \(2k-1\) directions. If some \(k\) are linearly dependent, choose a nonzero \(u\) orthogonal to those \(k\) directions and a nonzero \(v\) orthogonal to the other \(k-1\). The pairs \(\{0,u+v\}\) and \(\{u,v\}\) agree in every projection, and are distinct because \(0\) belongs only to the first. Pad them by one common point to get a collision of triples.

Otherwise divide the directions into groups of sizes \(k-1,k-1,1\). Take nonzero normals \(u,v\) to the first two groups. They are independent by general position, and their inner products with the final direction are nonzero. Rescale \(u,v\) by nonzero factors so that their sum is orthogonal to the final direction, and set \(w=-u-v\). The two triples \(\{u,v,w\}\) and \(\{-u,-v,-w\}\) have equal projections in all directions. In each direction one of \(u,v,w\) vanishes in projection and the other two projections sum to zero. The triples are distinct because an odd multiset invariant under negation must contain zero and none of \(u,v,w\) is zero. Thus \(2k-1\) directions always fail. This is the lower-bound construction of Lester and Sørensen, stated here for the precise three-point problem. [Lester–Sørensen, Theorem 1.2](https://arxiv.org/html/2611.06470v4#S1.Thmtheorem2)

The upper bound is a written proof. It uses generic directions in the strict sense of a finite intersection of nonempty polynomial rank conditions, so the guarantee is uniform over input triples. It assumes exact sorted projections and supplies no new numerical conditioning bound.

## 6. Exact count on the ordinary moment curve

**Theorem.** Restrict the directions to \(d(t)=(1,t,\ldots,t^{k-1})\) with real \(t\). For \(k\ge3\), every \(2k\)-tuple of these directions fails to separate some three-point multisets, and a nonempty Zariski-open set of \((2k+1)\)-tuples of parameters succeeds. Thus the minimum among choices on this curve is \(2k+1\).

If a \(2k\)-tuple has repeated directions, its distinct directions can be extended to a list of length \(2k-1\), and §5 supplies a collision. For \(2k\) distinct nodes, choose positive integers \(r,s\) with \(r+s=k-1\). Split the nodes into blocks of lengths \(2r+1\) and \(2s+1\). Assign the first block to the three even ruling types with counts \(r,r,1\), and the second block to the three odd types with counts \(s,s,1\).

There is a nonzero two-component vector polynomial \(u(t)\) of degree at most \(r\) satisfying \(a_i^{\mathsf T}u(t)=0\) at each first-block node of type \(i\). This is a system of \(2r+1\) homogeneous scalar equations in \(2r+2\) scalar coefficients. No such nonzero solution can satisfy \(a_i^{\mathsf T}u\equiv0\) for any \(i\). In that event it would be a scalar polynomial of degree at most \(r\) times a vector spanning the kernel of \(a_i^{\mathsf T}\); the conditions at the other types give at least \(r+1\) distinct roots of that scalar polynomial. Choose \(v(t)\) of degree at most \(s\) analogously for the second block. The matrix polynomial \(X(t)=u(t)v(t)^{\mathsf T}\) is nonzero, has degree at most \(k-1\), and satisfies all assigned even and odd matches in the dual coordinates of §4. A matrix polynomial of that degree is the restriction of a linear matrix map along \(d(t)\), so its inverse coordinate change gives two centered ordered triples with the required projection equality. They are distinct as multisets. A global matching would impose \(a_i^{\mathsf T}X(t)\equiv0\) or \(X(t)b_j\equiv0\), and the integral-domain property of \(\mathbb R[t]\) would force the excluded identity on one of the nonzero vector factors.

For the upper bound take \(2k+1\) distinct nodes, so the directions are in general position by the Vandermonde determinant. The no-shared-point argument and count condition from §1 still apply. For each pattern with a type that occurs at least half as often as its parity total, repeat the rank specialization of §3 on the curve. Choose \(k\) distinct reference parameters whose moment directions are a basis, use \(b_0\) of those directions once each for the dominant type, and assign the complement's \(k-b_0\) axes to the chosen pairs of the opposite parity by repeating the corresponding parameters. There are now \(2k+1-O\ge2(k-b_0)\) available opposite-parity directions. Although this specialization repeats some nodes, it certifies that the needed rank minor is a nonzero polynomial in the real node parameters. For the other patterns, one parity count is even and one is odd. Discard any one direction in the odd parity. Its remaining even count \(2s\) has all type counts at most \(s\), since they were strictly less than half of \(2s+1\). Pair all remaining directions in distinct types within their respective parities. Specialize each pair to its own one of \(k\) distinct reference parameters. This proves full rank by complementarity of the matched planes. Intersect the resulting nonempty opens over all patterns with the open set of distinct nodes. Every parameter list in the intersection separates all triples.

## 7. An optimal one-parameter polynomial direction family

**Theorem.** Let \(k\ge2\) and use the directions
\[
\widetilde d(t)=(1,t,\ldots,t^{k-2},t^k).
\]
A nonempty Zariski-open set of \(2k\)-tuples of real parameters separates all three-point multisets. Moreover \(2k\) independent uniform draws from \(\{1,\ldots,16k^2 6^{2k}\}\) give such a list with probability greater than \(1/2\). Hence integer directions of this form exist with \(O(k^2)\) bits per coordinate and are found by finite search using the exact rank test in §8.

Any \(k\) distinct positive parameters give a basis. A nonzero polynomial of degree at most \(k\) with its \(t^{k-1}\) coefficient equal to zero cannot vanish at \(k\) distinct positive nodes. If it has degree \(k\), the sum of its roots at those nodes would be positive, contradicting the missing coefficient. Smaller degree is excluded by the root bound. Thus general position holds for any distinct positive parameters. For matching patterns covered by §3 or the even-count part of §4, perform the same specialization using \(k\) distinct positive parameter nodes as the chosen basis and repeating parameters as needed.

In the odd-count case of §4, assign the \(k-3\) pairs to distinct nodes of sum zero, avoiding \(1,\ldots,6\). For example take \(k-3\) equally spaced nodes symmetric about zero with spacing \(20\). If \(k=3\) use no such nodes. Their directions are independent by the ordinary Vandermonde submatrix of the low-degree coordinates. The pairs force the candidate dual matrix map to vanish at those nodes. Every entry is then divisible by the monic polynomial \(g\) with those roots. Since the sum of the roots is zero, the missing \(t^{k-1}\) coefficient requires the quotient by \(g\) to lie in \(\operatorname{span}\{1,t,t^3\}\). This also holds for \(k=3\), where \(g=1\). The six remaining nodes may be \(1,2,3\) for the even types and \(4,5,6\) for the odd types. The factors \(g(t)\) are nonzero at these nodes, so they can be dropped from the equations.

In the basis of evaluation at the even nodes \(1,2,3\), the coordinates of evaluation at \(4,5,6\) for \(\operatorname{span}\{1,t,t^3\}\) are respectively \((3/2,-4,7/2)\), \((5,-12,8)\), and \((11,-25,15)\). They follow by testing each combination on \(1,t,t^3\). Use the even-constrained matrices of §4 with entries \(a,b;c,d;e,f\). The first odd node gives \(a=7e/3\) and \(c=7e/8\). The second gives \(b=8f/5\) and \(d=2f/3\). The third requires
\[
\begin{pmatrix}-55/8&-5/3\\32/3&13/5\end{pmatrix}
\begin{pmatrix}e\\f\end{pmatrix}=0 .
\]
Its determinant is \(-7/72\), giving the last two pivots. This proves rank at the specialization and hence a nonempty rank-open set for each such pattern. The odd-count case cannot arise for \(k=2\).

At most \(6^{2k}\) patterns need a nonzero rank minor, one chosen as in §3 or §4 for each pattern satisfying the count constraint in §1. Each such polynomial in the parameters has total degree at most \(4k^2\): the largest matrix size used is \(4k\), and an entry has degree at most \(k\). Schwartz–Zippel bounds the probability that any such minor vanishes by \(6^{2k}4k^2/L\) for independent uniform parameters in a grid of size \(L\). The probability of a repeated parameter is at most \(\binom{2k}{2}/L\). Their sum is less than \(1/2\) for the stated \(L\). Each parameter has \(O(k)\) bits and its largest coordinate power is \(k\). The deterministic finite search need not enumerate the symbolic minors. It can test each integer candidate using the matching-rank test of §8.

## 8. Explicit directions with short symbolic algebraic coordinates

**Theorem.** Whenever the generic sorted-projection separation property holds for \(m\) directions and \(n\)-point multisets in dimension \(k\), the following explicit list also separates them. Put \(N=mk\), take \(B=2nk+1\), and assign its \(N\) flattened coordinates, indexed by \(0\le i<N\), by
\[
z_i=2^{1/B^{N-i}},
\]
using the positive real roots. In particular this gives explicit \(2k\) directions for three-point multisets and, using the upper bound of Lester and Sørensen, explicit \(O(k\log n\log\log n)\) directions in general. Each root order is a positive integer with bit length \(O(N\log B)\). This supplies a list by a single algebraic formula, without a precision or numerical conditioning guarantee. [Lester–Sørensen, Theorem 1.1 and §7](https://arxiv.org/html/2611.06470v4#S7)

For each pattern of matching permutations, write a homogeneous linear system \(A(x)u=0\) in the coordinates of the two ordered point lists, with \(x\) the \(N\) symbolic direction coordinates. To test whether every pair satisfying the pattern is the same multiset, test whether the kernel of \(A(x)\) is contained in one of the finitely many global-matching kernels \(\ker L_\tau\). This is equivalent to containment in their union because a finite-dimensional real vector space cannot be a finite union of proper linear subspaces. Containment for each \(\tau\) is exactly the equality of ranks of \(A(x)\) and its vertical stack with \(L_\tau\). This is the matching-rank test of Lester and Sørensen. All minors of the matrices in these tests have integral coefficients and degree at most \(2nk\), since the matrices have \(2nk\) columns and their entries have degree at most one. [Lester–Sørensen, Lemma 2.7](https://arxiv.org/html/2611.06470v4#S2)

Put \(\theta=2^{1/B^N}\), so \(z_i=\theta^{B^i}\). Substituting \(x_i=T^{B^i}\) takes distinct monomials of coordinate degrees below \(B\) to distinct powers of \(T\) of degree below \(B^N\), by uniqueness of a base-\(B\) expansion. Hence each nonzero minor becomes a nonzero integral polynomial of degree below \(B^N\). The minimal polynomial of \(\theta\) is \(T^{B^N}-2\), irreducible by Eisenstein at \(2\). No nonzero minor becomes zero at this specialization. Identically zero minors remain zero. Every tested rank therefore equals its generic rank, simultaneously over all patterns and all global matchings. If generic directions separate, so do the displayed ones.

## 9. Sparse compression with a constant-factor output allowance

**Theorem.** Fix a list of \(m\) directions that separates all \(n\)-point multisets in \(\mathbb R^k\). The \(M=mn\) sorted scalar outputs have a fixed linear compression to at most \(16nk\) scalars, with at most \(O(M\log(2+M/(nk)))\) nonzero coefficients in total and at most \(O((1+M/(nk))\log(2+M/(nk)))\) in each row. The compressed output is still injective on all multisets and is bi-Lipschitz with respect to the usual optimal Euclidean matching distance. The constants may depend on the chosen linear map and directions. For the polylogarithmic-size direction lists of Lester and Sørensen, the additional arithmetic needed to apply the compression is \(O(mn\log\log(n+3))\). This gives a positive sparse-compression result for their §7 question with a constant-factor increase in the target dimension from Remark 6.3. The bound for exactly \(2nk\) outputs is not asserted. [Lester–Sørensen, Remark 6.3 and §7](https://arxiv.org/html/2611.06470v4#S7)

In fact, fix any finite family of subspaces of \(\mathbb R^M\) of dimensions at most \(d\). There is a linear map to at most \(8d\) dimensions, injective on each subspace, with the sparsity bounds above with \(d\) in place of \(nk\). If \(M\le8d\) use the identity. Otherwise set \(q=8d\). Construct the support of a \(q\times M\) matrix by making \(t\) independently chosen uniform balanced partitions of its columns into \(q\) labeled bins. A column is adjacent to a row if it is in that row's bin in any partition. Each column has at most \(t\) neighbors and each row has at most \(t\lceil M/q\rceil\). An appropriate choice of \(t=O(\log(2+M/q))\) makes every set of at most \(d\) columns have at least as many row neighbors as its size.

For the last assertion, fix \(s\le d\) columns and \(s-1\) rows. In one partition the probability the chosen columns all go to the chosen rows is at most
\[
\left(\frac{(s-1)\lceil M/q\rceil}{M}\right)^s\le (2s/q)^s.
\]
Indeed a balanced partition can be generated by a uniform permutation into fixed bin sizes, and sampling column positions without replacement has probability bounded by the corresponding sampling with replacement. The event is independent across partitions. The probability that any set of size \(s\) has too few neighbors is consequently at most
\[
\binom{M}{s}\binom{q}{s-1}(2s/q)^{ts}
\ \le\ \bigl[64e^2(M/q)4^{-t}\bigr]^s
\]
for \(t\ge2\). To obtain the displayed bound, use \(\binom q{s-1}\le\binom q s\), the usual \(\binom j s\le(ej/s)^s\), and \(s/q\le1/8\). Choose \(t\) giving the bracket at most \(1/4\). Summing over \(s\) gives failure probability below one. A support can also be found by enumerating the balanced partitions and checking the neighbor inequality. This uses only the matching expansion condition. Related compressed-sensing constructions use stronger expansion to control quantitative sparse recovery. [Berinde–Gilbert–Indyk–Karloff–Strauss](https://people.csail.mit.edu/indyk/rip2expand.pdf)

For each subspace \(U\) of dimension \(h\le d\), select \(h\) coordinate functionals restricting to independent functionals on \(U\). The chosen support satisfies Hall's condition on those \(h\) columns and matches them into \(h\) distinct rows. Give each supported matrix entry its own coefficient. The determinant of the restricted map into those \(h\) rows, in any basis of \(U\), is a nonzero polynomial in the coefficients. To see this, specialize the matched entries to one and all other supported entries to zero. The restricted map in the selected rows becomes the independent coordinate projection. Choose generic real coefficients so all the finitely many nonzero determinant polynomials stay nonzero. This proves simultaneous injectivity on the subspaces. For explicit rational subspaces one can enumerate rational coefficients and check the required ranks, with guaranteed termination. There is no polynomial running time claim for that enumeration.

Apply this to the finitely many pieces of the sorted-projection map \(\Phi\). For ordered lists of \(n\) points and a fixed ordering rule in each direction, \(\Phi\) equals a linear map \(P\) on the polyhedral cell where the rule holds. For any two input lists the difference of their sorted outputs lies in \(\operatorname{im}P+\operatorname{im}Q\) for the two corresponding pieces. Each such subspace has dimension at most \(2nk\). The proved sparsity lemma makes the compression injective on each of these difference subspaces at once. A fixed injective linear map on a finite-dimensional subspace has a positive minimum on its unit sphere, and there are finitely many subspaces, so the compression multiplies all sorted-output distances by factors in a common positive interval. The original sorted map is bi-Lipschitz when it is injective, hence so is the composition. Applying the sparse matrix costs a number of scalar arithmetic operations linear in its number of entries. If the measurement count is \(m=O(k\log n\log\log n)\), then \(\log(2+M/(nk))=O(\log\log(n+3))\). [Stability of sorting-based embeddings](https://arxiv.org/abs/2410.05446)
