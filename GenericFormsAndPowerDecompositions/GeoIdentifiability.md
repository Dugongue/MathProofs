# Orthogonal identifiability of sums of squares in every fixed dimension for large degrees

Work over the complex numbers. Fix $m\ge2$, and write $R$ for the polynomial ring in $m+1$ variables. For all sufficiently large $d$ depending only on $m$, and **every** $1\le r<2^m$, a general sum of $r$ squares of degree-$d$ forms has just one decomposition up to the action of the complex orthogonal group on the $r$ summands.

This is the full subgeneric range at large degree, by [the secant dimensions](GeoSquares.md) and [the generic power upper bound](https://arxiv.org/abs/1112.1371). For the question of orthogonal identifiability and earlier results see [Ottaviani and Teixeira Turatti](https://arxiv.org/abs/2402.05189). We prove a stronger statement about products with the tangent space. The extra input beyond the secant dimension argument is that triple sums give enough independent cubics to force an associative algebra, and hence a variety of minimal degree.

## 1. Triple sums

Take $2\le r<2^m$ fixed. For a general $r$-dimensional subspace $W\subset R_d$, every subspace $U$ containing $W$ of dimension $a$ with
$$
            \dim U^2\le ra-\binom r2
$$
satisfies
$$
       \dim U^3\ge\binom{r+2}{3}+(a-r)\binom{r+1}{2}.           \tag{1}
$$

To prove this, use the marking argument of [the first Koszul degree](GeoSquares.md), with one change. Include in the finite set of conditions for the marks all spaces defined there using **triple** equalities instead of pair equalities. These are spans of subsets of $e_i+e_j+e_k-e_l-e_s-e_t$ on at most $M$ labels, still a finite collection. For a finite exponent set $A$ with $|A+A|<r|A|$ containing the marks, the same proof gives at least $r$ independent functions preserving every triple equality. Indeed projection modulo the span of the within-hyperplane differences again leaves at most $M$ labels, with the identical rational dimension count. Lifting the coordinate functions and all triple-preserving functions gives a model of affine dimension $h\ge r-1$ with identical triple-sum cardinality.

In that model triangulate with all $a$ points used. On one top simplex the sums of three vertices with repetitions give $\binom{h+3}{3}$ points. Each further vertex first encountered in a traversal through common facets gives at least $\binom{h+2}{2}$ more by using this vertex at least once and filling the other positions with vertices of its simplex. Indeed the average of a triple has unique barycentric support in the triangulation, and no earlier support includes the new vertex. Consequently
$$
              |A+A+A|\ge\binom{h+3}{3}+(a-h-1)\binom{h+2}{2}.
$$
The right side increases weakly up to $h=a-1$, giving the desired bound at $h=r-1$.

After homogenizing the marks, any containing $U$ as above has leading set $A$ satisfying the hypothesis by the bound on $\dim U^2$, since $r\ge2$. The triple leading terms give (1). The existence of a containing $U$ violating (1) while satisfying the quadratic dimension bound is closed in $W$ by the incidence of subspaces and the two rank upper bounds, exactly as in the pair argument. This proves the assertion for general $W$.

## 2. Associativity and minimal degree

For general $W=\langle f_1,\ldots,f_r\rangle$, put
$$
          U=\{a\in R_d:a R_d\subset W R_d\},\qquad a_0=\dim U.
$$
By the two differentiations in [the first Koszul degree](GeoSquares.md),
$$
                U^2=WU,\qquad \dim U^2=r a_0-\binom r2.
$$
These generic conclusions hold on an open, by working first with independent coefficients and then restricting to a constant-rank chart. Extend the basis of $W$ by $u_1,\ldots,u_t$ to one of $U$, so $a_0=r+t$. We shall exclude $t>0$.

All products $f_i f_j$ for $i\le j$ and $f_i u_k$ form a basis of $U^2$, by spanning and the dimension equality. Each $u_j u_k$ thus has a unique expression in them. All formal cubics involving at most one $u$ span $U^3$, by applying these expressions repeatedly. Their number is the right side of (1), so they are independent.

Take $S=\mathbb C[X_1,\ldots,X_r]$ and make the free module
$$
                     S\oplus\bigoplus_{i=1}^t S(-1) z_i
$$
a commutative unital $S$-algebra using the same multiplication expressions, with $X,z$ replacing $f,u$. It is associative. Indeed it suffices to check triples of $z$'s, and the difference of either evaluation reduces to a formal cubic involving at most one $z$. This cubic vanishes on substitution into $R$, so is zero by independence. Denote the algebra by $D$. It is standard graded. Its projective scheme in $\mathbb P^{r+t-1}$ has dimension $r-1$ and degree $t+1$ by the free module description. Every component has that dimension, since $D$ is finite free over $S$ and each minimal prime contracts to zero (nonzero elements of $S$ are nonzerodivisors).

One component contains the image of the rational map given by the forms $f,u$ since these satisfy the defining equations and the image is irreducible. The reduced component spans the ambient projective space by linear independence. Its degree is therefore at least $t+1$, the classical codimension-plus-one bound. It has equality, so is a variety of minimal degree. Use the [Del Pezzo–Bertini classification as recalled by Eisenbud, Green, Hulek and Popescu](https://arxiv.org/abs/math/0404517). The possibilities with positive codimension are a quadric hypersurface, a rational normal scroll including cones, or a Veronese surface possibly with a cone vertex.

## 3. Excluding the three possibilities

Write $N_j=\binom{j+m}{m}$. Our parameter space for the ordered $f_i$ has dimension $rN_d$.

**Quadric.** Here $t=1$. The expression for $u_1^2$ gives, on completing the square, the square of a form outside $W$ equal to a quadratic $Q(f_1,\ldots,f_r)$. The rank of $Q$ is at least two since the polynomial ring is a domain and scalar square roots exist. Restrict to a fixed line. For general $r$ binary forms of degree $d$, no quadratic combination of rank at least two is a square, including zero, once $d$ is large. Indeed fix $Q$ and change basis to put it in the form $f_1 f_2+Q'(f_3,\ldots,f_r)$. For fixed last $r-2$ forms and square root $g$, the equation $f_1 f_2=g^2-Q'$ leaves at most one parameter if the right side is nonzero, by unique factorization. If it is zero there are at most two choices of $g$ for those last forms, and the product equation leaves at most $d+1$ parameters. Thus the bad tuples have dimension at most $(r-1)(d+1)+1$ for fixed $Q$. Varying $Q$ costs at most $\binom{r+1}{2}$ parameters, still leaving positive codimension for large $d$. Restriction onto binary tuples is surjective, a contradiction.

**Scroll.** After a linear change of basis the forms in $U$ consist of $r-1$ strings of lengths $L_j+1$ with $L_j\ge0$ and $\sum L_j=t+1$. In the usual scroll coordinates each string is a multiple of the consecutive degree-$L_j$ monomials in the same two parameters. This includes singleton strings for a cone vertex. Concretely the $2$ by $2$ minors between consecutive pairs in these strings give one common ratio of consecutive forms, as none vanish identically. Write that ratio as $B/A$ with relatively prime homogeneous forms of degree $l$. The ratio is nonconstant by independence. Unique factorization then gives the full list as
$$
                 H_j A^{L_j-i} B^i,\qquad 0\le i\le L_j,
                 \qquad \deg H_j=d-l L_j .
$$
Thus $1\le l\le d$ and $a_0\le (r-1)(d+1)$. For fixed discrete data the number of parameters for the $f_i$, allowing arbitrary linear combinations of the listed forms, is at most
$$
                        2N_l+\sum_j N_{d-l L_j}+r a_0 .
$$
Dividing by $N_d$ gives
$$
                  2\lambda^m+\sum_j(1-\lambda L_j)^m+o(1),
                    \qquad \lambda=l/d,
$$
uniformly since $m\ge2$ and $N_b/N_d=(b/d)^m+O_m(1/d)$ for $0\le b\le d$. If there are at least two positive $L_j$, this is at most $r-3+2(\lambda^m+(1-\lambda)^m)+o(1)\le r-1+o(1)$. Otherwise one $L_j\ge2$, so $\lambda\le1/2$ and the bound is at most $r-1+2^{1-m}+o(1)$. Both are strictly below $r$ uniformly for large $d$. For each $d$ there are only finitely many discrete choices.

**Veronese.** There are six quadratic Veronese coordinates and $r-3$ additional vertex coordinates, since the dimension is $r-1$. Over the fraction field the six form a symmetric rank-one matrix, so are $H A_i A_j$ for three relatively prime forms of one degree $l$, meaning their common gcd is one. Indeed take a column giving the projective direction, cancel its common factor, and use that the gcd of the pair products including the squares is one to see that the multiplier is polynomial. Thus $l\le d/2$. The parameter count is at most
$$
              3N_l+N_{d-2l}+(r-3)N_d+r(r+3).
$$
The ratio to $N_d$ is at most $3/2^m+1+r-3+o(1)<r$. This excludes the final case.

We have proved $U=W$ for general $W$.

## 4. All decompositions

At a general sum $F=\sum_i f_i^2$ the affine tangent space to the closure of these sums is $W R_d$ by generic smoothness and the differential. A general $F$ has a presentation by a tuple in the open used above by constructibility. For **any** presentation $F=\sum_i g_i^2$, varying a single $g_i$ shows $g_i R_d$ lies in that tangent space. Thus all $g_i$ belong to $U=W$. Write $g=Mf$. Independence of the products $f_i f_j$ gives $M^{\mathsf T}M=I$. The case $r=1$ follows directly from the domain property. This proves the theorem.
