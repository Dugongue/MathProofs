# Several precision levels at one prime and the cost of synchronized tensor labels

A cheap network modulo a prime and a larger network modulo its sixth power can jointly certify more than twice the first precision, even when the best of the two separate entropy estimates gives less than one and a half. The improvement comes from truncating a tensor power by **total precision**. A second bound charges variation in the heights of labels shared among all sites. Both deductions are conditional written proofs.

## Inputs and conventions

We use the model of *A product bound for prime powers admitting short tensor networks* and *Tensor savings over algebraic residue fields and ramified extensions*. Their one-precision argument re-expands a truncated binomial sum. We give the proof for a chain of approximations and optimize over subchains. The synchronized labels in *Adelic Period Budget for Marked Line Retractions* and *Fiber Amplified Tripod Certificate for Marked Lines* motivate the block construction below. We use only the explicit tensor models, so no topological classification or period conjecture enters.

Use natural logarithms. Put the sites at a finite set of planar points with half-perimeter $W>0$ of the convex hull, counting a segment twice. A wire of size $q$ is the two-site identity tensor and costs the distance times $\log q$. A branch applies linear maps at the sites to a product of wires and costs the sum of their costs. Branches of costs $c_j$ summed in one format cost $W\log\sum_j e^{c_j/W}$. Zero may cost $-\infty$.

We assume OpenAI, [*Simultaneous adelic comparison and arithmetic tensor geometry*](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Simultaneous-adelic-comparison-and-arithmetic-tensor-geometry-December-14-2026/paper.pdf), “Simultaneous adelic comparison” and “First-order loss”. Here are exactly the rules used. One geometric value $H$ on algebraic tensors and local values $P_\lambda$ from a common random sample at each prime are additive under tensor products. Direct sums at all sites take the soft sum above. Folding the blocks gives the corresponding upper bound on ordinary sums. Linear maps cannot increase $H$, and integral maps cannot increase $P_\lambda$. Scalars have geometric value zero when nonzero and local value $-\lambda\nu_v$ where $\nu_v(p)=\log p$. A wire is a direct sum at its two endpoints, giving the stated cost. For an integral nonzero tensor $T$ over a number field $K$,

$$
D(T)=\lim_{\lambda\downarrow0}\frac{H(T)-P_\lambda(T)}{\lambda}
\ge 0,\qquad
\sum_p\mathbb E_p D(T)\le h_\infty(T)
=\frac1{[K : \mathbb Q]}\sum_{\sigma:K\hookrightarrow\mathbb C}\log\|\sigma T\|_F.
$$

The sample restricts to $v\mid p$ with probability $n_v=[K_v : \mathbb Q_p]/[K : \mathbb Q]$. On its support $P_\lambda(X)\le H(X)$ for every integral tensor. Hence for any nonzero algebraic tensor $X$,

$$ P_\lambda(X)\le H(X)-\lambda\min_j\nu_v(X_j). $$

Indeed divide by an entry of least valuation and clear remaining denominators by a scalar unit at $v$. Such a scalar exists by the Chinese remainder theorem in a field containing the entries, prescribing high divisibility at the other denominator primes. Undo both scalars.

## The precision bound

Fix $b\le H(T)$. For each selected finite place $v$, take networks $U_1,\ldots,U_m$ with output errors of valuation at least $0<t_1<\cdots<t_m$ entrywise, and costs $c_i<b$. Times here include the factor $\log p$. Network maps may lie in finite extensions of $K_v$ and may have denominators. For each extension of the place to the algebraic closure of the rationals, approximate the maps by algebraic numbers preserving the finite precisions. This follows by density in the completed algebraic closure and continuity of polynomial evaluation. Thus we can use algebraic outputs at each sample.

Put $t_0=0$, $r_i=\exp((c_i-b)/W)$ and define

$$
Z_v(z)=\sum_{i=1}^m r_i e^{-z t_{i-1}}+e^{-z t_m},
\qquad A_v=\sup_{z>0}\frac{-\log Z_v(z)}{z}.
$$

Take the supremum also over the chosen chains, including their subsequences with the preceding precision recomputed, and the empty chain of score zero. Then

$$
\boxed{\sum_v n_v A_v\le h_\infty(T).} \tag{1}
$$

**Proof.** For a fixed chain write $U_0=0$, $U_{m+1}=T$, and $B=H(T)$. The differences $U_i-U_{i-1}$ have valuation at least $t_{i-1}$. In the tensor power of their sum keep exactly the words $i_1,\ldots,i_n$ with $\sum_j t_{i_j-1}<an$, forming $V_n$. The remainder has valuation at least $an$. Re-expand the kept differences into words in the $U_i$. Every surviving index can only decrease. Thus every resulting word still passes the cutoff, even after collecting repeated words. Nonzero integer multiplicities cost zero geometrically. Relative to $nB$, the exponential weight of each resulting word is at most the product of its $r_i$, with $r_{m+1}=1$. The cutoff indicator is bounded by $\exp(z(an-\sum_j t_{i_j-1}))$. Therefore

