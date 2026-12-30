# One signing with small Gowers norms on polynomial progressions at a superexponential scale

Fix integers $d\ge1$, $s\ge2$ and $\varepsilon>0$. Put $g(k)=k^{3/2}/\sqrt{\log k}$. On finite abelian groups use normalized averages and
$$
 \|f\|_{U^s}^{2^s}=\mathbb E_{x,h_1,\ldots,h_s}
 \prod_{\omega\in\{0,1\}^s}\mathcal C^{|\omega|} f(x+\omega\cdot h),
$$
where $\mathcal C$ is conjugation.

**Theorem.** There are $c>0$, $k_0$ and one signing $X: \mathbb Z\to\{-1,1\}$ such that for every $k\ge k_0$ and every nonconstant real polynomial $P$ of degree at most $d$ with integer values at $0,\ldots,k-1$ and
$$
                   \max_{0\le t\le k-1}|P'(t)|\le \exp(c g(k)),
$$
the word $f(i)=X(P(i))$, $0\le i<k$, has
$$
             \|f\|_{U^s(\mathbb Z/k\mathbb Z)}<\varepsilon .
$$
There is no bound on the constant coefficient. The same estimate holds after zero extension to $\mathbb Z/(4sk)\mathbb Z$.

Thus the absolute discrepancy is below $\varepsilon k$ by the cyclic mean bound. By reducing the requested norm bound, one also obtains
$$
 \sup_{\deg R<s}\left|\sum_{i=0}^{k-1} X(P(i))\exp(2\pi\mathrm i R(i))\right|
 <\varepsilon k
