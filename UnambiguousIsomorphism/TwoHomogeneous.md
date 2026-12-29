# Detecting proper overgroups of two-homogeneous groups

Let $H\le S_\Omega$ be given by generators, $|\Omega|=n$. Call $H$ two-homogeneous if it acts transitively on unordered pairs of different points. A list of **probes** for $H$ is a list of permutations meeting $K\setminus H$ for every $H<K\le S_\Omega$. Extra permutations anywhere in the list are harmless.

**Theorem.** For every two-homogeneous $H$ a list of probes can be constructed in deterministic polynomial time in the permutation input size.

In particular one can recognize two-homogeneity of a hidden group with deterministic polynomial-time membership in UP, recovering the full group unambiguously on success. Neither hypotheses on a presentation of the hidden group nor proper-overgroup queries are required. This is a use of the certificate principle in [Transitive overgroups](TransitiveOvergroups.md). It concerns possibly very large groups. The familiar test of listing a group given by a short base does not apply in general.

## 1. Classification input

We use the classification of finite doubly transitive groups, as in Dixon and Mortimer, *Permutation Groups*, §7.7, and the [list of actions in Chapter 2 here](https://arxiv.org/pdf/2610.15340#page=19). See also Hering's transitive linear group theorem in [Generating sets for primitive three-halves-transitive groups, Lemma 3.3 and the proof following it](https://arxiv.org/pdf/2202.09705#page=6). We recall precisely the large-degree consequences used. All arguments below can discard bounded degrees, where one can take the whole symmetric group. Throughout, logarithms are to base two.

A two-homogeneous group is primitive. If it is not doubly transitive, no involution can belong to it, since swapping a pair suffices for double transitivity. By the odd order theorem it is solvable. A minimal normal subgroup is then elementary abelian and transitive, hence regular. This is affine type.

Apart from affine type, the group is almost simple. In large degree its simple socle and the degree must be among

* $A_n$ in its natural action,
* $\mathrm{PSL}_a(s)$, with $n=1+s+\cdots+s^{a-1}$ and $a\ge2$, inside the projective semilinear group on points, allowing passage to the dual,
* $\mathrm{Sp}_{2r}(2)$, with $n=2^{r-1}(2^r\pm1)$,
* $\mathrm{PSU}_3(q)$ or $\vphantom{G}^2G_2(q)$, with $n=q^3+1$, the latter with $q$ an odd power of three,
* $\vphantom{B}^2B_2(q)$, with $n=q^2+1$ and $q$ an odd power of two.

For a linear group transitive on nonzero vectors in a sufficiently large space of cardinality $p^d$, there are the following possibilities up to a choice of scalar field and basis.

1. It is contained in $\Gamma L_1(p^d)$.
2. With $p^d=t^m$ it contains a perfect normal subgroup $M$ acting transitively on the nonzero vectors. This is $\mathrm{SL}_m(t)$, $\mathrm{Sp}_m(t)$ for even $m\ge4$, or $G_2(t)$ with $m=6$ and $t$ even. The whole group is semilinear over $t$ and in the last two cases preserves symplectic orthogonality. In the symplectic case this follows from uniqueness up to scalar of the invariant alternating form. For the last case use the description by scalars, $G_2(t)$ and field automorphisms following Lemma 3.3, and the [transitive symplectic realization recalled in the proof of Proposition 6.1 here](https://arxiv.org/pdf/1210.1652#page=8).

Every overgroup is again two-homogeneous. Always include all three-cycles and one transposition. These suffice for overgroups containing $A_n$.

## 2. Nesting outside affine type

We prove that if $K$ is almost simple and does not contain $A_n$, every two-homogeneous subgroup $H$ of $K$ contains its socle, in sufficiently large degree. The subgroup then has the same socle. Indeed the centralizer of the simple socle in its automorphism group is trivial. We include the details to make clear which coincidences of degrees matter.

### Projective overgroup

Lift $H$ to its full preimage $L$ in the semilinear group of dimension $a$ over $\mathbb F_s$. With all the scalars present, $L$ acts transitively on the nonzero vectors over the prime field. The semilinear case of dimension one in the linear classification gives
$$
              |H|\le n\log(s^a),
$$
impossible as $|H|\ge n(n-1)/2$ and $s^a\le n^2$. In the remaining cases the perfect normal subgroup $M$ lies in $\mathrm{GL}_a(s)$ because the quotient by linear maps is cyclic.

The commutant of $M$ over the prime field is a field $E$, by irreducibility, Schur's lemma and the finite division ring theorem. It contains both scalar fields $\mathbb F_s$ and $\mathbb F_t$ and is normalized by $L$. If $E$ strictly contains $\mathbb F_s$, the $E$-lines give a nontrivial system of imprimitivity on the $s$-lines. Indeed $M$ is nonabelian, so the $E$-dimension cannot be one. Thus $E=\mathbb F_s$. In particular $E^\times\le L$ and is $t$-linear. For $\mathrm{SL}$ and $\mathrm{Sp}$ the $t$-linear commutant is scalar, since it preserves every line by commuting with transvections. In the $G_2$ case the $t$-linear part of $L$ is contained in $\mathbb F_t^\times M$ by the description in Section 1, and $M$ is centerless. Again we get $E=\mathbb F_t$. Consequently $s=t$ with the same scalar structure. The two symplectic possibilities contradict two-homogeneity, by orthogonality of distinct lines. The special linear case gives the assertion.

### Other almost simple overgroups

Here are the elementary restrictions on the last three rows in Section 1.

* None of the degrees is a prime power for large parameters. This is immediate for $2^{r-1}(2^r\pm1)$. For $q^3+1$, the factors $q+1$ and $q^2-q+1$ have gcd dividing three and the second has at most one factor of three. For $q=2^h$ with $h$ odd, $q^2+1=4^h+1$ has five-part $5\cdot 5^{v_5(h)}\le5h$ by lifting the exponent.
* The symplectic degree is even and cannot equal $q^3+1$ for large parameters. In the even-degree case the two-part of $q^3+1$ is at most $q+1$, whereas the two-part of the symplectic degree has order $\sqrt n$ up to constant factors. The Suzuki degree is odd.
* For projective degree $n=1+s+\cdots+s^{a-1}$, a faithful linear representation of $\mathrm{PSL}_a(s)$ in characteristic coprime to $s$ has dimension at least $(n-2)/4$. Indeed use the elementary abelian subgroup of upper shears in the first row. Over an algebraic closure some nontrivial weight occurs. For $a\ge3$ the lower $\mathrm{SL}_{a-1}(s)$ acts transitively on all $s^{a-1}-1$ nontrivial weights, by the trace pairing. For $a=2$ the diagonal group acts by squares and gives an orbit of length at least $(s-1)/2$. Distinct weights require separate dimensions.

The socle of $H$ must now be nonabelian simple. It embeds into the socle of $K$ because the outer quotient is solvable. In the symplectic case projective degree forces odd $s$ and the dimension bound contradicts dimension $2r$ over the binary field. Thus the subgroup is again symplectic, with $r$ determined by the two-part of $n$, and equality of socles follows by order.

In the unitary, Ree and Suzuki cases, $n-1$ is a prime power. A projective subgroup would force $a=2$ by the coprime factors $s$ and $1+s+\cdots+s^{a-2}$ of $n-1$. But $\mathrm{PSL}_2(n-1)$ has order at least $(n-1)((n-1)^2-1)/2$, too large. The three possible ambient socle orders are respectively
$$
 \frac{q^3(q^3+1)(q^2-1)}{\gcd(3,q+1)},\quad
 q^3(q^3+1)(q-1),\quad q^2(q^2+1)(q-1).
$$
Within each family $q$ is determined. For a common Suzuki and unitary degree one would need $q=u^3$ in the Suzuki row and $u^2$ in the unitary row. The unitary socle is larger. In the reverse direction divisibility would require $u^3-1$ to divide $u^4-1$, impossible. The Ree degree cannot coincide with a Suzuki degree. At a common Ree and unitary degree the unitary socle is larger, and the Ree socle contains an element of order nine by [Bäärnhielm, Proposition 3.1(5)](https://arxiv.org/pdf/1206.0411#page=5). In characteristic three the unitary socle has no such element, since unipotent matrices of dimension three have exponent dividing three and passing to a quotient cannot increase the Sylow exponent. This finishes the proof of nesting.

### Probes for a common simple socle

Use polynomial-time permutation group algorithms to find $S=\operatorname{Soc}(H)$ and, when it is nonabelian simple, list representatives for $\operatorname{Aut}(S)$ modulo inners by images of generators. See [Kantor and Luks on quotient groups](https://darkwing.uoregon.edu/~kantor/PAPERS/quotient.pdf) and [Luks and Miyazaki, Proposition 3.18 and Corollary 3.19](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=16), as detailed in [Simple layers](SimpleLayers.md).

For each representative $\alpha$ list all permutations $f$ inducing it. Try every possible image of a fixed point and propagate $f(gx)=\alpha(g)f(x)$ along the generators of $S$, checking consistency and bijectivity. Transitivity forces every value. Any element of $K\setminus H$ can be multiplied by a member of $S\le H$ to occur on this list.

## 3. Recognizing possible scalar fields in the affine case

Suppose $K$ is affine with translation group $V$ of size $n=p^d$. Then $H$ is also affine. Indeed an almost simple $H$ cannot have one of the last three degrees in Section 1 by the prime power test. Its simple socle would embed into $\mathrm{GL}_d(p)$ by projection. Alternating groups are too large, and in the projective case $p$ is coprime to $s$ by the degree formula, contradicting the dimension bound since $d\le\log n$.

Write $T$ for the translation subgroup of $H$. Its projection into $\mathrm{GL}_d(p)$ is a normal $p$-subgroup of the linear image of $H$. This image is irreducible, since an invariant proper nonzero subspace gives an invariant partition into cosets. The normal $p$-subgroup has a nonzero fixed space and is therefore trivial by irreducibility. Thus $T=V$ by orders.

We have access to $V$ from $H$ alone as its socle. Indeed it is minimal normal and self-centralizing. Identify points with translations using a chosen origin, and translations with vectors by choosing a basis greedily. All $n$ translations and basis expansions can be listed in polynomial time. Put $J=H_0$ and $B=K_0$ and use
$$
                  J^+=\langle J,-I\rangle,\qquad
                  B^+=\langle B,-I\rangle.
$$
Both enlarged groups are transitive on nonzero vectors, since unordered pairs have differences defined up to sign. It suffices to probe $B\setminus J$ in these coordinates. We take care to retain this goal even if the two enlargements coincide.

**Scalar field lemma.** List in polynomial time all subfields of $\operatorname{End}_{\mathbb F_p}(V)$ containing $\mathbb F_p I$ and normalized by $J$. In particular this includes each scalar structure in Section 1 for $B^+$.

To prove the lemma, let $E$ be such a field. The action of $J^+$ on $E$ is cyclic, so its derived group centralizes $E$. If the derived group is irreducible, its commuting algebra has at most $n$ elements, since evaluation at a nonzero vector is injective. This handles case 2 of the transitive linear list, by perfectness and transitivity of $M$. Construct the algebra by linear equations and list it whenever its dimension is at most $d$.

In case 1 we have $|J^+|\le(n-1)d$. Whenever this size bound holds enumerate the group. For every cyclic subgroup of index at most $d^2$, take the commuting algebra also, again listing it only if its dimension is at most $d$. One cyclic subgroup $C$ of index at most $d$ is the intersection with the linear scalar group of the one-dimensional semilinear description. This subgroup need not centralize $E$. Instead consider its intersection $C_0$ with the kernel of the action on $E$. The latter kernel has index at most $d$, so $C_0$ is cyclic of index at most $d^2$ in $J^+$.

Here $|C_0|\ge(n-1)/d^2>\sqrt n-1$ for sufficiently large $n$. Hence in the one-dimensional description $C_0$ generates the full scalar field over $\mathbb F_p$, as every proper subfield has size at most $\sqrt n$. Thus $C_0$ acts irreducibly, so its commuting algebra is listed and contains $E$.

For every listed matrix $A$ form $\mathbb F_p[A]$, testing for a field by the minimal polynomial or by multiplication in the algebra of size at most $n$. Retain just the fields normalized by $J$. Finite fields are simple extensions, so this proves the lemma.

## 4. The probes in each scalar structure

For each listed field $E$ build an $E$-basis, write $m=\dim_E V$ and $t=|E|$. All operations here can use explicit lists of field elements, and the relevant field automorphisms are powers of Frobenius. We prove sufficiency in any description of $B^+$ from Section 1.

For $m\le6$ take all semilinear maps in this structure. There are at most $d\, t^{m^2}=d\,n^m$ of them. Otherwise include all transvections $I+u\phi$ with $u$ a vector and $\phi$ an $E$-linear functional with $\phi(u)=0$. This uses at most $n^2$ candidates. Also take representatives for $\Gamma L_m(t)/\mathrm{SL}_m(t)$ via diagonal determinants and powers of Frobenius.

In case 2 of the linear list, $M\le B$ since $B^+/B$ is abelian. Both possible groups $M$ for $m>6$ are generated by their transvections. For $\mathrm{SL}$ this is elementary elimination. For $\mathrm{Sp}$ one can send any nonzero vector to any other by symplectic transvections, using their difference as center when they pair nontrivially and an intermediate vector otherwise. Once $e$ is matched, match $f$ to $f'$ with both pairing to one against $e$. Their difference lies in $e^\perp$. If they are orthogonal, use $f+e$ as intermediate. Thus all the transvections in this step fix $e$. Continue in the perpendicular of the matched hyperbolic pair.

If no transvection has sufficed, then $M\le J$. For the special linear case the representatives already taken suffice. For the symplectic case set $D=J\cap\mathrm{GL}_m(t)$, obtained as kernel on the field. Then $D'=M$ since $D$ is contained in the similitude group with abelian multiplier quotient and contains the perfect symplectic group. Solve for the invariant alternating forms of $D'$ by linear equations. In this case they form a line spanned by a nonsingular form, since composing with the inverse form gives the scalar commutant. Whenever this test succeeds, take a symplectic basis and include representatives for all semilinear similitudes modulo the symplectic group. It suffices to scale one half of this basis by each nonzero scalar and compose with every coordinate Frobenius. Again the representative of any coset of $M$ in $B$ outside $J$ works. This concludes the theorem.

## 5. Unambiguous recovery

Guess the canonical permutation group table of $H$, check its generators in the hidden group, test two-homogeneity and require every probe outside $H$ to fail membership. The table can use the least element of each nonempty point transporter in each successive stabilizer, in the given order, with empty entries marked. These data generate $H$ by the stabilizer chain and are reproducible in polynomial time from generators by greedy coset restriction. Thus success forces equality and determines the entire guess.

If proposed maps between objects on these sets are also checkable in polynomial time and form a single coset on positive pairs, comparison with a two-homogeneous source is in UP. After recovery take only the least map in its source coset.

## 6. Comparison in both directions

Here is a stronger conclusion when the object is encoded in a larger representation with a distinguished finite domain. Suppose the action on the domain maps isomorphisms to bijections, respects composition and identities, and the realizability of a *specified* bijection can be checked in deterministic polynomial time. Kernels on auxiliary data may be arbitrarily large. On requiring two-homogeneity of both projected groups, **isomorphism and nonisomorphism with this requirement are both in UP**. They can be decided deterministically given the two full projected groups on this class.

After recovery it suffices to list possible conjugators of the two groups modulo source automorphisms. If the degrees or group orders differ, reject isomorphism directly. For almost simple groups, identify their socles abstractly using the simple group algorithms cited in [Simple layers](SimpleLayers.md). If they are isomorphic, apply that identification followed by outer representatives. Propagate as in Section 2, testing every resulting bijection. A mixed type pair is impossible in sufficiently large degree. Bounded degrees are immediate.

For two affine groups identify translation spaces as in Section 3. By a target translation it suffices to look for conjugators fixing the chosen origins. These are linear over $\mathbb F_p$ and must conjugate the two enlarged stabilizers $J^+$ to one another, since they commute with inversion. We explain how to list enough candidates. Keep only those inducing the required comparison, testing directly.

* If $|J^+|\le(n-1)d$, try an element generating an irreducible cyclic subgroup in the source and try all its possible images in the target group. When the source fits case 1 of Section 1 such an element exists by the cyclic scalar intersection argument in Section 3. For each image solve the intertwining equations linearly, listing solutions if the solution space has dimension at most $d$. This bound holds for an irreducible source element by evaluation at a nonzero vector.
* For every source field in Section 3 and each target field of the same size, try all field isomorphisms. Transporting a field by a genuine linear conjugator necessarily gives a field on the target list. A field isomorphism is specified by the image of a generating element, so all trials cost polynomial time. For $m\le6$ list all corresponding semilinear bijections.
* For $m>6$ use the true field of case 2 for the source and its transported field on the target. In special linear type it suffices for each field isomorphism to send the source basis to the target basis with a nonzero scaling of the first vector, trying all scalings. Every other bijection for that field isomorphism differs from one of these by a source special linear map, which belongs to $J$.
* Also try the alternating forms found by the derived group test of Section 4 on both sides. In symplectic type the forms are determined up to scalar, and a conjugator must transport the line of one to the other. Send a symplectic basis to a symplectic basis, allowing any common scaling of the first half. This covers all possible multipliers, and the remaining source changes belong to $J$.

Take the union of the applicable lists. In the last two steps try all the listed field pairs with the indicated dimension. This needs no preliminary recognition of a case in Hering's theorem. The list size and both tests are polynomial. Thus both claimed languages have an unambiguous verification.

For instance this applies to a polynomially given family of subsets of an $n$-set whose full permutation group is two-homogeneous, with the comparison preserving the family. For ordinary graphs on the distinguished domain alone, two-homogeneity forces a complete or empty graph. The useful applications involve additional structure, such as an incidence graph with distinct blocks and a distinguished point color. Arbitrary graphs and tensors need not admit any such domain with an efficient realizability test.
