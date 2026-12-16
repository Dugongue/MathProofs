# The sign pattern of a four-string relation

Use the finite signed wave packets and time convention of [EngineStringRanks](../EngineStringRanks/Proof.md) with real mixing rows. Write $t=s+1$. Suppose first that four positive algebraic lengths have rational rank three, and every triple has rank three. Choose an integer relation
$$
\sum_{j=1}^4 a_j\ell_j=0,\qquad c_j=a_j\ell_j.
$$
Its coefficients are nonzero and unique up to scale. Call the relation balanced when two are positive and two negative.

The ordinary lower bound for two surviving channels is $t\ge1/2$ by any triple. The generic real estimate from [the exterior volume proof](../EngineStringRanks/Proof.md) gives all $t>2/3$. The exact infimum is $1/2$ in the balanced case and $2/3$ otherwise.

## Quadratic forms on the plane of offsets

For a real $2$ by $4$ mixer $U$ consider
$$
B(x)=\begin{bmatrix}U\\U\operatorname{diag}(x)\end{bmatrix}.
$$
Its determinant is a linear combination of
$$
P=(x_1-x_3)(x_2-x_4),\qquad Q=(x_1-x_4)(x_2-x_3).
$$
Indeed it is homogeneous of degree two, separately affine in each variable and unchanged by translating all entries. Setting $x_4=0$ leaves three pairwise cross terms whose coefficients sum to zero by evaluating at $(1,1,1,0)$ and translating. These are precisely the span of the two independent displayed forms.

On the plane $\sum c_jx_j=0$ modulo translations set $x_4=0$ and eliminate $x_3$. With $A=c_1+c_3$ and $B_0=c_2+c_3$ one obtains
$$
c_3(P+bQ)=b c_1 x_1^2+(A+bB_0)x_1x_2+c_2 x_2^2.
$$
Hence the discriminant is
$$
\Delta(b)=(A+bB_0)^2-4b c_1c_2
=B_0^2 b^2-2(c_1c_2+c_3c_4)b+A^2.
$$
The discriminant of this latter quadratic as a polynomial in $b$ is $16c_1c_2c_3c_4$, using $A B_0=c_1c_2-c_3c_4$.

## The unbalanced obstruction

Reorder and scale the relation to have $c_1,c_2,c_3>0$, $c_4<0$. Then $B_0>0$ and the latter discriminant is negative. Thus $\Delta(b)>0$ for every real $b$, and $Q$ alone has discriminant $B_0^2>0$ after multiplication by $c_3$. Every possible determinant therefore vanishes in at least one nonzero direction on the plane modulo translations, including the case of an identically zero determinant.

To connect this direction to integer frequencies, choose string four as reference. As in [the anisotropic approximation argument](../EngineStringRanks/Proof.md), take two independent ratios modulo one and express every ratio in that rational basis together with one. Clearing denominators produces a real linear map of two approximation errors $y=N\alpha-p$ to offsets $x$ with $x_4=0$. Its image is exactly the plane just used. It satisfies the relation because each rational basis coefficient in $\sum a_j\ell_j/\ell_4$ vanishes. It has rank two because the two chosen ratios give independent error coordinates.

Choose a unit direction $y_0$ mapped to a singular pencil and a unit vector $w$ in its kernel, so $Uw=U\operatorname{diag}(x(y_0))w=0$. Pigeonhole multiples of the ratio vector in boxes of widths $L^{-1}$ along this direction and $L^{-2}$ transversely. As proved in the cited argument this gives unbounded reference frequencies $\omega\le C L^3$ with offsets a multiple of $x(y_0)$ of size $O(L^{-1})$ plus an $O(L^{-2})$ error. The packet with coefficients $w$ multiplied by $\omega$ and divided by the derivative multipliers has unweighted norm comparable to one. Its trace after cancellation of the constant and directional linear terms is $O(\omega L^{-2})=O(\omega^{1-2/3})$. This forces $t\ge2/3$ for every real mixer. The generic estimate gives the matching infimum.

## A balanced integer mixer

