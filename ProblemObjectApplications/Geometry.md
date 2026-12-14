# No finite test for the apolar lengths of powers

## The question and its answer

Let $K$ be algebraically closed of characteristic zero. For a polynomial $f$ in $n$ variables let
$A(f)=K[\partial_1,\ldots,\partial_n]/\operatorname{Ann}(f)$ be its apolar algebra under ordinary differentiation, and set $a_e(f)=\dim_K A(f^e)$.

Flavi, Jelisiejew and Michałek ask which sequences $(a_e(f))_{e\ge1}$ occur. Immediately after Question 1.17 they explicitly ask the further open question whether the initial dimensions determine the entire sequence [1]. **The answer to this further question is negative even at a single sequence of squarefree binary quartics.** In fact no finite set of indices suffices there, even if one knows the complete graded Hilbert functions at those indices.

**Theorem 1.** Put $f_s=x^2y^2+s(x^4+y^4)$. The rational squarefree form $f_2$ satisfies $a_e(f_2)=(2e+1)^2$ for all $e\ge1$. For every prime power $q=p^a$ with $p\ge7$ and $a\ge1$, put $d=(q+1)/2$. At least $2d$ distinct algebraic parameters $s$ give squarefree forms satisfying
$$
 a_e(f_s)=(2e+1)^2\quad(1\le e<d),
 \qquad a_d(f_s)=(2d+1)^2-1.
$$
Only the middle graded piece differs from that of $f_2^d$ at $d$. For these parameters the full value also holds at every $e=p^b$, $b\ge1$.

In particular $f_s$ and $f_2$ both have apolar length nine. Even a rule allowed to choose indices adaptively using previous answers cannot always finish after finitely many queries. Its run on $f_2$ would inspect finitely many indices and therefore be identical on a form with first discrepancy beyond all of them.

This answers the finite determination question without classifying all sequences in Question 1.17. The special sequence $\binom{a_1+e-1}{e}$ studied in [1, Corollary 4.15] is different. Here the bound $(2e+1)^2$ comes from binary homogeneity. Among homogeneous binary forms the degree four example has the smallest possible degree. In positive degrees at most three there are only finitely many orbits, since projective changes of variables can match any two ordered triples of distinct roots, and scalars can be absorbed over $K$ in positive degree. Nonzero constants all give the same sequence. A finite collection of sequences is distinguished by some finite prefix.

We construct arbitrarily delayed first discrepancies in every even degree at least four. We give a lower bound on how long a discrepancy can remain isolated and give a converse for all binary quartics in Theorem 4.

## 1. Binary ranks and lengths

Fix $n\ge1$ and write $S=K[\partial_x,\partial_y]$. For a nonzero homogeneous binary form $F$ of degree $2n$ the pairing
$$
 S_j\times S_{2n-j}\longrightarrow K,\qquad (u,v)\longmapsto uvF
$$
has rank $\dim A(F)_j$ by nondegeneracy of top-degree differentiation. Let $c$ be its corank at $j=n$. Then
$$
 \dim A(F)_j=\min(j+1,2n-j+1,n+1-c)\quad(0\le j\le 2n),
 \qquad \dim A(F)=(n+1)^2-c^2. \tag{1}
$$

Indeed let $r$ be the least degree of a nonzero homogeneous annihilator $H$. Dimension gives $r\le n+1$. Every annihilator $G$ of degree $j\le n$ is divisible by $H$. Otherwise their gcd $g$ has degree $h<r$. The coprime operators $H/g,G/g$ of degrees $u=r-h,v=j-h$ generate every degree $k\ge u+v-1$. This follows by counting dimensions of their multiple spaces, whose intersection consists of multiples of the product. Taking $k=2n-h$ shows every operator of degree $2n-h$ kills $gF$, whence $gF=0$, contradicting minimality. Thus the Hilbert function through the middle is $\min(j+1,r)$, giving $r=n+1-c$. Symmetry and summation give (1).

Both the ordinary and the symmetric border rank of the symmetric tensor associated with $F$ equal $r$. For the lower bound use the middle flattening, whose rank is the pairing rank since the tensor is symmetric and the characteristic is zero. For the upper bound the map on degree $2n$ forms given by any nonzero operator of degree $r$ is surjective by duality with multiplication, so its kernel has dimension $r$. For an operator with $r$ distinct projective roots, the powers of the corresponding $r$ linear forms lie in the kernel and are independent by Vandermonde. Vary $H$ along a line to such an operator. On an open neighborhood of the initial point a fixed full minor stays invertible, so solving for the pivot coordinates with the others fixed lifts $F$ to a regular family of kernel vectors. The general member is a sum of at most $r$ powers, giving the upper bound in Zariski closure. Thus the examples also distinguish the sequences of border ranks of ordinary polynomial powers.

