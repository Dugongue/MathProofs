# Jointly independent specializations on entire high-rank elliptic orbits

## 1. Results

Let $\pi:X\to\mathbb P^1$ be the elliptic K3 surface of [Elkies, Theorem 4](https://arxiv.org/pdf/2608.25406#page=3) over $\mathbb Q$, with generic rank 17 and smooth fibres denoted by $E_t$. Fix a regular finite Galois extension of $\mathbb Q(t)$ with group $\Gamma$, and write $K_t$ for its specialization field at an unbranched rational parameter, inside a fixed algebraic closure. Fix also a number field $L$ and an integer $h\ge2$.

Use the following conditional input $\mathrm{BL}_h$. On smooth projective geometrically integral varieties of general type of positive dimension at most $h$ over number fields, rational points over the ground field are not Zariski dense. This is a consequence of the proposed [OpenAI theorem on Vojta's conjecture](https://math.mit.edu/~drew/vojta/), by taking empty boundary and a sufficiently small positive tolerance against the big canonical divisor, then using Northcott finiteness. We treat it as a hypothesis.

**Theorem.** Assume $\mathrm{BL}_h$. There exist $5\le r\le17$ and commuting automorphisms $\tau_1,\ldots,\tau_r$ of $X$ over $\mathbb Q$ with the following property. Specify any thin set $W$ on $X$, finitely many primes $S$ and nonempty open sets $V_p\subset\mathbb P^1(\mathbb Q_p)$ for $p\in S$. There are a single integer $m>0$ and a union $\mathcal U\subset X(\mathbb Q)$ of free $\mathbb Z^r$-orbits under $\tau_1^m,\ldots,\tau_r^m$ satisfying the following.

1. Every point avoids $W$ and has parameter $t=\pi(z)$ in every $V_p$. Each $E_t$ is smooth, non-CM and of rational rank at least 18. Distinct points anywhere in the union give geometrically nonisogenous curves.
2. For any $1\le s\le h$ distinct points of the union, their parameters are unbranched and
$$
 [L K_{t_1}\cdots K_{t_s}:L]=|\Gamma|^s .
$$
3. After imposing any further nonempty open conditions on the parameter at finitely many places outside $S$, possibly including the real place, the remaining set is nonthin on $X$ and projects to a nonthin set on the parameter line.

**Perfect groups.** If $\Gamma=[\Gamma,\Gamma]$, the same theorem with only $\mathrm{BL}_2$ holds for **all finite subsets at once**, with $L$ even replaced in the degree formula by the compositum $L\mathbb Q^{\rm solv}$ with the maximal solvable extension. For general groups the bound $h$ is fixed before choosing the orbits.

Under the additional proposed [OpenAI rank equality, Theorem 1.1](https://www.alphaxiv.org/abs/2612.birch-and-swinnerton-dyer-rank-conjecture), all these curves have analytic rank at least 18.

Here thin means contained in a finite union of proper closed subsets and rational images of dominant generically finite maps of degree greater than one from integral varieties. For either fibration below, inverse images of thin sets on its base are thin, since the regular function field extension preserves the degrees of the covers.

The two-fibration argument for high-rank orbits is recalled in §§2–5. For context see [Pastén and Salgado](https://doi.org/10.1007/s00229-024-01554-2) on nonthin rank jumps and [Corvaja, Demeio, Javanpeykar, Lombardo and Zannier](https://arxiv.org/abs/2011.12840) on irreducibility along a coset in an abelian variety. The additional issue here is independence between different specializations, even within a single orbit. Sections 6–8 reduce simultaneous failures to relations between two points, then avoid these relations without thinning any chosen orbit.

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

## 6. Branch pairs on the parameter curves

Take a finite Galois extension $M$ of $\mathbb Q$ containing every geometric branch value of the given $\Gamma$-cover. Denote their set by $\Delta$. We may restrict $b$ outside a thin set so that $\pi|_{C_b}$ is unramified over $\Delta$ and each pair above $t\in\Delta$ is conjugate over $M$.

Indeed the $\pi$-fibre over $t$ is geometrically integral, even when singular, and maps to the $b$-line with degree two. Discard finitely many parameters so this is finite étale on the remaining open. To exclude split fibres over $M$ take the Weil restriction of this cover from $M$ and pull back to the rational $b$-line by the diagonal map. Its rational points detect $M$-points above rational $b$. Geometrically this is the fibre product of the conjugate double covers over the same line. Every component has degree at least two since it dominates the first connected double cover. This proves the assertion.

Let $D_b$ be the inverse image of $\Delta$ on $C_b$. For any $u,v\in D_b$ with $a=v-u$ rational, one has $2a=0$. Choose a Galois element over $M$ exchanging $u$ and $c_b-u$. It must move $v$ since $a$ is rational, so it sends $v$ to $c_b-v$. Thus it negates $a$.

## 7. Joint failures on a fixed product of parameter curves

Enlarge $L$ to its Galois closure and put $D_0=\operatorname{Gal}(L/\mathbb Q)$. On the open parameter line the product of our torsor and the constant torsor for $L$ is connected by regularity. The parameters where the specialization fails to have group $\Gamma\times D_0$ form a thin set, by taking the quotients by all proper subgroups. Include this set and $\Delta$ by pullback in $W^+$ **before** fixing $d$ and $m$ in §4.

Consider $s$ slots, $2\le s\le h$, on a fixed product
$$
 A=\prod_{i=1}^s C_{b_i}
$$
of smooth curves chosen as in §6. Repetitions are allowed, but different curves in the list are assumed pairwise nonisogenous over $\mathbb Q$. A rational tuple off the branch locus is a minimal failure if its joint Galois group with $L$ is a proper subgroup
$$
 H<\Gamma^s\times D_0
$$
and deleting any one slot gives the full product with $D_0$. Thus $H$ projects onto every individual factor. Further, $H$ cannot contain a full coordinate subgroup $\Gamma_i$, since projection away from that slot is surjective.

**Lemma 2.** Under $\mathrm{BL}_h$, the minimal failures lie in finitely many translates of abelian subvarieties of $A$ defined over $\mathbb Q$. On each translate and for each specified slot $i$, one of the following holds.

* $x_i$ is constant.
* For some $j\ne i$ on the same curve, $x_j-x_i$ is a constant killed by two.
* For some $j\ne i$ on the same curve,
$$
 [a]x_i-[d]x_j=w,\qquad a,d\in\mathbb Z\setminus\{0\},\quad a\ne d,
$$
with $w$ a fixed rational point.

**Proof.** Fix $H$. Over the open product form the product of the pulled-back torsors and the constant torsor for $L$, and quotient by $H$. The fixed coset criterion gives a rational lift for each tuple of this type. Take the Zariski closure in $A$ of the rational images of these lifts. Its components are rational translates $B$ of abelian subvarieties by Mordell–Lang for the finitely generated group $A(\mathbb Q)$, using density of rational points in each component. Over $B$ restricted to the open, some component of the finite étale quotient has dense rational points, since there are only finitely many components and the map is finite. It is geometrically integral by smoothness and density.

Its normalization over the whole of $B$ must be étale. Here and below this means the normalization of $B$ in the component's function field. To see this, identify $B$ with an abelian variety by a rational point. If the finite normalization were ramified, [Kawamata, Theorem 13](https://www.numdam.org/article/CM_1981__43_2_253_0.pdf) gives a finite étale cover admitting a dominant rational map to a positive-dimensional smooth projective variety of general type, taking a resolution of the general type factor. A zero-dimensional factor would give an abelian étale cover, whose finite map to $B$ is a translated isogeny, excluding ramification. These data exist over a number field by spreading out the complex data and specializing, retaining dominance and a pluricanonical system of full image dimension. By Chevalley–Weil the rational points of the normalization lift over one finite extension. Indeed properness and finite étaleness outside finitely many primes bound the ramification set and the degrees of the lifting fields, so Hermite–Minkowski applies. Such lifts are dense by finiteness and dimension, contradicting $\mathrm{BL}_h$ on the target. This proves the assertion.

Suppose the projection $p_i$ of $B$ to $C_{b_i}$ is nonconstant. It is a smooth surjection, a translated homomorphism. Put $N_i=H\cap\Gamma_i$, normal in $\Gamma_i$ by surjectivity of the projection of $H$. The quotient group $\Gamma_i/N_i$ is nontrivial. Choose a branch value of the corresponding quotient cover of the parameter line, which exists because the projective line has no nontrivial connected geometric étale cover. Its geometric cover is connected by regularity. Take $u$ above that value in $D_{b_i}$.

Any geometric component of $p_i^{-1}(u)$ must coincide with a component of $p_j^{-1}(v)$ for another nonconstant slot $j$ and some $v\in D_{b_j}$. Otherwise inertia at the generic point acts in the $i$-th factor alone, with nontrivial image modulo $N_i$. Indeed the local branch parameter has order one by smoothness and §6, so the original inertia survives in characteristic zero. The other slots and the constant torsor are unramified there. Such an element fixes no coset of $H$, because every conjugate of $H$ intersects $\Gamma_i$ in $N_i$. This contradicts the étale component just proved to exist.

The two projection homomorphisms consequently have the same connected kernel, by translating their coincident fibre components to the origin. The common quotient is an elliptic curve over $\mathbb Q$ isogenous over $\mathbb Q$ to both targets. Hence $b_i=b_j$. Since rational endomorphisms up to isogeny of an elliptic curve over $\mathbb Q$ are scalars, these homomorphisms are rationally proportional. Clearing denominators gives the third alternative unless they coincide. In that case the constant difference $v-u$ is rational and §6 gives the second alternative. $\square$

## 8. The construction

Enumerate all finite thin-set data on $X$ and all supplementary basic boxes at places outside $S$, in pairs. There are countable bases for all the local topologies. At a given step let $W'$ and $T,(V_v)_{v\in T}$ denote the pair. We need one new orbit with a point satisfying the supplementary tests outside $W'$.

By §§3–7 we may choose $x_0$ satisfying the box conditions outside $W^+$ and the enlarged data for $W'$, with $b=\nu(x_0)$ avoiding finitely many exceptional values for the fibre descriptions and avoiding rational isogeny to the earlier parameter curves. Impose the exclusions of §6 as well. These additional exclusions are thin. On $G=C_b(\mathbb Q)$ put
$$
 H=\sum_i\mathbb Z\,m Q_i(b).
$$
The second rank test gives $H$ free of rank $r$ and $G/H$ of positive rank, since $x_0$ is independent of the sections.

There is a finite-index subgroup $L_0$ of $G$ such that the coset $x_0+L_0$ stays outside all the genus-one images for $W'$ and $W^+$, and inside the prescribed compact opens at $S$. Intersect multiples of $G$ given by the component degrees with the inverse images of the open translation stabilizers of the local slices. Infinitely many distinct cosets modulo $H$ meet $x_0+L_0$ even after requiring the supplementary tests. In fact take a positive multiple $y$ of $x_0$ in $L_0$ and use multiples of $y$ returning to zero at the supplementary places. Their classes modulo $H$ are distinct.

Discard the cosets modulo $H$ meeting any finite exception from the cover descriptions for $W^+$ or $W'$, either coordinate of a finite exceptional pair on $C_b$, or any collision with a previous parameter fibre from §5. A difference inside a coset cannot be nonzero torsion. A collision of reflection type requires $2z-c_b\in H+G_{\rm tors}$ for a representative $z$, excluding only finitely many additional cosets because $G/H$ is finitely generated.

Apply Lemma 2 to each list of $2$ to $h$ parameter curves from this and earlier steps that includes the new curve. Choose a slot $i$ on the new curve. Its first alternative excludes a single coset modulo $H$ in $G$. The second is impossible at distinct points in a single orbit since their difference belongs to a torsion-free group. The third requires
$$
 (a-d)\bar z=\bar w\quad\text{in }G/H ,
$$
as both slots are on the new curve. This excludes only finitely many cosets since $a-d\ne0$ and $G/H$ is finitely generated. Here $H$ denotes the translation subgroup from this section. There are finitely many lists at each step, so discard these additional cosets as well.

Choose a remaining $z$ inside $x_0+L_0$ satisfying the supplementary tests. Its full orbit avoids $W^+$ by the definition of $m$ and the finite exclusions. That orbit stays in the prescribed compact opens at $S$, has the rank assertion everywhere and has no isogeny collisions within itself or with earlier orbits. The chosen $z$ lies outside $W'$.

The union of the resulting orbits satisfies all three assertions of the theorem. For any supplementary basic box, the selected points in that box escape every proposed finite thin-set description. Projection preserves this nonthinness by the pullback observation of §1.


No minimal failure of size at most $h$ occurs, since a singleton is covered by the enlarged $W^+$ and every other minimal failure would have been excluded at the last step contributing an orbit to the tuple. This proves the degree formula over the Galois closure and hence over the original field.

## 9. All finite subsets for perfect groups

Take $h=2$. If a larger minimal failure existed, its subgroup would project onto $\Gamma$ in one slot and onto $\Gamma^{s-1}\times D_0$ on the other side. By Goursat's lemma there is a common nontrivial quotient identifying the two images. Taking a simple quotient gives a nonabelian simple group because $\Gamma$ is perfect. On the second side the images of the direct factors are commuting normal subgroups. Exactly one maps onto this simple group, the others trivially. Thus either a singleton together with $L$ or a pair of slots already fails, a contradiction.

For any finite tuple the resulting product $\Gamma^s$ is perfect. Its field over the Galois closure of $L$ therefore has trivial intersection over that base with the compositum with $\mathbb Q^{\rm solv}$, since any common finite Galois quotient would also be solvable. Descent to the smaller prescribed base gives the assertion.

## 10. An explicit family

Take any odd square $n\ge9$ and set
$$
 P_n(X)=X^n-\frac{2n}{n-1}X^{n-1}+\frac{n}{n-2}X^{n-2}.
$$
The splitting field of $P_n(X)-t$ has regular group $A_n$. Indeed the derivative is $nX^{n-3}(X-1)^2$, and the three branch cycles have types of single cycles of lengths $n-2,3,n$ at $0,P_n(1),\infty$. The geometric group is transitive. Modulo the normal closure of the 3-cycle the two remaining generators are inverse with coprime orders, hence trivial. Thus the geometric group is transitive and generated by 3-cycles, giving $A_n$. For detail, the hypergraph of the generating triples is connected. Start with one triple and enlarge the set on which the full alternating group acts by an intersecting triple. For two shared letters, conjugating and taking inverses supplies every 3-cycle using the new letter and two old ones. For one shared letter, conjugate to change that letter to another old one. Multiplying one triple cycle by the inverse of the changed one gives a 3-cycle with two old letters and one new letter, reducing to the preceding case twice.

The discriminant is
$$
 (-1)^{n(n-1)/2} n^n (-t)^{n-3}(P_n(1)-t)^2,
$$
a square in $\mathbb Q(t)$. Hence the arithmetic group is also $A_n$, proving regularity. Any finite list of distinct such $n$ works simultaneously by taking the compositum. Its geometric group is the direct product by simplicity, nonisomorphism and the same Goursat argument, and its arithmetic group cannot be larger.

Consequently even the splitting fields for these explicit polynomials at every distinct point of the full union of orbits are jointly linearly disjoint over $L\mathbb Q^{\rm solv}$ under $\mathrm{BL}_2$. For comparison, taking $\Gamma$ cyclic of order two via $X^2-t$ gives, for each fixed $h$, independence of the parameter square classes in every subfamily of size at most $h$ over $L$ under $\mathrm{BL}_h$.
