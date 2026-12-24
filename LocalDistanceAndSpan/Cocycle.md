# From local distance fits to a fixed Hochschild class

There is a direct route from the [local fit theorem](README.md) to associative algebras and cubic tensors. The matrix in this construction need not have constant rank. We use a pair of individual tensors for a general matrix and a single threshold in the constant-rank case.

## 1. One algebra with three vertices

Let $M$ be an $m$ by $s$ matrix over a field $K$ and $t\in K^m$. Take three vertices $0,1,2$ with their orthogonal idempotents. The remaining basis elements are arrows in the following spaces,
$$
0\to1\quad u,v_1,\ldots,v_s,\qquad
1\to2\quad a,b,\qquad
0\to2\quad c,d_1,\ldots,d_m .
$$
Use left-to-right path multiplication, the usual endpoint actions of the idempotents and the only possibly nonzero products of arrows
$$
ua=ub=c,\qquad v_i a=\sum_j M_{ji}d_j .
$$
The arrow ideal has cube zero and the quotient is $K^3$. Associativity follows from endpoint compatibility and the absence of paths of length three. The algebra $A_M$ has dimension $s+m+7$.

Define the bilinear cochain $\theta_t$ to take $(u,a)$ to $\sum_j t_jd_j$ and all other basis pairs to zero. It is a Hochschild cocycle. In the differential
$$
x\theta(y,z)-\theta(xy,z)+\theta(x,yz)-\theta(x,y)z
$$
all terms vanish on triples of arrows. Inserting a vertex idempotent cancels the terms in pairs by the endpoint actions, and with two or more idempotents every term vanishes.

**Theorem 3.** The map $t\mapsto[\theta_t]$ induces a linear injection
$$
K^m/\operatorname{im}M\hookrightarrow HH^2(A_M,A_M).
$$
In fact this copy of the cokernel has an explicit left inverse.

**Proof.** For any bilinear cochain take the $d$-coordinates of its value on $(u,a)$ minus those on $(u,b)$. For a coboundary $\delta g(x,y)=xg(y)-g(xy)+g(x)y$ the middle terms cancel because $ua=ub$. The terms $ug(a)$ and $ug(b)$ cannot contribute a $d$-coordinate. The result is $M\alpha$, where $\alpha_i$ is the $v_i$-coefficient of $g(u)$. This defines the left inverse modulo the image. Conversely given $\alpha$, take $g(u)=\sum_i\alpha_i v_i$ and set $g$ to zero on every other basis element. Directly $\delta g=\theta_{M\alpha}$, including on pairs with idempotents. This proves the claim for the full Hochschild complex. $\square$

In particular a span program becomes a family of these algebras by taking column $i$ of $M(z)$ to be $\ell_i(z)w_i$. The target and the cocycle stay fixed. Acceptance means **vanishing** of the class. Conversely any family of the displayed form with each column controlled by a single allowed literal gives a span program. The target and all vectors may be placed in dimension $s+1$ by a change of basis in their joint span. Therefore polynomial dimension in this model over the reals is equivalent to the local fit condition of Theorem 1. Real column membership is unchanged by extension to the complex numbers. The [CLIQUE lower bound](Clique.md) applies to this precise model, with the same direction restriction.

## 2. A complete invariant without chosen coordinates

Fix $m,s$ and regard the object as the algebra together with the **cohomology class**, allowing arbitrary algebra isomorphisms carrying one class to the other. The two numbers
$$
\left(\operatorname{rank}M,\ \operatorname{rank}[M\mid t]\right)
$$
classify these objects over any field.

Indeed the arrow ideal is the Jacobson radical $J$, since it is nilpotent and its quotient is semisimple. Its square has dimension $1+\operatorname{rank}M$, intrinsically recovering the first number. The second differs by one precisely when the marked class is nonzero. Both are therefore necessary even for isomorphisms that do not preserve the displayed vertices or arrows.

Conversely, independent basis changes in the spans of the $v_i$ and of the $d_j$ reduce the multiplication matrix to a rectangular identity block of size $r$ with all other entries zero, where $r=\operatorname{rank}M$. They preserve the displayed form of the multiplication and transform the marked vector by the same output change of basis as the matrix. By Theorem 3 the first $r$ coordinates of that vector can now be erased without changing the class. An invertible change among the remaining $d_j$ takes any nonzero remainder to the first unused coordinate and leaves the multiplication matrix fixed. This gives a canonical representative for each pair of numbers. Marking the literal cochain instead of its class would make erasing those first coordinates unjustified.

