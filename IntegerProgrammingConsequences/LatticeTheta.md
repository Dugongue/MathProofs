# Deterministic theta sums at every Gaussian scale

Let $L$ be an $n$-dimensional lattice in a Euclidean space, with a rational positive definite Gram matrix. Let $x$ be any shift with rational coordinates in the lattice basis. Write

$$
Z(L,x)=\sum_{v\in L+x}e^{-\pi\|v\|^2}.
$$

An arbitrary positive rational squared width can be absorbed into the Gram matrix. Let $B$ denote total input bit length.

**Theorem 1.** For any integer $b\ge1$ there is a deterministic algorithm computing $\log Z(L,x)$ to additive error $2^{-b}$, or $Z(L,x)$ to relative error $2^{-b}$ in scaled binary representation, using

$$
2^{O(n)}(1+b/n)^{n/2}\operatorname{poly}(B,b)
\tag{1}
$$

bit operations. In particular this is single-exponential in dimension even for $b=O(n)$. There is no restriction on the spectrum of the Gram matrix, the shift or the Gaussian width.

In the same time one can approximate the normalized complex sum

$$
\frac1{Z(L,x)}\sum_{v\in L+x}e^{-\pi\|v\|^2}
\exp\!\big(\pi i R(v,v)+2\pi i\,\ell(v)\big)
\tag{2}
$$

to absolute error $2^{-b}$. Here $\ell$ is any rational linear functional and $R$ a rational symmetric bilinear form with $|R(v,v)|\le\|v\|^2$ for all real $v$. Any other fixed constant in that bound is allowed with a corresponding change to the constant in (1). This includes all linear Fourier coefficients of the discrete Gaussian, at arbitrary rational frequencies.

**Theorem 2.** With fair random bits one can sample the exact discrete Gaussian on $L+x$ in expected $2^{O(n)}\operatorname{poly}(B)$ bit operations. The only randomness needed is for the sampling choices. In particular the lattice search and normalization subroutines are deterministic.

