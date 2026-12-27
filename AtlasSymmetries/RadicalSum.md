# Joint moment cancellation and real zeros of positive sums of square roots

## Scope

Consider positive integer weights $A_i$, integer shifts $u_i$, and nonzero integer perturbations $v_i$. Write
$$
 S(M)=\sum_i A_i\sqrt{(M+u_i)^2+v_i},\qquad
 L(M)=\sum_i A_i(M+u_i),\qquad E=S-L.
$$
There is at least one term. At integer arguments each weight can be absorbed into its radicand by squaring. We study the simultaneous vanishing of the first coefficients at infinity and the zeros at finite real arguments. A single degree bound controls their **sum**, and is sharp for every number of separated sign changes. We also obtain binary comparison tests for arbitrary integer thresholds in a restricted range and for the threshold $L$ throughout a half-line in the maximal cancellation case.

The unrestricted binary sum of square roots decision problem remains outside these results. For earlier polynomial radical separation methods see [Kayal and Saha, *On the Sum of Square Roots of Polynomials and Related Problems*](https://www.csa.iisc.ac.in/~chandan/research/Sum_sqrroot.pdf). The high contact examples in [Korsky, *Inhomogeneous Approximation by Sums of Roots*, §5](https://arxiv.org/pdf/2605.27233) motivate the dependence on the signs and locations of the perturbations.

## A rational functional

Let $d\nu(t)=2\sqrt{1-t^2}\,dt/\pi$ on $[-1,1]$, put $x_i(t)=u_i+\sqrt{-v_i}\,t$ with positive imaginary square root for $v_i>0$, and write
$$
 \Lambda(f)=\sum_i A_i v_i\int f(x_i(t))\,d\nu(t),\qquad m_j=\Lambda(X^j).
$$
Conjugate symmetry makes the functional real on real rational functions without poles on the segments. Work on the half-line $M\ge a$ where
$$
 a+u_i>\sqrt{\max(0,-v_i)}\quad\text{for every }i.
$$
Then
$$
 2E(M)=\Lambda((M+X)^{-1}),\qquad
 m_j=\sum_i A_i v_i\sum_{b=0}^{\lfloor j/2\rfloor}
 {j\choose 2b}u_i^{j-2b}(-v_i)^b\frac{C_b}{4^b},
 \quad C_b=\frac{1}{b+1}{2b\choose b}.
$$
Indeed the odd moments of $\nu$ vanish and its even moments equal $C_b/4^b$ by the beta integral. Expansion of the reciprocal for large $M+u_i$ gives the binomial expansion of twice the individual radical error after multiplication by $v_i$, since $2{1/2\choose b+1}=(-1)^b C_b/4^b$. Real analyticity continues the identity over the indicated half-line. In particular
$$
 2E(M)=\sum_{j\ge0}(-1)^j m_j M^{-j-1}
$$
for sufficiently large $M$. Each $4^{\lfloor j/2\rfloor}m_j$ is integral.

## Joint bound

Choose distinct real numbers $c$ with multiplicities $e_c\in\{1,2\}$ and set
$$
 P(X)=\epsilon\prod_c(X-c)^{e_c},\qquad
 D=\sum_c e_c,\qquad \epsilon\in\{1,-1\}.
$$
Empty products are allowed. Impose the following conditions.

* For $v_i<0$, $P$ is nonnegative throughout $[u_i-\sqrt{-v_i},u_i+\sqrt{-v_i}]$.
* For $v_i>0$, put $h_i=e_{u_i}$ if $u_i$ is a root, and $h_i=0$ otherwise. Require $h_i\in\{0,2\}$ and
$$
 (-1)^{h_i/2}\epsilon\prod_{c\ne u_i}(u_i-c)^{e_c}<0.
$$
* For each $v_i>0$ require
$$
 \sqrt{v_i}\left(\sum_{c\ne u_i}\frac{e_c}{|u_i-c|}
                +\frac{D+1}{a+u_i}\right)\le 1. \tag{1}
$$

**Theorem.** Let $q$ be the least $j$ with $m_j\ne0$. Then $q$ exists and
$$
 q+\sum_{M\ge a}\operatorname{ord}_M E\le D,
$$
where only zeros contribute. The conclusion $q\le D$ alone needs just (1) with its last fraction deleted. If $q=D$ under the full hypotheses then $\operatorname{sgn} E(M)=-\operatorname{sgn}P(-M)$ throughout the half-line.

**Proof.** For any $n\le D+1$ and arbitrary $M_1,\ldots,M_n\ge a$ including repetitions, set $Q(X)=\prod_{j=1}^n(M_j+X)$. We have
$$
 \Lambda(P/Q)<0. \tag{2}
$$
On a real segment the denominator is positive and the numerator vanishes at only finitely many points. On a vertical segment write $x=u_i+iy$. Extract the real factors from $x-c$ for $c\ne u_i$ and from $M_j+x$. The remaining factors $1+iy/(u_i-c)$ and reciprocal factors $(1+iy/(M_j+u_i))^{-1}$ contribute total argument in absolute value at most the left side of (1), using $|\arctan z|\le |z|$ for real $z$. Their product has positive real part. The extracted factors together with $(iy)^{h_i}$ have negative sign for $y\ne0$. This proves (2) term by term.

Taking $n=0$ proves existence and $q\le D$. If there were at least $D+1-q$ finite zeros counted with multiplicity, choose that many as the $M_j$. Polynomial division and partial fractions express $P/Q$ as a polynomial of degree at most $q-1$ (zero when $q=0$) plus terms proportional to $(M_j+X)^{-b}$ with $b$ at most the multiplicity selected there. The polynomial is killed by the first $q$ moments. Each reciprocal power is killed by differentiating $2E$ exactly $b-1$ times at the corresponding zero. This contradicts (2). Finally if $q=D$, division by $M+X$ gives $2P(-M)E(M)<0$ from (2). $\square$

A useful refinement when $q<D$ replaces $D+1$ in (1) by $D+1-q$ throughout the proof. For $q=D$ and a single double root at the common center of all positive perturbations, no angle bound is necessary. The numerator on those vertical segments is $-y^2$ and the reciprocal has strictly positive real part.

## Two choices of polynomial

If the ordered centers fall into $s+1$ successive blocks of alternating perturbation sign, choose simple cuts between consecutive blocks, keeping all negative real segments within their blocks. Orient the product to be positive on the negative blocks. Under (1) the bound is $s$ independently of the number of summands in each block.

Alternatively take the product of the squared differences from the $r$ distinct centers of positive perturbations. Negative segments may now overlap arbitrarily. If
$$
 2\sqrt{v_i}\sum_{c\ne u_i}\frac1{|u_i-c|}\le1
 \quad(v_i>0),
$$
where the sum uses those distinct positive centers, then $q\le2r$. In particular for $k\ge2$ summands an error of exact order $M^{-(2k-1)}$ under this spacing hypothesis requires exactly one negative perturbation and $k-1$ positive perturbations with distinct centers. Indeed $m_0=0$ requires both signs, while $2k-2\le 2r$. The leading coefficient is then negative by (2) with $Q=1$ and the monic polynomial of degree $2r$. This is a necessary condition in a restricted regime of the square-root construction in Korsky's Conjecture 5.1.

## Sharpness at every number of cuts

Fix $s\ge0$, let $R=16(s+1)^2$, and use indices $0\le j\le s$ with $u_j=(j+1)R$, $v_j=\delta(-1)^j$ for either $\delta=\pm1$. The midpoint cuts satisfy (1) for $a=0$, since its left side is at most $(3s+1)/R$.

Form the $s$ by $s+1$ matrix with entries $\int x_j(t)^b\,d\nu(t)$ for $0\le b<s$. All its maximal minors in increasing column order are strictly positive. Indeed multilinearity gives the integral over independent variables of the Vandermonde product of the selected points. Each difference in increasing order has real part at least $R-2$ and imaginary part at most $2$ in absolute value. The absolute argument of the product is bounded by $s(s-1)/(R-2)<1$. The integral is real by symmetry and strictly positive. The empty minor equals one.

Take $A_j$ proportional by a common positive factor to the minor deleting column $j$, clearing denominators. The signed cofactor relation gives $m_0=\cdots=m_{s-1}=0$. The theorem gives $q=s$ and a fixed strict sign for every $M\ge0$. With the chosen orientation $P(-M)$ has sign $-\delta$, so the error has sign $\delta$. The data have polynomial bit length in $s+1$, since each row $b$ becomes integral upon multiplication by $4^{\lfloor b/2\rfloor}$ and its scaled entries have size at most $(2(u_s+1))^b$. Thus both sides of the integer threshold occur at exact order $M^{-s-1}$.

In fact one may trade any number $n\le s$ of those cancellations for prescribed finite zeros at arbitrary nonnegative integer arguments, with multiplicity, keeping the same centers and perturbations. For that variant the cofactor integrals contain radical denominators, so integer weights need separate justification. The following version uses **positive real weights**. Put $Q(X)=\prod_{j=1}^n(M_j+X)$ and replace the row functions by $X^b/Q(X)$ for $0\le b<s$. The same determinant proof works with the additional denominator argument bounded by $sn/R$, keeping the total below one. The resulting functional kills all $X^b/Q$ in these rows, hence every polynomial of degree below $s-n$ and each required reciprocal power at the selected arguments. The joint bound forces exactly those zeros with exactly the prescribed multiplicities and $q=s-n$. The proof of the bound uses no integrality. For distinct prescribed zeros in the open half-line one may also obtain integer weights with a zero in each arbitrarily small disjoint neighborhood and $q=s-n$. Indeed the polynomial moment equations have rational coefficients. Approximate the positive real solution inside their rational nullspace by positive rational vectors, preserving strict opposite signs at endpoints surrounding each simple zero. Clear denominators and apply the joint bound again.

## A binary comparison range

Set $H=\max_i(|u_i|+\lceil\sqrt{|v_i|}\rceil)$ and $B=\sum_i A_i|v_i|$. Given any degree bound above, compute moments up to the first nonzero index $q\le D$. For an integer
$$
 M>4BH(2H)^q
$$
and any integer $K$, the sign of $S(M)-K$ is the sign of $L(M)-K$ if that integer is nonzero. Otherwise it is the sign of $(-1)^q m_q$, with
$$
 |S(M)-K|\ge \frac{1}{4\cdot2^q M^{q+1}}.
$$
Indeed $|m_j|\le BH^j$ and $|m_q|\ge 2^{-q}$. The tail of $2E$ beyond index $q$ is bounded by $BH^{q+1}/(M^{q+1}(M-H))$, less than half the first surviving term in absolute value. Also $|E|\le B/(2(M-H))<1$.

For rational cuts and integer $a$, the displayed conditions are checkable by rational arithmetic and squared comparisons. The moment formulas and integer size bounds give polynomial bit complexity in the supplied data and $D$. For an ordinary list of radicands one can take unit weights, choose nearest integers $b_i$ to the roots by integer square-root arithmetic, choose $M$ at the integer midpoint of the extreme $b_i$ rounded down, and put $u_i=b_i-M$, $v_i=a_i-b_i^2$ for radicands $a_i$. Perfect squares contribute directly to the integer part. The two polynomial choices use at most twice the number of remaining terms and can be tried directly with midpoint cuts or squared factors. Neither the angular conditions nor the large-parameter inequality are automatic. The finite-zero theorem alone does not locate an arbitrary zero relative to a given integer.