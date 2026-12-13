# When are the integers Diophantine in a ring of finite type?

Let $A$ be a commutative unital finitely generated $\mathbb Z$-algebra of characteristic zero, and put $A_{\mathbb Q}=A\otimes_{\mathbb Z}\mathbb Q$. A definition with parameters means an existential polynomial equation with finitely many fixed coefficients in $A$. The defined set must be exactly $\mathbb Z\cdot 1_A$. A definition simultaneous in all unital subrings has integer coefficients and must work even in $\mathbb Z$ itself.

Call a minimal prime $P$ of $A$ **horizontal** if $A/P$ has characteristic zero and **vertical** otherwise. On all minimal primes form a graph $\mathcal G$ joining distinct $P,Q$ whenever

$$
A/(P+Q)\ \text{is infinite}.
$$

**Theorem.** A single equation with parameters defines the integers in $A$ if and only if

1. $\operatorname{Spec} A$ is connected,
2. $A_{\mathbb Q}$ is reduced, and
3. all horizontal vertices lie in a single connected component of $\mathcal G$.

Vertical vertices may be used in the paths in condition 3. The same criterion holds for definitions by finite systems.

**Simultaneous version.** One equation defines the integers simultaneously in all unital subrings of $A$ if and only if conditions 1 and 2 hold and $\operatorname{Spec} A_{\mathbb Q}$ is connected.

