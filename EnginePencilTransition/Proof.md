# A double real root costs an extra fractional power

Assume every triple of the four positive algebraic lengths is rationally independent but the four together have rank three. Use [the same packet model and time window](../EngineOrientedStrings/Proof.md), with prescribed rows
$$
U=\begin{pmatrix}1&0&1&1\\0&1&1&-1/b\end{pmatrix},
\qquad b>0\text{ algebraic}.
$$
Every two columns are independent. For a nonzero rational relation $(a_j)$ write $c_j=a_j\ell_j$. Set
$$
\Delta=(c_1+c_3+b(c_2+c_3))^2-4bc_1c_2.
$$
We prove that the infimum of $t=s+1$ is $1/2$ for $\Delta<0$, $2/3$ for $\Delta>0$, and $4/5$ for $\Delta=0$.

## The small cluster gain

For each target mode choose a nearest signed nonzero frequency on every string and subtract the target frequency. Write $x$ for these offsets **divided by $\pi$**. They remain bounded. When all are sufficiently small the relation $\sum c_j x_j=0$ is exact by clearing denominators, since the corresponding integer combination of mode numbers must vanish. Fixing the target offset to zero leaves a two-dimensional plane. Denote the diameter by $\rho$. In this plane it is equivalent to any fixed norm. No nonzero point of the plane has three equal coordinates, since all $c_j$ are nonzero and sum to zero.

With $D=\operatorname{diag}(x)$ let $\mu(x)$ be the least gain on unit vectors of the stacked matrix with blocks $U,UD,UD^2$. Let $P(x)$ be the determinant of $UD$ restricted to $\ker U$ using the basis from [the circuit proof](../EngineOrientedStrings/Proof.md). For $0<\rho\le1$,
$$
\mu(x)\asymp \rho^2+|P(x)|/\rho.
\tag{1}
$$
Indeed the restriction is a two by two matrix with largest singular value comparable to $\rho$. Its entries include $x_3-x_1,x_4-x_1,x_3-x_2$ up to fixed signs, and are all bounded by a constant times $\rho$. The smaller singular value is therefore comparable to $|P|/\rho$. A minimizing unit vector in the kernel gives the upper bound. For the lower bound, the component perpendicular to the kernel is controlled by the first block. Hence on any vector the first two blocks control its norm times $|P|/\rho$ by orthogonal decomposition and boundedness of $UD$.

For the other lower bound divide the offsets by $\rho$. The stack is injective on this compact normalized set. For a specified column choose a constant row killing one other column, choosing the one at the same offset if such a column exists. Multiply by a polynomial vanishing at the two remaining offsets, of degree at most two. This isolates the specified column, since every two columns are independent and no triple of offsets coincides. Compactness and rescaling the lower blocks give gain at least a fixed multiple of $\rho^2$. This proves (1).

The determinant on the plane modulo translations is a nonzero scalar times the quadratic in [the circuit calculation](../EngineOrientedStrings/Proof.md), with discriminant $\Delta$. Translation to any target section is a linear isomorphism. If $\Delta<0$ then $\mu\asymp\rho$. For $\Delta>0$ split the plane into finitely many angular regions choosing as $v$ the smaller in modulus of the two distinct linear factors. The other factor has size comparable to $\rho$. For $\Delta=0$ let $v$ be the repeated linear factor. All these forms can be taken algebraic because the offsets have been divided by $\pi$. Thus
$$
\mu\asymp
\begin{cases}
\rho^2+|v| & \Delta>0,\\
\rho^2+|v|^2/\rho & \Delta=0.
\end{cases}
\tag{2}
$$

## Arithmetic lower estimates on the gain

