# A bounded sublist for all future tensor translations

## 1. A uniform Helly theorem

Fix an algebraically closed field $K$ and an integer $k\ge0$. Write $\underline R$ for geometric tensor border rank relative to the displayed ordered factors. All vector spaces are finite dimensional. There is a number $B(k,K)$ independent of **both the order and the dimensions** with the following property. Every family $\mathcal T$ of tensors in one format has a subfamily of at most $B(k,K)$ members such that, for every tensor $Z$ in that format,
$$
 \big(\forall T\in\mathcal T,\ \underline R(T-Z)\le k\big)
 \quad\Longleftrightarrow\quad
 \big(\forall T\in\mathcal T_0,\ \underline R(T-Z)\le k\big). \tag{1}
$$
The same bound works for the length of a sequence in which each new constraint strictly shrinks the common feasible set. Hence it applies to finite weighted lists, preserving for each $Z$ the cheapest violation. A single subfamily of size at most $\sum_{j=0}^k B(j,K)$ also preserves the **truncated maximum** $\min(k+1,\max_T\underline R(T-Z))$ simultaneously for every $Z$, by taking a union over the thresholds $0,\ldots,k$. Set the empty maximum to zero.

Among other consequences, if every subfamily of size at most $B(k,K)$ has a common centre in a prescribed arbitrary set of centres, all constraints do. The same holds if an extra condition on the centre is imposed only after the subfamily has been chosen. Existence of a centre and the entire set of centres have the same upper bound on the number of necessary tests.

