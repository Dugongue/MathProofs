# Seven parameters for invertible intertwiners

Work over $k=\mathbb F_q$ or in characteristic zero. All polynomial families are defined over $k$. Generic nonvanishing refers to the algebraic closure, since a nonzero polynomial might vanish on every point of a finite field.

## 1. Separating matrix coordinates

For a finite-dimensional unital algebra $E$ given by structure constants, construct a commutative étale subalgebra $C$ whose geometric primitive idempotents map to a full set of rank-one diagonal idempotents in the matrix factors of $\bar E/J(\bar E)$, where the bar indicates scalar extension to $\bar k$ and $J$ is the Jacobson radical.

Begin with $C=k1$ and compute a basis $b_i$ of its centralizer in $E$. Over a finite field choose $Q=q^l\ge\dim E$ with $l\ge1$ minimal. If some $b_i^Q$ is outside $C$, adjoin it and restart. These powers are semisimple by Jordan form in the regular representation. Commuting semisimple elements generate an étale algebra by simultaneous diagonalization.

Otherwise solve $s_i^Q=b_i^Q$ in $C$. This Frobenius power is an invertible $k$-linear map on $C$. Put $u_i=b_i-s_i$, which is nilpotent. Test $(u_i u_j)^Q$ for all pairs. Adjoin any value outside $C$ and restart, stopping if none exists.

In characteristic zero replace each power test on $x$ by testing its semisimple part and use that part for $s_i$ in the first test. In $k[x]$ lift the residue of the variable to a root of the squarefree part of its minimal polynomial. Newton iteration doubles the precision in the nilpotent ideal since the derivative is a unit modulo that ideal.

**Proof at termination.** Centralizers commute with field extension by linear equations. For a geometric primitive idempotent $e$ of $C$, the corresponding block of the centralizer is $e\bar E e$. In each simple quotient $M_d(\bar k)$ of this corner each projected $u_i$ is nilpotent. Each projected $u_i u_j$ is singular with scalar $Q$-th power, or scalar semisimple part in characteristic zero. It is therefore nilpotent. The projected $u_i$ and identity span the matrix algebra since the $s_i$ are scalar in the corner. Every $u_i$ is orthogonal to this span under the matrix trace pairing. Nondegeneracy forces every projected $u_i$ to vanish, even in small characteristic. Thus $d=1$, and all simple quotients of the corner give identical values on the spanning $b_i$. There is exactly one such factor. Since the radical in a corner is the corner of the radical, $e$ has rank one in precisely one geometric matrix factor. The idempotents sum to one.

There are at most $\dim E$ enlargements. All algebra operations and linear systems have polynomial size. Finite-field powering uses repeated squaring with polynomial cost in $\dim E$ and $\log q$. In characteristic zero we count field operations.

## 2. Spanning a kernel

Let $L$ be an $m$ by $n$ matrix, possibly polynomial in earlier parameters. Fix a proposed rank $r$ between zero and $n$. Write $D_j(t)=\operatorname{diag}(t,t^2,\ldots,t^j)$ and put

$$
M=D_n(v)L^{\mathsf T}D_m(u)L,\qquad
c_r=[x^r]\det(I+xM).
$$

At each specialization with $\operatorname{rank}L=r$, $c_r$ is a nonzero polynomial in $u,v$. By Cauchy–Binet it sums the squares of the maximal minors weighted by $u$ to the row-index sum and $v$ to the column-index sum. By a rank factorization, the nonzero maximal minors correspond to all pairs of row and column bases. The greedily first row basis has each sorted index at most the corresponding index of any other basis by prefix ranks. It uniquely minimizes the sum, and similarly for columns. The joint minimum term cannot cancel.

When the rank is $r$ and $c_r\ne0$, the columns $h_i$ of

$$
[x^r]\operatorname{adj}(I+xM)
$$

span $\ker L$. Indeed $\operatorname{rank} M=r$, $\ker M=\ker L$ and zero, if present, is a semisimple eigenvalue since its algebraic and geometric multiplicities are both $n-r$. On the kernel the coefficient acts as $c_r I$. On the image the adjugate has degree at most $r-1$. Rank zero gives the identity directly.

## 3. A generic generator

Suppose that whenever the system $Lh=0$ has an invertible solution, its solution space is a free right $E$-module of rank one and the generators are exactly the invertible solutions. In our applications the unknown is a map or pair of maps, with right action by composition. For a pair both maps must be invertible.

Put $r=n-\dim E$. For bases $c_j$ of $C$ and $a_j$ of $E$ form

$$
c=\sum_j z^j c_j,\quad a=\sum_j b^j a_j,\quad H(y,c)=\operatorname{adj}_C(y-c).
$$

Here $H$ is the adjugate of multiplication by $y-c$ on the **regular module of $C$**, applied to one. Its value at geometric coordinate $e$ is $\prod_{f\ne e}(y-\lambda_f)$ where $\lambda_f$ is coordinate $f$ of $c$. These are distinct over $\bar k(z)$ because distinct coordinate functions differ on a basis.

