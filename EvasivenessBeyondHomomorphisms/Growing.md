# Evasiveness for polynomially growing forbidden families

An input is a labelled simple graph on $n$ vertices. The question is whether it contains any member of a nonempty family $\mathcal F_n$ as a subgraph, allowing extra edges. Every member has at least one edge. Let $h$ be their maximum order.

**Theorem.** For all sufficiently large $n$, every deterministic decision tree must inspect all $\binom n2$ pairs on some input under any one of the following hypotheses, with fixed exponents.

1. Some member is $D$-degenerate for a fixed integer $D\ge2$ and $h\le n^\alpha$ with $\alpha<\min(3/(D+4),3/(2D+1))$.
2. Some member is a forest and $h\le n^\alpha$ with $\alpha<3/5$.
3. Some member is a forest of maximum degree at most $n^\gamma$ and $h\le n^\alpha$ with $\alpha<4/5$, $0\le\gamma<1-5\alpha/4$.
4. Some member is a forest of bounded maximum degree and $h\le n^\alpha$ with $\alpha<1$.

In particular bounded-degree trees are covered up to $n^{1-\epsilon}$ vertices and planar patterns up to $n^{3/11-\epsilon}$ by degeneracy five. In case 1 the other members may be dense and there is no cardinality bound. In cases 2–4 only the indicated forest needs to have order at most $n^\alpha$. We take $h$ to be its order in those cases, with all other members unrestricted. Indeed **any increasing isomorphism-invariant property false on the empty graph that accepts this one forest padded with isolates is evasive**. The thresholds are uniform for fixed exponents, degeneracy and, in case 4, fixed maximum degree bound.

This extends the fixed-family argument of [Ruilin Shi, *Eventual Evasiveness of Subgraph Containment*](https://hexagonmath.org/pdf/2612.02780v1). Cases 1–3 use the OpenAI prime-predecessor preprint quoted there as an input. Case 4 instead uses classical estimates. We separate the colouring and embedding scales, use restricted subset sums for residue correction, and replace an internal clique by an embedding of just one pattern.

## 1. Two coordinates for choosing prime blocks

Fix positive exponents
$$
 \sigma<\delta,\qquad \alpha<2\sigma+\delta,\qquad \lambda>\sigma.
$$
Write $N=\lfloor n^\sigma\rfloor$, $T=\lceil n^\delta\rceil$, $Q$ the least power of two at least $n^\alpha$, and $L=n^\lambda$. Take sufficiently small fixed $\eta>0$ and put $R=n^\eta$. In particular take $14\eta<\sigma$, $6\eta<\delta-\sigma$ and $27\eta<2\sigma+\delta-\alpha$.

**Lemma.** For all but $o(L/\log n)$ positive integers $\ell\le LR$, the following holds for every set $A$ of at least $T/R^2$ even integers in $[1,T]$. Subsets of at most $4N$ elements realize every residue modulo $Q$ as
$$
 \sum_{t\ \mathrm{selected}}(1+\ell t).
$$

**Pairs.** Throughout we use $O(N)$ integers, leaving at least $T/(2R^2)$. Pair consecutive elements in sorted order disjointly. At most $T/R^3$ gaps exceed $R^3$ since their total is at most $T$. Hence some gap $1\le g\le R^3$ occurs on at least $N$ disjoint pairs, using $\delta>\sigma+6\eta$. Keep $N$ such pairs. Choosing one per pair gives an arithmetic progression of sums of $t$ with step $g$ and width $Ng$.

For every integer $N\le W\le T$, one can select a further pair of unused elements with gap a multiple of $g$ between $W/R^7$ and $W$. Indeed partition into intervals of length $W$ and residue classes modulo $g$. A cell has at least $W/(4gR^2)$ elements, and its extreme points suffice. A gap at most the current width extends that width by the gap without a hole, by taking the union with a translate. First use the current width as $W$ until reaching width at least $T$. This takes $O(R^7\log n)=o(N)$ further pairs by geometric growth. Then use $N$ pairs with $W=T$ to reach width at least $NT/R^7$. Call the number of pairs $p$.

**Changing the count.** Fix a desired residue $z$. The sum of the $p$ selected terms $1+\ell t$ is constant modulo $g$ over the pair choices, say $z_0$. Select $U=\lfloor N/R^9\rfloor$ further unused elements with a common residue modulo $g$, possible by pigeonhole. Each term $1+\ell t$ contributes the same odd residue $c$ modulo $g$, a unit modulo $g_0=\gcd(g,Q)$. Choose $0\le j_0<g_0$ with $z_0+j_0c\equiv z\bmod g_0$. Add the first $j_0+ig$ of the further elements for every $0\le i\le\lfloor U/(2g)\rfloor$. The progressions of sums of $t$ are congruent modulo $g$ and their starting points differ by at most $UT$. Thus a common progression with step $g$ and width at least $NT/(2R^7)$ remains. The attainable residues therefore include
$$
 z_*+g(i+\ell j),\qquad 0\le i\le I=\lfloor N/R^{14}\rfloor,\quad
 0\le j\le J=\lfloor NT/R^{12}\rfloor ,
$$
with $z_*\equiv z\bmod g_0$. It suffices that $i+\ell j$ cover all residues modulo $Q$ in this box. After dividing the congruence by $g_0$, the remaining multiplier is invertible modulo $Q/g_0$.

**Exceptional multipliers.** If the box misses a residue, the lattice
$$
 \{(x/I,y/J): x,y\in\mathbb Z,\ x+\ell y\equiv0\bmod Q\}
$$
has covering radius at least $1/2$ by considering the centre of the unit square and the missing coset. Its dual has a nonzero vector of length at most $4$. Indeed take a shortest nonzero vector $v$ of the lattice, complete it to a basis and reduce the parallel component of the second vector to at most $|v|/2$ in absolute value. The perpendicular height $h'$ is at least $\sqrt3|v|/2$. Rounding first between parallel lines and then along a line gives covering radius at most $(h'+|v|)/2$, so $h'\ge1/4$. The dual vector perpendicular to $v$ has length $1/h'$.

