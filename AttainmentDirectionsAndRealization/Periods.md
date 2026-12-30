# Decidable directions with noncomputable exact periods

Use the notation and transfer lemma of [Channel directions](ShahCone30.md). For a primitive count vector $v$ on an attained ray define
$$g(v)=\gcd\{m>0:mv\in S\}.$$
Successful multipliers eventually coincide with multiples of $g(v)$. Indeed finitely many witnesses achieve this gcd. After dividing by it they generate every residue modulo the first reduced witness because a submonoid of a finite group is a subgroup. Adding that witness fills the tail.

Compare the distinction between exact widths and their gcd in [Li, §5](https://hexagonmath.org/pdf/2612.10179v1). Here even the existence of a uniform first-witness bound does not ensure effective periods.

**Theorem.** Fix a prime $P$ coprime to $210 R_0$, with $R_0$ the absolute constant in the transfer lemma. For each computably enumerable $E\subseteq\mathbb N$ there exist three fixed connected graphs satisfying the common capacity identity, with a decidable direction set independent of $E$, and explicit primitive vectors $v_e$ independent of $E$, such that
$$
g(v_e)=\begin{cases}1&e\in E,\\P&e\notin E.\end{cases}
$$
One can give a successful multiplier on every attained ray by a single algorithm independent of $E$. For a complete $E$ the test for eventual success of every multiplier on these indexed rays is therefore computably enumerable complete.

## Geometry

Use the first two coordinates of the probability simplex, restoring the third by subtraction from one. Put $r_e=2^{-e-1}$ and $z_e=(r_e,r_e^2)$. Let $D$ be the rational convex hull of these points and the origin. Each $z_e$ is exposed by $y-2r_e x+r_e^2$, which evaluates on the parabola to the squared difference of abscissae. Its primitive vector $v_e$ has length $N_e=4^{e+1}$ by the second coordinate.

At abscissa zero only the origin occurs. For $0<x\le 1/2$, locate consecutive abscissae bracketing $x$. The lower ordinate is the interpolation along their chord since all other listed points lie above the extended chord. The upper ordinate is $x/2$ from the two extreme abscissae. Rational interpolation fills this interval and computes a decomposition. This proves decidability.

## Four modes

Use four disjoint copies of the program tiles in Channel directions with mode constant across both neighbors. Two default modes recognize all listed points including the origin by a fixed program. Two optional modes recognize just $z_e$ for $e\in E$. In each default mode a horizontally constant phase modulo $P$ advances by one on every vertical step, including reset. Optional modes have no phase. In each program allow any number of idle steps after acceptance before entering halt. They preserve the registers and continue the auxiliary clock. This allows every sufficiently large run length for a fixed acceptance. A finite return still requires acceptance.

For each pair of modes the first uses the original counter and auxiliary parameters. In the second use counter averages $5^{-m}$ with factors $5,1/5,1$. The positivity guard still works since a positive counter has average at most $1/2$ and its floor-difference row has no adjacent ones. The auxiliary entries range from 1 to 35. Start at average 35, multiply by 5 when at most 7 and divide by 7 otherwise. This preserves $[1,35]$. The floor carries for both kinds of update lie in $[-1,5]$ with denominator dividing 35. The determinant contradiction uses $5^a7^{-b}\ne1$ for nonnegative multiplicities of positive sum. All accumulator and color rules are unchanged.

The mode projections reduce both translations since the neighbor mode always agrees. They commute with every tile projection. In each nonzero summand the frequency vector is a rational average of accepted tuples by the simultaneous eigenvector argument, forgetting phases. In a default summand the phase projections are cyclically permuted under vertical translation, so its dimension is divisible by $P$.

The default periodic runs realize all listed points by choosing lengths divisible by $P$. Conversely the operator summands give only rational mixtures of listed points. Thus the direction set is exactly $D$. Default periodic sizes are independent of $E$ and their counts always give exact codes by forward transfer. Combine their witnesses according to the rational decomposition, clearing denominators, for the asserted uniform algorithm.

## Periods

By exposure at $z_e$, every contributing summand uses only that point. If $e\notin E$ all summands are default. The dimension formula at counts $m v_e$ gives
$$P\mid m N_e R^{2mN_e}.$$
Since $R$ is a power of $R_0$, this forces $P\mid m$.

Choose denominator $N_e$ for the rounds in a periodic run. The first default mode permits horizontal width $N_e A$ with $A$ supported only on primes 2 and 3. Indeed the color and accumulator denominators divide $N_e$ and all other denominators use only those primes. The second permits width $N_e B$ with $B$ supported only on 5 and 7 by the same reasoning. Choose vertical lengths $P2^a$ and $P5^b$ for sufficiently large exponents **before** choosing these widths, which can depend on the lengths. The resulting successful multipliers $P2^a A$ and $P5^b B$ have gcd $P$. For $e\in E$ use the optional modes with heights $2^a$ and $5^b$ instead. Their multipliers are coprime. This proves both cases.

For complete $E$ there is no computable bound in $e$ beyond which each of these rays has settled into its final pattern. Testing one multiplier coprime to $P$ beyond such a bound would decide $E$.

