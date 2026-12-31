# Three coefficients and eleven tests for ternary visibility

The [twelve-edge cube inequality](../TernaryIncidenceBounds/Cubes.md) is equivalent to a norm comparison for just **three arbitrary matrices**. The denominator needs nine scalar evaluations and two evaluations at fixed pairs of three-dimensional unitaries. There are no support, positivity or reflection conditions on the coefficients.

We also determine the best constant for commuting label pairs and give a dimension-independent estimate for almost commuting labels. We use complex matrices, operator norms and generalized visibility, with unrestricted parent measurements.

## 1. The comparison

Let $\omega=\exp(2\pi\mathrm i/3)$, $\tau=\exp(2\pi\mathrm i/9)$, $X e_j=e_{j+1}$ and $Z e_j=\omega^j e_j$ with indices modulo three. For square matrices $A,B,C$ of one size write
$$
 F(U,V)= A\otimes I+B\otimes U+C\otimes V .
$$
Put
$$
 M=\max\left\{
 \max_{a,b=0,1,2}\|F(\omega^a,\omega^b)\|,\quad
 \max_{d=\pm1}\|F(\tau^d X,\tau^{-d}Z^d)\|
 \right\}.
$$
By Fourier inversion $M$ dominates the norm of each coefficient. For unitaries $U,V$ of the same size $r$ write
$$
 b(U,V)=\sup_{A,B,C\,\colon\, M\le1}\|F(U,V)\|
$$
over all finite coefficient sizes.

**Theorem 1.** If $\chi$ is the infimum of generalized visibility over all triples of ternary measurements in finite dimension, then
$$
 \chi^{-1/2}=\sup_{r,U,V} b(U,V).
$$
At fixed $U,V$ it suffices to take coefficient size $r$. In fact $b(U,V)^{-2}$ is the exact visibility of an explicit projective triple on dimension $27r$. Every projective triple of dimension $m$ has the same visibility as some such triple with $r=27m$. Thus the desired sharp inequality is precisely
$$
 \|F(U,V)\|\le \sqrt{1+s_*}\,M \tag{1}
$$
for all unitaries and coefficients, where $s_*$ is the [phase parameter](../TernaryPhaseOptimum/Root.md).

There is also an exact three-term trace norm version. With the same $M$ and with $\rho,\sigma$ arbitrary density matrices of the coefficient size, one has
$$
 \chi^{-1/2}
 =\sup_{M\le1,\rho,\sigma}\left(
 \|\sqrt\rho A\sqrt\sigma\|_1+
 \|\sqrt\rho B\sqrt\sigma\|_1+
 \|\sqrt\rho C\sqrt\sigma\|_1\right). \tag{2}
$$
All three summands use the same two densities.

## 2. A regular action on both sides of the incidence graph

Write the coordinates of $W=(\mathbb Z/3)^3$ as $0,1,2$ and let $P e_j=e_{j+1}$. Use the affine group
$$
 G=\{x\mapsto P^{\sum_i a_i}x+a\mid a\in W\}.
$$
Composition preserves this form since the coordinate sum is permutation invariant. The group acts regularly on points. It also acts regularly on coordinate lines. Indeed the stabilizer of $L_0=\langle e_0\rangle$ must have trivial permutation part to preserve direction, then translation along $e_0$ with coordinate sum zero, hence zero. There are 27 points and 27 lines.

Index points by $g^{-1}(0)$ and lines by $h^{-1}L_0$. Incidence means $hg^{-1}(0)\in L_0$, or equivalently
$$
 h=sg,\qquad s\in\{1,u,v\},\qquad
 u(x)=Px+e_0,\quad v(x)=P^{-1}x-e_0 .
$$
Write $z$ for translation by $(1,1,1)$. Direct composition gives
$$
 u^3=z,\quad v^3=z^{-1},\quad vu=zuv,\quad z^3=1,\quad z\ \text{central}.