The proof uses the bounded-contraction theorem of [Draisma and Kuttler, Theorem 2.1](https://arxiv.org/pdf/1103.5336#page=5). We need to compress many tensors by **one common map**. Contracting each witness separately would lose the crossed tests of [the compression argument](Compression.md).

## 2. Grouping a common fraction of the tests

Let $p\ge2$ be a contraction bound from that theorem. It may be enlarged by retaining extra factors. For $k=0$ one can also take $p=2$ directly. Pad small orders by factors of dimension one. Whenever a tensor has border rank greater than $k$, some set of $p$ factors retains that inequality after contracting the others against a product of covectors.

On any format a tensor of border rank greater than $k$ can be sent to a tensor of the same order with local dimensions $k+1$ retaining this violation. If a one-mode flattening has rank greater than $k$, choose $k+1$ independent columns indexed by product basis indices. Keep all their required local indices on the other modes, at most $k+1$ per mode, and choose $k+1$ rows giving a nonzero minor. Otherwise every local support has dimension at most $k$ and can be embedded with a left inverse on that support. Neither projection nor inclusion on supports can increase border rank. In the first case unused coordinates are padded by zero. This is the usual support reduction.

Consider a finite triangular list with successful pairs $(T_i,Z_i)$ meaning $\underline R(T_i-Z_i)>k$ and unsuccessful pairs $(T_i,Z_j)$ for $i<j$. Choose a witnessing set of $p$ retained factors per success. Colour all original factors independently with $p$ colours. Each witnessing set is rainbow with probability $\alpha=p!/p^p$. Fix a colouring retaining at least that fraction of the list. Group the original factors by colour. On every difference, grouping preserves rank-one tensors or sends them into the rank-one cone, so every nonviolation remains a nonviolation. Each retained witness still violates, since the contraction leaving its one chosen site per colour can now be implemented by a map on each group.

For each such witness some product of maps on the groups to $K^{k+1}$ retains the violation by the support reduction. This is a nonempty open condition on the product of the matrix spaces. Take a single point in the intersection of these finitely many opens by irreducibility. This same product map, applied to both sides of every pair, leaves a triangular list of at least fraction $\alpha$ in the fixed tensor space $V=(K^{k+1})^{\otimes p}$.

Choose equations of degree at most $d$ defining the closed border-rank locus in $V$. A generic linear combination $f$ of them is nonzero on all the retained successful differences and zero on all the crossed differences. The matrix
$$
 (f(T'_i-Z'_j))_{ij}
$$
has full rank by triangularity. By expanding in monomials of the first argument its rank is at most $\binom{\dim V+d}{d}$. Thus an admissible bound is
$$
 B(k,K)=\left\lfloor\frac{p^p}{p!}\binom{(k+1)^p+d}{d}\right\rfloor .
$$
Apply the greedy argument of [Compression, §2](Compression.md). This proves (1). By using the theorem over the algebraic closure of the prime field and transfer of each fixed-format first-order assertion, the constant can be chosen by characteristic. For this transfer, the closure of the parametrized sum of $k$ pure tensors commutes with algebraically closed scalar extension, by flat base change of the kernel of the coordinate map. We have not computed $p$ in general or established a bound uniform across characteristics.

**Scope of the method.** The same counting proof works for any family of closed tensor conditions stable under grouping and local linear maps, provided violations admit tests by product contractions on a bounded number of retained factors followed by maps to bounded dimensions. The proof needs both stability hypotheses. A degree bound without the common reduction would give a binomial coefficient growing with the ambient dimension.

## 3. Actual reduction of a centre problem

For a nonempty retained list choose $T_1$ as origin and put $D_i=T_i-T_1$. If any one-mode rank of any $D_i$ exceeds $2k$, there is no common centre, by the subadditivity of matrix rank applied to the two bounded differences. Otherwise in each mode span the supports of all $D_i$. These subspaces have dimension at most $2k(B-1)$. Project onto them in each mode. All differences are fixed, so any centre relative to $T_1$ projects to a feasible one in the small spaces. Inclusion gives the converse. This last projection is for **unconstrained** centres. A prescribed set of centres may be lost unless preserved by projection. A zero subspace just leaves the zero difference tensor as a candidate.

Here is an effective variant at fixed order $m$ and threshold $k$, avoiding a search for a contraction bound. Take $V=(K^{k+1})^{\otimes m}$ directly in §2, omitting the colour factor. Equations in that single format can be computed by eliminating the parametrization at a fixed effective characteristic. The greedy test on an incoming translated ball asks if any centre satisfying the retained list violates the incoming constraint. If the old list is empty, the test is simply whether the whole ambient space is of border rank at most $k$, testable in local dimensions truncated to $k+1$ by the support reduction. If the old system is infeasible, stop. For a feasible old list any incoming difference from the old origin with a one-mode rank above $2k$ makes the new system infeasible. In the remaining case span the local supports of all differences as before, now including the incoming one.

To retain a **violating** centre for a redundancy test, one needs a little extra space. Write $U_i$ for the resulting local spans. For a hypothetical violation choose maps $L_i$ to $K^{k+1}$ detecting it. Keep $U_i$ and at most $k+1$ more directions so as to preserve $L_i$: take a projection fixing $U_i$ with kernel in $\ker L_i$ by completing $U_i$ to a complement of a subspace of $\ker L_i$. Project the centre. All old constraints hold and the violation remains. An automorphism fixing $U_i$ pointwise moves the enlarged space into any prechosen extension of $U_i$ of that size, truncated to the ambient dimension. This proves that the redundancy test is equivalent to one in the prechosen bounded format. All retained-list feasibility tests and the final centre test now use ordinary linear algebra and fixed-size quantifier elimination. Over rational input with geometric tests in characteristic zero this gives polynomial bit time for fixed $m,k$ on explicitly listed tensors: retain original items, select bases by minors of bounded size (or ordinary rational elimination), and evaluate fixed Boolean polynomial tests. It does not require rationality of the centre. No analogous running time is claimed here for unbounded order.

## 4. Two sharp comparisons

**Matrices.** For $1\le r\le\min(m,n)$ the exact triangular and induced bounds for $\operatorname{rank}(A-B)\ge r$ on $m$-by-$n$ matrices are both $\binom{2r}{r}$. Indeed choose common left and right maps reducing the diagonal witnesses to invertible $r$-by-$r$ matrices by the same open-intersection argument. The translated determinant expands into minors in the first argument paired with complementary minors of the second, giving rank at most $\sum_j\binom rj^2$. Conversely take the coordinate $r$-planes in $K^{2r}$ paired with their complementary planes. A first plane meets a second trivially exactly on the diagonal. Choose a common complementary vertical $r$-plane transverse to every one of these finitely many planes by the nonempty open intersection argument on the Grassmannian. In graph coordinates disjointness is precisely invertibility of the difference. Pad to the required format. This is the familiar exterior algebra mechanism of the skew two-families theorem.

More generally the test $\operatorname{rank}(A-B)\in J$ has bounded representatives exactly for an upward-closed subset of the feasible ranks. If $j\in J$ and $j+1\notin J$, take $A_t$ equal to an identity block of size $j$ plus a separate scalar entry $t$, and $B_u$ with only the latter entry $u$. The test is equality of the two parameters. Thus even within matrix geometry a change in the accepted ranks can completely reverse compressibility.

**Ordinary tensor rank.** Already for $k=2$ the assertion (1) with ordinary tensor rank fails over every algebraically closed field. Use the line with third-mode slices
$$
 I_2,\qquad \begin{pmatrix}0&1\\0&t\end{pmatrix}.
$$
At $t\ne0$ simultaneous basis changes diagonalize the second slice while fixing the first, so the tensor has rank two. At zero the slice span contains just one rank-one line by taking determinants. It cannot have a rank-two decomposition since two products would have to span that space. Splitting the slices gives rank at most three, hence rank three. Its border rank is two by the pencil. Writing $t=u-v$ realizes equality of two field parameters as the **violation** of an ordinary rank bound. Consequently arbitrarily long lists force every member and even a constructible code requires at least one scalar per member by Theorem A. This is a direct obstruction to transferring the border-rank compression argument to exact rank. The same phenomenon occurs at every threshold $k\ge2$ by adding $k-2$ disjoint one-dimensional summands. Indeed a new isolated third slice on its own row and column costs one rank: take a rank decomposition, choose a summand with nonzero new third coordinate, and quotient the third space by its third vector. The old third coordinates still span isomorphically in that quotient. Projecting the first two modes to their old coordinates recovers the old tensor while killing the chosen summand. Addition gives the reverse inequality.
