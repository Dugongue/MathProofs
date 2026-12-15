# Arithmetic bounds from perfect graph substitution

We give a class where three general questions have negative answers and the first improvement over one use has a sharp worst-case time scale. The class contains the algebraic realizations and the long delays in this collection. All logarithms in estimates are natural.

## 1. The class and the results

Begin with one vertex and the symplectic pair $G,H$ of the [mixed-power proof](Capacities.md). Allow arbitrary repetitions of the following operations.

* Take a strong product.
* For a nonempty perfect graph $B$, replace each vertex $i$ by a previously constructed graph $F_i$. Keep its internal edges. Join two different blocks completely exactly when their vertices in $B$ are adjacent.

This allows arbitrary disjoint unions, joins, and universal padding. A perfect graph has chromatic number equal to clique number on every induced subgraph. We call the resulting class $\mathcal C$.

**Theorem.** Write $T=\Theta(F)$ for a graph in $\mathcal C$ and $D=1+\log T$.

1. $T$ is algebraic of degree $O(D)$ and is a root of a nonzero integer polynomial of degree $O(D)$ with coefficients of magnitude at most $\exp(O(D^2))$.
2. Up to any capacity bound $T\ge 2$ there are at most $\exp(O(D^2))$ distinct values, regardless of graph order. For rational values the reduced denominator is at most $\exp(O(D^2))$. Both orders in the exponent are sharp.
3. For graphs of order at most $N$, one independence number at a sufficiently large prescribed power $\exp(O((1+\log N)^3))$ determines the exact capacity within the class. Under a rationality promise a power $\exp(O((1+\log N)^2))$ suffices. Given also $\alpha_1$, this shorter bound suffices for deciding whether any strict improvement over one use exists, even without the rationality promise. For the last two problems even the entire prefix of length $\exp(c\log^2 N)$ is insufficient for some absolute $c>0$.

In particular the class contains no transcendental values, no reduced denominator exponential in graph order, and only finitely many rational capacities in each bounded interval. By the [algebraic realization](Algebraic.md), it nevertheless represents **every** real algebraic number up to addition of a sufficiently large integer. The bounded-interval restriction rules out a uniform threshold inside this class.

## 2. A one-variable formula

Associate a positive function on $[7,9]$ to each expression. Start with $1,x,63/x$ respectively. Multiply functions for strong products. At substitution use

$$
f_B(x)=\max_{S\ {\rm independent\ in}\ B}\sum_{i\in S} f_i(x).
$$

The claim is

$$
\Theta(F)=\min_{7\le x\le9}f_F(x).
$$