$$
Indeed $uv$ and $vu$ translate by $e_0-e_1$ and $e_2-e_0$, respectively. The translations $uv,z$ span the coordinate-sum-zero plane, and $u$ supplies the missing cosets, so $u,v$ generate $G$. The displayed relations are a presentation since they reduce all words to $z^i u^j v^k$ with indices modulo three.

Let $\lambda$ be the left regular representation. Then
$$
 \|F(\lambda(u),\lambda(v))\|=M. \tag{3}
$$
On the fixed space of $\lambda(z)$ the generators commute and have cube one. At central eigenvalue $\omega^d$, $d=\pm1$, scale them by $\tau^{-d},\tau^d$ respectively. Now both cube to one and the first cycles the eigenspaces of the second in steps of exponent $d$. Carrying a basis from eigenvalue one around this cycle gives copies of $(X,Z^d)$. Conversely all eleven evaluations obey the relations with appropriate central action, and each unitary representation embeds in a multiple of the regular one by $\xi\mapsto |G|^{-1/2}\sum_g e_g\otimes\pi(g^{-1})\xi$. This proves (3).

## 3. Transferring arbitrary labels

In the [incidence theorem, Sections 1 and 2](../TernaryPhaseOptimum/Incidence.md) take adjoints of both the supported matrix and labels, giving line rows and point columns. For fixed unitary labels $L_{sg,g}$ of size $r$ the inverse square root of visibility equals the supremum of
$$
 \frac{\|[T_{sg,g}\otimes L_{sg,g}]\|}{\|T\|}
$$
over nonzero supported matrices $T$ with any block size. Unwritten entries are zero.

Write $T_s$ for the part on $h=sg$. Then
$$
 \left\|\sum_s T_s\otimes\lambda(s)\right\|=\|T\| .
$$
Indeed conjugating $T\otimes I$ by the unitary with diagonal blocks $I\otimes\lambda(g)$ multiplies its $(h,g)$ block in the last factor by $\lambda(hg^{-1})$. Consequently the triple $T_1,T_u,T_v$ has denominator exactly $\|T\|$.

First use labels constant on each matching, equal to $I,U,V$ respectively. The identity just proved bounds every ratio by $b(U,V)$. Conversely take $T$ with constant blocks $A,B,C$ on the three matchings, so $\|T\|=M$ by (3). Restrict the amplified operator to constant vectors in the group coordinate. This realizes $F(U,V)$, proving equality. At fixed $r$ take two unit vectors witnessing the norm of $F(U,V)$. Their coefficient-space supports each have dimension at most $r$ by Schmidt decomposition. Compress all three coefficients between these two supports, using the input support on the right and output support on the left, then pad by zero to size $r$. This preserves the tested matrix element and cannot increase $M$.

Now allow completely arbitrary labels. On $\ell^2(G)\otimes\mathbb C^r$ define unitaries
$$
 W_s(e_g\otimes\xi)=e_{sg}\otimes L_{sg,g}\xi .
$$
The operator $\sum_s T_s\otimes W_s$ preserves the subspace where the two group coordinates are equal. Restricting to it gives
$$
 \|[T_{sg,g}\otimes L_{sg,g}]\|\le\left\|\sum_s T_s\otimes W_s\right\|.
$$
Multiplying the last factor on the left by $W_1^*$ gives a bound by $\|T\| b(W_1^*W_u,W_1^*W_v)$.

In fact equality holds at the level of the optimized visibility constants. For arbitrary coefficients $A_s$ the norm of $\sum_s A_s\otimes W_s$ is exactly the amplified incidence norm with constant blocks $A_s$ and the original arbitrary labels. Its unamplified denominator is $M$. Thus $b(W_1^*W_u,W_1^*W_v)$ cannot exceed the original optimized ratio. This proves the exact transfer, including the size statement by the incidence theorem.

Finally, in optimizing $\|F(U,V)\|$ we may use three independent unitaries, by a common left multiplication. Pair against two unit vectors written as matrices of Hilbert-Schmidt norm one. For each coefficient $A_s$ the pairing is $\operatorname{Tr}(H^* A_s K U_s^{\mathsf T})$. Maximizing the real parts independently gives $\sum_s\|H^*A_s K\|_1$. Polar decomposition removes the partial isometries leaving $\rho=HH^*$ and $\sigma=KK^*$, and conversely one can take their square roots as $H,K$. This proves (2). $\square$

