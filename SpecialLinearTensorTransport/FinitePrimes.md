# A common prime list for finite tensor stabilizers

This extends [the rigid case](ArithmeticGeometry.md) to noncommuting and potentially exponentially large finite stabilizers. It changes the field and retains the special-linear condition.

**Theorem.** Assume the extended Riemann hypothesis for Dedekind zeta functions as stated in [OpenAI, Theorem 1.1, December 12 release](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-extended-Riemann-hypothesis-for-Dedekind-zeta-functions-December-11-2026/paper.pdf). We use the stated conclusion without independently verifying the manuscript.

For a rational tensor $A$ let $S$ be its geometric stabilizer under the product of the three special-linear groups. Suppose $S$ is finite and write $\Gamma$ for the image of absolute Galois on this group. Fix $c$ and require $|\Gamma|\le(N+2)^c$ for input bit bound $N$. Either of the following hypotheses suffices.

* $\Gamma$ is cyclic, with no commutativity requirement on $S$.
* $S$ is abelian, and for every prime dividing $|S|$ a Sylow subgroup of $\Gamma$ at that prime is cyclic.

In randomized polynomial time on $1^N$ one can produce a polynomial list of primes of polynomial bit length such that with probability at least $1-2^{-N}$ **every** rational input pair $(A,B)$ of length at most $N$ satisfying these conditions has the following equivalence. There is a rational special-linear comparison if and only if there is a special-linear comparison modulo every listed prime. The algorithm needs no stabilizer data. In particular an arbitrary finite stabilizer consisting of rational matrices suffices.

## 1. Elements with no fixed comparison

Write $\Omega$ for the geometric special-linear comparisons. If nonempty, it is a right torsor under $S$. The field $L$ generated over $\mathbb Q$ by entries of all elements of $S$ and $\Omega$ is Galois since both sets are invariant. Put $G=\operatorname{Gal}(L/\mathbb Q)$ and $K=\ker(G\to\Gamma)$. In coordinates based at one comparison each element of $K$ acts by left translation. This action is faithful by the definition of $L$. Hence $|K|\le |S|$. If $K$ is nontrivial, every nonidentity member of $K$ has no fixed point, giving a proportion at least $1/(2|\Gamma|)$ in $G$.

Otherwise $G=\Gamma$. When cyclic, a generator fixes a point only if that point is rational. In the second case suppose every element fixes some point. For each prime dividing $|S|$ choose a generator of a Sylow subgroup $P$ at that prime and a point fixed by it. Its images indexed by the left cosets of $P$ give a $G$-invariant multiset of $[G:P]$ points. The gcd of these indices is coprime to $|S|$, so an integer linear combination of the indices is one modulo $|S|$. Use those coefficients on the multisets. In additive coordinates based at any point of the torsor, take the resulting weighted sum. It defines a point independently of the base since the total weight acts by one on $S$. It is $G$-fixed since the action is affine with linear part the action on $S$. Trivial $S$ is immediate. Thus without a rational point at least one element of $G$ fixes none.

This proves a lower bound $1/(2(N+2)^c)$ on the proportion of elements without a fixed point whenever $\Omega$ is nonempty but has no rational point.

## 2. Exponential bounds suffice

In this section a bound is called singly exponential if at most $2^{P(N)}$ for some fixed polynomial $P$. This bounds bit lengths, not necessarily the absolute values of coefficients. The estimates are for the proof only.

Write the comparison and self-comparison equations with auxiliary variables for intermediate determinant calculations. For example sequentially building the characteristic polynomial by the division-free Berkowitz algorithm uses polynomially many additions and multiplications, each of which gives one equation and a uniquely determined output. Thus both systems have polynomially many variables, bounded degrees and polynomial-bit integer coefficients after clearing denominators. Isolated point counts are singly exponential by Bézout. When $\Omega$ is nonempty, Section 1 now gives a singly exponential bound on $[L: \mathbb Q]$ as well.

