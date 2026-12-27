# Arbitrary Diophantine traces in a single family of locally isomorphic rings

Let $\mathcal O_L$ denote the algebraic integers of a field $L$ algebraic over $\mathbb Q$. The subrings here contain $1$ but need not be Noetherian. Local comparison will mean scalar extension to $\mathbb Z_\ell$ at each rational prime $\ell$. We also obtain compatible isomorphisms of all reductions modulo positive integers, and of the inverse limits.

**Theorem 1.** There are a computable totally real infinite multiquadratic field $L$ with effective Northcott, an odd prime $p$, and one integer polynomial $Q(n,\mathbf x)$ of total degree four with the following properties.

For every $A\subseteq\mathbb N$ there is a ring
$$
 \mathbb Z+p\mathcal O_L\ \subseteq R_A\subsetneq\mathcal O_L
$$
such that

1. Its fraction field is $L$, its normalization is $\mathcal O_L$, and its conductor is exactly $p\mathcal O_L$. In particular $R_A[1/p]=\mathcal O_L[1/p]$.
2. For every $n\ge 0$ the set of $R_A$-points of $Q(n,\mathbf x)=0$ is **finite**, and it is nonempty if and only if $n\in A$. Thus different traces give nonisomorphic rings.
3. All pairs $(\mathcal O_L,R_A)$ are isomorphic after tensoring with $\mathbb Z_\ell$ for **every** prime $\ell$. For all $\ell\ne p$ the identity suffices. In particular the rings have the same finite quotient rings.
4. The projection to $n$ is smooth and surjective with geometrically integral factorial fibers. It has a section over $\mathbb Q$ and over each $\mathbb Z_\ell$. Every fiber in the assertion has **infinitely** many points over the common normalization.
5. Among rings with decidable membership in this fixed $L$, the possible traces in this construction are exactly the computably enumerable sets. The realization is uniform from an enumeration index. More generally, given an oracle, the same assertion holds relative to that oracle.

The trace and point counts in (2) already work for a **plane quartic** of fixed shape whose coefficient parameter is a fixed polynomial in $n$. The total-degree-four model in (4) uses additional variables. The conclusion at the normalization depends on allowing many distinct outputs in the construction below.

## 1. A source of independent quadratic extensions