## 4. Exact commuting constant

**Theorem 2.** Over all commuting unitary pairs,
$$
 \sup b(U,V)=c=2\sqrt3\sin(\pi/9)=\frac{3}{1+2\cos(2\pi/9)}<\frac{237}{200}.
$$
In particular this class has an exact minimum visibility $c^{-2}>12/17$. The same constant $c$ works in place of $\sqrt{1+s_*}$ in (1) for scalar coefficients and completely arbitrary unitaries.

For scalars $a_j$, $0\le j\le2$, put
$$
 H(\theta)=\sum_j\max_{k=0,1,2}\operatorname{Re}(e^{-\mathrm i\theta}\omega^k a_j).
$$
The maximum over $\theta$ is the largest of the nine scalar character moduli, since a common cube root is immaterial. Each nonzero term integrates to $\sqrt3|a_j|$ over a period of length $2\pi/3$. Each has only one break per period. The breaks thus divide the circle into at most three arcs. On an arc of length $l$, integration gives exactly $2\sin(l/2)$ times the midpoint value since the function is a linear combination of sine and cosine there. Adding zero lengths if necessary and using concavity of sine gives
$$
 \sqrt3\sum_j |a_j|\le 6\sin(\pi/9)\max_\theta H(\theta).
$$
The all-zero case is immediate. Applying the inequality to matrix elements of $A,B,C$ between two unit vectors bounds every scalar phase evaluation in norm by $c M$. Joint diagonalization proves the commuting bound. For scalar coefficients the triangle inequality suffices for arbitrary labels.

For sharpness take $A=1,B=\tau,C=\tau^{-1}$. The three breaks are equally spaced modulo $2\pi/3$. The function $H$ is a translate of $(1+2\cos(2\pi/9))\cos\theta$ on each arc in coordinates centered at the midpoint, since translating by $2\pi/9$ permutes the terms. Thus the scalar maximum is $t=1+2\cos(2\pi/9)$ and $ct=3$.

We must check that neither three-dimensional test increases this denominator. Each gives $D=I+\alpha X+\beta Z^d$ with $|\alpha|=|\beta|=1$. For $D^*D$ the trace is nine and the trace of its square is 45. Indeed the six nonconstant terms of $D^*D$ are distinct orthogonal Weyl monomials with unit-modulus coefficients, and the constant term is $3I$. Also $\det D=1+\alpha^3+\beta^3$ by the two contributing permutations. Hence the characteristic polynomial is
$$
 x^3-9x^2+18x-|1+\alpha^3+\beta^3|^2 .
$$
For $x>t^2$ it is strictly positive. Indeed $t^3-3t^2+3=0$ by the triple-angle identity, and
$$
 x^3-9x^2+18x-9
 =(y^3-3y^2+3)(y^3+3y^2-3),\qquad y=\sqrt{x}>t>2.
$$
Thus $M=t$. Taking $U=\bar\tau,V=\tau$ gives numerator three. Finally $c^3-9c+9=0$ and $c<3/2$. The cubic decreases up to $3/2$ on the positive axis and is negative at $237/200$, proving the comparison. $\square$

## 5. A uniform noncommuting neighborhood

Write $\varepsilon=\|UV-VU\|$. For every integer $n\ge1$ one has
$$
 b(U,V)\le c+1-\cos\frac{\pi}{2n+2}+\frac n2\varepsilon . \tag{4}
$$
In particular (1) holds strictly for nonzero coefficients if $\varepsilon\le1/5000$. Take $n=25$ and use $1-\cos(\pi/52)<5/52^2$ and $c<237/200$ to get a bound below $119/100<\sqrt{17/12}<\sqrt{1+s_*}$.

