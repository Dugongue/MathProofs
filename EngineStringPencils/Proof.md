# A pencil estimate for strings with two missing reports

Use the [finite packet and moving fault model](../EngineStringCodes/Proof.md). Write $q=m-2$, $p=r_*-1$. The desired estimate at order $s$ bounds the weighted coefficient norm with weights $(1+|\lambda|)^{-s}$ by the observed trace norm. It suffices to construct $q$ channels without faults, then use the Vandermonde encoding with $2a+b$ extra rows. Conversely discard $2a+b$ fixed rows for the lower bound.

## The obstruction that determines the optimum

Fix a group of $m-1$ strings of rank $p+1$. With only $q$ surviving channels there is a unit vector of dependence among these columns. For $p=0$ all these lengths are rationally proportional, so infinitely many exact frequency coincidences are invisible. Otherwise the simultaneous approximation argument in [the channel proof](../EngineStringCodes/Proof.md) gives arbitrarily high clusters of one frequency per string of diameter $O(\omega^{-1/p})$ around a reference frequency $\omega$. Divide the dependence vector by the respective derivative multipliers and multiply by $\omega$. This gives a packet of comparable-to-one unweighted norm. Its joint trace on any fixed time interval is $O(\omega^{1-1/p})$ by cancellation of the common phase. Thus no exponent below $1/p-1$ is possible. The same disjoint-packet argument as in that proof allows finitely many supplementary scalar linear readings.

Suppose $p\ge1$. For the upper bound we need the reverse estimate on **every** set of $m-1$ strings. For any $\varepsilon>0$ a choice of one signed nonzero frequency per string in that set, all within bounded distance of some $\omega$, has diameter at least
$$c_\varepsilon(1+|\omega|)^{-1/p-\varepsilon}.$$
For each string set and reference string choose $p$ length ratios independent over the rationals modulo one, possible by its rank. The [Subspace Theorem estimate](../EngineStringPorts/Proof.md) applied to these ratios bounds the maximum distance to integers at denominator $|n|$ below by $c_\varepsilon |n|^{-1/p-\varepsilon}$. Taking $n$ from the reference frequency $\lambda=\pi n/\ell$ proves the diameter bound by scaling. For bounded frequencies only finitely many choices occur and exact coincidence of $m-1$ strings is impossible.

## The two extra rows of a matrix pencil

Choose complex points $z_j=j+i j^2$ for $j=1,\ldots,m$. No three are collinear. No four are concyclic, since substituting $y=x^2$ into a circle equation gives a monic quartic with zero cubic coefficient, whose four roots cannot all be positive. Consequently the cross ratio of any four is nonreal. Indeed a fractional linear map taking three of them to $0,1,\infty$ takes the circle through them onto the extended real line, as follows by substituting the map in the condition of equality to its conjugate.

Choose a $q$ by $m$ matrix $U$ with kernel spanned by the ones vector and $z$. For example take for each $j\ge3$ a row supported in positions $1,2,j$ with entries $(z_j-z_2,z_1-z_j,z_2-z_1)$. These rows are independent by their last coordinates and annihilate both specified vectors.

Let $x_1,\ldots,x_m$ be real numbers in a fixed bounded interval, of diameter $\Delta>0$, and let $\eta>0$ be the smallest diameter after deleting one. We claim that for each coordinate $j$ there is a row polynomial $P_j(x)$ of degree at most one, with $q$ entries and uniformly bounded coefficients, such that
$$P_j(x_i)U_i=0\quad(i\ne j),\qquad |P_j(x_j)U_j|\ge c\eta,$$
where $U_i$ is the $i$th column. Constants may depend on $U$ and the fixed bound.

Relabel four indices as the smallest, second smallest, penultimate and largest values, in that order. Use the corresponding points $z_1,\ldots,z_4$ in this calculation. Put $a^3,a^4$ equal to the two triple rows given above on these four positions. They belong to the row space of $U$ even after relabeling. Append the two rows $a^3\operatorname{diag}(x)$ and $a^4\operatorname{diag}(x)$ to $U$. The resulting square determinant is a fixed nonzero constant times the determinant of the two appended rows restricted to the kernel basis $(\mathbf1,z)$. This follows by an invertible column change completing that kernel basis.

