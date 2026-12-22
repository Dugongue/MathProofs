# Three consequences for fibres, extensions and orbits

The arguments are informal and take the cited manuscript theorems as hypotheses.

## 1. A single integer equation across arbitrarily many components

There is a **single** existential polynomial equation with integer coefficients that defines the diagonal integers in every ring in the following family. Put

$$
B=\mathbb Z[x,y]/(x^4+y^4+1).
$$

Take any finite nonempty connected graph, labelling each edge $ij$ by an odd prime $p_{ij}$. Set

$$
A=\{(a_i)\in B^{V}:a_i\equiv a_j\bmod p_{ij}B\text{ on every edge}\}.
$$

If there are at least two vertices, **no** integer equation can define the integers simultaneously in all unital subrings of that $A$. Thus integer coefficients with unrestricted ambient witnesses strictly improve on simultaneous definitions, even uniformly over arbitrarily large graphs.

**Proof.** The affine quartic has smooth geometrically integral projective closure of genus three over $\mathbb Q$ by the plane genus formula and smoothness. It has no real points. The monic equation makes $B$ torsion-free, and the generic fibre shows it is a domain. Every unital endomorphism of $B$ is an automorphism. Indeed the induced self-map on the generic affine curve cannot be constant, since its field of constants is $\mathbb Q$ and there is no rational point. It extends to the projective curve and is an automorphism by Riemann–Hurwitz. The projective automorphism group is finite in genus three, so some positive iterate is the identity, first generically and then over $\mathbb Z$ by torsion-freeness.

Write $D=B[U]/(U^2-xU+1)$ and let $u$ be the class of $U$. By [When are the integers Diophantine in a ring of finite type?, Lemmas 1 and 2](../WhenIntegersAreDiophantineInFiniteTypeRings/Proof.md), there is a fixed existential system with parameters in $B$ defining the triples $(m,z_0,z_1)$ such that $m$ is an integer and $z_0+z_1u=u^m$. This uses the cited domain theorem and its arithmetic inputs. Replace every parameter by its polynomial in two new existential variables $X,Y$ and impose $X^4+Y^4+1=0$. Quantify both coordinates of the power as well.

Over $A$, every diagonal integer has witnesses by taking the diagonal copy of the entire solution over $B$. Conversely, in each coordinate the new variables determine an endomorphism of $B$, hence an automorphism. Undoing it gives the original system. Thus the input has integer coordinates $m_i$ and the power coordinates in each component are those of $U^{m_i}$ with the quadratic relation using $X_i$ in place of $x$.

Across an edge, reduction modulo its prime identifies both the quadratic relations and the power coordinates. In $B/pB$ the common image of $X$ is transcendental over $\mathbb F_p$, since the automorphism descends and the displayed equation is monic in $y$. This reduction is a domain by smoothness of the projective quartic in odd characteristic. The unit $U$ has infinite order in the reduced-coefficient quadratic algebra, since otherwise $U+U^{-1}=X$ would be algebraic over the finite field. Hence $m_i=m_j$. Connectivity proves soundness.

Combine equations two at a time using $a^3+2b^3=0$. This forces both to vanish in each coordinate because the fraction field of $B$ has no algebraic constants beyond $\mathbb Q$. The resulting equation is independent of the graph and primes.

Finally $A$ is finite as a module over the diagonal Noetherian ring $B$ and becomes the whole product after inverting the edge primes. Its generic spectrum is therefore disconnected for two or more vertices. The simultaneous criterion in the same manuscript excludes a simultaneous definition. $\square$

## 2. The extension cutoff of a fibration with a section

Let $F\to E\to B$ be a fibration with a homotopy section, all three spaces simply connected and of finite simplicial homotopy type. Suppose

$$
H^*(F;\mathbb Q)=\mathbb Q[x_1,\ldots,x_n]/(f_1,\ldots,f_m)
$$

is Artinian, with positive even generator degrees $w_j$, nonzero homogeneous decomposable relations of degrees $d_i$, and $m,n\ge1$. Put $W=\max w_j$. If every $d_i>(m-1)(W-1)$, the sharp source-dimension threshold for undecidable extension to $E$ is

$$
\min\{r(B),\min_i d_i\},
$$

where $r(B)$ is the first rational relation degree on indecomposables, or infinity for a free graded-commutative algebra. Below the threshold extension is decidable and at it extension is computably enumerable complete. Without the section the delay beyond this formula is unbounded even with fibre $S^2$.

**Proof.** By [the weighted Artinian derivation theorem](../WeightedDegreesAndDecision/OptimalGeneralizedHalperin.md), the fibre algebra has no nonzero negative derivation. In the rational cohomology Serre spectral sequence the base is simply connected. If there is a first nonzero differential, its restriction to the fibre row of base degree zero, expanded in a basis of the target base degree, has coefficients that are negative derivations of the fibre algebra by the product rule. All fibre degrees are even, so the ordinary derivation convention suffices. Thus this restriction vanishes. The differential also vanishes on base classes for degree reasons, contradicting multiplicativity. The sequence collapses.