$$
for real phases $R$. On the larger group a cube supported in the interval lifts to an integer cube by the bound on side differences. The phase cancels there, leaving the same norm. Use the mean bound and absorb $4s$. The derivative hypothesis covers every polynomial progression contained in $[1,\exp(c' g(k))]$ for smaller $c'$, by interpolation on $d+1$ nearly equally spaced indices.

The starting point is the paired scales and nested grids in the [Cinna Davis collection](https://itsdavis.com/), credited there to OpenAI Codex, [fixed length](https://itsdavis.com/solved-conjectures/results/erdos-176-proportional/paired-scales/) and [one signing](https://itsdavis.com/solved-conjectures/results/erdos-176-proportional/one-coloring/). We develop polynomial collision estimates, cube control and localization by independent shifts.

## 1. Polynomial labels

Use large integers $B,D$ with $D\le B$ and positive integers $H\mid A$ with $H=1$ or $H/A\le B^{-4D^2}$. Put
$$
 Q=B^{\lfloor D^2/4\rfloor},\quad U=B^L,\quad
 J=\{0,\ldots,D-1\},\quad E=J\cup\{D,2D,\ldots,D^2\}.
$$
Here $L$ is fixed in terms of $d$ and $D$ sufficiently large in terms of $L$. Put $\theta_r=H/(A Q^r)$ for $1\le r\le D$ and
$$
 y_j(n)=\{B^j\theta\lfloor n/H\rfloor\}.
$$
Label $n$ by the entries of $\lfloor U y_j(n)\rfloor$ and the integers
$$
       \lfloor U\{B^{e-j}|y_j(n)|^2\}\rfloor,\qquad
             j\in J,\quad e\in E,\quad e\ge j .
$$
Fractional parts are coordinatewise. Use Euclidean norms.

**Word count.** On sequences $P(i)$ of $m$ integer values at consecutive arguments, the number of label words is at most $\exp(O_d(D^2\log(2Bm)))$. Rebase arguments to start at zero. Split each coefficient of $P/H$ into integer and fractional parts. Taking floors gives an integer-coefficient polynomial plus the floor $f_i$ of the fractional-coefficient polynomial. The possible $f$ words number $(2m)^{O_d(1)}$ by testing all integer thresholds in their polynomial range.

Write $L_{i,l}$ for the linear combination of $1,i,\dots,i^d,f_i$ with vector coefficients obtained by multiplying this integer polynomial and the coefficient one of $f_i$ by $B^l\theta$ and reducing each coefficient modulo one. Thus $y_j=L_{i,j}-b_{i,j}$ with $b$ the integer parts. Tests against multiples of $1/U$ fix $b$ and the first labels. Modulo one the quadratic expression becomes
$$
 B^{e-j}|L_{i,j}|^2-2 b_{i,j}\cdot L_{i,e}.
$$
Reduce the coefficients of products of the listed scalar functions in the first term modulo one. These cost $O_d(1)$ parameters per pair, while the second term shares $O_d(D)$ parameters per $e$. All tests at either stage therefore use $O_d(D^2)$ parameters and $(2Bm)^{O_d(1)}$ affine comparisons, since the expressions after coefficient reduction have polynomial range and the integer data are fixed before the second stage. The sign patterns of $p$ affine forms in $r$ variables number at most $(2p+2)^{O(r+1)}$ by the hyperplane region bound, choosing at most $r$ equations to specify the flat of equalities first. This proves the count.

**Multiplicity with a coefficient gap.** Rebase $P$ at zero on the $B$ positions. Assume every nonconstant coefficient has absolute value below $A Q^D B^{-3K}$ where $K=10(d+1)^2$, and each is either at least $A B^{-K}$ in absolute value or below $A B^{-4D^2}$. Require at least one in the larger class. Put $M=10K$ and $L=10M$. We show that no label occurs more than $2d$ times.

Delete the small nonconstant terms to get $P_0$ of degree $h\ge1$. At $2h+1$ indices with identical labels, correct $y_j(P(i))$ by adding
$$
 B^j\theta\{P(i)/H\}
 +\left(B^j(P_0(i)-P(i))/(A Q^r)\right)_{r=1}^D .
$$
The resulting $u_{i,j}$ are congruent to $(B^jP_0(i)/(A Q^r))_r$ modulo one. Corrections are at most $B^{-3D^2}$ per coordinate for large $D$, so at each $j$ the corrected vectors differ by at most $2/U$ per coordinate.

All interpolation matrices of degrees through $2d$ on the required number of distinct indices have inverse entries and common denominator bounded by $B^K$, by the Vandermonde formula and minors. Dependencies testing degree $h$ on $h+2$ indices can be taken integral with coefficients at most $B^K$. They vanish on the corrected vectors at every $j$, since the combinations are integral and smaller than one after subtracting a common vector. Thus at the chosen indices these vectors follow a vector polynomial of degree at most $h$. Write $w_j$ for its coefficient of degree $h$ and $\Delta$ for the absolute Vandermonde determinant on the first $h+1$ indices. Then
$$
 |w_j|\le B^{2K}/U,\qquad \Delta(w_j-B^j w_0)\in\mathbb Z^D.
$$

If $p$ is the leading coefficient of $P_0$, then $\Delta w_0$ is congruent to $(\Delta p/(A Q^r))_r$. For $v=\Delta |p|/A$ we have $B^{-K}\le v<Q^D/2$. Choose the least $r\ge1$ with $v<Q^r/2$. Then $v/Q^r\ge B^{-K}/(2Q)$, giving $|w_0|\ge B^{-2K}/(2Q)$.

Choose the first integer $t\ge0$ with $B^t|w_0|^2\ge B^{-M}$. The bounds give $0<t\le D^2$. Write $t=e+j$ with $e\in E$, $j\in J$, $j\le e$, using $j=0$ for $t<D$ and the remainder modulo $D$ otherwise. Since $B^j|w_0|\le B^{(1-M)/2}$, the integral difference above vanishes. The lower coefficients need not lift consistently across scales.

The degree-$2h$ coefficient of the polynomial $B^{e-j}|u_{i,j}|^2$ is therefore
$$
             B^{e-j}|w_j|^2=B^t|w_0|^2\in[B^{-M},B^{1-M}).
$$
But its values differ from a common number plus integers by at most $2/U$, by the quadratic labels and the negligible corrections even after scaling by $B^{D^2}$. Multiplying the leading coefficient by the absolute Vandermonde determinant on all $2h+1$ positions must then give a number within $B^{2K}/U$ of an integer, by the minor formula. This contradicts the displayed range and the determinant bound. This proves multiplicity.

## 2. Simultaneous windows

Fix a small local tolerance $\eta>0$ and a constant $0<\rho<1$ to be chosen. For $i\ge i_0$ put
$$
 B_i=2^i,\quad D_i=\lfloor\gamma\sqrt{B_i/\log B_i}\rfloor,\quad
 A_i=B_i^{\lfloor D_i^3/100\rfloor},\qquad H_i=A_{i-1}.
$$
Use the exceptions $A_{i_0}=H_{i_0}=1$. At level $i$ use the tuple of labels in §1 with $B=B_i,D=D_i,H=H_i$ and the following choices of $A$:
$$
 A_i B^{-5l D^2},\quad 0\le l\le d
$$
except at the first level where only $A=1$ is used. For fixed $\gamma>0$ and sufficiently large $i_0$ these are integer powers of two divisible by $H$, and whenever $H>1$ the ratio $H/A$ is at most $B^{-4D^2}$. Also for every choice at level $i$,
$$
           A_{i+1}/\rho < A Q^D B^{-4K},
       \qquad B_i A_{i+1}/\rho < A_{i+2}.
$$
Indeed $\log A_i\sim\gamma^3 g(B_i)/100$ apart from the exception, $\log Q^D\sim\gamma^3 g(B_i)/4$, and the shifts cost $O_d(D_i^2\log B_i)$.

Test all length-$B_i$ integer-valued polynomial windows of degree at most $d$ for which some choice passes the coefficient hypotheses of §1 and the range has diameter below $A_{i+2}$. We claim one signing makes each such word, extended by zero to the cyclic group of order $q_i=4sB_i$, have $U^s$ norm below $\eta$.

Truncate at a finite last level $I$. Assign independent fair signs to the complete tuples of labels through $I$. Split a tested window according to $\lfloor P(i')/A_{i+2}\rfloor$ at its positions $i'$. There are at most two values, each on a union of at most $2d+2$ intervals by the polynomial degree. On each part every level above $i+2$ is constant by divisibility. Test the two parts separately, zero outside, with norm tolerance $\eta/2$. The triangle inequality for $U^s$ then suffices.

Through any one sign variable the number of distinct masked words at level $i$ has logarithm at most
$$
 O_d\left(\log B_i+\sum_{l=i_0}^{i+2} D_l^2\log(2B_lB_i)\right)
 \le C_d\gamma^2 B_i .
$$
Indeed the mask has polynomially many possibilities, all higher constant entries are specified by that variable and the word count applies at every other level. The sum estimate follows by splitting the geometric sum at $i/2$ and taking $i_0$ large.

For a fixed masked word the expected $2^s$-th power of its norm is $O_{d,s}(1/B_i)$. Two distinct cube corners are independent uniform group elements because a side coordinate occurs in just one of them and the base is uniform. The probability of hitting the same nonzero sign variable at both is at most $2d/q_i$ by multiplicity. Outside all such collisions the expectation over signs vanishes. Changing one sign changes the norm power by at most $2^{s+1}2d/q_i$, by counting affected cubes. The bounded differences inequality on at most $B_i$ variables thus gives failure probability at most $\exp(-2\lambda B_i)$ for some $\lambda>0$ depending only on $d,s,\eta$.

Choose $\gamma$ so $C_d\gamma^2<\lambda/2$. Give each distinct failure event weight $\exp(-\lambda B_i)$ and join events sharing a variable. For large $i_0$ weights are below one half and the sum through any variable is below $\lambda/4$ by the geometric tail. Each event's weight times the product of one minus neighboring weights is therefore at least $\exp(-3\lambda B_i/2)$, sufficient by the asymmetric Lovász local lemma. There are only finitely many distinct events. A pointwise convergent subsequence as $I$ tends to infinity gives the claimed signing on all integers since each fixed window persists.

## 3. Localization

Let $V=\max_{[0,k-1]}|P'|$. Choose the largest level with $A_i\le\rho V$, using the initial level if none exists. Then $V<A_{i+1}/\rho$. For any prescribed small $\delta>0$ we can ensure $B=B_i\le\delta k$ by choosing $c$ small and $k_0$ large. Indeed for noninitial levels $\log V\ge\gamma^3 g(B)/200$ and $g(\delta k)/g(k)\to\delta^{3/2}$.

Outside an arbitrarily small fraction of starting indices $x$ we have $|P'(x)|\ge\rho V$ by choosing $\rho$ small in terms of $d$ and that fraction. To see this, if at least $\delta k$ indices are exceptional, choose $d$ of them separated by at least $\delta k/(3d)$ by greedy deletion for large $k$. Lagrange interpolation bounds $V$ by $C_{d,\delta}\rho V$, a contradiction. Likewise interpolation at equally spaced real nodes on the full interval bounds every nonconstant coefficient of $P(x+t)$ by $C_d' V$ for all such $x$, by rescaling the derivative to a unit interval.

Every remaining complete window passes the test. Its diameter is at most $BV$, and all coefficients in question satisfy the required upper bound. At a noninitial level the linear coefficient has magnitude at least $A_i$. Each of the at most $d$ nonconstant coefficients rules out at most one of the $d+1$ choices of scale, since their forbidden ranges $[A B^{-4D^2}, A B^{-K})$ are disjoint. At the first level every nonzero coefficient has magnitude at least $1/d!$ by the integer finite-difference expansion, so the gap holds there too.

For either ambient group let $x,h_1,\ldots,h_s$ be uniform independent cube parameters. Average also over independent $z_j$ in $\{0,\ldots,\lfloor B/s\rfloor-1\}$ and replace
$$
             x\longmapsto x+\sum_j z_j,\qquad h_j\longmapsto h_j-z_j .
$$
The cube average is unchanged. With $x,h$ fixed, every factor except the base misses at least one variable $z_j$. For a good starting point the base is the tested window evaluated at $\sum z_j$. Regard $z_j$ as variables on the cyclic group of size $4sB$, inserting interval indicators and paying a normalization factor at most $(8s^2)^s$. There is no wrap in the supported sum. Each indicator also misses some variable since $s\ge2$. Extend the other factors arbitrarily with modulus at most one keeping their missing variables. Group by missing variable and apply Cauchy–Schwarz once per variable, eliminating the corresponding group and duplicating that variable independently. The remaining $2^s$ factors form the cube of the window, since the initial sum and the differences of independent copies are independent uniform. Thus the absolute conditional average is at most $(8s^2)^s\eta$.

Windows entirely outside the support contribute zero. At most $2B$ starts cross an endpoint, and at most $\delta k$ more fail the derivative condition. Their contribution is bounded trivially. Choose $\delta,\eta$ first with $3\delta+(8s^2)^s\eta<\varepsilon^{2^s}$, then $\rho,\gamma,i_0,c,k_0$ in that order as above. This proves the theorem.


## 4. Simultaneously in unbounded dimension

With the same quantifiers on $d,s,\varepsilon$, a single signing also works **for every dimension $r\ge1$ at once**. Let $P$ have total degree at most $d$ and be nonconstant, taking integer values on $\{0,\ldots,k-1\}^r$. Suppose in at least one variable on which it depends the derivative along each coordinate line of this grid is bounded by $\exp(c g(k))$ on the real interval. There is no derivative restriction in the other variables. Then the pulled-back word has $U^s$ norm below $\varepsilon$ on $(\mathbb Z/k\mathbb Z)^r$. In particular it suffices for all values to belong to a common interval of length at most $\exp(c' g(k))$ for smaller $c'$, independently of dimension. The conclusion also bounds the normalized correlation on the grid with every exponential of a real polynomial of total degree below $s$ by $\varepsilon$, for a suitably reduced tolerance.

Indeed fix the specified variable. Its leading coefficient as a polynomial in the remaining variables is nonzero and has degree at most $d-1$. It vanishes on at most a fraction $(d-1)/k$ of the remaining grid, by the polynomial zero bound. To recall the proof, induct on dimension, separating the points where the leading coefficient in the last variable vanishes and applying the univariate root bound on all other lines. The degrees spent on these two bounds sum to at most the total degree.

For the norm, condition on the entire cube in the other variables. The inner cube average in the chosen coordinate is bounded in absolute value by the product of the slice norms at the corners by Gowers–Cauchy–Schwarz. Outside a fraction at most $2^s(d-1)/k$ of outer cubes all these norms are below $\varepsilon/2$ by the one-dimensional result. On the exceptional cubes use one. Taking $k_0$ large proves the assertion with no dimension loss. For the phase assertion just average the one-dimensional phase bound over the slices, again paying for exceptional lines. No union bound over polynomials or dimensions is needed.