For background, [Deconinck et al.](https://arxiv.org/abs/nlin/0206009) study pointwise and uniform approximation of Riemann theta functions. [Barvinok](https://theoryofcomputing.net/articles/v022a009/) gives fully polynomial randomized schemes under spectral hypotheses. The approach here uses the geometric estimates behind [Letwin, Reis and Rothvoss](https://hexagonmath.org/2612.01564v1). We split a lattice at the Gaussian scale and apply Poisson summation only on the dense part. On the remaining quotient, a parity argument bounds the population of shells near the minimum even when the nearest vector has exponentially large length.

## 1. Splitting at the Gaussian scale

Write $\tau(D)$ for the minimum covolume to reciprocal rank over nonzero sublattices of $D$, with $\tau(0)=+\infty$. Duals are intrinsic. We find a primitive $N\subseteq L$ for which

$$
\tau(N^*)\ge c,\qquad \tau(S)\ge c,\qquad
S=P_{(\operatorname{span}N)^\perp}L.
\tag{3}
$$

Use [deterministic dense sublattice search](DeterministicDenseSublattice.md) as an oracle returning a primitive sublattice of normalized covolume at most $C\tau(D)$ in deterministic single-exponential time. Start with $N=0$. Apply the oracle on each nonzero lattice among $S$ and $N^*$.

* If the answer in $S$ has normalized covolume below $1/2$, replace $N$ by the inverse image of that sublattice in $L$.
* If the answer in $N^*$ has normalized covolume below $1/2$, replace $N$ by the annihilator in $N$ of the answer.
* If neither move applies, stop.

Only one move is taken before recomputing. Each preserves primitivity and reduces $\det N$ by a factor at least two, using $\det 0=1$. In the first case covolumes multiply by orthogonal projection. In the second, the quotient by the annihilator is dual to the primitive answer, so the new determinant is the old one times the determinant of the answer. At termination (3) holds with $c=1/(2C)$.

All intermediate primitive sublattices of determinant at most one have polynomial-size descriptions. Indeed in input coordinates the primitive exterior vector has integer minors bounded by $\max(1,\lambda_{\min}^{-n/2})$ where $\lambda_{\min}$ is the least input Gram eigenvalue. At least one minor is nonzero, also giving a lower bound $\min(1,\lambda_{\min}^{n/2})$ on covolume. These bounds have polynomial bit length by determinant and trace. Row reduction using a nonzero minor gives rational span equations of polynomial bit length, and integer normal forms recover a basis for the saturation. Thus there are polynomially many steps and one can recompute quotient and dual bases afresh from polynomial-size data. All orthogonal decompositions can use rational coordinates with rational Gram matrices.

## 2. Counting and enumerating near-minimizers

For every rank-$k$ lattice $D$ with $\tau(D)\ge c$ and every $h\ge0$,

$$
\#\{z\in D : \|z\|^2\le h\}
\le C_1^k(1+h/k)^{k/2}.
\tag{4}
$$

Here and below a dimension-zero factor is one. One proof uses the [coarsening theorem](StableCoarsening.md) on $D^*$ after scaling $D$ to have $\tau(D)=1$. It gives a superlattice of the scaled $D$ of determinant at least $c_1^k$ and Euclidean covering radius at most $C_2\sqrt k$, by dualizing the two bounds in that theorem and using its Euclidean covering estimate. Compare the volumes of the disjoint Voronoi cells of points in the ball with a ball of radius $\sqrt h/c+C_2\sqrt k$, using $\operatorname{vol}(B_2^k)^{1/k}\le C_3/\sqrt k$. This proves (4).

For any translate $D+y$ put $r^2=\min_{z\in D+y}\|z\|^2$. Then

$$
\#\{z\in D+y : \|z\|^2-r^2\le h\}
\le C_4^k(1+h/k)^{k/2}.
\tag{5}
$$

Indeed, split into $2^k$ parity classes modulo $2D$. Two points $z,w$ in the same class have midpoint in $D+y$, so

$$
\|(z-w)/2\|^2=\tfrac12(\|z\|^2+\|w\|^2)-\|(z+w)/2\|^2\le h .
$$

Fixing one point per occupied class injects each class into the ball in (4). The disappearance of $r$ is important for relative precision.

All points counted by (5) can be enumerated in the bound there times $2^{O(k)}\operatorname{poly}(B,\log(2+h))$ for integer $h$, with analogous bit dependence for rational bounds. Use [deterministic Euclidean closest vector](https://doi.org/10.1137/100811970) to compute $r^2$ and to test intersections with the ball in a recursive split into cosets of $2^j D$. At each level there are at most the output size in nonempty cosets. Stop once the minimum distance of the scaled lattice exceeds the diameter of the ball, using a lower bound from the Gram eigenvalues. The number of levels is polynomial in the bit sizes even for very large $r$. Rational Gram forms can be represented by rational Euclidean embeddings via rational diagonalization and expressing positive diagonal entries as sums of rational squares using binary expansion.

In particular, for any fixed $\alpha>0$ and $\Delta(z)=\|z\|^2-r^2$,

$$
\sum_{z\in D+y}e^{-\alpha\Delta(z)}\le C_\alpha^k,\qquad
\sum_{\Delta(z)>h}e^{-\alpha\Delta(z)}
\le C_{\alpha/2}^k e^{-\alpha h/2}.
\tag{6}
$$

For the first estimate split into integer shells, and use $(1+(j+1)/k)^{k/2}\le C_\alpha^k e^{\alpha j/2}$ by maximizing a logarithm minus a linear function. The second follows by splitting the exponent. These estimates also hold with $\|z\|^2$ in place of $\Delta(z)$.

## 3. Partial Poisson summation

Put $U=\operatorname{span}N$, $d=\dim U$, $k=n-d$, and $\mathcal Y=S+P_{U^\perp}x$. Each $y\in\mathcal Y$ has a fiber $y+t_y+N$ with $t_y\in U$ found by lifting a lattice basis. Set $r^2=\min_{y\in\mathcal Y}\|y\|^2$ and $\Delta(y)=\|y\|^2-r^2$. Normalize both the numerator of (2) and $Z$ by multiplying by

$$
(\det N)e^{\pi r^2}.
$$

This factor is kept symbolically. For the positive sum the result is

$$
Z_0=\sum_{y\in\mathcal Y} e^{-\pi\Delta(y)}
(\det N)\sum_{w\in N+t_y}e^{-\pi\|w\|^2}.
$$

There is an absolute $C_5$ with $Z_0\ge e^{-C_5 n}$. By (3) the covering radius of $N$ in $U$ is at most $C_6\sqrt d$, by the same Euclidean covering estimate as in Section 2. In the fiber of a minimizing $y$, the Voronoi cells centered within $(C_6+1)\sqrt d$ cover the radius-$\sqrt d$ ball. The count times $\det N$ is at least its volume, which is at least $2^d$ by the contained cube. Every such term has weight at least $e^{-\pi(C_6+1)^2d}$. The claim is immediate also for $d=0$.

In the twisted sum write $R_U$ for the self-adjoint operator of the restricted bilinear form on $U$ and let $\xi_y\in U$ represent the linear functional $w\mapsto R(y,w)+\ell(w)$. Put $A=I-iR_U$. Separating the phase depending only on $y$, the normalized fiber factor becomes

$$
\begin{aligned}
&(\det N)\sum_{w\in N+t_y}
  \exp(-\pi\langle w,Aw\rangle+2\pi i\langle\xi_y,w\rangle)\\
&\hspace{8mm}=(\det A)^{-1/2}
\sum_{u\in N^*} e^{2\pi i\langle u,t_y\rangle}
\exp\big(-\pi\langle u-\xi_y,A^{-1}(u-\xi_y)\rangle\big).
\end{aligned}
\tag{7}
$$

Pairings are extended bilinearly. This is Poisson summation with the Gaussian Fourier integral obtained by diagonalization and analytic continuation from positive real scalar coefficients in each coordinate. The determinant factor is the product of the scalar inverse square roots continued from the identity. Since $|\det A|\ge1$ and $\operatorname{Re}A^{-1}=(I+R_U^2)^{-1}\succeq I/2$, its magnitude is at most one and the inner terms decay at least as fast as $e^{-\pi\|u-\xi_y\|^2/2}$. The untwisted case takes $A=I,\xi_y=0$.

Retain $\Delta(y)\le h$ and $\|u-\xi_y\|^2\le h$, with $h=C_7(n+b)$ an integer. The omitted absolute mass after normalization is at most $C_8^n e^{-c_2 h}$ by (6) on $S$ and $N^*$, including shifted dual balls with centers depending on $y$. Choose $C_7$ sufficiently large to make this at most $2^{-b-8}e^{-C_5n}$. The same bound applies to the positive calculation.

By (5) and the enumeration procedure the total work up to singly exponential and polynomial factors is at most

$$
(1+h/k)^{k/2}(1+h/d)^{d/2}
\le (1+2h/n)^{n/2}
$$

by weighted arithmetic-geometric mean, with the absent factors omitted in dimension zero. This gives (1).

## 4. Bit arithmetic and normalization

The exponents in the retained terms have rational real and imaginary coefficients multiplying $\pi$. The decaying real parts have magnitude $O(h)$, and phases may be reduced modulo $2$ before multiplication by $\pi$. Lifts, shifts and dual frequencies have polynomial bit length by the bounds on their norms, the input basis inverses and the normal-form computations.

To implement the determinant factor in (7) without a branch ambiguity, use the path $A_j=I-i(j/m)R_U$ with $m=16(n+1)$. Compute $\det A_{j+1}/\det A_j$ exactly by rational complex arithmetic. Each scalar eigenvalue ratio differs from one by at most $1/m$, so each determinant ratio lies in the disk of radius $e^{d/m}-1<1/4$ about one. This also holds along each connecting interval relative to its left endpoint. Multiply the inverse square roots selected by the binomial series about one. The result has the branch in (7). Polynomially many extra guard bits suffice, since there are $O(n)$ factors of bounded magnitude.

Approximate the sums to additional absolute error at most $2^{-b-8}e^{-C_5n}$ by allowing guard bits for the logarithm of the term count. Taylor series on the bounded phases and on the real arguments of size $O(h)$ take polynomial time in $B,b,n$ per term. For example, one may use Machin's formula for $\pi$. Since $Z_0\ge e^{-C_5n}$ and the exact twisted sum after normalization has modulus at most $Z_0$, division gives the required accuracy in (2). For the log mass compute

$$
\log Z_0-\log\det N-\pi r^2 .
$$

Use the rational squared determinant, binary range reduction and the series for $\operatorname{atanh}$ for the logarithms. The extra bits of $\pi$ needed because $r^2$ may be large are polynomial in input length. A mantissa and binary exponent follow by approximating the logarithm in base two to a few extra bits, selecting a nearby integer exponent and exponentiating the bounded residual. The exponent can be exponentially large in magnitude. This proves Theorem 1.

## 5. Exact sampling

First sample successive parity classes. At a node $D+y$ split into $2^n$ translates of $2D$. Choose one according to its Gaussian mass, conditional on the current node. Theorem 1 makes this an exact fair-bit operation in expected single-exponential time. Here are details to account for high precision on rare comparisons.

Lay out the normalized child probabilities consecutively in a fixed order on $[0,1]$. Use a fresh uniform binary real and increase precision one bit at a time until its interval lies strictly inside a certified child interval. Relative mass errors at most $2^{-p-5}$ suffice for cumulative endpoint errors at most $2^{-p-2}$. To use ordinary bounded binary arithmetic, divide all masses by a common power of two comparable with the largest, dropping contributions below $2^{-p-n-8}$ after scaling and allowing that much absolute rounding error per child. The resulting endpoint errors are at most $2^{-p}$ with a fixed number of further guard bits. The probability of requiring more precision at stage $p$ is at most $\min(1,C\,2^{n-p})$, by proximity to endpoints. One may start at $p=4n+10$. Since

$$
(1+p/n)^{n/2}\le e^{p/2},
$$

the expected work from (1), summed against these probabilities, is $2^{O(n)}\operatorname{poly}(B)$ per node. All estimates hold conditionally on the chosen node.

Stop splitting when $D=2^jL$ has $\tau(D)\ge1$. A lower bound from the least singular value of an input basis gives a sufficient polynomially bounded $j$ in advance. The selected translates have polynomial encoding lengths. On this last translate, compute the squared minimum $r^2$ exactly and partition into shells $q\le\Delta(z)<q+1$, $q=0,1,\ldots$. By (5) their populations are at most $C_9^n 2^q$, choosing $C_9$ a sufficiently large power of two since $(1+(q+1)/n)^{n/2}\le e^{(q+1)/2}$.

In one trial choose $q$ with probability $2^{-q-1}$, then a uniform slot among $C_9^n 2^q$ slots. Enumerate the shell in fixed order by (5) and reject vacant slots. For an occupied slot $z$ accept with probability

$$
2^{2q}e^{-\pi\Delta(z)}\le1.
$$

Comparison with a fresh random binary real using increasing precision takes expected polynomial time in the bit data and $q$, by the same interval argument for one endpoint. Thus each point has one-trial output probability exactly $e^{-\pi\Delta(z)}/(2C_9^n)$. A minimizer alone gives success probability at least $1/(2C_9^n)$. Expected enumeration work per trial is singly exponential, by (5) and $\sum_{q\ge0}2^{-q}e^{q/2}\operatorname{poly}(q)<\infty$. Repeat independently until acceptance. The conditional law in the selected translate is exact, and the preliminary parity choices were exact. This proves Theorem 2.
