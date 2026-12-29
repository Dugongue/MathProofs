# A Schatten formula for archimedean box functionals

For $0<p\le1$ we give a family of multiplicative matrix quantities with two formulas. The first maximizes a Schatten expression after mapping the labels into Hilbert unit balls. The second minimizes a different Schatten expression after diagonal scaling. The quantities are monotone under exact box simulation, including when the simulating subsets can depend nonlinearly on the requested subsets. They therefore give functionals for arbitrary heights in the [archimedean variant](ArchimedeanHeights.md) of the weighted comparison.

The original [image definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Image.lean) of the anonymous project *gln* is used here for exact simulation. The [comparison absolute value in that project](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/AsymptoticSpectrum/Tensor/Scalars.lean) is nonarchimedean. The functional conclusion here concerns the separate archimedean variant stated below.

## 1. Two formulas

For a complex matrix $M$ write
$$
 \|M\|_a=\left(\sum_j s_j(M)^a\right)^{1/a},
 \qquad \|M\|_\infty=s_1(M)
$$
for positive $a$ and descending singular values $s_j$. Zero matrices give zero. A column contraction here means a matrix with each individual column of Euclidean norm at most one. For a nonzero rectangular matrix $T$ delete its zero rows and columns. For positive probability vectors $u,v$ on the remaining row and column labels use the diagonal matrices $D_u,D_v$ and put
$$
 M(u,v)=D_u^{-1/2} T D_v^{-1/2},\qquad
 \frac1q=\frac1p-1.
$$

**Theorem.** The following formulas agree:
$$
 \boxed{\displaystyle
 K_p(T)=\max_{A,B}\|ATB^*\|_p=\min_{u,v}\|M(u,v)\|_q .
 }\tag{1}
$$
The maximum is over column contractions of arbitrary finite target dimensions. Set $K_p(0)=0$. Then $K_p$ is multiplicative for Kronecker product and $K_p^p$ is additive for matrix direct sum.

At $p=1$ the maximum is the familiar dual Hilbert factorization norm, often written $\gamma_2^*$. Indeed taking trace norm allows a further operator contraction between the two families of vectors by singular value decomposition. Absorbing it into the second family gives the supremum of the modulus of the pairing with a matrix of inner products of two unit-ball families. We include the proof of both formulas for the entire range.

For any column contractions, write
$$
 ATB^*=(A D_u^{1/2})M(u,v)(B D_v^{1/2})^* .
$$
The two outside factors have Hilbert–Schmidt norm at most one. The Schatten product inequality with $1/p=1/2+1/q+1/2$ gives the upper bound in (1).

For clarity the inequality works even when $p,q<1$. Products of the first $j$ singular values of the product are bounded by the product of the corresponding quantities for its factors, by operator norms on exterior powers. Pad by zeros. Hence with $x_i$ the logarithms of singular values of the product and $y_i$ the sums of the logarithms for the factors, both descending, the partial sums of the $x_i$ are at most those of the $y_i$. Use $\log0=-\infty$. For any real $t$, maximizing the partial sums after subtracting $t$ per term gives $\sum_i(x_i-t)_+\le\sum_i(y_i-t)_+$. Integrate against $p^2 e^{pt}\,dt$ to obtain the inequality on sums of exponentials. Ordinary scalar Hölder now suffices with exponents $2/p,q/p,2/p$.

Suppose $p<1$. The minimum is interior since a weight tending to zero makes a nonzero entry unbounded. At a minimum set $M=M(u,v)$ and
$$
 Z=\operatorname{Tr}(MM^*)^{q/2}=\operatorname{Tr}(M^*M)^{q/2}.
$$
Differentiating gives
$$
 u_i=Z^{-1}[(MM^*)^{q/2}]_{ii},
 \qquad
 v_j=Z^{-1}[(M^*M)^{q/2}]_{jj}.
 \tag{2}
$$
Indeed the derivative of $Z$ in $u_i$ is $-q[(MM^*)^{q/2}]_{ii}/(2u_i)$. These derivatives agree under the sum constraint, and summation with weights $u_i$ gives the formula. To justify differentiation at rank deficiency, take the trace on the fixed range of $M^*$ while varying the row weights only. There $M^*M$ stays positive definite, and its derivative in $u_i$ is $-M^*e_ie_i^*M/u_i$. On positive definite matrices the trace derivative of a power $a$ in direction $E$ is $a\operatorname{Tr}(R^{a-1}E)$, for instance by a locally convergent power series about a scalar matrix and cyclicity. The calculation for columns is identical with the roles reversed.

By (2) the choices
$$
 A=Z^{-1/2}(MM^*)^{q/4}D_u^{-1/2},\qquad
 B=Z^{-1/2}(M^*M)^{q/4}D_v^{-1/2}
$$
are column contractions. The positive singular values of $ATB^*$ are $s_j(M)^{1+q}/Z$. Their $p$-expression is $Z^{1/p-1}=Z^{1/q}$ as wanted.

For $p=1$, take the limit from below. Output dimensions in the maximum may always be bounded by the respective input dimensions, by isometrically compressing the spans of the columns. Thus the feasible set is compact and the maximum converges by continuity. On the minimum side the ratio of the $q$-expression to the largest singular value lies between one and $\operatorname{rank}(T)^{1/q}$ uniformly. This proves (1).