## 2. A pencil with repeated blocks

Fix $L\ge2$, use
$$
 F_s=x^Ly^L+s(x^{2L}+y^{2L}),\qquad n=Le,
$$
and consider the middle pairing of $F_s^e$. Index the rows by the exponent $i$ of $\partial_y$ and the columns in reverse order by $j$, so the total exponent of $\partial_y$ is $n+i-j$. Divide all entries by $(n!)^2$. Entries vanish unless $L\mid i-j$. Using $[w^k]$ for Laurent coefficient extraction, the entry at distance $Lk=|i-j|$ is
$$
 b_k(s)=\frac{\binom{n+Lk}{Lk}}{\binom n{Lk}}
 \bigl[w^k\bigr]\bigl(1+s(w+w^{-1})\bigr)^e,\quad 0\le k\le e. \tag{2}
$$
Indeed the factorial ratio is $(n+Lk)!(n-Lk)!/(n!)^2$ and the Laurent coefficients are symmetric. Grouping indices by residue modulo $L$ gives one block of size $e+1$ and $L-1$ identical blocks of size $e$, with entries $b_{|i-j|}$. Denote the determinant of a size $m$ block by $D_{e,m}(s)$. It has constant term one.

**A fixed comparison form.** If $L$ is a power of a prime $\ell$ then $F_\ell$ has invertible middle pairing in every power. To see this, write $v_\ell$ for the prime valuation. By the factorial formula $v_\ell(N!)=\sum_{i\ge1}\lfloor N/\ell^i\rfloor$,
$$
 v_\ell\binom{Le}{Lk}=v_\ell\binom ek.
$$
A contribution of degree $j\ge k\ge1$ in $s$ to the Laurent coefficient in (2) has integer coefficient divisible by $\binom ej$. The identity
$\binom ej\binom jk=\binom ek\binom{e-k}{j-k}$
bounds its valuation loss after division by $\binom ek$ by $v_\ell\binom jk\le\lfloor\log_\ell j\rfloor$. The last inequality follows by subtracting the factorial sums, each summand contributing at most one. Substituting $s=\ell$ gains $j$ factors of $\ell$, so all off-diagonal entries vanish modulo $\ell$. The diagonal reduces to one. This proves the comparison assertion of Theorem 1 with $\ell=2$.

For general $L$ the form $F_0$ always gives the identity matrix. To compare two squarefree forms at any fixed prefix one can instead use two distinct first discrepancy indices in the next theorem.

## 3. First discrepancies in every even degree

**Theorem 2.** Fix $L\ge2$, a prime $p>3L$, $q=p^a$ with $a\ge1$, and $d=\lceil q/L\rceil$. Write $m^\star=2\lfloor m/2\rfloor$. There are at least $(d+1)^\star$ distinct algebraic parameters for which the first nonzero middle corank occurs at $e=d$ and equals one. There are at least $d^\star$ further parameters for which the first nonzero middle corank occurs at $e=d$ and equals $L-1$. The two counts together give at least $2d$ parameters. All these forms are squarefree and have corank zero at every exponent $p^b$, $b\ge1$.

By (1) the respective drops in length are $1$ and $(L-1)^2$. Taking $L=2$ and using the fixed comparison form proves Theorem 1.

**Reduction of the matrices.** Substitute $s=qZ$ in (2) and work over $R=\mathbb Z_{(p)}$, the rationals with denominator prime to $p$. For every $n=Le<pq$ these entries are polynomials over $R$. To check this, write the ratio as a product of the integers from $n+1$ to $n+Lk$ divided by those from $n-Lk+1$ to $n$. Each denominator factor has valuation at most $a$. At most $\lceil Lk/p\rceil$ of them are divisible by $p$. For $k\ge2$ this is at most $k-1$ since $p>3L$. The factor $q^k$ from the Laurent coefficient thus forces $b_k(qZ)$ to vanish modulo $p$.

The diagonal reduces to one. For $k=1$ only the linear term can survive, giving
$$
 b_1(qZ)\equiv c_e Z,\qquad
 c_e=\overline{q e\frac{(n+1)\cdots(n+L)}{(n-L+1)\cdots n}}\in\mathbb F_p. \tag{3}
$$
For $c_e\ne0$ the denominator interval must contain a multiple $tq$, giving $n=tq+r_t$ with $0\le r_t<L$ and $1\le t<p$. If $r_t=0$, then $p\mid e$ and the coefficient vanishes. For $1\le r_t<L$ the numerator factors $n+1,\ldots,n+L$ are units, as is $e$, and exactly one denominator factor has valuation $a$, with the others units. In this case $c_e\ne0$.

