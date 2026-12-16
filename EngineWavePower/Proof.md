# A sharp scalar trace bound and its arithmetic

Retain the notation of the [window proof](../EngineWaveWindow/Proof.md). In particular $E(z)$ is the determinant using edge bases $\cos(zx),\sin(zx)$ before division by powers of $z$. Its largest polynomial degree is the derivative rank $r$. The total length is $L$. The signed nonzero real zeros $\xi$ are the frequencies. A rational scalar sensor $P$ injective on all positive eigenspaces forces those zeros to be simple. Assume this test passes, as otherwise no finite supplement suffices.

Write $d_\xi$ for the sensor response on a unit mode, and put
$$w_\xi=\frac{|d_\xi E'(\xi)|}{(1+|\xi|)^r}.$$

**Claim.** At any of the admissible windows and with the coefficient readings specified in [the statement](README.md), a weight $(1+|\xi|)^{-s}$ works exactly when it is $O(w_\xi)$. The necessity holds even allowing any finite set of extra linear functionals and any fixed finite time. We then compute the least such $s$ exactly.

## A simultaneous lower observation inequality

Let $Q$ remove the zero and nonreal roots as in the window proof. Set $S$ equal to the finite set of directly read frequencies and $Q_*=Q\prod_{\eta\in S}(z-\eta)$. Define
$$a=\deg Q_*-r,\qquad h=\max(a,0),\qquad j=\max(-a,0).$$
At the critical interval $j=0$ by the choice of $S$. Otherwise choose $\delta>0$ with $L+j\delta\le T/2$. At each unread frequency form the entire function
$$F_\xi(z)=\frac{(z+i)^h E(z)}{Q_*(z)(z-\xi)(1+|\xi|)^j}
     \left(\frac{\sin(\delta(z-\xi))}{\delta(z-\xi)}\right)^j.$$
It vanishes at every other unread frequency. Its modulus at $\xi$ is comparable to $|E'(\xi)|/(1+|\xi|)^r$, since $h-j=\deg Q_*-r$. Comparability throughout means two-sided bounds by positive constants independent of the wave number.

The [partial fraction integration argument](../EngineWaveWindow/Proof.md) realizes these functions as transforms of kernels supported on $[-T/2,T/2]$. We need a simultaneous bound on the analysis map from that time interval to square-summable sequences. In the exponential expansion all delays $\tau$ belong to a fixed finite set, and the rational denominator is $Q_*(z)(z-\xi)^{j+1}$. Numerator degrees are at most $r+h=\deg Q_*+j$, with coefficients bounded by a constant times $(1+|\xi|)^{-j}$.

At fixed poles the partial fraction coefficients are $O((1+|\xi|)^{-1})$ by the factors of the moving denominator. The corresponding inverse kernels are combinations of finitely many fixed functions with square-summable coefficients, since the frequency count grows at most linearly. At the moving pole all coefficients are bounded. Indeed they use derivatives up to order $j$ of the numerator divided by $Q_*$ at $\xi$, where the quotient before the normalization grows at most like $|\xi|^j$. The same integral formula expresses their kernels as sums of bounded scalar multiples of fixed bounded functions times $e^{-i\xi t}$. Only finitely many functions occur, from powers of $\tau-t$ on the intervals between zero and $\tau$.

The number of signed frequencies in any unit interval is bounded by the [bounded-discrepancy count](../EngineSpectra/Proof.md). Thus exponentials at these frequencies have bounded analysis operator on any fixed finite interval. For a direct proof, dominate the integral of the squared modulus of a finite exponential sum by the same integral against a compactly supported smooth nonnegative function at least one on the interval. Two integrations by parts bound the Gram entries by $C/(1+|\xi-\eta|^2)$. Their absolute row sums are uniformly bounded. Using $2|uv|\le |u|^2+|v|^2$ proves the synthesis bound and duality gives the analysis bound. Multiplying the time data by each of finitely many bounded functions preserves it.

Subtracting the known terms from the measured trace and applying the kernels now gives
$$\sum_{\xi\notin S} w_\xi^2 |a_\xi|^2
\le C\left(\|y\|_2^2+\sum_{\eta\in S}|a_\eta|^2\right).$$
The finitely many read terms can be included after changing the constant. This bound does not require a strict increase of the exponent for summability.

## Why clusters force the bound

The top-degree exponential sum of $E$ is a nonzero trigonometric polynomial with period $2\pi D$, where $D$ clears all lengths and sensor positions. Translates $E(2\pi D n+z)/(2\pi D n)^r$ converge uniformly on compact sets to this sum. Choose one period with endpoints away from its real zeros. Surround those zeros by small disjoint complex disks with no other zeros of the limiting function on their closures. For all large $n$ every real frequency in the translated period lies in one of these disks by uniform convergence. By Rouché's theorem each disk contains the limiting multiplicity of zeros. All are real and simple since the nonreal zeros of $E$ form a fixed finite set and positive modes are simple.

For the cluster $C_\xi$ in such a disk, divide the translated normalized determinant by the product of the linear factors of its cluster. The quotient and its reciprocal have uniform bounds on the circle because the roots converge to the disk center and the limiting function stays away from zero on the circle. The maximum principle gives both bounds inside. Differentiating at a simple zero yields
$$\frac{|E'(\xi)|}{(1+|\xi|)^r}\asymp
 \prod_{\eta\in C_\xi,\ \eta\ne\xi}|\xi-\eta|.$$
Negative frequencies follow by reflection.

Take a packet on one cluster with coefficients
$$a_\lambda=\frac{d_\xi}{d_\lambda}
\frac{\prod_{\eta\ne\xi}(\xi-\eta)}
     {\prod_{\eta\ne\lambda}(\lambda-\eta)},$$
where all products are over that cluster. Its coefficient at $\xi$ is one. Its measured trace equals $d_\xi\prod_{\eta\ne\xi}(\xi-\eta)$ times the divided difference of $e^{i\lambda t}$ on the cluster. This divided difference is uniformly bounded for bounded $t$. Indeed it is the leading coefficient of the interpolation polynomial. Apply repeated Rolle's theorem separately to the real and imaginary interpolation remainders to bound that coefficient by the derivative bound divided by the appropriate factorial. The cluster sizes are bounded. Thus the trace norm is at most $C_T w_\xi$.

If $(1+|\xi|)^{-s}/w_\xi$ is unbounded, choose $q+1$ distinct bad clusters where this ratio is as large as desired. Normalize each packet to unit weighted coefficient norm. Their disjoint spectra make them orthonormal in that norm. A combination of coefficient norm one annihilates any $q$ given linear readings, while its trace norm is arbitrarily small by the triangle inequality. This proves necessity.

## A rational function for the inverse weight

Use $t=k/D$, $w=\tan(t/2)$ and $J$ the largest edge length multiplied by $D$. Put $\Phi=(1+w^2)^J$, $N=2n$ for $n$ edges. Multiply every boundary row and the sensor row by $\Phi$ to get polynomial matrices $M$ and $P_*$, and define
$$B=\det M,\quad U=\|\operatorname{adj}M\|_F^2,\quad
 V=\|P_*\operatorname{adj}M\|_2^2,\quad
 \mathcal D=2\partial_t+(1+w^2)\partial_w.$$
All variables here are real. Sums of squares define polynomials. At a mode, $U$ is the sum of all principal cofactors of $M^*M$ and $V=\det(M^*M+P_*^*P_*)$ by expansion into squared minors and $\det M=0$.

At a simple mode the adjugate has rank one and its image is the coefficient line of the mode. The Euclidean coefficient norm is uniformly comparable to the function norm at high frequency, since on each edge the Gram matrix of sine and cosine tends to half the edge length times identity by integration. Thus $|d_\xi|^2\asymp V/(\Phi^2 U)$. Along the graph, $B=\pm \Phi^N E(Dt)$, and at a zero $\mathcal D B=\pm2D\Phi^N E'(Dt)$. The signs allow harmless determinant row swaps. Hence the rational expression

$$X(t,w)=\frac{4t^{2r}\Phi^{2N+2}U}{(\mathcal D B)^2 V}$$

is comparable to $w_\xi^{-2}$ at high finite-chart hits. Here the variable $w$ inside $X$ is the half-angle coordinate, distinct from the frequency weight $w_\xi$.

Let $H$ be the first noninvariant square-free quotient of the secular determinant from [EngineSpectra](../EngineSpectra/Proof.md). Using the earlier column clearings instead of the common $\Phi$ only changes invariant factors. Remove polynomial content in $t$ and work over $\mathbb Q(t)$ when needed. If $d=\deg_w H>0$, take
$$Z(t)=\sum_{H(t,w)=0}X(t,w).$$
The sum runs over all $d$ roots at generic $t$. Its denominator is valid in the quotient algebra. A common positive-degree factor with $\mathcal D B$ or $V$ would recur at infinitely many actual hits and violate either simplicity or injectivity. The same argument rules out $U$ vanishing identically on a branch.

For sufficiently large positive **and negative** real $t$, the roots of $H$ are distinct and real. The norm-preserving propagation proof for real phase roots uses only $Dt$ real and nonzero, so applies to either sign. At generic large absolute $t$ the terms of $Z$ are strictly positive by the squared expressions and the finitely many exclusions given by resultants. The sum is a rational function as shown next. Its degree at infinity, numerator degree minus denominator degree, is therefore an even integer $2s_1$ since the leading sign agrees at both ends.

Each $X$ is $O(t^{2s_1})$ for large positive $t$. At least one fixed ordered branch satisfies $X\ge c t^{2s_1}$ for all sufficiently large $t$ with a positive rational $c$. Indeed choose $c$ smaller than the leading constant of the trace divided by $d$. The comparison holds somewhere among the roots for each sufficiently large $t$. On each ordered branch its truth eventually stabilizes. After clearing denominators, split off the gcd of the comparison polynomial with $H$. The shared roots give equality throughout their branches and the other roots avoid zeros eventually by a nonzero resultant. Branch membership cannot change once roots are simple and separated. This proves the assertion. The [phase recurrence argument](../EngineSpectra/Proof.md) supplies unboundedly many actual hits on the selected branch. Thus $s_1$ is exactly the least required order there.

At antipodal modes specialize the **uncleared** matrices at $t=(2j+1)\pi$ by signs, giving polynomial $U_\pi,V_\pi$ in $t$. Simplicity means $\deg_w B=2JN-1$. In the reciprocal chart the graph derivative of $E(Dt)$ at that phase equals, up to sign, half the leading coefficient $b_*(t)$ of $B$ in $w$. Therefore use $4t^{2r}U_\pi/(b_*^2 V_\pi)$ and take half its degree at infinity. This degree is again even by positivity on both tails. Take the maximum over the nonempty cases. The upper estimates hold at that integer order, and the lower examples exclude every smaller real order.

## Computing the trace without algebraic root extraction

For $X=A/C$, form the multiplication matrices of $A$ and $C$ on $\mathbb Q(t)[w]/H$ in the power basis of length $d$. Evaluation at the distinct roots diagonalizes these operators over a splitting field. The trace of $M_C^{-1}M_A$ is therefore $Z$. By Cramer's rule it is the sum of determinants with one column of $M_C$ replaced by the corresponding column of $M_A$, divided by $\det M_C$.

The program clears integer denominators and reduces the two polynomials by the same number of pseudo-division steps, multiplying by the leading coefficient of $H$ even for padded zero coefficients. Each further basis column multiplies by $w$ and reduces once more with the same scaling on both matrices. The resulting common column factors cancel in the determinant ratios. Fraction-free elimination keeps determinant signs in the sum. No algebraic eigenfunction samples or floating-point root fits enter the exponent.