Order the signs as $+,+,-,-$. There exists $b>0$ rational with $\Delta(b)<0$. If $B_0\ne0$, the quadratic in $b$ has positive discriminant and a strictly positive minimizer. If $B_0=0$, it decreases linearly without bound. The strict inequality allows rational approximation in either case. Take
$$
U=\begin{pmatrix}1&0&1&1\\0&1&1&-1/b\end{pmatrix}
$$
and clear the second row's denominator. Before clearing, restriction of $U\operatorname{diag}(x)$ to the kernel vectors $(-u-v,-u+v/b,u,v)$ gives determinant $-(P+bQ)/b$. Every two columns of $U$ are independent.

On the plane modulo translations the restriction is therefore invertible whenever the offsets have positive diameter. For bounded offsets this gives
$$
\sigma_{\min}(B(x))\ge C\operatorname{diam}(x)
$$
on the plane. Indeed subtract a constant and divide the offsets by their diameter. On the resulting compact family with minimum zero and maximum one the least singular value is bounded below. Passing back uses only a bounded row subtraction and multiplication of the lower two rows by the diameter, costing at most a constant times its reciprocal in inverse norm.

Fix a target $\lambda$ and take nearest signed nonzero frequency offsets $x_j$ including the target zero. Then
$$
\sum c_j x_j=\pi\sum a_j n_j\in\pi\mathbb Z.
$$
Choose $\delta>0$ so small that $\delta\sum|c_j|<\pi$. If all offsets have modulus below $\delta$, they lie on the plane. Every triple has rank three, so its diameter is at least $C_\varepsilon(1+|\lambda|)^{-1/2-\varepsilon}$ by the [simultaneous arithmetic estimate](../EngineStringPencils/Proof.md). The pencil bound supplies a row polynomial through degree one with uniformly bounded coefficients, killing the other columns at their respective offsets and returning at least this order on the target, by scaling a row of the inverse.

Otherwise keep only the offsets of modulus below $\delta$. If at most two remain, their columns are independent and constant rows suffice to isolate the target. For three remaining, the same two-block pencil restricted to those columns has least gain bounded below by a constant times their diameter. Indeed the kernel of the top block is a line generated by a vector with no zero entries. The second block kills this vector only when all three offsets agree. Normalize to diameter one and use compactness as before. The triple estimate now gives the same order. Multiply the resulting isolating row by $\prod (z-x_j)$ over the dropped indices. The degree is at most three, the coefficients stay bounded, and at the target the extra factors have moduli at least $\delta$.

Apply the [degree-three simultaneous Fourier test](../EngineGenericStrings/Proof.md). This gives every $t>1/2$. When the lengths belong to a field of degree three, the [field norm argument](../EngineStringPencils/Proof.md) gives the diameter lower bound with $\varepsilon=0$, proving the endpoint for this explicit mixer.

## Algorithm and scope

The code obtains the circuit by signed minors of three independent coordinate columns. To choose $b$ it tries increasing rational grids while enclosing the lengths in shrinking rational intervals. It uses integer square roots or bisection on the unique positive root in the [supported bases](../EngineStringPencils/README.md). The rational test bounds the squared linear term from above and $4b c_1c_2$ from below, so every accepted value has negative discriminant. A strict rational solution exists and is eventually tested with sufficient precision.

For four strings this completes all cases. Three proportional lengths give impossibility. Otherwise a triple of rank two forces $t\ge1$ and the upper bound (1) of [EngineStringRanks](../EngineStringRanks/Proof.md) is at most one. With every triple independent, rank four gives $t=1/2$ as infimum by the independent-length calculation. Rank three was proved above.

For $2q$ strings of total rank three with every triple independent and $q$ even, the code searches for a partition into balanced quadruples by branching on the block containing the least remaining index. A successful partition gives $q$ real rows attaining the infimum $1/2$ for $t$ by independent application on each block. Every $q+1$ lengths have rank three and supply the matching lower bound. Failure of this partition search alone does not imply impossibility. For other cases the algorithm returns the preceding exterior and bilinear bounds. The same conclusions hold on adding $2a+b$ encoded reports against moving corruptions and erasures as in [the fault argument](../EngineStringCodes/Proof.md).
