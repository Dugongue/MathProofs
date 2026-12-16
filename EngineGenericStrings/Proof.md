# Sharp generic observation for independent algebraic lengths

Use $m$ positive lengths and the [finite packet convention](../EngineStringCodes/Proof.md) with observation time at least twice their sum. Write $t=s+1$, so a single derivative channel on one isolated string requires $t\ge0$. Use $q$ base channels. Adding $2a+b$ Vandermonde rows as in that proof handles arbitrary moving corruptions and erasures. For lower bounds discard $2a+b$ fixed rows.

## A volume identity for a random real mixer

Draw the columns $u_j$ of a real $q\times m$ matrix independently and uniformly from $[-1,1]^q$. For $m\ge2$ let $x_j$ be distinct real offsets with $x_i=0$ for a specified target $i$. Set
$$
b_j=(u_j,x_j u_j,\ldots,x_j^{m-1}u_j),\qquad
D_i=\operatorname{dist}(b_i,\operatorname{span}\{b_j:j\ne i\}).
$$
We prove
$$
\Pr(D_i\le\delta)\le L^{m-1}\delta^q
\bigg/\prod_{j\ne i}|x_j|,\qquad
L=1+\prod_j(1+|x_j|).
\tag{1}
$$

Condition on all other columns. Almost surely none of them is zero. Let $A$ consist of those $m-1$ stacked columns and $A_0$ of their truncations through degree $m-2$. Both have full column rank by interpolation at the other offsets, applied separately in each of the $q$ coordinates. Let $E$ embed $\mathbb R^q$ in the constant block. Write $\operatorname{vol}(C)=\sqrt{\det(C^TC)}$. If $\Pi$ projects orthogonally off the span of $A$, then
$$
\operatorname{vol}(\Pi E)
=\frac{\operatorname{vol}([A,E])}{\operatorname{vol}(A)}
=\prod_{j\ne i}|x_j|\ \frac{\operatorname{vol}(A_0)}{\operatorname{vol}(A)}.
$$
The first equality follows by orthogonalizing the added columns. For the second, start with the orthonormal columns of $E$, remove the constant block from each other column and factor out $x_j$.

On these $m-1$ offsets the power $x^{m-1}$ is a linear combination of lower powers given by the monic polynomial $\prod_{j\ne i}(x-x_j)$. Its coefficient sum in absolute value is at most $\prod_j(1+|x_j|)$. Thus $A$ is obtained from $A_0$ by a linear map of norm at most $L$, giving $\operatorname{vol}(A)\le L^{m-1}\operatorname{vol}(A_0)$. The event is $\|\Pi E u_i\|\le\delta$. Its preimage ellipsoid has volume at most $(2\delta)^q/\operatorname{vol}(\Pi E)$ using the cube bound on the unit ball. Divide by the sampling cube volume $2^q$ to obtain (1).

## Multiplicative recurrence and almost sure simultaneous estimates

Assume no pair of lengths is rationally proportional. For each target $i$ write
$$
P_i(n)=\prod_{j\ne i}\|n\ell_j/\ell_i\|_{\mathbb R/\mathbb Z}.
$$
Suppose for some $\kappa\ge1$ and every $\eta>0$ these products satisfy $P_i(n)\ge c_\eta n^{-\kappa-\eta}$ for $n\ge1$ and all $i$. For algebraic lengths this holds with
$$
\kappa=\max_{|S|\ge2}\frac{|S|-1}{r(S)-1},\qquad
r(S)=\operatorname{rank}_{\mathbb Q}\{\ell_j:j\in S\},
$$
by the [multiplicative Subspace Theorem and greedy rank calculation](../EngineStringPorts/Proof.md).

