# A fixed number of alternatives and the additive defect

For a finite subset of $\mathbb N$ let $\tau_k$ keep the $k$ largest distinct elements, keeping everything if there are fewer. Fix $k\ge1$. Work on the resulting sets of size at most $k$ with truncated union and sumset, with constants. For a fixed map $f$ on tuples of naturals its independent lift takes all values on the Cartesian product of the input supports. Repeated uses of a set in different slots allow independent choices.

## When can truncation be performed early?

For every $k$ simultaneously, truncating inputs before a lifted operation preserves the truncated output exactly when every one-coordinate section is nondecreasing and has no repeated output except possibly its minimum.

For necessity fix the other arguments by singletons. A descent contradicts the top-one test. If $a<b<c$ give $f(a)<f(b)=f(c)$ on this section, retaining the top two inputs loses $f(a)$ from the output. Conversely discard one input value below $k$ larger ones. Either its value appears among those retained or it is strictly below $k$ distinct retained values. Indeed a repetition among the larger outputs could only occur at the minimum, forcing the discarded output to be the same. Apply this one coordinate at a time, since truncating a union can be done after truncating each part.

For a fixed $k\ge2$ the same necessity holds for polynomial maps taking natural values. Every nonconstant unary section tends to positive infinity. Pad a descent pair by $k-1$ larger inputs with distinct outputs above both, or a plateau triple by $k-2$ such inputs. The lost value is still among the top $k$ untruncated outputs. For $k=1$ monotonicity suffices. Polynomials with nonnegative integer coefficients satisfy the simultaneous criterion since each section is constant or strictly increasing.

## An exact phase diagram

Take any fixed finite list of integer polynomials with nonnegative coefficients and include their truncated lifts. The table concerns equations and named constants, including the empty set.

| Observation | All scalar maps affine | Some scalar map nonlinear |
|---|---|---|
| Fixed top $k$ | NP-complete existentially, decidable first-order theory | Computably enumerable complete |
| All finite alternatives | Computably enumerable complete | Computably enumerable complete |

In all three enumerable-complete cases the full arithmetical hierarchy occurs for alternating blocks ending existentially, with unrestricted truth of the degree of true arithmetic. For the full-support affine case and its expansions use [Arithmetic](Arithmetic.md). Even with extra computable operations the upper bound follows by coding finite sets.

**Affine side.** At fixed $k$ represent each set by a size flag and a sorted list of at most $k$ entries. An operation has a bounded list of candidate values, and Presburger comparisons specify exactly which are retained. Intermediate circuit values can be named by auxiliary lists. This gives first-order decidability and a polynomial-size existential Presburger encoding for existential inputs, hence NP membership by the small-solution theorem for integer linear programming. In truncated union, absorption by a singleton at zero forces a set to be empty or that singleton, since every positive entry would survive. Complementary Boolean variables $U,V$ can be imposed by union equal to $\{0\}$ and sumset empty. Each clause union must equal $\{0\}$. This proves NP-hardness.

**Detecting the scalar obstruction.** For a polynomial $f$ write

$$
D_f(x,y)=f(x+y)-f(x)-f(y)+f(0).
$$

Its vanishing on all natural tuples is equivalent to affineness, by additivity on the coordinate generators and polynomial uniqueness. Suppose it is nonzero. A move $U$ represents $\max(U\cup\{0\})$. Adjoin zero by truncated union. On nonempty sets every lifted monotone polynomial computes the polynomial of these maxima at the largest output. To compare just the maxima add the fixed set $\{0,\ldots,k-1\}$ by truncated sumset to each output. A maximum $m$ gives exactly $\{m,\ldots,m+k-1\}$. Thus scalar addition and polynomial equations are available on a total surjective encoding.

The diagonal $q(t)=f(t,\ldots,t)$ retains degree $d\ge2$ by nonnegative coefficients. Apply $d-2$ successive unit differences to obtain an integer quadratic $Q$. Then

$$
Q(x+y)-Q(x)-Q(y)+Q(0)=cxy
$$

with $c$ a fixed positive integer. Equate this to $cz$, expanding the differences and moving all negative terms across the equality. Only addition, evaluation and constants are used. This gives multiplication and the same DPRM and quantifier transfer as in [Arithmetic](Arithmetic.md).

The two routes to multiplication are independent. At fixed $k$, **all** affine lifts are harmless for decidability. At full support even the original scalar addition with zero defect suffices, because arbitrary finite alternatives can certify computations.

## A single fixed support tensor under two observation rules

Apply top $k$ at every coordinate of a Boolean support tensor with the pins and comparisons of [Tensor](Tensor.md). Truncated tensor evaluation is well defined by the first criterion and consists only of truncated unions and sumsets. Either ordinary inclusion of the retained lists or absorption under truncated union is Presburger definable. Every fixed tensor therefore has decidable first-order theory at every fixed $k$. The same holds if a common finite $k$ is supplied per instance, by constructing that finite translation.

For a tensor failing either support test the exact existential problem is universal. The distinction is that an input bound on $k$ gives a finite description length per variable in the Presburger translation. An unbounded existential choice of a finite support can depend on the computation being certified. Truncating the results of individual operations can also create false positives, so this argument gives no convergence test by successively raising $k$.