Let $n>0$ be the reference mode on the target string and take the ratios $\alpha,\beta$ of any two other lengths to its length. The signed approximation errors $n\alpha-p,n\beta-r$ give algebraic linear coordinates on this plane, since the corresponding offsets are their negatives divided by the respective lengths. For any two independent algebraic linear forms $v,w$ in these coordinates and every $\varepsilon>0$,
$$
|vw|\ge C_\varepsilon n^{-1-\varepsilon}
\tag{3}
$$
for sufficiently large $n$ in a bounded cluster. Apply [Schmidt's Subspace Theorem](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/IntroductionTranscendentalNumbers.pdf) to the three independent algebraic linear forms $n,v,w$ on the integer vector $(n,p,r)$ of height comparable to $n$. Infinitely many violations with unit constant would place infinitely many of the vectors in one proper rational subspace. Dividing by $n$ gives a rational dependence among $1,\alpha,\beta$, impossible. This is the [independent-product argument](../EngineStringPorts/Proof.md) after an algebraic change of the two error coordinates.

Complete each relevant $v$ to such a pair. Since $|w|\le C\rho$, put $h=n^{-1-\varepsilon}$ to obtain $|v|\ge c h/\rho$ and $\rho\ge c'\sqrt h$. Thus in the negative case $\mu\gtrsim h^{1/2}$. For the positive case (2) gives $\mu\gtrsim\rho^2+h/\rho\gtrsim h^{2/3}$. For the zero case it gives $\mu\gtrsim\rho^2+h^2/\rho^3\gtrsim h^{4/5}$. Negative modes follow by reflection. Finite exceptions have positive gain by the same interpolation argument.

A scaled left inverse produces bounded row polynomials with these gains. Changing back from divided offsets costs fixed constants. Outside small clusters the [partial-cluster construction](../EngineOrientedStrings/Proof.md) gives order $t=1/2+\varepsilon$ using only independence of every two columns and of every triple of lengths. The [simultaneous Fourier test](../EngineGenericStrings/Proof.md) proves all strict upper orders.

## Matching packets

Any triple requires $t\ge1/2$. For the other cases select one zero line of the quadratic and take algebraic coordinates $v,w$ as above. Fix a reference string and clear the denominators expressing all ratios in terms of $1,\alpha,\beta$. As in [the anisotropic construction](../EngineStringRanks/Proof.md), integer approximations to the two basis ratios give genuine mode offsets by a fixed linear isomorphism after a common integer scaling of mode numbers. Choose the coordinates on the errors by pulling $v,w$ back under this isomorphism.

For $\Delta>0$ pigeonhole the fractional parts of successive multiples of $(\alpha,\beta)$ in boxes of widths $L^{-2},L^{-1}$ in the two coordinates. Only $O(L^3)$ boxes meet the transformed unit square. Subtraction gives unbounded reference modes $n\le C L^3$, with $|v|\le C L^{-2}$ and $|w|\le C L^{-1}$. Thus (1) gives $\mu\le C L^{-2}\le C' n^{-2/3}$.

For $\Delta=0$ use widths $L^{-3},L^{-2}$. Then $n\le C L^5$, $|v|\le C L^{-3}$ and $\rho\le C L^{-2}$. Crucially (3) also gives
$$
\rho\ge c_\varepsilon n^{-1-\varepsilon}L^3
\ge c'_\varepsilon L^{-2-5\varepsilon}.
$$
Consequently $\mu\le C_\varepsilon L^{-4+5\varepsilon}\le C'_\varepsilon n^{-4/5+\varepsilon}$ for arbitrarily small positive $\varepsilon$.

In both constructions take a minimizing unit vector of the stack, multiply by the reference frequency and divide entrywise by the derivative multipliers. The unweighted packet norm stays comparable to one. Taylor expansion about the reference through degree two gives trace norm at most $C n(\mu+\rho^3)\le C'n\mu$ on a fixed interval by (1). This excludes every smaller order and completes the proof.

## Exact sign

The implementation takes rational $b$ and the [power basis](../EngineStringPencils/README.md). Signed coordinate minors give the rational relation. Polynomial reduction modulo the irreducible defining polynomial detects zero exactly. For a nonzero remainder, rational bisection of the positive root and interval evaluation eventually separate its sign from zero by continuity.
