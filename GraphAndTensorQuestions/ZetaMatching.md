# Negative coefficients for every fixed rank on matching diagrams

[Joel Brewster Lewis's OPAC-011](https://realopacblog.wordpress.com/2019/09/30/matrix-counting-over-finite-fields/) asks about the reduced rank $r$ count of matrices zero on the inversion diagram of a $321$-avoiding permutation. As written with arbitrary $r$, the proposed nonnegativity fails. The distinction between this formulation and [Lewis and Morales, Conjecture 6.9](https://arxiv.org/pdf/1707.08192#page=24) matters. The latter asks for full rank, using the complementary permutation convention.

For $n\ge 1$ set

$$
w_n=(2,1,4,3,\ldots,2n,2n-1).
$$

Its increasing sequence of two-letter blocks excludes $321$. The only inversions occur within blocks. Its diagram consists of $n$ cells in distinct rows and columns of a $2n$ by $2n$ square. By reordering, these can be taken as the first $n$ diagonal entries. Let $P_{r,n}(q)$ be the number of rank $r$ matrices zero at those entries over $\mathbb F_q$, divided by $(q-1)^r$.

**Theorem.** For every fixed $r\ge 1$ and all sufficiently large $n$, the polynomial $P_{r,n}$ has a negative coefficient. More generally, there is an absolute constant $C$ such that this holds when $n\ge Cr\log(2r)$.

The polynomiality here follows from [Lewis and Morales, Corollary 4.2](https://arxiv.org/pdf/1707.08192#page=13), since the forbidden matching has the NE property. All formulas below are first obtained by counting at prime powers, then interpreted as rational identities by equality on an infinite set.

## Rank one

The two vectors in an outer product have $2q-1$ allowed pairs of entries at each constrained index and $q^2$ at each unconstrained one. Exclude pairs where either vector vanishes, divide by the scalar ambiguity, and apply the rank normalization. This gives

$$
P_{1,n}(q)=\frac{q^{2n}(2q-1)^n-2q^{2n}+1}{(q-1)^2}.
$$

For $n\ge 2$ the coefficient at $q^{3n-3}$ is $2^{n-1}(4-n)$. It is negative starting at $n=5$.

## A rank factorization

Write a rank $r$ matrix as $(x_i\cdot y_j)_{i,j=1}^{2n}$ with $x_i,y_j\in V=\mathbb F_q^r$, each tuple spanning $V$. Every matrix occurs $|\mathrm{GL}_r(q)|$ times, since a choice of basis of the column space determines the factorization. Let $U,W\le V$ have dimensions $u,v$, and let $d$ be the rank of the pairing on $U\times W$. Set

$$
f_d(t)=1+t^{d-1}-t^d
$$

including $f_0(t)=t^{-1}$. The number of orthogonal pairs in $U\times W$ is

$$
q^{u-d}q^v+(q^u-q^{u-d})q^{v-1}
=q^{u+v-1}f_d(q^{-1}).
$$

This identity includes the zero pairing. With the restrictions $x_i\in U$, $y_j\in W$, the $n$ constrained pairs and $n$ unconstrained pairs therefore give

$$
\big(q^{2(u+v)-1}f_d(q^{-1})\big)^n
$$

tuples before imposing spanning.

For a subspace of codimension $a$ the subspace-lattice Möbius weight up to $V$ is $\mu_a=(-1)^a q^{\binom a2}$. Indeed the sum of these weights over subspaces containing a fixed subspace of codimension $b$ is
$\sum_{a=0}^b G_q(b,a) \mu_a=\prod_{i=0}^{b-1}(1-q^i)$, by the finite $q$-binomial theorem. This is the desired spanning indicator. Here $G_q(b,a)$ counts $a$-subspaces of a $b$-space. It is a polynomial with nonnegative coefficients of degree $a(b-a)$, with value $\binom ba$ at $1$, by the recursion
$\displaystyle G_q(b,a)=G_q(b-1,a-1)+q^aG_q(b-1,a)$
for $0<a<b$, with both boundary values $1$.

Put $a=r-u$, $b=r-v$ and $k=a+b$. The sum of the two Möbius weights multiplied together over pairs of subspaces of the given type is

$$
A_{u,v,d}(q)=
\mu_a\mu_b
G_q(r,u)
G_q(a,v-d)
G_q(u,d)
q^{(a-v+d)d}.
\tag{1}
$$

To see this, choose $U$, then $W\cap U^\perp$ of dimension $v-d$ and the image of $W$ of dimension $d$ in $V/U^\perp$. The remaining choices are graphs of maps from that image to $U^\perp/(W\cap U^\perp)$. Only feasible triples are used. In particular $r-k\le d\le r$.

Define $D_r(t)=(1-t)^r\prod_{i=1}^r(1-t^i)$ and $L=(4r-1)n-r^2-r$. The formula $|\mathrm{GL}_r(q)|=q^{r^2}\prod_{i=1}^r(1-q^{-i})$ and the spanning indicators yield

$$
t^L P_{r,n}(1/t)=
\frac{f_r(t)^n+\displaystyle\sum_{k>0}
 A_{u,v,d}(1/t)\big(t^{2k}f_d(t)\big)^n}{D_r(t)}.
\tag{2}
$$

The sum runs over feasible triples with $k>0$. The term outside it is $U=W=V$.

If $P_{r,n}$ has nonnegative coefficients then the absolute value of the left side at any $z$ with $|z|=x>0$ is at most its value at $x$. We will violate this inequality.

## Fixed ranks

For $r\ge 3$ take $x=1/2$ and let $z=x\zeta$ for any nontrivial $(r-1)$st root of unity $\zeta$. Then

$$
|f_r(z)|\ \ge\ 1+x^{r-1}-x^r\operatorname{Re}\zeta
\ >\ f_r(x)>1.
$$

On $|t|=x$ all $|f_d(t)|\le 5/2$ including $d=0$, so $|t^{2k}f_d(t)|\le 5/8$ for $k>0$.

For $r=2$ take $x=2/3$ and $z=ix$. Here $|f_2(z)|^2-f_2(x)^2=2x(x^2+x-1)>0$. Also $f_2(x)=11/9$ and
$|t^{2k}f_d(t)|\le (4/9)(8/3)=32/27<11/9$.

In each case the sum in (2) at either point has exponentially smaller magnitude than its respective leading term for fixed $r$. The denominators are nonzero and independent of $n$. Thus the required inequality fails for sufficiently large $n$.

## A uniform range

For growing $r$ take $x=e^{-1/r}$ and choose an $(r-1)$st root of unity $\zeta$ with argument within $\pi/(r-1)$ of $\pi$. Set $z=x\zeta$ and $H=1+x^{r-1}+x^r$. For all sufficiently large $r$,

$$
|f_r(z)|\ge H-O(r^{-2}),
\qquad
f_r(x)=1+O(r^{-1}).
$$

The first estimate uses the real part and $1-\cos \theta\le\theta^2/2$. As $H$ tends to $1+2/e$, there exists an absolute $0<\rho<1$ such that $f_r(x)\le \rho |f_r(z)|$.

Feasibility and $k>0$ give

$$
|z^{2k}f_d(z)|
\le x^{2k}+x^k(x^{r-1}+x^r)
\le e^{-k/r}H
\le e^{-k/(2r)}|f_r(z)|.
\tag{3}
$$

The last inequality follows from $H/|f_r(z)|\le 1+O(r^{-2})$ and $k\ge1$. At the real point $f_d(x)=1+(1-x)x^{d-1}\le x^{-1}$ for every $d\ge0$, so

$$
x^{2k}f_d(x)\le e^{-k/r}\le e^{-k/r} f_r(x).
$$

For either $t=x$ or $t=z$ there is an absolute $C_0$ such that

$$
|A_{u,v,d}(1/t)|\le \exp(C_0 k\log(2r)).
\tag{4}
$$

Indeed, up to a sign, (1) has nonnegative coefficients and degree $O(rk)$. For the third Gaussian factor use $u-d\le k$, for the second use $a\le k$, and the first has degree $ua$. The two Möbius factors and the final power contribute $O(rk)$ together. Its value in absolute magnitude at $1$ is bounded by $r^a 2^a r^{u-d}$. Evaluating a nonnegative polynomial at $e^{1/r}$ increases this bound by at most $\exp(O(k))$.

There are at most $(r+1)^3$ triples. The bounds above show that the absolute value of the entire sum in (2) at either point is at most

$$
(r+1)^3\max_{1\le k\le2r}
\exp\big(k(C_0\log(2r)-n/(2r))\big)\,|f_r(t)|^n.
$$

For a sufficiently large absolute $C$, when $n\ge Cr\log(2r)$ this is at most $|f_r(t)|^n/4$. Finally,

$$
\frac{|D_r(z)|}{D_r(x)}
\le \left(\frac{2}{1-x}\right)^{2r}
\le (4r)^{2r}.
$$

The ratio of the absolute values in (2) at $z$ and $x$ is consequently at least $\frac35 \rho^{-n}(4r)^{-2r}$, which exceeds $1$ after increasing $C$ if needed. Increasing $C$ once more covers the finitely many small ranks by the fixed-rank proof.

The failure of coefficientwise positivity therefore occurs for arbitrarily large ranks even on the same matching diagrams for which the full-rank sum of OPAC-012 has nonnegative coefficients.
