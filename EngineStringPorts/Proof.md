# From wave packets to channel coloring

## Exact infimum for one group

Let $I$ index positive algebraic lengths $\ell_i$. Use the unit sine modes of a Dirichlet string. Each signed frequency $\lambda=\pi n/\ell_i$ for nonzero integer $n$ has a left endpoint derivative $d_\lambda$ comparable in modulus to $|\lambda|$, with constants depending on the lengths. For any finite packet let
$$y(t)=\sum_\lambda a_\lambda d_\lambda e^{i\lambda t}.$$
The bound at order $s$ is
$$\sum_\lambda(1+|\lambda|)^{-2s}|a_\lambda|^2\le C_s\int_{-T/2}^{T/2}|y(t)|^2\,dt.$$
Take $T\ge2\sum_i\ell_i$. The same conclusion follows for translated intervals. Complex packet coordinates are independent. Repeated frequencies from rationally proportional lengths permit exact cancellation between strings and preclude every bound. Assume henceforth no such pair.

Set $r(S)=\dim_{\mathbb Q}\operatorname{span}\{\ell_i:i\in S\}$. The infimum order is
$$s_*=\max_{S\subseteq I,\ |S|\ge2}\frac{|S|-1}{r(S)-1}-1,$$
where the maximum before subtracting one is zero for a singleton.

### The Fourier comparison

Let $G(z)=\prod_{i\in I}\sin(\ell_i z)$. At $\lambda=\pi n/\ell_i$, the size of $G'(\lambda)$ is comparable to
$$\prod_{j\ne i}\|n\ell_j/\ell_i\|_{\mathbb R/\mathbb Z},$$
where the double bars mean distance to the nearest integer. This follows by differentiating and comparing the absolute sine function to distance from its consecutive zeros.

The desired inequality holds exactly when
$$ (1+|\lambda|)^{-s}\le C|d_\lambda G'(\lambda)|$$
on all these frequencies. For sufficiency expand $G$ into finitely many exponentials $c_\tau e^{i\tau z}$ with $|\tau|\le\sum_i\ell_i$. Since $G(\lambda)=0$, the function $G(z)/(z-\lambda)$ is the transform of a sum of kernels of the form
$$ i c_\tau e^{i\tau\lambda}\int_0^\tau e^{iu(z-\lambda)}\,du $$
in oriented integral notation. They are supported on the observation interval and consist of bounded scalar multiples of modulated interval indicators. Thus integrating against these kernels returns $d_\lambda G'(\lambda)a_\lambda$. The frequencies are a union of finitely many arithmetic progressions. The analysis operator for exponentials on a bounded interval into square-summable coefficients is bounded on each progression by splitting time into finitely many pieces of at most one period, extending each by zero and using Fourier orthogonality. The same estimate applies after multiplication by any of the finitely many interval indicators. Summing the coefficient bounds proves sufficiency.

Conversely at a large $\lambda$ take one nearest frequency of each other string, giving a set $C$ of distinct frequencies including $\lambda$. For large absolute $\lambda$ those neighbors are nonzero. Choose
$$a_\gamma=\frac{d_\lambda}{d_\gamma}\,
\frac{\prod_{\eta\in C,\ \eta\ne\lambda}(\lambda-\eta)}
{\prod_{\eta\in C,\ \eta\ne\gamma}(\gamma-\eta)}\qquad(\gamma\in C).$$
Then $a_\lambda=1$, and the trace equals the numerator product times $d_\lambda$ times the divided difference of the exponential on $C$. This difference is bounded on any fixed time interval independently of the spacings by interpolation and repeated Rolle's theorem on real and imaginary parts. The product of distances to the neighbors is comparable to $|G'(\lambda)|$. This proves necessity, with small frequencies covered by enlarging the constant. This argument is related to the [cluster test for rational graphs](../EngineWavePower/Proof.md), but it does not require periodic limiting clusters.

### The arithmetic comparison

Fix $i$ and write $\alpha_j=\ell_j/\ell_i$ for $j\ne i$. On a subset $J$ of these ratios put
$$d(J)=\dim_{\mathbb Q}\operatorname{span}(1,\alpha_j:j\in J)-1
       =r(J\cup\{i\})-1.$$
This is a linear matroid rank, namely rank in the quotient by the line of $\ell_i$. Let $\rho_i=\max_{J\ne\varnothing}|J|/d(J)$ when there are other strings.

