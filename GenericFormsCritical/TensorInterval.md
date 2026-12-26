# Order-sharp intervals for generic Koszul exactness in every fixed degree

**Theorem.** For each integer $d\ge2$ there exists $c_d>0$ such that, in $n\ge1$ variables over a characteristic-zero field, a general list of $r\ge1$ forms of prescribed degrees $d_i\ge d$ satisfies
$$
 H_p(K(f_i:i\in J))_t=0
 \quad\left(J\subseteq\{1,\ldots,r\},\ p>0,\ 0\le t\le c_d L\right),
 \qquad
 L=\left(\frac{n^d}{\max(n,r)}\right)^{1/(d-1)}.
$$
The internal degree $t$ includes the Koszul shifts. For equal degrees $d$, the same result holds for general multilinear forms on $d$ disjoint blocks of $\lfloor n/d\rfloor$ variables each when $n\ge d$. For $r>n$ the order $\max(1,L)$ of the guaranteed interval, including the automatic low degrees, is sharp up to factors depending only on $d$.

By Euler characteristic, the Hilbert function of the quotient by any sublist agrees through the stated degree with the coefficients of
$$
 \frac{\prod_{i\in J}(1-z^{d_i})}{(1-z)^n}.
$$
This agrees with Fröberg truncation since a standard graded quotient has nonnegative Hilbert function and stays zero after any zero. In particular the interval grows without bound whenever $d$ is fixed and $r=o(n^d)$. The theorem does not give the whole series in general.

We use independent complex Gaussian coefficients on a product of variable blocks. The Koszul Laplacian involves an alternating sum of Gram matrices. By examining the order in which a Gaussian pairing visits new columns, we compare the centered moments of each Gram matrix with those for a scalar matrix having fewer columns.

## 1. Centered rectangular moments

All spaces in the estimates are finite dimensional complex Hilbert spaces. The norm is the operator norm. A standard complex Gaussian has independent real and imaginary parts of variance $1/2$ and mean zero.

