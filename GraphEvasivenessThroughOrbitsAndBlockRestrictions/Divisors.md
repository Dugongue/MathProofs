# Cyclic edge orbits, large matchings and a divisor identity for evasiveness

Throughout, $P$ is an isomorphism-invariant increasing property of simple graphs on $n\ge2$ vertices with $P(\varnothing)=0$. There are no closure assumptions under homomorphisms or vertex identifications. An accepted witness may be accompanied by arbitrary additional minimal witnesses. The results apply also to $P^\vee(G)=1-P(\overline G)$ for any nonconstant increasing property, since complementing answers and input bits preserves deterministic query depth.

## 1. Results

Let $Q$ be the largest prime power dividing $n$. If $n$ has at least two distinct prime divisors, let $p_1<p_2$ be the smallest and largest of those primes and set
$$
                        R=\max(Q,p_1p_2).
$$
Put $R=n$ for prime powers.

**Theorem 1.** Each of the following conditions suffices for deterministic query depth $\binom n2$.

1. $n$ is even and $P$ accepts a perfect matching.
2. $n$ is odd and $P$ accepts a matching of $(n-n/R)/2$ edges with the remaining vertices isolated.
3. $P$ accepts the disjoint union of $n/Q$ copies of the complete bipartite graph $K_{\lfloor Q/2\rfloor,\lceil Q/2\rceil}$.
4. $n$ is the product of two distinct primes and $P$ accepts an $n$-cycle.

In particular every order admits a sufficient matching witness of size $n/2-O(n/\log n)$, and at every product of two distinct primes a maximum matching suffices. A smaller matching or a subgraph of any displayed witness suffices by monotonicity. Part 4 works for all properties between the test for a nonempty graph and Hamiltonicity, including properties that accept many non-Hamiltonian graphs. Here the property need not reject any particular non-Hamiltonian graph other than the empty graph.

The bipartite witness has $n\lfloor Q^2/4\rfloor/Q$ edges. In particular any forest consisting of any number up to $n/Q$ of bipartite trees fitting the two part sizes separately, padded with isolates, is a sufficient witness. The criterion works equally well for disjoint dense bipartite pieces. See [the earlier linear-forest criterion](../EvasivenessBeyondHomomorphisms/Forests.md) for a different range of component sizes.

**Theorem 2.** For a divisor $d\mid n$, let $a_d$ be the signed sum of the rejected cyclic graphs on $\mathbb Z/n$ whose selected differences generate the subgroup of order $d$. The sign of a set of differences is $(-1)$ to the number of selected unordered pairs $\{x,-x\}$, counting an involution as one pair. In particular $a_1=1$. If $P$ is nonevasive and accepts a Hamiltonian cycle, then for each prime $p\mid n$ with $p^e\Vert n$, $m=n/p^e>1$,
$$
                        \sum_{j=1}^{e} a_{n/p^j}=0.                \tag{1}
$$
In particular, if $p\Vert n$ and $n/p>1$ is squarefree, $P$ must accept $pK_{n/p}$, the disjoint union of $p$ cliques. More generally, if $d>1$ divides $n$, some prime $p\mid n$ does not divide $d$, and $P$ accepts every cyclic graph whose generated subgroup has order **divisible by $pd$**, nonevasiveness forces $a_d=0$. For squarefree $d$ it therefore forces acceptance of $(n/d)K_d$.

The last result isolates exact component orders without assuming anything about cyclic inputs at incomparable divisors. The new step is to allow independent translations on cosets of a **variable** subgroup, then sum the fixed-set obstructions over the subgroup lattice. Part 2 of Theorem 1 combines these identities across component orders.

## 2. The signed test

For a permutation group $G$ of the vertices write $o_G(A)$ for the number of edge orbits in a $G$-invariant graph $A$. Suppose $G$ has a normal subgroup of prime-power order with cyclic quotient, allowing the trivial normal subgroup. If $P$ is nonevasive, then
$$
       \sum_{A\text{ invariant under }G,\ P(A)=0}(-1)^{o_G(A)}=0.  \tag{2}
