# Prescribed local forms of curves and Jacobians with isogenies of coprime degrees

Let $M/K$ be any finite Galois extension of global fields with group $G$. At each normal subgroup $D\trianglelefteq G$ choose a finite abelian group $F_D$. For $E\le D$ both normal, prescribe a homomorphism $f_{D,E}$ from $F_D$ to $F_E$, respecting identities and composition. A companion is an isomorphism class of forms isomorphic over every completion. For a principally polarized abelian variety the isomorphisms preserve the origin and polarization.

**Theorem.** There exists one smooth projective geometrically integral curve $C/K$ of arbitrarily large genus with the following properties.

1. The entire companion sets of $C$ over the Galois intermediate fields $M^D$ identify with the pointed sets $F_D$, with base change given by the prescribed maps. The same holds for the canonically polarized Jacobian, via the Jacobian map.
2. Over each listed field all these curves have isomorphic automorphism group schemes. The analogous assertion holds for the polarized Jacobians.
3. For any finite set of rational primes, any two of the Jacobians at the same field admit an isogeny over that field of degree divisible by none of those primes, after forgetting the polarization. The curve and the diagram are independent of the primes. In fact their finite group schemes of $m$-torsion are isomorphic for every $m\ge1$, including in positive characteristic.

One may take the exact splitting field $L$ of the geometric automorphisms over $K$ to contain $M$ with $[L:M]=36$. If the prime avoidance in assertion 3 is required only for odd primes, degree four suffices and is minimal among Galois splitting extensions containing $M$ when $F_1\ne0$. No optimality at 36 is claimed.

The groups are labels for pointed sets. The theorem does not impose a group law on nonabelian cohomology. In particular the cardinalities at all Galois intermediate fields can be specified independently by taking cyclic labels with all strict maps zero. Section 6 gives a different result covering nonnormal subgroups as well.

