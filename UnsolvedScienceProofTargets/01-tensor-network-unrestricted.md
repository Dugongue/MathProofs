# Equations for arbitrary tensor network varieties

For every finite graph and every assignment of positive bond and local dimensions, a finite family of integer-coefficient determinants cuts out its complex tensor network variety. The matrices and the degree cutoff are specified below in terms of the graph and the dimensions. A second explicit degree bound gives generators of the entire vanishing ideal. This general part follows from standard effective implicitization; the substantive new contribution to Gesmundo’s Problem 19 is the two-slice triangle case in [01-tensor-network.md](01-tensor-network.md). [Problem 19](https://arxiv.org/html/2304.10570v1#Thmproblem19)

## Coordinates and equations

Let $G=(V,E)$ be a finite graph with at least one vertex. Let $m_e\geq 1$ be the bond dimension at edge $e$ and $n_v\geq 1$ the local dimension at vertex $v$. Write $[n]=\{1,\ldots,n\}$, and set

$$
\mathcal I=\prod_{v\in V}[n_v],\qquad
p_v=n_v\prod_{e\ni v}m_e,\qquad
M=|\mathcal I|,\qquad P=\sum_v p_v.
$$

The $p_v$ parameters at $v$ are the entries $u_{v,j,b}$ of its local map. The physical index is $j\in[n_v]$, and $b$ is a tuple of bond indices on the legs incident to $v$. For a complete edge assignment $a\in\prod_{e\in E}[m_e]$, let $a|_v$ be its incident tuple. With coordinates $x_i$ indexed by $i\in\mathcal I$, define

$$
F_i(u)=\sum_{a\in\prod_{e\in E}[m_e]}\prod_{v\in V}u_{v,i_v,a|_v}.
$$

Indeed, expanding the sum of equal-index basis pairs on each bond gives one summand for each edge assignment. Applying the local maps then gives the displayed product in coordinate $i$. Thus the tensor network variety is $X=\overline{F(\mathbb C^P)}^{\mathrm{Zar}}$. This formula also covers disconnected graphs and isolated vertices, with a singleton set of tuples at an isolated vertex. For a multigraph, take the product defining $p_v$ over incident legs and count the two ends of a loop as separate legs with the same edge index in the sum. Under the empty-contraction convention, the empty graph has one scalar output and equation $x-1=0$. [Graph tensor and tensor network variety definitions](https://arxiv.org/pdf/2101.03148#page=6)

For a positive integer $q$, form the integer matrix $C_q$ whose columns are the monomials $x^\alpha$ of total degree $q$. Its rows are the parameter monomials $u^\beta$ of degree $q$ in **each** vertex block. Set

$$
C_q[\beta,\alpha]=[u^\beta]\prod_{i\in\mathcal I}F_i(u)^{\alpha_i}.
$$

Each entry counts assignments of bond indices to $q$ labeled copies of the graph, with physical indices prescribed by the column and local parameter counts prescribed by the row. In particular all entries, and the rank $r_q$ over $\mathbb Q$, are computable from the input. Append the row $(x^\alpha)_\alpha$ to $C_q$. Let $\mathcal E_q$ be the $(r_q+1)$-minors of the augmented matrix that use the appended row. When $r_q$ equals the number of columns, $\mathcal E_q$ is empty.

**Theorem.** Put $s=\sum_v(p_v-1)$ and $\Delta=s!\big/\prod_v(p_v-1)!$. Then

$$
X=\{x\in\mathbb C^M\mid E(x)=0\text{ for every }E\in\mathcal E_\Delta\}.
$$

For generators of the full ideal $I(X)$, use all $\mathcal E_q$ for $1\leq q\leq B$, where $d=\max(2,|V|)$ and

$$
B=\left\lceil 2\left(d^2/2+d\right)^{2^{P+M-1}}\right\rceil .
$$

## Why the minors give the equations of a fixed degree

Let $\phi:\mathbb C[x]\to\mathbb C[u]$ substitute $F_i(u)$ for $x_i$. A polynomial vanishes on $X$ exactly when it vanishes on the image of $F$, and a complex polynomial in $u$ that vanishes at every point is zero. Thus $I(X)=\ker\phi$. Substitution sends the degree-$q$ output subspace into parameter multidegree $(q,\ldots,q)$. Since $V$ is nonempty, distinct output degrees have distinct images in this grading, so $I(X)$ is homogeneous. Its degree-$q$ part is represented by $\ker C_q$.

Every minor with the appended row vanishes after substitution. To see this, expand along that row and collect the coefficient of each $u^\beta$. This coefficient is a determinant obtained by replacing the last row with a row of $C_q$, so it is zero by the rank bound. Conversely, choose $r_q$ rows and $r_q$ columns forming a nonzero pivot determinant $\delta$. For each nonpivot column $j$, use the minor with those pivot rows, the appended row, the pivot columns in order, and column $j$ last. Its coefficient of $x^{\alpha_j}$ is $\delta$, and its coefficients at all other nonpivot positions are zero. The resulting polynomials are linearly independent and their number is the dimension of $\ker C_q$. Therefore these selected minors already span $I(X)_q$. This also holds at rank zero by using the empty pivot determinant $1$, and at full column rank by using the empty family.

## The set-theoretic degree cutoff

The contraction is linear on simple tensors of local maps. More precisely, multilinearity gives a linear map

$$
L:\bigotimes_{v\in V}\mathbb C^{p_v}\longrightarrow\mathbb C^M
$$

whose restriction to the affine Segre cone $S$ of simple tensors has image $F(\mathbb C^P)$. The projective Segre variety has dimension $s$ and Hilbert function $\prod_v\binom{q+p_v-1}{p_v-1}$. In fact the products of $q$ Segre coordinate monomials span every parameter monomial of degree $q$ in each block, by grouping the $q$ factors from each vertex into $q$ tuples. Multiplying the leading coefficient of this Hilbert polynomial by $s!$ gives the degree of the Segre variety, and hence of its affine cone, equal to $\Delta$.

The closure of a linear image has degree at most the degree of its source. Thus $\deg X\leq\Delta$. Also, $X$ is irreducible because it is the image closure of an affine space. Heintz’s degree bound for equations of an irreducible affine variety now gives, for each $y\notin X$, a polynomial of degree at most $\Delta$ vanishing on $X$ and nonzero at $y$. [Heintz, Lemma 2 and Proposition 3](https://www.sciencedirect.com/science/article/pii/0304397583900026/pdf)

Some homogeneous part of that polynomial is nonzero at $y$ and still belongs to $I(X)$. The origin lies in $X$, so $y$ has a nonzero coordinate. Multiply the chosen part by an appropriate power of that coordinate to obtain a degree-$\Delta$ equation still nonzero at $y$. Consequently $I(X)_\Delta$ cuts out $X$. The fixed-degree argument identifies this space with the span of $\mathcal E_\Delta$.

## The ideal-generation cutoff

In $\mathbb C[u,x]$, set $J=(x_i-F_i(u)\mid i\in\mathcal I)$. The quotient by $J$ is $\mathbb C[u]$, with $x_i$ mapping to $F_i(u)$, so $J\cap\mathbb C[x]=I(X)$. Use lexicographic order with every parameter variable ahead of every output variable. In this order a polynomial whose leading monomial involves only output variables has no parameter variables in any term. Accordingly, the Gröbner basis elements involving only $x$ generate the intersection. Indeed, when reducing a member of the intersection, every divisor of an output-only leading monomial also has an output-only leading monomial, and the division stays in $\mathbb C[x]$.

The generators of $J$ have degree at most $d$, and the ring has $P+M$ variables. Dubé’s bound for arbitrary term orders gives a Gröbner basis of degree at most $B$. Its output-only members therefore generate $I(X)$ in degrees at most $B$. The homogeneous parts of those members still belong to $I(X)$, so the homogeneous spaces $I(X)_q$ for $1\leq q\leq B$ generate it. Replacing each such space by its spanning minors proves the ideal claim. [Dubé, Corollary 8.3](https://doi.org/10.1137/0219053)

## One-edge example

For two vertices with $n_1=n_2=2$ and bond dimension $1$, we have $F_{ij}=a_i b_j$, $p_1=p_2=2$, and $\Delta=2$. Of the ten degree-two output monomials, $x_{11}x_{22}$ and $x_{12}x_{21}$ have the same substitution, and all other substitutions are distinct. The matrix $C_2$ has rank $9$ and yields the equation $x_{11}x_{22}-x_{12}x_{21}=0$, the rank-at-most-one matrix condition.

The construction gives explicit equations for every input through coefficient expansion and exact linear algebra. The degree bounds can be large. In families with a geometric description, such as [two-slice triangles with equal outer bonds](01-tensor-network.md), direct equations can use much smaller matrices.
