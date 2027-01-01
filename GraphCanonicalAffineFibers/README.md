# Canonical forms from sparse changes in binary affine fibers

Informal mathematical proof for review. We give an intrinsic polynomial-time test with a canonization algorithm on all graphs passing it. The test succeeds on strongly regular graphs with a quadratic phase and an affine generation condition. It also succeeds with high probability for a specified random choice of the directions. The algorithm itself is deterministic. In particular, no cubic phase or distinguished clean row is required for this result.

The family uses the binary construction of [Dbouk, Germany, Mouawad and Najem, Section 10](https://arxiv.org/pdf/2612.24914#page=57). They already give a polynomial-time comparison for their examples. We use the correlation and affine recovery arguments of [Affine fibers, Sections 2 and 3](../SpectralBandsAndTensorFrames/Fibers.md). The additional step here uses the incidence of the changed directions to construct a small invariant set of coordinate systems, then minimizes over the origins by linear algebra. There is no claim about Weisfeiler–Leman dimension or all strongly regular graphs.

## 1. Intrinsic test

Fix positive integers $s,d$. Let the input be a simple graph of order $N^2$ with $N=2^m>64$. Reject other orders. In this section rejection means failure of the test. In every step verify the indicated conditions and reject any failure.

1. Convert each adjacency row to signs by $b\mapsto(-1)^b$. For each unordered pair of distinct vertices take the entrywise product of their rows. Call the pair internal if more than $N$ unordered pairs have products with absolute normalized inner product greater than $7/8$ against its product. Count pairs, retaining multiplicities. Require that internality together with equality be an equivalence with $N$ classes of size $N$. Call the classes fibers and their set $I$. Require that each fiber be independent.
2. On fiber $i$, restrict the adjacency column of a vertex in fiber $j$ and take the class modulo constant bit functions. Require independence of the vertex chosen in $j$. Denote the result by $d_i(j)$. Require that $d_i$ biject $I$ with an $m$-dimensional binary vector space of functions modulo constants. For any basis, evaluate representatives on the points of the fiber. Require that this give a bijection to $\mathbb F_2^m$. The test is independent of basis and constants since a new choice applies an invertible affine change. In particular $d_i(i)=0$.
3. For each $x,y,z\in I$, take the strict majority over $i$ of
$$
       d_i^{-1}\big(d_i(x)+d_i(y)+d_i(z)\big).
$$
Require existence and require that this ternary operation make $I$ an affine space over $\mathbb F_2$. Equivalently, give any point the role of zero, use the operation with zero as middle argument for addition, and verify elementary abelian group laws and the ternary formula. Write $V$ for the difference space.
4. For $v\in V$ require a strict majority
$$
         b_i(v)=\operatorname{maj}_{x\in I}\{d_i(x)+d_i(x+v)\}
$$
and require $b_i$ to be a linear isomorphism to the space in step 2. Obtain a permutation of $I$ fixing $i$ and its moved set by
$$
         p_i(j)=i+b_i^{-1}(d_i(j)),\qquad
         E_i=\{j:p_i(j)\ne j\}.
$$

All these objects are intrinsic. The functions need no representatives until evaluation. In particular each graph isomorphism respects the resulting affine structure and transports $p_i$ by the induced permutation of $I$.

## 2. Generating ordered frames

Start with every ordered affinely independent tuple of length from $1$ to $\min(s,m+1)$. An ordered tuple determines an order on its affine span $U$ by giving its first point the role of origin and ordering the binary coefficients of the remaining differences lexicographically. Apply the first available rule below.

* If $U=I$, output this frame.
* If some $i,j\in U$ have $p_i(j)\notin U$, take the first such ordered pair and append $p_i(j)$.
* Otherwise, if some $i\in U$ has $1\le |E_i\setminus U|\le d$, take the first such $i$ and branch over appending each member of $E_i\setminus U$.
* Discard the branch if no rule applies.

The last test is that at least one frame is output. The set of frames is carried bijectively under every isomorphism. Each successful append raises dimension by one. The number of nodes is at most $sN^s(m+1)d^m$, polynomial in $N$ for fixed $s,d$. Neither the total number of marks nor the number of marked points in a row needs to be bounded in the intrinsic test.

One sufficient condition is a seed of at most $s$ independent points such that every proper affine subspace containing the seed has some row indexed inside with between one and $d$ changes outside. Indeed the forced rule cannot spoil the condition since every subsequent span still contains the seed. In particular if each row has at most $d$ changes, it suffices that no proper affine subspace containing this seed be closed under all outgoing marks of its points. Another sufficient condition, regardless of the number of changes, is generation from the seed by affine span and the operations $(i,j)\mapsto p_i(j)$ alone.

## 3. Removing all choices of origins

**Theorem 1.** For fixed $s,d$, the preceding test is deterministic polynomial time and every graph passing it has a deterministic polynomial-time canonical form and full automorphism group recovery.

Fix an output frame and order the indices by it. In fiber $i$ choose the first basis of the $d_i(j)$ greedily in this index order. Representatives evaluated at a vertex give its binary coordinates. Changing representatives translates the coordinates, and all translations arise. With these choices adjacency on two distinct fibers has the form
$$
              A_{ij}(x,y)=\lambda_{ij}(x)+\lambda_{ji}(y)+c_{ij}
$$
for linear functionals and a bit. Indeed after subtracting a representative for $d_i(j)$ the function is constant in $x$. Applying the reverse restriction gives the other term and a constant. The same formula with zeros works on a single fiber. Thus as all fiber orderings by binary coordinates vary by translations $t_i$, the entire ordered adjacency string varies in an explicit affine binary space. Its translation term on block $ij$ is $\lambda_{ij}(t_i)+\lambda_{ji}(t_j)$.

Compute the least string by imposing its bits in order, setting each to zero whenever the equations remain consistent, and to one otherwise. This is polynomial by elimination. Minimize over all output frames. Every candidate is an actual labeling. Isomorphisms carry the frame list, the basis selection and the entire set of possible strings to their counterparts. The minimum is therefore a canonical form. Keeping a realizing translation gives a labeling as well.

For the group, fix one source frame and compare against each output frame on the same graph. The resulting ordered fiber bijection forces the coordinate change in each fiber up to translation by step 2 of Section 1. Match the resulting adjacency tables, solving simultaneous linear equations on the translations, with a direct check of the fixed linear terms. Each successful matching gives a representative and the homogeneous translation kernel. Every automorphism carries the source frame to a listed frame and is included. Representatives and generators of the kernels suffice. This proves the theorem.

More generally the last argument works for **any** invariant nonempty polynomial-size list of ordered affine frames computed in polynomial time. On the cubic family of [Affine fibers, Sections 4 and 5](../SpectralBandsAndTensorFrames/Fibers.md) there is such a list even if the mark condition fails. For the connected bounded-degree incidence graph of the recovered axes and triples, start at every axis and perform breadth-first traversal, trying every order of the as yet unvisited neighbors at each visit. On $O_d(m)$ vertices this costs $2^{O_d(m)}$. The induced axis orders, with every possible affine origin, give the required frames. This last conclusion is on that earlier promise.

## 4. A quadratic family

Write $V=\mathbb F_2^m$. With vertices $(i,x)\in V\times V$, take bijections $a_i:V\to V$ with $a_i(i)=0$, and a symmetric bit matrix $c$ with diagonal zero. Use the adjacency rule
$$
 A((i,x),(j,y))=a_i(j)\cdot x+a_j(i)\cdot y+c_{ij}.
$$
The parameters are $(N^2,N(N-1)/2,N(N-2)/4,N(N-2)/4)$ by the common-neighbor calculation in [Affine fibers, Section 1](../SpectralBandsAndTensorFrames/Fibers.md). Allow at most $t\le N/512$ changes per row and per column in each of the two arrays from
$$
               a_i^0(j)=i+j,\qquad
               c^0_{ij}=\sum_{u<v} i_ui_v j_uj_v .
$$
Include diagonal changes in the count.

**Theorem 2.** If the moved positions of the direction rows satisfy the sufficient seed condition in Section 2, these graphs pass the test and admit the canonical form of Theorem 1, with no input labels.

Indeed the pair test in [Affine fibers, Section 2](../SpectralBandsAndTensorFrames/Fibers.md) applies with the cubic sum deleted. For completeness, a same-fiber pair of difference $v\ne0$ has product constant on each fiber and, up to overall sign, agrees with the character of $v$ off at most $t$ fibers. It has correlation in absolute value at least $1-4t/N$ with $N^2/2$ products including its own. A crossing pair has nonzero slope on every fiber and is orthogonal to internal products. For crossing pairs with different index sums the slopes can agree on at most $4t$ fibers. For the same pair of indices but different vertex-coordinate sums, cancellation leaves a nonconstant affine bit before direction errors, giving absolute correlation at most $4t/N$.

For different unordered index pairs of equal sum the four indices form a parallelogram with independent differences $v,w$. Before errors the combined bit on a test fiber of index $k$ has coefficient $v_a w_b+v_b w_a$ at $k_a k_b$ for $a<b$. Equivalently its quadratic coefficients are the coordinates of $v\wedge w\ne0$. The remaining terms are affine. A nonconstant quadratic bit and its complement each have support at least $N/4$, by fixing all variables outside a top monomial. The absolute correlation is therefore at most $1/2+24t/N$ after changes, since at most $12t$ fibers are affected. Only the $N$ pairs with the same index pair and same coordinate sum can cross the threshold. This proves step 1.

Step 2 follows from the direction bijections. At most $4t$ indices can corrupt the ternary majority for given $x,y,z$, by inspecting the columns at those points and $x+y+z$. At most $2t$ terms can corrupt the majority giving $b_i(v)$, which therefore represents the linear functional of direction $v$. Consequently $E_i$ is exactly the set of changes in row $i$. Section 2 applies.

## 5. All rows changed, with no preferred indices

Independently at each $i$ transpose the values of $a_i^0$ at a uniformly chosen unordered pair of distinct positions other than $i$. With probability tending to one the conclusions hold with $s=1,d=2$, simultaneously for every allowed phase array. The graphs are also rigid with probability tending to one.

To prove the generation assertion, a particular affine subspace of size $h=2^k<N$ is closed under outgoing marks with probability
$$
 \left(\frac{\binom{h-1}{2}}{\binom{N-1}{2}}\right)^h
 \le (h/N)^{2h}.
$$
For $k=0,1$ this probability is zero. There are at most $4(N/h)^{k+1}$ affine $k$-spaces. Indeed the subspace count from ordered independent lists is at most $2^{k(m-k)}/\prod_{j=1}^k(1-2^{-j})$, and there are $N/h$ translates. The denominator is at least $1/4$ by keeping the first factor and using $\prod(1-x_j)\ge1-\sum x_j$ on the rest. Thus the probability of any closed proper subspace is at most
$$
       4\sum_{k=2}^{m-1}2^{-(m-k)(2^{k+1}-k-1)}=o(1).
$$
For example the exponent is at least $(m-k)k\ge m-1$ on this range. Hence every singleton is a seed with high probability. The number of output frames for singleton starts is at most $N2^m=N^2$.

The column bound and rigidity follow from [Affine fibers, Sections 6 and 7](../SpectralBandsAndTensorFrames/Fibers.md). To clarify the transfer, the column tail bound concerns only the chosen pairs. Any automorphism must act affinely on the indices and preserve the marked pairs by Section 4 above. The union bound excluding all nonidentity affine actions uses only the pairs. The exterior-square translation kernel and the bound excluding a surviving nonzero alternating form are independent of the phase. Hence the same high-probability event works simultaneously for all allowed phases. This is an existence and prevalence statement within this model, without an assertion about the distribution of all strongly regular graphs.