The pointwise bound also gives, for every $\eta>0$,
$$
\sum_{N\le n<2N}\frac1{P_i(n)}
\le C_\eta N^{\kappa+\eta}(1+\log N)^{m-1}.
\tag{2}
$$
Group the $m-1$ individual distances into dyadic intervals of the form $(d_j/2,d_j]$ and write $D=\prod d_j$. Each nonempty box has $D\ge c'_\eta N^{-\kappa-\eta}$, so only $O_\eta((1+\log N)^{m-1})$ boxes occur. Two distinct numbers $n,n'$ in one box have $P_i(|n-n'|)\le 2^{m-1}D$ by the triangle inequality modulo one. Their separation is therefore at least $c''_\eta D^{-1/(\kappa+\eta)}$. The contribution of the box is at most a constant times
$$
D^{-1}+N D^{-1+1/(\kappa+\eta)}\le C'_\eta N^{\kappa+\eta}.
$$
This proves (2).

For every target $\lambda=\pi n/\ell_i$, take the nearest nonzero signed frequency $\lambda_j$ on every string, with $\lambda_i=\lambda$. The offsets $x_j=\lambda_j-\lambda$ are distinct and uniformly bounded. The product of their nonzero moduli is at least a fixed positive multiple of $P_i(|n|)$. For fixed $t>\kappa/q$, apply (1) with $\delta=|n|^{-t}$, sum over each dyadic block using (2), and choose $0<\eta<qt-\kappa$. The resulting probabilities are summable. By the first Borel–Cantelli lemma, almost surely only finitely many tests fail. Every finite $D_i$ here is strictly positive for nonzero columns by interpolation. Consequently a single draw almost surely satisfies
$$
D_i\ge c_t(1+|\lambda|)^{-t}
$$
for every target and every $t>\kappa/q$, by taking a countable sequence decreasing to the threshold. No independence between frequencies is used. The same conclusion holds for Lebesgue almost every real mixer by rescaling the cube.

## A Fourier test of maximal degree

Project $b_i$ off the other columns and normalize to length one. Its $m$ successive blocks give the coefficients of a row polynomial $A$ through degree $m-1$ satisfying
$$
A(x_j)u_j=D_i\mathbf1_{j=i}.
$$
As in [the degree-one test](../EngineStringPencils/Proof.md), take the row transform
$$
F_\lambda(z)=A(z-\lambda)
\prod_j\frac{\sin(\ell_j z)}{z-\lambda_j}.
$$
It isolates the target coefficient with gain at least a positive constant times $|\lambda|D_i$. Indeed all frequencies beyond the neighbors are killed by a sine, the other neighbors are killed by the row polynomial, and the product of removed quotients at $\lambda$ is bounded away from zero by the nearest-frequency choice and the finite bounded-frequency exceptions.

For the simultaneous norm bound the highest degree requires care. In each term of degree $h$ assign the $h$ factors $z-\lambda$ to $h$ distinct sine quotients. Expand each as $(z-\lambda_j)+x_j$. The result is a uniformly bounded finite combination of products of sines and removed quotients, with **at least one quotient remaining**. All time kernels are supported within radius $\sum_j\ell_j$, since each sine translates by fixed shifts and each removed quotient is the transform of a modulated interval indicator up to bounded constants.

Terms with at least two quotients have envelope $C(1+|z-\lambda|)^{-2}$ on the real line by bounded offsets. Each envelope has bounded integral and the sum over targets is uniformly bounded by progression spacing. Cauchy–Schwarz bounds the squared norm of every finite linear combination by a constant times the sum of squared coefficients. For terms with one remaining quotient, expand the sines into fixed translations. The time functions are then modulated fixed interval indicators up to bounded factors. The modulation frequencies are the chosen neighbors on a single string, lying in one arithmetic progression with bounded repetition since the target offsets are bounded. Ordinary Fourier orthogonality on intervals of the corresponding period, covering a fixed interval by finitely many such intervals, gives the same synthesis bound. There are finitely many patterns. Plancherel and duality now bound the sum of squared tests by a constant times the observed squared norm. The gain proves observability at $s=t-1$.

## Obstructions, equality and pricing

For arbitrary algebraic lengths, let $S$ be a subset, $j=\lfloor (|S|-1)/q\rfloor>0$. If $r(S)=1$, infinitely many common frequencies give exact cancellation on the surviving $q$ rows. Otherwise simultaneous approximation gives arbitrarily high packets with all frequencies within $O(\omega^{-1/(r(S)-1)})$ of the center $\omega$. Cancel the first $j$ Taylor coefficients on the surviving channels by a unit vector on $S$, possible since $qj<|S|$. As in [the packet lower bound](../EngineStringCodes/Proof.md), adjust for the derivative multipliers. The trace is $O(\omega^{1-j/(r(S)-1)})$ for a packet of unweighted coefficient norm comparable to one. Thus $t\ge j/(r(S)-1)$ is necessary for arbitrary fixed complex mixing. A single high mode also requires $t\ge0$. The disjoint-packet argument there permits any finite collection of additional scalar linear readings.

For rationally independent algebraic lengths and $1\le q<m$, $\kappa=1$ and a set of $q+1$ gives the matching lower bound $1/q$. More generally if some density-maximizing subset has $|S|-1$ divisible by $q$, the same comparison gives equality whenever no proportional pair occurs. For $q\ge m$ separate channels attain $t=0$.

The algorithm also minimizes the largest certified $t$ over partitions of the strings and allocations of the base channels among the blocks. For a block with $b$ channels and $l$ strings it uses separate readings for $b=l$, [the difference design](../EngineStringCodes/Proof.md) for $b=l-1$, the scalar sum for $b=1$ if there are no proportional pairs, and the generic estimate otherwise when there are no proportional pairs. The difference bound $1/(r-1)$ for a block of rank $r>1$ is already optimal from the block obstruction. The recursion enumerates the block containing the first remaining index and its channel count, then solves the complement. A direct value of $1/b$ on a block with $b<l$ cannot be improved since any $b+1$ strings have rank at most $b+1$. Finite feasibility holds precisely when at least one base channel survives and no proportionality class has size above the base channel count. For sufficiency distribute each class among distinct channels, for example cycling through the channels across successive classes. Each occupied channel then admits the scalar bound.

## Rational finite realizations

For any finite list of rational offset arrays with target zero and positive rational thresholds satisfying the strict union condition obtained by summing (1) to less than one, some real mixer has all distances strictly above the thresholds and no zero columns. This property is open by independence of the other columns. A rational grid search in the cube therefore terminates. Orthogonalize the target after all other columns and divide its residual by the squared residual norm. This returns a rational row polynomial isolating that target with value one and coefficient norm strictly below the reciprocal threshold. The calculation certifies exactly the supplied finite arrays. The almost-sure infinite-frequency theorem does not assert that any particular rational draw satisfies its conclusion.
