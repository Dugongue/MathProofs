# Pricing observations after arbitrarily many rational updates

A hidden state starts at a given rational vector. An adversary takes any finite number of steps, including none, and stops. At each step it can pick a different rational parameter and a different enabled transformation. Can we buy enough information about the final state to choose a valid answer?

The [executable extension](Source.md) decides the question and computes an optimal adaptive tree. It can prove that a proposed sensor is invalid, that even all available sensors fail, or that a particular price is best. It works over infinite orbits with unbounded branching. The argument here is a mathematical proof with exact executable checks. No formal verification or priority claim is made.

## The game

There are finitely many edges. Each specifies polynomials $g,D,U_1,\ldots,U_n$ over the rationals in state $x$ and parameter $t$. At $(x,t)$ the edge is enabled if $gD\ne0$ and sends $x$ to $U/D$ with common denominator $D$. Each query reads a polynomial $b(x)$ that must be zero or one at every reachable state. Each answer $a$ is valid when $f_a(x)=0$. These conditions allow several correct answers. Use a sum of squares for simultaneous equalities and a product for a disjunction. A query has a nonnegative integer price or is unavailable. The budget bounds total price along every branch.

For example start at $(x,y,b)=(1,1,0)$ and allow

$$
x'=\frac{x^2+t}{t-1},\qquad y'=(2b-1)(x')^2,\qquad b'=1-b
$$

when $x\ne0$ and $t\ne1$. Choose between $y=x^2$ and $y=-x^2$. Buying $b$ for three units suffices by induction. Zero steps require the positive choice and one step at $t=0$ requires the negative choice. Hence three is optimal with this single sensor. There are already infinitely many states after one step. The example in the tests obtains the result without supplying the invariant. Starting at $(0,0,0)$ costs zero because the guard blocks the edge.

## One universal identity

We adapt the backward polynomial method of Benedikt, Duff, Sharad and Worrell, [Polynomial Automata: Zeroness and Applications](https://www.mimuw.edu.pl/~sl/teaching/21_22/JAiO-II/LITERATURA/poly-aut.pdf). Here guards, denominators and fresh choices all enter a single pullback. For a polynomial $p$ of degree $m$ form

$$
H_e(p)(x,t)=g(x,t)D(x,t)\sum_\alpha p_\alpha U(x,t)^\alpha D(x,t)^{m-|\alpha|}.
$$

On enabled steps this equals $gD^{m+1}p(U/D)$. On disabled steps it vanishes, including at poles. Requiring each coefficient in $t$ to vanish at $x$ is equivalent to requiring $p$ to vanish after every enabled choice there. Indeed the rationals form an infinite field. A nonzero specialization in $t$ has a nonroot among integers from zero through its degree.

Start a queue with the desired identity polynomial. Maintain an ordered list of nonzero polynomials. For the next queue item, cancel the leading term with the first list element whose leading monomial divides it. Repeat until zero or no divisor applies. Use graded lexicographic order. Discard zero. If the remainder is nonzero at the start, report failure as detailed below. Otherwise scale it to be monic, append it and queue all coefficients of all its edge pullbacks. The implementation prioritizes lower-degree coefficients within each pullback.

Each cancellation strictly lowers the leading monomial. Each append adds an exponent vector with no earlier vector componentwise below or equal to it. This cannot happen infinitely often. In an infinite sequence of natural numbers some value repeats infinitely often or one can extract a strictly increasing subsequence. Successively restrict to a nondecreasing subsequence in each of the finitely many coordinates to obtain a contradiction. Each append queues only finitely many polynomials.

**Positive certificate.** Supply the final list. Each element vanishes initially. The goal and every coefficient of every list pullback reduce to zero with the list. To see the last assertion, appending preserves every cancellation already made because earlier reducers take priority. If reduction previously stopped with a new nonzero head, a scalar multiple of that remainder is now a reducer. Reduction to zero implies ideal membership by summing the subtracted multiples. The common zero set of the list therefore contains the initial state and is closed under all enabled transitions. This proves the goal by induction. The verifier only checks these conditions. No Gröbner basis property is needed.

**Negative certificate.** Supply a finite list of edge indices and parameter values. To construct it, consider the first remainder failing at the start. All earlier remainders vanish there, so the corresponding raw item fails there too. If this is the goal we are done. Otherwise the item is a coefficient of the pullback of an earlier list element. Pick a nonroot as above. This gives an enabled step to a point violating that earlier element. At the new point pick the earliest element that fails. Its raw item fails since its reduction used only preceding elements. Repeat. The index strictly decreases until the goal fails. The verifier evaluates the original maps and guard conditions directly.

## From identities to the exact price

Test $b(b-1)=0$ universally for every sensor, including unavailable ones. For each possible complete reply word $w$ form $M_w$ by multiplying $b_i$ for ones and $1-b_i$ for zeros. A word occurs exactly when $M_w$ fails to vanish universally. On an occurring word, answer $a$ works uniformly exactly when $M_w f_a$ vanishes universally. In particular different rejecting states can rule out different answers on the same word. Choosing just one representative per word could give a false positive.

Enter the occurring words and their common answers in the Universal Engine. For any transcript the intersection of those answer lists is exactly the legal stopping set. A transcript with a common answer has price zero. Otherwise minimize query price plus the larger child price over available splitting queries. Nonsplitting queries can be omitted and both children of a split have fewer words. This proves optimality by induction. If a complete available transcript admits no answer, no plan succeeds. The solver also enumerates the inclusion-minimal sets of unavailable sensors whose addition restores coverage, ignoring their prices.

For $q$ sensors and $r$ answers the reduction uses at most $q+(r+1)2^q$ universal tests. It gives no small bound on intermediate degrees or coefficient sizes. The implementation is for small input descriptions and can exhaust resources. General equality guards, arbitrary inequalities and observations during the evolution lie outside this decision rule.


