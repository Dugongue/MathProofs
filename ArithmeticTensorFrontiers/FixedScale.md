# Counting colorings at fixed prime, scale and accuracy

*Mathematical proofs for independent review. No formal verification or priority claim.*

## 1. A pencil with a prescribed torsion order

How much precision does one reading have to carry? One can place an entire counting problem in the **multiplicity** of one elementary divisor. We give an explicit family, with a changed set of linear equations on the symmetric matrix of [Ganz, Complex Tensor Border Rank Is NP-Hard, Chapters 4–5](https://hexagonmath.org/pdf/2612.02001v1). This is a measurement of the equations. The input tensor itself has a different role.

Let $G$ be a simple graph on $m\ge3$ vertices and $C$ its number of proper three-colorings with labeled colors. Make one part per vertex with three symbols. Join distinct parts completely, except that equal colors are forbidden across an edge of $G$. Denote the number of compatible pairs by $e$. Select $L$ distinct unordered pairs of parts, $2\le L\le\binom m2$, and let $E_*$ contain every compatible edge over these pairs.

Use the symmetric matrix $X$ on zero and the $3m$ symbols, with corner $c$, entries $X_{ii}=X_{0i}=X_{i0}=u_i$, symmetric entries $v_{ij}$ for compatible pairs and remaining entries zero. Impose

$$
\sum_{i\in P}u_i=c\quad\text{for each part }P,\qquad
\sum_{\{i,j\}\in E_*}v_{ij}=c .
$$

Solve for one $u$ per part and one marked $v$, with unit pivots. There are $r=2m+e$ parameters. For $d\ge\lceil m/2\rceil+1$ put $D=\binom{r+d-1}{d}$. Form the integer matrix $B$ with $D$ rows indexed by monomials of degree $d$. Its columns are the coefficient vectors of all two-by-two minors times all monomials of degree $d-2$.

**Theorem 1.** The matrix has full row rank over $\mathbb Q$ and

$$
\operatorname{coker} B \simeq (\mathbb Z/(L-1))^C .
$$

**Proof.** First ignore the linear equations. Every degree-$j$ product of matrix entries pairs $2j$ labels. Modulo the minors one can exchange the partners of two labels by a two-by-two relation, using symmetry. All pairings are therefore equivalent. Distinct incompatible nonzero labels kill a product by pairing them together. A repeat can be collapsed by pairing two copies and using $X_{ii}=X_{0i}$. Thus we have a spanning list indexed by cliques $S$ of size at most $2j$, pairing their labels once each with zeros filling the remaining slots.

At the outer square of the indicator of zero and a clique $F$, this product has value $1_{S\subseteq F}$. For $j=d-1,d$ all cliques fit, and the evaluation matrix is unit triangular by size. The corresponding quotients by minors alone are therefore the full integer function spaces on the cliques.

Multiplication by each linear equation from degree $d-1$ to $d$ acts pointwise in these coordinates. A missing part gives residual $-1$, eliminating that clique. For a full clique the part residuals vanish, and exactly one edge per marked pair is present. Its remaining residual is $L-1$. Full cliques correspond bijectively to proper colorings. Solving the linear equations before taking the quotient gives the identical graded ring by unit elimination. This proves the formula. $\square$

**Input restrictions.** The pencil even admits a basis of zero-one slices. Use one solution with $c=1$, one default symbol per part and one default marked edge, setting everything else to zero. Add one solution for each single change of a default, and the individual unmarked edge directions with $c=0$. Subtracting the initial solution from each changed solution gives a unimodular parameter basis. All three flattenings of this pencil split integrally. For the slice mode, recover the parameters by reading entries. For an ordinary symbol $i$ pick a compatible $j$. The individual edge direction, or its difference from another marked edge avoiding $j$ when marked, produces the unit vector at $i$ in column $j$. Such a second edge exists even over the same pair of parts by changing the symbol $j$ and choosing a compatible partner. A column at a chosen default symbol in the initial solution then yields the zero-index unit vector after subtracting ordinary vectors. Symmetry handles the other mode.

## 2. Accuracy and complexity

Set $L=3$, for example using the three pairs among the first three parts. Then $B$ has $C$ Smith entries equal to two and all remaining nonzero Smith entries equal to one. In particular $C=D-\operatorname{rank}_{\mathbb F_2}B$. At sites one unit apart take the prime 2 and scale one. Under the two-site rule of [Simultaneous adelic comparison and arithmetic tensor geometry, §1](https://github.com/openai/math/blob/main/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf), an integer matrix with nonzero Smith entries $z_i$ has exponential local value $\sum_i 2^{-v_2(z_i)}$. Its geometric log value is the natural logarithm of its rank. These calculations use only the matrix rule.

**Corollary 2.** A single evaluation gives

$$
\exp(P_{2,1}(B))=D-C/2 .
$$

Absolute error strictly below $1/4$ in this **unnormalized exponential** suffices by rounding twice the difference from $D$. On $B$ itself the log loss is $-\log(1-C/(2D))$, potentially very small. For a constant absolute tolerance on logarithmic loss use the derived row $J=\bigwedge^D B$, in the exterior bases. Its entries are all maximal minors. Integral row and column operations preserve the ideal of these minors by Cauchy–Binet and their inverses, so the ideal is $(2^C)$ by Smith form. This nonzero row has rank one and local log value $-C\log 2$. Thus

$$
P_{\rm geom}(J)-P_{2,1}(J)=C\log 2 .
$$

Absolute error below $(\log 2)/2$ in this **log loss** suffices. Even a nonzero entry of $J$ can have exponentially many bits. We only specify $J$ by the operation and its input. The statement gives no small explicit row or constant precision bound on the original matrix's log loss.

A classification for any fixed prime $p$ follows by choosing $L=p+1$ once there are enough parts, replacing the local factor $1/2$ by $1/p$ and $\log 2$ by $\log p$. Smaller cases for fixed $p$ are of bounded size. For example a triangle has $e=18,r=24,d=3,D=2600$ at the first allowed degree. Its six colorings give rank 2594 modulo 2, rank 2600 modulo 3 for $L=3$, and score 2597 at 2.

**Complexity convention.** Use the smallest indicated degree and explicitly listed graph or pencil with the recipe for building the matrix. The construction and the bit lengths of $D$ and $C$ are polynomial in the graph input size with vertices listed. The base-two score is a half-integer, and rounding the log loss can use a polynomial number of bits of the constant $\log 2$ with a fixed slack, for example error at most $1/4$ on the loss. Counting labeled three-colorings is counting homomorphisms into the triangle and is #P-complete by [Dyer and Greenhill, The complexity of counting graph homomorphisms](https://pages.cs.wisc.edu/~jyc/880/Dyer-Greenhill.pdf). Thus these succinct evaluations are #P-hard under polynomial-time oracle reductions. This conclusion does not apply to Smith reduction on explicitly written matrices. Every pencil above has zero rational Hilbert dimension in the indicated degrees, regardless of $C$. The arithmetic distinction would disappear if one kept only the rational quotient.

## 3. A width bound for the original selector and the modified pencil

Suppose an elimination order on $G$ of induced width $w$ is given. At deletion, join all surviving neighbors of the vertex in the current graph and take the maximum number of such neighbors as $w$. This can be checked in polynomial time. All polynomials here have integer coefficients. Define

$$
W(z)=\sum_{j=0}^m c_jz^j,\qquad
U(z)=\sum_{j=0}^m c_jz^j(1+z)^{m-j},
$$

where $c_j$ counts proper colorings of induced subgraphs on $j$ vertices, summed over the choices of vertices. In particular $c_m=C$.

**Theorem 3.** Within $4^{w+1}\operatorname{poly}(m)$ bit operations one can compute the full clique polynomial of the binary selector, and hence the stable integral quotient in multiplicity form at the first stable degree for all negative instances. The modified pencil needs only $3^{w+1}\operatorname{poly}(m)$ bit operations to obtain its score and multiplicities. These bounds concern succinct output with a listed input graph and order.

**Proof.** Give each vertex four states, absent of weight 1 or one of three colors of weight $z$. An edge forbids only equal nonabsent colors. Sum the product of the weights and edge indicators over all assignments to obtain $W$. At each elimination multiply all factors involving the vertex and sum over its state. The result is a table on its surviving neighbors. This is an exact rearrangement of finite sums and products. Each scope is a clique in the current filled graph by induction. No step needs more than $4^{w+1}$ assignments times a polynomial overhead for tables, products and sums. Every coefficient counts extensions on a subset of vertices with boundary conditions, at most $4^m$, because the sets of previously eliminated variables contributing to factors are disjoint. Degrees are at most $m$. This proves the bit bound. Dropping the absent state directly counts full colorings with three states.

In one ordinary copy of the selector, every uncolored part may be empty or use its dummy, giving $U$. With no selector one obtains $U^2$. Each of two possible selectors forbids dummies in its own copy. The full clique polynomial is accordingly

$$
A(z)=U(z)^2+2zU(z)W(z).
$$

Its leading possible coefficient $[z^{2m+1}]A=2U_m C$, where $U_m=[z^m]U\ge1$, detects the answer. On a negative instance the stable formula of [the degree calculation](SharpDegree.md) groups the quotient by clique size alone. Thus coefficients of $A$ give all multiplicities of the listed cyclic orders. Trial division through $2m$ gives all prime-power multiplicities at once. For arbitrary instances the same isolation argument applies from degree $m+2$, adding the full-clique coordinates by evaluating the equations on a transversal. At degree $m+1$ this also works whenever the residuals on full cliques vanish, since their coordinates then receive no linear relations. Convolutions involve polynomial degrees and polynomial bit lengths. For the simpler construction with $n-m$ compatible singleton parts and one isolated symbol appended to the three-color parts, the analogous polynomial is $(1+z)^{n-m}W(z)+z$, with polynomial overhead in the listed size $n$.

As a concrete comparison, a path has a width-one order from an endpoint. Its $C=3\cdot 2^{m-1}$ follows by two choices after the first vertex. Its modified score and even the full selector profile can therefore be computed without listing the exponentially many colorings or constructing the relation matrix. The width bound uses the original graph, whose width can be much smaller than that of its compatibility graph. $\square$
