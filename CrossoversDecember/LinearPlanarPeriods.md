# An effective linear period bound for planar integer convolution

**Theorem.** Given finitely many finitely supported integer kernels $f_i$ on $\mathbb Z^2$, one can compute a positive integer $C$ from the kernels alone such that for every $N\ge1$ and every collection of $N\mathbb Z^2$-periodic integer targets $g_i$,
$$
f_i*a=g_i\quad\text{for every }i
$$
has a bounded integer solution if and only if it has a $CN\mathbb Z^2$-periodic integer solution.

There is one common unknown with no prescribed bound or sign. Linear order in $N$ is best possible already for the identity kernel. In particular a single integer linear system on at most $C^2 N^2$ sites suffices for arbitrary input tables. This is a quantitative result for the unrestricted integer question of [Greenfeld and Tao, Question 1.11](https://arxiv.org/abs/2505.06757).

The proof uses an integral interpolation property of unions of translated subtori in dimension two. On a new line the earlier nonparallel lines use only a fixed finite set of frequencies. Correcting at those frequencies costs a fixed integer, independent of the grid. Grouping parallel lines together then leaves an additive extension problem on a finitely generated abelian group.

## 1. From a bounded solution to a periodic character

Let $R_0=\mathbb Z[x^{\pm1},y^{\pm1}]$, writing $X^v=x^{v_1}y^{v_2}$ for the shift $a(u)\mapsto a(u+v)$. The symbols are $F_i=\sum_v f_i(v) X^{-v}$. If all vanish the claim is immediate. Let $V$ be their common zero set in the complex torus.

Form the finite union $U$ of torsion cosets covering all torsion points in $V$ and contained in $V$. Here are the algorithm and its justification. Partition the terms of every nonzero equation into blocks. In each block prescribe each monomial's ratio to the first by a root of unity of order dividing the product of the primes at most the block size. Keep the choices giving zero weighted sum with the corresponding integer coefficients. Solve the resulting monomial equations simultaneously by Smith normal form. The union over all choices is $U$.

Indeed at a torsion point each equation splits into minimal vanishing subsums. The ratio bound is Mann's theorem. To recall the argument, normalize one monomial to one, let $m$ be the least common multiple of the orders, and for $p^e$ exactly dividing $m$ group the powers of a primitive $p^e$th root by their exponents modulo $p$. The coefficients lie in the field of $(m/p)$th roots. For $e>1$ the extension degree is $p$, so every group sum vanishes separately. Minimality would force a single exponent class, necessarily zero, contrary to the choice of $m$. For $e=1$ the only relation up to scale is the all-ones relation and all groups must occur by the same minimality argument. This proves the bound.

The union is Galois stable, since it equals the Zariski closure of the torsion points in $V$. It contains every torsion coset in $V$ by density. Since $V$ is proper in the two-dimensional torus, after removing repetitions and contained pieces, $U$ consists of lines
$$
X^{v_j}=\zeta_j,\quad 1\le j\le s,
$$
with $v_j$ primitive and $\zeta_j$ roots of unity, and finitely many isolated torsion points. Use a common orientation for parallel lines. Let $J_0$ be the ideal in $R_0$ of polynomials vanishing on $U$.

Suppose there is a bounded integer solution. Averaging translates by $N\mathbb Z^2$ over growing boxes and taking a pointwise convergent subsequence gives a real periodic solution by the boundary estimate. The finite system then has an $N$-periodic rational solution $b$. We claim
$$
(Pb)(0)\in\mathbb Z\qquad(P\in J_0).
$$

To verify this put $h=D(a-b)$ for a denominator $D$. This bounded integer function satisfies $F_i h=0$. Choose $q$ divisible by all primes up to $\max_i\|f_i\|_1\|h\|_\infty$. Then $F_i(X^{1+kq})h=0$ for every $k\ge0$, where both variables are raised to the displayed power. Indeed for a prime larger than the bound, the $p$th power of the annihilating operator gives its $p$-dilation modulo $p$ by Frobenius. The resulting values have absolute value less than $p$, so are zero. Iterate over the prime factors of $1+kq$.

Give the compact shift orbit closure of $h$ a shift-invariant probability measure by a weak limit of empirical box averages. Every configuration $z$ there satisfies the dilated equations and obeys $z(v)/D\equiv-b(v+u)$ modulo integers for all $v$ with some single phase $u$ modulo $N$, by closedness of the finite union of alternatives. The joint spectral measure of the coordinate observable $z\mapsto z(0)$ for the two unitary shifts is carried by the common zero set of the dilations. At such a zero $\alpha$, group each symbol's monomials $X^v$ by the values of $\alpha^{qv}$. The equations in $k$ form a Vandermonde system, so each group cancels separately. Fixing the ratios within each group at their values at $\alpha$ cuts out torsion cosets contained in $V$, since those ratios are $q$th roots of unity. Thus the spectral measure is carried by $U$.

Consequently every $P\in J_0$ annihilates the observable. By countability there is a single configuration $z$ satisfying $(Pz)(0)=0$ for all such $P$. Divide by $D$ and use its phase $u$, observing that $X^u J_0=J_0$. This proves the claim.

## 2. Uniform torsion on the grid

Fix $H$ divisible by all orders of the $\zeta_j$, by both coordinate orders of every isolated point and every intersection point of two nonparallel lines, and by each nonzero absolute determinant of two directions. All these data are computable. Use $R=\mathcal O[x^{\pm1},y^{\pm1}]$ with $\mathcal O=\mathbb Z[\mu_H]$, and let $J$ be the ideal of $U$ in $R$. Put $A=R/J$ and $I_n=(x^n-1,y^n-1)$, where $n=HN$.

We have $J=\mathcal O J_0$. Indeed applying Galois automorphisms to the coefficients of any member of $J$ preserves vanishing on $U$. Expanding in an integral power basis of the cyclotomic ring and inverting the matrix of embeddings over the cyclotomic field shows that each integer Laurent coefficient polynomial in this expansion vanishes on $U$. Thus the character
$$
[P]\mapsto -(Pb)(0)\pmod{\mathbb Z}
$$
of $R_0/J_0$ extends to one on $A$ by applying it to the coefficient of the first basis element $1$. Denote it by $\chi$. It kills $I_n A$.

Let $K$ denote the fraction field of $\mathcal O$. We prove that the integer torsion of $A/I_n A$ is killed by the fixed integer
$$
E=H^{2s}.
$$
A representative $P$ of a torsion element vanishes at every grid point in $U\cap\mu_n^2$ by evaluation. We show $EP\in J+I_n$ for any such polynomial.

Set $D_j=X^{v_j}-\zeta_j$ and $L_j=D_1\cdots D_j$, $L_0=1$. Work in the grid ring $R_n=R/I_n$, free over $\mathcal O$ with monomial basis. We show inductively that
$$
H^{2j}P\in L_j R_n.
$$
Suppose $H^{2j-2}P=L_{j-1}B$ in $R_n$. Use unimodular monomial coordinates $u=X^{v_j},t$ and reduce modulo $D_j$, giving $\overline B\in\mathcal O[t^{\pm1}]/(t^n-1)$. On this line, the product $\overline L_{j-1}\overline B$ vanishes everywhere on the grid. Therefore the only possible nonzero values of $\overline B$ occur at intersections with previous nonparallel lines. These have $t$-coordinates of order dividing $H$. Parallel lines have distinct constants.

Write $e_\omega(t)=\sum_{a=0}^{n-1}\omega^{-a}t^a$ for $\omega^H=1$. By finite Fourier inversion $\overline B$ is a combination of the $e_\omega$ for the indicated intersection frequencies over $K$. Its coefficients as a polynomial modulo $t^n-1$ are therefore $H$-periodic in their index. Fourier inversion on the first $H$ coefficients shows that $H\overline B$ is an $\mathcal O$-linear combination of those $e_\omega$.

We now lift the individual frequency vectors after one more factor of $H$. For an intersection with the earlier line $i$ write $X^{v_i}=u^a t^b$ and $k=|b|>0$. Then $k\mid H$, and $\zeta_j^a\omega^b=\zeta_i$. In $R_n$ the element
$$
S_i=\sum_{m=0}^{n-1}(X^{v_i}/\zeta_i)^m
$$
is killed by $D_i$. Its restriction to $u=\zeta_j$ equals
$$
k\sum_{m=0}^{n/k-1}(t/\omega)^{km}.
$$
Thus $k e_\omega$ lifts to an element killed by $L_{j-1}$ by multiplying $S_i$ by $\sum_{a=0}^{k-1}(t/\omega)^a$.

Since $k\mid H$, there is consequently a $T\in R_n$ with $L_{j-1}T=0$ restricting to $H^2\overline B$. Now $H^2B-T$ belongs to $D_jR_n$, proving the inductive step.

Finally write $EP=L_s B'$ on the grid and lift $B'$ arbitrarily to $R$. At the isolated points, which lie on the grid, $L_s B'$ vanishes because $P$ does. It vanishes identically on the lines. Thus $L_s B'\in J$ and $EP\in J+I_n$, proving the torsion assertion.

## 3. Grouping parallel lines and computing a finite obstruction

Group the lines into parallel classes. For each class take the ideal generated by the product of its $D_j$, and for each isolated point its evaluation ideal. Denote the resulting ideals by $K_1,\ldots,K_m$. Their intersection is $J$. Indeed the ideal of a line is its principal binomial ideal by unimodular coordinates, and the distinct prime generators in one parallel class divide a polynomial simultaneously exactly when their product does. Form
$$
A\ \hookrightarrow\ B=\bigoplus_{i=1}^m R/K_i,\qquad Q=B/A
$$
using the diagonal map. The empty union has $A=B=0$.

For every multiple $M$ of $H$, $B/I_M B$ is free abelian of finite rank. The isolated summands give $\mathcal O$. In coordinates adapted to a parallel class its summand is
$$
\mathcal O[u,t]/\left(\prod_{j\text{ in class}}(u-\zeta_j),\ t^M-1\right),
$$
since the first monic polynomial divides $u^M-1$ in $\mathcal O[u]$ and the variables are invertible. Unimodular changes of coordinates preserve $I_M$.

We next show that both $x^H-1$ and $y^H-1$ to a fixed computable power $l$ kill $Q$. For two nonparallel individual lines, their sum ideal contains $x^H-1$ and $y^H-1$. In fact, in the quotient of $R$ by both equations the monomials in the lattice generated by the two directions are fixed roots of unity. Both $H$ times the coordinate vectors lie in that lattice by the determinant condition, and their monomials are one by evaluation at an intersection point. A pair involving an isolated point has the same containment by the choice of $H$.

For any two distinct groups $i,j$, multiply these individual containments over all pairs of their members. Each expanded term lies in $K_i$ or $K_j$. Indeed either every member of group $i$ supplies its ideal in some chosen factor, or one missing member forces every member of $j$ to supply its ideal. Thus for $z=x^H-1$ or $y^H-1$ we have $z^{m_i m_j}\in K_i+K_j$, where $m_i$ counts members of group $i$, with a singleton for a point. Multiplying over $j\ne i$ shows
$$
z^l\in K_i+\bigcap_{j\ne i}K_j
$$
for all $i$, with $l=(1+\sum_i m_i)^2$ sufficient. Hence $z^l$ times a vector supported in the $i$th summand lies in the diagonal image. This proves the claim.

Consequently $Q$ is a finitely generated abelian group with a computable presentation. Reduce its displayed cokernel presentation over
$$
R/\big((x^H-1)^l,(y^H-1)^l\big),
$$
which is finite free over $\mathbb Z$ by monicity and the unit constant terms. Right exactness and the annihilators just proved give precisely $Q$. Use the integral power basis and Smith normal form to obtain a positive integer $e$ annihilating its integer torsion, taking $e=1$ if none.

## 4. Lifting with linear period

Decompose the character of the finitely generated abelian group $A/I_n A$ as the sum of a character on its free part lifted to $\mathbb Q$ and reduced modulo one, and a character on its torsion part. Pull back to $A$ to write $\chi=\lambda_0\bmod\mathbb Z+\chi_1$. Both terms kill $I_n A$ and $E\chi_1=0$.

We have $A\cap eEB\subseteq EA$, since an element $b'\in B$ with $eEb'\in A$ has torsion image in $Q$, hence $eb'\in A$. Thus $\chi_1$ extends to a character $\psi$ of $B$ killed by $eE$, by extending from the image of $A$ in $B/eEB$ using divisibility of $\mathbb Q/\mathbb Z$.

For $w=x^n-1$ or $y^n-1$ we know $w^lB\subseteq A$ because $H\mid n$. Therefore $\psi$ kills $w^{l+1}B$, since it kills $wA$. Put $k=l!\,eE$ and $M=kn$. In the expansion
$$
(1+w)^k-1=\sum_{j=1}^k\binom{k}{j} w^j
$$
the coefficients for $1\le j\le l$ are divisible by $eE$ by $\binom{k}{j}=(k/j)\binom{k-1}{j-1}$. Hence $\psi$ kills $I_M B$. The quotient $B/I_M B$ is free abelian by Section 3, so lifting values on a basis gives a rational additive functional $\lambda_1$ on $B$ reducing to $\psi$ and killing $I_M B$.

Use $\theta$ for the diagonal map to $B$. Then
$$
a'(v)=b(v)+\lambda_0([X^v])+\lambda_1(\theta(X^v))
$$
is integral by the defining values of $\chi$, and $M$-periodic. Both corrections solve all homogeneous equations because each symbol $F_i$ belongs to $J$. This proves the theorem with the computable multiplier
$$
C=H\, l!\, e\, H^{2s}.
$$
$\square$
