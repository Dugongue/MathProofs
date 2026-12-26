# Products of slopes from positive-entropy processes

Let $a_1,a_2,\ldots$ be arbitrary distinct real numbers. Fix a countable dictionary of affine contractions $x\mapsto rx+c$ with $0<|r|<1$. For any finite alphabet of $b\ge2$ such maps write $f_w$ for composition in word order and put
$$
 R_n=\max_f\#\{w:|w|=n,\ f_w=f\},\qquad \kappa=\limsup_n n^{-1}\log R_n .
$$
A stationary ergodic source on the alphabet of entropy rate $h>\kappa$ gives the real variable $X=\lim_n f_{\omega_1\ldots\omega_n}(0)$ and parameter $\sigma=(h-\kappa)/\log b$. Use natural logarithms.

**Theorem.** For every $\eta>0$ one compact $E\subset[0,1]$ of measure greater than $1-\eta$ works for all finite lists of independent such sources, chosen after $E$. Write $X_j$ for their outputs, $d$ for the list length, and let
$$
 Y_i=a_i\prod_{j=1}^d X_j+\sum_{j=1}^d g_{i,j}(\omega_{\widehat j}).
$$
Each measurable real function $g_{i,j}$ may depend on all the other sequences and change arbitrarily with $i$. If $C_N$ denotes the minimum number of translates of $E$ covering $Y_1,\ldots,Y_N$, then almost surely
$$
 \liminf_{N\to\infty}\frac{C_N\log\log\log N}{\log N}
 \ \ge\ \frac{\min_j\sigma_j}{8d\,2^d}.
$$
The exceptional sample set may depend on all the functions and laws. For example with independent positive-entropy digit processes in any two integer bases this treats $a_i XY+u_i(X)+v_i(Y)$ simultaneously in the sense that every prescribed sequence of measurable corrections satisfies the almost sure conclusion for the same $E$.

This combines [the conditional prefix argument for individual slopes](../SimilarityDynamics/Proof.md) with [mixed differences and growing translate covers](../MixedDifferenceAvoidance/README.md). A product of affine images produces lower-order terms depending on the tails. We remove those terms after conditioning and choose a frequency using finite tables alone. This is an informal proof of an almost sure result, leaving individual exceptional slopes possible.

## Uniform finite tables

Fix $d$, the finite alphabets and a rational $0<\tau<1$. We handle all laws with $\min_j\sigma_j>\tau$. For a large prefix length $N$ put
$$
 n_j=\lfloor\log N/(8d\log b_j)\rfloor,\qquad
 F_j=\{f_w(0):|w|=n_j\}.
