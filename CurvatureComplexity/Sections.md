# Comparing weighted scalar curvature at the Penrose mass

Consider the class of decision problems admitting a polynomial many-one reduction to equality of two weighted scalar defect functions up to relabeling the densities, with the finite presentation below. This class is **exactly the polynomial many-one degree downset of graph isomorphism** (GI). The same holds with equality of admissible sets in place of functions. There are two particularly different complete families.

* With the same single admissible point in every instance, pure and equal-pair readings can encode all graph witnesses with an absolute constant gap.
* Still with that same admissible point, all readings on the entire codimension-two skeleton can be independent of the graph. The remaining facets encode GI with gap of order $1/K$ for $K$ densities. This order is optimal for the stated coefficient bound.

We also give an exact reduction of arbitrary rational defect comparisons to weighted graph comparison and conversely. None of these results needs a conjectural comparison theorem.

## 1. Finite presentation

Use the conventions of [McCormick's weighted Penrose inequality](https://arxiv.org/pdf/2601.19875). Fix the dimension between three and seven, a Schwarzschild exterior with horizon area $A$, and an open ball with compact closure in the interior. Use positive smooth densities $\rho_i$ equal to one off this ball. Write $\lambda$ for barycentric coordinates on $\Delta^{K-1}$, $f=-\log(\sum_i\lambda_i\rho_i)$, and

$$
S_f=R_g+2\Delta_g f-\frac{n-2}{n-1}|df|_g^2,\qquad
D(\lambda)=(2\epsilon)^{-1}\sup_y\max(0,-S_f(y)).
$$

The input is a dense binary rational matrix $M$ with $K\ge1$ columns, entries in $[-4,4]$. Its meaning is

$$
D_M(\lambda)=\|M\lambda\|_\infty,\qquad
C_M=\{\lambda\in\Delta^{K-1}:M\lambda=0\}.
$$

Use a zero row for an empty list. The [paired bump lemma, §1](../GeometricIsomorphism/Mixtures.md) realizes this entire normalized function for one common sufficiently small $\epsilon>0$, using two disjoint small balls per row. Every mixture has a strictly outer minimizing weighted minimal horizon of area $A$ and the same Penrose mass. Thus $C_M$ is exactly the admissible locus. The input specifies the observable and requires no sampling of arbitrary smooth data. All affine functions on the simplex are linear in barycentric coordinates. Any rational system of affine equations fits the bound after normalization.

Compare functions, or alternatively loci, by a single permutation $\pi$ of the density slots, acting by $\lambda_i\mapsto\lambda'_{\pi(i)}=\lambda_i$. Different slot counts give no witness. Rows, their order and multiplicities are unmarked. Both problems have polynomial many-one reductions in both directions with GI. The reductions on well-formed objects below identify the sets of witnesses bijectively.


## 2. Upper bounds

**Functions.** Form the list of rows and their negatives and discard duplicates. Retain a row $a$ exactly when it is uniquely maximizing somewhere on the simplex. For a list of length one keep the sole row. Otherwise test strict positivity of the optimal margin in

$$
\max_{\lambda\in\Delta^{K-1},\,t\in\mathbb R} t
\quad\text{subject to}\quad (a-b)\cdot\lambda\ge t\quad(b\ne a).
$$

These are rational linear programs of polynomial size. The retained rows suffice by continuity, since points off the finitely many tie hyperplanes are dense. They are intrinsic to the function. On a relatively open set of strict maximization it coincides with a single linear functional. If another list represents it there, one of those rows must agree on a relatively open subset by the same tie argument. Agreement there forces equality of all coefficients by evaluation of the affine continuation at the vertices. This includes the zero-dimensional simplex. Consequently comparison is exactly simultaneous permutation of the columns and matching of the retained rows. Use a colored bipartite graph with types distinguishing rows and columns and one intermediate vertex per incidence colored by the corresponding reduced rational number. A column permutation has at most one extension since retained rows are distinct.

**Loci.** First test feasibility. An empty locus has the entire symmetric group on the slots. In each nonempty instance determine the set $I$ of coordinates positive somewhere on $C_M$ by maximizing them individually. Put

$$
U_M=\ker M\cap\{x:x_j=0\ (j\notin I)\}.
$$

Then $\operatorname{span} C_M=U_M$. Average points witnessing each coordinate in $I$ to obtain $z$ positive on $I$. For any $u\in U_M$, $z+\delta u$ is nonnegative with positive sum for all sufficiently small $\delta>0$, and its normalization lies in $C_M$. This proves the span identity. Conversely $C_M=U_M\cap\Delta^{K-1}$. Use the orthogonal projector onto $U_M$, namely $B(B^{\mathsf T}B)^{-1}B^{\mathsf T}$ for a rational basis matrix $B$. Two subspaces correspond exactly when their projectors agree after simultaneous row and column permutation. The diagonal and off-diagonal entries are vertex and edge colors of a complete graph. The empty case can use a separate uniform vertex type.

Rational elimination and Cramer's rule give polynomial bit lengths by clearing denominators and applying the determinant bound. Linear programming here and below uses the polynomial bit model, as in Grötschel, Lovász and Schrijver, *Geometric Algorithms and Combinatorial Optimization*, Chapter 6. All colors can be ranked jointly on the two instances. For edge colors use a subdividing vertex of a separate type. To remove vertex colors without adding automorphisms, attach at every vertex three pendant paths of lengths $1,2,3+j$ where $j\ge1$ is its color. The original vertices are exactly those of degree at least three and the paths are uniquely distinguished after their removal. Hence size and bit cost remain polynomial and witnesses extend uniquely.

**Hardness for loci.** The scaled slack construction of [weighted scalar curvature, §§2–4](../GeometricIsomorphism/Mixtures.md) gives a section with $K$ linear in one plus the numbers of vertices and edges of an arbitrary simple graph. Its coefficients have $O(\log(K+1))$ bits, by the degree and edge formulas there. Each graph isomorphism gives exactly one coordinate permutation carrying one section to the other, and every such permutation arises in this way. The next two constructions give independent hardness proofs for functions even when loci carry no information.


## 3. Absolute separation by pairs

For a simple graph $\Gamma$ use one slot per vertex and four auxiliary slots $a=1,2,3,4$ of a different kind, so $K=|V(\Gamma)|+4$. Write $z_a$ for these last coordinates and $x_i$ for the vertex coordinates. Take the following affine rows.

* All differences between two distinct coordinates.
* The four rows $c_a(z_a-\frac13\sum_{b\ne a}z_b)$ with $c_a=2+2(a-1)/3$.
* The rows $x_i+x_j-\frac12\sum_a z_a$ for edges $ij$.

All coefficients are bounded by four. Every row vanishes at the uniform point, and the differences force it to be the entire admissible set.

Pure readings are one for vertices and $c_a$ for each auxiliary slot, since $4/3<2$. Thus any permutation comparing all pure readings to within strictly less than $1/2$ must fix the auxiliary labels. On equal mixtures of distinct vertex slots the value is one for an edge and $1/2$ otherwise. Every graph isomorphism preserves the entire row system up to sign and order. Every other permutation has discrepancy at least $1/2$ on a pure or equal-pair reading. These observations give a bijection on witnesses, including for the empty graph. The reduction uses $O(K^2)$ rows with constant bit coefficients.

For the promise version take rational tables of normalized pure and equal-pair readings, with each entry promised to differ by less than $1/8$ from the corresponding value for a graph in this family, in arbitrary slot order. Compare the two tables by asking for a permutation with maximum entry discrepancy strictly less than $1/4$. Each true witness meets this test and every false one fails it. Conversely the pure readings identify the auxiliary labels uniquely by nearest allowed value, and the threshold $3/4$ on vertex pairs recovers the graph. This proves GI-completeness for the promise, by reductions always meeting it in the forward direction and correct on it in the reverse direction. The exact tables are obtained by substituting simplex points into the displayed rows. The unnormalized curvature tolerances are obtained by multiplication by $2\epsilon$.

## 4. Exact locality threshold

Assume $K\ge3$ and the uniform mixture is admissible. Write $\mathbf1$ for the all-ones vector. Then $M\mathbf1=0$ and the same formula $D_M(x)=\|Mx\|_\infty$ extends homogeneously to the nonnegative orthant. Subtracting $\min_i\lambda_i$ from every coordinate and normalizing recovers every reading from one with support at most $K-1$, with zero value if all coordinates coincide.

In contrast take any graph $\Gamma$ on $K$ vertices. Use the rows

$$
\lambda_i-\tfrac12(\lambda_j+\lambda_k)
\quad(i,j,k\ \text{distinct}),\qquad
\lambda_i-\lambda_j\quad(ij\in E(\Gamma)).
$$

Again the uniform point is the only admissible mixture, by testing a largest coordinate against the others. Write $a_1\le\cdots\le a_K$ for the ordered coordinates. The first group alone has maximum absolute value

$$
\max\left\{a_K-(a_1+a_2)/2,\ (a_K+a_{K-1})/2-a_1\right\}.
$$

Every reading on support at most $K-2$ therefore equals $a_K-a_1$, independent of the graph. But at the $K(K-1)$ ordered points with $\lambda_i=2/K$, $\lambda_j=0$ and every remaining coordinate $1/K$, the reading is $2/K$ if $ij$ is an edge and $3/(2K)$ otherwise. All graph isomorphisms preserve the full functions and only those pass the ordered tests with discrepancy strictly below $1/(2K)$. As in §3, normalized errors below $1/(8K)$ permit the threshold $1/(4K)$ for comparing the noisy tests. This construction uses $O(K^3)$ rows with constant bit coefficients and works without extra slots. One may restrict GI to graphs of order at least three, for example by the rigid decoration in [§4 of the earlier construction](../GeometricIsomorphism/Mixtures.md).


**Upper bound on the hidden gap.** Let two centered row systems have coefficient bound $B$ and agree on support at most $K-2$. For $\lambda$ let $a_2$ be the second smallest coordinate and choose $j$ attaining the minimum $a_1$. Set

$$
w=\lambda-a_2\mathbf1+(a_2-a_1)e_j .
$$

This vector is nonnegative with at least two zeros. The systems agree on $w$ by homogeneity. For either system, $|D_M(\lambda)-D_M(w)|\le B(a_2-a_1)$ by centering and the reverse triangle inequality. As $a_2\le 1/(K-1)$, the two readings anywhere differ by at most $2B/(K-1)$. Thus the order of the gap in the construction is optimal even if one may test arbitrary interior mixtures.

## 5. Complexity consequences

For each exact comparison problem the decision language is GI-complete and the class obtained by polynomial many-one reductions is the same. This identifies a class through a geometric observable, with no assertion of a strict separation from a familiar class. In particular [Babai's graph isomorphism theorem](https://arxiv.org/abs/1512.03547) gives deterministic quasipolynomial comparison in the binary input length.

For the ordered block tensors with flags in [the finite-field construction, §5](../GeometricIsomorphism/Mixtures.md), over a fixed field and with maximum block dimension logarithmic in total dimension, that relational encoding has polynomial size and preserves every isomorphism. Composing with either graph construction above transfers the same conclusion and the indicated measurement gaps. Without the block bound the vector lists there may be exponentially large. No polynomial reduction of arbitrary tensor isomorphism to GI follows from these encodings.

