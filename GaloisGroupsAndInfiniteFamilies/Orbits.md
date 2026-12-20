# High-rank elliptic orbits with local conditions and thin-set avoidance

## 1. Statement

Let $\pi:X\to\mathbb P^1$ be the elliptic K3 surface over $\mathbb Q$ of [Elkies, Theorem 4](https://arxiv.org/pdf/2608.25406#page=3), and write $E_t$ for a smooth fibre. The generic rank is 17. A thin set on an integral variety means a subset of a finite union of proper closed subsets and images of rational points under dominant generically finite maps of degree greater than one from integral varieties.

**Theorem.** There are $5\le r\le17$ and commuting automorphisms $\tau_1,\ldots,\tau_r$ of $X$ over $\mathbb Q$ with the following property. Specify any thin set $W$ on $X$, a finite set $S$ of rational primes and nonempty open sets $V_p\subset\mathbb P^1(\mathbb Q_p)$ for $p\in S$. There exist a single integer $m>0$ and a set $\mathcal U\subset X(\mathbb Q)$ satisfying all the following assertions.

1. The set $\mathcal U$ is a union of free $\mathbb Z^r$-orbits for the translations $\tau_1^m,\ldots,\tau_r^m$. Every point avoids $W$ and has $\pi$-coordinate in every $V_p$.
2. For all $z\in\mathcal U$, the curve $E_{\pi(z)}$ is smooth, has no complex multiplication and has rational rank at least 18. Distinct points of $\mathcal U$, even in different orbits, give curves nonisogenous over $\overline{\mathbb Q}$.
3. For every finite set $T$ of places disjoint from $S$, possibly including the real place, and every collection of nonempty opens $V_v\subset\mathbb P^1(\mathbb Q_v)$ for $v\in T$, the set
$$
 \{z\in\mathcal U: \pi(z)\in V_v\text{ for all }v\in T\}
$$
is nonthin on $X$. Its projection is nonthin on $\mathbb P^1$. One and the same $\mathcal U$ works for all these supplementary tests.

The prescribed conditions at $S$ and avoidance of $W$ hold along **entire** orbits. The supplementary conditions select points in that union. In particular one can take $W$ to include the pullback of any prescribed thin set of parameters. Indeed for either elliptic fibration used below, geometric integrality of the generic fibre ensures that such a pullback is thin, since the extension of function fields is regular and preserves the degrees of the defining covers.

**Two separate conditional conclusions.**

* Under the announced rank equality of [OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over* $\mathbb Q$, Theorem 1.1](https://www.alphaxiv.org/abs/2612.birch-and-swinnerton-dyer-rank-conjecture), the analytic rank is at least 18 at every point of $\mathcal U$.
* Under effective Mordell for curves over $\mathbb Q$, the integer $m$ and an enumeration of orbit representatives with these properties are computable from the finite defining data for a thin superset of $W$ and basic open balls inside the $V_p$. Here effective Mordell means an algorithm listing all rational points on a smooth projective geometrically integral curve of genus greater than one. This is the consequence of the proposed effective Vojta theorem specified in §7.

Neither conditional input enters the existence proof. For context on nonthin rank jumps see [Pastén and Salgado](https://doi.org/10.1007/s00229-024-01554-2). The argument below makes a uniform choice of a subgroup of translations before imposing any of the supplementary tests.

## 2. Two elliptic structures

We recall the necessary surface data and give the construction. By [Elkies, §§2.1–2.2](https://arxiv.org/pdf/2608.25406#page=4) the geometric Néron–Severi group is rational of rank 19, and $\pi$ has no reducible geometric fibres. Its $j$-map varies. In fact there is a singular fibre by the Euler number 24, and each singular fibre is nodal or cuspidal. These give respectively a pole of $j$ or a zero, while the short Weierstrass coefficient of $x$ is nonzero as a polynomial.

Write $P_i$ for the seventeen sections with the signs given there. The entries of the height matrix in positions $(2,5),(2,3),(5,3)$ are $0,2,1$. For these distinct integral sections the height pairing is two minus the intersection number. With $F$ the fibre class of $\pi$ and $D=P_2+P_5$, adjunction therefore gives
$$
 D^2=0,\qquad D\cdot F=2,\qquad D\cdot P_3=1.
$$
Riemann–Roch gives at least two independent sections of $\mathcal O_X(D)$ since $-D$ is not effective. A fixed component would leave at most a single rigid $(-2)$-curve as moving part. There is no fixed component, and $D^2=0$ excludes base points and forces a curve as image. In the Stein factorization the degree of the line bundle on the base divides $D\cdot P_3=1$, so $P_3$ maps with degree one to the base. This gives a second fibration $\nu:X\to\mathbb P^1$ over $\mathbb Q$ with section $P_3$ and smooth generic fibre of genus one by adjunction. Write $C_b=\nu^{-1}(b)$.

No curve is vertical for both fibrations, since every $\pi$-fibre is irreducible and has $D$-degree two. Hence each reducible $\nu$-fibre has exactly two components, both of multiplicity one, by adding their positive $F$-degrees. There are at most twelve such fibres by their Euler numbers. The [Shioda–Tate formula](https://arxiv.org/abs/0907.0298) gives
$$
 r=\operatorname{rank}C_\eta(\mathbb Q(b))
   =17-\#\{\text{reducible geometric fibres of }\nu\}\ge5.
$$
Here the geometric rank is already rational because the Néron–Severi classes are rational and their restrictions, corrected by the zero section, generate the group modulo torsion.

For each fibration choose sections giving a basis modulo torsion, and denote those for $\nu$ by $Q_1,\ldots,Q_r$. It suffices throughout to use a full-rank list independent modulo 17. The translations by $Q_i$ extend to automorphisms $\tau_i$ of $X$ since smooth projective K3 surfaces are minimal and their birational self-maps are regular. They commute and freely generate their subgroup.

## 3. Local Hilbert irreducibility on this surface

We use an adaptation of [Demeio's argument, Theorem 1.2](https://arxiv.org/pdf/1808.09808#page=11). For a finite list of places, call a box the condition that a point of $X$ lie in prescribed local open sets at those places.

**Lemma 1.** Rational points in a box are nonthin whenever they are Zariski dense.

**Proof.** Suppose they are covered by finitely many thin-set data. We can replace the covers by generically finite morphisms from smooth projective varieties by resolving their graphs and adding the images of discarded lower-dimensional loci to the closed exception. Non-geometrically-integral sources can be omitted after adding proper closed subsets, since their rational points lie in intersections of distinct conjugate components.

For either fibration, outside finitely many values the source fibres are smooth curves, possibly disconnected, with every geometric component mapping finitely to the elliptic fibre. By Stein factorization the components of the geometric generic source fibre are conjugate over the function field of the base after extending constants to $\overline{\mathbb Q}$. If the cover has a branch curve horizontal for this fibration, these components are all ramified and have genus greater than one by Riemann–Hurwitz. Indeed separable base change over the generic base point preserves horizontal ramification, and conjugacy then applies. Otherwise they are unramified and of genus one. The genus and degree conclusions persist outside finitely many base values. Here branch curves refer to codimension-one branching in the normalization of $X$ in the covering field.

A component with a rational point is rationally defined because the geometric components are disjoint. In the ramified case its rational image is finite by [Faltings](https://doi.org/10.1007/BF01388432). In the unramified case the image is a coset of a subgroup containing $[e]A(\mathbb Q)$ on the elliptic fibre $A$, where $e$ is the component degree. This follows by choosing an origin and using the dual isogeny. A closed exception meets a general fibre in finitely many points.

On each fibration a fixed nontorsion section specializes to a nontorsion point outside finitely many rational parameters. Indeed [Mazur's theorem](https://doi.org/10.1007/BF02684339) bounds the torsion orders by 16, and multiplication by $16!$ does not annihilate the section generically. Thus on a general rational fibre, any rational point inside the box can be approximated within it by infinitely many rational points in its coset modulo any fixed positive multiple of $A(\mathbb Q)$. Take multiples of a nontorsion point returning to zero in the compact product of the local elliptic groups, by taking differences along a convergent subsequence.

It follows that every rational point of the box outside finitely many fibres must be covered by the unramified cases alone. Otherwise its congruence coset modulo the factorial of the largest cover degree would avoid all those cases and give infinitely many points in the box, contradicting finiteness for the remaining cases. Apply this elimination first for $\pi$ and then for $\nu$, adding discarded fibres to the closed exceptions. The surviving covers have no branch curve because there is no common vertical curve. Purity of the branch locus makes their finite normalizations étale over $X$, impossible in degree greater than one since a complex K3 surface is simply connected. This contradicts density. $\square$

Choose a rational parameter $t_0$ in all the prescribed $V_p$ by weak approximation, avoiding the finitely many values where $P_3(t_0)$ lies over a singular $\nu$-fibre or $\pi$ is singular. This is possible because $P_3$ is a section for both fibrations. For each $p\in S$ choose a compact open $\Omega_p$ around $P_3(t_0)$ inside $\pi^{-1}(V_p)$ and above the smooth locus of $\nu$.

For any supplementary tests at $T$, the box given by $\Omega_p$ at $S$ and $\pi^{-1}(V_v)$ at $T$ contains Zariski-dense rational points. Indeed weak approximation on the parameter line gives infinitely many rational $t$ satisfying the tests at $T$ and with $P_3(t)\in\Omega_p$ at $S$. All but finitely many of their smooth fibres have positive rank. The same compact recurrence argument on each of them gives infinitely many points inside the box. Lemma 1 therefore applies.

## 4. A fixed translation step and two rank tests

There is a positive integer $k$ such that $\tau_i^k$ preserves every $\Omega_p$ for all $i$. For fixed $p$ and $b\in\nu(\Omega_p)$ the slice of $\Omega_p$ on $C_b(\mathbb Q_p)$ is compact open. Its stabilizer under translations is open by compactness and continuity, hence has finite index. Choose a common multiple $k_b$ for the $Q_i(b)$ modulo this stabilizer. This choice continues to work for nearby $b$. Indeed for either sign the set
$$
 \{z\in\Omega_p: \tau_i^{\pm k_b}z\notin\Omega_p\}
$$
is compact and its projection avoids $b$. A finite subcover of $\nu(\Omega_p)$ and a common multiple give the assertion, also taking all $p\in S$.

For either fibration with generic curve $A/K$ and chosen sections $R_i$, the sections together with the tautological point $R_*$ are independent modulo 17 in $A(K(A))$. A relation
$$
 [17]R=aR_*+\sum_i a_i R_i,\qquad 0\le a,a_i<17,
$$
with $a\ne0$ would imply $17^2\deg R=a^2$ by viewing $R$ as a morphism $A\to A$. For $a=0$ the map is constant and defined over $K$, so all coefficients vanish by the choice of sections. Consequently the inverse images of all nonzero combinations under multiplication by 17 are finite étale covers on the smooth open of $X$ with no degree-one components. Away from their rational images and the discarded closed strata, independence persists modulo 17 in the specialized group. This implies independence modulo torsion by Mazur's theorem and finite generation.

Enlarge $W$ once to a thin set $W^+$ by both lists of rank tests and the singular and CM parameters for $\pi$. There are only finitely many rational CM $j$-invariants and $j$ varies. Use smooth projective sources as in Lemma 1, including their rational images and closed exceptions in the enlargement. Put
$$
 m=k\,d!,\qquad d=\max\big(\{1\}\cup\{\text{degrees of these covers}\}\big).
$$
This integer is fixed before any supplementary tests. For every general rational $b$, the intersection of $W^+$ with $C_b(\mathbb Q)$ is contained in a finite set and finitely many cosets of subgroups containing $[m]C_b(\mathbb Q)$, as proved in Lemma 1. The cosets themselves lie in the enlargement. Thus from any point outside $W^+$, translating by $mQ_i(b)$ and their negatives avoids all these cosets, with only the finite exception still to be addressed.

## 5. Controlling geometric isogenies

We give the details for pairs of rational points on one or two smooth parameter fibres. Set $J_b=j\circ\pi|_{C_b}$. Since $\pi|_{C_b}$ has degree two, its deck involution has the form $z\mapsto c_b-z$ with $c_b\in C_b(\mathbb Q)$, by the sum of the two points in a divisor of this pencil. In particular $J_b$ is invariant under this reflection.

For rational non-CM elliptic curves that are geometrically isogenous, a generator of the rank-one group of geometric homomorphisms has cyclic kernel. Otherwise it would factor through multiplication by a prime, since a noncyclic finite kernel contains the full torsion of some prime order. Galois acts by a sign on the generator, so the kernel is rational. The rational quotient has the required target $j$-invariant. By the [Mazur–Kenku cyclic isogeny bound](https://doi.org/10.1007/s40993-025-00647-5), the degree is at most 163, allowing degree one.

Pull back each modular correspondence of degrees $1\le N\le163$ under $J_b\times J_{b'}$. Both projections are finite. We may set aside the finite sets of singular and intersection points. A geometric component with infinitely many rational pairs is defined over $\mathbb Q$ and its normalization has genus one by Faltings and the nonconstant projections. A rational point makes the two projections translated isogenies over $\mathbb Q$. In particular if $C_b,C_{b'}$ are not rationally isogenous, there are only finitely many such pairs in total.

When $b=b'$, the two projections from this normalization to $C_b$ have equal degree. Indeed the two maps from $X_0(N)$ to the $j$-line have equal degree by duality and have the same pole set, the cusps. These properties pass to both composites with $J_b$ since the normalization maps finitely onto the normalized modular correspondence. After subtracting constants, two rational isogenies of equal degree with these source and target differ by a sign. This follows from $\operatorname{End}_{\mathbb Q}(C_b)\otimes\mathbb Q=\mathbb Q$ by the faithful action on the tangent line. Hence the relation is $z'=\pm z+a$ for rational $a$. This transformation preserves the finite nonempty pole set of $J_b$. In the plus case $a$ is torsion. In the minus case compose with the reflection to see that $a-c_b$ is torsion. Consequently, outside finitely many pairs a collision on one parameter fibre requires
$$
 z'-z\in C_b(\mathbb Q)_{\rm tors}
 \quad\text{or}\quad
 z'+z-c_b\in C_b(\mathbb Q)_{\rm tors}.
$$

For a fixed elliptic curve $B/\mathbb Q$ the parameters $b$ with $C_b$ rationally isogenous to $B$ are thin. By finiteness of rational isomorphism classes in a rational isogeny class it suffices to test isomorphism with a fixed curve. If the $j$-map of $\nu$ varies, only finitely many parameters work. Otherwise the equations $A(b)=u^4 A_0$, $B(b)=u^6 B_0$, $u\ne0$, for the short Weierstrass coefficients and those of a fixed model define a generically finite cover when the constant invariants match. A degree-one component would trivialize the generic curve, making $X$ birational to a product of an elliptic curve and a projective line. This contradicts birational invariance of irregularity.

## 6. The construction

Enumerate all finite thin-set data on $X$ and all supplementary basic boxes at places outside $S$, in pairs. There are countable bases for all the local topologies. At a given step let $W'$ and $T,(V_v)_{v\in T}$ denote the pair. We need one new orbit with a point satisfying the supplementary tests outside $W'$.

By §§3–5 we may choose $x_0$ satisfying the box conditions outside $W^+$ and the enlarged data for $W'$, with $b=\nu(x_0)$ avoiding finitely many exceptional values for the fibre descriptions and avoiding rational isogeny to the earlier parameter curves. These additional exclusions are thin. On $G=C_b(\mathbb Q)$ put
$$
 H=\sum_i\mathbb Z\,m Q_i(b).
$$
The second rank test gives $H$ free of rank $r$ and $G/H$ of positive rank, since $x_0$ is independent of the sections.

There is a finite-index subgroup $L$ of $G$ such that the coset $x_0+L$ stays outside all the genus-one images for $W'$ and $W^+$, and inside the prescribed compact opens at $S$. Intersect multiples of $G$ given by the component degrees with the inverse images of the open translation stabilizers of the local slices. Infinitely many distinct cosets modulo $H$ meet $x_0+L$ even after requiring the supplementary tests. In fact take a positive multiple $y$ of $x_0$ in $L$ and use multiples of $y$ returning to zero at the supplementary places. Their classes modulo $H$ are distinct.

Discard the cosets modulo $H$ meeting any finite exception from the cover descriptions for $W^+$ or $W'$, either coordinate of a finite exceptional pair on $C_b$, or any collision with a previous parameter fibre from §5. A difference inside a coset cannot be nonzero torsion. A collision of reflection type requires $2z-c_b\in H+G_{\rm tors}$ for a representative $z$, excluding only finitely many additional cosets because $G/H$ is finitely generated. Choose a remaining $z$ inside $x_0+L$ satisfying the supplementary tests. Its full orbit avoids $W^+$ by the definition of $m$ and the finite exclusions. That orbit stays in the prescribed compact opens at $S$, has the rank assertion everywhere and has no isogeny collisions within itself or with earlier orbits. The chosen $z$ lies outside $W'$.

The union of the resulting orbits satisfies all three assertions of the theorem. For any supplementary basic box, the selected points in that box escape every proposed finite thin-set description. Projection preserves this nonthinness by the pullback observation of §1.

## 7. Effectivity under effective Mordell

The [effective Vojta announcement](https://math.mit.edu/~drew/vojta/) of OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A, would imply the effective Mordell input used here. On a curve of genus greater than one take empty boundary, degree bound one, the canonical bundle also as big line bundle, identical height presentations, tolerance one and a prescribed negative constant for the ground field $\mathbb Q$. Cancellation leaves an impossible inequality outside the computed proper closed subset. That subset is finite and its rational points can be listed. We explain why only curves of genus greater than one need this input.

Use effective characteristic-zero algebraic geometry for normalization, resolution, irreducible decomposition and finite fibres. The two elliptic pencils are defined by the displayed sections and linear systems. The ranks follow by counting geometric fibre components. A full-rank section list independent modulo 17 can be found by enumerating rational maps from the base line and testing the finitely many nonzero combinations for divisibility by 17 in the function field. Each test is a finite fibre over that field. Termination follows from existence of a basis modulo torsion. The local compact opens may be chosen as small coordinate balls. Search for $k$ by testing the finitely many preservations in §4 using decidability of the theory of $\mathbb Q_p$. The existence argument guarantees termination.

For each step of §6 search rational points $z$ of $X$ in parallel. Check the box conditions, smoothness and the two mod-17 independence tests. Check avoidance of the enlarged covering data at $z$ by finite fibres, excluding images of contracted curves. Restrict the covering data to $C_b$ and require the good fibre descriptions in §3, which can be checked geometrically. Each genus-one image once avoided at $z$ remains avoided along the prescribed orbit for $W^+$. List the finite exceptions from closed subsets and curves of higher genus using effective Mordell. To ensure nonisogeny with earlier parameter curves, one can search for good primes with unequal traces, which exist for nonisogenous pairs by the isogeny theorem of Faltings.

For the modular pullbacks of §5, include singular points and intersections of conjugates among the finite exceptions. Compute the rational pairs on normalizations of genus greater than one. There is no need to decide rational solubility on genus-one normalizations. If one has a rational point, the translated-isogeny argument already puts its pairs in the stated torsion or reflection cases for a single parameter fibre and excludes them entirely for two nonisogenous parameter curves. The proof of those cases only used the existence of a rational point on that normalization. Rational torsion of $G$ is found by the finite $16!$-division fibre.

It remains to certify that the coset $z+H$ avoids a given finite list of points and that $2z-c_b\notin H+G_{\rm tors}$. Each required nonmembership $v\notin H$ has a certificate $v\notin H+nG$ for some positive integer $n$, by residual finiteness of the finitely generated abelian group $G/H$. Test all residues of the known generators of $H$ modulo $n$, using finite division fibres on $C_b$ to decide membership in $nG$. For the reflection condition also subtract each rational torsion point. Thus the successful choices in §6 have finite certificates without a supplied Mordell–Weil basis on a specialized curve. Dovetail the searches, accepting one certified representative at each step. The existence proof ensures termination at every stage. The countable list of tests itself is effective by enumerating rational equations for subvarieties and covers and checking dimensions and generic degrees. No complexity bound is asserted.
