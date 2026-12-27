# Brauer–Manin on curves with finitely many exceptional primes

**Theorem.** Let $C/k$ be a smooth projective geometrically connected curve of genus $g\ge2$ over a number field. Assume there is a nonconstant morphism $f:C\to A$ to an abelian variety with $A(k)$ finite. Assume the $\ell$-primary part of the Tate–Shafarevich group of $A$ is finite for all primes $\ell$ outside some finite set $S$. There is no assumption on those parts at primes of $S$.

Every Brauer–Manin tuple on $C$ comes from one rational point after replacing archimedean components by their connected components. In particular this gives the implication requested by Atlas 156 under the displayed hypotheses.

We use [Stoll, *Finite descent obstructions and rational points on curves*](https://arxiv.org/pdf/math/0606465), especially Lemmas 3.1 and 3.4, Corollary 7.3 and Theorem 8.2. Stoll's rank-zero criterion uses absence of nonzero divisible elements in the full Tate–Shafarevich group of the target. The argument here separates finitely many potentially exceptional primary components. It does not exhibit an infinite primary component.

## Confinement on selected primes

Write $J$ for the Jacobian and $i(x)=[(2g-2)x-K_C]\in J$. This is a morphism over $k$ and is finite onto its image. Let $(x_v)$ be a Brauer–Manin tuple. Its images under $i$ and $f$ are represented by elements of the inverse limits of the respective Selmer groups. Indeed Brauer orthogonality implies survival of all finite abelian descents by Stoll, and in particular of the multiplication covers on the targets. Finite Selmer sets at each level give compatibility by compactness, taking common multiples of any finite list of levels. At a finite place the local group of points is compact profinite and recovered by the inverse limit modulo multiplication. Denote the element for $J$ by $P$.

The Kummer exact sequences in the inverse limit at $\ell$ have outer terms the $\ell$-adic completion of $A(k)$ and the $\ell$-adic Tate module of its Tate–Shafarevich group. Thus off $S$ the components for $A$ come from a single $R\in A(k)$, since this group is finite. At places of residue characteristic outside $S$ the difference $f(x_v)-R$ is torsion supported on $S$, since the local point group is virtually pro-residue-characteristic.

By the adelic homothety theorem of Serre in the form used in Stoll's Lemma 3.1 for $A\times J$, the adelic image contains the scalar action of all $d$-th powers of adelic integral units for some $d>0$. Choose such a scalar $u$ equal to one off $S$ and different from one in each $\mathbb Z_s$ for $s\in S$. Write

$$
b_s=v_s(u_s-1),\qquad M=\prod_{s\in S}s^{b_s},\qquad Z=f^{-1}(R+A[M]).
$$

Take the reduced structure on the finite set $Z$. For every $N$ prime to $S$ choose good places splitting completely in $k(J[N])$ and with Frobenius acting as $u_s$ on $A[s^{b_s+1}]$ for all $s\in S$. We omit places over $S$ or dividing $N$. This set has density at least

$$
\frac{c}{[k(J[N]):k]},\qquad
c=[k((A[s^{b_s+1}])_{s\in S}):k]^{-1}>0,
$$

by Chebotarev applied to the indicated scalar in the compositum. No independence of division fields is required. At these places there is no local point of order $s^{b_s+1}$ since the scalar fixes no point of that exact order. Hence $x_v\in Z(k_v)$.

## A density comparison on the Jacobian

Choose one $z$ per Galois orbit in $Z$ and write $K_z=k(z)$. Consider $D_z=P|_{K_z}-i(z)$ in the inverse Selmer group of $J/K_z$. Suppose every $D_z$ has nontorsion projection away from $S$. Then for any $B$ there is one $N$ prime to $S$ such that the order $o_z$ of every image modulo level $N$ exceeds $B$. Indeed bounded orders in all these finite quotients give a common annihilator by taking a least common multiple, and enlarging a level by divisibility preserves lower bounds on orders.

For a fixed $z$, the upper density of places of $K_z$ splitting in $K_z(J[N])$ at which the level class is zero locally is at most

$$
\frac{m_z}{o_z[K_z(J[N]):K_z]}
$$

for a fixed $m_z$ independent of $N$. This is the restriction argument of Stoll's Lemmas 3.1 and 3.4. The kernel of restriction to the division field is killed by $m_z$ by the scalar lemma. The restricted cocycle is a homomorphism whose image has order at least $o_z/m_z$. Split primes with zero localization must split in the further field cut out by its kernel, which is normal by equivariance.

Every selected $v$ lifts to a relative degree-one place of some $K_z$ counted above because $x_v$ is the image of such a $z$ under an embedding $K_z\to k_v$. These places have the same absolute norm as $v$. Summing the density bounds and using $[K_z(J[N]):K_z]\ge[k(J[N]):k]/[K_z:k]$ forces

$$
c\le\sum_z m_z[K_z:k]/B .
$$

This fails for large $B$. Thus for some $z$ the projection away from $S$ is torsion.

## Return to all places

For each finite place $v$ outside $S$ in residue characteristic, take a place $w$ of $K_z$ above it. In $J(K_{z,w})$ the difference $i(x_v)-i(z)$ is torsion. Indeed its prime-to-$S$ projection has bounded order and the remaining primary components lie in finite subgroups. By Manin–Mumford the curve $i(C)-i(z)$ contains only finitely many torsion points. It cannot be an elliptic translate since its preimage by multiplication by $2g-2$, after a translation, would put an Abel image of $C$ inside a finite union of elliptic translates. The same geometric finite list works in local algebraic closures since each torsion point is algebraic. Taking inverse images under $i$ and all Galois conjugates gives one finite $k$-subscheme of $C$ containing $x_v$ at a density-one set of places. Stoll's Theorem 8.2 and Corollary 7.3 now give the assertion.

The general question remains for curves without such a map or without the stated control outside a finite set.