$$ H(V_n)\le nB+nW(za+\log Z_v(z)). $$

Choose $0<a<-\log Z_v(z)/z$ and denote the strictly positive saving per copy by $\eta$. Subtracting $V_n$ from $T^{\otimes n}$ bounds the geometric value of the remainder by $nB+W\log(1+e^{-n\eta/W})$. Both pieces are locally integral. The local sum bound, divided by $n$ with $n\to\infty$, gives $P_\lambda(T)\le B-\min(\eta,\lambda a)$. Zero pieces can be omitted throughout. Thus $D(T)\ge a$ pointwise, and taking suprema before expectation proves (1).

**Computing the score.** For fixed $z$, sort offers by precision. Starting with $f_0=0$, compute $f_i=\min_{0\le j<i}(f_j+r_i e^{-zt_j})$. Then $\min_{0\le j\le m}(f_j+e^{-zt_j})$ is the least partition sum. The recurrence chooses the last preceding offer, so it costs quadratically many arithmetic operations. Offers with equal precision can first be reduced to the cheapest. Any chosen $z>0$ already gives a rigorous bound.

**Strict gain.** At one prime take $T$ diagonal on three sites, with one coefficient $1$, 49 coefficients $p$ and 50 coefficients $p^6$. Each nonzero diagonal block costs zero geometrically, hence $b=W\log 100$. Dropping all coefficients divisible by $p$ or by $p^6$ gives costs $0$ and $W\log 50$ via sums of simple tensors. Take $e^{-z\log p}=2/3$. Then

$$ Z_v(z)=1/100+1/3+(2/3)^6<4/9, $$

so the score exceeds $2\log p$. For a single offer the score is $t$ times the boundary solution $a$ of $h(a)=(1-a)\log(1/r)$, with $h$ binary entropy in nats. Indeed minimize $r e^{a u}+e^{-(1-a)u}$ over $u=zt>0$ and test when the minimum equals one. The boundary rises uniquely from $a=0$ to $1$ as $r$ decreases from one to zero since $h(a)/(1-a)$ increases strictly. The first offer scores at most $\log p$, and the second scores below $1.5\log p$ since $h(1/4)>(3/4)\log 2$. This compares the two supplied network estimates. The diagonal example also admits a direct exact calculation of $D$.

**The same gain with no flattening rank loss.** Adapt the full-rank example in *A product bound for prime powers admitting short tensor networks*. On the unit equilateral triangle use coordinates $0,\ldots,N$ at each site, where $N=10^9$. Add to a diagonal on positive indices the tensor
$$
U=\sum_{i=1}^N(e_0\otimes e_i\otimes e_i+e_i\otimes e_0\otimes e_i+e_i\otimes e_i\otimes e_0).
$$
The positive diagonal has the proportions $1/100,49/100,1/2$ of the three coefficients above. Every flattening has rank $N+1$ over every field. Indeed columns $(0,i)$ give distinct positive unit vectors, and any positive diagonal column detects row zero. Projecting away zero certifies $b=W\log N$ in characteristic zero. The three terms grouped by the site of the zero index are wires of size $N$, so retaining $U$ adds $3N^{-1/3}=0.003$ to each normalized cost $r_i$. At the same scale the partition sum increases by $0.003(1+2/3)=0.005$ and is still below $4/9$. Each single-offer score only decreases. Thus even a complete list of cut rank losses can miss the strict two-level improvement.

**Several block lengths.** An offer for $T^{\otimes l}$ with cost $c<lb$ and precision $t$ can join the same calculation on any common multiple $L$ of the supplied lengths. Tensoring $L/l$ copies gives cost $(L/l)c$ and retains precision $t$ by the telescoping product identity and integrality of the outputs. Use $Lb$ and divide the resulting score by $L$ since $D(T^{\otimes L})=L D(T)$. Optimize independently at each place. This also admits offers at fractional depths arising from degenerations. For instance a Laurent network over a finite residue extension with output $T+O(u^q)$ after reduction, and branch powers bounded below by $-h$ before cancellation, gives depth $(q/(q+h))\log p$ over an unramified base. Lift the coefficients integrally and put $u=p^{1/(q+h)}$. Each error term below order $q$ has coefficient divisible by $p$ and loses at most $h/(q+h)$ of that valuation. Higher powers have the required valuation directly.

## Spectral correction for synchronized blocks

Let $T=\bigoplus_{i=1}^d T_i$ on all sites, with nonzero integral blocks of the same geometric value. Different formats are allowed. The common label is readable at every site. In particular a scalar in each block gives the marked diagonal model on three sites, where a unit equilateral triangle has $W=3/2$. Define the archimedean remainder