The edge homomorphism to the fibre is therefore onto. Lift the $x_j$ and subtract pullbacks of their section restrictions, obtaining classes $y_j$ killed by the section. They still lift the $x_j$. Together with base generators they generate the total algebra by the associated graded description, or by lifting a monomial basis of the fibre and using Leray–Hirsch. They form a minimal generating system when the base generators do. Indeed restriction to the fibre detects independent fibre indecomposables and the section detects independent base indecomposables.

The free graded-commutative algebra on this joint list has Hilbert series the product of the two free series. The total cohomology has Hilbert series the product of the two actual series by collapse. Their first differing coefficient occurs exactly at the smaller first relation degree, since both constant terms equal one and every first deficit is positive. Apply the [extension cutoff theorem](../VirtuallyNilpotentExtension/README.md) with the spaces themselves as nilpotent covers.

For the last assertion send a complex line in $\mathbb H^{a+1}$ to its quaternionic span. This is the bundle $\mathbb CP^1\to\mathbb CP^{2a+1}\to\mathbb HP^a$ for $a\ge1$. The three rational cohomology rings are truncated polynomial rings with first relation degrees $4,4a+4,4a+4$ respectively. The fibre satisfies the degree condition, but the total threshold exceeds the predicted minimum by $4a$. $\square$

## 3. Reversible reachability versus positive returns on one abelian variety

On a fixed power of a rational elliptic curve there are four fixed group automorphisms and a fixed rational point $b$ with the following properties. Inputs are words in those automorphisms and their inverses.

* Given a finite list of words and a target word $w$, reachability of $w(b)$ from $b$ using the list and its inverses is decidable.
* Given a list of a suitable fixed length, existence of a nonempty forward composition from the list returning $b$ to itself is computably enumerable complete. So is the question whether the forward orbit, including the initial point, equals the reversible orbit.

All tests on these coded points have the same answers over every characteristic-zero extension of $\mathbb Q$.

**Proof.** Let $P$ be the right-angled Artin group of a four-vertex path, with edges indicating commutation. We first supply integral matrices so that no faithfulness assumption about specialization is needed.

Replace each vertex by two nonadjacent copies, joining all pairs of copies across each original edge. Give each copy an involution with commuting relations on edges. Send each original generator to the ordered product of its two involutions. For the matrix action take one basis vector per copy and an extra coordinate $c$. The involution at copy $i$ changes only coordinate $v_i$, replacing it by

$$
-v_i+2\left(c+\sum_{j\ne i,\ j\text{ nonadjacent to }i} v_j\right).
$$

These are integral involutions and commute on edges. To check faithfulness, write a nonidentity word as nonzero vertex powers, combining same-vertex syllables whenever only commuting syllables intervene, until no such combination remains. Expand each power as alternating copies, reversing the order for a negative power. Between consecutive occurrences of any given copy there is a noncommuting copy, either its partner or a copy of an intervening noncommuting vertex. This also holds in reverse reading order.

Start at $c=1$ with all other coordinates zero. At each update the changed coordinate strictly increases and becomes greater than every noncommuting coordinate. For a first occurrence this follows from the formula. Otherwise some noncommuting coordinate was updated since the previous occurrence and by induction became larger than the unchanged old value. The sum in parentheses thus exceeds the old value and every individual noncommuting coordinate. The assertion follows inductively. A nonempty reduced expansion cannot act trivially. This gives an embedding in $\mathrm{GL}_9(\mathbb Z)$.

Use $E:y^2=x^3-2$ with $p=(3,5)$ of infinite order by Nagell–Lutz. Act by the same matrix on nine columns of $E^9$, and let $b$ be the array with $p$ on the diagonal and the origin elsewhere. As in the marked-column argument of [Arithmetic and automorphisms from rational chains](../ArithmeticFromRationalChains/ArithmeticFromRationalChains.md), evaluation at $b$ reads off every integer entry by its multiple of $p$. Consequently group elements act distinctly on this point even after field extension.

Reversible reachability is exactly subgroup membership in $P$, decidable by the chordal case of the [Artin subgroup classification](../ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups/Proof.md). A positive return is the identity problem. Equality of the two orbits is equality of the generated monoid and subgroup by injectivity at $b$. For a nonempty list this is equivalent to the semigroup of nonempty products being a group, since multiplying a generator by a word representing its inverse gives a nonempty identity. Sections 2–4 of [Four decision problems and the four-vertex path](../ArtinGroupClassificationForIdentityGroupAndSemigroupFreeness/Proof.md) encode any computably enumerable set with a fixed number of generators, giving a positive identity involving every generator on acceptance and no positive identity on rejection. Apply this to a complete set. Enumeration of words witnesses a return, and enumeration of inverse words for all generators witnesses equality of orbits. $\square$