Thus both determinant polynomials reduce to one for $e<d$. At $d$, put $\rho=Ld-q$. Since $L>1$ and $p>L$, we have $1\le\rho<L$ and $c_d\ne0$. The reduced blocks are
$$
 I_m+c_d Z P_m,\qquad m=d,d+1, \tag{4}
$$
where $P_m$ has ones on the two adjacent diagonals and zeros elsewhere.

**Simple roots of the two determinants.** For $m=d,d+1$, $p\nmid 2(m+1)$ because $L(m+1)$ is $q+\rho+L$ or $q+\rho+2L$ and $p>3L$. Over $\overline{\mathbb F}_p$ the eigenvalues of $P_m$ are
$$
 \lambda=\zeta+\zeta^{-1},\qquad
 \zeta^{2(m+1)}=1,\quad \zeta\ne\pm1,
$$
identifying inverse pairs. Indeed the vector with entries $\zeta^j-\zeta^{-j}$ for $1\le j\le m$ is an eigenvector. The listed $m$ eigenvalues are distinct because $\lambda$ determines the pair as the roots of $X^2-\lambda X+1$. The two spectra are disjoint since $d+1$ and $d+2$ are coprime. Zero occurs exactly for the odd size. Thus the product of the two reduced determinants, taking each size just once, has $2d$ distinct simple roots, with $(d+1)^\star$ from size $d+1$ and $d^\star$ from size $d$.

**Passing to characteristic zero.** Here is the precise factor argument. A polynomial in $R[Z]$ with constant term one can be factored over $\mathbb Q$ into irreducibles scaled to have coefficients in $R$ and at least one unit coefficient, times a unit of $R$. Indeed reductions of the scaled factors are nonzero and their product remains nonzero, forcing the residual scalar to be a unit. If a simple root of the reduction is selected, it belongs to a unique reduced factor, of exponent one in the original product. If a second polynomial over $R$ has nonzero reduction at that root, this factor cannot divide it over $\mathbb Q$, by the same scaling argument after removing any scalar content. Selecting $N$ distinct simple roots gives factors of total degree at least $N$, hence at least $N$ distinct characteristic-zero roots by separability.

Apply this argument to $D_{d,d+1}(qZ)D_{d,d}(qZ)$. Every selected factor avoids both earlier determinants at each $e<d$. It also avoids $Z(4q^2 Z^2-1)$ since (4) has only nonzero roots in its determinant. Hence $s=qZ$ at each lifted root is neither zero nor $\pm1/2$. The quadratic $s u^2+u+s$ then has distinct nonzero roots, so $F_s$ is squarefree by taking $u=(x/y)^L$. At each selected root exactly one size of block has simple determinant zero in characteristic zero. Its corank is one, since otherwise all cofactors would vanish and so would the derivative. Counting copies of that block gives the two coranks asserted.

**Later full ranks.** For $e=p^b$, $b\ge1$, the denominator $\binom{Le}{Lk}$ in (2) has valuation at most $b$, since $Le<p^{b+1}$. Every nonconstant Laurent contribution of degree $j$ in $s$ contains $\binom ej$, of valuation at least $b-v_p(j)$ by $j\binom ej=e\binom{e-1}{j-1}$. Substitution yields valuation at least $aj-v_p(j)>0$. Thus each determinant again reduces to one for these exponents, even beyond the earlier range $Le<pq$. None shares a selected factor, proving the last claim. $\square$

## 4. A long interval with just one drop

The same reduction also controls later exponents that could cause competing drops.

**Proposition 3.** In Theorem 2 set $H=2\rho+4L$. For any integer $1\le B<p$ with
$$
 N=d-H\bigl(B(B+1)-2\bigr)>0,
$$
at least $N$ algebraic squarefree parameters have middle corank one at $d$ and zero at every other positive $e$ with $Le<(B+1)q$.

In particular at fixed $L$ and $q=p$ one may take $B=\lfloor\sqrt p/(4L)\rfloor$ for all sufficiently large primes. Indeed $H<6L$ and $d\ge p/L$. The interval then has length of order $d^{3/2}$.

**Proof.** Select roots of the reduced size $d+1$ determinant in (4), so $Z=-1/(c_d\lambda)$ with $\lambda\ne0$. By (3) the only other indices that matter are $Le=tq+r_t$ with $2\le t\le B$ and $1\le r_t<L$. There is at most one such $e$ for each $t$.