The dual consists of $(I m/Q,J(m\ell/Q-a))$ for integers $m,a$, by pairing with the basis from $(Q,0),(-\ell,1)$. Hence after a possible sign change
$$
 1\le m\le4Q/I,\qquad |m\ell-aQ|\le4Q/J.
$$
The zero choice for $m$ cannot supply a short nonzero vector. There are $O(1+LR/I)$ choices of $a$ and $O(1+Q/J)$ choices of the integer error. For each, $m\ell$ is a fixed positive integer of polynomial size, with at most $n^{o(1)}$ divisors by the standard divisor bound. The number of exceptions is at most
$$
 n^{o(1)}(1+LR/I)(1+Q/J)=o(L/\log n)
$$
by the strict inequalities above, choosing $\eta$ sufficiently small. This proves the lemma.

## 2. Parameters and blocks

Take $\alpha>0$ by increasing it slightly if needed. Set $\beta+\sigma<1$, $\beta>\alpha$, $\lambda=\beta-\delta>\sigma$, with $\sigma,\delta$ as in Section 1.

* In case 1 impose $\beta>2D\delta$, $\beta-D\delta>\alpha$ and $\lambda>2\sigma$. In case 2 impose $\lambda>\alpha$ and $\beta>2\delta$. In case 3 impose $\min(\beta-\alpha,\beta-2\delta)>\gamma$.
* In cases 1 and 2 take $\sigma$ slightly above $\alpha/3$, $\delta$ just above $\sigma$ and $\beta$ just below $1-\sigma$. In case 3 take $\sigma$ slightly above $\alpha/4$, $\delta$ just below $2\sigma$ with $\delta+2\sigma>\alpha$ and $\beta$ just below $1-\sigma$. Substitution gives all the required strict inequalities.
* In case 4 we can increase $\alpha$ so $4/5<\alpha<1$. Choose $\sigma=(1-\alpha)/3$, $\delta=\alpha-\sigma$, $\beta=1-5\sigma/4$. Then $0<\sigma<\lambda=11\sigma/4<\beta/2$.

Choose $\eta$ sufficiently small after all these choices. Set $X=n^\beta$.

