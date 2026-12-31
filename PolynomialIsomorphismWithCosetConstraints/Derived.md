# Transporting cosets with a prescribed map on commutators

## Theorem 2

Consider two lists of ordered sorts. A sort is an explicitly given finite group of odd order and nilpotency class at most two. A named relation is a left or right coset of a subgroup in a product of sorts, given by a representative and subgroup generators. Repeated sorts are allowed and use the same map at every occurrence. There is no fixed bound on arity, number of relations or number of sorts.

Given one proposed isomorphism of derived subgroups per corresponding pair of sorts, there is a deterministic polynomial-time decision and witness procedure for simultaneous group isomorphisms inducing exactly those maps and carrying every relation to its counterpart. The size measure includes the group tables and the written relations. Neither the size of the direct product nor its table is charged as input.

The procedure also works for named affine translates of additive subgroups in the coordinates below. Specifying derived maps is weaker than specifying maps on the full centres. The argument does not require the derived subgroup to split off additively.

## Additive coordinates

With $[x,y]=x^{-1}y^{-1}xy$, put

$$
x+y=xy[x,y]^{-1/2}.
$$

Halving is unique in the odd-order central commutator subgroup. The class-two commutator identities show that this is an abelian group law. Indeed reversing the factors changes the product by the inverse commutator and reverses the half correction. Both bracketings of three elements give their ordered product times the inverse half of the three pair commutators multiplied together. The bracket is biadditive, and the old multiplication is addition plus half the bracket. Integer multiples agree with group powers. Consequently group maps are precisely additive maps preserving brackets.

Write $L$ for this additive group and $W$ for the derived subgroup. In any product a subgroup is additive, since it contains the commutators of its elements and their halves. From generators its additive description is the span of those generators and their pair commutators. This span is already closed under products since commutators are central. A left coset with representative $c$ and subgroup $U$ becomes

$$
c+(I+\tfrac12[c,-])U.
$$

For right cosets change the sign. Hence the constraints are affine. All conversions use polynomially many table operations on individual coordinates.

Split the additive groups into primary parts. Brackets between different primes vanish by biadditivity. Subgroups of finite abelian groups split into their primary parts, by integer multiples projecting onto each part. Affine constraints split as well. It suffices to solve independently at each odd $p$, including all participating sorts. Reject incompatible group orders, additive types or prescribed derived maps first. Cyclic coordinates for a table-sized abelian $p$-group are obtainable by choosing a maximal-order element, quotienting by it and lifting cyclic generators. To justify this, the maximal cyclic subgroup splits by the elementary divisor theorem, so a quotient generator of order $p^b$ admits a lift killed by $p^b$. Search its coset for one. The resulting lifts and the chosen element have the right orders and generate, hence form a direct sum.

## One common scalar

At this prime use $R=\mathbb Z/p^h$ for the largest exponent $p^h$ present, and a single copy $P=R$ on each side. Denote sides by $1,2$ and sorts by $i$. Identify $W_{1i}$ with $W_{2i}$ via the prescribed map. Put

$$
M=(P_1\oplus P_2)\oplus\bigoplus_i(L_{1i}\oplus L_{2i}).
$$

On $M$ take an alternating form for each sort with values in its identified $W_i$, the sum of the two brackets on that sort and zero elsewhere. Add the symmetric $R$-valued form $z_1z'_1+z_2z'_2$ on the scalar coordinates. The latter fixes the scalar up to sign.

For each affine constraint $c+U$ on a side, use the subgroup

$$
\{(zc+u,z):u\in U,\ z\in R\}
$$

in its list of additive coordinates with the extra scalar coordinate. In comparing two sides use the direct sum of their two homogenized subgroups. A map acting separately on the sorts acts repeatedly in this list. Empty products can be treated directly.

## The ring of pairs

Inside $\operatorname{End}(M)\times\operatorname{End}(M)^{\rm op}$ impose the following conditions on $(a,b)$.

* For every displayed form $B$, require $B(ax,y)=B(x,by)$ for all $x,y$.
* Both maps preserve each paired sort $L_{1i}\oplus L_{2i}$ and the scalar pair. For each map separately its matrix on the scalar pair, a two by two matrix over $R$, acts by those same scalar entries on every $W_i\oplus W_i$ in the identified coordinates.
* Both maps, acting coordinatewise with repetitions, preserve every paired homogenized subgroup by inclusion.

These are additive equations, including the last condition by testing generators modulo the subgroup. They define a unital ring for $(a,b)(c,d)=(ac,db)$. Swap of the two entries is an anti-involution since each form is symmetric or alternating. The paired scalar rule is closed under multiplication even when $W_i$ has smaller exponent. Projection $p_1$ onto the first side in every summand gives a self-adjoint idempotent $e=(p_1,p_1)$ and $f=1-e$.

For [Lemma 1](Adjoint.md) use the actions of $a$ on each paired sort and of the dual of $b$ on its additive dual, likewise on the scalar pair. Dual means precomposition on characters into $\mathbb Q/\mathbb Z$, a finite group of the same order with explicit cyclic coordinates. Together these actions are faithful. Each module has order at most the square of the largest original table order. Repeated coordinates of a constraint do not add modules of product size. Ring generators, products and involution therefore have polynomial-size additive descriptions by the congruence operations of Lemma 1.

## Equivalence

A solution and its inverse on the two sides, extended by the identity between scalar lines and by zero on the opposite source summands, give exactly a partial isometry in $fAe$. The bracket equations use the specified identifications of derived subgroups.

Conversely a partial isometry $(a,b)$ gives inverse additive isomorphisms between sides, preserving all forms and carrying the homogenized subgroups onto their partners. On the scalar line the forward map is multiplication by $\lambda$ with $\lambda^2=1$ by the symmetric form. Thus $\lambda=\pm1$ since $p$ is odd. Its restriction to every derived subgroup is the same scalar times the prescribed identification. Multiply both entries by $\lambda^{-1}$. This preserves the forms, inverse identities and homogeneous constraints. The scalar line now maps identically and every derived map is precisely the one required. Taking the slice $z=1$ gives all original affine relations. Bracket preservation gives the group laws. Reassemble the primary maps. $\square$

## Finding all maps

Once one witness is known, compute the kernel on derived subgroups by comparing the source with itself with identity derived maps. In the disjoint union of tables, successively fix points. To find the orbit and one representative per attainable image of the next point, test each possible image by adding singleton cosets to the previous point constraints. These tests retain the original prescribed maps. Stripping the chosen representatives one point at a time proves that their union generates the kernel. Orbit sizes multiply to its order. Thus an entire fibre of the derived-map projection is available as one coset, including arbitrary central shears. The [next argument](Coupling.md) handles cases where no maps on derived subgroups are supplied.
