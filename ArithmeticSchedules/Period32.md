# Recovering eventual exact schedules by integral lifts

Write $G[a]$ for the strong product with $a_i$ copies of each graph $G_i$, $|a|=\sum a_i$, and $S=\{a: \alpha(G[a])=K^{|a|}\}$. We use finite connected graphs with $\Theta(G[a])=K^{|a|}$ for all $a\in\mathbb N^d$, $K\ge2$ integral, and include zero via the empty product. For any additive monoid $M$ containing zero put
$$
E(M)=\{a:ta\in M\text{ for all sufficiently large integers }t\}.
$$
This records the exact eventual pattern separately on every ray. In fact on a primitive ray $v$ the successful positive multipliers eventually coincide with the multiples of their gcd $g_M(v)$, with gcd zero for the empty list. A finite sublist achieves a positive gcd. After division by that gcd, the nonnegative sums fill all residues modulo the first reduced generator, since a submonoid of a finite group is a subgroup. Adding the first generator fills the tail.

**Theorem 1.** Let $B$ be the absolute integer of [the determinant construction](../ExactScheduleRealization/ShahExactPhase31.md). Suppose $M\subseteq\mathbb N^d$ is computably enumerable and additive, and for each prime $p\mid B$ the valuations $v_p(g_M(v))$ of its nonzero ray gcds are uniformly bounded over primitive $v$. Then there are graphs as above with
$$
M\subseteq E(S),\qquad S\subseteq E(M),\qquad E(S)=E(M).
$$
The construction is effective given the bounds. In particular this applies to arbitrary enumerable direction sets closed under rational convex combinations with any compatible enumerable monoid having bounded periods. There is no restriction on the other prime factors.

The proof combines an integral reading at the original length with the determinant at an amplified length. We also give a construction with unbounded periods at every prime.

## Integral lift lemma

Let $A$ be any enumerable set of rational pairs $(x,y)$ with $x$ in the probability simplex on $d$ letters and $y\in[0,1]^k$. We can impose the following additional test alongside the determinant construction.

* At an actual success $a$ of length $n>0$, some $b\in\{0,\ldots,n\}^k$ satisfies $(a/n,b/n)\in\operatorname{conv}_{\mathbb Q} A$.
* Whenever $(a/n,b/n)\in A$ for integral $b$, this test has ordinary permutation witnesses at every sufficiently large multiple of $a$.

Use the [simultaneous reading lemma](../ExactScheduleRealization/SimultaneousReading.md) and [permutation transfer](../ExactScheduleRealization/ShahExactTiles31.md), allowing arbitrary finite colors. A tile system uses two generators required to commute by a global commutator loop. For triples, refine each central tile by its proposed right and upper tiles, allow only legal patches and impose consistency by successor rules. Use inverses of the forward actions for conjugation to read the successors. The conjugated neighbor projections then equal the sums of refined projections displaying the corresponding neighbor, by the transition inclusions and summation to the identity. Thus one obtains the commuting triple partitions of [the rational direction recognizer](../AttainmentDirectionsAndRealization/ShahCone30.md). Different tests use separate generators and a common refinement of site labels with the same visible color. Ordinary witnesses at the same counts can be transported by color-preserving bijections onto the same sites. No commutation between different tests is required.

In the recognizer of §§2–3 of that reference add $k$ vertically constant bit tracks alongside the vertically constant visible colors. Treat each bit as another frequency coordinate with its own round guesses, accumulator and zero test, and accept precisely the tuples in $A$. In the second mode use counter values $5^{-m}$, multipliers $1/5,5,1$, the same adjacent-bit positivity guard and the enlarged carry and clock alphabets of the determinant construction. The simultaneous spectral argument there applies unchanged. In detail, horizontal conjugation averaging removes carry differences, the averaged tracks commute with vertical translation and row controls, and on the complement of the accepted joint eigenspaces the clock determinant forces a nonzero halt projection. A nonzero return path from halt in that complement would force the averaged coordinates to have the guessed rational eigenvalues by the accumulator zero tests and certify acceptance by the counter program, a contradiction. The additional tracks need no sum constraint. Use two disjoint modes with counter base and clock primes $(2,3)$ and $(5,7)$ as in the determinant construction, with arbitrary idle time after acceptance.

Evaluate the averaged coordinates on the common fixed unit vector of simultaneous reading. Horizontal averaging leaves these expectations unchanged. They are exactly $a/n$ and $b/n$ for integral counts in one label array. The joint spectral decomposition expresses these expectations as a finite real convex combination of accepted rational tuples. A rational combination exists by dropping affine dependencies until the positive support is affinely independent and solving the rational linear system.

Conversely, take denominator $n$ for the accepted tuple. The visible color word of period $n$ is given by the sorted events of the direction recognizer. Each extra bit of mean $u$ uses differences of $\lfloor ju\rfloor$ and hence period $n$. Its accumulator uses the same floor-difference rule and carries as a color, with discrepancy at most one for the bit. For mode $(l,p)$ choose the total height $l^s$ sufficiently large by idling. The clock and counter denominators involve only $l,p$, and all accumulator denominators divide $n$. Thus width $n l^i p^j$ suffices for some $i,j$, including the carries by cancellation of the linear terms. The two modes give coprime multipliers, so disjoint unions give every sufficiently large multiplier. This proves the lemma.

