# Square-zero families in the monoid ring of abelian varieties

Let $k$ be algebraically closed of any positive characteristic $p$. Write $\mathbb Z[\mathrm{AV}_k]$ for the monoid ring on isomorphism classes of abelian varieties under product.

**Theorem.** There are countably many differences of abelian surfaces in $\mathbb Z[\mathrm{AV}_k]$ that freely generate an additive subgroup with pairwise zero products. The same holds in the monoid ring of stable birational classes. For $p=2,3,5,7,13$ dimension two is minimal for a nonzero nilpotent difference of abelian varieties.

This answers Question 9.17(2) of [Ganz, *The Grothendieck ring of varieties is not reduced in characteristic zero*](https://hexagonmath.org/pdf/2612.01162v1). These assertions about monoid rings do not require a stable birational measure in characteristic $p$ and make no claim about the images of these particular differences in the Grothendieck ring of varieties.

## Gluing two elliptic curves

Fix a supersingular elliptic curve $E$ and an ordinary elliptic curve $F$. There are no nonzero homomorphisms between them in either direction, by invariance of $p$-rank under isogeny. For each prime $q\ne p$ fix a nonzero $w_q\in F[q]$. For $0\ne v\in E[q]$ put
$$
A_{q,v}=(E\times F)/\langle(v,w_q)\rangle .
$$
The two coordinate curves embed in this quotient since each meets the kernel trivially. They are intrinsic. Every homomorphism from $E$ to $A_{q,v}$ lands in the embedded $E$, by composing with the quotient by that curve, which is isogenous to $F$. Likewise for $F$.

Thus an isomorphism of two such abelian surfaces preserves the embedded curves. After translation to preserve zero if necessary, its restrictions give automorphisms of $E,F$ carrying the kernel of the addition map to the corresponding kernel. In particular the primes must agree and the lines spanned by the first coordinates must lie in the same $\operatorname{Aut}(E,0)$-orbit. For all sufficiently large primes there are at least two orbits, since there are $q+1$ lines and the group is finite.

## Products forget the gluing

For every $q\ne p$ we have
$$
\operatorname{End}(E)/q\operatorname{End}(E)\simeq\operatorname{End}_{\mathbb F_q}(E[q]).
$$
Indeed the map is injective since a homomorphism killing $E[q]$ factors through $[q]$, and both spaces have dimension four by the supersingular endomorphism theorem of Deuring.

Consequently the elementary shears on $E^2$ induce the full $\mathrm{SL}_4(\mathbb F_q)$ on $E^2[q]$. Their reductions include all elementary matrices across the two coordinate blocks. Taking commutators through an index in the other block supplies elementary matrices inside each block. At any finite set of distinct primes one can prescribe such actions independently, by lifting each shear coefficient with zero residues at the other primes via the Chinese remainder theorem.

Fix primes $q,r$ different from $p$, allowing $q=r$. In the reordered product $E^2\times F^2$, the two kernel generators defining $A_{q,v}\times A_{r,u}$ have $E^2$-coordinates $(v,0)$ and $(0,u)$. If $q=r$, these are independent and can be sent to any other such ordered pair by a determinant-one matrix, by completing bases. If $q\ne r$, prescribe the two images independently by the preceding paragraph. Lifting and leaving $F^2$ unchanged gives
$$
A_{q,v}\times A_{r,u}\simeq A_{q,v'}\times A_{r,u'}
$$
for every choice of nonzero vectors of the indicated orders.

Choose one difference at each sufficiently large prime using distinct orbits. The products vanish by the displayed identity and independence follows from the disjoint supports on the monoid basis. Stable birational equivalence of abelian varieties implies isomorphism in every characteristic, by the extension theorem for rational maps to abelian varieties and constancy on projective spaces. Thus the same proof applies to the stable birational monoid.

Finally, a nonzero nilpotent difference of elliptic curves would force a non-Hermite elliptic endomorphism ring by the monoid criterion of Ganz, Corollary 6.11. Ordinary endomorphism rings are commutative, so rank-one stably free modules are free by taking determinants. For the five listed primes there is only one supersingular elliptic curve up to isomorphism and the supersingular order has ideal class number one by Deuring's correspondence. This proves minimality.