We use [T. Zhu, *Adding variables to smooth quartics*, Theorem 4.1 and its proof, pp. 10–13](https://hexagonmath.org/pdf/2612.09373v1#page=10). We specify the features of the **construction** used, since a partition into finite sets alone would not imply the result.

Take the first entry, with no localization and base field $\mathbb Q$. Fix a program $j$ printing $0,1,2,\dots$ on every input $e$. Write
$$
 m(e)=3001+147((j+e)^2+j)^2,\quad B=3\prod_{i=1}^8(m^2+i^2),\qquad
 f_m(X)=X^3-mX^2-(m+3)X-1.
$$
The plane equation, with $m=m(e)$, is
$$
 z^2=B f_m(BT^2),\qquad z=Y+B^2T^3.
$$
The sixth powers cancel in the expanded equation for $T,Y$. Zhu's field is built by adjoining independent square roots of positive rational integers, one per serviced request, in an effective sequence. Write $r_s=\sqrt{a_s}$ for the root added at step $s$ and $L_{<s}$ for the preceding field.

For each $(e,h)$ there is one such step serving output $h$ at $e$. The following facts are used.

* At this step there is a point with ordinary integer $T=t_s$ and $z=r_s$, where $a_s=B f_m(Bt_s^2)$.
* All points over $\mathcal O_L$ on this label occur in finite groups at its own output steps. For every point first appearing at step $s$, $T\in L_{<s}$ and $z\in L_{<s}(r_s)\setminus L_{<s}$. Hence the automorphism $\sigma_s$ changing the sign of $r_s$ alone sends $z$ to $-z$.
* The request of each step can be recovered by simulating the construction. The field has decidable membership and effective Northcott, meaning an effective listing up to any given absolute height bound.

Indeed the proof of Zhu's theorem starts with no points at the assigned labels. Test (i) rejects any new first coordinate outside the old field, and the prime for each other retained label excludes its new points. The inclusion of all potentially populated labels in the tested list and the finiteness of each new group are parts of that proof. With $T$ old, an old $z$ would also give an old $Y$, integral there by descent. The sign assertion follows since $z^2$ is old. The extra ramified prime at each step supplies independence. We take these preprint results as inputs.

## 2. A common prime detecting every omission

Choose one odd prime $p$ at which $f_{m(0)}$ is irreducible and $B(m(0))$ is a unit. Indeed $f_{m(0)}$ is an irreducible cubic by the rational root test and its transitive Galois group contains a 3-cycle, so this follows by Chebotarev. Throughout the proof we use inputs $e$ divisible by $p$. The two conditions then hold unchanged. At every point on such a label, $z$ is a unit at **every** place over $p$. In a finite multiquadratic layer the residue degree divides two, since the residue Galois group is cyclic of exponent at most two. Thus the cubic has no root in the residue field, proving the assertion. In particular all the corresponding $a_s$ are $p$-adic units.

For a set $I$ of steps put
$$
 M_I=\mathbb Q(r_s:s\in I),\qquad R(I)=\mathcal O_{M_I}+p\mathcal O_L .
$$
If a step $s$ serving such a label is in $I$, its displayed point belongs to $R(I)$. If it is omitted, **none** of its points can belong to $R(I)$. Indeed $\sigma_s$ acts as identity modulo $p\mathcal O_L$ on $R(I)$, whereas $\sigma_s(z)-z=-2z$ is a unit above $p$.

Whenever one such step is omitted, the conductor is exactly $p\mathcal O_L$. If $x\mathcal O_L\subset R(I)$, then $x$ and $xr_s$ are both fixed modulo $p$ under $\sigma_s$, giving $2xr_s=0$ modulo $p$. The element $r_s$ is invertible modulo $p$ because $a_s$ is prime to $p$. Thus $x\in p\mathcal O_L$, as required. The statements on fractions and normalization follow since $p\mathcal O_L\subset R(I)$ and every element of $\mathcal O_L$ is integral over $\mathbb Z$.

Membership in $R(I)$ is uniformly decidable given a membership oracle for $I$. For $x\in\mathcal O_L$ find a finite layer containing $x$ by enumeration. Test whether each omitted sign of this layer fixes $x$ modulo $p\mathcal O_L$ by integrality of the difference divided by $p$. Necessity was just proved. For sufficiency sum all translates under the finite group generated by those omitted signs. The sum belongs to $\mathcal O_{M_I}$ by the independence of the radicals, and modulo $p$ it equals $2^k x$ for some $k$. Multiplication by an integer inverse of $2^k$ modulo $p$ finishes the test.

## 3. Reserving infinitely many indices on both sides

Call the steps serving our program at $p$-multiple inputs eligible. If some eligible $a_s$ is a nonsquare in $\mathbb Q_p$, fix one such step $s_*$ and choose $c$ larger than its input divided by $p$. Always include $s_*$ in $I$. If there is none take $c=0$ with no distinguished step. The choice concerns fixed constants independent of the desired trace.

Use the following three sets of inputs, for $n\ge 0$:
$$
 p(3n+c),\qquad p(3n+c+1),\qquad p(3n+c+2).
$$
Call the corresponding steps the variable pool. Include all steps of the middle column and none of the last. In the first column include at most one output step per $n$. Apart from the distinguished step, omit all steps outside the pool.

Given an enumeration of $A$, include the step of the first column for $(n,h)$ exactly if $n$ first appears in the enumeration at time $h$. This is a bounded test, so $I$ is decidable and the preceding membership algorithm applies. For arbitrary $A$ one may instead use the step for $(n,0)$ precisely when $n\in A$. Conversely the trace is enumerable from any membership oracle for the ring by searching tuples of algebraic integers. This proves the effectiveness assertions. The omission test gives the precise nonemptiness equivalence, and at most one finite group can contribute. All output groups contribute over $\mathcal O_L$.

Substitute $e=p(3n+c)$ in the plane equation, then use [the exact quartic lift, Theorem 1](Smooth.md) **after** substitution, retaining $n$ as the base. Its bijection applies to all our rings, including the normalization, since they consist of totally real algebraic integers. Its geometric and local assertions give (4).

## 4. Local isomorphisms with the normalization marked

At $p$, for every step $s$ of the variable pool replace $r_s$ by $u_s=r_s$ if $a_s$ is a $p$-adic square and by $u_s=r_s r_{s_*}$ otherwise. Then $u_s^2$ is a $p$-adic square unit since for odd $p$ there are only two unit square classes. Keep all radicals outside the pool unchanged. These generators are still independent and the selected ones generate the same $M_I$ as before, since the distinguished one, if needed, is always selected.

For a finite selection of the unchanged generators with field $F$, and any finite set $J$ in the pool, one has
$$
 \mathcal O_{F(u_s:s\in J)}\otimes\mathbb Z_p
 =(\mathcal O_F\otimes\mathbb Z_p)[u_s:s\in J]
 \simeq \prod_{1\le i\le 2^{|J|}}(\mathcal O_F\otimes\mathbb Z_p).
$$
Indeed each successive quadratic polynomial splits over $\mathbb Z_p$ with roots differing by a unit. Independence gives the full dimension over $\mathbb Q_p$, and the displayed product of integrally closed local factors is already the maximal order. Passing to directed unions gives the corresponding presentation in $L$ and separately in $M_I$.

Normalize each $u_s$ in this tensor product by dividing by a chosen $p$-adic unit square root of $u_s^2$. The normalized generators are independent signs, subject only to commutativity and square one over the unchanged part, by the finite presentations just proved. Any permutation of these signs extends to an automorphism fixing the unchanged part. Both the selected and unselected parts of the pool are countably infinite by construction, so a permutation carries any one selection to any other and carries the indicated subalgebras for $M_I$ onto one another. It consequently also carries $R(I)\otimes\mathbb Z_p$ onto the corresponding subring, since this is the sum of the selected subalgebra and $p(\mathcal O_L\otimes\mathbb Z_p)$ by flatness. At all other primes the ambient and smaller rings already agree after tensoring. Reduction modulo prime powers and the Chinese remainder theorem give compatible isomorphisms modulo every positive integer. Any homomorphism onto a finite nonzero ring factors through such a reduction by taking the characteristic. This proves the theorem.

## 5. An analytic-complete problem inside this one local class

There is a uniformly decidable sequence of subrings as above with uniformly decidable traces, each containing every prime power and free monoids of every finite rank, for which the existence of an infinite-rank multiplicative semigroup in the positive trace is $\Sigma^1_1$-complete.

Indeed use the classical effective tree normal form for analytic sets (G. E. Sacks, *Higher Recursion Theory*). Choose a uniformly decidable family of trees on finite strings of naturals with analytically complete infinite-branch problem. Index primes effectively by the vertices of the following graph. Use all finite strings, joining two distinct strings exactly when they belong to the tree and one extends the other. Adjoin disjoint complete graphs of each finite size. Take as trace those positive integers whose prime support is a clique. This is uniformly decidable, so apply the construction with output zero for every selected input.

The union of supports in a multiplicative semigroup in the trace is a clique by pairwise multiplication. Infinite rank of the prime valuation vectors requires infinitely many primes. An infinite clique must come from an infinite chain of strings, yielding a branch. Conversely any branch supplies infinitely many free prime generators in the trace. Thus the problem is equivalent to the tree problem. The field, normalization, conductor, polynomial, local isomorphism class and even the available global points over the normalization are fixed throughout. Only the decidable subring varies.