$$
J=2h_\infty(T)-\frac2d\sum_i h_\infty(T_i)-\log d.
$$

The soft sum rule gives $D(T)=d^{-1}\sum_i D(T_i)$ almost surely by first-order expansion at zero, since all the geometric values coincide and the finitely many derivatives are finite almost surely. Consequently

$$
2\sum_v n_v A_v+\log d+J\le 2h_\infty(T). \tag{2}
$$

This permits entirely different local networks that mix the blocks. We next bound $J$ from label ratios using the second manuscript.

For each edge $ij$ of a graph on the labels select nonzero entries $a_i,a_j$ of the two blocks, possibly afresh for each edge. Require $x=a_i/a_j$ nonrational and put

$$
e_i=h_\infty(T_i)-\operatorname{avg}_\sigma\log|\sigma a_i|,\qquad
c_v=|\nu_v(x)|,\quad d_v=\min(c_v,\nu_v(\partial t_v)).
$$

Here $t_v$ is $x$ or its inverse chosen integral. Use the multiplicative lift $\langle t_v\rangle$ and the first-order algebraic lift $\widetilde t_v$ in the introduction to OpenAI, [*Absolute spectral height inequalities on the projective line*](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Absolute-spectral-height-inequalities-on-the-projective-line-December-14-2026/paper.pdf). Explicitly, in Fontaine's ring modulo $\xi^2$ after inverting $p$, $\xi=p-\langle p\rangle$ and $\partial t_v=\theta((\widetilde t_v-\langle t_v\rangle)/\xi)$, where $\theta$ is evaluation and the algebraic lift solves the local minimal polynomial. Enlarge $K$ to a Galois field if necessary. Use $(s,C)=(2,0.8588)$ or, for totally real $x$, also $(3,1.3753)$. With $y_+=\max(y,0)$ set

$$
b_s(c,d)=d-\frac{(\sqrt{s d_+}-\sqrt{2c-d})_+^2}{s-1},
\quad
L_{ij}=\left[C-\log 2-e_i-e_j-\sum_v n_v(c_v-b_s(c_v,d_v))\right]_+ .
$$

For any nonnegative edge weights $w_{ij}$ with incident sum at most one per vertex,

$$
\boxed{2\sum_v n_v A_v+\log d+\frac2d\sum_{ij}w_{ij}L_{ij}
\le 2h_\infty(T).} \tag{3}
$$

**Proof.** Put $u_i=\log\|\sigma T_i\|_F$ at a fixed embedding. The mean of $e^{2u_i}$ is a convex combination of pair means with weights $2w_{ij}/d$ and singletons with remaining vertex weights divided by $d$. Concavity of the logarithm, followed by subtraction of $2\operatorname{avg}_i u_i$, gives

$$
J\ge\frac2d\sum_{ij}w_{ij}\operatorname{avg}_\sigma\log\cosh(u_i-u_j).
$$

The derivative of $\log\cosh$ has modulus at most one. Replacing $u_i,u_j$ by log absolute entries therefore costs at most $e_i+e_j$ on average. For the Euclidean projective height $h_2$ of the cited manuscript, the identity

$$
2h_2(x)=\log 2+\operatorname{avg}_\sigma\log\cosh(\log|\sigma x|)+\sum_v n_v c_v
$$

follows from $1+y^2=2y\cosh(\log y)$ for $y>0$ and the product formula. The manuscript's “Two layers at the coordinate lines” asserts $2h_2(x)>C+\sum_v n_v b_s(c_v,d_v)$. Combining these facts and nonnegativity yields (3). In particular the best correction from these pair tests is obtained by a fractional matching linear program with one capacity constraint per label.

**A positive correction.** Take scalar blocks $1$ and $x=(1+\sqrt 2)^4=17+12\sqrt 2$. This is a totally real unit. At odd primes the extension is unramified, so the integral unit has integral first derivative. At $2$ lift $\sqrt 2$ as $r+\xi/(2r)$ with $r=\langle\sqrt 2\rangle$ and $r^2=\langle 2\rangle$. Squaring gives $2$ modulo $\xi^2$. The lift of $x$ is $17+12r+6\xi/r$ with integral first-order coefficient since $\nu_2(6/\sqrt2)>0$. Also $17+12r-\langle x\rangle$ is divisible by $\xi$ in the integral ring by evaluation. Thus $d_v=c_v=0$ everywhere. Formula (3) with edge weight one replaces $\log 2$ by $1.3753$. Multiplying both coefficients by any nonzero integer preserves this improvement and allows arbitrary common divisibility. The correction measures a compulsory archimedean cost even when the label ratio has zero ordinary finite valuation everywhere.