Regarding the columns of Section 2 as candidate maps, set

$$
Y=\sum_{j=1}^{\dim E} w^j
\left(\sum_{i=1}^n t^{ij}h_i\right) H(y,c)a c^{j-1}.
$$

The auxiliary parameters are $u,v,z,b,y,t,w$. At every solvable specialization, on $c_r\ne0$ this is a solution and it is generically invertible.

**Proof.** Identify the solution space with the right regular module by any one isomorphism, for this proof only. In a geometric simple factor $M_d$ choose diagonal coordinates supplied by Section 1 and fix one index $e$ there. Specializing $y=\lambda_e$ isolates $e$ up to a common nonzero factor. The expression in this block becomes a sum of rank-one matrices $w^j v_j r_j$ up to that factor. Here $v_j=\sum_i t^{ij} H_i$, with $H_i$ the $e$-th columns of the images of $h_i$. They span the full column space. The row $r_j$ is the $e$-th row of $a$ multiplied by $c^{j-1}$. Each entry of that row of $a$ is a nonzero polynomial in $b$ by surjectivity onto the simple factor after scalar extension. Thus the first $d$ rows are independent by Vandermonde.

The first $d$ columns are also independent. Let $i_1<\cdots<i_d$ be the first independent indices of the $H_i$ selected greedily. In the determinant of $v_1,\ldots,v_d$ the least exponent with a nonzero contribution is $\sum_{\ell=1}^d(d+1-\ell)i_\ell$. The greedy indices are coordinatewise minimal and the strict rearrangement inequality gives the unique minimizing order. The coefficient is a signed nonzero basis determinant. In the full determinant the coefficient at the least possible $w$-degree $1+\cdots+d$ is the product of the two nonzero determinants up to a nonzero factor.

Each simple determinant is therefore a nonzero polynomial **before** specializing $y$. The specializations may differ among blocks. Their product is nonzero since the parameter ring is a domain. Invertibility modulo the radical implies invertibility in the algebra. $\square$

The construction has polynomial degrees in the matrix sizes and entering degrees. Only seven variables are added. Determinants and adjugates admit division-free polynomial-size constructions, so dense coefficients are affordable in a bounded total number of variables. We explicitly impose $c_r\ne0$, the original equations and invertibility of the resulting maps. Thus a wrong rank at a nonsolvable specialization cannot manufacture a solution.

## 4. Determinant coordinates

Suppose $E$ acts on two modules $V,W$. Over $\bar k$, let $m_s=(m_{Vs},m_{Ws})$ count the copies of the natural simple of geometric factor $s$ in composition series. A unit $g$ has determinant pair $\prod_s \det(g_s)^{m_s}$ by multiplication along the series, in coordinatewise power notation. Form the lattice $\Lambda=\sum_s\mathbb Z m_s$ in $\mathbb Z^2$, with **no saturation**. Choose a basis $w_1,\ldots,w_l$ and write $m_s=\sum_j b_{js}w_j$. Define

$$
\rho:E^\times\longrightarrow\mathbb G_m^l,\qquad
\rho_j(g)=\prod_s\det(g_s)^{b_{js}}.
$$

Galois permutes the factors preserving multiplicities and determinants, so the map descends to $k$. It is geometrically a product projection with connected fibers. Indeed a linear section modulo the radical identifies the unit variety with an affine space times the matrix groups. Each matrix group splits as a variety into its special linear group and determinant torus by a diagonal section. Finally the columns of $(b_{js})$ generate $\mathbb Z^l$, so an integral change of torus coordinates makes the map a projection. This description persists under arbitrary base change over $\bar k$. The determinant pair is the monomial map with columns $w_j$ applied to $\rho(g)$.

Compute the lattice without splitting $E$. Restrict each module to $C$ and split it into cyclic modules. Given $v\ne0$, find a $C$-linear retraction onto $Cv$ by linear equations, possible by semisimplicity, and continue on its kernel. Each cyclic piece is $Cz$ for the idempotent $z$ determined by $zv=v$ and $z\,\operatorname{Ann}_C(v)=0$. Refine the partition of one by all the $z,1-z$ from both modules, discarding zero products. At most $\dim C$ pieces survive. For each count how many cyclic summands in each module contain it. This gives the desired pairs, possibly repeated, since every geometric primitive idempotent selects one coordinate in just one simple factor and taking its image is exact. An inverse determinant convention changes the corresponding exponent sign.

A lattice basis in dimension two has polynomially bounded entries here. In rank two the Hermite pivots have product at most the absolute determinant of any two independent generating columns, and the off-diagonal entry is reduced. Rank one uses a primitive direction times a gcd. Coordinates of the columns in these bases are polynomially bounded as well.