## 3. An individual tensor comparison

Over $\mathbb C$, put $F_B=z\,x^\top B y$ in disjoint variables for a nonzero matrix $B$ of rank $k$. Its ordinary tensor border rank, taking the symmetric tensor of the cubic, and its symmetric border rank both equal $2k+2$. This is the small Coppersmith–Winograd tensor in changed coordinates. See [Conner, Huang and Landsberg](https://arxiv.org/abs/2009.11391) for the tensor family. Here is the argument.

Discard unused directions, which cannot change either border rank by projection and inclusion. Write $F_B=zq$ where $q$ is nondegenerate in $d=2k$ variables. Choose $d+1$ linear forms $\ell_i$ in them with zero sum and sum of squares $q$. Indeed the coordinate forms together with minus their sum give a nondegenerate form with matrix $I+\mathbf1\mathbf1^\top$, and all such forms are congruent over $\mathbb C$. Now
$$
\frac{\sum_i(z+h\ell_i)^3-(d+1)z^3}{3h^2}\longrightarrow zq .
$$
This proves the upper bound with $d+2$ cubes, allowing complex scalars.

The first flattening has image the $(d+1)$-dimensional space of quadrics $\alpha q+zL$ for linear $L$ in the other variables. If ordinary border rank were at most $d+1$, an approximating sequence of sums of at most $d+1$ simple tensors would eventually have flattening rank exactly $d+1$ by a nonzero minor. Each image would be spanned by rank-one matrices. The images converge to the limiting image by the same nonzero minor. Taking a subsequence of unit rank-one matrices, one from each image, would give a rank-one matrix there. This is impossible. For $\alpha\ne0$ restriction to $z=0$ has rank $d\ge2$, and for $\alpha=0$ every nonzero $zL$ has rank two. This proves the lower bound for ordinary border rank and hence for symmetric border rank.

Take $B=1\oplus M$ and $B'=1\oplus[M\mid t]$. For either border rank convention,
$$
\underline R(F_{B'})-\underline R(F_B)
=2\,\mathbf1_{[\theta_t]\ne0}.
$$
This compares two specified tensors. If $M$ has fixed known rank $r$, only the comparison of $\underline R(F_{B'})$ with $2r+4$ is needed. Without that condition the baseline can vary. In particular the statement about a tensor family $\exists w\ \underline R(T(w))\le r$ cannot in general be evaluated at a chosen $w$. Even $T(w)=w\,e^{\otimes3}$ separates those two assertions at threshold zero.

Thus at fixed matrix dimensions the two border ranks themselves are a complete invariant of the marked algebras over the complex numbers. The classification recovers a vanishing test here because the marked class is part of the object.

## 4. A sharp degree and rank law

Let $z$ consist of $N\ge1$ independent bits. Suppose a polynomial matrix $M(z)$ of entry degree at most $a\ge1$ and a fixed vector $t$ give a nonzero class precisely at $z=0$. Require the rank at zero, $r$, to be maximal on the cube. Then
$$
ar\ge N .
$$
Indeed an $(r+1)$-minor of $[M\mid t]$ nonzero at zero must include the constant column. It vanishes at every other Boolean point and has degree at most $ar$. Multilinear reduction preserves the values and does not raise degree. The unique multilinear polynomial with these values is a nonzero multiple of $\prod_i(1-z_i)$, of degree $N$. Uniqueness follows by induction on the variables using the two restrictions of the last bit.

Equality up to rounding holds with constant rank. Split the bits into $r=\lceil N/a\rceil$ nonempty blocks of size at most $a$ and put $\lambda_i=\prod_{j\text{ in block }i}(1-z_j)$. In dimension $r+1$ use columns
$$
-e_{i-1}+\lambda_i e_i\quad (1\le i\le r),\qquad t=e_0 .
$$
The first $r$ rows are triangular with diagonal $-1$. In the quotient $[e_0]=(\prod_i\lambda_i)[e_r]$ and $[e_r]\ne0$. The algebra has dimension $2r+8$, and the single augmented cubic has border rank $2r+6$ at zero and $2r+4$ everywhere else.

Rank maximality matters. Over the rationals the one-entry matrix $\sum_i z_i$ with target one has the same vanishing pattern but rank zero at the origin. Independence of the bits matters too. Substituting one bit per possible witness into the construction does not give a size lower bound in the length of a succinct instance. The proof concerns the full Boolean cube of independent flags.
