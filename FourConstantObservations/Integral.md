# Positive analytic integrals for elementary real numbers

A real number $a$ is **elementary-time approximable** if, on input $n$ in unary, a deterministic machine returns a rational within $2^{-n}$ of $a$ in time bounded by a fixed-height tower of twos over a polynomial in $n+1$. The height and polynomial may depend on $a$. Write $E_0(x)=x$ and $E_{j+1}(x)=2^{E_j(x)}$.

We give an exact integral representation for this class and apply it to four constants. In particular the square-lattice site threshold has a one-variable, strictly positive, everywhere real-analytic integrand on the integration ray. The formula has no floor, branches, variable-length sums or oracle calls. Its finite description can be enormous.

## Characterization

Use expressions in one real variable built from rational constants by arithmetic, $\exp,\log,\sin,\cos,\arctan$. Square roots of strictly positive expressions use $\exp(\tfrac12\log x)$ and $\pi=4\arctan(1)$. Require all operations to be defined for $t\ge0$. Require also that on $[0,N]$ all intermediate magnitudes, reciprocals of divisors and reciprocals of log arguments are bounded by $E_h(P(N+1))$ for some fixed $h$ and positive integer polynomial $P$. This last condition controls the precision needed for evaluation.

**Theorem.** A positive real $a$ is elementary-time approximable if and only if
$$
 a=\int_0^\infty F(t)\,dt
$$
for such an expression with $0<F(t)\le C2^{-t}$ for some constant $C$.

