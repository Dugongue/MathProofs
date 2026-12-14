# Exact semidefinite feasibility is equivalent to a fixed graph threshold

## 1. The result

Let **SDFP** ask whether $A_0+\sum_i x_i A_i\succeq0$ for real $x$ and explicit rational symmetric matrices encoded in binary. Blocks and affine equalities are allowed by direct sum and scalar inequalities in both directions. This is [ProofAtlas #183](https://www.proofatlas.ai/open-problems/#problem-polynomial-time-decidability-of-semidefinite-programming-feasibility) in the December 13 edition.

**Graph threshold theorem.** For each fixed rational $r>2$ the following decision problems are polynomial-time many-one equivalent in the Turing model.

1. SDFP.
2. Given a graph, do there exist Euclidean unit vectors having inner product exactly $-1/(r-1)$ on every edge?
3. The same problem with inner products at most $-1/(r-1)$.
4. Given a graph $H$, is $\vartheta(H)\le r$, with $\vartheta$ the Lovász theta number?

In 2 and 3 one can guarantee bounded maximum degree depending only on $r$. In 4 one can guarantee bounded degree of the complement. In the reductions from 1 the graph carrying the edge constraints has vector chromatic number **at least** $r$. Thus testing equality to $r$ suffices on these inputs. At $r=3$ there is no varying numerical input in the target. At $r=2$ the edge constraint is antipodality and feasibility is bipartiteness.

The dimension of a representation need never exceed the vertex count by the Gram matrix criterion. For the vector coloring definitions and the equivalence between strict vector chromatic number and theta of the complement, see [Godsil, Roberson, Rooney, Šámal and Varvitsiotis](https://arxiv.org/pdf/1610.10002#page=2). For a threshold larger than the optimum in the strict version one can interpolate the Gram matrix towards the identity to achieve the required edge value. This proves the reductions to SDFP, handling edgeless graphs directly.

Sections 2–4 give the other direction. Section 5 exhibits doubly exponentially small separation even for constraint graphs of bounded pathwidth. Section 6 reduces sums of square roots to the same bounded-pathwidth case. The [companion theorem](Oracles.md) allows a sequence of adaptive exact optimizations as input. None of these reductions decides whether SDFP is in P.

## 2. Compactification with no assumed radius

Compactness of the graph problem could lose very large feasible points. Introduce a square real matrix $Y$ and form the integer polynomial $H$ given by the sum of squares of the entries of $A_0+\sum x_iA_i-YY^t$, clearing denominators before squaring. Write $u$ for all $n\ge1$ variables, adding a dummy if needed. Let $L\ge2$ bound the sum of absolute coefficients of each first derivative separately. All these data have polynomial encoding length.

If $H$ has a real zero it has one with every coordinate of magnitude at most $2^B$, where a usable integer $B$ in binary is
$$
 D=5^n,\qquad b=4n+1,\qquad B=D(3n+(b+2)\operatorname{bits}(6L)+1).
$$
Here bits denotes binary length. Fix any zero $u_*$ and minimize $H+t\sum_i u_i^6$ for $t>0$. The minimizers have sixth-power sum bounded by that of $u_*$ and their $H$ values tend to zero. Choose a common converging subsequence as $t$ decreases to zero. At a minimizer the substitutions
$$
 u_i^5\longmapsto-\partial_iH/(6t)
$$
are valid. For each fixed $j$ multiply each monomial with individual exponents below five by $u_j$ and reduce until all monomials are back in this list. Total degree decreases, with at most $b$ substitutions along any branch. The resulting rows form a $D$-square matrix $R_j(t)$ having eigenvalue $u_j$ by evaluation on the original monomial column, which includes one.

Each entry of $(6t)^b(\lambda I-R_j(t))$ is integral polynomial with coefficient absolute sum at most $C=(6L)^{b+2}$, by multiplying the derivative coefficient bounds along substitutions and allowing all unused denominator factors. Its determinant has coefficient absolute sum at most $D! C^D$ and is nonzero by its highest $\lambda$ term. Divide by the largest common power of $t$ then set $t=0$. The resulting nonzero integer polynomial vanishes at the subsequential limit of coordinate $j$. Its roots have magnitude at most $1+D! C^D\le 2^B$ by the elementary root bound. No determinant of this size is computed.

Take $h=\operatorname{bits}(B)$ and use
$$
 s_0=1/2,\qquad
 \begin{pmatrix}s_{i+1}&s_i\\s_i&1\end{pmatrix}\succeq0\quad(0\le i<h).
$$
Require $s_i$ and $v_j$ in $[-1,1]$ and impose $s_h A_0+\sum_j v_j A_j\succeq0$. Necessarily $s_h>0$, giving the original solution by division. Conversely take equality throughout the squarings and $v_j=s_h x_j$ for a bounded zero above. All lengths are polynomial. This construction preserves infeasibility even at distance zero from the cone.

## 3. From bounded systems to a fixed alphabet of inner products

Consider scalar variables and PSD matrix blocks with entries in $[-1,1]$, linked by rational affine equations. Section 2 has this form after dividing each pencil by a positive integer bounding its absolute entries on the box, and naming the matrix entries separately.

Represent each scalar by an inner product of a designated pair of unit vectors. Any scalar in the box can be represented. For a PSD block $X$ with diagonal at most one take $X_{ij}=\langle v_i,v_j\rangle$ and take unit vectors
$$
 u_i^\pm=v_i\ \pm\ \sqrt{1-\|v_i\|^2}\,e_i
$$
using fresh orthonormal directions perpendicular to the old space. Conversely averages of arbitrary pairs of unit vectors have norm at most one. Consequently realize the block by naming the relevant pairwise inner products of the $u$ vectors and requiring
$$
 4X_{ij}=\sum_{\sigma,\tau\in\{+,-\}}\langle u_i^\sigma,u_j^\tau\rangle .
$$
This imposes exactly the block condition. Keep these vectors as one group for that block. Each separate scalar pair is its own group.

Reduce all arithmetic to zero tests on sums of at most four inner products. A scalar zero or one can be fixed directly by an orthogonal pair or two equal vectors. Impose negation by a two-term zero sum. Addition and halving then use three terms, allowing repetitions. For a rational affine equation clear denominators, include the constant as a multiple of one, and divide every coefficient by the same $2^b$ at least the sum of absolute integer coefficients. Repeated halving of each signed input, followed by addition of terms in its binary expansion, implements the equation. All partial sums have magnitude at most one. All auxiliary scalars have polynomial count.

To test $x_1+x_2+x_3+x_4=0$, first represent each term by a **fresh** pair $(a_i,b_i)$, pinning any empty slots to zero. Make different pairs mutually orthogonal across slots. Introduce two unit vectors $a,b$ with prescribed products $\langle a,a_i\rangle=\langle b,b_i\rangle=1/2$ for all $i$. The squared projection on the four orthonormal vectors exhausts the norm, so $a=\sum a_i/2$ and likewise $b=\sum b_i/2$. Impose $a\perp b$. This gives precisely the desired equation.

To copy an inner product $x$ from an original pair use a new intermediate scalar $z$ and the equations $x+z=0$ and $z+x_{\rm fresh}=0$. In each of these **two** tests use the actual designated pairs in question directly with two extra zero pairs. The two nonzero slots come from different groups. Thus the equality tests do not recurse. In the forward construction all independent groups, including the intermediate and fresh pairs, can live on mutually orthogonal subspaces. The extra vectors of an averaging test are supplied only after the groups have been chosen. In reverse the forced sums prove every equality. This works for several correlations sharing a vector in a block, also when the two vectors in a self pair coincide.

We have obtained a partial unit Gram specification with off-diagonal prescriptions in $\{0,1/2,1\}$. Replace a heavily used vector by one per use and impose inner product one between successive copies along a path. This preserves the test and gives degree at most three. Separate copies for all pins also avoid duplicate prescriptions on a pair.

## 4. A single edge relation suffices

Write $r=p/q$ with $p>2q>0$ integers. Put $N=2p^2$ and $k=2pq$. The graph $KG(N,k)$ on $k$-subsets has disjointness edges. It has vector chromatic number $N/k$ and its optimal vector coloring is unique up to its Gram matrix by [Godsil et al., Theorem 4.7](https://arxiv.org/pdf/1512.04972#page=20). The unit vectors are normalized centred incidence vectors. Their inner product at intersection size $j$ is
$$
 \frac{Nj-k^2}{k(N-k)} .
$$
It equals zero at $j=2q^2$ and $1/2$ at $j=pq+q^2$. Both sizes occur. The optimal representation is strict on all disjoint pairs. For $r=3$ one may use the smaller $KG(9,3)$, with terminal intersection sizes one and two.

For each required zero or half product attach a fresh such graph by identifying the two designated terminals. Any feasible vector $r$-coloring, strict or otherwise, restricts to the unique optimal Gram matrix. Conversely any pair meeting the prescribed product extends. Use the isometry of the two terminal spans and add independent perpendicular dimensions for the rest of that copy. This is consistent across gadgets since there are no other constraints on their internal vertices.

For product one, duplicate a vertex of the Kneser graph with exactly its neighbors. Deleting either twin leaves the original graph. The two terminal vectors have the same products with the common remaining vertices, which span each of them by the zero sum of the centred incidence vectors. Hence they coincide. Conversely duplicate the vector. Adding one disjoint Kneser graph pins the optimum from below even with no constraints. All gadgets have fixed size and degree for fixed $r$, proving the theorem.

## 5. A family arbitrarily close to the threshold

For length $m\ge1$ use the squaring chain in §2 with $h=m$, together with $s_m=0$. This is impossible. Apply §§3–4, realizing the final zero as a direct zero pin on the scalar pair for $s_m$. Write $G_m$ for the graph, $v$ for its order. Each local equation uses constant-size gadgets, with only consecutive stages sharing scalars. Thus $v=O_r(m)$, with degree and pathwidth bounded in terms of $r$ alone. Bags collecting the vertices of each stage including its two scalar interfaces, with equality paths ordered by stage, give such a path decomposition.

Let $\eta=2^{-2^m}$. All constraints except the final zero pin can be satisfied with the last product equal to $\eta$. To attach that final Kneser gadget, use the first unit terminal $a$ and in place of the actual second terminal $b$ use the normalization of $b-\eta a$. This changes the terminal by at most $2\eta$. Extend exactly, then restore $b$. Every edge product now differs from $c=-1/(r-1)$ by at most $2\eta$. This works also after splitting high-degree vectors by equality paths.

Write $X$ for this Gram matrix, and $E$ for the symmetric matrix supported on edges correcting their values to $c$. It has operator norm at most $2v\eta$. Then
$$
 (X+E+2v\eta I)/(1+2v\eta)
$$
is a unit Gram matrix with edge value $c/(1+2v\eta)$. It follows, with $\chi_v$ denoting the non-strict vector chromatic number, that
$$
 r<\chi_v(G_m)\le\vartheta(\overline{G_m})\le r+2(r-1)v\,2^{-2^m}.
$$
Strictness on the left follows from compactness and infeasibility. Thus a generic additive error guarantee of $2^{-\operatorname{poly}(v)}$ does not by itself resolve the comparison. This gives no lower bound for algorithms using exact structure.

## 6. Square roots at bounded pathwidth

For nonnegative integers $a_i$ and $b$ consider $\sum_{i=1}^n\sqrt{a_i}\ge b$. Take $L$ the least power of two at least $1,b$ and all $a_i$. Impose
$$
 \begin{pmatrix}a_i/L^2 & z_i \\ z_i&1\end{pmatrix}\succeq0 .
$$
Thus $z_i\le\sqrt{a_i}/L$ with equality available. For the least power of two $M\ge n$ use repeated halving to form $z_i/M$ and accumulate the partial sums of $z_i/M$ and require the last to exceed or equal $b/(ML)$ by subtracting that constant and enforcing a nonnegative one-by-one block. Witnesses using all upper endpoints fit the box, including the last difference on YES inputs. Any witness implies the desired inequality.

Generate dyadic constants in $[0,1)$ by $t\gets(t+b_j)/2$ starting at zero for fractional digits in reverse order. Implement each step by $2t_{\rm new}-t_{\rm old}-b_j=0$. Exact one is supplied directly. Process summands in order with the running sum, the current local input and a bounded number of temporary scalars. Each step uses constant-size constraints. Fresh copies of retained scalars with adjacent equality tests give bounded pathwidth as in §5. Thus even this subclass admits a reduction from square-root-sum comparison.

The [finite checks](Check.py) test Gram arithmetic, terminal angles and the near-threshold estimates. They cannot certify the complexity of the unrestricted problem.
