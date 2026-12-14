# Integral cancellation for number fields from a single ramified prime

**Written proof for independent review.** Call a number field primitive if it has no proper intermediate field over the rationals. Suppose a primitive field $K$ has a prime $p$ at which the ramification indices are not all equal. Let $L$ be any number field of the same degree and let $R$ be any localization of $\mathbb Z$ in which $p$ is not inverted. Use the multiplication tensors on the rings of integers extended to $R$.

**Cancellation theorem.** If for some positive integer $a$ and some arbitrary nonzero tensor $C$ on finite free $R$-modules there is an $R$-linear restriction
$$
 M_{\mathcal O_K}^{\otimes a}\otimes C\longrightarrow
 M_{\mathcal O_L}^{\otimes a}\otimes C,
$$
then $K$ and $L$ are isomorphic. Conversely a field isomorphism gives the integral tensor isomorphism already at one copy. The forward implication also works with the direction reversed.

In particular it applies to every non-Galois field of prime degree with a ramified prime which is not totally ramified, leaving that prime uninverted. In prime degree a common ramification index would divide the degree, hence would be one or the full degree.

## 1. Proof

Use the integral centroid and saturated-support argument of [Descent, Section 4](Descent.md). It applies because both algebras are finite free with units. To recall the two steps, all three multiplication flattenings have one-sided inverses. The ideals of maximal minors of the catalyst products on saturated supports therefore agree in each mode, forcing each map determinant to be a unit. The centroid of a product with a commutative multiplication tensor is the algebra tensored with the centroid of the other factor. Thus for the finite free nonzero centroid algebra $D$ of the catalyst we get
$$
 (\mathcal O_K\otimes R)^{\otimes a}\otimes_R D
 \simeq
 (\mathcal O_L\otimes R)^{\otimes a}\otimes_R D
$$
over $R$, with powers taken over $R$.


Choose a common finite Galois extension $F/\mathbb Q$ containing the images of all geometric points of these algebras and their factors. For any one factor $U$ let $X_U$ be the finite nonempty set of its $R$-algebra maps to $F$. For each place $v$ of $F$ over $p$ define $c_v(x)$ to be the number of maps with the same reduction as $x$ at $v$. All images are integral at $v$. For every tuple of nonnegative integers $(b_v)$ the number
$$
 \sum_{x\in X_U}\prod_{v\mid p} c_v(x)^{b_v}
$$
is positive and multiplicative under tensor product of the algebras, by pairing maps. Cancel the factor from $D$ and take $a$-th roots. Every mixed moment for the two original orders agrees.

It follows that the vectors $(c_v(x))_{v\mid p}$ agree with multiplicities, since on the finite union of their supports one can interpolate the indicator of each individual vector by a rational polynomial. The vector map is equivariant for $\operatorname{Gal}(F/\mathbb Q)$ acting also on the places.

For a full ring of integers the value $c_v(x)$ is the ramification index at the prime induced by $x$ and $v$. Indeed the maps inducing a fixed prime correspond to the local embeddings into an algebraic closure of $\mathbb Q_p$. There are $ef$ such embeddings for ramification index $e$ and residue degree $f$. The $f$ embeddings of the maximal unramified subextension have distinct reductions, and each admits exactly $e$ extensions with the same reduction. This gives the formula. Every prime above $p$ occurs.

For $K$ the vector map is therefore nonconstant. Its fibers are an invariant partition of the transitive embedding set. The stabilizer of one embedding is maximal because there is no intermediate field. Consequently the vector map is injective. Equality of multisets now gives an equivariant bijection of the two embedding sets, identifying the fields by Galois correspondence.


## 2. Two septic fields with exact rational cost eight

There are two degree-seven fields giving $7\times7\times7$ integral multiplication tensors with the following properties at every positive power.

* They are isomorphic over the reals, every $\mathbb Z_p$ and $\mathbb Q_p$, and every finite commutative ring.
* Over $\mathbb Q$ the minimum catalyst has support dimensions $(8,8,8)$.
* Over $\mathbb Z$ no nonzero catalyst gives a restriction in either direction. This persists after inverting every prime except three.