Let $A_u:H\to H'$ be a finite family of maps satisfying
$$
 \sum_u A_u^*A_u=P I_H,\qquad
 \sum_u A_u A_u^*=Q I_{H'},\qquad 0<Q\le P.
$$
Write $b=\dim H$ and $D=rb$. For independent standard complex Gaussians $g_{aiu}$ define $M:H^r\to(H')^R$ by blocks
$$
 M_{ai}=\sum_u g_{aiu} A_u \qquad(1\le a\le R,\ 1\le i\le r).
$$
Put $q=\lceil rQ/P\rceil$ and let $X$ be an $R\times q$ scalar matrix of independent standard complex Gaussians. We claim for every even integer $s\ge2$ that
$$
 \mathbb E\operatorname{tr}\left(\frac{M^*M}{RP}-I\right)^s
 \le \frac Dq\,\mathbb E\operatorname{tr}
 \left(\frac{X^*X}R-I\right)^s. \tag{1}
$$
Here and below the power is taken inside the trace.

First expand $\mathbb E\operatorname{tr}((M^*M)^s)$ by complex Gaussian pairings. Every $M$ is paired with one $M^*$, identifying their row, column and local labels. This rule follows from independence and $\mathbb E[g^a\overline g^b]=\mathbf 1_{a=b}a!$ for a standard complex Gaussian, by polar integration. Centering each factor $M^*M$ removes precisely the pairings in which some pair is internal to one factor. Indeed, replacing a factor by $\mathbb E[M^*M]=RP I$ is exactly its internal contraction. Inclusion-exclusion over such replacements gives the assertion. The scalar expansion has the same rule with mean $R I$.

For one surviving pairing let $a_0$ and $i_0$ be the numbers of free row and column indices after the identifications in the cyclic trace. Their summation contributes $R^{a_0}r^{i_0}$, with no requirement that free indices take distinct values. Read the product from right to left, starting in a column. Let $j$ be the number of pairs first encountered at an $M^*$ step. Each column index other than the starting one, when first reached, must be reached at an $M^*$ step that opens a pair. A closing $M^*$ has its column already specified by the earlier $M$ step. Therefore $i_0\le j+1$.

The sum of the local operator products has norm at most $P^{s-j}Q^j$. In fact, when opening a pair at an $M$ step, append an auxiliary label by
$$
 w\longmapsto\sum_u A_u w\otimes e_u.
$$
This map has norm $\sqrt P$. At the closing step remove the label by its adjoint. An opening $M^*$ instead uses $A_u^*$, with norm $\sqrt Q$ for the corresponding column map, followed at closing by its adjoint. Act as identity on other pending factors and permute auxiliary factors as needed. This implements precisely the sum over local labels even for crossing pairs.

The absolute contribution before normalization is therefore at most
$$
 b R^{a_0}r^{i_0}P^s (Q/P)^j
 \le D P^s R^{a_0}q^{i_0-1}.
$$
The corresponding scalar pairing contributes $R^{a_0}q^{i_0}$ before normalization, a nonnegative number. Summing over the same surviving pairings proves (1).

## 2. Concentration at small column ratio

For each $0<\varepsilon<1$ there exist constants $\gamma,\kappa>0$ depending only on $\varepsilon$ such that for all sufficiently large $R$,
$$
 \log D\le\gamma R,\quad q\le\gamma R
 \quad\Longrightarrow\quad
 \Pr\left\{\left\|\frac{M^*M}{RP}-I\right\|>\varepsilon\right\}
 \le e^{-\kappa R}. \tag{2}
$$
For a fixed unit vector $v\in\mathbb C^q$, put $Z=\|Xv\|^2/R-1$. The numerator $\|Xv\|^2$ is a sum of $R$ independent mean-one exponentials. The exponential Markov bound gives
$$
 \Pr(|Z|>x)\le 2\exp(-R\min(x^2,x)/4) \qquad (x>0).
$$
Indeed $\log\mathbb E e^{tRZ}=R(-t-\log(1-t))\le Rt^2$ for $|t|\le1/2$, and we may take $t=\pm\min(x,1)/2$.
A $1/4$-net in the unit sphere of $\mathbb C^q$ has size at most $9^{2q}$ by packing disjoint balls of radius $1/8$ about a maximal separated set. The norm of a Hermitian matrix is at most twice the maximum absolute quadratic form on this net, by approximating a maximizing vector. Thus with $a=2q\log9+\log2$ the norm $\|X^*X/R-I\|$ is stochastically dominated by
$$
 4\sqrt{(a+E)/R}+8(a+E)/R
$$
for a mean-one exponential $E$. Indeed at $E=x\ge0$ the probability of exceeding this threshold is at most $e^{-x}$ by the union bound. Since $\mathbb E E^p=p!$ and the $2p$-th power of a Hermitian norm is bounded by the trace of the $2p$-th power, (1) and the triangle inequality give, for an absolute $K$,
$$
 \left(\mathbb E\left\|\frac{M^*M}{RP}-I\right\|^{2p}\right)^{1/(2p)}
 \le K D^{1/(2p)}
 \left(\sqrt{\frac{q+p}{R}}+\frac{q+p}{R}\right).
$$
Choose $p=\lfloor\gamma R\rfloor$. By taking $\gamma>0$ sufficiently small in terms of $\varepsilon$, the right side is below $\varepsilon/2$ for large $R$ under the hypotheses of (2). Markov's inequality proves (2).

## 3. The multilinear model

Fix $d\ge2$ and $m\le r$. Let $T\ge d$ be an integer satisfying
$$
 rT^{d-1}\le \delta m^d \tag{3}
$$
for $\delta>0$ sufficiently small in terms of $d$. We work with sufficiently large $m$ depending only on $d$. Take $m$ variables in each of $d$ blocks. Put
$$
 f_i=m^{-d/2}\sum_{\nu\in\{1,\ldots,m\}^d}g_{i,\nu}\prod_{j=1}^d x_{j,\nu_j}
$$
with independent standard complex Gaussian coefficients. Use the polynomial inner product in which monomials are orthogonal with squared norms $\alpha!$ for exponent vectors $\alpha$. Multiplication by a variable has adjoint the corresponding differentiation.

Fix a proper subset $S$ of the blocks, $k=|S|$, and a multidegree $(t_j)$ of total degree at most $T$. Use the tensor product $H$ of the degree-$t_j$ polynomial spaces for $j\in S$, and $H'$ with all those degrees increased by one. For a label $u$ choosing one variable in each block of $S$, take $A_u$ to be multiplication by the product of these variables. The two constants above are
$$
 P=\prod_{j\in S}(m+t_j),\qquad Q=\prod_{j\in S}(t_j+1).
$$
Indeed the sum of differentiation followed by multiplication in a block is its degree operator, and the reverse order adds $m$. Empty products and empty tensor products use the scalar convention.

Use the labels outside $S$ as the row index of $M$ with $R=m^{d-k}$, so $M_{ai}=\sum_u g_{i,(u,a)}A_u$ where $(u,a)$ denotes the combined label. Define
$$
 Y_S=m^{-d}M^*M=\frac{P}{m^k}\frac{M^*M}{RP},
$$
tensored with identities on the polynomial factors outside $S$. We can arrange simultaneously for all these subsets and multidegrees that
$$
 \left\|Y_S-\frac{P}{m^k}I\right\|\le 2^{-d-1}. \tag{4}
$$

Here are the uniform estimates. Put $\tau=\delta^{1/(d-1)}\le1$. We have $T\le\tau m$, $r\le m^d$, and
$$
 P/m^k\le 2^d,\qquad
 q/R\le\frac{r(2T)^k}{m^d}+1/R\le 2^{d-1}\delta+1/m.
$$
Each factor of $H$ has dimension $\binom{m+t_j-1}{t_j}$. Using $\binom{m+t}{t}\le(e(m+t)/t)^t$ for $t>0$ and monotonicity of the logarithm of this bound gives
$$
 \log D\le d\log m+d\tau m\log(e(1+\tau)/\tau).
$$
Apply (2) with $\varepsilon=2^{-2d-1}$. As $R\ge m$, we can ensure both hypotheses by choosing $\delta$ small and then $m$ large. A union bound over at most $2^d(T+1)^d$ choices gives (4) with positive probability.

## 4. The Koszul Laplacian

Let $F_i$ denote multiplication by $f_i$. On each polynomial multidegree from Section 3 the following block operator identity holds.
$$
 ([F_i^*,F_j])_{ij}
 =\sum_{S\subsetneq\{1,\ldots,d\}}(-1)^{d-|S|+1}Y_S. \tag{5}
$$
Indeed for one coefficient pair in $F_i^*F_j$ write $B_a$ for differentiation after multiplication in block $a$ and $\Delta_a$ for the Kronecker delta of the two variable labels there times identity. In $F_jF_i^*$ the product is $\prod_a(B_a-\Delta_a)$ by the product rule. Subtraction from $\prod_a B_a$ leaves the indicated signs. Each contracted label outside $S$ is summed with equality of the two indices, precisely the row summation in the Gram matrix defining $Y_S$.

Replacing every $Y_S$ on the right by its scalar mean gives the identity times
$$
 \prod_{j=1}^d(1+t_j/m)-\prod_{j=1}^d(t_j/m)\ge1.
$$
Thus (4) gives a lower bound of $\tfrac12 I$ for (5), also on every principal submatrix.

For any sublist give the exterior powers orthonormal increasing basis wedges, and let $\iota_i$ be contraction and $\epsilon_i$ its adjoint exterior multiplication. The Koszul differential is $\partial=\sum_i F_i\iota_i$. Anticommutation gives
$$
 \partial\partial^*+\partial^*\partial
 =\sum_i F_iF_i^*+\sum_{i,j}[F_i^*,F_j]\epsilon_i\iota_j.
$$
For a vector $\psi$ in positive exterior degree $p$ and total degree $t\le T$, apply the commutator estimate to the list $(\iota_i\psi)_i$ in each exterior coordinate of degree $p-1$ and each polynomial multidegree. The latter has total degree $t-dp$ whenever the space is nonzero. The second term has quadratic form at least
$$
 \tfrac12\sum_i\|\iota_i\psi\|^2=\tfrac p2\|\psi\|^2.
$$
The first term is positive semidefinite. A cycle orthogonal to boundaries lies in the kernels of both the differential and its adjoint, hence is zero. This proves the exactness assertion for a complex witness.

Now let $m=\lfloor n/d\rfloor$ for $n\ge d$, and replace $r$ in the construction by $\max(r,m)$, discarding extra forms afterwards. Unused variables preserve exactness through $T$ by splitting into monomials in those variables. Since $m\ge n/(2d)$, condition (3) holds for $T\le a_d L$ on choosing $a_d>0$ sufficiently small. For $T<d$ the conclusion is automatic. Decrease $a_d$ further to handle the finitely many small dimensions, including $n<d$ for unrestricted forms, by making $a_dn<d$ there.

At each positive term exactness is the open condition that the two adjacent ranks sum to its dimension. The finitely many conditions have integral polynomial entries in either the multilinear parameters or the unrestricted coefficients. The complex witness gives a nonzero product of minors over $\mathbb Q$, so each parameter space has a nonempty open set of such tuples over any characteristic-zero field. This proves the equal-degree result.

## 5. Raising individual degrees

Write $E(n,D,T)$ for the stated simultaneous exactness for general forms of degree list $D$ through degree $T$. If $n\ge2$, $D$ contains an entry $a$, and $D'$ omits this entry, then
$$
 E(n,D,T),\quad E(n-1,D',T-a)
 \quad\Longrightarrow\quad E(n,D^+,T),
$$
where $D^+$ raises the entry by one. Indeed one can arrange both hypotheses on one tuple, restricting the other forms modulo $x_n$ for the second. Restriction is surjective on parameter spaces, so the corresponding nonempty opens intersect. For each ideal $I$ generated by a sublist of the other forms, the Hilbert series of $S/(I,x_n)$ agrees with $(1-z)H_{S/I}$ through $T-a$ by the two Euler characteristics. The exact sequence of multiplication by $x_n$ therefore gives injectivity modulo $I$ in target degrees through $T-a$. The form of degree $a$ acts injectively modulo $I$ in target degrees through $T$, since every relation there is a Koszul boundary. Applying $x_n$ first shows the product acts injectively through target degree $T$. The Koszul complex adjoining the product is the mapping cone of this multiplication on the complex of the other sublist, shifted by its degree. Its homology exact sequence yields the desired vanishing. This witness suffices by openness.

Take $c_d\le\min(1/2,a_d/4)$ and $T=\lfloor c_d L\rfloor$. For $0\le j\le\lfloor T/d\rfloor$, set $v=n-j$ and $U=T-dj$. Then $v\ge n/2$ and
$$
 \left(\frac{v^d}{\max(v,r)}\right)^{1/(d-1)}\ge L/4.
$$
By descending induction on $j$ prove $E(v,D,U)$ for all lists of length at most $r$ with entries at least $d$. At the largest $j$ this is automatic since $U<d$. Otherwise $v\ge2$. Start with all entries $d$ by the equal-degree result, and raise one unit at a time by the implication just proved. Its smaller-dimensional hypothesis follows from the next induction step since $U-a\le U-d$. This proves the vanishing theorem at $j=0$. $\square$

## 6. Why the order is sharp

Suppose $r>n$ and all degrees equal $d$, and write $u$ for the last degree of simultaneous exactness starting at zero for general forms. The first $n$ forms are a complete intersection with quotient Hilbert series $(1+z+\cdots+z^{d-1})^n$. Its top nonzero piece is killed by the next form. The mapping cone therefore gives positive first Koszul homology for the first $n+1$ forms in degree $n(d-1)+d$. Thus $u<n(d-1)+d$, sufficient when $r<2n$.

Suppose $r\ge2n$ and $u\ge 2d$. Write $F=(1-z^d)^r/(1-z)^n$ and $c_j=[z^j]F$. These are quotient dimensions through $u$. In particular
$$
 j c_j\le(n+j-1)c_{j-1}\qquad(1\le j\le u).
$$
Indeed the standard monomials for an initial ideal are closed under divisors. Give an edge from a monomial to its product by variable $i$ weight one plus its exponent at $i$. Every standard monomial of degree $j$ has incoming weight $j$, and each standard monomial of degree $j-1$ has available outgoing weight $n+j-1$.

Put $z_0=u/(4(n+u))$ and $P_s=\sum_{j=0}^s c_j z_0^j$. In the last $d$ steps the weighted coefficients decrease by a factor at least two whenever the preceding coefficient is positive, and remain zero after a zero. Thus $P_u\le2P_{u-d}$. Logarithmic differentiation of $F$ gives
$$
 j c_j+(dr-n-j+d)c_{j-d}
 =n\sum_{a=1}^{d-1} c_{j-a},
$$
using zero for negative indices. For $j\le u$ the parenthesized factor is at least $dr/2$ by the complete intersection bound. Multiply by $z_0^j$ and sum through $u$. Nonnegativity yields
$$
 (dr/2) z_0^d P_{u-d}\le n\frac{z_0}{1-z_0} P_u.
$$
Since $P_{u-d}\ge1$, $z_0<1/4$ and $u=O_d(n)$, this gives $u=O_d((n^d/r)^{1/(d-1)})$, proving the claimed order.

## Related ranges

[Boij, Dannetun and Lundqvist](https://arxiv.org/abs/2605.03872v2) treat the interval through $2d-1$ for fixed common degree and sufficiently many variables. [Vojdanovski](https://hexagonmath.org/2610.00195v1) reports the interval through $2d$ for all generator counts in that regime. [Ganz](https://hexagonmath.org/2612.06320v1) considers large degree with the number of variables fixed. The constants here depend on $d$ and control arbitrary generator counts in the growing-dimension regime.