The determinant test retains its conclusion $B^u a\in M$ for some $u$ when combined with this test. Indeed the joint transfer has dimension $nR^{hn}$ with $h$ generators and $R$ a power of the same absolute alphabet size. Its visible color ranks are $a_iR^{hn}$. The trace argument uses only the two generators of its own test and the corresponding coarse labels, so gives $R^{hn}a\in M$. Conversely the ordinary witnesses of both tests exist at all sufficiently large multiples of any $a\in M$ for which the integral lift is supplied.

## Residues on the smallest face

For $a\ne0$ with some positive multiple in $M$ write
$$
F_a=\{w\in M:ta-w\in M\text{ for some positive integer }t\},\qquad H_a=\mathbb Z F_a.
$$
This is a submonoid and contains every summand of each of its members. Moreover $a\in E(M)$ iff $a\in H_a$. For the reverse implication write $a=x-y$ in this group with $x,y\in F_a$. Taking $ta-y\in M$ gives both $ta,(t+1)a\in M$.

Choose $q$ supported on the primes of $B$ with exponents at least the respective bounds. In the lift take one block of $d$ auxiliary coordinates per residue $r\in(\mathbb Z/q)^d$. For every nonzero $w\in M$ enumerate the tuple with $x=w/|w|$, all blocks zero except block $r=w\bmod q$, where coordinate $i$ is
$$
\frac{w_i-\bar r_i}{q|w|},
$$
using the least nonnegative representative. Also include a second block at this residue equal to $x$ and zero at all other residues. These are integral lifts at length $|w|$.

At success, multiply the rational convex decomposition by $n$ and absorb the denominators $|w|$ into nonnegative rational coefficients $c_w$. Then $a=\sum c_w w$. Clearing denominators shows that every positively used $w$ belongs to $F_a$. The second blocks give integral $a_r=\sum_{w\equiv r}c_w w$, and the first give
$$
a_r-\Big(\sum_{w\equiv r} c_w\Big)\bar r\in q\mathbb Z^d.
$$
To ensure the parenthesized coefficients are integers, include also one coordinate per residue equal to $1/|w|$ there and zero elsewhere. This too has an integral lift. Consequently $a_r\in H_a+q\mathbb Z^d$ by choosing any used representative $w$ of that residue, with empty blocks contributing zero. Hence $a\in H_a+q\mathbb Z^d$.

Every torsion element of $\mathbb Z^d/H_a$ has its $B$-primary part killed by $q$. Indeed if $z$ represents an element of order $m$, write $mz=x-y$ with $x,y\in F_a$. Put $b=z+y$, so $mb=x+(m-1)y\in F_a$. If $b=0$ the element is trivial. Otherwise whenever $kb\in M$, it belongs to $F_a$ because $mkb\in F_a$. Hence $m\mid k$, and the gcd of successful multipliers of $b$ is exactly $m$. This divides the gcd at its primitive direction, by the eventual pattern on that ray. The asserted bound follows.

Now $[a]$ in this quotient is killed by a power of $B$ by the determinant test, and equals $q[z]$ by the lift. Thus $[z]$ is killed by $qB^u$, so $q[z]=0$. This proves $a\in E(M)$. The ordinary witnesses give the opposite inclusion $M\subseteq E(S)$. The ray description makes $E$ monotone and idempotent, finishing Theorem 1.

## Unbounded periods without excluded primes

**Theorem 2.** Let $T$ be an enumerable list of pairs $(e,m)$ with $e\ge0$ and $m>0$, having at most a fixed $k$ distinct entries per index. Three connected graphs realize, on the primitive rays $v_e=(1,e,e^2)$, exactly the eventual periods
$$
g_S(v_e)=\gcd\{m:(e,m)\in T\}.
$$
No bound on the integers or their prime valuations is required. The direction set can simultaneously be prescribed as the rational convex hull of the listed directions, and every direction in its relative interior can be given period one when the hull contains at least two points.

For the basic construction assign each new distinct entry at $e$ the next slot $j\le k$. With $N_e=|v_e|$, enumerate the lift
$$
x=v_e/N_e,\qquad y_j=1/(mN_e),\qquad y_i=0\quad(i\ne j).
$$
Use the integral lift alone. Each listed $mv_e$ has ordinary witnesses at all sufficiently large multiples. Every successful direction lies in the rational hull, and conversely sums after clearing denominators realize all that hull. On the ray $v_e$ the form $(e^2,-2e,1)$ forces every contributing point to have index $e$, since its value on $v_f$ is $(e-f)^2$. At length $tN_e$ the lifted integer in slot $j$ is therefore $t\lambda_j/m_j$ for convex weight $\lambda_j$. Summing gives $t=\sum_j m_j b_j$. This also places every actual successful multiplier inside the monoid generated by the listed entries at that index. Empty indices have no success.

For the optional interior assertion also enumerate every strict rational mixture of two or more distinct listed points with all auxiliary coordinates zero. Exposure keeps these tuples out of the preceding ray argument. Every rational relative interior point is such a mixture, by extending a short rational segment through it inside the hull and combining the rational representations of its endpoints. Its primitive length admits the zero integral lift and hence every sufficiently large multiplier succeeds.

These results concern eventual exact schedules. They leave the unrestricted one-shot question of [Shah, Question 1](https://hexagonmath.org/pdf/2612.11774v1#page=17) open.
