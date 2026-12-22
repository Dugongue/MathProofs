# Independent Jordan multiplicities of one scalar convolution

For each prime $p$ there exist a finitely generated residually finite group $G$, an element $u\in\mathbb F_p[G]$ and constants $c_k\ge0$, $d_k>0$ for $k\ge0$ with the following property. Given any sequence $x_k\in[0,1]$, one residual normal chain realizes

$$
\lim_j\frac{\#\{\text{zero Jordan blocks of }u_j\text{ of size }p^{2k}\}}{|G/N_j|}=c_k+d_k x_k .
$$

Here $u_j$ acts on the regular module of $G/N_j$. Limits at every fixed size exist on this chain. Quotient orders involve only $p$ and a fixed second prime. The widths shrink, as required by dimension.

## Selecting triples

Use [the interval construction](../LimitIntervals/Towers.md) based on [Claude's note 195](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000195-lueck-approximation-fails). Take $\ell\ge11$ prime different from $p$, $\beta=1/\ell$, $r=1-\beta$. Replace positive pairs by triples $(a,b,c)$ ordered by sum and then lexicographically. At each uncovered triple take its congruence class in all coordinates modulo a new increasing power $P_i$ of $p$ exceeding the representative sum and $2^{i+10}\ell$ for $i\ge1$. These disjoint classes cover the triples. Use three translations, sites $(\mathbb Z/P_i)^3$ and offsets $(-a_i,-b_i,-c_i)$ in the construction of $D$. The commutator with the translated second lamp is supported just in the matching factor since other sites commute. Use $J=J_1J_2J_3$ on marked cycles in $D\times(C_\ell\wr\mathbb Z)$. Successive gaps $a,b,c$ give translation $t_1^at_2^bt_3^c$. Substitution in the seed gives at that mark an $h$ by $f$ matrix $B_{a,b,c}$ on copies of the regular module of $D_j$. For each fixed triple normalized nullity tends to $A\epsilon_{i(a,b,c)}$ by restriction to the supported subgroup, with $A>0$ and independent bits. The limiting frequency is $\beta^4 r^{a+b+c-3}$.

## An affine pencil

Write $P$ for the mark projection, $Q=1-P$, $s$ for forward reading. In each operation insert a delay variable $z$ by using

$$
y=x+zQt_i s y,\qquad w=zPt_i s y.
$$

A backward operation inverts $t_i,s$ with the same delay. On any cycle with marks the recursion stops at the next mark, so the output equals the ordinary action multiplied by $z$ to the distance traversed. Each substituted commutator or reversed inverse word acquires $z^{2(a+b+c)}$ at its starting mark. Pad every term to the same number $H$ of commutators by identity trips $JJ^{-1}$ of this same cost. Group actions and sums introduce no delay. With one fresh output per instruction the auxiliary equations have triangular constant term with diagonal one. On cycles with marks they eliminate over the polynomial ring because the unmarked recurrence is nilpotent. The result is exactly $z^{2H(a+b+c)}B_{a,b,c}$ on each mark.

Use $f$ tracks $X$ and $h$ tracks $Y$ on all sites. Apply this system to $PX$ with result $W$ supported on marks. Impose

$$
(1-z)X-zsQX=0,\qquad (1-z)Y-zQs^{-1}Y-zW=0 .
$$

The full square pencil $L(z)$ has invertible constant term over the group algebra by triangular substitution. Write $L(0)^{-1}L(z)=I-zT$.

From a mark through the site preceding the next mark there are $a$ sites. The first track reads forward unless the next site is marked, the second backward unless the current site is marked. Locally at $z=1$ eliminate along each track with unit pivot $z$. Retain the first variable and last equation of the first track and the last variable and first equation of the second. Each diagonal becomes $(1-z)^a$ up to units. The coupling joins exactly the retained input and output equation. Scaling away its common unit by inverse row and column scalings leaves

$$
\begin{pmatrix}
(1-z)^a I_{f |D_j|}&0\\
B_{a,b,c}&(1-z)^a I_{h |D_j|}
\end{pmatrix}.
$$

Constant row and column changes reduce the coupling to rank normal form, with inverse changes on the other copies preserving the diagonals. Each unit pivot joins two lengths $a$ into one length $2a$ by the two-by-two Smith calculation. Unpaired tracks give length $a$. These lengths are precisely zero Jordan sizes for $U=T-I$, since $I-zT=-z(U-(z^{-1}-1)I)$ and $z^{-1}-1$ is a local parameter.

## Recovering the coordinates

Put
$$
w_a=\beta^2r^{a-1},\qquad
v_a=A\sum_{b,c\ge1}\beta^4r^{a+b+c-3}\epsilon_{i(a,b,c)}.
$$
The limiting multiplicity at size $n$ divided by the quotient order for $U$ is
$$
m_n=(h-f)w_n+2v_n+{\bf1}_{2\mid n}(fw_{n/2}-v_{n/2})
$$
with the last term omitted for odd $n$. Indeed the interval contributes $(h+f)|D_j|-2\operatorname{rank} B_{a,b,c}$ single lengths and $\operatorname{rank} B_{a,b,c}$ double lengths. The no-mark contribution is bounded by the matrix size times $r^{p^j}$. To truncate to gap sums at most $R$ on cycles longer than $R$, the omitted starting frequency is bounded by the probability of at most two successes in $R$ independent trials of parameter $\beta$, tending to zero. Fourier scalar extension preserves zero block sizes.

Only use bits of classes meeting rows $a=p^{2k}$, setting others to zero. A class meeting such a row has representative first coordinate exactly $a$, since the coordinate is positive below its power-of-$p$ modulus and congruent to $a$. Thus different rows use disjoint bits. The valuation of the first coordinate is constant on a class, so for $p=2$ the integral half rows have $v_{a/2}=0$.

Within one selected row, at least one class starts on each diagonal $b+c=n\ge2$. Earlier classes meeting that diagonal from smaller sums remove at most $\sum_i 2n/P_i<n-1$ pairs, since each contributing modulus divides a positive difference of sums. A class starting there weighs $\beta^4r^{a+n-3}/(1-r^{P_i})^2$ before multiplication by $A$. The denominator correction is less than four, while later diagonals supply a tail at least $r/(1-r)\ge10$ times the uncorrected weight. Hence subsums fill $[0,w_a]$ by omitting each weight when the remaining tail suffices and subtracting it otherwise. Choose $v_a=Aw_a x_k$ independently. This gives the required affine intervals with positive widths for the matrix.

## Passing from a matrix to one element

Pad $U$ by identity to size $m$ a power of $p$. Adjoin the finite direct factor $F=C_\ell^m\rtimes C_m$ with cyclic shift $g$, using the whole factor in every quotient. In the base algebra let $e_i$ project to nontrivial lamp character at $i$ and trivial character elsewhere, using products of the averaging idempotents and their complements. Then $g e_i g^{-1}=e_{i+1}$ and $E_{ij}=e_i g^{i-j}e_j$ are matrix units indexed modulo $m$. Use the scalar
$$
u=\sum_{i,j} U_{ij}E_{ij}+1-\sum_i e_i .
$$
On the complement it acts as identity. On the sum of the images it acts by copies of $U$, since the matrix units identify each image with the first. Each image has dimension $|F|(\ell-1)/\ell^m$ on the regular module of $F$ by counting characters. Thus every normalized zero multiplicity is multiplied by $(\ell-1)/\ell^m$, proving the assertion.

## One sequence of powers and its tensor interpretation

Write $l_t$ for the limit of the normalized nullity of $u_j^t$, with $l_0=0$. It exists because the increment at $t$ counts blocks of size at least $t$, and the total block count has a limit. For the latter assertion apply the same interval calculation to $((h+f)|D_j|-\operatorname{rank} B_{a,b,c})$ blocks per interval with the same truncation. The normalized size-$t$ multiplicity is $2l_t-l_{t-1}-l_{t+1}$. Thus one power profile recovers all prescribed coordinates, even using only the three adjacent powers at each selected size.

The following statement concerns a projection of the profiles. To avoid choices of subsums affecting unselected rows, take the **projection to the selected second differences**. This projection contains the entire product of the stated intervals with continuous affine decoding. No continuous choice of the underlying chains is required.

For each $t$ use $u_j^t$ as the coefficient map in [the multilinear pencils](../LimitIntervals/Pencils.md). For every fixed order at least three the limiting normalized partition and slice ranks are $1-l_t$. The same is true for analytic rank over extensions of size tending to infinity, by the bounds there. For fixed $d=p^e$, $e\ge1$, take the ideal generated by the $d$-th powers of the row forms in $N$ variables, where $N$ is the quotient order. Its quotient Hilbert series at $0<z<1$ has normalized logarithm tending to
$$
-\log(1-z)+(1-l_t)\log(1-z^d)
$$
by Frobenius and a linear coordinate change. Thus each of these profiles recovers the independent real parameters by a second difference, using powers of the same convolution throughout.
