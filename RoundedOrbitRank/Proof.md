# Uniform rank of rounded torus orbits and the cost of rich covers

The rich-cover question in [2] asks whether the band keys in a van der Waerden construction permit a better exponent by covering many progressions with one certificate. We prove its sufficient rank hypothesis $(G^\flat)$ for all sufficiently small fixed densities. The resulting obstruction applies to the certificate sum. It gives no upper bound on van der Waerden numbers. The stronger hypothesis asking for almost full rank on every set of order $D$ remains outside the claim.

## The rank theorem

Write $L=\log k$, $D=\lceil k^a\rceil$ with fixed $0<a<1/2$, and let the integer $q$ grow faster than every fixed power of $k$. Put $N=q^D$. For a unit $\lambda$ modulo $N$, define

$$
y(n)=(\lambda n/q^i\bmod 1)_{1\le i\le D},\qquad
\psi(x)=x-\lfloor x+1/2\rfloor .
$$

Apply $\psi$ coordinatewise. Choose $n,d$ independently uniformly modulo $N$, take $A=\psi(y(n))$, $B=\psi(y(d))$, and for $0\le t<k$ put

$$
w_t=\lfloor A+tB+1/2\rfloor,\quad X_t=A+tB-w_t,\quad
r_t=(-2w_t,-2t w_t,1,2t,t^2).
$$

**Theorem 1.** With probability tending to one, simultaneously for every nonempty set $J$ of times, writing $s=|J|$,

$$
\operatorname{rank}(r_t:t\in J)\gg \min(s,D/L),
\qquad
\operatorname{rank}(r_t:t\in J)\ge 2D-o(D)\quad(s\ge k/L^2).
$$

The rank can be taken over the rationals since the rows are integral. We work over the reals. On $J$ the matrix $Z$ with rows $(X_t,(t/k)X_t)$ has columns in the span of the columns of the displayed integer matrix, by the three polynomial columns. Thus both estimates follow from lower bounds on the rank of $Z$.

### Coupling and small sets

The first base-$q$ digits of the coordinates of $y(n)$ are precisely the successive base-$q$ digits of $\lambda n\bmod N$, starting at the units digit. They are independent and uniform. Replace the tails after these first digits by independent uniform tails, doing the same independently for the step. This gives independent Haar torus vectors $U,V$, each coordinate within circular distance $1/q$ of the original. For $Y_t=\psi(U+tV)$ the probability that some coordinate of some $U+tV$ lies within $k/q$ of the cut is at most $2Dk^2/q=o(1)$. Otherwise $|X_{ti}-Y_{ti}|\le k/q$ throughout.

For distinct $t,u$, the two vectors $U+tV,U+uV$ are independent uniform since their joint integer linear map is onto the product torus. Indeed the difference equation for $V$ is solvable by surjectivity of multiplication by $u-t$, and a surjective homomorphism sends Haar measure to Haar measure. Independence across coordinates and Hoeffding's inequality, summed over at most $k^2+k$ tests, imply with probability tending to one

$$
\|X_t\|^2\ge D/24,\qquad
|\langle X_t,X_u\rangle|\ll\sqrt{DL}\quad(t\ne u).
$$

Here the Haar expectations are $D/12$ and zero respectively, the summands are bounded by $1/4$ in absolute value, and the coupling changes each sum by at most $Dk/q$. For the Gram matrix $G$ of the $X_t$ on $J$, Cauchy–Schwarz on the eigenvalues gives

$$
\operatorname{rank}G\ge
(\operatorname{tr}G)^2/\|G\|_F^2
\gg s^2D^2/(sD^2+s^2DL).
$$

This proves the first assertion. The subscript $F$ denotes the Frobenius norm.

### Frequency counts

Let $H=\lceil L^{20}\rceil$ and let $\mathcal V$ consist of the nonzero integer vectors of support size at most two and maximum absolute entry at most $2H$. Fix an integer $r>1/(1-2a)$. Divide the circle into $k$ equal half-open intervals. With probability tending to one no interval contains $v\cdot V\bmod 1$ for $r$ linearly independent members $v$ of $\mathcal V$. Indeed for each independent tuple the joint map is a surjective torus homomorphism by full row rank over the reals. The probability of failure is at most

$$
k(CD^2H^2/k)^r=o(1)
$$

for an absolute constant $C$. In each interval all contributing vectors therefore lie in a subspace of dimension less than $r$. Projection onto suitable pivot coordinates is injective on that subspace. Thus at most $(4H+1)^r$ vectors contribute per interval.

For $h=0,1,2$ put $S_h(x)=\sum_{t\in J}(t/k)^h e^{2\pi itx}$, using weight one for $h=0$. On each interval the supremum of $|S_h|^2$ is bounded by its average plus the integral of the absolute derivative of $|S_h|^2$. Summing and using Parseval gives

$$
\sum_I\sup_I |S_h|^2\le k\|S_h\|_2^2+
2\|S_h\|_2\|S_h'\|_2\le (1+4\pi)ks .
$$

