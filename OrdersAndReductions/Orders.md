# Five prime factors in the Koblitz problem with a moving Frobenius interval

Let $E/\mathbb Q$ be a non-CM elliptic curve with positive corrected Koblitz constant $C_E$. At good primes write

$$
N_p=\#E(\mathbb F_p),\qquad 2\sqrt p\cos\theta_p=p+1-N_p,\qquad 0\le\theta_p\le\pi .
$$

Write $\Omega$ for the number of prime factors **with multiplicity** and $P^-$ for the least prime factor.

**Theorem.** Assume the preprint results identified below. Fix $\sigma,\beta\ge0$ with $\sigma+2\beta<1/162$. Let $H=x^{1-\sigma}$ and $w=c x^{-\beta}$ with fixed $c>0$. Let $I$ be any interval of length $w$ lying in a fixed compact subinterval of $(0,\pi)$. Then

$$
\#\left\{x<p\le x+H:
\begin{array}{l}
 p\text{ good},\quad \theta_p\in I,\quad E(\mathbb F_p)\text{ cyclic},\\
 P^-(N_p)\ge x^{5/81},\quad \Omega(N_p)\le5
\end{array}\right\}
\gg \frac{Hw}{(\log x)^2}.
$$

The constant is uniform in the location of $I$ and may depend on the other fixed data. In particular taking $\sigma=\beta=0$ gives a lower bound of the predicted prime-order scale for the five-factor relaxation, even in a fixed sector. We also obtain

$$
\limsup_{x\to\infty}\frac{(\log x)^2}{x}
\#\{p\le x:p\text{ good},\ N_p\text{ prime}\}\le8C_E .
$$