In cases 1–3 set $a=\lambda/\beta$ and $b=(\lambda+\eta)/\beta$, so $1/2<a<b<1$. There are $\gg X/\log X$ primes $q$ in $(X/2,X]$ with
$$
 L<\ell=P^+(q-1)\le LR
$$
where $P^+$ denotes largest prime factor. Indeed the proportion up to $X$ tends to $\log(b/a)$ by Shi's Theorem 4.1 and Lemma 4.2. For primes up to $X/2$ with the same absolute cutoffs the exponents tend to $a,b$, so squeezing between fixed exponents gives the same proportion. Subtract and use the prime number theorem.

Discard primes $q$ dividing $\prod_{1\le i\le\lfloor\log_2 n\rfloor}(2^i-1)$, at most $O(\log^2 n)$ primes. Group by $\ell$ and discard groups with fewer than $T/R^2$ members. This costs at most $LT/R=o(X/\log X)$. Each group contains at most $T$ members by $q\equiv1\bmod\ell$, so $\gg L/\log n$ groups survive.

In case 4 take primes $\ell\in[L,2L]$. For all but $o(L/\log n)$ of them the interval $(X/2,X]$ contains $\gg X/(L\log X)$ primes $q\equiv1\bmod\ell$. Indeed $2L$ lies below $X^{1/2}$ by a fixed power. Apply the [Bombieri–Vinogradov theorem](https://kskedlaya.org/18.785/bombieri.pdf) at the two endpoints. The total error in the prime counts is $O(X/\log^4 X)$, while each main term is of order $X/(L\log X)$. Even after the same exclusions of prime divisors as above we have $\gg L/\log n$ groups with at least $T/R^2$ members. No largest-factor asymptotic is needed here.

Within each group the cofactors $t=(q-1)/\ell$ are distinct even integers at most $T$. By Section 1 for $\gg L/\log n$ distinct $\ell$ we may choose at most $4N$ distinct primes summing to $n$ modulo $Q$. Their sum is $O(NX)=o(n)$. Use these as prime block sizes.

Fix a power of two $u$ with $B=2^u\ge D+1$, using $D=1$ for forests. Take $r$ least with $r\ge 6N$ and $r\equiv1\bmod(B-1)$. Make the remaining vertices into blocks of power-of-two sizes at least $Q$ so the total number of blocks is $r$. Binary expansion uses at most $O(\log n)$ more blocks, and splitting larger powers in half gives every intermediate count up to $(n-o(n))/Q$, which dominates $N$ since $\alpha+\sigma<1$.

## 3. Internal orbit graphs

On a selected prime block $\mathbb F_q$ use translations and multiplication by the subgroup of order $\ell$. Each internal edge orbit consists of pairs with differences in a coset of the subgroup $L'$ of order $2\ell$, accounting for both signs. Scaling makes this coset $L'$.

In case 1 every $j$ distinct vertices, $1\le j\le D$, have
$$
 q(2\ell/(q-1))^j+O_D(\sqrt q)
$$
common neighbours. Write the indicator of $L'$ as the average of the powers of a character of order $t=(q-1)/(2\ell)$ with kernel $L'$, extending all characters by zero at zero. For distinct shifts $v_i$ the all-trivial term before averaging contributes $q-j$. Any other term is a character sum for $\prod_i(x-v_i)^{e_i}$ with $0\le e_i<t$ and some positive exponent, omitting at most $j$ points. This polynomial is not a $t$-th power and has at most $j$ distinct roots. The [multiplicative Weil bound, Theorem 5](https://page.mi.fu-berlin.de/szabo/PDF/SubgraphsPNG.pdf#page=35) gives the estimate. The main term is $\gg n^{\beta-D\delta}$, dominating both $\sqrt X$ and $h$ by the two inequalities on $\beta$ involving $D$. Thus the specified pattern embeds greedily in an order with at most $D$ earlier neighbours at every step.

In case 2 greedy embedding works directly since $2\ell>h$. In case 3 the adjacency matrix $A$ of this regular graph has norm at most $\sqrt q$ on the space orthogonal to constants, by additive Fourier diagonalization and the Gauss sum bound applied to the same character expansion. Indeed on every nonconstant additive character its eigenvalue is a sum of that character on $L'$, an average of Gauss sums with the principal multiplicative character contributing $-1$. For $S$ of size $1\le s\le2h$ this gives
$$
 \|A1_S\|^2\le (2\ell)^2s^2/q+qs.
$$
By Cauchy–Schwarz its support has size at least
$$
 \frac{s}{s/q+q/(2\ell)^2}.
$$
The denominator is $o(n^{-\gamma})$ since $\beta-\alpha>\gamma$ (choose $\beta$ close enough to its upper endpoint) and $\beta(2a-1)>\gamma$. Even after removing $S$, there are at least $(n^\gamma+3)s$ neighbours. Join the forest components along a chain using one vertex per component to obtain a tree of maximum degree at most $n^\gamma+2$. The [Friedman–Pippenger embedding theorem](https://www.math.tau.ac.il/~krivelev/embed.pdf#page=9) embeds it. In case 4 the [Bourgain–Glibichuk–Konyagin estimate](https://perso.univ-st-etienne.fr/grekos/SB13.pdf#page=10) gives nonprincipal eigenvalues $O(|L'|q^{-c})$ for some fixed $c>0$ and the subgroup $L'$ of order $2\ell$, since its order exceeds $q^{\lambda/(2\beta)}$. The preceding support bound now has denominator $s/q+O(q^{-2c})=o(1)$ for $s\le 2h$. Thus the same tree argument applies for any fixed degree bound. In every case each internal prime orbit contains a forbidden member.

## 4. One alternating sum

On each power-of-two block use independent field translations and a primitive field multiplier. Synchronize the latter by taking just one generator acting as these primitive multipliers simultaneously. Use the prime block actions independently. All internal ordinary block edges form one orbit per block, containing a clique of order at least $h$. Between any two blocks all edges form a single orbit by translations.

Suppose the test nonevasive. Its rejected complex satisfies Shi's Proposition 2.1 for each of these groups. Indeed the ordinary translations form a normal elementary abelian two-group. The subgroup generated by all translations and the synchronized multiplier is normal with quotient an $\ell$-group. Modulo the ordinary translations that subgroup is cyclic because the prime translations have distinct prime orders coprime to the synchronized multiplier order by the exclusions in Section 2. Thus the alternating sum on invariant rejected graphs with sign given by parity of the number of selected edge orbits is divisible by $\ell$.

No internal orbit is possible. In cases 2–4 each cross orbit is a complete bipartite graph with both sides of size at least $h$, so it too contains the forest. The only rejected invariant graph is empty, with signed sum one, a contradiction even for the arbitrary increasing property stated above.

In case 1 the remaining choices correspond to graphs $J$ on $r$ labelled blocks, accepted precisely when some forbidden member admits a homomorphism to $J$. Indeed every block has size at least $h$ so one may separate all preimages. Thus every surviving $\ell$ divides the same integer
$$
 A_r=\sum_{J\mid \, H\not\to J\ \forall H\in\mathcal F_n}(-1)^{|E(J)|}.
$$


The sum is odd. As in Shi's Lemma 3.2, act on $B$ vertices by the automorphisms of the binary tree of depth $u$. Modulo two only fixed graphs matter. Each outside vertex sees all or none of the block. Selecting $j$ of its $u$ internal edge orbits, indexed by first differing bit, yields a graph homomorphically equivalent to $K_{2^j}$ by projection to the selected bits and the section fixing the other bits. These maps respect all outside adjacencies. Intermediate choices cancel since $\binom uj$ is even for $0<j<u$. The full choice is excluded because the $D$-degenerate pattern is $(D+1)$-colourable. The empty choice collapses to a single vertex. Thus $A_r\equiv A_{r-B+1}$ modulo two, and iteration ends at $A_1=1$.

Finally in case 1, $\log|A_r|\le\binom r2\log 2=O(n^{2\sigma})$, while the product of the distinct surviving primes $\ell$ has logarithm $\gg X^a$ by Section 2. This is impossible since $\lambda>2\sigma$ in case 1. The contradiction proves all four claims.