$$
Indeed nonevasiveness gives a collapsible complex of rejected graphs in the nonconstant case. Its fixed set has Euler characteristic one by the Smith and Lefschetz argument. Collapsing every selected edge orbit to one coordinate identifies that set with the realization of the complex of rejected orbit sets. Including the empty face gives (2). For the constant zero property sum all subsets of edge orbits. See [Kahn, Saks and Sturtevant](https://doi.org/10.1007/BF02579140), [Miller's exposition](https://arxiv.org/abs/1306.0110), and the [signed-count formulation](../GraphEvasivenessTheorems/CombHamilton.md).

For comparison, [Ganz on homomorphism-increasing properties](https://hexagonmath.org/2612.05897v1) exploits acyclicity of orbit complexes and compares different internal layers using homomorphisms. The tests below use monotonicity solely for containment.

## 3. Actions on equal cells

For any prime power $q\mid n$ write $b=n/q$. Partition the vertices into $b$ cells indexed by $\mathbb Z/b$, with coordinates in $\mathbb F_q$ inside a cell. Use the normal group of independent additive translations and adjoin one permutation rotating cells by one, multiplying coordinates by a primitive element on wrapping around. Its $b$-th power multiplies every coordinate by that element. This gives an admissible group as in (2). There is a single internal edge orbit $bK_q$. For each nonzero cyclic distance between cells there is one more orbit, consisting of the complete bipartite blocks on successive cells in each distance cycle. An antipodal pair is simply one complete bipartite block.

Each orbit contains $bK_{\lfloor q/2\rfloor,\lceil q/2\rceil}$. Partition every cell into a first part of size $\lfloor q/2\rfloor$ and a second part of size $\lceil q/2\rceil$. Send the first part to the second part of the next cell around the distance cycle, taking all edges between those parts. This also works for a cycle of length two. Inside a clique use both parts of that cell. In particular, $q=2$ proves part 1. Compare the action for twice a prime in [Angel and Borja, Proposition 4.4](https://arxiv.org/abs/1603.04412).

Each vertex belongs to exactly one of the chosen copies. This proves part 3 for all $q=Q$. In every case acceptance of the displayed witness makes every nonempty invariant graph accepted, contradicting (2).

We also record that if $n$ is odd then a single cross orbit of distance $h$ contains a matching leaving exactly $\gcd(h,b)$ vertices uncovered. Each distance cycle has odd length $L=b/\gcd(h,b)\ge3$. Its blowup by independent $q$-sets has a spanning cycle by taking $q$ consecutive laps, visiting one fresh vertex of each cell on every lap and closing back to the start. Each such cycle leaves one uncovered vertex. The internal orbit leaves $b$ uncovered vertices. Thus if $R=Q$ part 2 follows as well.

## 4. The two-prime threshold

Suppose $n$ is odd and $T=p_1p_2>Q$. Assume $P$ accepts the matching leaving $n/T$ vertices isolated and is nonevasive. Take the regular cyclic action on all $n$ vertices. A graph with generated subgroup of order $d$ has $n/d$ components, each a connected cyclic graph on $d$ vertices. Each has a spanning path. To see this, adjoin the generating differences one at a time. At each enlargement the cosets of the previous subgroup cycle under addition of the new difference. Use a translated copy of the old path on each successive coset starting at the vertex reached by adding this difference to the previous endpoint. Consequently if $d\ge T$ then $P$ accepts the graph by the matching test.

Fix any $d\mid n$ with $1<d<T$. If $p_2\nmid d$, take $p=p_2$. Otherwise take $p=p_1$, which does not divide $d$ since $d<T$. In either case $pd\ge T$. By the last assertion of Theorem 2, proved independently in Section 5, $a_d=0$. For $d\ge T$ all graphs under consideration are accepted, also giving $a_d=0$. This leaves just $a_1=1$ in (2), impossible. The asymptotic conclusion follows from $Q\gg\log n$, since $Q$ bounds every prime power dividing $n$, so $n$ divides $\operatorname{lcm}(1,\dots,Q)$ and Chebyshev's estimate bounds its logarithm by $O(Q)$.

For any $d\mid n$, the signed sum over **all** cyclic graphs with generated subgroup of order $d$ equals the arithmetic Möbius function $\mu(d)$. Indeed the sum over the subgroup orders dividing $d$ is the alternating sum over a simplex of differences. This gives one at $d=1$ and zero otherwise.

For part 4 write $n=pq$ with $p,q$ distinct primes. In the action with cell size $q$, each cross orbit contains a spanning cycle. Indeed the distance cycle is a single $p$-cycle when $p>2$, and when $p=2$ the graph is $K_{q,q}$. Thus $pK_q$ must be rejected, and interchanging $p,q$ gives rejection of $qK_p$. All disconnected cyclic graphs are now rejected. Every connected cyclic graph has a spanning cycle. For this last standard fact, start with a generating difference of order at least three and its cycle on the generated subgroup. Such a difference exists because there is at most one nonzero involution. For each subgroup enlargement use the old cycle on every coset and join consecutive coset cycles by a two-edge exchange. Delete a common translated edge in each of the two consecutive cosets and insert the two edges between corresponding endpoints in the new difference. Alternate between two distinct old edges for successive exchanges so each needed edge is still present. This gives a single spanning cycle. The rejected sum is now $1-1-1=-1$, again impossible.

**A spanning forest version.** Fix any prime divisor $s$ of $n$ with at least one other prime divisor of $n$. If $P$ accepts the spanning forest
$$
                    \frac{n}{s\ell} P_{s\ell}
$$
for **each** prime $\ell\ne s$ dividing $n$, where $P_i$ denotes a path on $i$ vertices, then $P$ is evasive. Indeed every cyclic graph with generated subgroup order divisible by some $s\ell$ contains that forest by cutting its component paths. For $d>1$ not divisible by $s$, the last part of Theorem 2 with $p=s$ eliminates $a_d$ under nonevasiveness. For $d>1$ a pure power of $s$, take $p=\ell$ instead. The other $a_d$ with $d>1$ vanish directly by acceptance, again contradicting (2). The same proof only needs acceptance of every cyclic graph with generated order divisible by some $s\ell$.

## 5. A simultaneous identity for arbitrary divisors

We prove a general form of Theorem 2 using the cyclic group $V=\mathbb Z/n$. Choose a prime power $q\mid n$, let $U$ be its subgroup of order $q$, and put $M=V/U$. For each subgroup $D\le M$ let $L_D$ be its preimage in $V$. Define $G_D$ by the cyclic translations of all of $V$ together with the independent translations by elements of $U$ on each coset of $L_D$. The latter translations form a normal prime-power group and the quotient is cyclic. An orbit of edges of $G_D$ is an ordinary signed difference pair if the difference belongs to $L_D$. Otherwise it is an entire signed pair of $U$-cosets of differences. This follows by using independent translations at the two ends.

Let $b(H,D)$ be the signed sum of rejected $G_D$-invariant graphs with generated subgroup exactly $H\le V$, signs taken in the edge orbits of $G_D$. These graphs are cyclic. Write $\bar H$ for the image in $M$.

* For fixed $H$, the number $b(H,D)$ depends only on $D\cap\bar H$. If $U\le H$, the partition of differences in $H$ follows this assertion directly from the orbit description. If $U\not\le H$, an orbit using a difference outside $L_D$ would generate a subgroup containing $U$, by subtracting two differences in a full coset. Thus in this case
$$
 b(H,D)={\bf1}_{\bar H\le D}\,a_{|H|}.
$$

* If $\Delta$ is a subgroup of $M$ and $\Delta\not\le\bar H$, then
$$
 \sum_{D\le\Delta}\mu(|\Delta|/|D|)\, b(H,D)=0 .
$$
Indeed on the divisor lattice choose a prime whose exponent in $|\Delta|$ exceeds its exponent in $|\bar H|$. Terms of nonzero Möbius weight pair by lowering this exponent of $|D|$ from the maximum to one less. The intersection is unchanged and the sign reverses.

Sum (2) over $D\le\Delta$ with these weights. The first observation and ordinary Möbius inversion give
$$
 0=\sum_{\substack{H\le V,\ U\not\le H\\ \bar H=\Delta}} a_{|H|}
    +\sum_{\substack{H\le V,\ U\le H\\\Delta\le\bar H}}
       \ \sum_{D\le\Delta}\mu(|\Delta|/|D|)\, b(H,D).                \tag{3}
$$
This is a necessary identity for every nonevasive property, with no assumption about the accepted inputs. The formula is unaffected by an edge orbit corresponding to a single involution because it counts **orbits**, not individual oriented differences.

Take $q=p^e$ the full power dividing $n$ and $\Delta=M$. The first sum is exactly the sum in (1) since $|M|$ is prime to $p$. In the second sum only $H=V$ is possible, whose graphs are connected cyclic graphs. They are all accepted by the preceding spanning-cycle argument when $P$ accepts a Hamiltonian cycle. This proves (1). If $p\Vert n$, it gives $a_{n/p}=0$. Rejection of $pK_{n/p}$ would force rejection of every graph in that sum by monotonicity, giving $\mu(n/p)\ne0$ for squarefree $n/p$.

For the more general assertion take $q=p$ with $p$ any prime divisor of $n$ absent from $d$, and let $\Delta$ have order $d$. In the first sum only $|H|=d$ occurs, since $U\not\le H$ means $p\nmid |H|$. In the second sum $|H|$ is divisible by $pd$. All those terms vanish under the stated multiple-order hypothesis. This proves Theorem 2.

**Consequence.** For squarefree $n$ with at least two prime factors, any nonevasive property accepting an $n$-cycle would have to accept every $pK_{n/p}$ for primes $p\mid n$. More generally it must accept every $(n/d)K_d$ with $1<d<n$ such that all connected cyclic components of strictly larger multiple order already trigger acceptance on repetition to order $n$. The distinction between accepting the clique union and accepting every connected cyclic graph on its components is essential. In particular these constraints alone do not solve the unrestricted conjecture.

**Further consequence for sparse witnesses.** If $n$ is squarefree and $p\mid n$ with $n/p>1$, every increasing property accepting an $n$-cycle but requiring some connected component of order greater than $n/p$ is evasive. This follows from the forced clique union. For example one may combine the test for containing a Hamiltonian cycle with arbitrarily many unrelated monotone tests that require such a component.
