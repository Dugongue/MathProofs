# Polynomial space in a single toric Betti number

A homogeneous prime toric ideal can encode an arbitrary clique homology computation in **logarithmic codimension**. This holds even when the degree matrix has distinct binary columns and one is given the complete list of monomials of the queried multidegree. A degree with just $m+2$ monomials suffices to encode a graph on $m$ vertices.

We give a written proof. The complexity classification and extremal bounds are independent of the integer programming preprint cited below. Its algorithm enters the complementary result on constructing the complex and computing low syzygies.

## Results

Let $A$ be an integer matrix with $N$ columns $a_j$ and an all-ones row. Put $r=N-\operatorname{rank}A$. For a field $K$, write $S=K[X_1,\ldots,X_N]$ and let $I_A$ be the kernel of the monomial map $X_j\mapsto t^{a_j}$ into a Laurent polynomial ring. Thus $I_A$ is homogeneous and prime, of codimension $r$. We use the $A$-grading and write

$$
\beta_{i,b}=\dim_K\operatorname{Tor}^S_i(S/I_A,K)_b.
$$

The input consists of $A,b,i$ in binary, of total length $L$. The order $i$ is allowed to vary.

1. Over $\mathbb Q$, deciding $\beta_{i,b}>0$ is **PSPACE-complete**. Hardness holds with distinct binary columns, $r\le \lceil\log_2 N\rceil+5$, and a polynomial-size list of all factorizations $u\in\mathbb N^N$ with $Au=b$ supplied as extra information.
2. Over every field, one such Betti number can equal the number of satisfying assignments of a given CNF formula. For $n$ variables and $q$ clauses, $n,q\ge1$, the construction has $r=\lceil\log_2(3n+q)\rceil+5$. Under the exponential time hypothesis, even nonvanishing has no deterministic $2^{o(2^r)}\operatorname{poly}(L)$ algorithm. The deterministic upper bound over $\mathbb Q$ is $2^{O(2^r)}\operatorname{poly}(L)$.
3. For every $r\ge7$, over any field, the largest possible single $\beta_{i,b}$ at codimension $r$ lies between $2^{2^{r-7}}$ and $2^{2^r}$.
4. Using the integer linear programming corollary of [Letwin, Reis and Rothvoss](https://hexagonmath.org/2612.01564v1), one can recover all maximal supports in the fiber in randomized time $2^{O(r)}\operatorname{poly}(L,\log(1/\delta))$. One can compute $\beta_{i,b}$ over $\mathbb Q$ or a fixed prime field in $2^{O(r(i+1))}\operatorname{poly}(L,\log(1/\delta))$ time. Each bound has success probability at least $1-\delta$ for $0<\delta<1/2$. In particular, fixed-order queries have randomized polynomial time in the logarithmic codimension regime.

## 1. What can be recovered from parity classes

Write $F_b=\{u\in\mathbb N^N:Au=b\}$, with $\mathbb N$ including zero. Assume first that $b\ne0$ and $F_b$ is nonempty. The squarefree divisor complex $\Delta_b$ consists of the subsets of supports of members of $F_b$. The familiar formula from [Bruns and Herzog](https://doi.org/10.1016/S0022-4049(97)00051-0) is

$$
\beta_{i,b}=\dim_K\widetilde H_{i-1}(\Delta_b;K).
$$

Indeed, in degree $b$ the Koszul summand indexed by an $i$-set $U$ has the single monomial basis element of degree $b-\sum_{j\in U}a_j$ if that degree occurs, and is zero otherwise. This is exactly the augmented simplicial boundary complex with a shift by one. For an empty fiber all the numbers vanish. For $b=0$ only $\beta_{0,0}=1$ survives.

Solve $Au=b$ over the integers by polynomial-time Hermite normal form. In the solvable case its integer solutions are $u_0+Bz$, where $B$ gives a lattice basis of the integral kernel and $z\in\mathbb Z^r$. Group factorizations by $z\bmod 2$. If $u,v$ lie in the same class, their midpoint is a factorization whose support is the union of their supports. Consequently, if $u$ realizes a globally maximal support, every member of its class has support contained in that of $u$. This is the parity phenomenon behind the exponential projective dimension bound for lattice ideals of [Peeva and Sturmfels](https://doi.org/10.1007/PL00004645).

For each $p\in\{0,1\}^r$, use integer programming on $u=u_0+B(p+2w)\ge0$. Skip empty classes. Starting with no marked indices, try each index once, requiring $u_j\ge1$ on all previously marked indices and on the candidate index. Mark the candidate if feasible. The resulting support is attainable and maximal in its class. In every class containing a globally maximal support it must be that support. Discard duplicates and proper subsets. This recovers all facets with at most $(N+1)2^r$ calls in $r$ variables, each on polynomial-length data. Divide the error budget equally among the calls, using a union bound. Dimension zero needs only a direct check.

Cover $\Delta_b$ by its at most $2^r$ facets. Nonempty intersections of their geometric simplices are simplices, so the nerve has the same homotopy type. It has at most $2^{2^r}$ faces. For order $i$ it suffices to enumerate sets of at most $i+1$ facets, testing whether their supports share an index, and compute ranks of the boundary maps. Exact rational or fixed prime field linear algebra is polynomial in the explicit matrix size. This proves the randomized bound and the extremal upper bound. For the deterministic full bound, use [Lenstra's fixed-dimension algorithm](https://doi.org/10.1287/moor.8.4.538) with $2^{\operatorname{poly}(r)}\operatorname{poly}(L)$ cost per call and enumerate the entire nerve.

## 2. Encoding a graph in a toric fiber

Let $G$ be a graph on $m\ge2$ vertices with at least one edge. Write $J=\operatorname{Ind}(G)$ for the simplicial complex of independent sets. We construct in deterministic polynomial time a matrix and a nonzero degree with

$$
r=\lceil\log_2 m\rceil+5,\qquad
|F_b|=m+2,\qquad
\beta_{i,b}=\dim_K\widetilde H^{m-i-1}(J;K)
\quad(1\le i\le m-1).
$$

The construction first describes the factorizations by affine forms. A second step turns the forms into a binary degree matrix.

### The integer points

Set $d=\lceil\log_2 m\rceil$. Use $d$ variables $x_0,\ldots,x_{d-1}$ and five more $t,y,s_2,s_3,s_4$. All are integral. Require each of the following forms to be nonnegative and include each as a coordinate of the factorization vector.

$$
t,\quad 1-t,\quad y,\quad t-y,\quad
x_j,\quad 1-t-x_j,\quad s_\ell,\quad m^\ell(1-t)-s_\ell.
$$

Call these the basic forms. Let $X=\sum_j2^jx_j$. For $0\le a<2^d$ let $D_a$ sum $x_j$ over zero bits of $a$ and $1-t-x_j$ over one bits. When $t=0$ this is Hamming distance. At $t=1$ the basic constraints force $x=s=0$ and $D_a=0$.

Add the forms $D_a-(1-t)$ for $m\le a<2^d$. For $0\le a<m$ and $2\le\ell\le4$ add both forms

$$
m^\ell D_a\ \pm\big(s_\ell-a^\ell(1-t)\big).
$$

For $t=0$ these constraints allow exactly the labels $a=X$ from $0$ through $m-1$ and set $s_\ell=a^\ell$. The constraints for other labels hold since the distance is at least one. There are two further points at $t=1$, distinguished by $y=0,1$. Call these two points the anchors.

### Exposing pairs

For each edge $uv$ of $G$, expand $(Z-u)^2(Z-v)^2=\sum_{\ell=0}^4 c_\ell Z^\ell$ and add the form

$$
t+c_0(1-t)+c_1 X+\sum_{\ell=2}^4 c_\ell s_\ell.
$$

On the listed points this is nonnegative, vanishing precisely at $u,v$. The form $1-t$ vanishes precisely at the two anchors. Every other form has zeros containing an edge of $H=G\sqcup K_2$, where the extra edge joins the anchors. Indeed $t,y,t-y$ vanish on all original vertices, and all remaining non-edge forms vanish at both anchors. This is the reason for adding the anchors.

### A binary matrix with precisely this fiber

Let the parameter vector be $v=(x,t,y,s)$. The coordinate forms include all $r=d+5$ parameters individually. We will make copies of coordinates, without changing any of their zero sets. First write affine equations on the coordinate values, each a sum with nonnegative integer multiplicities equal to a constant.

For the basic forms, the equations express each complementary form in terms of the individual parameters. Writing $\bar t=1-t,\ \bar y=t-y,\ \bar x_j=1-t-x_j,\ \bar s_\ell=m^\ell(1-t)-s_\ell$, take

$$
t+\bar t=1,\quad y+\bar y+\bar t=1,\quad
x_j+\bar x_j+t=1,\quad
s_\ell+\bar s_\ell+m^\ell t=m^\ell.
$$

The linear parts of the basic forms generate the whole integer lattice $\mathbb Z^r$ by **nonnegative** integer combinations. They include the positive unit vectors, and the displayed equations express the negative of each unit vector as a nonnegative combination. For every other form $f$, choose a nonnegative combination of basic forms canceling its linear part. Impose that $f$ plus this combination equals its constant value. These equations describe exactly the affine image of the parameters over the reals. All coefficients, multiplicities and constants have polynomial magnitude in $m$, since the degree is at most four and the displayed cancellations use only polynomial multiplicities.

Allocate at least three copies of every coordinate and at least its maximum multiplicity in any one equation. Further add copies of basic forms to cancel the linear part of the sum of all allocated coordinates, by the same cancellation rule. The total number of copies remains polynomial. In each equation choose distinct copies for its summands. For every coordinate, select an equation using it and one selected copy there. Include also the rows obtained by replacing that copy, one at a time, by each copy of the same coordinate unused in that row. To ensure an unused copy exists, take the initial allocation strictly larger than the maximum multiplicity. Include the analogous replacements for every selected copy in that row. Subtraction of the rows forces all copies equal, since selected and unselected copies form the two sides of a connected complete bipartite graph.

Finally include the all-ones row with the constant total just arranged. The resulting system is $Au=b$ with $A$ binary. Its real solution set is exactly the affine image of $\mathbb R^r$, of dimension $r$ because the parameters themselves occur. Its integral solutions have integral parameters for the same reason. Imposing nonnegativity therefore gives precisely the $m+2$ listed factorizations. The columns are distinct, since a nonzero kernel vector varies on at least three copied coordinates, ruling out any difference of two standard basis vectors. There are at least $m$ columns. All rows and all factorizations can be written down in polynomial time.

### Identifying the homology

Cover $\Delta_b$ by the simplices on the supports of **all** $m+2$ factorizations. A set of these points is a face of the nerve if some coordinate is positive at every point in the set. By the zero sets above, this is equivalent to the complement containing an edge of $H$. Thus the nerve is the combinatorial Alexander dual of $\operatorname{Ind}(H)=J*S^0$, the suspension of $J$. By [combinatorial Alexander duality](https://arxiv.org/abs/0710.1172) on $m+2$ points, the homology in degree $i-1$ of the nerve is the reduced cohomology in degree $m-i$ of that suspension. This proves the formula.

## 3. Polynomial-space completeness

By [Rudolph's theorem on exact clique homology](https://doi.org/10.4230/LIPIcs.MFCS.2026.98), deciding nonzero clique homology is PSPACE-complete. Ranks of the integer boundary matrices agree over $\mathbb Q$ and $\mathbb C$. Apply Section 2 to the complement graph and query $i=m-k-1$ for homology in degree $k$. Degree zero, $k\ge m-1$, and complete input graphs are elementary cases that can be mapped directly to fixed yes or no instances. This gives hardness by polynomial-time many-one reduction. All the supplied factorizations are explicit, and even the numerical data can be given in unary.

Here is a polynomial-space upper bound for the general problem. Deal first with zero degree, empty fibers, order zero and orders above $N$. Because $A$ has an all-ones row, each factorization coordinate is bounded by the corresponding component of $b$. Testing a face of $\Delta_b$ by exhaustive enumeration thus uses polynomial space. In degree $i-1$ form the augmented combinatorial Laplacian

$$
D=\partial_i\partial_i^{\mathsf T}+\partial_{i-1}^{\mathsf T}\partial_{i-1}.
$$

Index it by all $M=2^N$ subsets, padding by an identity block on indices other than the $i$-element faces. Entries are computable in polynomial space. Its kernel over the reals has dimension $\beta_{i,b}$ by orthogonality of boundaries and harmonic representatives. It suffices to test $\det D=0$.

For detail, the determinant has $O(M\log(2M))$ bits by Hadamard's inequality, since entries have magnitude at most $2M$. Test it modulo every prime $M<p\le M^4$, handling bounded small $M$ directly. By the prime number theorem the product of these primes exceeds the absolute determinant bound for all sufficiently large $M$. Primality can be checked by trial division in polynomial space. Modulo each prime write $\det(I-zD)=\sum_{j=0}^M h_j z^j$. Newton's identities give

$$
h_0=1,\qquad h_j=-j^{-1}\sum_{a=1}^j \operatorname{tr}(D^a)h_{j-a}.
$$

Thus the coefficient vector is $(I+T+\cdots+T^M)e_0$ for the strictly lower triangular matrix of this recurrence. Each entry of a power of $T$ can be computed by splitting the exponent in half and summing over intermediate indices, with recursion depth $O(\log M)$. Entries of $T$ use traces computed by the same procedure on $D$. Only polynomial space is required, and $h_M=(-1)^M\det D$. This proves membership without a spectral gap assumption.

## 4. Counting assignments over every field

For a CNF formula with $n$ variables and $q$ clauses construct $n$ disjoint triangles with vertices $T_j,F_j,U_j$. Add $q$ independent clause vertices, joining each to the truth choices satisfying that clause. The graph has $m=3n+q$ vertices. The triangles are related to the encoding of Boolean choices in [Crichigno and Kohler](https://doi.org/10.1038/s41467-024-54118-z). We give the chain calculation for this construction.

Let $J$ be its independence complex, $P$ the subcomplex on the triangles, and $C$ the union of closed stars of the clause vertices. Any nonempty collection of these stars intersects in the star of the corresponding clause set, since all clauses are mutually nonadjacent. Thus $C$ is contractible by the nerve lemma. Also $J=P\cup C$. It follows that reduced homology of $J$ equals the homology of the relative chains of $(P,P\cap C)$. Here $P\cap C$ is the union over clauses of the subcomplexes avoiding every choice satisfying that clause.

Use augmented chains shifted so that the empty face has degree zero and a vertex has degree one. The chains of $P$ are the tensor product of the $n$ factors with basis $\varnothing,U_j,T_j,F_j$, each vertex mapping to $\varnothing$. Change basis to

$$
\varnothing,\quad U_j,\quad T_j-U_j,\quad F_j-U_j.
$$

Every clause subcomplex is spanned by the tensor basis elements omitting the corresponding satisfying differences, since $U_j$ is always allowed. Thus the relative quotient retains precisely the tensors whose selected differences hit every clause. Fix the positions and signs of these differences. The differential preserves that choice. Every remaining position contributes the contractible factor $U_j\mapsto\varnothing$, so homology survives exactly for complete satisfying assignments, each contributing one class in shifted degree $n$. This argument works over every field.

Section 2 now gives

$$
\boxed{\beta_{m-n,b}=\#\{\text{satisfying assignments}\}.}
$$

For sparse 3-SAT, $2^r=O(n)$. A deterministic $2^{o(2^r)}\operatorname{poly}(L)$ nonvanishing algorithm would contradict the exponential time hypothesis by the [sparsification lemma](https://doi.org/10.1006/jcss.2001.1774). The analogous randomized conclusion requires the corresponding randomized hypothesis.

Finally choose $n=2^{r-7}$ and $q=n$ tautological clauses, one per variable. Then $m=4n$, the codimension is exactly $r$, and the displayed Betti number is $2^n$. This realizes the claimed double-exponential growth in a single multidegree.
