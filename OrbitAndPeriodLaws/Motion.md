# A sharp threshold for prime lifts of periodic doubling and tripling orbits

Fix any finite orbit on the circle under doubling and tripling. Lift its denominator from $q$ to $pq$, with $p$ a prime in $[X,2X]$. How uniformly can the lifted points be distributed, even after conditioning on a particular point of the original orbit?

Assume the generalized Riemann hypothesis for Dedekind zeta functions. If the original orbit has at most $\exp(Y)$ points, the smallest possible geometric mean of the conditional orbit sizes is of order $X/Y$ for $2\le Y\le X^{1/3}$. The nearly square-root bound $p^{-1/2+o(1)}$ for conditional interval discrepancy holds for almost all primes, uniformly in the choice of original orbit and in every fiber, **exactly when** $\log Y=o(\log X)$, with the quantifiers below.

This is an informal partial result on [ProofAtlas problem 385](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json), the Bourgain–Lindenstrauss equidistribution problem. It gives equidistribution for prime lifts in the indicated range. The lower bound concerns conditional discrepancy. It gives no counterexample for the full orbit. The only input needed from the December 31 release is the trivial rank-one case over every number field of [OpenAI, The arithmetic tensor curve VII, Theorem 1.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VII/paper.pdf). We retain this as a hypothesis. Section 5 uses a further result from September for an exact limiting frequency.

## 1. The statements