The arithmetic input below is [Koymans and Pagano, *Hilbert's tenth problem via additive combinatorics*, Theorem 1.2](https://arxiv.org/abs/2412.01768), that $\mathbb Z$ is Diophantine in the ring of integers of every number field. In particular these results require neither an abc inequality nor a Diophantine definition of $\mathbb Z$ in any number **field**. The distinction matters because only finitely many rational primes can be inverted in the algebraic constants of a finite type domain. The strategy of constraining an auxiliary variable to constants is related to the arithmetic tests in [Jaswal and Ryan, §2.4](https://hexagonmath.org/pdf/2612.01489v1). Here a Pell equation and boundary divisors suffice.

## 1. The domain theorem with integer witnesses

**Lemma 1.** If $B$ is a finite type domain of characteristic zero, there is an integer polynomial $P(x,\mathbf y)$ defining $\mathbb Z$ in $B$ with witnesses in $\mathbb Z$ at every integer input.

**Step 1. A supply of algebraic constants.** Write $F=\operatorname{Frac}B$ and let $K$ be the algebraic closure of $\mathbb Q$ in $F$. This is a number field, since the degrees of its finite subextensions are bounded by $[F : \mathbb Q(\mathbf t)]$ for a transcendence basis $\mathbf t$. Choose a normal projective model $X/K$ of $F$ and an open subset where all generators of $B$ are regular. Write $D_1,\ldots,D_r$ for the prime divisors in its complement. For dimension zero there are none.

Choose a positive prime $d$ such that $d$ is a nonsquare in $K$ and in every residue field $\kappa(D_i)$. This is possible by avoiding ramification in their finitely many number fields of algebraic constants. In $F(\sqrt d)$ the valuations at the $D_i$ have unique extensions, since the reduced quadratic is irreducible and separable. Consider
$$
a^2-db^2=1,\qquad a,b\in B .
$$
On the normal projective model obtained by extending constants to $K(\sqrt d)$, the unit $a+b\sqrt d$ and its inverse $a-b\sqrt d$ are regular away from the inverse image of the boundary. At every prime divisor over a $D_i$ the conjugate elements have equal valuation, hence valuation zero since their product is one. No divisor maps into a subset of codimension two under the finite extension of constants. A rational function regular in codimension one on a normal projective variety is constant. Thus $a,b\in K$.

There are solutions in ordinary integers with $b\ne0$ divisible by any prescribed positive integer $m$. Take a positive power of a nontrivial infinite-order solution of the ordinary Pell equation which becomes the identity in the finite unit group modulo $m$.

**Step 2. A test containing the integers.** Choose distinct primes $p,q$ unramified in $K$ with $p\equiv1\bmod8$ and $q\equiv1\bmod 8p$. Then
$$
\Gamma(s)=(s^2-p)(s^2-q)(s^2-pq)
$$
has no root in $F$ since the quadratic subfields would ramify in $K$. It has a root modulo every positive integer. At odd primes away from $pq$ one of the three units is a square modulo the prime. At $p$ use $q$, and at $q$ use $p$ by quadratic reciprocity. Lift by Hensel's lemma. At $2$ use $p\equiv1\bmod8$. Combine by the Chinese remainder theorem.

Define $C(x)$ by allowing $x=0,\ldots,r$ or requiring
$$
a^2-db^2=1,\qquad b z=\Gamma(s),\qquad
b=w\prod_{i=0}^r(x-i)
$$
in $B$. Every integer passes with integer witnesses by Step 1 and the property of $\Gamma$. Conversely $b$ is a nonzero constant, so $x-i$ has no zeros away from the boundary, for each $i$. A nonconstant rational function on $X$ has a zero divisor of nonempty support, since otherwise its inverse is everywhere regular. The $r+1$ functions $x-i$ would therefore need $r+1$ pairwise distinct boundary divisors, which is impossible. We have proved
$$
\mathbb Z\subseteq C(B)\subseteq B\cap K .
$$

**Step 3. Integrality at finitely many places.** There is a finite set $S$ of finite places of $K$ such that $B\cap K\subseteq\mathcal O_{K,S}$. Indeed, take a closed point of the nonempty affine $K$-variety defined by the finitely generated $K$-subalgebra $K[B]\subset F$. Specialization maps $B$ into a number field extension and fixes $B\cap K$. The images of the finitely many generators have denominators at only finitely many places.

For clarity we give the local integrality argument. Enlarge $S$ to an even nonempty set of finite places. Choose a quaternion algebra over $K$ ramified precisely at $S$ by the quaternion classification over number fields. The set $T$ of reduced traces of elements of reduced norm one is existential over $K$. It consists of elements integral at $S$ and contains every $t$ for which $t^2-4$ is nonsquare in every completion at $S$. For the first assertion a negative valuation of $t$ would split $Z^2-tZ+1$ with distinct roots by the Newton polygon, impossible in the local division algebra. For the second, the quadratic field given by that polynomial embeds in the quaternion algebra by the Albert–Brauer–Hasse–Noether embedding criterion.

By weak approximation choose $b_0\in K$ with $b_0^2-4$ nonsquare at every place of $S$. Locally such a trace is obtained from any norm-one element other than $\pm1$ in a quadratic extension, for instance $u/\bar u$ for a suitable $u$. Choose $c\in K^\times$ with positive valuations sufficiently large on $S$ that $b_0+c\mathcal O_v$ stays in this open nonsquare condition at each $v\in S$. For $N$ larger than all those valuations,
$$
z\text{ integral at }S\quad\Longleftrightarrow\quad b_0+cz^N\in T .
$$
Indeed a pole of $z$ at any of these places gives a pole of the trace candidate there.

**Step 4. Restricting the number-ring definition.** Apply Koymans–Pagano Theorem 1.2 to $\mathcal O_K$. Take the resulting system over $K$ and add the integrality test of Step 3 on the input and on each original witness. Do not test the auxiliaries of those local tests. For an integer input the original witnesses are algebraic integers and the auxiliaries can be taken in $K$.

Fix an integral basis of $\mathcal O_K$. Expand each original witness in this basis, and each local-test auxiliary in the same rational basis of $K$. Retain $x$ as a single scalar. Expand all polynomial coefficients in the basis, clear rational denominators and set every coordinate to zero. Require $C(x)$ and impose $C$ on all coordinates of the original witnesses. For the auxiliary coordinates use $A_j/\Gamma(s)$ where all $A_j,s$ must satisfy $C$, clearing powers of $\Gamma(s)$ in the equations. At integer inputs the auxiliary coordinates can be taken rational, so one common multiple of their denominators of the form $\Gamma(s)$ supplies integer witnesses throughout.

Conversely all these coordinates now lie in $K$, and the original witness coordinates and the input lie in $\mathcal O_{K,S}$. The coordinate equations imply the original equations by taking their linear combination against the basis. This implication does not require linear independence over $K$. The local tests therefore make the input and original witnesses integral everywhere, which forces the input to lie in $\mathbb Z$.

Finite disjunctions over a domain are expressed by taking pairwise products of the equations in the two branches, with independent witnesses. The unused witnesses may be zero. Combine simultaneous equations by iterating $u^2-pv^2=0$ since $p$ is nonsquare in $F$. This proves Lemma 1.

## 2. Necessary conditions

Any nontrivial idempotent splices solutions at zero and one into a solution at that idempotent, which is not an ordinary integer. This proves condition 1 even with parameters.

**Nilpotents.** Suppose $A_{\mathbb Q}$ has a nonzero square-zero element. Among its nonzero multiples take one with maximal annihilator, which is prime by maximality. Clearing denominators and multiplying by an integer gives an element $a\in A$ with $a^2=0$ and nonzero rational image. Its annihilator in $A$ may initially be smaller than the contraction $\mathfrak p$ of the chosen prime. For each generator of $\mathfrak p$ the product with $a$ is integer torsion. Multiply $a$ by a common nonzero annihilating integer to get $\operatorname{Ann}_A(a)=\mathfrak p$. In particular $\mathfrak p\cap\mathbb Z=0$.

Put $L=\operatorname{Frac}(A/\mathfrak p)$. Suppose polynomials $F_i(x,\mathbf y)$ define the integers in $A$. Choose witnesses at all integers and reduce the tuples to $L$. In their Zariski closure over $L$ some irreducible component has nonconstant first coordinate since the integer inputs remain distinct. The selected points are dense there after removing the other components.

At its generic point there is an $L$-derivation of the function field sending $x$ to $1$. Extend $x$ to a transcendence basis and use separability in characteristic zero. Applying the derivation to the reduced equations gives
$$
F_{i,x}+\sum_j F_{i,y_j}v_j=0
$$
with $v_j$ rational functions on the component. Choose one selected point where these identities specialize. Clear denominators of the vector $(1,\mathbf v)$ in $L$, obtaining lifts $(c,\mathbf d)$ in $A$ with $c\notin\mathfrak p$ and $cF_{i,x}+\sum_j d_j F_{i,y_j}\in\mathfrak p$ at the original solution $(n,\mathbf y)$. Taylor expansion is exact to first order along $a$. Thus $(n+ac,\mathbf y+a\mathbf d)$ is a solution but $ac$ is nonzero and square-zero, a contradiction.

**A finite intersection.** If condition 3 fails, partition the minimal primes into two classes each containing a horizontal prime, with only finite quotient rings across the cut. Take a primary decomposition of zero in $A$ and assign each primary ideal to a side containing a minimal prime below its radical. Write $I,J$ for the intersections on either side. Then $I\cap J=0$ and $A/(I+J)$ is finite. Indeed its spectrum is contained in a finite union of the finite intersection spectra across the cut and consists of finitely many closed points with finite residue fields. A zero-dimensional Noetherian ring is Artinian, and its finite length now implies finiteness.

Take solutions at two distinct integers with all entries agreeing modulo $I+J$, possible by finiteness. They splice to a tuple over $A$ by the fiber product over $A/(I+J)$, using the first modulo $I$ and the second modulo $J$. Each polynomial vanishes since $I\cap J=0$. The input takes distinct ordinary integer values on two horizontal components and cannot be an integer of $A$.

**Simultaneous necessity.** If $A_{\mathbb Q}$ has a nontrivial idempotent, write it as $a/N$ with $N>0$ and $a\in A$. Scaling both by a common integer annihilating $a^2-Na$ gives $a^2=Na$ in $A$. Choose integer solution tuples $v$ and $v+Nw$ at distinct inputs, possible by pigeonholing modulo $N$. For any defining polynomial $f$, write $f(v+Tw)=Tg(T)$ over $\mathbb Z$. Since $g(N)=0$ and $ag(a)=ag(N)$, the tuple $v+aw$ solves every equation. Its input differs on the two rational factors. This contradicts a simultaneous definition, which supplies integer witnesses at integer inputs.

## 3. Two facts about units

We use that the unit group of a finite type domain over $\mathbb Z$ is finitely generated. For a direct justification, pass to a normal projective model over the field of algebraic constants. Divisors of units are supported on the finitely many boundary divisors, as in §1. The kernel is a subgroup of the constants, finite in positive characteristic and contained in the units of a number ring of $S$-integers in characteristic zero by specialization. Apply the $S$-unit theorem on finite generation. The same conclusion holds for any reduced finite type ring by embedding into the product of the rings of its minimal components.

**Lemma 2 (horizontal components).** Let $B$ be a finite type characteristic-zero domain, $t\in B$ with $t^2\ne4$, and
$$
D=B[U]/(U^2-tU+1),\qquad u=U\bmod(U^2-tU+1).
$$
For an integer $m$ in $B$ and a unit $z\in D$, the condition $z=u^m$ is Diophantine with parameters over $B$ in the two coordinates of $z$ and the input $m$.

**Proof.** The algebra $D$ is free of rank two, reduced since it is generically separable, and $u^{-1}=t-u$. Its units are detected injectively by finitely many homomorphisms $\pi_j$ to number fields. Indeed a unit of infinite order has infinite order on a component. There it is either an algebraic non-root of unity or a nonconstant function. In the former case any specialization to a number field on that component preserves infinite order. In the latter case the image of the corresponding dominant map to the affine line over $\mathbb Q$ contains an open set, so a specialization can give any of infinitely many rational values of infinite multiplicative order. Repeatedly choose such a specialization for an infinite-order element in the remaining kernel. This strictly decreases its rank. Once the kernel is finite, separate each of its nonidentity elements by a closed point of the generic fiber, using reducedness and density of closed points.

For each $j$ take a rational basis of the number field generated by $\pi_j(D)$ from elements of $\pi_j(D)$ itself. Choose lifts $b_k$ of the basis vectors to $D$. The integer relation
$$
c\ne0,\qquad c\pi_j(u)^m=\sum_k a_k\pi_j(b_k)
$$
on $(m,c,(a_k))$ is computable in a fixed number field, also for negative $m$. Hence it is Diophantine over $\mathbb Z$ by the Davis–Putnam–Robinson–Matiyasevich theorem. By Lemma 1 we can require every variable in this arithmetic relation to be an integer of $B$. Append
$$
cz-\sum_k a_k b_k\in\ker(\pi_j).
$$
Membership is a system of equations using finitely many generators of the kernel ideal and multiplication in the two-coordinate algebra. Clearing rational coordinate denominators always supplies a suitable nonzero $c$ for the desired power. Conversely these equations give $\pi_j(z)=\pi_j(u)^m$ for all $j$, hence equality of the units. $\square$

**Lemma 3 (vertical components).** Let $B$ be a finite type domain over $\mathbb F_p$, let $t$ be transcendental over $\mathbb F_p$, and form $D,u$ by the same quadratic equation. There is a finite system in the coordinates of a unit $z\in D$ with parameters in $B$, satisfied by every integral power of $u$, which forces $z$ to be algebraic over $\mathbb F_p(t)$ on every minimal component of $D$.

**Proof.** The algebra is reduced, also when $p=2$, since its generic polynomial is separable. Each minimal component dominates $B$: multiplication by a nonzero element of $B$ is injective by freeness, and elements of minimal primes in a reduced Noetherian ring are zero divisors.

Consider specializations $\pi:D\to L$ to finite type domains over $\mathbb F_p$ on which $t$ becomes algebraic over $\mathbb F_p$. Then $\pi(u)$ has finite multiplicative order. If a unit $z$ fails the algebraicity conclusion on a component, $t,z$ are algebraically independent there. The image in the affine plane with those coordinates contains a nonempty open subset by the constructibility theorem. A vertical line over some finite extension of $\mathbb F_p$ meets that open in a nonempty open of the line. Taking an irreducible component dominating this line produces a specialization as above with $\pi(z)$ transcendental, in particular of infinite order.

In the finitely generated group $D^\times$ consider the subgroups consisting of elements mapping to torsion under each such $\pi$. Each contains the torsion of $D^\times$ and is saturated: if a positive power lies in it, so does the element. Their intersection is the intersection of finitely many, since adding a genuinely restrictive condition strictly lowers the rank. For each selected $\pi$ the torsion of $L^\times$ is finite. Impose $z^{e_\pi}-1\in\ker(\pi)$ where $e_\pi$ is its exponent. These are the promised finite equations. $\square$

A consequence we shall use is the following. On a minimal component of such a $D$, equality $z=u^m$ can be tested after reduction at **any** prime on which $t$ remains transcendental, provided $z$ satisfies Lemma 3. Indeed a nonzero algebraic difference $z-u^m$ would satisfy a polynomial over $\mathbb F_p[t]$ with nonzero constant term after clearing denominators. It cannot vanish under such a reduction.

## 4. Forcing integer agreement across the graph

Assume the three conditions of the theorem. We first impose equations on a variable $w$ which ensure that its image is the **same** integer on all horizontal components. Every integer $w=m$ will satisfy these equations with some witnesses in $A$. It suffices throughout this step that the equations hold modulo the nilradical of $A$.

For each edge $PQ$ of $\mathcal G$ for which $A/(P+Q)$ has positive characteristic, fix a prime $H_{PQ}\supseteq P+Q$ with $A/H_{PQ}$ infinite. Such a prime exists by the finite type assumption, since if all minimal components of this quotient were finite, the quotient would be Artinian with finite residue fields and hence finite.

Choose $t\in A$ transcendental modulo every chosen $H_{PQ}$ over its finite prime field, and with $t^2\ne4$ on all horizontal components. For each fixed characteristic $p$ the preimages in $A/pA$ of the algebraic constants in those quotients are subspaces of infinite codimension over $\mathbb F_p$. A finite union of them cannot fill the space: choose a finite dimensional subspace meeting each in codimension at least $s$ by summing suitable finite dimensional subspaces, then choose $p^s$ larger than the number of subspaces and count. Combine the choices by the Chinese remainder theorem for the distinct primes. Adding an integer avoids the finitely many prohibited horizontal values while preserving transcendence.

Introduce a single unit $z$ in $A[U]/(U^2-tU+1)$ by two coordinates and equations for its inverse. On each horizontal component $B=A/P$ require that $w$ be an integer by Lemma 1 and impose $z=u^w$ by Lemma 2. On every vertical component incident to an edge of $\mathcal G$ impose Lemma 3. Each system on a quotient is imposed over $A$ by lifting coefficients, using independent witness variables and expressing equality modulo $P$ by membership in the finitely generated ideal $P$. Thus any solution on the quotient lifts for that system, with the prescribed global inputs $w,z$. All these conclusions on components hold even if the resulting equations over $A$ hold only modulo the nilradical, since it lies in every $P$.

Across an edge of characteristic zero, the adjacent horizontal integers agree by equality of $w$ in the quotient. On each remaining edge reduce the two-coordinate algebra modulo the chosen $H_{PQ}$. The image of $u$ has infinite order since $u+u^{-1}=t$ is transcendental. If an adjacent horizontal component has integer $m$, then $z=u^m$ in the edge algebra. On an adjacent vertical component this forces $z=u^m$ on every minimal component of its quadratic algebra. Indeed each minimal component is integral over the base and dominates it, hence has a prime over the chosen edge prime by lying over. Apply the consequence of Lemma 3. Reducedness gives equality in the entire vertical quadratic algebra. Therefore the equality propagates across further edges, and at any horizontal endpoint the integer must be $m$ since $u$ has infinite order on the incoming edge. Condition 3 now gives the required agreement.

For completeness when $w=m$ choose $z=u^m$ globally. All systems hold on the respective components, so all witnesses can be lifted to make the equations hold exactly in $A$.

For the simultaneous version, rational connectedness gives a simpler argument. The horizontal vertices are connected using just characteristic-zero edges, by the usual component intersection graph of $\operatorname{Spec} A_{\mathbb Q}$. Require the integer polynomial of Lemma 1 for each horizontal domain directly over $A$, with disjoint witness variables. Reducing these equations to the corresponding components suffices for soundness. Every integer $m$ has ordinary integer witnesses for every one of these equations. No parameter $t$, unit or ideal generator is needed.

## 5. From agreement to a single equation

We give the details because replacing a system by a sum of squares would lose information in the presence of nilpotents.

**Lemma 4.** For the connected finite type ring $A$ above, an integer polynomial $H(U,V)$ exists with $H(0,0)=0$ such that $H(u,v)=0$ implies $u=0$ and $v$ nilpotent.

**Proof.** For each minimal component let $L$ be its fraction field and $k$ its field of algebraic constants, a number field or a finite field. There is a common bound $g$ such that every $L$-point of a smooth projective geometrically integral curve over $k$ of genus greater than $g$ is constant. Indeed a nonconstant point would give a dominant rational map to this curve from a fixed projective model of $L$. Over an algebraic closure of $k$ intersect the model with general hyperplanes to obtain an integral curve still dominating the target. For dominance take two different values reached in the domain of regularity. Each fiber has a divisorial component whose closure meets the general section away from the boundary, by positivity of degree and avoidance of codimension two. Bertini irreducibility and the fixed arithmetic genus of general linear sections bound the genus after normalization. A nonconstant map cannot increase genus by Riemann–Hurwitz, factoring off relative Frobenius first in positive characteristic. In dimension one use the normalized model itself, and in dimension zero the assertion is immediate.

Fix $h$ such that the nilradical to the power $h$ vanishes. Choose an odd prime $q>h$ different from every vertical characteristic and an integer $D>\max(h,2)$ divisible by all vertical characteristics and prime to $q$, so large that $(D-1)(q-1)/2>\max(g,1)$. Choose a rational prime $a$ distinct from the vertical characteristics and unramified in all the horizontal number fields $k$.

The smooth projective model of $Y^q=U+aU^D$ over each $k$ has genus $(D-1)(q-1)/2$. Indeed the polynomial is squarefree, with derivative one in the vertical characteristics. Its roots and infinity are totally and tamely ramified in the degree $q$ cover and no other places ramify. The simple root at zero also gives geometric irreducibility. All points over the component fields are therefore constant. There are only finitely many such points over the horizontal number fields by Faltings. Choose a prime $b$ avoiding the vertical characteristics, ramification in those number fields and all primes supporting a nonzero affine $Y$-coordinate of these finitely many points.

Take $H(U,V)=U+aU^D-(bV^q)^q$. On a horizontal component, $Y=bV^q$ must be zero, since otherwise $V$ is a constant and at a place over $b$ the valuations of the two sides differ modulo $q$. Then $U=0$ by valuations over $a$, since $U^{D-1}=-1/a$ is impossible. On every vertical component both $U,V$ are constants. A nonzero constant there is a unit since it lies in a finite field and its inverse is a power of itself. Thus vanishing on one component forces vanishing on each intersecting component. The ordinary intersection graph is connected by condition 1 and there is a horizontal component. Both entries consequently lie in the nilradical. Their large powers vanish, giving $u=0$ exactly. $\square$

Let $T$ be the ideal of integer torsion of $A$. By condition 2 it is the kernel of the map to the product of the horizontal component fields. Choose $N\ge1$ annihilating $T$ by finite generation and $s$ with $2^s\ge N$. Put
$$
J(e)=\sum_{i=h}^{2h-1}\binom{2h-1}{i}e^i(1-e)^{2h-1-i}.
$$
For an input $x$, start with
$$
L=x-Nw-\sum_{j=0}^{s-1}2^jJ(e_j).
$$
For each constraint $V=0$ from §4 and each equation $e_j^2-e_j=0$ replace the current polynomial $U$ starting at $L$ by $H(U,V)$. Equate the final polynomial to zero. Applying Lemma 4 in reverse gives $L=0$ exactly and all other equations modulo the nilradical.

Connectedness implies that $e_j$ reduces to a bit $d_j$ modulo the nilradical. Since $J(e)$ is divisible by $e^h$ and $1-J(e)$ by $(1-e)^h$, we have $J(e_j)=d_j$ exactly. By §4 there is a single integer $m$ with $w-m\in T$. Therefore $Nw=Nm$ and $L=0$ forces $x$ to be an ordinary integer. Conversely, for integer $x$ use its Euclidean quotient by $N$ for $w$, and the binary digits of the remainder for the $e_j$. The witnesses of §4 make all equations hold exactly. In the simultaneous case the polynomial has integer coefficients and all these witnesses are ordinary integers. This finishes both proofs.

## 6. Examples and scope

For $A=\{(f,g)\in\mathbb Z[t]^2:f\equiv g\bmod p\}$ the two horizontal components meet along the infinite ring $\mathbb F_p[t]$. The parameter version holds while the simultaneous version fails. In fact **parameters are essential** in this example. Any solution at an integer to a system with integer coefficients can be specialized by $t\mapsto0$ in both coordinates. Take solutions at infinitely many integers and choose two specialized tuples agreeing modulo $p$ in all coordinates. Combining the first coordinate of one with the second coordinate of the other gives a solution with distinct integer inputs on the two components. This contradicts definability.

Replacing the gluing ideal by $(p,t)$ makes the intersection finite and rules out even definitions with parameters. Conversely the criterion permits indirect communication. For example, glue two copies of $\mathbb Z[t]$ to the two lines $s=0$ and $s=1$ of $\mathbb F_p[s,t]$ by reduction modulo $p$. The ring of compatible triples projects onto each component, and the three kernels are its minimal primes. To see finite generation, the diagonal $t$ and the element $(0,1,s)$ generate together with the two elements $(p,0,0),(0,p,0)$: first lift the middle surface polynomial using $t$ and $(0,1,s)$ and then correct the two remaining coordinates by multiples of $p$. The horizontal components do not intersect because $(0,1,s)$ separates them. Each meets the vertical component along an infinite affine line. The main theorem therefore gives definability with parameters.

The two criteria concern definitions with arbitrary parameters in the ambient ring and simultaneous definitions in all subrings. They leave a distinct question for integer-coefficient definitions with unrestricted ambient witnesses.