For each coordinate adjoin an equation setting it equal to an indeterminate $t$. Since the original solution set is finite, the resulting system over $\overline{\mathbb Q(t)}$ has no solution. Apply the [effective Nullstellensatz](https://mate.dm.uba.ar/~krick/SLP2.pdf#page=9) and clear a nonzero minor in the coefficient system, as in [the rational comparison argument, Section 4](ArithmeticGeometry.md). This produces a nonzero integral annihilating polynomial in $t$ of singly exponential degree and coefficient bit length. Indeed the Nullstellensatz degree is singly exponential, hence so is the number of monomials in polynomially many variables. The linear system entries have parameter degree at most one and the determinant expansion gives the asserted sizes.

Every coordinate can therefore be made integral by multiplying by the corresponding leading coefficient, and every complex conjugate has singly exponential logarithmic size by the root bound. Take a common such multiplier over the variables. Products of these scaled entries of length at most $[L: \mathbb Q]$ span $L$, by successive span growth. A basis among them gives an integral lattice with discriminant of singly exponential bit length by the embedding determinant. Since the field discriminant divides it, the logarithmic discriminant bound follows.

Here are details to exclude new modular comparisons. Choose an integer linear form $w$ separating the points of $\Omega$ with singly exponential coefficients. A vector $(1,t,t^2,\ldots)$ works for some integer $t$ in a singly exponential interval by counting roots of differences. Use the polynomial
$$
 F(Z)=\prod_{\omega\in\Omega}(Z-w(\omega))
$$
and the Lagrange polynomials $R_i$ of degree below $|\Omega|$ giving each coordinate at these values. Their coefficients are rational by Galois invariance and have singly exponential bit lengths. For instance first scale coordinates to integrality, interpolate on the scaled points and clear the product of all ordered differences. This product and the resulting numerator coefficients are invariant algebraic integers, hence rational integers, with the required bound by the conjugate estimates. Undoing the scale preserves this bound.

Impose the original equations over characteristic zero and exclude each of the identities $F(w)=0$, $x_i=R_i(w)$ in turn by an inverse variable. Each inconsistent system has a certificate with nonzero integer right side of singly exponential bit length by the same minor argument. The degrees now start singly exponential, which still yields a singly exponential Nullstellensatz bound in polynomially many variables. Exclude primes dividing these integers, the denominators, the scaling factors, the discriminant of $F$ or that of $L$. There are singly exponentially many. Outside them the distinct reductions of the original points exhaust the geometric comparison set since the identities leave at most $|\Omega|$ choices. Therefore a prime-field point exists exactly when Frobenius fixes some original point. If $\Omega$ is empty use one inconsistency certificate on the original equations instead.

## 3. Simultaneous sampling

Use [the Lagarias–Odlyzko estimate under ERH, recalled in §1.1 here](https://arxiv.org/pdf/2001.05428#page=2) in the interval $[X,2X)$ with $X=2^{Q(N)}$. Sum over conjugacy classes without a fixed comparison. Even summing a separate error for each class costs at most
$$
 \sqrt X\, 2^{P_1(N)}(1+\log X)^{O(1)}
$$
for a fixed polynomial $P_1$, by Section 2. Pick $Q$ a sufficiently large fixed polynomial. By Section 1 every negative input has at least a constant times $X/((N+2)^c\log X)$ rejecting primes there, after discarding the exceptional primes as well. For empty geometric comparison set use the trivial extension.

Draw $\lceil C(N+2)^{\lceil c\rceil+2}\log X\rceil$ independent uniform integers in that interval, keeping only primes by deterministic primality testing. Increase $C$ so the probability of missing all rejecting primes on any fixed negative input is at most $2^{-3N-4}$. By increasing $Q$ the probability of sampling any exceptional prime for a fixed input is also at most $2^{-3N-4}$ by the count in Section 2. A union bound over fewer than $2^{N+1}$ strings gives the result, including correctness for rational yes instances. The list and every query have polynomial bit length.

## 4. A factorial-size example

Let $n\ge5$ be an odd prime power. In the hyperplane $V$ of coordinate sum zero in $\mathbb Q^{n+1}$ take
$$
 A(x,y,z)=\sum_{i=1}^{n+1}x_i y_i z_i .
$$
Over the algebraic closure the special-linear stabilizer is
$$
 S\simeq \mu_n^2\times \operatorname{Alt}_{n+1}.
$$

Indeed if a nonzero $x$ has a zero coordinate, its contraction has rank exactly the support size. The supported coordinates of $y,z$ can be set arbitrarily using a missing coordinate to enforce zero sum. On full support the rank is at least $n-1$ by restriction of an invertible diagonal matrix to a hyperplane on both sides. Hence rank two singles out exactly the lines through $e_i-e_j$.

Three distinct such lines are dependent exactly for a triangle. A forest gives independent differences by leaf elimination. Thus the permutations of the lines induced by linear maps preserve edge adjacency in the complete graph. Its largest pairwise adjacent edge sets are precisely the stars, since three pairwise adjacent edges without a common vertex form a triangle that admits no fourth. This recovers a vertex permutation. After undoing it, all line scalars agree by the triangle relations. The differences span $V$.

The permutations on the three modes agree. Indeed the contraction in any two root directions is zero exactly for disjoint edges, since a common endpoint gives a nonzero coefficient on a proper subset of the coordinates. The set of edges disjoint from a given edge determines it. Hence the three maps are one simultaneous permutation times three scalars of product one. The permutation determinant on $V$ is its sign. Multiplying the three special-linear constraints forces the sign to be positive, leaving two independent $n$-th roots of unity. Galois acts only through the cyclic group $(\mathbb Z/n)^\times$. This gives the promised family beyond the scalar case. The theorem applies to rational changes of basis and arbitrary rational targets, without recovering the coordinate system.

