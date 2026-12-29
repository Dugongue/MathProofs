# Polarized isogenies with prescribed prime avoidance from permutation isometries

**Theorem.** Let $C$ be a smooth projective geometrically integral curve of genus at least two over a global field $K$. Suppose its full geometric automorphism group is a finite $p$-group and all these automorphisms are defined over a finite Galois $p$-extension. Set

$$
 r=1\ \text{for odd }p,\qquad r=2\ \text{for }p=2.
$$

Take any two companions of $C$, meaning forms isomorphic to $C$ over every completion. Write $J,J'$ for their canonically polarized Jacobians. For every finite set $S$ of primes excluding $p$, there is an isogeny over $K$

$$
 f:J^r\longrightarrow (J')^r,\qquad f^\dagger f=[m^2],\qquad \gcd(m,\ell)=1\quad(\ell\in S).
$$

Here $m$ is a positive integer and the adjoint uses the product polarizations. One may impose $m\equiv1\bmod N$ for any $N$ supported on $S$. Thus on $N$-torsion the isomorphism preserves Weil pairings, including as finite group schemes in positive characteristic.

This applies at every field in *All intermediate fields at once for companions of curves*, including its **fixed splitting field** version. It strengthens the unpolarized comparison from *Arbitrary companion diagrams inside one isogeny class of Jacobians*. For odd $p$, even arbitrary prescribed finite pointed diagrams with nontrivial transport occur with all the members at each node in a single polarized isogeny class, with the stated prime avoidance. For $p=2$ the comparison is on squares. No necessity of squaring for these Jacobians is asserted.

[Orr, Theorem 1.1](https://arxiv.org/abs/1506.04011) gives a general fourth-power comparison for principally polarized isogenous abelian varieties. Here each simple center in the permutation problem has only **one** place above $p$. This leaves just one place for reciprocity to determine.

## 1. Orthogonal comparison of permutation modules

Let $\Gamma$ be any finite $p$-group, and $X,Y$ finite $\Gamma$-sets with the same permutation character. Declare the points orthonormal. We prove there is a $\Gamma$-equivariant rational isometry

$$
 \mathbb Q[X]^{\oplus r}\ \simeq\ \mathbb Q[Y]^{\oplus r}
$$

integral with integral inverse at every prime in $S$. The isometry may depend on the finite set $S$.

We use the Brauer local-global theorem with its sum of local invariants, Hasse–Minkowski and the classification of positive involutions. For the underlying facts on Hermitian forms see Scharlau, *Quadratic and Hermitian Forms*, Chapter 10, and [Orr, §§3–4](https://arxiv.org/pdf/1506.04011).

The underlying rational modules are isomorphic by ordinary character theory. Fix one module $V$ with its form $b$ and transport the other form back as $b(h\cdot,\cdot)$. Then $h$ is positive, self-adjoint and belongs to

$$
 R=\operatorname{End}_{\mathbb Q\Gamma}(V)
$$

with involution $*$ adjoint to $b$. We may arrange that the identification before transport is integral and invertible at all $\ell\in S$. Indeed the reductions of the two permutation lattices are semisimple by Maschke. The dimensions of both endomorphism spaces and of the cross Hom spaces are identical, since they count orbits on ordered pairs by invariant matrices, and the fixed point counts agree. Subtracting twice the cross dimension from the sum of the two endomorphism dimensions expresses zero as a sum of squared multiplicity differences weighted by simple endomorphism dimensions. Hence the reductions are isomorphic. Lift such maps by the Chinese remainder theorem on the coefficients constant on the orbits of $Y\times X$. Include one extra prime away from $p$ if necessary to ensure rational invertibility.

At any other $\ell\ne p$ use another local integral identification by the same argument. Its transported form is isometric over $\mathbb Q_\ell$ to the first transported form.

### The algebras away from $p$

Put $\Lambda_\ell=\operatorname{End}_{\mathbb Z_\ell\Gamma}(\mathbb Z_\ell[X])$ for $\ell\ne p$. It is a product of full matrix rings over rings of integers of unramified extensions of $\mathbb Q_\ell$. Indeed reduction is the full endomorphism algebra by the orbit basis. This is a product of matrix rings over finite fields by semisimplicity and the finite division ring theorem. Lift a complete set of orthogonal diagonal idempotents by completeness, successively in complementary corners. Corners between different residual blocks vanish by Nakayama. Within a block lift opposite matrix units between the first and each other idempotent. Their products are units in the respective corners, so correcting one lift by an inverse gives mutually inverse identifications of the summands. This gives full matrix units. A first diagonal corner reducing to $\mathbf F_{\ell^a}$ is free of rank $a$ over $\mathbb Z_\ell$. Lift a generator of the residue field and correct it by Hensel iteration to a root of a monic lift of its separable minimal polynomial. The iteration uses only commuting expressions in one element. The first $a$ powers starting with one form a basis by reduction, proving the claim.

Every rational simple factor of $R$ has center $F$ a character field, hence a subfield of a $p$-power cyclotomic field. Indeed the simple factors correspond to Galois orbits of complex constituents and their centers are the fields fixed by the stabilizers of the characters. Each center and each subfield has exactly one place over $p$ by total ramification. Adjoint preserves each factor and acts by complex conjugation on the center, as follows from the action of $g\mapsto g^{-1}$ on character idempotents in the group algebra, whose image has the same center as its commutant. Thus $F$ is totally real or CM.

By the integral description each simple factor splits at all finite places away from $p$. If $F$ is CM, Brauer reciprocity forces splitting at the last place as well. For real $F$ the involution is of the first kind, so the Brauer class has order dividing two. The orthogonal case is split at the real places by positivity, hence split everywhere by the same argument. In the symplectic case positivity forces quaternionic type at every real place, so the underlying division algebra is a totally definite quaternion algebra by the local invariant classification.

### The forms on the simple factors

The comparison reduces to $x^* h x=1$ after taking $r$ copies, block by block. In a matrix factor with adjoint given by a form of matrix $B$, this is precisely the comparison of $B$ and $Bh$, each repeated $r$ times. For the split orthogonal factors these are symmetric forms over $F$, and for CM factors they are Hermitian over $F/F^+$, where $F^+$ is the real subfield. At each archimedean place the two forms have the same signature. Indeed the positive operator $h$ has an invertible self-adjoint square root in $R\otimes\mathbb R$ by polynomial interpolation on its real spectrum. In the totally definite quaternion case we are comparing Hermitian forms for canonical quaternion conjugation, so dimension and real signatures suffice by the classification of quaternion Hermitian forms. This handles those factors.

At a finite place away from $p$ the order described above is stable under adjoint, because the original permutation lattice is self-dual. In a single matrix block with involution fixing its place, an implementing matrix $B$ is a scalar times an integral invertible matrix. Indeed conjugation by $B$ normalizes the full matrix order since transpose and field conjugation do, and any lattice stable under all integral matrix units is homothetic to the standard lattice. Scale by a power of the local uniformizer in the fixed field to make $B$ unimodular, possible also in the unramified unitary case. With a local integral identification, $Bh$ is unimodular too. For the quaternionic factors the algebra splits here and the involution is symplectic. In split coordinates $B$ and $Bh$ are unimodular alternating matrices, integrally congruent by successively splitting off pairs of vectors of pairing one. In a pair of exchanged blocks the comparison is automatic over the order, since the two summands pair perfectly after scaling and a basis change in one determines the dual change in the other.

**CM factors.** Unimodular Hermitian forms of equal rank over an unramified quadratic extension of local fields are integrally isometric, even at residue characteristic two. Reduction has a vector of nonzero length by nondegeneracy and surjectivity of the residue trace. Split off a unit line and repeat. Norms on units are onto by the residue norm and successive trace corrections on principal units. This proves local comparison at all finite places away from $p$. Globally, take the quadratic forms $v\mapsto B(v,v)$ and $v\mapsto (Bh)(v,v)$ over $F^+$. Their determinants agree modulo squares since diagonalization gives sums of scaled copies of the same binary norm form. Their local Hasse invariants agree except possibly at the unique remaining place, hence agree there by reciprocity. Hasse–Minkowski gives a quadratic isometry. This implies Hermitian isometry by induction. Match a represented nonzero length, split off the corresponding Hermitian lines and cancel their common quadratic norm summands by Witt cancellation.

**Orthogonal factors for $p=2$.** Take two copies. Determinants now agree modulo squares. At every odd finite place the repeated unimodular forms are integrally isometric by rank and determinant. Indeed reduce over the finite field and lift an isometry successively by the linear correction of a symmetric error using division by two. The real signatures agree. Once more the remaining Hasse invariant is forced, giving global isometry.

**Orthogonal factors for odd $p$.** Only the trivial character occurs here. Indeed squaring permutes $\Gamma$, so the Frobenius–Schur indicator of every nontrivial irreducible character is zero. The trivial spaces have orbit sums as orthogonal bases, with squared lengths $p^e$ for the orbit exponents $e$. These bases span the invariant lattices at every $\ell\ne p$. Scale them by $p^{-\lfloor e/2\rfloor}$ to leave just lengths squared $1,p$.

The two sets have the same number of orbits and the same cardinality. Let $b_X,b_Y$ count orbits of odd exponent. Modulo $2(p-1)$ we have $p^2\equiv1$, so subtracting the two cardinalities gives $b_X\equiv b_Y\bmod 2$. For $p\equiv3\bmod4$ the same argument works modulo $4(p-1)$ and yields agreement modulo four. If $p\equiv1\bmod4$, two copies of the scalar form with coefficient $p$ can be replaced by two with coefficient one by multiplication by a Gaussian integer of norm $p$. For $p\equiv3\bmod4$ use blocks of four and left multiplication by an integral quaternion of norm $p$ by the four-square theorem. These changes are invertible away from $p$. This gives one simultaneous isometry on this factor.

### Keeping the prescribed primes

For the other factors we have rational isometries and local integral isometries at $S$. We explain why both requirements can be met together. Choose a rational isometry as origin. The desired changes at the places in $S$ are points of the isometry group of the source form. On orthogonal factors arrange determinant one for the changes. At each such place the residue characteristic is odd, so a reflection in a vector whose squared length is a local unit preserves the unimodular lattice and toggles the determinant. Compose the local isometry with that reflection if needed. This adjustment is made in each completion of the center separately.

The groups now in use are special orthogonal, unitary, or the isometry group of a quaternion Hermitian form for canonical conjugation. They are connected, as is seen over an algebraic closure where the last two become general linear and symplectic groups respectively. The Cayley map

$$
 y\longmapsto (1-y)(1+y)^{-1},\qquad y^*=-y
$$

and its inverse of the same shape identify dense open subsets of the skew-adjoint vector space and the group. Here $*$ on repeated copies includes matrix transpose. The chart is dense also in each local topology. Indeed its complement is a proper algebraic subset of a smooth connected group, and every neighborhood of a local point contains a translate of a neighborhood in the identity chart, which is Zariski dense. Approximate the finitely many desired changes in these charts by a single rational change using weak approximation in the vector space over the fixed field. Integrality and invertibility of the resulting isometry at the chosen primes are open conditions. This proves the comparison.

The copy count is sharp for permutation modules in general. For $\Gamma=C_2^2$ the regular set plus two fixed points and the disjoint union of the three two-point coset sets have the same permutation character. Their invariant spaces have Gram determinants $4$ and $8$, distinct modulo rational squares.

## 2. From permutation isometries to polarizations

Write $L/K$ for the splitting extension, $D=\operatorname{Gal}(L/K)$ and $A=\operatorname{Aut}(C_{\overline K})$. A companion cocycle becomes a homomorphism over $L$ trivial at every place, hence zero by Chebotarev. It therefore factors through $D$. Its restriction to every cyclic subgroup of $D$ is a coboundary, by applying Chebotarev to unramified places of $K$. For each such cocycle $z$ use the permutation action of $\Gamma=A\rtimes D$ on the set $A$ given by

$$
 (a,d)x=z_d\,d(x)a^{-1}.
$$

The cocycle law proves this is an action. Over $A\rtimes\langle d\rangle$ it is conjugate by a left translation to the untwisted action, since $z$ is a coboundary there. Hence any two of these permutation sets have identical characters.

Apply Section 1 to cocycles $z,z'$ for the two companions. Commutation with right translations means the resulting isometry is a matrix $U$ acting by left multiplication, with entries in $\mathbb Q[A]$ integral at every prime in $S$. Writing $*$ for transpose and inversion of group elements, we have

$$
 U^*U=UU^*=1,\qquad U z_d=z'_d\,d(U).
$$

These identities hold in the matrix algebra by faithfulness of the regular representation. Clear denominators by $m>0$ prime to $S$, multiplying further by a positive integer to arrange $m\equiv1\bmod N$ if desired.

Act on the Jacobian of $C$ by pushforward of divisor classes. Curve automorphisms preserve its canonical principal polarization, so $*$ acts as the Rosati adjoint. The second identity descends $mU$ from $L$ to a homomorphism $f:J^r\to(J')^r$ for the two twisted descent actions. The first identity gives both composites with its adjoint equal to multiplication by $m^2$. Thus $f$ is an isogeny, with degree $m^{2r\dim J}$. For $m\equiv1\bmod N$ the pullback of the target pairing on $N$-torsion is the original pairing raised to $m^2$, hence unchanged. All identities hold for group schemes. $\square$
