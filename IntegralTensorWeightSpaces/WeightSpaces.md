# Integral operators separating the weight spaces of a tensor power

Let $P$ be a nontrivial rational idempotent on a lattice $\Lambda$ with denominator $d\ge2$. In the rational vector space of $\Lambda^{\otimes n}$ split each position into the image and kernel of $P$. Group summands according to the number $j$ of image positions, giving weight spaces $W_0,\ldots,W_n$. Write $E_j$ for the projection onto $W_j$ along all the others.

The individual projections can have very large denominators. We determine the integral operators scalar on these spaces, and compare the widths of their spectra with the cost of separating the weights by projections.

**Theorem.** For $n\ge1$ and rational $f$ on $\{0,\ldots,n\}$ the operator $T_f=\sum_j f(j) E_j$ preserves the lattice exactly when
$$
 \Delta^r f(0)\in d^r\mathbb Z\qquad(0\le r\le n),
 \qquad \Delta f(j)=f(j+1)-f(j).
$$
In particular the integral functions form the free additive group on $d^r\binom{j}{r}$ for $0\le r\le n$.

Write $\operatorname{wd}(f)=\max f-\min f$. A family separates the weights if every two different indices have different values for at least one member.

* For $d\ge3$ and $n\ge40$, every nonconstant integral operator of this type has spectral width at least $dn$. The single operator $f(j)=dj$ attains this and separates all weights.
* For $d=2$ and $n\ge82$, the least possible maximum width of a separating family is $4\lfloor n/2\rfloor$.
* For $d\ge3$ every projection onto a nonempty proper union of weight spaces has denominator at least $2(d/2)^{(n+1)/2}$. At $d=2$ the parity projections have denominator two. Every projection of this kind other than the two parity choices has denominator at least $2^{1+n/4}$.

Thus even using an arbitrary number of projections can require exponentially large denominators. A bounded number of integral operators of linear spectral width suffices.

## 1. The integral algebra

Let $P_i$ apply $P$ at position $i$ and act identically elsewhere. Then
$$
 T_f=\sum_{S\subseteq\{1,\ldots,n\}}\Delta^{|S|} f(0)\prod_{i\in S}P_i .
$$
Indeed on a pure summand with $j$ image positions this is the Newton expansion $\sum_r\binom jr\Delta^r f(0)=f(j)$, by the binomial theorem applied to the shift $1+\Delta$.

The matrices $I,dP$ are part of an integral basis of $\operatorname{End}(\Lambda)$. To see this, they are independent modulo every prime. At a prime dividing $d$, the matrix $dP$ is nonzero modulo the prime by minimality of the denominator and has square zero there. At a prime away from $d$, $P$ reduces to a nontrivial idempotent. In fact over the local integers its image and kernel split the free lattice with their original positive ranks. The basis assertion follows from the elementary divisor theorem. Tensor the resulting basis $n$ times. In this basis of the endomorphism lattice of the tensor power the displayed coefficients become $\Delta^{|S|}f(0)/d^{|S|}$ on distinct basis elements. This proves the criterion.

For an integer-valued $f$ one obtains the exact denominator
$$
 \operatorname{den}(T_f)
 =\operatorname{lcm}_{0\le r\le n}
 \frac{d^r}{\gcd(d^r,\Delta^r f(0))}.
$$
In particular the two extreme projections each have denominator $d^n$. The integral condition implies $\Delta^r f(j)\in d^r\mathbb Z$ at every available translate, by applying $(1+\Delta)^j$.

## 2. Lower bounds from a long step

If a nonconstant integral $T_f$ has interpolation polynomial of degree $m$, then $\Delta^m f(0)$ is a nonzero multiple of $d^m$. Taking differences at step $h=\lfloor n/m\rfloor$ multiplies this top difference by $h^m$, as seen from the leading term. The positive and negative coefficients of an $m$th difference each have absolute sum $2^{m-1}$. Consequently
$$
 \operatorname{wd}(f)\ge 2(dh/2)^m . \tag{1}
$$

For $d\ge3$ and $n\ge40$ this is at least $dn$. For $m=1$ the formula gives it directly. For $2\le m\le n/4$ we have $h\ge4$ and $(dh/2)^{m-1}\ge 6^{m-1}\ge2m$. Hence $h(dh/2)^{m-1}\ge n$, using $n<(h+1)m$. For $m>n/4$ one has $m\ge11$ and $(3/2)^{m-1}\ge4m$, starting at $m=11$ and increasing faster than $4m$.

Now take $d=2$. The even and odd subsequences of every integral $f$ satisfy the criterion with $d$ replaced by four. Indeed a step of length two uses
$$
 ((1+\Delta)^2-1)^r=(2\Delta+\Delta^2)^r,
$$
whose term in $\Delta^{r+s}$ has a factor $2^{r-s}$. At every available starting point each such term gives a multiple of $4^r$. The proof just given for sequences with divisibility by powers of four applies on both parity subsequences when $n\ge82$. Some member of any separating family must be nonconstant on the even subsequence, proving the lower bound $4\lfloor n/2\rfloor$.

For attainment take
$$
 f_1(j)=1-(-1)^j,\qquad f_2(j)=2j-f_1(j)=4\lfloor j/2\rfloor .