For $(q,6)=1$ write $H(q)=\langle 2,3\rangle\subset(\mathbb Z/q)^\times$, $h(q)=|H(q)|$, with $h(1)=1$. The finite ergodic probabilities are uniform on $aH(q)/q$ modulo one with $(a,q)=1$. Indeed the two maps permute any finite invariant support, so every point is periodic under each, hence rational with denominator prime to six. Ergodicity gives one orbit and uniform weights. See also [Burton and Panangaden](https://arxiv.org/abs/2410.22701).

Use the subgroup

$$
K(q,p)=\{2^u3^v\bmod p : (u,v)\in\mathbb Z^2,\quad 2^u3^v=1\bmod q\},
\qquad J(q,p)=|K(q,p)|.
$$

For $p\nmid q$, the map $x\mapsto px$ takes a lifted orbit of denominator $pq$ onto its base orbit. Each fiber has $J(q,p)$ points since the kernel of reduction $H(pq)\to H(q)$ identifies with $K(q,p)$. Given the residue of the numerator modulo $q$, the numerator modulo $p$ is uniform on a multiplicative coset of $K(q,p)$. By the Chinese remainder theorem the conditional circle law is a translate of the uniform law on $bK(q,p)/p$ for some $b\in\mathbb F_p^\times$. Every such coset can occur by varying the lifted numerator with the base residue fixed.

For $p\mid q$ the defined group is trivial. We count $J=1$ in the mean as a convention for those primes and make no statement identifying it with a fiber at a repeated prime. Write $\mathbb E_X$ for uniform averaging over primes in $[X,2X]$. All logarithms are natural.

**Theorem 1.** For $2\le Y\le X^{1/3}$ put

$$
L_Y(p)=\sum_{\substack{\ell\mid p-1,\ \ell\text{ prime}\\ \ell\le Y}}\log\ell,\qquad
D_q(p)=\log\frac{p-1}{J(q,p)}.
$$

Uniformly for $h(q)\le e^Y$ we have

$$
\mathbb E_X(D_q-L_Y)_+=O(1).
$$

There exists a single $q$ with $\log q\le Y$, $(q,6)=1$, for which $\mathbb E_X|D_q-L_Y|=O(1)$. In particular

$$
\min_{\substack{(q,6)=1\\ h(q)\le e^Y}}\mathbb E_X\log J(q,p)
=\log(X/Y)+O(1).
$$

The same formula holds with the stronger restriction $q\le e^Y$ in place of $h(q)\le e^Y$. The minimum exists since $q$ divides $2^{h(q)}-1$.

**Theorem 2.** For $p\nmid q$ let $\Delta(q,p)$ be the supremum, over all lifted numerators, all base points and all arcs $I$ of the circle, of the absolute difference between the conditional probability of $I$ and its normalized length. For any function $Y=Y(X)\ge2$ the following are equivalent.

1. $\log Y=o(\log X)$.
2. For each $\epsilon>0$, uniformly in all $q$ with $(q,6)=1$ and $h(q)\le e^Y$, the proportion among primes in $[X,2X]$ for which either $p\mid q$ or $\Delta(q,p)>p^{-1/2+\epsilon}$ tends to zero.

The exceptional set can depend on $q$. In the converse, the proportion failing the discrepancy bound itself is bounded away from zero along a subsequence, with $p\nmid q$ and even with $q\le e^Y$. Under condition 1 the full lifted orbit obeys the same discrepancy bound outside the indicated exceptional set, by averaging over the fibers.

## 2. Estimates for prime divisors of the index

We use the following consequence of the GRH prime ideal theorem. For a Galois field $E/\mathbb Q$ of degree $n$, absolute discriminant $d_E$, the number of rational primes in $[X,2X]$ splitting completely in $E$ is

$$
\frac{\operatorname{Li}(2X)-\operatorname{Li}(X)}{n}
+O\left(\sqrt X\left(\frac{\log d_E}{n}+\log X\right)+\#\{\text{ramified primes}\}\right).
$$

Indeed count prime ideals by the [prime ideal theorem of Grenié and Molteni](https://sites.unimi.it/molteni/research/papers-pdf/33-molteni-Explicit_versions_of_the_prime_ideal_theorem_for_Dedekind_zeta_functions_under_GRH.pdf), using partial summation. Prime ideals of higher residue degree lie above primes at most $\sqrt{2X}$, with at most $n$ ideals above each. After division by $n$, unramified degree-one ideals count exactly the completely split primes. In the fields used below $\log d_E/n=O(\log X)$ and the number of ramified primes is bounded. Thus the error in the splitting **proportion** is $O(X^{-1/2}\log^2 X)$, using also the estimate for $\mathbb Q$.

For cyclotomic fields of prime power conductor $m\le 2X$ this gives

$$
\Pr_X(m\mid p-1)=\frac1{\varphi(m)}+O(X^{-1/2}\log^2 X).
$$

Consequently $\mathbb E_X L_Y=\log Y+O(1)$ for $Y\le X^{1/3}$ by the prime Mertens estimate $\sum_{\ell\le Y}\log\ell/(\ell-1)=\log Y+O(1)$.

Repeated prime factors cost bounded mean logarithm. More precisely,

$$
\mathbb E_X\sum_{\substack{\ell^j\mid p-1\\ j\ge2}}\log\ell=O(1),
$$

where throughout $\ell$ ranges over primes. For $\ell^j\le X^{1/4}$ use the cyclotomic estimate and convergence of $\sum_{\ell,j\ge2}\log\ell/\varphi(\ell^j)$. Above that cutoff the elementary bound for the proportion is $O(\log X/\ell^j)$ by counting integers in the progression. The tail is $O(X^{-1/16}\log X)$ since $\sum_{\ell,j\ge2}\log\ell/(\ell^j)^{3/4}$ converges.

We next show

$$
\mathbb E_X\log\frac{p-1}{h(p)}=O(1).
\tag{1}
$$

For primes $\ell\ge5$ set
$F_\ell=\mathbb Q(\zeta_\ell)$,
$E_\ell=F_\ell(2^{1/\ell},3^{1/\ell})$.
The degree over $F_\ell$ is $\ell^2$ by Kummer theory, since valuations above 2 and 3 show the two independent classes modulo $\ell$th powers. The cyclotomic field is unramified at both primes. Equivalently, adjoining the first radical gives degree $\ell$ by Eisenstein at 2 and is unramified above 3 by the polynomial discriminant, so the second radical has degree $\ell$ by Eisenstein at 3. The extension over $F_\ell$ acts by all independent multiplications of the radicals by $\ell$th roots of unity. The tower discriminant formula, bounding each relative discriminant by the discriminant of $T^\ell-a$ for $a=2,3$, gives $\log d_{E_\ell}/[E_\ell: \mathbb Q]=O(\log\ell)$, with ramification confined to $2,3,\ell$.

For $\ell\le X^{2/5}$, divisibility of $(p-1)/h(p)$ by $\ell$ means $p=1\bmod\ell$ and both 2 and 3 are $\ell$th powers modulo $p$, exactly complete splitting in $E_\ell$. The expected sum of the logarithms of these distinct prime divisors is bounded by

$$
O(1)+\sum_{5\le\ell\le X^{2/5}}\log\ell
\left(\frac1{\ell^2(\ell-1)}+O(X^{-1/2}\log^2 X)\right)=O(1),
$$

where $2,3$ cost a constant. If there is a divisor prime larger than $X^{2/5}$, then $h(p)\le 2X^{3/5}$. In this case two distinct products $2^a3^b$ with $0\le a,b\le \lceil2X^{3/10}\rceil$ agree modulo $p$. Cancelling gives divisibility by $p$ of a nonzero integer

$$
2^{u_+}3^{v_+}-2^{u_-}3^{v_-},\qquad
|u|,|v|\le\lceil2X^{3/10}\rceil ,
$$

where positive and negative parts are nonnegative. There are $O(X^{3/5})$ possible nonzero exponent pairs, each integer having logarithmic absolute size $O(X^{3/10})$. Their product has at most $O(X^{9/10}/\log X)$ prime factors in the interval. Even charging $\log(2X)$ for each exceptional prime costs bounded mean. Together with the repeated-factor estimate this proves (1).

## 3. Upper bound and simultaneous construction

The homomorphism from $\mathbb Z^2$ to $H(p)/K(q,p)$ factors through $H(q)$. Hence

$$
D_q(p)\le\log\frac{p-1}{h(p)}+\log\gcd(h(q),p-1).
$$

Beyond $L_Y$, the second term costs bounded mean for repeated factors. Distinct primes $Y<\ell\le X^{2/5}$ dividing $h(q)$ cost at most

$$
\sum_{\substack{\ell\mid h(q)\\Y<\ell\le X^{2/5}}}
\frac{\log\ell}{\ell-1}+O(X^{-1/2}\log^2 X\cdot Y)=O(1)
$$

since $\sum_{\ell\mid h(q)}\log\ell\le Y$. Those above $X^{2/5}$ cost $O(Y\log X/X^{2/5})$ by the elementary progression bound. This proves the positive-part assertion.

For the reverse direction we need a modulus that forces both exponents in any relation to be multiples of many prescribed primes. For each $\ell\ge5$, apply [Bach and Sorenson, Theorem 3.1](https://digitalcommons.butler.edu/facsch_papers/1121/) to the abelian extension $E_\ell/F_\ell$. Choose a degree-one prime of $F_\ell$ for each of the two automorphisms multiplying one radical by $\zeta_\ell$ and fixing the other. They can be taken unramified over $\mathbb Q$ and of norms at most

$$
O((\log d_{E_\ell}+[E_\ell: \mathbb Q])^2)=\ell^{O(1)}.
$$

Write $r_\ell,s_\ell$ for their rational primes. They are $1\bmod\ell$ by residue degree one and avoid $2,3$. At the first prime, reduction of the Frobenius identities gives $2^{(r_\ell-1)/\ell}$ of order $\ell$ and $3^{(r_\ell-1)/\ell}=1$ modulo $r_\ell$. The analogous identities with the roles exchanged hold modulo $s_\ell$. Thus

$$
2^u3^v=1\bmod r_\ell s_\ell
\quad\Longrightarrow\quad
\ell\mid u,\quad\ell\mid v .
$$

Take $q$ to be the product of these rational primes for $5\le\ell\le cY$. An absolute $c>0$ sufficiently small ensures $\log q\le Y$ by the bound $\sum_{\ell\le t}\log\ell=O(t)$. Empty products are allowed. Every element of $K(q,p)$ is then an $\ell$th power for all these $\ell$. Each such $\ell$ dividing $p-1$ therefore divides the index of $K(q,p)$ in the cyclic group $\mathbb F_p^\times$. Their product divides that index as well. The loss from removing $2,3$ and the range $cY<\ell\le Y$ in $L_Y$ has bounded mean by the cyclotomic estimate. This proves the absolute-error assertion of Theorem 1. The formulas for the minima follow on averaging and using $\mathbb E_X L_Y=\log Y+O(1)$.

## 4. From fiber sizes to discrepancy

Let $K\subset\mathbb F_p^\times$ have order $J$. For each $t\ne0\bmod p$,

$$
\left|\sum_{z\in K}e^{2\pi i t z/p}\right|\le\sqrt p .
$$

Indeed summing the squared absolute values over all frequencies gives $pJ$ by orthogonality, and each nonzero-frequency value repeats on a coset of size $J$. The finite Fourier expansion of an interval of consecutive residues has sum of absolute normalized coefficients $O(\log p)$, by the geometric series bound $O(1/\min(t,p-t))$ for $1\le t<p$. Comparing the uniform grid to arc length adds $O(1/p)$. Thus

$$
\Delta(q,p)\ll \frac{\sqrt p\log p}{J(q,p)}+\frac1p .
$$

If $\log Y=o(\log X)$, Theorem 1 gives $\mathbb E_X D_q=o(\log X)$ uniformly. Markov's inequality gives the required upper bound outside a proportion tending to zero. This also excludes primes dividing $q$, where $D_q=\log(p-1)$.

Conversely if condition 1 fails, pass to a subsequence on which $Y\ge X^\alpha$ for some fixed $0<\alpha\le1/3$. Use the constructed $q$ of Theorem 1 at parameter $X^\alpha$. Then $\mathbb E_X D_q=\alpha\log X+O(1)$. Since $D_q\le\log(2X)$, a positive proportion satisfy $D_q\ge(\alpha/2)\log X$. Those dividing $q$ have negligible proportion by $\log q\le X^\alpha$.

For each remaining such prime, $J/(p-1)\le X^{-\alpha/2}$. By orthogonality,

$$
\frac1{p-1}\sum_{b=1}^{p-1}
\left|\frac1J\sum_{z\in K}e^{2\pi i b z/p}\right|^2
=\frac{p-J}{J(p-1)}\ge\frac1{2J}
$$

for large $X$. Some coset therefore has first Fourier coefficient of magnitude at least $(2J)^{-1/2}$, unchanged by translation. This magnitude is bounded by $2\pi$ times its interval discrepancy by integration by parts against the difference from Lebesgue measure. Every coset is available in the definition of $\Delta$, so $\Delta(q,p)\gg p^{-1/2}X^{\alpha/4}$ on that positive proportion. Taking $\epsilon=\alpha/8$ proves the converse. $\square$

## 5. Exact frequency of failure of conditional equidistribution

Here assume also the first-coordinate result of [OpenAI, *The Poisson–Dirichlet law for prime predecessors*](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026/paper.pdf). Let $F(t)$ be the distribution function of the largest part in the Poisson–Dirichlet law of parameter one. Then for $0<t<1$,

$$
\Pr_X(P^+(p-1)\le X^t)\longrightarrow F(t),
$$

where $P^+$ denotes the largest prime factor. Indeed convergence on the dyadic interval follows by subtraction and the prime number theorem. The change from $\log(p-1)$ to $\log X$ is harmless by continuity. In the usual stick-breaking construction the unsorted parts are $U_j\prod_{i<j}(1-U_i)$ for independent uniforms on $(0,1)$. The maximum has no atoms since it is attained and each part has no atoms. It is below $t$ with positive probability, by taking sufficiently many initial $U_j$ in $(t/3,t/2)$.

**Theorem 3.** Suppose $Y=X^{\alpha+o(1)}$ for fixed $0<\alpha<1$. For each fixed $0<\tau<1$,

$$
\begin{aligned}
\lim_{X\to\infty}\max_{h(q)\le e^Y}
 \Pr_X(p\nmid q,\ \Delta(q,p)>\tau)
&= F(\alpha),\\
\lim_{X\to\infty}\max_{q\le e^Y}
 \Pr_X(p\nmid q,\ J(q,p)=1)
&= F(\alpha).
\end{aligned}
$$

Both maxima require $(q,6)=1$. The second event implies the first because a point mass has discrepancy one. Thus the worst limiting frequency of any fixed positive discrepancy below one is attainable just with singleton fibers.

**Upper bound.** Fix $\alpha<t<1$. Uniformly for $h(q)\le e^Y$, the probability that some prime $\ell>X^t$ divides both $p-1$ and $h(q)$ is $O_t(Y/X^t)$ by counting the at most $Y/(t\log X)$ candidate divisors and using the elementary progression bound. By (1) the probability that a prime larger than $X^t$ divides $(p-1)/h(p)$ is $O_t(1/\log X)$. Outside these exceptions, if $P^+(p-1)>X^t$ then this prime divides $J(q,p)$ since $h(p)/J(q,p)$ divides $h(q)$. By the [Bourgain–Glibichuk–Konyagin exponential sum theorem](https://doi.org/10.1112/S0024610706022721) every multiplicative subgroup of size at least $p^{t/2}$ has all its normalized nontrivial additive sums $O_t(p^{-\epsilon_t})$ for some $\epsilon_t>0$. The Fourier estimate of Section 4 gives $\Delta=o(1)$ uniformly for these lifts with $p\nmid q$. The upper limit is at most $F(t)$. Let $t$ decrease to $\alpha$.

**A fixed auxiliary modulus.** For any integer $M\ge1$ there is a modulus $Q_M$ coprime to six such that a relation $2^u3^v=1\bmod Q_M$ implies $M\mid u,v$. Take $F_0=\mathbb Q(\zeta_{2M})$ and $E_0=F_0(2^{1/(2M)},3^{1/(2M)})$. For each element of $\operatorname{Gal}(E_0/F_0)$ choose an unramified prime of $E_0$ with that Frobenius over $\mathbb Q$, avoiding $6M$. This follows by Chebotarev since $E_0/\mathbb Q$ is Galois and we may choose a place within the conjugacy class. The rational primes split in $F_0$.

Let $Q_M$ be their product. For a relation modulo $Q_M$ the positive real number $z=(2^u3^v)^{1/(2M)}$ reduces at each chosen place to a $2M$th root of unity in the prime field. Thus each chosen Frobenius fixes $z$, since its ratio on $z$ is a $2M$th root of unity and these reduce injectively. Hence $z\in F_0$. The field $\mathbb Q(z)$ is Galois as a subfield of an abelian extension and is real, so every conjugate of $z$ equals $z$ or $-z$. Thus $z^2\in\mathbb Q$. Taking valuations at 2 and 3 gives $M\mid u,v$.

**Lower bound.** Fix $0<t<\alpha$ and a large integer $A$. Put $M=\operatorname{lcm}(1,\ldots,A)$. Multiply $Q_M$ by the product in Section 3 using every prime $5\le\ell\le X^t$. The resulting $q$ satisfies $\log q=O_A(1)+O(X^t)\le Y$, so $p\mid q$ has probability $o(1)$. If $P^+(p-1)\le X^t$ and every prime power $\ell^j\mid p-1$ with $j\ge2$ is at most $A$, every exponent pair defining $K(q,p)$ is divisible coordinatewise by $p-1$. Indeed $M$ covers the repeated factors and the primes 2 and 3, and the product covers the remaining primes. Therefore $J=1$.

The upper limiting probability of an excluded repeated factor is at most $\sum_{\ell^j>A,\,j\ge2}1/\varphi(\ell^j)$ with prime $\ell$, by the same split at $X^{1/4}$ as in Section 2. This tends to zero as $A$ grows. Letting $A$ go to infinity and then $t$ increase to $\alpha$ proves both limits.

Consequently condition 1 of Theorem 2 is also necessary and sufficient for uniform convergence of conditional discrepancy to zero in probability. For necessity use a polynomial-sized parameter on a subsequence as in Section 4. This obstruction concerns individual fibers. Averaging singleton fibers over many base points can still produce equidistribution.