Use the splitting field of Trinks' polynomial $f=x^7-7x+3$. We use the classical computation of its Galois group $G=\mathrm{GL}_3(\mathbb F_2)$ on the seven nonzero vectors, as given in [Jensen, Ledet and Yui, Section 2.5 after Theorem 2.5.2](https://www.ms.uky.edu/~sohum/ma362/docs/inverse_galois_prob.pdf#page=63). The discriminant of the polynomial is $3^8 7^8$. Take the two fields fixed by a point stabilizer and a plane stabilizer. Their embedding sets are the nonzero vectors and the nonzero covectors. They are not isomorphic since a point stabilizer fixes no covector. Indeed adding the fixed vector to each complementary basis vector forces any invariant covector to vanish on the fixed vector, and the full linear group on the quotient leaves no nonzero covector there.

### Local comparison

Cyclic subgroups act equivalently on vectors and covectors, since for every power of a generator the fixed dimensions agree by transpose and inversion. This gives the comparison at infinity and away from three and seven by the cyclic decomposition groups. For the two exceptional primes we use the elementary structure of inertia in a local Galois extension. Wild inertia is a normal $p$-subgroup of the decomposition group with prime-to-$p$ index in inertia.


At three the reduction is $x(x-1)^3(x+1)^3$. The simple root lifts. Each of the three roots reducing to one has difference from one of valuation $1/3$. Indeed
$$
 f(1+t)=-3+21t^2+35t^3+35t^4+21t^5+7t^6+t^7,
$$
and for positive valuation only the constant and cubic can attain the minimum together. Thus wild inertia contains an element of order three and has order exactly three since $|G|=168$. There is both an unramified prime and a ramified prime in the point field at three. The cancellation theorem applies.

The decomposition group at three normalizes the wild subgroup. An order-three element splits the vector space as a fixed line plus an irreducible plane. The normalizer preserves both summands and acts trivially on the line. The determinant pairing on the plane is invariant since the base field has only one nonzero scalar. This gives a self-duality on the entire space for the normalizer.

At seven $f(x-3)$ is Eisenstein, with constant $-2163$ divisible by seven exactly once. Wild inertia has order seven and the decomposition group lies in its normalizer. Identify the space with $\mathbb F_8$ on which the order-seven subgroup acts by scalar multiplications. Such an identification exists because a nontrivial seventh root has degree three over $\mathbb F_2$. Normalizing its multiplication action normalizes the whole field algebra it generates, so the normalizer consists of scalar multiplications and field automorphisms. The map
$$
 x\longmapsto \big(y\longmapsto \operatorname{Tr}_{\mathbb F_8/\mathbb F_2}(y/x)\big)
$$
is an equivariant bijection on nonzero elements to nonzero covectors. Thus the two sets agree locally here too.

As in Descent, descent of the permutation isomorphisms gives isomorphic local algebras. Local algebra isomorphisms preserve maximal orders, hence give integral local isomorphisms. Reduction and the Chinese remainder theorem give the finite-ring statement.


### Optimality over the rationals

By Section 1 of Descent, the exact cost is the smallest index of a subgroup on which the two sets agree. The order-seven normalizer has order $7\cdot3=21$, giving index eight by the preceding formula. The group acts transitively on nonzero vectors. It is also simple, by the classical simplicity theorem for $\mathrm{PSL}_3(\mathbb F_2)=\mathrm{GL}_3(\mathbb F_2)$. No proper subgroup can have index less than seven since the coset action would embed a group of order divisible by seven in a smaller symmetric group.

An index-seven subgroup has order 24. Its orbits on the seven vectors have sizes dividing 24. Some orbit is odd, hence of size one or three. If it fixes a vector it is the point stabilizer by order. If an orbit has size three it cannot be a basis since a group preserving a basis has order at most six. It is therefore the nonzero set of a plane, and the subgroup is the plane stabilizer by order. Neither stabilizer gives equivalent sets by the fixed-vector argument and its dual. This proves the exact minimum eight. The optimal catalyst may be taken to be multiplication in the field fixed by the order-seven normalizer.

The local arithmetic of the septic fields is used here as input to a tensor comparison. No novelty is claimed for the fields or their arithmetic equivalence.