This is partial progress on [ProofAtlas 318](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The prime-order asymptotic remains open here. Compare the eight-factor theorem under GRH of [David and Wu](https://arxiv.org/abs/0812.2860). We use a permutation character to reduce the cost of divisibility conditions and charge extra sieve weight where estimates for squares cease to be effective.

The external hypotheses are [OpenAI, *The arithmetic tensor curve* VII, Theorems 1.1–1.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.pdf) and [VIII, Theorem 18.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.pdf). We use these for symmetric powers tensored with finite-image representations. We do not verify the preprints.

## 1. Uniform prime estimates

For a class function $B$ on the Galois group of $\mathbb Q(E[m])/\mathbb Q$ put

$$
\mathcal L(B)=\sum_\chi |\langle B,\chi\rangle|\chi(1)
$$

over irreducible complex characters, and let $\bar B$ be its group average. This norm is submultiplicative by tensor decomposition. A permutation character has norm its degree. Pullback along a surjection preserves the norm.

Take nonnegative smooth functions $h,b$ bounded by one, supported in $(0,1)$ and positive on some open subintervals. If $I$ starts at $\theta_0$ put $b_I(\theta)=b((\theta-\theta_0)/w)$ and

$$
A_p=(\log p)h((p-x)/H)b_I(\theta_p),\qquad
M=H\int_0^1 h(u)\,du\ \frac2\pi\int_0^\pi b_I(\theta)\sin^2\theta\,d\theta
\asymp Hw .
$$

Uniformly for $m\le x^3$,

$$
\sum_{p\ {\rm good},\ p\nmid m} A_p B(\mathrm{Frob}_p)
=M\bar B+O_E\left(\mathcal L(B)\sqrt x\,w^{-1}\log^2 x\right).
\tag{1}
$$

Constants also allow the fixed test functions and interval parameters. We use geometric Frobenius. The tests below are unchanged on inverting a matrix.

Expand $b_I$ in the orthonormal characters $U_j(\cos\theta)=\sin((j+1)\theta)/\sin\theta$ for Sato–Tate measure. The coefficients are

$$
b_j=\frac2\pi\int_0^\pi b_I(\theta)\sin\theta\sin((j+1)\theta)\,d\theta
\ll_A w(1+jw)^{-A}
$$

for every integer $A>0$, by integration by parts. Thus the series converges absolutely and uniformly. For $\chi$ irreducible of degree $d$, the unitary normalization of $\operatorname{Sym}^j H^1(E)\otimes\chi$ has prime trace $U_j(\cos\theta_p)\chi(\mathrm{Frob}_p)$ away from bad primes and $m$. Use an auxiliary adic realization, identifying algebraic coefficients of the Artin representation with adic numbers. Before normalization this representation is geometric and irreducible. On the kernel of the finite quotient the elliptic monodromy still contains $\mathrm{SL}_2$ by Serre's open image theorem. The symmetric power is absolutely irreducible there, so any submodule comes from a subspace of the multiplicity space, necessarily invariant under the finite quotient. By VIII and VII the normalized function is cuspidal with GRH and tempered local parameters. Only $j=0$, $\chi=1$ gives a pole at one.

Write $r=(j+1)d$. The real gamma parameters in $\Gamma_{\mathbb R}$ notation are nonnegative half-integers (including integers) of size $O(j+1)$ by the infinity type in VIII. The logarithm of the finite conductor is $O_E(r\log(2m))$. Indeed at a rational prime $v$ with valuation $v_v$ the wild inertia of the fixed curve acts trivially beyond a bounded upper break, zero at good primes, and this persists in every symmetric power. The last positive upper break of a local Galois extension of ramification index $e$ is at most $2(1+v_v(e))$. The different exponent is at most $e-1+e v_v(e)$ by the Eisenstein polynomial of a uniformizer over the unramified part. In the derivative the leading term has this valuation and the other nonzero terms have different residues modulo $e$. The different sum over lower groups bounds half the sum of their orders through the last nontrivial group, giving the break estimate by the change of numbering. Thus the Swan conductor of the tensor product is bounded by $r$ times the larger break. The remaining codimension on inertia and monodromy costs at most $r$. Sum over primes of bad reduction and those dividing $m$, using $e\mid [\mathbb Q(E[m]): \mathbb Q]\le m^4$ and summing valuations of this one degree.

For clarity the explicit formula for one character product has error

$$
O_E\big(r\sqrt x\log^2((j+2)x)\big).
$$

Indeed each unit interval about height $t$ contains $O_E(r\log((j+2)x(2+|t|)))$ completed zeros. Take the real logarithmic derivative of the order-one Hadamard product at $2+it$. The functional equation centers the real part on the critical line, so after removing the two possible poles one obtains a sum of positive Poisson kernels. The Euler product costs $O(r)$ there and the gamma derivatives and conductor give the stated bound. More explicitly the real constant in the sum of kernels vanishes by evaluating off the zeros on the critical line, where the pole-cleared completion has zero real logarithmic derivative by reflection.

The Mellin transform of $h((y-x)/H)$ on $-1/4\le a=\Re s\le2$ is $\ll_A Hx^{a-1}(1+|\Im s|H/x)^{-A}$ by integration by parts. In Mellin inversion of the negative logarithmic derivative move the line from 2 to $-1/4$. The horizontal edges vanish along heights avoiding zeros by an inverse power of the height, by the unit-interval count, Hadamard product and rapid decay. On the new line the functional equation, Stirling's formula and absolute convergence at $5/4$ bound the logarithmic derivative by $O_E(r\log((j+2)x(2+|\Im s|)))$. The possible residue at zero costs $O(rH/x)$, and the pole at one gives $H\int h$ for the trivial product only. The zero residues give the asserted error by GRH and the unit-interval count. Higher prime powers and omitted primes cost $O_E(r\sqrt x\log^2 x)$ by temperedness. Summing with $|b_j|$ and then the character coefficients proves (1). The same estimate with $w=1$ holds with angular weight identically one, and the prime cutoff may equally be any fixed smooth compactly supported function of $p/x$ on $(0,\infty)$ for $H=x$.

## 2. The divisibility costs

By Serre's open image theorem choose a fixed squarefree $m_0$ containing all exceptional primes, including 2, so the residual image modulo $m_0$ is independent of the full adelic image away from $m_0$. Indeed the adelic image contains a principal congruence subgroup, and we can take the radical of its level enlarged by 2. At $m_0$ require $(N_p,m_0)=1$, a fixed test $B_0$ of positive average $b_0$ by the corrected constant hypothesis.

For $\ell\nmid m_0$ write $F_\ell(g)$ for the number of fixed nonzero vectors in the standard plane over $\mathbb F_\ell$. Then

$$
1_{\det(1-g)=0}=\frac{F_\ell(g)}{\ell-1}-\ell\,1_{g=1}.
$$

The three possible fixed dimensions verify this directly. The identity indicator has norm one by the regular character. The test therefore has norm at most $2\ell+1$ and average

$$
g(\ell)=\frac1{\ell-1}-\frac{\ell}{|\mathrm{GL}_2(\mathbb F_\ell)|}
=\frac1\ell+O(\ell^{-2}),
$$

by transitivity. Extend $g$ multiplicatively on squarefree numbers prime to $m_0$. As $\det(1-\mathrm{Frob}_p)$ on torsion detects divisibility of $N_p$, (1) gives for such $d\le x^{1/4}$

$$
\sum_{\substack{(N_p,m_0)=1\\d\mid N_p}} A_p
=b_0 M g(d)+O_{E,\epsilon}\left(x^{1/2+\beta}d^{1+\epsilon}\log^2 x\right).
\tag{2}
$$

All prime sums concern good primes. Here $p>x$ exceeds the auxiliary primes for large $x$. As in [Zywina, §2](https://pi.math.cornell.edu/~zywina/papers/KoblitzConj.pdf), the corrected constant gives

$$
b_0 V(z):=b_0\prod_{\substack{\ell<z\\\ell\nmid m_0}}(1-g(\ell))
\sim C_E e^{-\gamma}/\log z
$$

by Mertens' theorem and the factorization of the image. Throughout, $\ell$ denotes a prime.

Put $D=x^{20/81}$, $z=D^{1/4}$. The total error in (2) up to $D$, even with any fixed divisor-function power as weight, is $o(M/\log x)$ since

$$
1/2+\beta+40/81<1-\sigma-\beta .
$$

Choose $\epsilon$ small compared with the strict gap. For squares use the pointwise upper bound

$$
1_{\ell^2\mid N_p}\le
\frac{\#\{\text{primitive vectors fixed modulo }\ell^2\}}{\ell^2-\ell}
+1_{\mathrm{Frob}_p=1\bmod\ell}.
$$

Indeed there is either a point of order $\ell^2$, with all its generators, or a full plane of points of order dividing $\ell$. Primitive means nonzero modulo $\ell$. Transitivity gives an average $O(\ell^{-2})$, and the norm of this majorant is $O(\ell^2)$. Thus

$$
\sum_{z\le\ell<D^{2/3}}\ \sum_{\ell^2\mid N_p} A_p
\ll M/z+x^{1/2+\beta}D^2\log^2 x=o(M/\log x).
\tag{3}
$$

In the remaining range we need two elementary bounds. For $a\ge2$, $\ell\ge L$ and $\ell^a\mid N_p$, write $N_p=b\ell^a\le3x$. For each such value Hasse gives at most $O(\sqrt x)$ possibilities for $p$. Summing over $\ell$ and $b$ gives $O(x^{3/2}L^{1-a})$ pairs. With $(a,L)=(5,D^{2/3})$ or $(4,D^{7/10})$ this is $o(M/\log^2 x)$, since the larger exponent is $3/2-42/81<1-1/162$. Even with the logarithmic weight these exceptions are negligible.

## 3. A weighted lower bound

Use the dimension-one linear sieve with density $g$ and level $D$, in the form of Friedlander and Iwaniec, *Opera de Cribro*, §11.3 and Theorem 11.12 (also [Lemma 2.5 here](https://arxiv.org/pdf/1809.10008)). Its product hypothesis

$$
V(u)/V(v)\le (1+O_E(1/\log u))\log v/\log u,\qquad 2\le u<v
$$

follows from $g(\ell)=1/\ell+O(\ell^{-2})$ and Mertens' theorem. Write $S$ for the sum of $A_p$ over $(N_p,m_0)=1$ with the additional restriction $P^-(N_p)\ge z$. Let $S_\ell$ denote its subsum where $\ell\mid N_p$. Put $t_\ell=\log\ell/\log D$ and $U=5/6$. The lower sieve and upper sieve give

$$
S\ge b_0 M V(z)\frac{2e^\gamma}4 (\log 3-o(1)),
$$

$$
S_\ell\le b_0 M g(\ell)V(z)\frac{2e^\gamma}4
\left(\frac1{1-t_\ell}+o(1)\right)+R_\ell
\qquad (z\le\ell<D^U),
$$

where $\sum |R_\ell|=o(M/\log x)$. Indeed $f(4)=(2e^\gamma/4)\log 3$. For $S_\ell$ use level $D/\ell$ and sieve up to $\min(z,D/\ell)$, which only enlarges the count. The upper sieve parameter is between one and three, so $F(s)=2e^\gamma/s$. Mertens' formula for the changed cutoff gives exactly the displayed factor. All levels and cutoffs are bounded below by fixed positive powers of $x$. The errors from (2) have indices $\ell d\le D$ with $(d,\ell)=1$, repeated at most a divisor-function number of times.

Define $m(t)$ to be 1 for $t<2/3$, 4 for $2/3\le t<7/10$, and 3 above that, including $7/10$. Put $\lambda=6U-\log(3x)/\log D=19/20-o(1)$. Consider

$$
S-\frac1\lambda\sum_{z\le\ell<D^U}m(t_\ell)(U-t_\ell)S_\ell .
\tag{4}
$$

Outside the exceptions already bounded, $m(t_\ell)$ dominates the multiplicity of $\ell$ in $N_p$ over the indicated range. If $\Omega(N_p)\ge6$, the total penalty before division by $\lambda$ is at least

$$
\sum_{\ell^a\parallel N_p} a(U-t_\ell)
=U\Omega(N_p)-\log N_p/\log D\ge\lambda,
$$

since all omitted terms are nonpositive. Thus a positive lower bound for (4) survives on the five-factor set up to negligible exceptions, each having weight at most $A_p$ in (4).

By partial summation using Mertens' theorem, the lower bound for (4) divided by $b_0 M V(z)2e^\gamma/4$ is

$$
\log3-\frac{20}{19}\int_{1/4}^{U}
             \frac{m(t)(U-t)}{t(1-t)}\,dt-o(1).
$$

For an exact positivity check let $J(v)=U\log(U/v)+(1-U)\log((1-U)/(1-v))$, the integral without $m$ from $v$ to $U$. The integral in the display is

$$
J(1/4)+2J(2/3)+\int_{2/3}^{7/10}\frac{U-t}{t(1-t)}\,dt .
$$

The first two terms sum to $\tfrac16\log(5^{15}/(2^{16}3^7))<1$, since $5^3<2^7$, $2^{11}<3^7$ and $2^8<e^6$ by $e>8/3$. The remaining integral is at most $(1/30)(1/6)(100/21)=5/189$. But $\log3>13/12$ by the first two terms of the series for $2\operatorname{arctanh}(1/2)$, and $1+5/189<(19/20)(13/12)$. This gives a strictly positive constant.

## 4. Cyclicity and the prime upper bound

If the sifted group is noncyclic it contains a full plane of $\ell$-torsion for some $\ell\ge z$ with $\ell\ne p$ by Hasse. For $\ell\le x^{1/3}$ the identity test in (1) has norm one and mean $O(\ell^{-4})$. The total weighted contribution is

$$
O_E(M/z^3+x^{1/2+\beta+1/3}\log^2 x)=o(M/\log x).
$$

For larger $\ell$, the Weil pairing gives $p\equiv1\bmod\ell$. Each possible order $b\ell^2\le3x$ then leaves $O(1+\sqrt x/\ell)$ choices of $p$ by Hasse. Summing $O((x/\ell^2)(1+\sqrt x/\ell))$ over $\ell>x^{1/3}$ costs $O(x^{5/6})$ before the logarithmic weight. Removing both exceptional sets and using $A_p\le\log(2x)$ proves the lower bound.

For the upper bound use angular weight one, any smooth nonnegative majorant $h_0$ of the indicator of $[1/2,1]$ with compact support in $(0,\infty)$, and weight $(\log p)h_0(p/x)$. Use (2) with level $D'=x^{1/4-\epsilon}$ and cutoff $z'=\sqrt{D'}$, with fixed small $\epsilon>0$ and a sufficiently small error exponent in (2). For large $x$, prime orders in the support survive both the fixed test and the sieve by Hasse. The upper sieve at $s=2$ gives a count in $(x/2,x]$ of at most

$$
(1+o(1))\frac{C_E x\int h_0}{\log(x/2)\log z'}.
$$

Approach integral $1/2$ by smooth majorants and then let $\epsilon$ decrease to zero. This gives upper constant $4C_E$ on the dyadic interval in units of $x/(\log x)^2$. Summing gives $8C_E$ up to $x$, by geometric domination down to $\sqrt x$ and the trivial bound below. $\square$
