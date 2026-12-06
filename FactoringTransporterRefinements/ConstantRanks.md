# Constant standard ranks for a bounded number of prime factors

**Theorem.** Fix $k\ge1$. A modulus with at most $k$ distinct prime factors, of arbitrary multiplicities, can be factored in deterministic polynomial bit time using only the $k$ exact standard determinant-one counts in ranks $2,\ldots,k+1$, all at the original modulus. Also, with at most two distinct prime factors, the single rank-two count suffices.

For the first assertion, remove all known prime factors at most $8k^3$ by trial division. Their contributions to each count can be divided out exactly. For the residual modulus $N_0$, normalize the consecutive rank counts, taking the rank-one count as one, to get $U_j=\prod_{p\mid N_0}(1-p^{-j})$ for $2\le j\le k+1$. The reciprocals of the unknown primes, padded with zeros to length $k$, lie in $[0,1/(8k^3)]$.

## A separation lemma for the first consecutive products

Set $f_j(t)=t^{j-1}/(1-t^{j+1})$ for $1\le j\le k$. These form an extended complete Chebyshev system on the interior of $[0,1/(8k^3)]$. To see this, fix an initial $s$ functions and normalize derivative row $i$ by $i!$, for $0\le i<s$. At zero the resulting matrix has entry $1$ exactly when $j+1$ divides $i+2$. Indeed the nonzero Taylor coefficients of $f_j$ are all one, at the indicated divisibility positions. This unit triangular incidence matrix has inverse given by the Möbius function on the quotient of the two indices, and its inverse maximum row sum is at most $s$. Every matrix entry changes by at most $(1-t)^{-i-1}-1\le2st$ on the chosen interval, since its remaining normalized Taylor coefficients are bounded by the corresponding coefficients for $1/(1-t)$. The perturbation after multiplication by the inverse has row norm at most $2s^3t\le1/4$. Thus every initial Wronskian stays nonzero. The Wronskian criterion gives the stated zero bound, including multiplicity. [Karlin–Studden Wronskian criterion](https://mat.uab.cat/dpt/Publ/prep/p13_15.pdf)

If two size-$k$ multisets $(x_i)$ and $(y_i)$ in the interval give equal products for $j=2,\ldots,k+1$, put $g(t)=\#\{i:x_i>t\}-\#\{i:y_i>t\}$. This signed step function has at most $k-1$ sign changes when zero intervals are ignored: each excursion from zero and back uses at least one positive and one negative atom, counting multiplicity. Simultaneous atoms can be ordered at their point of coincidence for this bound. Taking logarithms of the equal products and integrating the derivatives gives
$$
 \int g(t)\,t f_j(t)\,dt=0\qquad (1\le j\le k).
$$
If $g$ is nonzero, choose a combination of the first $s+1$ functions, where $s$ is the number of sign changes, vanishing at those transition points. Such a combination exists by homogeneous linear algebra. The zero bound forces those zeros to be simple and the only zeros in the interval, so the combination can be given the same sign as $g$ on all its nonzero intervals. Its integral against $tg(t)$ is then nonzero, a contradiction. This proves uniqueness up to permutation.

The ordered real solution is recovered from the fixed-dimensional polynomial system $\prod_i(1-x_i^j)=U_j$. Fixed-dimensional exact real algebraic decision is polynomial in the coefficient bit length here, since the number and degree of the polynomials are fixed. For example binary-search each coordinate among the reciprocal integer grid over $1\le p\le N_0$ by asking feasibility with $x_i\ge1/p$; check zero separately. The unique ordered tuple gives the primes, and repeated exact division gives multiplicities. The consecutive product data here are closely related to cyclic resultants, with the positive real domain enabling this smaller query range. [Hillar and Levine, cyclic resultants](https://arxiv.org/abs/math/0411414)

## One rank-two value for two distinct primes

Let $N=p^a q^b$ with two distinct primes and set $B=N^3$, $A=N^3-|\mathrm{SL}_2(\mathbb Z/N)|$. The normalization of the group order gives
$$
 q^2=\frac{B(p^2-1)}{A p^2-B}.
$$
For each candidate pair $1\le a,b\le\log_2N$, solve the univariate equation
$$
 B^b X^a(X-1)^b-N^2(AX-B)^b=0.
$$
Its degree and coefficient size are polynomial in $\log N$, and the polynomial is nonzero since the first term has strictly greater degree than the second. Isolate all integral roots, retain the positive squares $p^2$, and verify the resulting pair of prime powers. The correct pair passes. The prime and prime-power cases are handled by deterministic primality and perfect-power tests. If $N=pq$ squarefree, the count directly yields $p^2+q^2=N^2+1-|\mathrm{SL}_2|/N$, from which the two primes follow by a quadratic equation.

For the fixed-dimensional decision step see [Renegar](https://epubs.siam.org/doi/10.1137/0221060). A different known result applies one short multiple of the totient to almost all squarefree inputs. The rank-two count divided by $N$ is such a multiple, so that prior theorem already applies to $|\mathrm{SL}_2|$ on its density-one squarefree class. The single-rank result here is a worst-case statement on the two-prime-support promise with arbitrary multiplicities. [Pomykała and Radziejewski](https://doi.org/10.1515/JMC-2019-0023)