This identifies a precise limitation of the representation. It is available throughout an entire complexity class. It gives no membership assertion for the much more restrictive periods of Kontsevich and Zagier. For background on elementary rational approximation see [Yoshinaga](https://arxiv.org/abs/0805.0349).

### Reading the integral

Choose an integer above $C$. The tail past $N=n+O(1)$ is at most $2^{-n-2}$ with the constant chosen sufficiently large. On $[0,N]$ the chain rule bounds the derivative by a fixed polynomial in the intermediate bound $H\ge2$. Indeed $\exp$ has its output as derivative, logarithm uses a controlled reciprocal, and the trigonometric and arctangent derivatives have magnitude at most one. Thus a uniform rational mesh with an elementary number of intervals suffices for Riemann error $2^{-n-2}$.

At each mesh point the value can be computed within $2^{-n-2}/N$ in elementary time. For detail, rounding each gate to $b$ binary fractional bits propagates at worst a fixed power of $H$ times $2^{-b}$, taking $b$ large enough to keep input errors below $1/(2H)$. This follows by the mean-value theorem on the resulting neighborhoods, using $2H$ for enlarged reciprocal bounds and $eH$ for enlarged exponential bounds. One may take $b$ polynomial in $H+n$. For the exponential, sine and cosine, Taylor truncation at degree $O(H+b+1)$ with a sufficiently large absolute constant suffices by the factorial remainder bound. For logarithm use twice the series for $\operatorname{arctanh}((x-1)/(x+1))$, whose argument has magnitude at most $1-c/H$ for an absolute $c>0$. For arctangent use its alternating series on $[-1,1]$ and the reciprocal identity outside, computing $\pi$ by the same series at one. Even $2^{O(b)}$ terms are affordable here. Rational intermediate bit lengths under these direct finite summations remain elementary. The bound is existential in the constants of the given expression.

### Preparing the arithmetic input

It suffices after a positive rational rescaling to treat $1/4\le a\le6$. Given approximants $r_n$ with error at most $2^{-n}$, let
$$
 l_n=\max\big(\{1/4\}\cup\{r_j-2^{-j}:0\le j\le n\}\big).
$$
Then $l_n$ increases weakly to $a$ and $a-l_n=O(2^{-n})$. More generally any elementary-time rational sequence with these properties and $1/4\le l_n\le6$ works. Put $c=1/16$ and write $l_n-c=A(n)/D(n)$ with natural numbers $A,D$, $D\ge1$.

By the arithmetic basis theorem of [Mazzanti](https://onlinelibrary.wiley.com/doi/abs/10.1002/1521-3870%28200201%2948%3A1%3C93%3A%3AAID-MALQ93%3E3.0.CO%3B2-8), elementary natural number functions have fixed arithmetic terms. See also [Prunescu and Shunia, section 1](https://arxiv.org/pdf/2412.14594). A direct implementation is given below so the description does not depend on a choice of abstract basis. Use integer constants, addition, subtraction, multiplication, $2^x$, integer quotient with positive divisor, and optionally $\log_2$ of a positive power of two. Allow exact real division at the final gate.

### Removing all discrete operations

Fix this finite list of $g\ge1$ gates, including the final division. Let an integer $K$ exceed the absolute values of all its integer constants. For $t\ge0$ set
$$
 M_0=K+2^{t+40},\qquad M_{j+1}=2^{M_j^2},\qquad
 M=M_{g+1},\quad \epsilon=M^{-20(g+2)} .
$$
All the repetitions here and in the gate substitutions below have fixed lengths independent of $t$. Use
$$
 R_\epsilon(x)=\frac{x+\sqrt{x^2+\epsilon^2}}2+\epsilon,\qquad
 L_\epsilon(x)=x-\tfrac12+\frac1\pi\arctan
 \frac{\sin(2\pi x)}{1+\epsilon-\cos(2\pi x)}.
$$

Evaluate the list on input $L_\epsilon(t)$. Replace each integer quotient $u\div v$ by
$$
 L_\epsilon\big((u+1/2)/R_\epsilon(v)\big).
$$
Guard ordinary divisors and log arguments by $R_\epsilon$ as well. Keep the other gates unchanged. With output $Y(t)$ put
$$
 Q(t)=R_\epsilon(Y(t))-R_\epsilon(Y(t)-8),\qquad w(t)=1-\cos(2\pi t).
$$
At fixed $t$ the same smoothing parameter is used in all replacements. These functions are analytic at every $t\ge0$ with $0<Q(t)<8$ by $0<R_\epsilon'<1$. All intermediate bounds required in the theorem hold. In fact $R_\epsilon\ge\epsilon$, the arctangent denominator is at least $\epsilon$, and the square-root argument is at least $\epsilon^2$. Bounding the remaining fixed number of gates successively requires only a fixed number of additional exponentials.

**Uniform weighted estimate.** For $n=\lfloor t\rfloor$,
$$
 |w(t)Q(t)-w(t)(l_n-c)|\le 2^{-t-12}. \tag{1}
$$

Here is a stability proof. At distance $d>0$ from the nearest integer, $L_0(x)=\lfloor x\rfloor$ by the cotangent identity with principal arctangent. The derivative of its arctangent term with respect to the smoothing parameter has magnitude at most $1/(2\pi|\sin(\pi x)|)\le1/d$. Thus the error at parameter $\epsilon$ is at most $\epsilon/d$. Also $R_\epsilon$ differs from the positive part by at most $2\epsilon$.

Outside the region $\operatorname{dist}(t,\mathbb Z)<2^{-t-20}$ the input error is at most $M\epsilon$. Every exact gate magnitude is at most $M$ by induction using the tower definition. Including the input, after gate $j$ the largest error is at most $M^{2+6j}\epsilon$. To verify the induction let $E$ be the preceding bound, so $E<M^{-12}$. Addition, subtraction and multiplication cost at most $4ME$ in absolute error. A base-two exponential costs at most $2ME$ since its exact output is bounded by $M$. A guarded positive argument differs by at most $3E$ and remains above $1/2$ for exact arguments at least one. Thus base-two logarithms cost at most $10E$ and divisions including the shifted numerator cost at most $20ME$. For an integer quotient the exact shifted ratio has distance at least $1/(2v)\ge1/(2M)$ from the integers. The perturbed ratio stays in the same unit interval at distance at least $1/(4M)$ from its endpoints. Applying $L_\epsilon$ costs only $4M\epsilon$ from the desired integer. This proves the induction. Final clipping differs from exact clipping by at most $4\epsilon$ and exact clipping is 1-Lipschitz. Since $M\ge2^{t+40}$ and $w\le2$, this gives (1) outside the exceptional region. Inside, $w(t)\le2\pi^2\,2^{-2t-40}$ and both clipped and desired outputs lie in $[0,8]$, proving (1) there too.

### A positive integrand

Define
$$
 B(t)=w(t)Q(t)+c(1-2^{-t}),\qquad
 \boxed{F(t)=B(t+1)-B(t)+(\log 2)2^{-t}B(2^{-t})}.
$$
The first difference has main part
$$
 w(t)(l_{n+1}-l_n)+c2^{-t-1}.
$$
The error by (1) is at most $3\cdot2^{-t-13}$, less than the positive second term. The remaining summand of $F$ is nonnegative. Since $l_{n+1}-l_n=O(2^{-n})$ and $B$ is bounded, $F=O(2^{-t})$.

The last summand integrates to $\int_0^1 B(u)\,du$. Integrating the first difference through $T$ leaves $\int_T^{T+1} B(u)\,du-\int_0^1 B(u)\,du$. On the moving unit interval (1) gives uniform convergence of the difference between $B(u)$ and $w(u)(a-c)+c$ to zero. The periodic weight has mean one, proving the theorem.

For any integer $N\ge0$ the tail lies within $2^{-N-12}$ of
$$
 a-l_N+\frac{c\,2^{-N-1}}{\log 2}+\int_0^{2^{-N}}B(u)\,du.
$$
The last integral is between zero and $17\cdot2^{-N}$. A finite upper certificate for $a$ therefore suffices to bound the integration error without knowing any asymptotic constant.

## Constructing the finite list

Here are compilation details for readers who want an explicit recipe starting from a deterministic finite algorithm. They adapt the earlier square crossing quadrature's history counting construction and the arithmetic counting method of [Prunescu and Sauras-Altuzarra](https://arxiv.org/abs/2407.12928). A full computation must be counted exactly once. Counting arbitrary partial witnesses could change the answer.

### Packed histories

Use a single-tape deterministic machine on a half-line with a stationary halting configuration and binary output in a designated track, low bit first, with unused positions zero. Polynomial simulation overhead is absorbed by increasing the fixed tower bound $T=T(n)\ge n+2$ for the running time. Use a width $W=T+n+3$ and $T+1$ rows. A tape letter includes any head and state, and each next letter depends on three adjacent old letters with a fixed exterior symbol at the boundary. Arbitrary choices on illegal triples are harmless. The right boundary is never reached by a legal computation. The first row is the prescribed unary input with a tagged start and blank suffix. One may put the head in cell zero followed by $n$ ones.

Allocate $H=W(T+1)$ bits per letter, one plane of bits per alphabet letter, in row-major order. For alphabet size $s$ use $D=sH$, $P=2^D$, $Z=2^{D+1}$, $b=2Z$, and
$$
 G(x,m)=\frac{x^m-1}{x-1},\qquad R=G(b,P),\qquad
 X=\left.x\frac{\partial}{\partial x}G(x,P)\right|_{x=b}.
$$
The last operation means differentiate the displayed quotient once symbolically. Its base-$b$ digits are all candidates $0,\ldots,P-1$ in order. All variable powers in these geometric masks have base a known power of two. Quotients in their expansions are exact integer quotients.

To read plane $j$ shift right $jH$ and mask by $(2^H-1)R$. Each plane now occupies the low $H$ bits of every record. Use AND, OR and exclusive OR as expanded below. For each letter mark the cells where the required plane disagrees with its predicted value. On row zero use the unary prefix and blank masks formed from shifts and $2^n-1$. On later rows apply the finite truth table to the preceding row. In detail, shift each plane left $W$ to align the center predecessor, retaining just rows one through $T$ by masking. For the other two inputs first clear the last or first column respectively, then shift by $W+1$ or $W-1$ and mask as before. Column zero has mask $G(2^W,T+1)R$ and other columns are its shifts. Add the exterior letter on the missing predecessor positions. Discard the last row before these left shifts to prevent overflow. The truth table is the union of triple intersections predicting each letter. Thus the predicted first row is one-hot and equality forces the next row to be one-hot by induction. No separate validity promise is needed.

Let $e$ be the union of all discrepancy planes. The flags
$$
 V=R-\big(((e+(Z-1)R)\mathbin{\mathrm{AND}} (ZR))\div Z\big)
$$
are one exactly on valid records since $0\le e_i<Z$ in each digit. Determinism leaves exactly one such record. Union the output-one letter planes, shift right $TW$, and mask by $(2^W-1)V$. Reducing modulo $b-1$ now yields the single binary output. The same recipe applies separately to numerator and denominator.

### Bit operations from arithmetic

For nonnegative $x,y$ write $t=x+y+2$ and $D_0=2^t$. The bitwise AND is the number of solutions to
$$
 x=(2a+1)2^i+r,\quad r+r'=2^i-1,\qquad
 y=(2b+1)2^i+s,\quad s+s'=2^i-1,\qquad
 v+v'=2^i-1
$$
for $0\le i<t$ and the other eight variables in $[0,D_0)$. Indeed the first four equalities pick out two set bits uniquely, and the last weights their intersection by $2^i$. OR and exclusive OR are $x+y$ minus respectively one and two times AND.

Let $p$ be the sum of the five squared residuals, $h=8t+10$, so $0\le p<2^h$. For the mixed-radix index $e$ of each tuple, $i$ least significant, form $S=\sum p2^{2he}$. This is a fixed arithmetic expression. Expand the squares and separate the variables. A variable $z$ of radix $m$ and stride $c$ with factor $z^j2^{fz}$ contributes
$$
 \left.(X\,\partial_X)^j G(X,m)\right|_{X=2^{2hc+f}},\qquad 0\le j\le2 .
$$
Expand derivatives symbolically as rational expressions with a single exact quotient, separating sign if necessary. The answer is
$$
 tD_0^8-\operatorname{wt}((2^h-1)S)/h,
$$
where $\operatorname{wt}$ counts set bits. For $p>0$ the product $(2^h-1)p$ occupies two complementary $h$-bit words. Zero contributes nothing.

For $m\ge0$ put $b=2^{2m+1}$. Then
$$
 C=\big((1+b)^{2m}\div b^m\big)\bmod b=\binom{2m}{m},\qquad
 \operatorname{wt}(m)=\log_2\gcd(2^{2m},C).
$$
The coefficient identity has no carries and the valuation identity follows from counting factors of two in factorials. The non-power-of-two base in $(1+b)^{2m}$ can be handled by allowing an additional gate $x^y$ on positive integer bases and nonnegative exponents, implemented as $\exp(y\log R_\epsilon(x))$. For the stability induction the perturbed exponent of $\exp$ differs by at most $20ME$, so the output error is at most $60M^2E<M^6E$. The exact magnitude still fits the next tower level. Finally for $a,b>0$ put $U=2^{ab+1}$. The expression
$$
 \big(G(U^b,a)G(U^a,b)\div U^{(a-1)b}\big)\bmod U
$$
counts pairs $0\le i<a,0\le j<b$ with $bi+aj=(a-1)b$. These correspond to multiples of $a/\gcd(a,b)$ in $[0,a)$, giving the gcd without carries. This completes the finite recipe.

## Four arithmetic inputs

We specify monotone lower sequences independently of any unknown constant. At stage $j=0,1,\ldots$ take the indicated rational lower value. Let $l_n$ be the maximum of $1/4$ and all values through stage $n$. A rescaling is unnecessary. This procedure and the displayed gate substitutions specify an integral for each target. Different deterministic implementations give the same integral value. These are representation results for the four exact-value questions in the [Atlas data](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They do not assert that the questions have been adjudicated or that a shorter evaluation exists.

### Square-lattice site percolation

Write $H_m(p)$ for the occupied horizontal crossing probability of the vertex square $[0,m]^2$. Use the nearest-neighbor graph and its matching graph with both diagonals, starred below. Pixel duality gives $H_m^*(1-p)=1-H_m(p)$ by rotation. The two critical probabilities sum to one. We use the critical fixed-aspect crossing bounds on the matching pair from [Zeng, sections 2–4](https://arxiv.org/pdf/1309.2273).

At stage $j$ take $m=2^{2^{j+1}}$ and $\delta=1/(512(m+1)^2)$. The lower value is the largest $k/m$ with $H_m(k/m)<\delta$. The smallest $k/m$ with $1-H_m(k/m)<\delta$ gives an upper value. Both are obtained by enumerating all subsets of the square and summing their product probabilities exactly.

For either graph let $f_r$ be the origin-to-sup-radius-$r$ probability. Then
$$
 f_m\le8(m+1)H_m,\qquad f_{3m+1}\le8(2m+1)f_m^2.
$$
For a first hit on the right side, keep the part from the last visit to abscissa zero. It crosses one of $m+1$ translated squares horizontally if its vertical span is at most $m$, and contains a vertical crossing of one of them otherwise. Rotate for the other sides. For the second inequality sum over the shell of radius $2m+1$, where a visited vertex and the origin both need arms in disjoint radius-$m$ boxes. Hence $g_m=64(m+1)f_m$ satisfies $g_{3m+1}\le(3/4)g_m^2$. If $H_m<\delta$ then $g_m<1$, excluding percolation. Matching gives the other side of the claimed enclosure.

At criticality $f_r\le Cr^{-\eta}$ for some common $0<\eta<1$. Indeed the critical crossing bounds and positive association give a fixed positive chance of a surrounding opposite-color barrier from four long crossings in the side strips of a square annulus of radii $r,2r$. Adjacent crossings meet in a corner square, with crossed matching diagonals also connected through their endpoints. A nearest-neighbor path cannot cross a matching edge in its interior. Taking independent annuli with radii growing by factors of four gives the estimate.

Below criticality explore all occupied components meeting a uniform random column, querying their neighboring sites as necessary. This decides crossing. At column distance $s\ge2$ a queried site must have a neighbor with an occupied arm of radius $s-1$. The maximum query probability is at most $(3+16\sum_{r\le m} f_r)/(m+1)=O(m^{-\eta})$. By the decision-tree inequality and differentiation,
$$
 H_m(1-H_m)\le C' m^{-\eta}p(1-p)H_m'(p).
$$
Indeed replace queried bits in order by independent copies while following the original transcript. Given the transcript the final hybrid has product law independent of the answer. Before each replacement given the past the hybrid still has product law, so a change costs $2p(1-p)$ times the pivotal probability of the chosen bit. Sum and differentiate in separate parameters. Integrating the log odds from below to criticality, where the odds are uniformly bounded, gives $H_m(p)\le C''\exp(-c' m^\eta(p_c-p))$. Applying the same calculation on the matching graph controls the opposite tail. Thus the interval width is $O(m^{-\eta}\log m+1/m)=O(2^{-j})$ at the stated scales. No unknown parameter enters the algorithm. The union bound over self-avoiding paths gives $p_c\ge1/3$.

This input adapts *A single smooth quadrature for the square-lattice site threshold*. For a distinct expansion through finite animals see [Zhang and Yang](https://hexagonmath.org/2612.02114v1). The analytic construction above removes the piecewise operations and makes the final integrand positive.

### The square and simple cubic walk constants

For $d=2,3$, let $c_m$ count rooted nearest-neighbor self-avoiding walks of length $m$ and $b_m$ those whose first coordinate is strictly above the start after time zero and ends at a maximum. Use $m=2^{2j+4}$. Take $b_m^{1/m}$ rounded down to the mesh $2^{-j}$ by integer power comparisons. Concatenating bridges and splitting unrestricted walks give
$$
 b_m^{1/m}\le\mu_d\le c_m^{1/m}.
$$
Here $\mu_d\in[1,2d]$ exists by submultiplicativity. We recall the [Hammersley–Welsh unfolding argument](https://www.claymath.org/library/proceedings/cmip015c.pdf) to check the rate at every stage.

For walks strictly in the positive half-space after the start, cut at the last maximum of the first coordinate, then the last minimum of the suffix, alternating until done. The spans are strictly decreasing positive integers by the strict start and last-extreme rule. Reflect the negative-going pieces in the first coordinate to concatenate bridges. Given the span list one recovers all cuts as last visits to the corresponding cumulative levels. For length $k$ the number of lists is at most $\exp(tk)\prod_{s\ge1}(1+e^{-ts})\le\exp(tk+1/t)$ for every $t>0$. A general length-$k$ walk splits at its first minimum into a reversed strict half-space prefix and a weak half-space suffix. Prepending a positive step to the latter makes it strict. Unfold both, record the split time, and concatenate. Taking $t=(k+1)^{-1/2}$ gives
$$
 c_k\le(k+1)e^{3\sqrt{k+1}} b_{k+1}.
$$
Since $c_m\le2d\, c_{m-1}$ the logarithmic gap is $O(m^{-1/2})$. Both counts can be obtained by direct word enumeration.

### Real Grothendieck constant

For a nonzero finite real matrix let $S,V$ be its sign and real unit-vector maxima. Negating one side absorbs absolute values. The supremum $K$ of $V/S$ lies between one and two. For the upper bound expand $\sin(\pi t/4)$ into tensor powers, splitting absolute coefficients by square roots with signs on one side. Their absolute sum is $\sinh(\pi/4)<1$, allowing orthogonal padding to unit length. A common random hyperplane gives expected sign product $2\arcsin(\sin(\pi t/4))/\pi=t/2$.

At stage $j$ take $d=2^{j+4}$ and list every vector of the Euclidean unit ball in $d$ dimensions with entries in $d^{-2}\mathbb Z$. Call them $x_1,\ldots,x_N$. Use the rational number
$$
 L_d=\max\left\{\sum_{i,k}a_{ik}\langle x_i,x_k\rangle:
 \sum_{i,k}a_{ik}s_i t_k\le1\ \text{for all }s,t\in\{-1,1\}^N\right\}.
$$
Every entry is bounded by one by averaging the signed score against $s_i t_k$, so one can enumerate the vertices by solving all nonsingular systems of $N^2$ active inequalities and checking feasibility. Orthogonal padding gives $L_d\le K$.

For the reverse approximation fix maximizing unit vectors for any matrix in their finite span. For a standard Gaussian matrix $G$ with $d$ rows put $Z_u=Gu$, $F_u=Z_u/\|Z_u\|$ and $c=\mathbb E\|Z_u\|/d$. By Gaussian regression $F_u-cZ_u$ is orthogonal in vector $L^2$ to every $Z_v$. Its squared norm is $1-w$, where $w=dc^2\ge1-1/d$ by the radial identity $\mathbb E R=(d-1)\mathbb E(1/R)$ and Cauchy–Schwarz. The expected score of the normalized vectors is at least $wV-(1-w)V$, using the unrestricted bound for the normalized residuals. Thus some dimension-$d$ choice scores at least $(1-2/d)V$.

Round every coordinate towards zero to the specified grid. Each vector changes by at most $d^{-3/2}$. Replacing one side at a time loses at most $d^{-3/2}V$ per side by normalizing the differences to the unit ball and padding. This estimate avoids any sum of absolute matrix entries. Group rows and columns with the same rounded vector, filling unused positions by zeros. The sign optimum cannot increase because the signs now have to agree within each group. Divide by the original $S$ to obtain a feasible matrix. Consequently $L_d\ge(1-2/d-2d^{-3/2})K$. For earlier approximation algorithms see [Raghavendra and Steurer](https://www.dsteurer.org/paper/grothendieck.pdf).

All four enumerations have elementary time bounds. For the largest square the number of sites is a fixed-height tower and the number of subsets adds just one exponential. Walk enumeration uses at most $(2d)^m$ words. The grid size is at most $(2d^2+1)^d$ and vertex enumeration uses at most $(4^N)^{N^2}$ systems with elementary bit sizes by the determinant formula. Rational comparisons and finite prefix maxima preserve these bounds. Thus the arithmetic inputs satisfy every hypothesis of the construction.

### Finite checks

[The check program](IntegralChecks.py) tests a two-cell, two-letter example with three rows. It enumerates all 256 local Boolean rules on triples and all four starting words, verifying uniqueness of the packed history and agreement with direct updating. It also checks the gcd and bit-count formulas on small inputs and tests the smoothed quotient numerically at a moderate smoothing parameter. These are finite checks of the ingredients. They do not evaluate the four full integrals.