Both estimates hold simultaneously for every choice of $J$, including choices made after seeing the orbit.

### Approximation and rank on large sets

Let $f$ be the Fejér polynomial of $\psi$ with Fourier multipliers $(1-|m|/(H+1))_+$. It has mean zero and $\|f\|_\infty\le1/2$ by convolution with the nonnegative kernel $(H+1)^{-1}|\sum_{j=0}^H e^{2\pi ijx}|^2$ of integral one. Integration by parts gives $|\widehat\psi(m)|=1/(2\pi|m|)$ for $m\ne0$, so Parseval gives $\|f-\psi\|_2^2=O(1/H)$ by summing separately below and above $H$. In particular $\mu=\int f^2\to1/12$.

Replace $X_{ti}$ in both blocks of $Z$ by $f(U_i+tV_i)$ to form $W$. Summed over the full orbit, the expected squared error of this approximation to the two Haar blocks is $O(kD/H)$. By Markov's inequality and the coupling, with probability tending to one

$$
\|W-Z\|_F^2\ll kD/L^{10}
$$

on every restriction $J$. From here on take all the preceding high probability events together.

Put $u_t=(1,t/k)^\mathsf T$ and $M_J=s^{-1}\sum_{t\in J}u_tu_t^\mathsf T$. We have

$$
s^{-1}W^\mathsf TW=\mu M_J\otimes I_D+R_J,\qquad
\|R_J\|_F^2\ll H^4(4H+1)^r k/s .
$$

Indeed an entry in block $h$ (the sum of the two powers of $t/k$) expands into at most $(2H+1)^2$ terms with Fourier indices $m,n$ both nonzero. Each is a coefficient of modulus at most one times $S_h(v\cdot V)/s$, where $v=me_i+ne_j$. The zero vector contributes only for $i=j$, and summing those terms gives exactly the indicated main term. Apply Cauchy–Schwarz within each remaining entry. In a given block any nonzero $v$ arises at most $O(H^2)$ times over all entries and index pairs, since its support determines the coordinate pair up to order. The frequency and supremum estimates prove the bound.

If $s\ge k/L^2$, this squared norm is bounded by a fixed power of $L$, hence is $o(D/L^8)$. Also $\operatorname{tr}M_J\le2$ and its determinant is the variance of $t/k$ on $J$, at least $(s^2-1)/(12k^2)$ by the pairwise difference formula and spacing of distinct integers. Thus the smallest eigenvalue of $\mu M_J\otimes I_D$ is at least $c_0/L^4$ for an absolute $c_0>0$.

Let $P$ be the orthogonal projection onto the kernel of $Z$ on this set, of dimension $d_J$. Taking the trace against $P$ yields

$$
c_0d_J/L^4-\sqrt{d_J}\|R_J\|_F
\le s^{-1}\|WP\|_F^2
\le s^{-1}\|W-Z\|_F^2\ll D/L^8 .
$$

As $d_J\le2D$, this forces $d_J=o(D)$ uniformly. This proves Theorem 1.

## The rank hypothesis in the rich-cover question

Fix $0<b<1$, $c>b/4$ and a sufficiently small fixed $\delta>0$ so that $(1+b+\delta)\delta/c<2$ and $\delta+b/2<2c$. Write $s_0=\lfloor(4-2/L)D/b\rfloor$. For every fixed $\theta>0$, Theorem 1 gives simultaneously

* rank at least $4+\lfloor(1+b+\delta)sD/(ck)\rfloor$ when $s_0\le s<\lfloor\delta k\rfloor$,
* rank at least $2D+3-\theta D$ when $s=\lfloor\delta k\rfloor$.

Indeed up to $k/L^2$ the first requested bound is $O(1+D/L^2)$ against a lower bound of order $D/L$. Above that cutoff the coefficient of $D$ requested in the first bound stays strictly below two. In particular one can take $0<\theta<2-(\delta+b/2)/c$.

Suppose as in [1,2] that every prime factor of $q$ exceeds $k$ and each coordinate interval of a $V$-box has width at most $2/k^2$ in the centered representative. A box repeated at gap $g$ forces every coordinate of $\psi(y(gd))$ into $[-2/k^2,2/k^2]$. Since $1\le g<k$ is a unit, the first-digit argument bounds the probability for any gap by

$$
k(4/k^2+2/q)^D=o(1).
$$

Here an interval of length $\ell$ on the circle meets at most $q\ell+2$ first-digit cells. Thus $(1-o(1))N^2$ ordered progressions meet both rank bounds and have no repeated box. They have nonzero step and no repeated full label, so they avoid the heavy-label short-period case. This proves $(G^\flat)$ of [2, Proposition 5′] in the range needed there.

## Consequence for the cost of covers

For completeness we give the counting argument, adapting the duality and tube method of [2]. Assume also $D\log q\ge ck\log k$. A key at time $t$ consists of the $V$-box of $X_t$ and the integer $\lfloor q^2\|X_t\|^2\rfloor$. Color the positions by outer bits, take the majority bit as target (break ties arbitrarily), and let $F$ be the set of keys at positions of the opposite bit. On progressions with distinct boxes these prescriptions are consistent, and $|F|\le k/2$.

