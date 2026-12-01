# Tropical fewnomial testing by dual convexity and tree packing

Let $s(k,n)$ be the smallest size of a set $S\subseteq\mathbb Q^n$ such that every nonzero tropical polynomial with at most $k$ monomials has a nonroot in $S$. Write the polynomial in the max convention as the maximum of affine functions with rational intercepts and distinct nonnegative integer slopes. A root is a point with at least two maximizing terms. Negating evaluation points and intercepts converts to the min convention. Grigoriev and Podolskii determined $s(k,2)=2k-1$, gave general bounds, and left the exact size for $n>2$ open. [Original paper, §1.2 and Theorems 10–12](https://logic.pdmi.ras.ru/~grigorev/pub/tropical_combinatorial.pdf).

## Theorem 1. The exact three-term testing size

For every $n\ge 1$, $s(3,n)=2n+1$. The cross-polytope vertices and their center, $0,\pm e_1,\ldots,\pm e_n$, attain this bound.

**Upper bound.** If $0$ is a root, subtract the common maximum there and label two active terms $f,g$. Their values on an axis at $e_i,-e_i$ are $a,b$ and $-a,-b$, respectively. Suppose $a\ne b$. At both opposite points exactly one of $f,g$ is larger, so if both points are roots a third term must exist and match the larger one at each. An affine third term $h$ with $h(0)\le0$ would satisfy

$$
2h(0)=h(e_i)+h(-e_i)=\max(a,b)+\max(-a,-b)=|a-b|>0 .
$$

Thus simultaneous roots on all axes force identical slopes for $f,g$, contrary to distinct support.

**Lower bound.** Let $S=\{x_1,\ldots,x_s\}\subseteq\mathbb Q^n$ with $s\le2n$. If $S$ lies in a proper affine subspace, a rational affine form with nonzero slope vanishes on it. The maximum of that form and zero gives a two-term witness after clearing denominators and adding a common linear form.

Otherwise the matrix $X$ with rows $(1,x_i^{\mathsf T})$ has rank $n+1$. Choose a rational matrix $A$ whose rows form a basis of $\ker X^{\mathsf T}$. Its columns $u_i$ lie in dimension $c=s-n-1$, and $\ker A=\operatorname{im}X$. Append one extra zero column with its own label. We have $s+1\ge 2(c+1)+1$. By affine [Tverberg's theorem](https://doi.org/10.1112/jlms/s1-41.1.123), there are three disjoint nonempty labelled blocks whose convex hulls meet. This statement also holds directly in dimension zero by choosing three labels.

Choose barycentric coefficients for a common point. Discard the zero weights. The system consisting of the common-point equations and the three block-sum equations is rational. Its real solution has strictly positive weights on the selected supports, so the density of rational points in a nonempty rational affine space gives strictly positive rational weights on the same supports. Drop the added zero column. Let $w_j\in\mathbb Q^s$ be the weight vector supported on the real labels in block $j$, for $1\le j\le3$. The three vectors have disjoint supports, at least two are nonzero, and $Aw_1=Aw_2=Aw_3$. Thus

$$
v_j=(w_1+w_2+w_3)/3-w_j\in\ker A=\operatorname{im}X .
$$

Use $v_1,v_2,v_3$ as the evaluation vectors of rational affine forms. In each coordinate, at most one $w_j$ is positive, so the maximum of the three values is repeated. The difference between two $v_j$'s has opposite signs on their supports if both supports are nonempty. If one support is empty, the difference is nonzero on the other support and zero on the third, nonempty support. In either case the difference is nonconstant, so the slopes of all three forms are distinct. Scaling all forms by a common positive denominator and adding a common integer linear form makes their slopes nonnegative integers and preserves ties. This polynomial vanishes tropically on $S$.

The construction transfers a linear-witness method to an order-sensitive setting. Nonnegative vectors with disjoint supports and a common image under the affine-dependence map produce three affine evaluations with a repeated maximum. See also the related use of Gale transforms and Tverberg partitions in [Fan Distributions via Tverberg Partitions and Gale Duality](https://arxiv.org/abs/2410.18331).

## Theorem 2. An explicit upper bound at arbitrary sparsity

For $n\ge1$, $k\ge2$, there is an integer universal testing set of $(n+1)(k-1)$ points on the moment curve. It has the stronger property that any family of at most $k$ distinct real affine forms has a test point where all the form values are pairwise distinct.

Set $D=n+1$, $s=D(k-1)$, and use points $x(t_j)=(t_j,t_j^2,\ldots,t_j^n)$. Suppose at every test point some pair of distinct forms have equal value. Label the forms and choose a pair for each point. These choices give $s$ labelled edges of a loopless multigraph on $q\le k$ vertices. When $q=1$ a pair choice is impossible. Choose a minimal subset $W$ of at least two vertices with at least $D(|W|-1)$ internal edges. The full set qualifies. In any partition of $W$ into $p\ge2$ nonempty parts, at most $D(|W|-p)$ edges stay inside the parts, by minimality. At least $D(p-1)$ cross. By [Nash–Williams–Tutte tree packing](https://doi.org/10.1112/jlms/s1-36.1.445), the induced multigraph has $D$ edge-disjoint spanning trees.

Fix such a choice of $W$ and its trees for each pair assignment. The tree edges give exactly $m=D(|W|-1)$ linear constraints on the coefficient vectors of the forms at vertices of $W$, after subtracting the coefficient vector of one vertex from all the others. The corresponding square minor is a polynomial $P$ in the $t_j$'s with integer coefficients. It is nonzero. To see this, temporarily set all parameters on tree $r$ equal to $r$, for $r=0,\ldots,n$. Equality along the paths in that tree forces all forms in $W$ to have the same evaluation at $x(r)$. These $D$ evaluations determine the coefficients by the Vandermonde determinant, so the pinned homogeneous system has only the zero solution.

Each $t_j$ occurs in at most one matrix row. Thus $P$ has degree at most $n$ in each $t_j$, total degree at most $ns$, and coefficients of absolute value at most $m!\le s!$, since each matrix entry is zero or a signed monomial. Put $B=s!+2$ and choose $t_j=B^{(n+1)^{j-1}}$. Distinct monomials of $P$ give distinct powers of $B$ by base-$(n+1)$ encoding. For leading exponent $d$, the lower terms have total size at most $s!(B^d-1)/(B-1)<B^d$, so the leading term dominates. Thus the same explicit parameters work for every assignment. The constraints would force all pinned coefficient vectors in $W$ to vanish, contradicting distinctness.

The explicit choice can have large bit length. Smaller choices exist with high probability. Take independent uniform $t_j$ from $\{1,\ldots,L\}$, with $L=4(ns\,k^{2s}+\binom{s}{2}+1)$. There are at most $k^{2s}$ pair assignments and each selected nonzero minor has degree at most $ns$. The polynomial zero bound and a union bound over those minors and collisions show that the chosen points have the same property with probability greater than $3/4$. Their coordinates have $O(n\log L)$ bits. The probability guarantee uses the sampling distribution and gives no efficient deterministic certification of an individual sampled family.

The published general upper bound in Theorem 12 was $k(n+1)+1$. This argument improves that bound by $n+2$ and gives the explicit and randomized choices above. The bound is for the stronger all-pairs condition. The exact tropical testing size at general $k>3,\ n>2$ remains open here.

## Theorem 3. An improved general lower bound

For $k\ge2$ and $n\ge1$,

$$
s(k,n)\ \ge\ 2n\lfloor k/3\rfloor+n\,\mathbf 1_{\{k\bmod 3=2\}}+1 .
$$

In particular for fixed $n\ge4$ this improves the leading constant in the published lower bound as $k$ grows, from $(n+1)/2$ to $2n/3$.

Take any set of at most $2n\lfloor k/3\rfloor+n\,\mathbf 1_{\{k\bmod 3=2\}}$ rational test points. Choose a rational linear functional $\lambda$ taking distinct values on them, and split the sorted points into successive nonempty blocks. Use blocks of size at most $2n$ for each budget of three terms, and one block of size at most $n$ for the remaining budget of two terms, if available. Each block has a local witness from Theorem 1 or, for the two-term block, from containment in an affine hyperplane.

For blocks numbered $1,\ldots,g$, choose a rational separator $b_j$ strictly between the last $\lambda$-value of block $j$ and the first of block $j+1$. Define $h_1(t)=0$ and $h_{j+1}(t)=h_j(t)+t-b_j$. For any point of block $j$, $h_j(\lambda(x))$ strictly exceeds every other $h_i(\lambda(x))$ because the successive differences are positive before that block and negative after it. Add $M h_j(\lambda(x))$ to each form of the local witness for block $j$. For sufficiently large rational $M>0$, the strict finite collection of background gaps dominates all original value differences at test points. The combined maximum therefore agrees with the corresponding shifted local witness on each block and is repeated there. Within a block the slopes remain distinct. For each pair of forms from different blocks the slopes can coincide for at most one $M$, since the slopes of the two backgrounds differ by a nonzero integer multiple of $\lambda$. Avoid those finitely many values and perform the common positive rescaling and slope translation used in Theorem 1. The combined polynomial uses at most $k$ terms. For the empty set any nonzero tropical polynomial suffices.

## Verification

The proofs above use the stated classical convexity and graph-packing theorems. The supporting Lean lemma in Core.lean checks the opposing-axis inference in Theorem 1.
