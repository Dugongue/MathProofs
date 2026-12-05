# Punctual schemes and external powers of the row permanent

Work over an algebraically closed field $K$. Write $P_n$ for the tensor with one $n$-dimensional factor per row and coefficient one on permutation words. Write $P_n^{\otimes k}$ for the external power with all $nk$ row factors retained. The Segre cactus rank is the minimum length of a finite scheme whose Segre span contains the tensor.

## Homogeneous punctual schemes suffice asymptotically

Let $c_k$ be the Segre cactus rank of $P_n^{\otimes k}$. Let $h_k$ be the minimum length of an apolar scheme supported at the product of the anchor lines $K e_1$, whose coordinate ring in the affine anchor chart is standard graded with the non-anchor coordinates in degree one. Then

$$
c_k\ \le\ h_k\ \le\bigl(k(n-1)+1\bigr)c_k.
$$

The same upper bound holds when the coordinate ring is required to be graded Gorenstein with socle degree $k(n-1)$. In particular $c_k$ and $h_k$ have the same exponential rate.

Let $C$ be the coordinate algebra of a finite apolar scheme of length $c_k$. Choose a linear form $\alpha_i$ at every row with $\alpha_i(e_1)=1$ and nonzero on every point of that row projection. This is possible because the field is infinite and the support is finite. In the basis

$$
e_1,\qquad e_j-\alpha_i(e_j)e_1\quad(2\le j\le n)
$$

the anchor coordinate is $\alpha_i$ and the other coordinates are still $e_j^*$ for $j\ge2$. Dividing by the anchor makes the vectors in each row of the scheme take the form $(1,u_{i2},\ldots,u_{in})$ with $u_{ij}\in C$. Because the tensor is in the Segre span, there is a linear functional $\lambda:C\to K$ that evaluates its coefficients by products of those normalized row coordinates.

Set $D=k(n-1)$. Each original permutation uses the vector $e_1$ in one row of each block. Thus the tensor in the chosen frames has total non-anchor degree at most $D$. Its degree-$D$ part is exactly the permutation tensor in those frames: the sole way to reach degree $D$ is to use the non-anchor part of every original vector with label $j\ge2$. Apply a rowwise invertible change of basis at the end to return the new frames to the standard ones.

In $C[t]/(t^{D+1})$, take row vectors with anchor coordinate one and other coordinates $t u_{ij}$. Use the functional $\lambda\circ[t^D]$. Its evaluations keep exactly the degree-$D$ part of the tensor in the chosen frames. The non-anchor coordinates generate a standard-graded subalgebra $A$ with $A_0=K$ and positive-degree ideal nilpotent. Its spectrum gives a scheme supported at the anchor point, of length at most $(D+1)\dim C$. To make it Gorenstein, quotient by the radical of the associative pairing $(a,b)\mapsto (\lambda\circ[t^D])(ab)$ on $A$. This is a homogeneous ideal, the quotient still evaluates the same tensor, and the induced pairing is nondegenerate. A finite graded local algebra with such a top-degree pairing has its socle in degree $D$ and one-dimensional. Indeed any socle element of smaller degree would pair to zero with every element, and the pairing identifies the degree-$D$ piece with the dual of degree zero.

## When a projection of the scheme is smallest possible

Let $B$ be any nonzero tensor on additional row slots and $Z$ a finite scheme whose Segre span contains $P_n\otimes B$. Suppose the scheme-theoretic projection $Y$ onto the $P_n$ slots has length $2^{n-1}$. Then

$$
\operatorname{length}(Z)\ \ge\ 2^{n-1}\operatorname{crk}(B).
$$

This statement permits a nonreduced projection. If every successive projection to a single block has minimum length after the reductions in this proof, the inequality gives the full product bound for the external power.

