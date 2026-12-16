# Scalar wave traces with finite side information

Use the graph and rational sensor conventions of [EngineModeSensors](../EngineModeSensors/README.md). For each signed frequency $\xi=\pm\sqrt\lambda$, $\lambda>0$, let $f_\xi$ be an arbitrary vector in the corresponding eigenspace. Only finitely many vectors are nonzero. Write
$$y(t)=\sum_\xi e^{i\xi t}P f_\xi$$
for the scalar trace of the probe $P$. All coefficients and linear readings may be complex. The target is the existence of constants $C,p<\infty$, $p\ge0$, such that
$$\sum_\xi(1+|\xi|)^{-2p}\|f_\xi\|^2_{L^2}
\le C\left(\int_{-T/2}^{T/2}|y(t)|^2\,dt+\sum_{j=1}^q |b_j(f)|^2\right).$$
The $b_j$ are fixed linear functionals on finite packets. Translation of the interval just rescales each signed coefficient by a unit complex number. We ask for the smallest $q$ allowing such a choice.

By the [positive failure density theorem](../EngineModeSensors/Proof.md), failure of $P$ at even one positive wave number supplies infinitely many invisible directions at distinct frequencies. Any $q+1$ independent such directions have a nonzero combination annihilated by all $q$ extra readings. In what follows assume injectivity throughout. Every positive mode is then simple. Choose unit eigenfunctions and write $f_\xi=a_\xi\phi_\xi$, $d_\xi=P\phi_\xi$. The polynomial stability result gives $|d_\xi|^{-1}\le C(1+|\xi|)^s$ for some finite $s$.

## Counting nonpositive modes by a boundary form

With $n$ edges, the conditions are $Au+Bv=0$ where $u,v$ are endpoint values and outward derivatives. The admissible pairs are $(B^*w,-A^*w)$ by the [boundary calculation](../EngineSpectra/Proof.md). Let $W=\operatorname{ran}B^*$, of dimension $r$. On the admissible pairs $P_Wv$ is a self-adjoint linear function $K u$ of $u$. Indeed a pair with zero value has derivative orthogonal to $W$ by the boundary identity. Their derivative space has dimension $2n-r$, so it equals $W^\perp$. Thus $u\in W$ and $P_Wv=Ku$ exactly characterize the conditions.