**Theorem 2.** If a family $\mathcal C$ of key sets contains some $S\subseteq F$ for every progression with distinct boxes, then for all sufficiently large $k$

$$
\sum_{S\in\mathcal C} k^{-b|S|}\ge 1 .
$$

This applies to the rich covers of [2] when the outer coloring makes progressions with no repeated full label rich, as in the outer dichotomy of [1]. Covering both targets in particular covers the majority target.

**Proof.** Take the uniform measure on the good progressions with distinct boxes from Theorem 1, retaining both of its uniform estimates. This set has size at least $N^2/4$. We bound the probability that $S\subseteq F$ for any fixed set of size $m$, assuming $1\le m\le k/2$. For $m<D$ use a single specified box at one of $k$ times. The probability is at most $4k(2/k^2+2/q)^D\le k^{-bm}$ by the first-digit count since $n+td$ is uniform before restriction.

For $m\ge D$, choose $s=\min(m,\lceil k/L^2\rceil)$ specified keys in $S$. Assign them distinct times in at most $k^s$ ways. At each coordinate the wrap values on these times are determined by the face containing $(A_i,B_i)$ in an arrangement of $O(sk)$ lines $A_i+tB_i=j+1/2$ with integer $|j|\le k+1$. The number of faces of all dimensions is $O((sk)^2)$ by counting intersections, segments and the regions added on inserting successive lines. This accounts for equality at cuts as well. Thus choosing all wraps costs $\exp(O(DL))$.

For fixed times and wraps giving rank $\rho$, put $M$ equal to the matrix of the $s$ rows $r_t$ and put $n_*=2D+3$. For

$$
z=(A,B,\|A\|^2,\langle A,B\rangle,\|B\|^2)
$$

we have $\|X_t\|^2=r_t z+\|w_t\|^2$. All feasible $z$ therefore have images under $M$ within distance $\sqrt{s}/q^2$ of one another. The largest singular value of $M$ is at most $k^{O(1)}$ by its entries and dimensions. The product of the positive singular values is at least one by the sum of squares of the order-$\rho$ minors, since some integer minor is nonzero. Hence every feasible $z$ lies within

$$
\exp(O(DL))\sqrt{s}/q^2\le 1/(4q)
$$

of the translate of $\ker M$ through one feasible point, if any exist. Here $\log q\ge ckL/D$ and $D^2=o(k)$.

Project this affine space to the first $2D$ coordinates. Its dimension is at most $n_*-\rho$. Distinct pairs $(A,B)$ are separated by at least $1/q$ because at the first differing base-$q$ digit the associated coordinate differs by a nonzero multiple of $1/q$. Their nearest points on the projected space are therefore separated by at least $1/(2q)$ and lie in a ball of radius $2\sqrt D$. Comparing volumes of disjoint open balls of radius $1/(4q)$ within that space gives at most $(1+8q\sqrt D)^{n_*-\rho}$ pairs. Each pair determines the progression.

Combining counts and dividing by the size of the support bounds the probability by

$$
\exp\{sL+O(DL)-(\rho_{\min}-3)\log q\},
$$

where $\rho_{\min}$ is the minimum rank among feasible assignments in the support, assuming at least one exists. For $D\le m<\lceil k/L^2\rceil$, the rank is $\gg D/L$, so the negative term has magnitude at least a fixed multiple of $k$, whereas $(1+b)mL+O(DL)=o(k)$. For larger $m$ the rank is at least $2D-o(D)$, giving an exponent at most $-(2c-o(1))kL$, which is less than $-bmL$ since $2c>b/2$. This proves the bound $k^{-bm}$ in all cases. For the empty set it holds with equality and for $m>k/2$ the event is impossible. Summing over the cover proves Theorem 2.

## Sources and scope

The references below are contributions to Rohan Arun's *van-der-waerden-refinement*. The underlying cyclic coordinates and band keys come from OpenAI, *Quantitative Superexponential Bounds for van der Waerden Numbers*. The cover question and its reduction are due to [2]. Our contribution is the simultaneous rank estimate and its application to that question.

1. Cinna Davis, *A logarithmic loss at the conditional 1/8 endpoint*, contribution 12, revision 029431bb29f2bc64bf3f6dd150ddd15bbdf7c7d5, especially §§2, 6–8.
2. ChaloupeMusic, *Rich-side barrier for cover bounds*, contribution 21, revision 98e6d36fb2de2d646dbc0ce17f818412b58f32e8, Proposition 5′.
3. ChaloupeMusic, *Rich cover: one height split cannot prove the dense half of (G♭) in the Haar model*, contribution 24, revision 8de3ad70ea0ee595b349a80cd5a30defff04a853. The Fourier count above treats both blocks together and avoids a determinant split.

This is an AI-assisted mathematical proof. No formal verification or priority claim is made.