We include a direct proof giving a rate at finite lengths. For general background on spectral minimization see [Zuiddam](https://arxiv.org/abs/1807.00169) and [Vrana](https://arxiv.org/abs/1903.01857).

**Upper bound.** Fix $x$ and consider any code in the expression. Independently at every substitution node select a random clique of the template such that vertex $i$ belongs with probability $f_i(x)/f_B(x)$. Such a distribution exists by the [stable set polytope characterization of perfect graphs](https://web.math.princeton.edu/~pds/papers/perfectprogress/paper.pdf) applied to the complement, also perfect. Indeed the nonnegative inclusion vector sums to at most one on each independent set of $B$. The empty clique is allowed.

Unfold the expression as a tree, giving distinct copies to repeated subexpressions. A letter chooses one child at each visited substitution and both children at each visited product. Retain it if every choice at a visited substitution belongs to the selected clique there. If it visits $g$ leaves of type $G$ and $h$ of type $H$, its probability of retention is

$$
\frac{x^g(63/x)^h}{f_F(x)}
$$

by cancellation of child weights against parent weights. Read the retained letters as partial words on all $G,H$ leaves with unvisited positions left blank. Any two retain a distinguishing position. In fact two different selected children at a substitution are completely joined, so distinction there must arise within a common child. A product must have a distinguishing factor. Descending gives a common specified leaf that distinguishes the letters.

For such partial words the two bounds in [Section 2 of the delay proof](Delay.md) give sums at most one for weights $7^{-g}9^{-h}$ and $9^{-g}7^{-h}$. Hölder interpolation gives the same for $x^{-g}(63/x)^{-h}$. Taking expectations bounds the code size by $f_F(x)$. Apply the argument to $n$ independent copies of the whole expression to obtain $\alpha_n(F)\le f_F(x)^n$.

**Lower bound.** Distributing sums and products over finite maxima expresses $f_F$ as the maximum of finitely many functions $P(x,63/x)$ with nonnegative integer coefficients in $P$. Each is realized by an induced subgraph $P(G,H)$, since an independent set of a template gives a disjoint union. Omit empty choices. In the variable $y=\log x$ each function is convex. Write $x_0$ for a minimizer of the maximum and $T_0=f_F(x_0)$.

At $x_0$ every monomial $X^iY^j$ of any such polynomial satisfies $7^{i+j}\le T_0$. Put $d=\lfloor\log_7 T_0\rfloor$. For an active polynomial at the minimum give its labeled terms probability $x_0^i(63/x_0)^j/T_0$, repeating terms according to multiplicity. The mean of $i-j$ equals the derivative with respect to $y$ divided by $T_0$.

At an interior minimum there are at most two active polynomials needed for a convex combination of means equal to zero. Indeed the right derivative of a finite maximum is the largest active derivative and the left derivative the smallest. At seven use one active mean that is nonnegative and at nine one that is nonpositive.

Draw one of these polynomials in each of $n$ positions independently with the indicated mixture, then draw a term by the preceding law. For each fixed sequence of polynomials their product is an induced subgraph of $F^n$. Its independence number is the sum of the exact mixed-power weights of the term patterns. Dividing by $T_0^n$ gives the expected ratio of the actual weight to the interpolated one. This also gives a lower bound on $\alpha_n(F)/T_0^n$ after averaging over polynomial choices.

The sum of imbalances differs from its mean by at most $2d\sqrt n$ with probability at least one half, by Chebyshev's inequality, with the constant case immediate. At an endpoint all imbalance in the favorable direction costs nothing. By the mixed-power formula the ratio on the event is at least $(7/9)^{2d\sqrt n}$. We have proved the minimization formula and the uniform estimate

$$
0\le T-\alpha_n(F)^{1/n}
\le T\left(\frac{\log 2}{n}+\frac{2d\log(9/7)}{\sqrt n}\right).
$$

## 3. Counting the possible minima

At the minimum **every** polynomial in the maximum has value at most $T$. As seen above all exponents obey $i+j\le d$. Thus after substituting $Y=63/x$ the resulting Laurent polynomials have exponents from $-d$ to $d$. Each coefficient $c_s$ is an integer between zero and $T9^d$ since $c_s x_0^s\le T$. There are only $\exp(O(D^2))$ such polynomials even when the expression tree has no size bound.

An endpoint minimum is integral since both arguments are integers. An interior minimum is the value of a constant active polynomial, an active critical value, or the common value at an intersection of two distinct active Laurent polynomials. Indeed if all active functions are identical, the inactive functions stay below them locally by continuity. Each nonconstant Laurent polynomial has at most $2d$ positive critical points, and each nonzero difference has at most $2d$ positive zeros after clearing powers of $x$. Counting pairs of polynomials and possible roots proves the claimed count.

At an interior critical point or crossing let $A(x)$ be $x^d$ times the derivative $x f'(x)$ with respect to $\log x$ of the active Laurent polynomial, or $x^d$ times the difference, respectively. Divide out all factors of $x$. Write $B_z(x)=x^d(f(x)-z)$. The resultant in $x$ is a nonzero integer polynomial in $z$ vanishing at $T$, since $A$ has only finitely many roots and no zero root. Its Sylvester determinant has size at most $4d$, with coefficient absolute sums of entries bounded by $(2d+2)T9^d+1$. The degree is $O(D)$ and the height is $\exp(O(D^2))$ by the determinant expansion. Integral values use the polynomial $z-T$. The rational root theorem proves the denominator bound. The [large-denominator examples](Capacities.md) have order at most $N$ and hence capacity at most $N$, proving sharpness of both growth bounds as functions of the capacity ceiling.

A further consequence concerns prime factors. For a nonzero root of $A$, its product with the leading coefficient of $A$ is an algebraic integer by rescaling the equation. Its inverse times the constant coefficient is also an algebraic integer. Thus with $b$ the absolute product of those coefficients, $b^d f(x_0)$ is an algebraic integer. If $T$ is rational its denominator divides $b^d$, where $b\le ((2d+2)T9^d+1)^2$. In particular the product of the distinct prime divisors of the denominator is at most polynomial in $T$.

**The degree bound is sharp as well.** For each sufficiently large integer $k$ choose a prime $p$ strictly between $k7^{k+1}/63$ and $k9^{k+1}/63$ by Bertrand's postulate. Take the disjoint union of $G^k$ with $p$ copies of $H$. Its minimum is at $t^{k+1}=63p/k$ and its capacity is $(k+1)t^k$. The polynomial $kX^{k+1}-63p$ is Eisenstein at $p$ since $p>k,63$. Also $t$ is rationally expressible from $t^k$ by division into $63p/k$. Thus the capacity has degree exactly $k+1$, whereas both capacity and graph order are at most exponential in $k$.

## 4. Exact information from finite powers

Put $D_N=1+\log N$. For rational capacities the denominator bound gives separation $\exp(-O(D_N^2))$ between distinct values. The same separation holds between a capacity and any different integer $a$ between zero and $N$. Indeed translate its integer polynomial by $a$ and discard all factors of the variable. The resulting coefficient absolute sum is at most $\exp(O(D_N^2))$ by binomial expansion. Its constant term has modulus at least one. This gives the asserted bound on every nonzero root by considering roots of modulus below one.

For clarity we prove the general separation estimate as well. Multiply the two integer polynomials for two distinct capacities. The degree is $s=O(D_N)$ and coefficient absolute sum at most $\exp(O(D_N^2))$. Its primitive square-free part $Q$ has Mahler measure

$$
M(Q)=|a|\prod_i\max(1,|z_i|)\le\exp(O(D_N^2)),
$$

where $a$ is its leading coefficient and $z_i$ its distinct roots. Indeed the measure is multiplicative, at least one on nonzero integral polynomials, and bounded by the coefficient absolute sum by averaging the log modulus on the unit circle. The latter follows from the circular average of $\log|e^{it}-z|$ being $\log\max(1,|z|)$, by the log series inside and outside the circle and the integrable limit on it. Gauss's lemma allows the square-free part to be taken as an integer divisor.

The nonzero integer discriminant has modulus at least one. Isolate the squared difference of the two capacities in its product formula. Bound every other difference by $2\max(1,|z_i|)\max(1,|z_j|)$. The reciprocal of the isolated distance is consequently at most $2^{s^2}M(Q)^s$, or $\exp(O(D_N^3))$.

Taking $n$ sufficiently large that the finite-length error from Section 2 is strictly below the appropriate separation proves all the information upper bounds. For the improvement test compare the capacity to $\alpha_1$ itself. The [delay theorem](Delay.md) supplies the matching lower orders for rational determination and for the first improving length, including among connected graphs.

The extra observation $\alpha_1$ in the improvement test is essential. Let $T=8\cdot63^2$ and join the following three blocks pairwise, with coefficients denoting disjoint copies,

$$
(T/8)G,\qquad (8T/63)H,\qquad (64T/63^2)H^2.
$$

All three expressions equal $T$ at $x=8$, so the formula gives an upper bound $T$. Each block has independence number strictly below $T$, using $\alpha(G)=\alpha(H)=7$ and $\alpha(H^2)=49$. The first two blocks in successive positions give $T^2$ codewords by the diagonal code in $GH$. Two first blocks followed by the third give $T^3$ by two diagonal codes. Every integer at least two is a sum of twos and threes. Thus all powers from the second onward agree with $E_T$, which has no improvement. Universal padding permits the same order.