To prove (4) take the real unit vector $w_j$ proportional to $\cos(\pi j/(2n+2))$ on $-n\le j\le n$ and zero elsewhere. Its overlap with its translate by one is $\cos(\pi/(2n+2))$ by the addition formula and vanishing boundary values. Also $\sum_j |j| w_j^2\le n/2$ by the following pairing. Pair the indices $j$ and $n+1-j$ for $1\le j\le n$ in the sum of distances. The smaller index has greater weight, so the mean conditioned on positive distance is at most $(n+1)/2$. The mass at zero is $1/(n+1)$ by summing the cosine squares, giving the stated bound.

Use the isometry $\xi\mapsto\sum_j w_j e_j\otimes U^j\xi$ into a cyclic list of length $2n+3$ tensored with the original space. Compress the commuting unitaries given by the backward shift on the list and by $V$ on the second factor. The first compression is $\cos(\pi/(2n+2))U$. The second is $\sum_j w_j^2 U^{-j} V U^j$, at distance at most $n\varepsilon/2$ from $V$ by telescoping. Apply Theorem 2 before compression and use $\|B\|,\|C\|\le M$ to obtain (4).

The estimates apply to the two unitaries of the comparison. Commutativity of these labels differs from compatibility of two input measurements. Theorem 1 allows completely arbitrary label pairs, for which the sharp constant in (1) remains undecided.

## 6. The same exact constant for three commutation phases

For any unitary representation $\pi$ of $G$ on a nonzero finite-dimensional space, put $S=\pi(u)$ and $T=\pi(v)$. Then
$$
 b(U\otimes S,V\otimes T)=b(U,V). \tag{5}
$$
In fact replacing the coefficients $A,B,C$ by $A\otimes I,B\otimes S,C\otimes T$ preserves $M$ exactly. By (3) this follows because $\pi(g)\otimes\lambda(g)$ is unitarily equivalent to $I\otimes\lambda(g)$ simultaneously for all $g$, using the diagonal change of basis with entries $\pi(h)$ at $h\in G$. This proves the upper inequality in (5). Applying it again with the conjugate representation proves the reverse since $\pi\otimes\bar\pi$ has a fixed unit vector, the normalized vectorization of the identity.

Consequently (4) holds with the smaller error
$$
 \varepsilon=\min_{d=0,1,2}\|VU-\omega^d UV\|.
$$
Indeed tensor with the conjugate of the test pair having commutation phase $\omega^d$ (use the trivial pair for $d=0$). The ordinary commutator of the tensor pair has exactly the norm in the minimum for this $d$. The constant $c$ is best possible separately at **each** exact commutation phase, by tensoring the scalar extremizer with the corresponding test pair. One can also use different phases on different common reducing summands by taking the maximum of the bounds. This proves (1) with room to spare for these classes, without restricting the orders of $U,V$ themselves.

There is a strict distinction between scalar and matrix coefficients here. The [size-two incidence construction](../TernaryPhaseOptimum/Incidence.md) at the minimizing phase furnishes $b(U,V)=\sqrt{1+s_*}>c$ by the transfer of Section 3, with $r=54$. Thus already at coefficient size at most 54 the optimal comparison exceeds the exact scalar constant.

## 7. Fixed spectra in the three-coefficient comparison

In (2) require $\rho=\sigma=\Omega$ from the [prescribed spectra theorem](Spectra.md), at fixed $N,q$ and variable admissible multiplicity. The resulting supremum is exactly $C_{N,q}$ there. Indeed constant blocks on the three matchings give the required incidence contraction by (3), with identical objective after dividing the incidence sum by 27. Conversely use the three coefficients $T_s$ of Section 3 from any incidence contraction and density $I_{27}\otimes\Omega/27$. This is the prescribed density with multiplicity increased by a factor 27, up to reordering. Each matching contributes the sum of the individual trace norms divided by 27 because its nonzero blocks have disjoint row and column indices. This proves equality.

Thus the uniform approximation there applies with just three coefficients, identical fixed weights and the eleven norm bounds. The remaining free multiplicity is unbounded. Neither (4) nor the fixed spectra argument proves (1) for all pairs.