For context, [Borovoi](https://arxiv.org/abs/2611.04773) studies relative localization for reductive groups, and [Biswas and Creutz](https://arxiv.org/abs/2612.19829) realize finite subgroups in Tate–Shafarevich groups of abelian varieties. Here the coefficients in the local test are finite automorphism groups. The principal steps are a representation that turns elementwise conjugacy into simultaneous conjugacy and a permutation-module argument that works even at primes dividing the automorphism group order.

## 1. Localization and the choice of extensions

For a finite étale group scheme split over $L/K$ write $A$ for its geometric group, with action of $Q=\mathrm{Gal}(L/K)$. Over $L^E$ the kernel of localization in degree one is the set of classes in $H^1(E,A)$ trivial on all $E\cap D_w$, where $w$ runs over **all** places of $L$ and $D_w$ is its decomposition group in $Q$. Indeed a locally trivial cocycle restricts over $L$ to a homomorphism trivial everywhere locally. Chebotarev on its finite image makes this homomorphism trivial. The cocycle thus factors through $E$, and the same inflation test on local groups proves the description. In particular every cyclic subgroup is tested up to conjugacy, by Chebotarev over $L^E$.

Take $Q=G\times V$, with $V=V_2$ or $V_2\times V_3$, where $V_p=(\mathbb Z/p)^2$. We require the projection of each $D_w$ to $V_2$ to be cyclic. Here are field choices.

* Over number fields, take two rational primes $a,b$ unramified in a normal closure of $M/\mathbb Q$, both 1 modulo 8 and $b\equiv1\bmod a$, by Dirichlet. Adjoin their square roots. Each prime splits in the other's quadratic field by reciprocity, and 2 and infinity split completely. Elsewhere the local groups are cyclic by unramifiedness. Every quadratic subfield ramifies at one of the fresh primes, so the extension before base change is disjoint from $M$. For $V_3$ take the cyclic cubic subfields of the cyclotomic fields of two fresh prime conductors 1 modulo 3, unramified in the preceding compositum. Each is totally ramified at its conductor. Every nontrivial cubic subfield of the product ramifies at one of these primes.
* Over function fields take a separating rational subfield $k(t)$ with $k$ finite. Use primes outside the branch locus of $M/k(t)$. For $V_2$ in odd characteristic take two monic irreducibles $a,b$ of even degrees with $b\equiv1\bmod a$ by polynomial Dirichlet. Polynomial reciprocity and splitting at infinity give the same argument. In characteristic two take distinct $a,b$ of equal degree and use Artin–Schreier parameters $a/b,b/a$. Each has one simple pole where the other vanishes. Both extensions are unramified at infinity and the sum has both poles.
* For the optional $V_3$ over $k(t)$ choose two new finite primes unramified in the preceding compositum. In characteristic three use the reciprocals of their monic generators as Artin–Schreier parameters. If $k$ contains the cube roots of unity in characteristic different from three, use cube roots of the generators. Otherwise choose the primes of even degree, so each splits into conjugate factors $a,\bar a$ over the quadratic constant extension. Adjoin a cube root $z$ of $a/\bar a$ there. The constant involution extends by $z\mapsto z^{-1}$ and commutes with $z\mapsto\zeta_3z$ since it inverts $\zeta_3$. Its fixed field gives a cyclic cubic extension ramified at the chosen prime and unramified at the other. In each case independent ramification gives disjointness as above.

Base change to $K$ preserves the stated disjointness and local cyclicity at $V_2$. This gives $L$ as required.

## 2. Realizing a diagram without commutativity of the Galois group

On normal subgroups of $Q$ use the given diagram on those containing $V$, via quotient by $V$, and assign zero elsewhere with zero maps involving zero groups. Write these extended labels as $F_D$ again. This is functorial since the subgroups containing $V$ form an upward closed collection. The normal closure of every local subgroup has zero label, since conjugation leaves its projection to $V_2$ unchanged.

Let $B=\bigoplus_{D\trianglelefteq Q}F_D$ with inclusions $i_D$. For normal $H$ set

$$
N_H=\langle i_D(x)-i_H(f_{D,H}x):D\ge H,\ x\in F_D\rangle,\quad
P=\ker\left(\bigoplus_H N_H\xrightarrow{\mathrm{sum}} B\right).
$$

All subgroup indices in these sums are normal. In particular $N_1=B$. Choose a prime $p>|Q|$. Put $U_H=\mathrm{GL}_{|Q/H|}(\mathbb F_p)$ with the faithful regular permutation representation $j_H$ of $Q/H$. Use

$$
W=\prod_H U_H^{N_H},\qquad A=W\rtimes P .
$$

The indices in a block are the elements of $N_H$. The $H$-component of $P$ translates them. Let $\rho_0:Q\to W$ put $j_H(qH)$ at index zero in each block and identities elsewhere. Let $Q$ act on $A$ by conjugation through $\rho_0$.

Over $L^E$ multiplication of a cocycle on the right by $\rho_0$ gives a homomorphism $\rho:E\to A$ up to conjugacy. Local triviality is conjugacy to $\rho_0$ on the local subgroups. Cyclic tests force the image into $W$. In block $H$ each $e\notin H$ has a single nonidentity entry conjugate to $j_H(eH)$, and $E\cap H$ maps to the identity there. The nonidentity entries use one common index per block, since the product of two elements having different such indices would have two nonidentity entries.

We check simultaneous conjugacy within that index. The representation on $E$ and the restriction of $j_H$ have equal trace on every element. Both are semisimple by Maschke. For each irreducible $\mathbb F_p[E]$-module $T$ the trace of averaging on $\mathrm{Hom}_{\mathbb F_p}(T,U)$ gives $\dim\mathrm{Hom}_E(T,U)$ modulo $p$ in terms of the traces on $T$ and on the representation space $U$. This dimension is the multiplicity times $\dim\mathrm{End}_E(T)$. The latter is at most $\dim T\le |E|$ by evaluation on a generating vector. It is positive and invertible modulo $p$. Multiplicities are at most $|Q|<p$, so they agree integrally. The representations are therefore conjugate over $\mathbb F_p$. Conjugation in $W$ performs all these normalizations independently.

Call $H$ active if $E\not\le H$. Normalized choices consist of one index $a_H\in N_H$ per active block. Conversely every choice gives a homomorphism. Conjugation by $W$ preserves the occupied indices, and $P$ translates them. Thus the classes in this family are labelled by the sum of the indices in

$$
J_E=B\Big/\sum_{H\ge E}N_H.
$$

Indeed a difference of choices can be completed to an element of $P$ precisely when the inactive coordinates can offset its sum. Every label occurs since $N_1=B$ is active for $E\ne1$, and $J_1=0$. Restriction is the natural quotient map.

Let $E^Q$ denote normal closure. Directly from the relations,

$$
J_E\simeq F_{E^Q}\oplus\!\!\bigoplus_{D\,\mid\, E\not\le D}F_D.
$$

Here the second sum is over normal $D$ not containing $E$. Send each containing coordinate to $F_{E^Q}$ by its prescribed map and leave the others unchanged. Functoriality kills the relations and the relations at $H=E^Q$ give the inverse by inclusion. Every outside coordinate is detected by restriction to $\langle e\rangle$ for some $e\in E\setminus D$, since it stays a separate coordinate. Cyclic tests therefore kill it. On $F_{E^Q}$ all local tests vanish by the choice of the extended diagram. In particular at $E=D\times V$ the labels and restrictions are the original diagram.

A further consequence will be essential. For each $V_p$ factor and every line in $V_p$, each labelled class restricts trivially to the subgroup of $E$ projecting into that line. Indeed its normal closure in $Q$ does not contain $V$, so the first coordinate maps to zero, and no new outside coordinate is produced.

## 3. The geometric realization

To make the splitting field exact, multiply $A$ by the additive regular module $\mathbb F_2[Q]$ with its faithful left action. Restricted to any subgroup this is a sum of regular modules with first cohomology zero by Shapiro's lemma. All localization kernels and their maps remain unchanged.

Use [Bragg, Theorems 3.1 and 4.1](https://arxiv.org/pdf/2304.02778#page=15) with base curve the projective line. This realizes the resulting finite étale group scheme as the full automorphism scheme of a smooth projective geometrically integral curve of arbitrarily large genus with free geometric action. Forms and their restrictions are classified by Galois descent, so Section 2 gives all companions. For a normalized representative, translation of indices by the tuple $(a_H)$ without a sum restriction, using zero on inactive blocks, is an automorphism of $A$ fixing $P$. It commutes with all allowed translations and carries $\rho_0|_E$ to $\rho$. It therefore intertwines the original and twisted actions. Extend by the identity on the regular module. This proves the assertion on automorphism schemes.

Take genus at least three. The curve is nonhyperelliptic since a hyperelliptic involution would have fixed points by Riemann–Hurwitz. A purely inseparable double cover of the projective line over an algebraically closed field would have genus zero. By [strong Torelli, Milne, Theorem 12.1](https://jmilne.org/math/xnotes/JVs.pdf#page=38), the automorphism group of the canonically polarized Jacobian is equivariantly the product of the curve automorphism group with the constant group generated by inversion. These are finite étale automorphism schemes by rigidity for the polarized abelian variety and the genus bound for the curve. The constant factor has trivial localization kernel by Chebotarev, including in characteristic two. Jacobian formation commutes with twisting. This proves the first two assertions, including surjectivity onto all polarized companions. For the minimality at four, an enlargement of relative degree below four that is Galois over $K$ is cyclic over $M$. The cyclic test over $M$ forces a singleton.

## 4. A permutation-module lemma

Let a finite group $E$ act on a finite group $A$ and let $z$ be a cocycle. Suppose $E$ maps onto $V_p$ and $z$ is a coboundary on the inverse image of every line. For each prime $\ell\ne p$ we claim there is a unit $u$ in $\mathbb F_\ell[A]$ satisfying

$$
z(e)e(u)=u\qquad(e\in E). \tag{3}
$$

On the vector space $\mathbb F_\ell[A]$ consider two permutation representations $U,U'$ of $\Gamma=A\rtimes E$. On basis elements they act by

$$
(b,e)x=e(x)b^{-1},\qquad (b,e)x=z(e)e(x)b^{-1},
$$

respectively. They are isomorphic on the inverse image in $\Gamma$ of each line and also of zero, by left multiplication by a trivializing element. Inducing each restriction back to $\Gamma$ gives an isomorphism after tensoring with the corresponding permutation module $\mathbb F_\ell[V_p/H]$, inflated to $\Gamma$. This is the tensor identity for induction, or follows by mapping $g\otimes v$ to $gv\otimes[gH]$ with the coset taken in the quotient.

Over $\mathbb F_\ell$ there is a $V_p$-module isomorphism

$$
\bigoplus_{H\ {\rm line}}\mathbb F_\ell[V_p/H]
\simeq \mathbb F_\ell[V_p]\oplus\mathbb F_\ell^{\,p}.
$$

Indeed the line averages on the regular module are idempotents whose pairwise products for distinct lines are the full average. Their sum is the identity plus $p$ times the full average, by counting lines through each element. Removing the common constant direction from each image thus gives a direct decomposition of the augmentation space. This proof only inverts $p$.

Tensor the isomorphism with $U$ and $U'$. The left sides agree by the line tests, and the regular tensor terms agree by the zero test. Krull–Schmidt cancellation gives $U^{\oplus p}\simeq (U')^{\oplus p}$ and then $U\simeq U'$, even if $\ell$ divides $|\Gamma|$. An intertwiner commutes with all right multiplications by $A$, so it is left multiplication by a unit. Equivariance under $E$ is exactly (3).

## 5. Simultaneous avoidance of primes

Fix any finite set of primes. In the degree-36 construction use $p=2$ for every odd $\ell$ and $p=3$ for $\ell=2$. For degree four use just $p=2$ and odd $\ell$. Apply Section 4 with the full geometric curve automorphism group, taking cocycles trivial on the regular factor. Equation (3) says that coefficients are constant on the orbits of the permutations $x\mapsto z(e)e(x)$. Thus by the Chinese remainder theorem, orbit by orbit, the units lift simultaneously to one $u\in\mathbb Z[A]$ satisfying (3). Include an extra allowed prime if the set is empty. The determinant $d$ of left multiplication is nonzero and prime to every chosen prime. The adjugate gives an integral element $v$ with $uv=vu=d$, since over $\mathbb Q$ the inverse is left multiplication by $u^{-1}$.

Let the group act on the Jacobian and extend linearly to its endomorphisms. Identity (3) descends $u$ as a morphism to the twisted Jacobian. The inverse relation descends $v$ in the other direction. Their composites are multiplication by $d$, so both are isogenies with degrees dividing $|d|^{2g}$ in genus $g$. Composing through the original Jacobian gives the pairwise assertion. If the chosen set contains all prime divisors of $m$, multiplication by $d$ is invertible on the full group scheme of $m$-torsion. This proves assertion 3. The maps here need not preserve the polarizations.

## 6. A different realization on all intermediate fields

For any finite abelian $G$-module $Y$ there is a curve realizing $Y^E$ over $M^E$ for every subgroup $E\le G$, with inclusions for restriction and the given action for conjugation. Here the geometric automorphism group may be taken metabelian. Degree four and the odd-prime conclusion suffice. This statement includes nonnormal fields but specifies fixed-point diagrams.

Use $Q=G\times V_2$ and put $W=(\mathbb F_2^Y)^3$, with coordinates indexed by $Y$ in each block. Let $P$ be the kernel of addition $Y^3\to Y$, acting by translations, and set $A=W\rtimes P$. The group $G$ acts on indices and on $P$ through $Y$. Let $V_2$ act by conjugation by $\rho_0(v)$, its three nontrivial binary characters placed respectively at index zero in the three blocks. These actions commute.

For a locally trivial cocycle on $E\times V_2$, its restriction to $V_2$ multiplied by $\rho_0$ gives a homomorphism. Cyclic tests place each character at some index $y_i$, by the single-index argument of Section 2. Commutation in the cocycle identity for $e\in E$ and $v\in V_2$ says that conjugation by $z(e)$ carries the $e$-translate of this homomorphism back to itself. Thus its $P$-component has entries $y_i-e y_i$. In particular $s=\sum y_i$ is fixed by $E$. Conjugate by a translation of sum zero to put the indices at $(s,0,0)$. The $P$-component on $E$ now vanishes.

The remaining $W$-valued cocycle on $E$ is trivial on cyclic groups already in $W$. Indeed a trivializing element in $W\rtimes P$ must have invariant $P$-component on the subgroup tested and its coboundary then comes from its $W$-component. For a permutation module these tests force triviality. On each orbit Shapiro identifies the class with a homomorphism from the point stabilizer to $\mathbb F_2$, detected on cyclic subgroups by evaluation at that point. A $W$-conjugation kills the cocycle on $E$ without changing the indices.

Conversely every $s\in Y^E$ gives this normalized cocycle, trivial on $E$ and obtained on $V_2$ from the indicated homomorphism. On each line of $V_2$ one character vanishes, so a translation to the active indices can be offset in the inactive block to have sum zero. The translation can be chosen $E$-fixed. This gives triviality over the full inverse image of the line, hence locally. The sum distinguishes classes and gives the stated maps. Translation by $(s,0,0)$ without the sum restriction intertwines the twisted and original actions. Apply Sections 3–5, including the faithful regular factor, to finish.
