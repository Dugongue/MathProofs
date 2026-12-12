# Differentiation alone gives analytically complete Diophantine solvability on entire Hurwitz functions

Let $E$ be the ring of entire functions $f$ on $\mathbb C$ with $f^{(n)}(0)\in\mathbb Z$ for all $n\ge0$, and let $D$ be ordinary differentiation.

**Unconditional written theorem.** Solvability of finite systems of equations over $(E,+,\cdot,0,1,D)$ is $\Sigma^1_1$-complete under computable many-one reductions. One fixed equation with a nonnegative integer input suffices. Only first derivatives of individual unknowns are needed. No function or evaluation map is named.

The [construction with $f'(3X)$](../OneOperatorOnEntireHurwitzFunctions/README.md) uses dilation to connect successive samples. To obtain the result for ordinary differentiation we enforce comparisons of adjacent samples using primitives of squares. The analytic step is an interpolation theorem with exact real integrals and simultaneous integrality of all derivatives at zero.

## Interpolating strictly increasing samples

Write $t_n=(n+1/2)\pi$ for $n\in\mathbb Z$.

**Lemma.** Suppose $b_n$ is any strictly increasing two-sided sequence of real numbers, and $b_{-1}<c<b_0$ for an integer $c$. Then there are $L,G\in E$ with $L(0)=c$, $DL=G^2$ and $L(t_n)=b_n$ for every $n$.

Insert $0$ into the ordered sequence of sample points with value $c$. It suffices to prescribe the integral of $G^2$ over each resulting consecutive interval to equal the corresponding positive increment. Integration with initial value $c$ then gives $L\in E$.

We first prove a finite correction assertion. Consider finitely many of these compact intervals $I_i$, each contained in one closed half-axis, and let $r_i$ be its endpoint farthest from zero. Those endpoints are distinct and nonzero. Let $g$ be a continuous real function on their union, nonzero at each $r_i$, with the required square integrals. Fix a closed complex disk centered at zero and containing the intervals. Any $f\in E$ sufficiently close to $g$ on the **real intervals** can be corrected to have exactly those integrals by a change arbitrarily small on the disk. The required closeness may depend on the specified disk error and on $g$.

Indeed with $l$ intervals, correct by a polynomial in the monomials $X^{2m+j}$ for $0\le j<l$. At a current function $f$ the derivative of the square-integral vector with respect to their ordinary coefficients is
$$
J_{ij}=2\int_{I_i} f(x)x^{2m+j}\,dx .
$$
Multiply row $i$ by $(2m+1)/(2|r_i|^{2m+1})$. At $g$ the result converges to $g(r_i)r_i^j$ since the normalized even powers concentrate at $r_i$. Explicitly the normalized mass tends to one, while on every subinterval bounded away from $r_i$ it tends to zero. The limiting matrix is invertible by Vandermonde. Perturbing $g$ uniformly by $\eta$ changes the scaled entries by at most $\eta\max(1,|r_i|^{l-1})$. Thus on a fixed neighborhood of $g$ and for all large $m$ the unscaled inverse has norm at most $C^m$ for a fixed $C>1$.

Suppose the current errors are at most $1/m!$. Solve the linearized correction exactly over $\mathbb R$, then round each ordinary coefficient to a nearest multiple of $1/(2m+j)!$. The resulting correction is in $E$ and has disk norm at most $C_1^m/m!$ for a fixed $C_1$. The new errors are bounded by
$$
\frac{C_2^m}{(2m)!}+\frac{C_2^m}{(m!)^2}
\ \le\ \frac{1}{(m+1)!}
$$
for all sufficiently large $m$. The first term bounds the linear effect of rounding on the fixed intervals and the second bounds the integral of the squared correction. Choose the starting $m$ so large that the sum of the disk changes fits the desired tolerance and stays inside the real neighborhood. Initial uniform closeness gives the first error bound. Iterate with $m$ increasing by one. The limit is entire because the same coefficient estimates give summable changes on **every** fixed larger disk, with a correspondingly larger exponential constant. All derivatives at zero are integral since the corrections have increasing order. The limiting integrals are exact. This proves the correction assertion.

Now enlarge symmetric intervals successively, adding one interval at each end. Assume that an entire $G_0\in E$ already realizes the earlier increments and is nonzero at their outer endpoints. Keep it unchanged on the closed complex disk whose radius is the current outer sample radius. Extend its real restriction continuously to the two added intervals with the prescribed positive square integrals and nonzero new outer endpoint values. This is possible by joining the old value to zero in a sufficiently short segment and then scaling a continuous function on the rest ending in a nonzero value. At the first stage use the zero function near the origin, then scale on the remaining parts of the two half intervals.

Approximate the resulting function on the disk with the two real segments attached, using elements of $E$. In detail, subtract $G_0$, divide the difference by $X^M$ for a large integer $M$, and approximate by a polynomial by [Mergelyan's theorem](https://encyclopediaofmath.org/wiki/Mergelyan_theorem). The compact set has connected complement, and the difference is zero on the disk or near zero at the initial stage. Symmetrize to obtain real coefficients. Multiply back by $X^M$ and round every ordinary coefficient of degree $j\ge M$ to a multiple of $1/j!$. On a compact set of radius $R$ the rounding error is bounded by $\sum_{j\ge M} R^j/j!$, arbitrarily small by the initial choice of $M$. Thus the approximation can be arbitrarily good both on the old disk and on all real intervals.

Apply the finite correction assertion to all the intervals now present, using the extended real function as $g$ and the enlarged disk. Require the change small enough to keep the new endpoint values nonzero. The previous disk can be disturbed by an arbitrarily small amount throughout this step. Taking summable tolerances gives a locally uniform entire limit $G$. Its derivatives at zero are limits of integers and hence integers. Every fixed interval has the prescribed integral at every sufficiently late stage, so also in the limit. This proves the lemma.

## Integer-valued data at the zeros of cosine

By the [Diophantine evaluation ideal](../EntireHurwitzEvaluationIdeal/README.md), zero constant coefficient is a positive existential condition in $E$. Thus $DX=1$, $X(0)=0$ specifies the coordinate. For $f(0)=0$ the pair $\sin f,\cos f$ is specified by the first-order differential equations and initial values
$$
DS=C Df,\quad DC=-S Df,\quad S(0)=0,\quad C(0)=1 .
$$
Composition at zero constant term preserves integral derivatives. Use $M=\cos X$. Congruence modulo $ME$ is exactly equality at all $t_n$, by simplicity of its zeros and $M(0)=1$. Arbitrary real values on this set can be interpolated by a function of $E$ vanishing at zero, as in the [interpolation argument](../OneOperatorOnEntireHurwitzFunctions/README.md). In brief take a real entire interpolant, divide it formally by $M$, round each derivative coefficient to an integer and subtract $M$ times the bounded rounding errors from the original interpolant. This preserves the samples and makes all derivatives integral. A constant multiple of $M$ adjusts the value at zero.

All congruences below are modulo $ME$. Say that a specified list of sample values is increasing when we impose the existence of $L,G\in E$ with $DL=G^2$ and $L$ taking those values by congruence. This forces nondecreasing values. In constructing witnesses we use strictly increasing values with an integer strictly between the two central ones, so the lemma applies.

Impose
$$
H(0)=0,\qquad \sin H\equiv0,\qquad H R^2\equiv1,
\qquad 4X^2-H^2\equiv T^2,
$$
and require both $X+2H$ and $X-2H$ to have increasing samples. All values of $H$ on the sample set are positive multiples of $\pi$. The first positive sample must be $\pi$ by the bound. The two monotonicity tests force successive values to differ by at most $\pi/2$. Thus $H(t_n)=\pi$ everywhere. Conversely these data exist by ordinary interpolation and the lemma, since the target sequences $t_n\pm2\pi$ each have an integer strictly between their central values.

Use functions $F$ with $F(0)=0$ and $\sin F\equiv0$ to represent arbitrary integer sequences $F(t_n)/H(t_n)$. On these sequences we can impose any fixed computably enumerable predicate pointwise. Use [MRDP](https://www.logicmatters.net/resources/pdfs/MRDP.pdf) with integer witnesses and homogenize by $H$ to remove the denominators. Each integer witness sequence can be chosen pointwise and interpolated using the same sine condition. The index $n$ itself is represented by a function $N$ with $2N\equiv2X-H$. Rational functions of these integer samples with nonvanishing denominators can be used as real sample targets for monotonicity by clearing denominators. Conditions on nonnegative indices alone can be imposed using a sequence taking value $1$ for $n\ge0$ and $0$ otherwise, defined by its recursive graph, and multiplying the sample equation by that selector.

## Forcing a shift on unbounded data

Let $A_n,B_n$ be two sequences of nonnegative integers on $n\ge0$ represented as above. We show how to enforce
$$
B_n=A_{n+1}\qquad(n\ge0)
$$
with a fixed number of differential equations. The magnitudes and jumps of these integers are unrestricted.

Put
$$
r(a)=1-\frac1{a+1},\qquad
\varepsilon(a)=\frac1{4(a+1)(a+2)}.
$$
For distinct nonnegative integers $a,b$ we have
$|r(a)-r(b)|>\varepsilon(a)+\varepsilon(b)$,
as follows from the consecutive gaps of $r$.

For each $s=0,1$ write $n-s=2k+d$ with $d\in\{0,1\}$. Set $a=B_n$ if $d=0$ and $a=A_n$ if $d=1$. All these integer choices are pointwise recursive. Require increasing samples for both signs in
$$
20+10k\ \pm r(a)+(2d-1)\varepsilon(a)
\qquad (n\ge0).
$$
Use no target constraints at negative indices. Within a pair $d=0,1$ of a common block $k$, the two inequalities imply
$$
|r(B_n)-r(A_{n+1})|
 \le \varepsilon(B_n)+\varepsilon(A_{n+1}),
$$
forcing equality. The two offsets cover all consecutive pairs starting at nonnegative indices.

Conversely, if the required equalities hold, both sequences increase strictly inside each complete block by the positive slack. Across blocks the jump of ten dominates all bounded corrections. This holds also for the initial incomplete block when $s=1$. Every specified sample is positive. Assign the negative-index samples the values $t_n$, so zero lies between the central ones. The lemma supplies both monotonicity witnesses for each offset. This establishes the exact shift relation.

## The reduction

Take a fixed uniformly recursive family of trees on finite sequences of natural numbers with [infinite-branch problem $\Sigma^1_1$-complete](https://etheses.whiterose.ac.uk/id/eprint/26051/1/DRAFT-MC.pdf#page=58). For the input $e$, impose at each nonnegative index that $A_n,B_n$ code nodes of tree $e$ with the second an immediate successor of the first. This is a fixed recursive predicate with $e$ an integer input. Add the shift constraints just proved.

Every solution gives an infinite chain of immediate successors and hence a branch. Conversely a branch supplies the two integer sequences. All pointwise witnesses are available by interpolation, and all monotonicity witnesses by the lemma. Every relation used is an existential system of equations in the indicated language. Introducing intermediate variables keeps differentiation confined to individual unknowns. A sum of squares combines the equations into one since every function is real on the real axis and the identity theorem applies.

Finally functions of $E$ are coded by sequences of integer derivatives at zero with an arithmetical entire-convergence condition. Differentiation is shift of the sequence, and ring operations are arithmetical. Existential solvability is therefore in $\Sigma^1_1$, completing the proof.