Choose affine charts on each row containing the finite support and normalize the row coordinates to have anchor one. Put $A=\mathcal O(Y)\subset C=\mathcal O(Z)$. Let $E_Y\subset A$ be the span of all products that use one normalized coordinate from each of the $P_n$ rows. A contraction of $B$ with value one shows that $Y$ spans $P_n$. The unit-evaluation recurrence of Liu gives $\dim E_Y\ge2^{n-1}$, so $E_Y=A$. Here is the part of the recurrence used. For each set of $j$ rows, the evaluation space maps onto the degree-$j$ part of the squarefree algebra on $n$ letters, since its complementary pairing is perfect. For any disjoint pair of rows, the kernel of their squarefree multiplication is basepoint free. If the row vectors share a nonzero coordinate, the corresponding repeated-letter product is nonzero. If their supports are disjoint, a cross product minus its swap is nonzero. A kernel form can therefore be chosen whose evaluation is a unit on the finite support. Multiplication by this unit embeds the $j$-row evaluation space into the kernel of the surjection from the $j+2$-row space. Adding the binomial dimensions along the parity of $n$ yields the stated bound for $E_Y$. [Liu, Theorem 5.1](https://hexagonmath.org/2611.01113v1)

Because $E_Y=A$, the functional $\phi:A\to K$ evaluating $P_n$ is uniquely determined. Its associative pairing is nondegenerate. A radical quotient of smaller length would otherwise give a smaller apolar scheme, contrary to the same recurrence. Decompose $A$ into finite local factors $A_i$. Each is Gorenstein, and a socle generator $\omega_i\in A_i$ satisfies $\phi(\omega_i)\ne0$. Let $C_i$ be the corresponding summand of $C$, using the idempotents of $A$.

Let $\lambda:C\to K$ evaluate $P_n\otimes B$. On a product $a m$, where $a\in A$ and $m$ is a product of one row coordinate per $B$ slot, the tensor identity gives

$$
\lambda(a m)=\phi(a)B(m).
$$

This holds first for $a$ given by a product of row coordinates and then for every $a\in A$ by $E_Y=A$. The algebra $C_i/\operatorname{Ann}_{C_i}(\omega_i)$ therefore evaluates $B$ by the functional $c\mapsto\lambda(\omega_i c)/\phi(\omega_i)$. Its row coordinates define an apolar scheme for $B$ after taking their generated subalgebra. Consequently

$$
q_i:=\dim_K\omega_i C_i
=\dim_K\bigl(C_i/\operatorname{Ann}_{C_i}(\omega_i)\bigr)
\ \ge\ \operatorname{crk}(B).
$$

Choose $v_1,\ldots,v_{q_i}\in C_i$ with linearly independent $\omega_i v_j$. The map $A_i^{q_i}\to C_i$ given by these vectors is injective. Any nonzero submodule of a free module over a finite local algebra intersects its socle, by successive multiplication with the maximal ideal until the last nonzero stage. The socle of $A_i^{q_i}$ is spanned by the vectors $\omega_i e_j$, and the map is injective there by construction. Thus $\dim C_i\ge q_i\dim A_i$. Summation proves the asserted inequality.

## Exact unrestricted external powers for two and three rows

For two rows, $P_2$ is an invertible two-by-two matrix. Grouping the first row from each copy against the second gives a matrix of rank $2^k$. On an apolar finite algebra every simple matrix over that algebra has rank at most one as a product, so applying the coefficient functional gives matrix rank at most the length of the scheme. The product construction gives the matching upper bound.

For three rows, use the Koszul flattening

$$
V^*\otimes V\longrightarrow V\otimes\Lambda^2V,
\qquad
\psi\otimes w\longmapsto
\sum_{\substack{i,p,j\\\text{all distinct}}}\psi(e_p)e_j\otimes(e_i\wedge w).
$$

Its rank is eight in every characteristic. Index a source basis vector by $p,q$, with $w=e_q$. If $p\ne q$, the term with $i=q$ vanishes and the other gives one nonzero output at $j=q$ and exterior basis mask complementary to $p$. These give six isolated pivots. The three remaining source vectors $p=q$ and outputs $j$ paired with its complementary mask give the block

$$
\begin{pmatrix}0&-1&1\\-1&0&1\\-1&1&0\end{pmatrix}.
$$

The block kills the all-ones vector and has a two-by-two unit minor. Its rank is two. On a simple product with normalized factors over any finite evaluation algebra, its wedge map has image in a free summand of rank two, by taking a basis beginning with the primitive wedged vector. The contraction and output row factors each contribute one. For $k$ copies, the tensor product of wedge maps over that algebra thus factors through a free module of rank $2^k$.

For an apolar scheme of length $r$, applying its scalar evaluation functional after this factorization bounds the matrix rank over $K$ by $2^k r$. The rank on $P_3^{\otimes k}$ is $8^k$, since its matrix is the tensor product over $K$ of the single-copy maps. Hence $r\ge4^k$. In one copy, take the finite algebra $K[z_2,z_3]/(z_2^2,z_3^2)$ with the coefficient functional of $z_2z_3$ and row vectors $(1,z_2,z_3)$. This evaluates $P_3$ and has length four. Products of those schemes attain equality. Similar multiplication of flattening bounds on external powers appears in the general tensor-rank setting. [Ballico, Bernardi, Gesmundo, Ventura and Oneto, Section 4](https://arxiv.org/abs/1909.03811)