For a subset $B$ independent in this quotient and any $\eta>0$,
$$\prod_{j\in B}\|n\alpha_j\|\ge c_\eta n^{-1-\eta},\qquad n\ge1.$$
Indeed apply [Schmidt's Subspace Theorem](https://webusers.imj-prg.fr/~michel.waldschmidt/articles/pdf/IntroductionTranscendentalNumbers.pdf) to the independent algebraic linear forms $x_0$, $\alpha_j x_0-x_j$ on the integer vector of $n$ and nearest integers. Its norm is comparable to $n$. Infinitely many violations of the displayed estimate with unit constant would eventually satisfy the small product hypothesis with exponent $\eta/2$ and put infinitely many vectors in one proper rational subspace. Divide a fixed nontrivial rational relation on that subspace by $n$ and pass to the limit, contradicting independence. The finite exceptions admit a positive constant since all ratios are irrational.

Give element $j$ weight $-\log\|n\alpha_j\|$. Take a maximal independent set greedily in decreasing weight order. In every initial segment its chosen elements span that segment. The rank of a segment is at least its size divided by $\rho_i$. Summing these prefix inequalities with coefficients the consecutive weight drops gives
$$\sum_{j\ne i}-\log\|n\alpha_j\|\le
\rho_i\sum_{j\text{ chosen}}-\log\|n\alpha_j\|.$$
The independent estimate is uniform over the finitely many possible choices. Thus for every $\varepsilon>0$ the full product is bounded below by a positive constant times $n^{-\rho_i-\varepsilon}$.

For the reverse direction choose a maximizing $J$ and select $d=d(J)$ independent ratios spanning its members modulo rationals. Simultaneous pigeonholing into $Q^d$ equal boxes of side $1/Q$ gives an integer $1\le q\le Q^d$ with all these distances at most $1/Q\le q^{-1/d}$. The $q$ obtained are unbounded by irrationality. Multiply by a fixed positive integer clearing the coefficients expressing every ratio in $J$ using this basis and one. At the resulting integers $n$ every distance on $J$ is $O(n^{-1/d})$. The other distances are bounded, so the full product is $O(n^{-\rho_i})$ along an unbounded sequence. This proves the infimum formula by maximizing over $i$ and using the factor $|d_\lambda|$.

For lengths in a single quadratic number field with no proportional pair, every ratio is quadratic irrational. Its distance bound $\|n\alpha\|\ge c/n$ follows by evaluating its quadratic integer polynomial at a nearest rational of denominator $n$. The absolute value is at least $n^{-2}$ and the derivative is bounded near $\alpha$. Since $r(S)=2$ for every nonsingleton, multiplying gives the exact endpoint bound. Outside such cases we only assert the infimum and every strict larger exponent.

## The assignment theorem

At integer $K\ge1$ call $I$ independent when $|S|\le f(S)=1+K(r(S)-1)$ for every nonempty $S\subseteq I$. This excludes proportional pairs automatically and is equivalent to the stated adequacy by the infimum formula. The empty set is independent. The function $f$ is integer-valued and monotone on nonempty sets and is submodular for intersecting pairs by the dimension formula.

For independent $I$ in a ground subset $X$ we have $|I\cap S|\le f(S)$ for all nonempty $S\subseteq X$. Call equality tight. The union of intersecting tight sets is tight by intersecting submodularity and inclusion-exclusion for $|I\cap S|$. If $I$ is maximal independent in $X$, every point is in a tight set. Each member has its tight singleton, and a point that cannot be added forces a tight set containing it by integrality. Thus the maximal tight sets partition $X$, and
$$|I|=\sum_{\text{blocks }S} f(S).$$
Every other independent subset of $X$ is bounded by the same sum. This proves the exchange axiom, since an independent set smaller than another cannot be maximal in their union. We have a matroid with rank $r_K(X)$ given by that sum for such a partition.

By the [matroid partition theorem](https://webdocs.cs.ualberta.ca/~zacharyf/courses/combopt_2016/notes/lec28.pdf), assignment to $m$ independent channels exists exactly when $|X|\le m r_K(X)$ for every $X$. Necessarily $|S|\le m f(S)$. Conversely these inequalities summed over the maximal tight blocks in $X$ give $|X|\le m r_K(X)$. This proves the ceiling formula.

With lists, let $E_j$ be the set eligible for channel $j$. The exact condition becomes
$$|X|\le\sum_j r_K(X\cap E_j)$$
by treating ineligible elements as loops. If each element has at least $m$ listed colors, choose any basis $B$ of $X$. Then the right side is at least $\sum_j |B\cap E_j|\ge m|B|$. Hence lists of size equal to the unrestricted minimum always suffice.

### Implementation details

The assignment routine uses a shortest augmenting path, the standard matroid union method. To add a new item, follow an edge $x\to y$ when an existing channel could replace $y$ by $x$. End upon finding a channel admitting the current item outright. Perform the changes in reverse order. In a matroid, adding a dependent item to an independent set creates a unique circuit and any old item of that circuit can be removed to restore independence. Uniqueness follows by circuit elimination, since two such circuits would give a circuit entirely among the old items. For each replacement along a shortest path the original circuit could not contain an item removed at a later step, as that would give a shortcut. The circuit therefore remains intact until its prescribed replacement in reverse order. This proves the update works. If no endpoint exists, the reachable set is spanned in each channel by the reachable items assigned there, because all replaceable items of every circuit were visited. The sum of these ranks counts only the reachable assigned items, missing the new one. This proves the deficient-set certificate.

To test the independence inequalities at any positive rational threshold $p/q$ in place of $K$, fix each index $i$ in turn. Repeat every other vector $q$ times in the linear quotient by $\ell_i$ and ask for a partition into $p$ ordinary independent sets. The rank inequalities there are equivalent to $q|J|\le p\,d(J)$ for every $J$, since taking all copies is strongest at fixed support. Testing every $i$ is equivalent to the original inequalities. A number of colors larger than the total copy count is unnecessary. Binary search among fractions with numerator and denominator at most the number of strings gives the exact infimum. This also supplies the independence oracle for the outer assignment procedure at integer $K$.

Finally, for opening fees, enumerate maximal sets of channels still insufficient under the lists. A feasible choice must meet every complement of such a set, and this suffices by monotonicity. Represent each complement by its indicator word and add an all-zero world. The Engine's cheapest tree distinguishing zero from the other words has an all-zero path that hits every complement. Conversely scanning any hitting set in sequence suffices. This proves the exact price. After choosing those channels the assignment routine supplies the individual groups.