$$
The list $D$ of nonzero numbers $\prod_j(t_j-t'_j)$ with $t_j,t'_j\in F_j$ has size at most $N^{1/4}$.

Use the common-arc construction from the linked mixed-difference proof for a translate budget $k$ and deletion parameter $p$. It yields an open circle set $U$ of length less than $p$ such that any $k$ translates intersect in an arc of radius $\delta=1/(2m)$, where $m=\lceil(10/p)^{(1+\epsilon)k}\rceil$ for any fixed $\epsilon>0$ and sufficiently large $k$ and small $p$. Let $\psi$ be the triangular tent of radius $\delta$ and height one on the circle. Its coefficients are nonnegative with sum one and $\widehat\psi(0)=\delta$. Put $e(t)=\exp(2\pi it)$.

There exists $\lambda>1/p$ such that for every $z\in D$,
$$
 W(z)=\sum_{l\ne0}\widehat\psi(l)
 \left|\frac1N\sum_{i=1}^N e(l\lambda a_i z)\right|\le 2N^{-1/4}.
$$
Indeed average over $\lambda\in[R,2R]$ as $R\to\infty$. For each nonzero $l,z$ the mean square of the inner average tends to $1/N$ by distinctness of the $a_i$. Sum the first absolute moments over the finite table and Fourier weights, using Cauchy–Schwarz and bounded convergence. The limiting upper bound is $N^{-1/4}$ for the sum over all $z$. Delete the points in $[0,1]$ with $\lambda x\bmod1\in U$, at cost less than $2p$, leaving a compact set $E_N$.

For independent finite random variables (possibly word-valued) with labels $t_j\in F_j$, consider a list of the form
$$
 a_i\prod_j t_j+\sum_j G_{i,j}(\text{all variables except }j).
$$
Write $B$ for the event that $k$ translates of $E_N$ cover the list. The box estimate in the mixed-difference proof gives, for $q=2^d$,
$$
 (\delta\Pr(B))^q\le
 \mathbb E W\left(\prod_j(t_j-t'_j)\right)
 \le 2N^{-1/4}+\sum_j\Pr(t_j=t'_j), \tag{1}
$$
with independent copies denoted by primes. To see why the estimate permits varying corrections, on $B$ take a center of a missing arc for the phases of the whole list multiplied by $\lambda$. Expand the tent there and apply the box Cauchy–Schwarz inequality separately at each frequency and each index $i$. Each correction omits one variable and disappears. The product of the doubled indicators and center phases is independent of $i$, and the mixed difference of $\prod_j t_j$ is $\prod_j(t_j-t'_j)$. Averaging over $i$ therefore gives precisely the bound above, including collisions since $W(0)\le1$.

## Conditioning and collisions

Fix any allowed laws. For source $j$ let $P_{j,n}$ be the conditional probability of the realized prefix of length $n$ given its infinite remaining tail. Then $-n^{-1}\log P_{j,n}\to h_j$ almost surely. Indeed the reverse chain rule expresses the numerator as a sum of shifts of the information of the first letter given its infinite future. Its expectation is the entropy rate by convergence of finite conditional entropies, so the ergodic theorem gives the assertion.

Choose $\xi_j>0$ so that $h_j-\kappa_j-2\xi_j>\tau\log b_j$. Keep only prefixes with conditional probability at most $\exp(-n_j(h_j-\xi_j))$. This restriction holds eventually almost surely. Conditional on the tails, partition the retained prefixes on each axis by linear part of $f_w$. There are at most $(n_j+1)^{b_j}$ classes since multiplication of the linear parts is commutative. Each distinct constant term in a class has unnormalized mass at most
$$
 R_{n_j}\exp(-n_j(h_j-\xi_j))\le b_j^{-\tau n_j}
$$
for sufficiently large $N$.

In a tuple of positive-mass classes, condition each axis on its class. Independence is preserved. Now $X_j=t_j+c_j$ with $c_j$ fixed by the class and tail. Expanding the product, every term other than $\prod_j t_j$ misses a coordinate. Thus (1) applies even to corrections depending on the full other sequences. For a class of mass $w_j$ the collision probability of the normalized labels is at most $b_j^{-\tau n_j}/w_j$, by the maximal atom bound.

Average (1) with weights $\prod_j w_j$ over tuples of retained classes. Their total weight is at most one, so Jensen with zero on the omitted mass bounds the $q$th power of the retained bad probability. The denominators cancel, giving conditionally on the tails
$$
 \Pr(B\text{ and all retained}\mid\text{tails})
 \le\delta^{-1}\left(2N^{-1/4}+\sum_j(n_j+1)^{b_j}b_j^{-\tau n_j}\right)^{1/q}
 \le \delta^{-1}N^{-\tau/(8dq)+o(1)}.
$$
Here $B$ now denotes the actual cover event for the $Y_i$. Integration gives the same bound.

## All lengths and all sources

For $0<c<\tau/(8dq)$ choose $R>1$ close to one and $\epsilon>0$ small with $cR(1+\epsilon)^2<\tau/(8dq)$. Use $N_s=\lfloor\exp(R^s)\rfloor$, $p_s=c_0 s^{-1-\epsilon}$ and
$$
 k_s=\left\lceil c\log N_{s+1}/\log\log\log N_s\right\rceil.
$$
Then $\log(1/\delta_s)\le(cR(1+\epsilon)^2+o(1))\log N_s$. The retained bad probabilities are summable. By Borel–Cantelli and eventual retention, almost surely more than $k_s$ translates are needed for all large $s$ after intersecting the remainders. Monotonicity in prefix length gives the bound with $c$ at all intervening lengths. No rate of convergence of conditional information was used.

Take countably many $c$ tending to the endpoint for each rational $\tau$, all finite lists of alphabets and all dimensions, with total deletion budget less than $\eta$. The finite choices never used the source laws. Taking the supremum over rational $\tau<\min_j\sigma_j$ completes the proof. $\square$
