# A fixed quadratic field with a Π⁰₃-complete set of stable rational equilibria

**Theorem.** There is one homogeneous quadratic integer vector field in a fixed dimension with a line of equilibria $E(p)=v+pu$, $v,u$ independent integer vectors, such that
$$
 \{i\in\mathbb N:E(1/(i+1))\text{ is Lyapunov stable}\}
$$
is $\Pi^0_3$-complete under computable many-one reductions. This also holds for rational inputs $p$ on $[0,1]$. No linearization there has an eigenvalue of positive real part.

Consequently Lyapunov stability of the origin for polynomial fields of degree at most two is $\Pi^0_3$-complete, already for a fixed quadratic part and a linear part affine in one nonnegative integer. This attains the general quantifier upper bound. The origin here is an equilibrium. We do **not** resolve the homogeneous quadratic problem at the origin in [Shevchenko, Liu and Liu, §11.3](https://arxiv.org/abs/2610.12434).

The proof uses the filter and graph construction of [Resonance](Resonance.md). It needs neither the simulation of Lu nor any other undecidability theorem for differential equations. The external arithmetic input is the Davis–Putnam–Robinson–Matiyasevich theorem.

## 1. Arithmetic specification

Choose a computably enumerable relation $A(i,j,n)$ on nonnegative integers such that
$$
 i\in B \quad\Longleftrightarrow\quad
 \text{for every }j,\ \{n:A(i,j,n)\}\text{ is finite}
$$
defines a $\Pi^0_3$-complete set. Indeed use a complete predicate $\forall j\,\exists k\,\forall t\,R(i,j,k,t)$ with decidable $R$. Enumerate $n$ when every $k<n$ has a counterexample. Use an integer polynomial $P$ with
$$
 A(i,j,n)\quad\Longleftrightarrow\quad
 \exists h\in\mathbb Z^m,\ P(i,j,n,h)=0 .
$$
Require all integer zeros to have nonnegative first three entries by including four-square equations, combining equations by sums of squares. Write $d\ge1$ for the total degree and $P^h$ for homogenization with homogenizing coordinate $r$.

## 2. Discriminating an exact integer tuple

The coordinates $p,r,b=(b_0,b_1,b_2,\ldots,b_{m+2})$ are frozen. At $E(p)$ all coordinates except $p$ are zero. For $r\ne0$ the intended integer tuple is $b/r$, in the order $i,j,n,h$. We describe a clock that runs indefinitely at valid tuples with suitable arbitrarily small auxiliary starts. For invalid tuples it suffices to bound its total time unless they are close to valid ones.

Take $\dot e=-e^3$ and a complex oscillator $\dot w=irw$ where in oscillator equations $i$ denotes the imaginary unit. For each $b_\ell$ take $\dot z_\ell=i b_\ell z_\ell$ and signal
$$
 q_\ell=\operatorname{Re}z_\ell/(2-\operatorname{Re}w).
$$
Include two further oscillators with respective frequencies
$$
 P^h(r,b),\qquad p b_0-(1-p)r ,
$$
using just their real parts as signals. For every signal use its own filter $\dot I_\ell=e^2(q_\ell-I_\ell)$, including the two extra signals in this indexing. Put $J=\prod_\ell I_\ell^2$. By auxiliary coordinates we mean the oscillators, filters and $e$. All their magnitudes remain small if initially small, by constant oscillator moduli, nonincreasing $|e|$ and the scalar averaging equations. As before a common positive time change by $2-\operatorname{Re}w$ will remove the denominator.

If $e(0)\ne0$, write $d\tau=e^2dt$ as in [Resonance, §1](Resonance.md). Whenever a signal has nonzero frequency separated from zero by $\Delta$, or in the first group
$\Delta=\operatorname{dist}(b_\ell,r\mathbb Z)>0$,
the primitive bound there gives
$$
 \int_0^\infty J\,d\tau\le C+\log^+(1/\Delta).
$$
Indeed each filter has magnitude at most one for starting magnitudes at most one, and the indicated one has bound $\min(1,(1+2/\Delta)e^{-\tau})$ by the absolute Fourier sum and integration by parts. Conversely when all ratios are integers and both extra frequencies vanish, positive real starts for all oscillators give every filter a strictly positive limit. This uses positivity of the Fourier coefficients for either sign of an integer harmonic. Thus $\int J\,d\tau=\infty$.

## 3. Converting row finiteness to stability

Add a real variable $T$ and a real output $y$ with
$$
 \dot T=-e^2Jr^4 T,\qquad
 \dot y=e^2J\,b_2^2 T^2 (r^2-b_1^2y^2)y.
$$
For $r=0$ the magnitude of $y$ cannot grow. For $e(0)=0$ both are constant. Otherwise set $\sigma=r^4\int_0^\tau J\,d\tau$. Then
$$
 T=T(0)e^{-\sigma},\qquad
 \frac{dy}{d\sigma}=(b_2/r)^2 T(0)^2 e^{-2\sigma}
       (1-(b_1/r)^2 y^2)y .
$$
This means composition with the scalar solution, valid also at stops of the clock. In particular

* amplification of $|y|$ is at most $\exp((b_2/r)^2 T(0)^2/2)$,
* when $b_1\ne0$, $|y|$ never exceeds $\max(|y(0)|,|r/b_1|)$.

Fix $p_*=1/(i_*+1)$. In a small neighborhood keep all other starting magnitudes below one, $|p|\le 2$ and $|r|$ small. If **any** of the frequency separations above is at least $|r|^{d+2}$, the logarithm of possible amplification is bounded by
$$
 b_2^2 T(0)^2 r^2\left(C+(d+2)\log(1/|r|)\right)
$$
using the original output equation. This is uniformly bounded.

Otherwise choose the nearest integer tuple $k$ with $|b_\ell-rk_\ell|\le |r|^{d+2}$ in every coordinate. Bounded derivatives on a fixed box give
$$
 |r|^d |P(k)|=|P^h(r,rk)|\le C_1 |r|^{d+2}.
$$
Hence $P(k)=0$. Similarly $|p(k_0+1)-1|\le C_2 |r|^{d+1}$. Since $p$ is near the fixed positive $p_*$, $k_0$ is bounded and must equal $i_*$ on shrinking the neighborhood. These uniform implications do not require a bound on the witness tuple.

If $i_*\in B$, given any small tolerance $\epsilon>0$ choose $M>2/\epsilon+1$. For $k_1>M$ the second output bound keeps the magnitude below $\epsilon$ if it starts below $\epsilon/2$. For $k_1\le M$, the index $k_2$ is bounded by finiteness of these finitely many rows, so $|b_2/r|$ is uniformly bounded. The first output bound suffices. The auxiliary variables stay small, proving full stability and forward continuation.

If $i_*\notin B$, fix one row $j$ with unbounded accepted $n$. Take $p=p_*$ and arbitrarily small positive $y(0),T(0),e(0)$ and positive oscillator starts, with filters initially zero. Set $b=r(i_*,j,n,h)$ at an exact integer witness, choosing $r>0$ small enough to make every frozen coordinate other than $p$ arbitrarily small. The clock is unbounded. Until $y$ reaches $1/(2(j+1))$, the factor $1-j^2 y^2$ is at least $3/4$. If this level were never reached, the limiting logarithmic gain would be at least $3n^2T(0)^2/8$. Choose $n$ large enough to force crossing. This proves instability by a fixed escape level independent of the starting tolerance.

## 4. Degree, translation and upper bound

After the common time change this field satisfies the hypotheses of [Resonance, §3](Resonance.md). It is polynomial with rational coefficients, affine in the frozen $p$, vanishes along the test line and has zero linearization there. This application uses only the elementary estimate and the graph lemma in the companion note. The triangular graph extension and homogenization at $h=1$ preserve stability in all variables and give the asserted integer line after coefficient clearing. For the final homogeneous quadratic map $Q$, translation by $(i+1)v+u$ gives $Q(x)+DQ_{(i+1)v+u}x$ since the constant term vanishes. This proves the affine linear-part assertion.

For the upper bound center any rational polynomial field at a rational equilibrium. For every integer $k\ge1$ require some integer $l>k$ such that no solution starting in the open ball of radius $1/l$ attains norm strictly above $1/k$. A violation for fixed $k,l$ is computably enumerable. For example use a globally Lipschitz cutoff equal to the field on the ball of radius two and zero outside radius three, interpolating linearly in the radius. Escape is unchanged by continuity up to the first crossing of a slightly larger radius. Rational starts and rational times suffice by continuous dependence. On fixed finite intervals the cutoff flow is computable by Euler approximation with computable global size and Lipschitz bounds (the one-step error is at most the product of these bounds times half the squared step). Strict inequality is thus enumerable. Bounded solutions continue, so the test is equivalent to stability. The quantifiers are $\forall k\,\exists l\,\forall s$ over a decidable stage predicate, as claimed.