$$
Both satisfy the integral criterion and together separate the indices.

## 3. What projections alone require

For a nonconstant zero-one function $b$ let $m$ be the degree of its interpolation polynomial. The polynomial $b(b-1)$ is nonzero and has $n+1$ roots, so $2m\ge n+1$. If $c$ is the denominator of $T_b$, apply (1) to $cb$ with step at least one. This proves the exponential estimate for $d\ge3$.

For $d=2$, the two parity indicators have denominator exactly two by the formula of Section 1. Any nonconstant indicator other than these is nonconstant on at least one parity subsequence. On this subsequence $cb$ satisfies the criterion for four. Its number of entries is at least $n/2$. The preceding degree argument and (1) therefore give $c\ge 2\cdot 2^{n/4}$. $\square$

## 4. Congruence isometries

Suppose two positive definite real inner products on the tensor lattice both make the weight spaces pairwise perpendicular. The metrics need not be tensor products. Let $g$ be an integral isometry from the first to the second congruent to the identity modulo $L$.

**Corollary.** The isometry preserves every weight space provided $L\ge\max(3,dn)$. For $d=2$ and $n\ge2$ it suffices that $L\ge 4\lfloor n/2\rfloor$. No tensor-product structure is required of $g$.

Here is the spectral argument, in the setting of [sharp congruence levels](../SharpProjectorLevels/SharpProjectors.md). For any common self-adjoint integral operator $A$ of spectral width at most $L$, the integral matrix $T=(g^{-1}Ag-A)/L$ is self-adjoint for the first metric with all eigenvalues in $[-1,1]$. If it is nonzero, the product of its nonzero eigenvalues is a nonzero integer up to sign, by the characteristic polynomial. Thus all nonzero eigenvalues are $\pm1$, the width is $L$, and the zero trace gives a primitive integral vector $v$ with $Tv=v$.

Equality of the spectral bounds makes $v$ a bottom eigenvector of $A$. For $S=gTg^{-1}=(A-gAg^{-1})/L$, every $+1$ eigenvector is a top eigenvector of $A$. Hence $v$ is orthogonal to that eigenspace in the second metric, for which $A$ and $S$ are self-adjoint. This gives $S^2v=-Sv$. As $S\equiv T$ modulo $L$, one obtains $2v\equiv0$, impossible for $L\ge3$. Thus $g$ commutes with $A$. Apply this to the separating operators above, which are common self-adjoint operators since the weight spaces are perpendicular. This proves the corollary.

## 5. Sharpness from the integral algebra alone

A second lattice can have exactly the same integral algebra of scalar operators, including every projection denominator, without being a tensor power. This distinction allows a sharp statement about what the algebra alone guarantees.

Assume $dn\ge3$ and every prime dividing $n$ divides $d$. There is a single lattice of rank $n+3$ with $n+1$ rational weight spaces and exactly the integral scalar operators of Section 1 on which **each** positive level $L<dn$ permits an isometry moving a weight space, for suitable positive integral metrics respecting the splitting. Thus the level $dn$ is sharp among lattices with this prescribed algebra. We make no lower-bound assertion here for the original unaugmented tensor lattice.

Let $\mathcal O$ be the integral functions of Section 1. They are an order in $\mathbb Q^{n+1}$, since composition of the integral operators is pointwise multiplication and the displayed additive basis has full rank. On the regular lattice $\mathcal O$ the integral diagonal multipliers are exactly $\mathcal O$, by applying a multiplier to one. Moreover
$$
 f(n)-f(0)\in dn\mathbb Z\qquad(f\in\mathcal O).
$$
To check it on the basis, use
$$
 \frac{d^r\binom nr}{dn}=\frac{d^{r-1}}r\binom{n-1}{r-1}\qquad(1\le r\le n).
$$
At primes dividing $d$ the right side is integral because $\nu_p(r)\le r-1$, and away from $d$ the left denominator has no such prime by hypothesis.

Put $D=dn$. Add a rank-two lattice with weight $0$ on the line of $e_1$ and weight $n$ on the line of $e_1-De_2$. The projector onto the former along the latter has denominator $D$. A diagonal multiplier acts there by $f(n)I+(f(0)-f(n))P_0$, which is integral for every $f\in\mathcal O$. Thus the integral algebra is unchanged.

Use the ordinary coordinate metric and identity map on the regular summand. On the added pair use
$$
 g=\begin{pmatrix}1&0\\ L&1\end{pmatrix},\qquad
 Q'=\begin{pmatrix}D(D-L)&D-L\\D-L&2\end{pmatrix},
 \qquad Q=g^{\mathsf T}Q'g .
$$
The determinant of $Q'$ is $(D-L)(D+L)>0$. The two specified lines are perpendicular in $Q'$ and their images under $g$ are perpendicular in $Q'$ as well. This proves the claimed failure at all lower levels.

## Context

The denominator problem for orthogonal splittings is motivated by the anonymous project *gln*, [rational orthogonal projections](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/LinearAlgebra/Denominator/Projector.lean). Its [integral projection lemma](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/ForMathlib/LinearAlgebra/Integral/Projection.lean) permits choosing a complement. Here both parts of each splitting are prescribed. The proofs are informal.