Writing $h_i=x_i-x_1$, the latter determinant is
$$A h_4(h_2-h_3)+B h_3(h_2-h_4),$$
with
$$A=(z_1-z_3)(z_2-z_1)(z_4-z_2),\qquad
B=(z_2-z_1)(z_1-z_4)(z_2-z_3).$$
This follows by subtracting $x_1$ times the original triple rows and expanding. The ratio $A/B$ is nonreal by the cross-ratio property. Hence the modulus is bounded below by a positive constant times
$$(x_3-x_1)(x_4-x_2)\ge\Delta\eta/2.$$
Indeed these two gaps have minimum $\eta$ and their sum is at least $\Delta$. The constants are uniform over finitely many index choices.

Subtracting $x_1$ times the unweighted rows leaves both appended rows of size $O(\Delta)$ without changing the determinant. Every cofactor retains at least one of these rows, so each cofactor is $O(\Delta)$. The inverse thus has entries $O(1/\eta)$. Multiply its $j$th row by $\eta$. Since the appended rows are fixed combinations of the original rows multiplied columnwise by $x_i-x_1$, this yields the required degree-one row polynomial. This proves the claim even with repeated coordinates provided $\eta>0$.

## Turning the pencil into simultaneous Fourier estimates

For a desired nonzero signed frequency $\lambda$ of string $j$, take $\lambda_i$ the nearest nonzero signed frequency of each string to $\lambda$ with $\lambda_j=\lambda$. These offsets are uniformly bounded by the fixed frequency spacings. Apply the claim to $x_i=\lambda_i-\lambda$. Its $\eta$ has the stated arithmetic lower bound. Use the vector test function

$$F_\lambda(z)=P_j(z-\lambda)\prod_{i=1}^m
 \frac{\sin(\ell_i z)}{z-\lambda_i}.$$

Each factor has its singularity removed at $\lambda_i$. At every other frequency of that string the factor vanishes. At the chosen neighbors the pencil annihilates all but the desired column, including any other string at exactly $\lambda$. The scalar product of sine quotients at $\lambda$ is bounded away from zero uniformly. At high frequencies each quotient there is a signed sinc over at most half a spacing. At bounded frequencies only finitely many choices occur and a zero at $\lambda$ is always removed.

Each sine quotient is a transform of a modulated interval indicator supported in $[-\ell_i,\ell_i]$, because $\ell_i\lambda_i$ is a multiple of $\pi$. The linear term of $P_j$ cancels the denominator $z-\lambda$ of the $j$th factor and leaves a sine translating the convolution of the others. Thus each entry is the transform of a square-integrable kernel supported in the interval of radius $\sum_i\ell_i$. For real $z$ the test functions satisfy
$$\|F_\lambda(z)\|\le C(1+|z-\lambda|)^{1-m}$$
since the offsets are bounded and the coefficients of $P_j$ are uniformly bounded. All centers belong to finitely many arithmetic progressions and have bounded multiplicity. The sum of these envelopes at any point is bounded, as is the integral of each envelope. By Cauchy–Schwarz, finite linear combinations of these functions have squared $L^2$ norm bounded by a constant times the squared coefficient norm. Plancherel and duality give the simultaneous analysis bound for the time kernels.

Testing the measured trace isolates each input coefficient multiplied by at least $c|\lambda|\eta$, using the derivative multiplier. Thus the estimate holds for $s=1/p-1+\varepsilon$ for every positive $\varepsilon$. Adding the Vandermonde outer code as in [EngineStringCodes](../EngineStringCodes/Proof.md) handles arbitrary changing fault sets by pointwise inversion of the surviving rows.

## A sufficient condition for the endpoint

Suppose all lengths belong to a number field of degree $p+1$. Then each selected set of $p$ ratios $\alpha_j$ together with one forms a basis. We show directly that $\max_j\|n\alpha_j\|\ge c n^{-1/p}$ for every positive integer $n$.

Let $m_j$ be the nearest integers. By pigeonholing dot products modulo $n$ from the grid $0,\ldots,\lceil n^{1/p}\rceil$ in $p$ coordinates, find a nonzero integer vector $b$ of size $O(n^{1/p})$ with $b\cdot m$ divisible by $n$. Put $b_0=-b\cdot m/n$, of the same order. Then
$$\beta=b_0+\sum b_j\alpha_j\ne0,\qquad
|\beta|\le C n^{1/p-1}\max_j\|n\alpha_j\|.$$
A fixed positive multiple of each basis element is an algebraic integer. The norm of the corresponding multiple of $\beta$ is a nonzero integer. The other $p$ conjugates have size $O(n^{1/p})$ each, so $|\beta|\ge c/n$. This gives the desired maximum-distance bound with no slack. Using it in the diameter estimate proves the endpoint.
