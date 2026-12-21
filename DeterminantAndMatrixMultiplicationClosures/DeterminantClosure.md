# NP-hardness of membership in the determinant orbit closure

**Theorem.** Given a sparse homogeneous polynomial $F$ of degree $d$ in at most $d^2$ variables with integer coefficients, it is NP-hard to distinguish the following two cases.

* $F$ is the determinant of a $d$ by $d$ matrix of homogeneous linear forms over the rationals.
* $F$ lies outside the complex orbit closure of the size-$d$ determinant, with unused variables appended to the ambient space.

The negative case even rules out coefficientwise limits of affine determinants of size $d$. Thus the same reduction handles minimum exact and border determinantal complexity at the degree threshold. The constructed inputs have polynomially many monomials, with polynomial bit length coefficients. This input convention matters since writing out every zero coefficient at growing degree would not give a polynomial reduction.

The proof uses the linear spaces through zeros of a determinant, as in [Ju, Theorem 1.2](https://arxiv.org/abs/2612.16495). A single extra variable separates all pairs of coordinates by interpolation. A second imposes Boolean consistency. The main issue for sufficiency is that a different choice of truth values uses different matrix positions. Partial fractions allow all these choices to give exactly the same polynomial.

## A constraint preserved under limits

Let $f$ in $N$ variables vanish smoothly at the origin and be a coefficientwise limit of affine determinants of size $d$. Then its zero set contains a linear space through the origin of dimension at least $N-d$.

Indeed choose a line through the origin with simple restricted zero there. The approaching determinants have zeros along that line tending to the origin by continuity of simple roots. At each such zero a nonzero right kernel vector exists. Keeping it in the kernel imposes at most $d$ linear conditions on displacements. Choose subspaces of the claimed dimension and pass to a limit in the Grassmannian. The polynomials vanish on the corresponding translated spaces, hence on the limiting linear space. This argument also applies to algebraic orbit closure since over the complex numbers an orbit is constructible and its Euclidean closure equals its Zariski closure.

## The polynomial

Use a Boolean instance whose clauses each contain three distinct literals on distinct variables and require both truth values to occur. We may use only positive clauses by starting from two-colorability of a three-uniform hypergraph. Alternatively obtain the stated signed version directly from 3-SAT with distinct variables in each clause. Introduce one common variable $b_0$, and for each ordinary clause $(a,b,c)$ require that $(a,b,c,b_0)$ not be monochromatic. Complementing the entire assignment lets us assume $b_0$ false. Replace each four-literal condition by the two conditions on $(a,b,h)$ and $(\neg h,c,b_0)$ with a fresh variable $h$. If the first pair agrees, it determines $h$ and the second test fails precisely when all four agree. If the first pair differs, $h$ can always be chosen. Repeated-variable clauses in the initial 3-SAT problem can be simplified and short clauses padded by a fresh variable with both signs in two clauses, repeating as necessary.

Index both literals of every variable, so there are $r$ indices. Write $\bar i$ for the opposite literal and $\mathcal P$ for the set of opposite pairs. Let $\mathcal T$ contain each clause triple and its simultaneous complement, as a multiset. Assign distinct nonzero integers $\lambda_i=i$ to the indices and define
$$
              d_i=w+\lambda_i t,\qquad
              D_S=\prod_{i\notin S} d_i .
$$
Use coordinates $w,t,u,z$ and $x_i,y_i$ for every literal. Put
$$
 \begin{aligned}
 F={}&zD_\varnothing-\sum_i x_i y_i D_{\{i\}}\\
     &+u\sum_{\{i,j\}\in\mathcal P}x_i x_j D_{\{i,j\}}\\
     &+w\sum_{\{i,j,k\}\in\mathcal T}x_i x_j x_k D_{\{i,j,k\}} .
 \end{aligned}
$$
The degree is $d=r+1$. We can take $r\ge 6$. Each binary product in $w,t$ expands to at most $r+1$ terms with coefficients of $O(r\log r)$ bits, so this polynomial is supplied explicitly in sparse representation.

## Necessity, including the border

Set $w=1$ and all unused variables to zero. The origin of the remaining $N=2r+3$ variables is a smooth zero with tangent hyperplane $z=0$. A limiting representation would give a linear space $U$ of dimension at least $r+2$ there. The quadratic part on this hyperplane forces
$$
                            \sum_i x_i y_i=0
$$
on $U$. Since this split quadratic is nondegenerate in the $2r$ coordinates, the projection $V$ of $U$ to them has dimension at most $r$. Thus equality holds and $U$ contains both the $t$ and $u$ directions, with $U=V\oplus\mathbb C^2$ inside $z=0$.

Set $u=0$ and take the part quadratic in the $V$ variables at arbitrary $t$. It says
$$
                       \sum_i x_i y_i D_{\{i\}}(1,t)=0 .
$$
Evaluating at $t=-1/\lambda_i$ isolates $x_i y_i$. On the linear space $V$ one of these two coordinates must vanish identically for each $i$. Dimension $r$ now forces $V$ to be the coordinate space retaining exactly one per pair.

At $t=0$ the coefficient of $u$ forces at most one of $x_i,x_{\bar i}$ to be retained. The remaining cubic terms forbid retaining all three $x$ coordinates of any triple in $\mathcal T$. There is no cancellation between monomials with positive integer multiplicities.

### Why complementary choices survive a degeneration

One space alone would permit discarding every $x_i$. We show there are two spaces as above making opposite choices at **every** index. This step uses equality in the tangent rank bound.

At the approaching zeros chosen above the gradients are eventually nonzero, so the matrices there have corank one. Translate to those points and identify each tangent hyperplane with the fixed coordinate space of $(t,u,x,y)$ by solving for the linearized $z$ coordinate. These identifications converge to inclusion at $z=0$. In these tangent coordinates, constant row and column operations put each affine pencil in the form
$$
              \begin{pmatrix} I_r+B&l\\ h^{\mathsf T}&0\end{pmatrix}
$$
up to a nonzero scalar on the determinant. Here $B,l,h$ are homogeneous linear. The lower right entry is zero on the tangent space by the derivative formula.

Write $q_\nu,c_\nu$ for the actual terms of degrees two and three of the translated polynomials restricted to their tangents. Up to a common nonzero scalar they are
$$
        -h^{\mathsf T}l,\qquad
        h^{\mathsf T}B l-\operatorname{tr}(B) h^{\mathsf T}l .
$$
Their coefficients converge, even though no boundedness of the normalizing operations is assumed. The limiting quadratic is $-\sum_i x_i y_i$ of rank $2r$. Therefore the approaching quadratic ranks are eventually exactly $2r$, and the entries of $h,l$ are jointly independent. Their common kernel is the two-dimensional radical. The spaces $h=0$ and $l=0$ both lie on the approaching hypersurface in the translated coordinates. Modulo the radical they are complementary maximal isotropic spaces.

Choose a vector in the varying radical tending to the $t$ direction, possible by constant rank. Differentiate $c_\nu$ in this direction, obtaining a quadratic $p_\nu$. It is bilinear between the $h$ and $l$ coordinates by the displayed formula and therefore descends to the same quotient. Identify the quotient with the fixed complement $t=u=0$, valid for large $\nu$. Let $S_\nu$ on the quotient be given by the inverse polar matrix of $q_\nu$ times the polar matrix of $p_\nu$. In the split coordinates the two polar matrices have only off-diagonal blocks. Thus $S_\nu$ preserves the two maximal isotropic spaces and its restrictions there have the same characteristic polynomial, since they are adjoint under the perfect cross pairing.

On the fixed complement, the limiting derivative of the cubic is
$$
                  -\sum_i \left(\sum_{j\ne i}\lambda_j\right)x_i y_i .
$$
Consequently the limiting operator has distinct eigenvalues indexed by $i$, each with the coordinate plane of $x_i,y_i$ as its eigenspace. The spectral projections around disjoint circles enclosing the eigenvalues converge by the resolvent formula. Each has rank two and preserves both approaching spaces, taking rank one on each by equality of the two characteristic polynomials. Pass to limits of the two spaces and these lines. In each limiting plane the two lines are distinct. Indeed the nearby spectral plane has nondegenerate quadratic restriction converging to a nondegenerate binary form, and the two distinct isotropic lines are its two simple projective roots. Such roots cannot collide while the discriminant stays nonzero. Thus on each limiting plane we obtain the two opposite coordinate axes.

Restoring the radical gives two spaces through the limiting point as claimed. The pair conditions now force exactly one retained $x$ coordinate per pair in each space. Declaring the literals retained in the first space true gives a consistent assignment. Neither a triple nor its opposite can be monochromatic, by applying the cubic condition to both spaces.

## Sufficiency by interpolation

Given a satisfying assignment, put $(a_i,b_i)=(x_i,y_i)$ for true literals and $(a_i,b_i)=(y_i,x_i)$ for false literals. Use the homogeneous matrix
$$
                   \begin{pmatrix}
                    \operatorname{diag}(d_i)+C & b\\
                    a^{\mathsf T}&z
                   \end{pmatrix},
$$
where entries of $C$ can be nonzero only from true rows to false columns. Its determinant is
$$
             zD_\varnothing-\sum_i x_i y_i D_{\{i\}}
                 +\sum_{i\ {\rm true},\,j\ {\rm false}} x_i C_{ij} x_j D_{\{i,j\}} .
$$
Indeed the diagonal-scaled correction squares to zero, so the inverse expansion stops after one correction over the rational function field. This is a polynomial identity.

For an opposite pair add $u$ to the corresponding entry with true row. In a triple let $i$ have the minority value and $j,k$ the majority value. Both edges from $i$ to the other two cross the split. Choose rational $\alpha,\beta$ satisfying
$$
                        \alpha d_k+\beta d_j=w ,
$$
possible by distinct slopes. Add $\alpha x_k$ in the position for the pair $i,j$ and $\beta x_j$ for the pair $i,k$, always oriented from true to false. The combined contribution is exactly the prescribed triple term. Contributions add without interaction, proving sufficiency.

A homogeneous linear substitution in the determinant on $d^2$ variables lies in its orbit closure by density of invertible substitutions. Conversely membership would yield affine approximants on the chart by restriction, which the necessity argument excludes in negative cases. This completes the proof.