Use the polynomials $T_0=2,T_1=X,T_{j+1}=XT_j-T_{j-1}$, so $T_j(z+z^{-1})=z^j+z^{-j}$. They are monic for $j\ge1$. At the chosen eigenvalue, $\zeta^{2(d+2)}=1$ implies $\zeta^{2q+H}=1$, whence
$$
 \lambda^{2q}-2=T_{2q}(\lambda)=T_H(\lambda).
$$
If the chosen root also zeros a reduced determinant at $e$, the value $\mu=(c_d/c_e)\lambda$ is an eigenvalue of $P_{e+\delta-1}$ for $\delta=1$ or $2$. The earlier eigenvalue formula applies since $p\nmid 2(e+\delta)$ by $1\le r_t<L$ and $p>3L$. Consequently
$$
 T_{2tq}(\mu)=T_{2r_t+2L\delta}(\mu).
$$
Putting $u=c_d/c_e\in\mathbb F_p^\times$ and using the $q$-power Frobenius, this requires
$$
 T_t\bigl(u^2(T_H(\lambda)+2)-2\bigr)
       -T_{2r_t+2L\delta}(u\lambda)=0.
$$
The polynomial on the left has degree $tH$ because $tH>2r_t+2L\delta$. At most $2tH$ candidates are excluded for each $t$. Summing and applying the simple-root factor argument to the survivors proves the claim. $\square$

## 5. Which binary quartic sequences are finitely determined?

**Theorem 4.** Among sequences of nonzero homogeneous binary quartics, exactly one fails to be determined by a finite prefix, namely $a_e=(2e+1)^2$. For each $e$, at most $e(2e+1)+5$ distinct sequences differ from this value at index $e$. In particular there are countably infinitely many sequences, and every finite prefix of the exceptional sequence is shared by all but finitely many of them.

**Proof.** Invertible linear changes of variables and nonzero scalar multiples preserve every apolar length by the chain rule. Quartics with repeated roots fall into at most four classes by their multiplicity partitions, since each has at most three distinct roots.

Every squarefree quartic is equivalent to $f_s$ or to $x^4+y^4$. Indeed send two roots to $0,\infty$ and call the others $a,b$. The involution $z\mapsto ab/z$ exchanges the two pairs. Sending its two fixed points to $0,\infty$ makes it $z\mapsto-z$. The roots are now $\pm u,\pm v$ with $uv\ne0$, and a common rescaling makes $uv=1$. Thus the form is proportional to
$$
 x^4-(u^2+u^{-2})x^2y^2+y^4,
$$
giving the asserted alternatives.

For $f_s$ a discrepancy at $e$ requires $D_{e,e}(s)D_{e,e+1}(s)=0$. This polynomial has constant term one and degree at most $e(2e+1)$ by (2). Adding the other five possible classes gives the bound. Any sequence with a discrepancy at $e$ thus has only finitely many competing sequences once its prefix through $e$ is known. Extend the prefix to distinguish it from these competitors. Theorem 1 shows the remaining sequence cannot be distinguished this way and that infinitely many distinct sequences occur. The finite bound at each index gives countability and the final assertion. $\square$

One can also count changes in the geometry of the forms, independent of their later sequence values. The $2d$ parameters in Theorem 1 represent at least $\lceil d/3\rceil$ projective equivalence classes. For an ordering $u,-u,u^{-1},-u^{-1}$ of the roots, the cross ratio
$$
 \left(\frac{u-u^{-1}}{u+u^{-1}}\right)^2
 =\frac{1+2s}{1-2s}
$$
determines $s$. The $24$ root orderings give at most six cross ratios because simultaneous transpositions of two disjoint pairs preserve the value.

## 6. A small example

For $L=2$, $p=q=7$, $d=4$ the size four block determinant is
$$
 D_{4,4}(s)=P(s)P(-s)/2401,
$$
where
$$
 P(s)=37440s^8-78336s^7-276624s^6-167472s^5
 -42420s^4+984s^3+849s^2-315s-49.
$$
It is enough to use any root of $P$. The polynomial has eight simple roots and is coprime to $P(-s)$, $D_{4,5}$, the two block determinants at each earlier exponent, and $s(4s^2-1)$. These finite identities can be checked by determinant expansion in (2) and the polynomial Euclidean algorithm. Thus the lengths of the first four powers are $9,25,49,80$ compared with $9,25,49,81$ for $f_2$.

## Reference

[1] Cosimo Flavi, Joachim Jelisiejew and Mateusz Michałek, [Symmetric Powers: Structure, Smoothability, and Applications](https://doi.org/10.1093/imrn/rnaf277), *International Mathematics Research Notices* 2025, issue 18, rnaf277. See [the final preprint, p. 6](https://arxiv.org/pdf/2408.02754#page=6), the paragraph immediately following Question 1.17.
