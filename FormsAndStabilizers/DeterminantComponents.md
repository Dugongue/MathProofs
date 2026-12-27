# A sharp component bound for the determinant image of a tensor stabilizer

Let $T\in\mathbb C^n\otimes\mathbb C^m\otimes\mathbb C^k$, with all three dimensions positive. Let $H$ be the image of its stabilizer under the map

$$
(A,B,C)\longmapsto (\det A,\det B,\det C).
$$

The group acts by $A\otimes B\otimes C$. We count connected components over $\mathbb C$. The answer is the same for the Zariski and usual topologies.

**Theorem.** With $s=\min(n,m)$, the component group of $H$ is cyclic of order at most $s^{k-1}$. For every fixed $k\ge 2$ there are arbitrarily large $n$ and tensors of format $n\times n\times k$ with at least $c_k n^{k-1}$ components, for some $c_k>0$.

In particular the exponent for a fixed number of slices is optimal. For background on stabilizer periods in equal format see Peter Bürgisser and Christian Ikenmeyer, *Fundamental invariants of orbit closures*, arXiv 1511.02927. The proof below uses just the support of the tensor in bases adapted to one stabilizer element at a time.

## Reduction to one character

Set $L=\operatorname{lcm}(n,m,k)$ and define the character

$$
\chi(a,b,c)=a^{L/n}b^{L/m}c^{L/k}.
$$

Its exponents are relatively prime as a triple, by minimality of $L$. Thus an invertible integer monomial change of coordinates makes $\chi$ a coordinate projection. The determinant triples of the scalar transformations $(xI,yI,(xy)^{-1}I)$ form exactly $\ker\chi$. Indeed their image lies in this kernel and is a two-dimensional subtorus by the Smith normal form of the monomial map. The kernel is itself a two-dimensional torus. Hence $H=\chi^{-1}(\chi(H))$. It will suffice to show that $\chi(H)$ is either the whole multiplicative group or a finite group of order at most $s^{k-1}$.

## A bound for the diagonal stabilizer in any bases

Write $x_i,y_j,z_\ell$ for diagonal entries in three fixed bases. The equations are

$$
x_i y_j z_\ell=1\qquad\text{whenever }T_{ij\ell}\ne0 .
$$

Make a bipartite multigraph with $n$ left vertices and $m$ right vertices and an edge of color $\ell$ between $i$ and $j$ for each such equation. Use vertex variables $u_i=x_i$ on the left and $v_j=y_j^{-1}$ on the right, so the edge equation is $v_j=u_i z_\ell$.

Choose a spanning forest, including isolated vertices. One root variable per component is free. The forest determines all other vertex variables as Laurent monomials in root and color variables. Each remaining edge imposes precisely one color equation, from the fundamental cycle it closes. This cycle has length $2h$ with $1\le h\le s$, including length two for a parallel edge. Its equation is $z^w=1$, with exponent row

$$
w=\sum_{a=1}^h(e_{\ell_a}-e_{\ell'_a}),
$$

where the two lists contain the alternating colors around the cycle. Thus the diagonal stabilizer is a product of a torus and the kernel of a monomial map with these rows.

Let $r$ be the rank of the row matrix. Each row sums to zero, so $r\le k-1$. By Smith normal form the number of components of this kernel is the greatest common divisor of the absolute values of the nonzero $r$-rowed minors, with value one for rank zero. Indeed the nonzero invariant factors on the diagonal give independent roots of unity, and the other coordinates are free.

Every such minor has absolute value at most $s^r$. Expand by multilinearity into at most $s^r$ determinants, each with rows restricted from differences of two coordinate vectors. Each determinant is zero or $\pm1$. This follows by expansion along a row with at most one nonzero entry, or, when every row has two entries, from the zero row sums. This proves the diagonal bound.

## From diagonal elements to the whole stabilizer

For any stabilizing triple take the semisimple and unipotent parts in each mode. The tensor products of the three semisimple parts and of the three unipotent parts are respectively semisimple and unipotent and commute. Their product fixes $T$. On an eigenspace of the semisimple operator with eigenvalue different from one, the product minus the identity is invertible. Thus $T$ belongs to the eigenvalue-one space and the semisimple triple already stabilizes $T$. Its three determinants are unchanged.

Choose eigenbases for that triple. If in any choice of bases the determinant character $\chi$ is nontrivial on the identity component of the diagonal stabilizer, it maps that torus onto $\mathbb C^\times$ and the result follows. Otherwise each value in $\chi(H)$ has order at most $s^{k-1}$ by the diagonal bound in the corresponding eigenbases. A subgroup of $\mathbb C^\times$ whose elements have bounded order is finite because it lies in the union of finitely many sets of roots of unity. It is cyclic and has an element of order equal to its size. This yields the claimed bound without any simultaneous choice of eigenbases.

## Examples attaining the exponent

Fix $k\ge2$. Choose positive distinct integers $a_1,\ldots,a_{k-1}$ whose sum $S$ is not divisible by $k$, for example $a_1=k+1$ and $a_i=ki$ for $i>1$. Take arbitrarily large positive $t$ divisible by all $|a_i-a_j|$ for $i\ne j$ and all $|ka_i-S|$, which are nonzero. Put

$$
d_i=a_i t+1,\qquad n=1+\sum_{i=1}^{k-1}d_i=St+k .
$$

The $d_i$ are pairwise coprime since a common divisor divides $a_i d_j-a_j d_i=a_i-a_j$ and hence divides $t$. Similarly $\gcd(d_i,n)=1$ using $a_i n-Sd_i=ka_i-S$.

In $\mathbb C^k$ with basis $e_0,\ldots,e_{k-1}$ use the following $n$ distinct vectors, indexed as $w_1,\ldots,w_n$,

$$
e_0,\qquad e_0+\zeta e_i
\quad (1\le i\le k-1,\ \zeta^{d_i}=1).
$$

For bases $f_j,g_j$ of two $n$-spaces let $T=\sum_j f_j\otimes g_j\otimes w_j$. We first check that $\chi(H)$ is finite. Contracting with $\lambda$ in the dual of the third space gives a diagonal matrix with determinant $P(\lambda)=\prod_j\lambda(w_j)$. A stabilizing triple satisfies

$$
P(\lambda)=\det A\det B\ P(\lambda\circ C).
$$

Unique factorization forces $C$ to permute the lines of the $w_j$. An operator fixing all those lines acts as a scalar on each plane spanned by $e_0,e_i$ because it preserves at least three distinct lines in that plane. Those scalars agree on $e_0$, so the operator is scalar. If $C=cI$ the displayed identity gives $\det A\det B=c^{-n}$ and $\chi$ is one on the determinant triple. Consequently the character on the stabilizer factors through a finite permutation group.

Finally scale $e_i$ by a primitive $d_i$-th root of unity, leaving the other basis vectors fixed. This $C$ permutes the vectors $w_j$ exactly. Applying the same induced permutation of indices to the bases $f_j$ and $g_j$ gives a stabilizing triple with $\det A\det B=1$. Its character value has order $d_i$ because $L/k=n/\gcd(n,k)$ is coprime to $d_i$. Hence $|\chi(H)|$ is divisible by $\prod_i d_i$ and this product is bounded below by a positive constant depending only on $k$ times $n^{k-1}$. This proves sharpness.