At energy $-\kappa^2$, $\kappa\ge0$, the solution with prescribed endpoints is unique on each edge. Its derivative map $D_\kappa$ has block for length $\ell$
$$D_\kappa=\frac{\kappa}{\sinh(\kappa\ell)}
\begin{pmatrix}\cosh(\kappa\ell)&-1\\-1&\cosh(\kappa\ell)\end{pmatrix},\qquad
D_0=\frac1\ell\begin{pmatrix}1&-1\\-1&1\end{pmatrix}.$$
The quadratic form of this map minimizes $\int (|f'|^2+\kappa^2|f|^2)$ at fixed values, by integration by parts and completion of squares around the solution. It increases strictly with $\kappa$ on every nonzero endpoint vector by evaluating the smaller energy on the larger parameter's minimizer. Its least eigenvalue tends to infinity by the block formula.

Modes occur precisely at zeros of the compressed form $H_\kappa=P_W D_\kappa|_W-K$. Its ordered eigenvalues are continuous and strictly increasing by finite-dimensional minimax, and all tend to positive infinity. Thus the number $h$ of nonpositive modes with multiplicity is the number of nonpositive eigenvalues of $H_0$. The program selects independent columns of $B^*$ and the paired columns of $-A^*$ to compute this form in rational coordinates. Congruence elimination uses scalar pivots or a nonsingular off-diagonal two-by-two pivot when all diagonals vanish. The latter contributes one positive and one negative direction.

## A polynomial times exponential determinant

Use spectral parameter $z$ and put $\lambda=z^2$. On each edge choose $\cos(zx),\sin(zx)$ and substitute in the boundary equations. The determinant $E(z)$ is entire. Replacing the second function on each edge by $\sin(zx)/z$ gives
$$E(z)=z^n \Delta(z^2).$$
The new basis is entire in $\lambda$ including zero and is always a fundamental pair. The zeros of $\Delta$ are real by symmetry and integration by parts. Their orders equal the eigenspace dimensions by the kernel-to-cokernel derivative proof in [EngineSpectra](../EngineSpectra/Proof.md), now differentiating in $\lambda$ with derivative one. Thus
$$G(z)=\frac{E(z)}{z^{n+2h_0}\prod_{\lambda<0}(z^2-\lambda)^{m_\lambda}}$$
is entire with exactly the simple signed nonzero real frequencies as zeros. Here $h_0$ is the zero-mode dimension and $m_\lambda$ the negative multiplicity. Denote the polynomial denominator by $Q$, of degree $n+2h$.

Let $L$ be total length. The expansion of $E$ is a finite sum of polynomial multiples of $e^{i\tau z}$ with $|\tau|\le L$, all delays rational with a common denominator $D$. The maximum polynomial degree is $r$, and both extreme delays $\pm L$ have nonzero coefficients at that degree. To prove this, reduce the boundary rows so that $B$ has $r$ independent rows and the other rows are zero in $B$. At top degree keep only the derivative parts of the first $r$ rows, and the value parts of the rest. The retained coefficient rows in endpoint space are independent. The derivative rows and the remaining value rows are orthogonal by boundary symmetry, and each group separately has full row rank.

Change the two basis columns per edge to the traveling waves $e^{\pm izx}$ by a constant invertible transformation. Each column has one left contribution and one right contribution carrying its exponential. Taking both right contributions on one edge makes their delays cancel. The extreme positive delay uses only the positive traveling column at every right endpoint and the negative one at every left endpoint. The resulting matrix in top degree is the independent endpoint row system just described, with a factor $i$ on derivative rows and permuted columns. The negative extreme works with $-i$. This proves both assertions.

Set
$$p_0=r-n-2h.$$
On a sequence of expanding rectangles, centered at zero with a bounded ratio of side lengths, we have the uniform boundary estimate
$$|G(z)|\ge c |z|^{p_0}e^{L|\operatorname{Im} z|}.$$
Indeed the leading exponential sum after dividing $E$ by $z^r$ is a Laurent polynomial in $e^{iz/D}$ with nonzero extreme coefficients. On high horizontal sides one extreme dominates. Choose the vertical sides at real parts $\pm D(2\pi m+\theta)$ with fixed $\theta$ such that neither ray of arguments $\pm\theta$ contains a nonzero root of that Laurent polynomial. After dividing the sum by the exponential growth envelope, its modulus on each such line has positive infimum by continuity and its nonzero limits at both ends. The lower-degree terms are uniformly $O(1/|z|)$ after the same normalization. Dividing by $Q$ gives the estimate.

## Necessity, allowing arbitrary side readings

If the desired inequality holds, each coefficient functional $a_\xi$ is bounded in the joint observation norm. Extend it from the range of the observation map by continuity and orthogonal projection onto its closed span in $L^2[-T/2,T/2]\oplus\mathbb C^q$. By Hilbert representation it is a sum of integration against an $L^2$ kernel and a linear combination of the $q$ readings.

Take any $q+1$ distinct signed frequencies. Some nonzero combination of their coefficient functionals eliminates the side readings. The resulting integral kernel $g$ has transform
$$F(z)=\int_{-T/2}^{T/2}g(t)e^{izt}\,dt.$$
Testing one frequency at a time and using $d_\xi\ne0$, this entire function is nonzero on a nonempty finite set $S$ of frequencies, $|S|\le q+1$, and vanishes on all other frequencies. It satisfies $|F(z)|\le C e^{T|\operatorname{Im}z|/2}$.

For $T\le 2L$, the entire quotient
$$J(z)=F(z)\prod_{\xi\in S}(z-\xi)/G(z)$$
is bounded on the rectangle boundaries by
$$C|z|^{|S|-p_0}e^{-(L-T/2)|\operatorname{Im}z|}.$$
By the maximum principle and Cauchy estimates on inscribed circles, $J$ is a polynomial of degree at most $|S|-p_0$, interpreted as identically zero for negative degree bound. If $T<2L$, the exponential factor on the top sides forces this polynomial to vanish, a contradiction.

At $T=2L$ even degree zero is impossible. Along the positive imaginary axis, the leading extreme term gives the same lower bound on $G(iY)$ for all large $Y$. Cauchy–Schwarz gives $|F(iY)|\le C e^{LY}/\sqrt Y$. Thus if $|S|\le p_0$ the constant polynomial tends to zero. We conclude $q\ge p_0$.

## Sufficiency

We first record a polynomial lower bound on $|E'(\xi)|$ at the simple frequencies. On the finite half-angle chart in [EngineSpectra](../EngineSpectra/Proof.md) let $H$ be the first square-free noninvariant quotient with vertical content removed. The graph derivative of the cleared determinant is coprime to $H$ over $\mathbb Q(t)$ in the half-angle variable. Otherwise a common positive-degree factor would recur at infinitely many frequencies and make them multiple. Clear denominators in a Bezout identity as in the [sensor stability proof](../EngineModeSensors/Proof.md). At a finite-chart zero the half-angle is bounded by a polynomial in frequency by the elementary root bound for $H$. The derivative of the cleared determinant thus has an inverse polynomial lower bound, preserved after undoing the polynomially bounded chart denominator and constant change of scale. If the finite chart has no modes this step is vacuous. At antipodal zeros $E'$ is a polynomial in frequency along the sequence because the rational edge phases there are fixed. It does not vanish there by simplicity. Negative signed frequencies follow by parity. Finitely many small frequencies are absorbed into the bound.

At $T=2L$ set $q=\max(0,p_0)$ and buy the coefficients at any $q$ distinct signed frequencies $S_0$. At $T>2L$ buy none and set $S_0=\varnothing$. Subtract these known terms from the observed trace. Define
$$H_*(z)=G(z)\Big/\prod_{\eta\in S_0}(z-\eta).$$
For each remaining frequency $\xi$ construct
$$F_\xi(z)=\frac{H_*(z)}{(z-\xi)H_*'(\xi)}
\left(\frac{\sin(\delta(z-\xi))}{\delta(z-\xi)}\right)^j.$$
At the critical length take $j=0$. For a longer interval take $j=\max(0,p_0)$ with $\delta>0$ small enough that $L+j\delta\le T/2$. These entire functions take value one at $\xi$ and zero at every other remaining frequency.

Here is an elementary compact-support calculation. Expanding all numerator exponentials expresses $F_\xi$ as a sum of $e^{i\tau z}$ times strictly proper rational functions, $|\tau|\le T/2$. Indeed the denominator degree is $n+2h+|S_0|+1+j>r$. The factor $1/H_*'(\xi)$ grows at most polynomially by the derivative estimate. Partial fraction coefficients also grow at most polynomially in $|\xi|$. Their poles are fixed roots of $Q$ and the removed linear factors, together with the one moving real pole $\xi$ of bounded order. At each pole the coefficients are obtained by finitely many derivatives of the numerator divided by the other factors. The moving pole stays uniformly separated from the fixed poles, and the exponential expansion introduces only bounded phase factors depending on $\xi$.

For each partial fraction term subtract the principal part of $e^{i\tau z}/(z-\zeta)^m$ at its pole. These principal parts sum to zero by entireness. Taylor's formula gives the remainder
$$
\frac{e^{i\tau \zeta}i^m}{(m-1)!}
\int_0^\tau(\tau-s)^{m-1}e^{is(z-\zeta)}\,ds .
$$
This is a transform of a kernel supported between zero and $\tau$, using oriented integration also for negative delays. The imaginary parts of all poles stay bounded, so these kernels have uniformly bounded norms before multiplication by the partial fraction coefficients. There are only boundedly many terms. This proves $F_\xi$ has a kernel supported in the required time interval of norm at most $C(1+|\xi|)^b$ for some fixed $b$.

Integrating the reduced trace against this kernel recovers $d_\xi a_\xi$. Its norm is bounded by the observed norm plus a constant times the norm of the finitely many purchased readings. Dividing by $d_\xi$ adds at most polynomial growth. The signed frequency count is $O(K)$ through absolute wave number $K$ by [the recurrence theorem](../EngineSpectra/Proof.md). Therefore squaring and summing the coefficient bounds with a sufficiently large polynomial weight exponent proves the observation inequality. This proves sufficiency and matches the arbitrary-reading lower bound.