For Kronecker products, tensoring the maximizers gives supermultiplicativity and tensoring the minimizing probability vectors gives submultiplicativity. For direct sums, block diagonal maximizers give the lower bound on $K_p^p$. For the other bound take $p<1$, let $a,b$ be the two positive values of $K_p$, and scale both probability vectors of the first block by $\lambda=a^p/(a^p+b^p)$, those of the second block by $1-\lambda$. The value on the minimum side in (1) is then bounded by
$$
 \left[(a/\lambda)^q+(b/(1-\lambda))^q\right]^{1/q}
 =(a^p+b^p)^{1/p}.
$$
Zero blocks have no effect and $p=1$ follows by continuity. $\square$

## 2. Monotonicity for subset questions

Suppose the matrix $T$ is simulated by a matrix $Q$ in all box experiments. We will use only the two separate sites. For each subset of row labels and each subset of column labels of $T$ there are assigned subsets of the respective labels of $Q$, depending separately on the two questions, such that
$$
 a^{\mathsf t} T b=a'^{\mathsf t} Q b'
 \tag{3}
$$
for all zero-one input columns $a,b$ and their assigned zero-one columns $a',b'$. Indeed ask all pairs in a single complete experiment. The assignments need not be linear. This property persists under products by the simulation argument in [Archimedean heights, Section 1](ArchimedeanHeights.md).

**Claim.** $K_p(T)\le K_p(Q)$.

Take any column contractions $A,B$ for $T$. Let $g$ be a standard complex Gaussian vector in the output space of $A$, normalized by $\mathbb E gg^*=I$. Make a random zero-one question $a$ so that
$$
 \mathbb E[g a^{\mathsf t}]=c A
$$
for the absolute constant $c=\mathbb E(\operatorname{Re}g_1)_+>0$. For a nonzero column $u$ of $A$, the corresponding bit is one if $\operatorname{Re}(u^*g)>0$ and an independent coin with probability $\|u\|_2$ succeeds. Unitary invariance gives the indicated expectation. Set the bit to zero for a zero column. Independently make a question $b$ using a Gaussian $h$ for $B$.

By (3) and independence,
$$
 c^2 ATB^*
 =\mathbb E\big[g(a^{\mathsf t}Tb)h^*\big]
 = A'Q B'^*,\qquad
 A'=\mathbb E[g(a')^{\mathsf t}],\quad B'=\mathbb E[h(b')^{\mathsf t}].
$$
These two matrices are column contractions, since for any zero-one variable $Z$ and unit vector $v$ one has $|\mathbb E[v^*g Z]|\le1$ by Cauchy–Schwarz. We conclude $c^2 K_p(T)\le K_p(Q)$. Apply this to all powers and use multiplicativity to remove $c^2$. $\square$

## 3. Consequences for experiments and exact matrix extraction

Fix a partition of $d\ge2$ sites into two nonempty groups. View a tensor $T$ as a matrix $T_{\rm flat}$ with these grouped labels. Then
$$
 f(T)=K_p(T_{\rm flat})^p
$$
is a normalized point for the archimedean comparison. Indeed products respect the flattening up to permutations. Direct sums respect it up to zero padding, since labels not coming from one common summand have zero entries. Scalars have the required value and the argument of Section 2 uses just this grouping. Hence for any subring of $\mathbb C$, any height and comparison absolute value $|\,\cdot\,|^\alpha$ with $0<\alpha\le1$, the function
$$
 F(T)=K_p(T_{\rm flat})^\alpha
$$
obeys the weighted comparisons of [Archimedean heights](ArchimedeanHeights.md), with $F(\Delta_m)=m^{\alpha/p}$.

For instance if a square matrix $H$ of size $l$ satisfies $HH^*=lI$, we get
$$
 K_p(H)=l^{1/2+1/p}
$$
by using identity column contractions and uniform probabilities in (1). For the order-two sign matrix with opposite second-row signs and constant first row, at $p=1$ this gives $2\sqrt2$, whereas the entrywise absolute sum gives $4$. Both are normalized at this same $p$, showing nonuniqueness even for two sites over the integers.

For a nonzero matrix $T$ define
$$
 R_p(T)=\sup\{d^{1/p}t:ATB^*=t I_d,\quad
              A,B\text{ column contractions},\quad t>0\}.
$$
With $l=\operatorname{rank}T$ and $H_l=\sum_{i=1}^l 1/i$, we have
$$
 R_p(T)\le K_p(T)\le H_l^{1/p}R_p(T).
$$
The first inequality follows from (1). For the second take maximizing contractions and descending output singular values $s_j$. For each positive $s_j$, compress onto the first $j$ left and right singular vectors, then attenuate the larger singular values to $s_j$. These further operations are Hilbert operator contractions, so preserve the column constraints. Hence $s_j^p\le R_p(T)^p/j$. Summation gives the result. In particular
$$
 K_p(T)=\lim_{k\to\infty}R_p(T^{\otimes k})^{1/k},
 \qquad
 R_p(T^{\otimes k})\ge (1+k\log l)^{-1/p}K_p(T)^k .
$$
Thus the formulas describe an exact diagonal extraction with polynomial loss at each power. The extraction statement concerns complex matrices and Hilbert column bounds. The box comparison is supplied separately by Sections 1–2. These proofs are informal.
