# Smooth projective varieties indistinguishable at every finite precision

*Research draft for independent verification. This uses the [universal quotient construction](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/Ordinary.md) and the [group argument in this collection](AlgebraFurther.md). No conjectural arithmetic input is used.*

## 1. The problem with comparing reductions

**Proposed theorem.** For one integer $D>0$ put $R=\mathbb Z[1/D]$. There is a smooth projective family over $\mathbb P^1_R$ and a computable sequence of sections of that line giving smooth projective $R$-schemes $X_i$ with the following properties.

* The complex fibres are simply connected, geometrically integral, mutually diffeomorphic and birational to one fixed product of K3 surfaces. They have Kodaira dimension zero.
* Over **every nonzero $R$-algebra of positive characteristic**, all the $X_i$ are isomorphic. This includes $\mathbb Z/m$ for every $m>1$ prime to $D$, without any squarefreeness restriction.
* Isomorphism over $R$ and isomorphism over **any** nonzero commutative $R$-algebra of characteristic zero give the same equivalence relation on the indices. This relation is universal for computably enumerable equivalence relations under computable reduction. Comparison with $X_0$ is c.e.-complete.
* For any prescribed computable sequence of positive integers $b_i$ prime to $D$, the sections can even be chosen congruent to the reference section modulo $b_i$ individually.

In particular for **each fixed** prime $\ell\nmid D$, every pair has isomorphisms at every level $\mathbb Z/\ell^j$ but the existence of a compatible sequence is undecidable. In a negative case the special-fibre graphs must escape every finite list of Hilbert polynomials as precision increases.

This assertion concerns reductions. In a negative case there is no isomorphism even over $\overline{\mathbb Q}_\ell$, so there is no failure of a local-to-global principle over fields here.

## 2. Two uses of the finite presentation

Let $K=\langle d,d'\rangle$ with $d(t)=t+4$ and $d'(t)=t/(1-4t)$, a free matrix group inside $\mathrm{PSL}_2(\mathbb Z)$. We need the following from [the group paper](AlgebraFurther.md) and the [two-vertex construction](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/RefGroups.md).

1. There is an epimorphism $\rho\colon K\to Q$ to a finitely presented group. Write $N=\ker\rho$. A fixed finite system of paired curve actions, **with both endpoints free**, has joint endpoint image
$$
 J=\{(a,b)\in K^2\mid \rho(a)=\rho(b)\}.
$$
2. There is a computable sequence $u_i\in K$, with $u_0=1$, whose images in $Q$ have universal equality and c.e.-complete identity class. Moreover each $\rho(u_i)$ dies in every finite quotient of $Q$.

For clarity on the second assertion, embed a group with universal equality in a finitely presented group without nontrivial finite quotients as in the group paper. In the paired presentation of [§4 of the main construction](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/Ordinary.md), use the latter group's presentation for the two-factor subgroup being centralized. The subgroup of pairs equal in that group is dense in the product of the two free groups for the finite quotient topology. Indeed in any finite quotient of the first free group the image of the relator kernel is the entire image, since quotienting by that image gives a finite quotient of the presented group. The diagonal supplies the other factor. Thus the stable letter $\tau$ centralizes the whole product in every finite image. For $h_i$ enumerating the original words with the empty word first, use representatives for
$$
 h_i(a)\tau h_i(a)^{-1}\tau^{-1}
$$
after the embedding into $Q$. Equality is preserved and reflected by the HNN normal form and the embedding. The common right multiplier makes the reference the identity. Only this sequence needs to lie in the finite residual of $Q$.

**Congruence consequence.** For any homomorphism $\pi$ from $K$ to a finite group,
$$
 \pi(u_i)\in\pi(N).
$$
Indeed $\pi(K)/\pi(N)$ is a finite quotient of $Q$. In particular take the projective matrix image modulo $m$. For each $m>1$ there is $n\in N$ with $n(1)=u_i(1)$ modulo $m$. Points use homogeneous coordinates throughout.

**Uniformity consequence.** The group $J$ is finitely generated. Take two generators of the diagonal and pairs $(1,r)$ for a finite normal generating list of $N$. Such a list exists by finite presentation of $Q$ on the two indicated images. Conjugation by the diagonal supplies the normal closure. Choose lifts of just these generators through the geometric system. Words in them already realize every endpoint pair. This suffices for a single common ring of definition even without finite generation of the full solution group.

## 3. A single integral family

Use the fixed unpinned system over $\mathbb Q$ on the product of triples of K3 surfaces with the auxiliary K3 surface $T$ for the levels, as in [the simply connected construction, §2](https://github.com/Dugongue/MathProofs/blob/659e5895540e3c3554dcaa75651b3bc9cb47f9f4/ManinGanzOrdinaryIsomorphism/SimplyConnected.md). Write $W$ for the resulting smooth projective variety. At two fresh rational levels of $T$ use the two endpoint curves. At each prescribe one point of the curve in one copy of its surface, leaving the other factors free. Denote the resulting two disjoint centers by $A(s)$ and $B(t)$ with $s,t\in\mathbb P^1$. Every lifted solution with endpoints $(a,b)$ matches
$$
 A(s)\longmapsto A(a(s)),\qquad B(t)\longmapsto B(b(t)).
$$
Let $X(t)$ be the blowup at $A(1)$ and $B(t)$. Blowing up relatively defines a smooth projective family over the line.

The recovery of centers in the simply connected construction applies with both new levels. Briefly, birational maps of the product permute the lines of individual two-forms, distinguished by square zero. Kernels of these forms separate the factors and minimality makes the factor maps regular. The distinguished $T$ is fixed pointwise. Recovering the exceptional loci at their levels forces the marks, diagonal actions, two-form conditions and graph constraints. The two extra centers must match separately. Thus an isomorphism from $X(s)$ to $X(t)$ requires $a(1)=1$ and $b(s)=t$ for some $(a,b)\in J$, and conversely such a solution lifts.

The stabilizer of $1$ in $K$ is trivial by [the free matrix action, §5](https://github.com/Dugongue/MathProofs/blob/5beae12eb59103a5403d653d1a71af0588a0e282/ManinGanzPointOrbits/RefGroups.md). Consequently
$$
 X(u_i(1))\simeq X(u_j(1))
 \quad\Longleftrightarrow\quad u_j u_i^{-1}\in N
$$
over every characteristic-zero field. The topology and Kodaira dimension follow from smooth blowups of products of K3 surfaces, birational invariance of plurigenera and proper smooth local triviality.

Spread out the **finite** data over $R$ by inverting a single integer. This includes $W$, both center families and the automorphisms lifting the chosen finite generating list of $J$, together with their inverses and their actions on the two families. Smooth projectivity, disjointness of the centers at separate levels, and smoothness of the center families hold after shrinking. The equivariance equalities hold over the whole base after shrinking, since they are identities of finitely presented data over $\mathbb Q$. All words in the chosen lifts now act over the same $R$. In particular we need no simultaneous choice of integral models for infinitely many unrelated witnesses.

The matrix points $u_i(1)$ extend integrally using primitive columns. Every positive characteristic-zero comparison above has an integral witness, by lifting $(1,u_j u_i^{-1})$ as a word. Conversely an integral isomorphism restricts to the generic fibre. At modulus $m$ prime to $D$, lift $(1,n)$ from the congruence consequence of §2. It matches the reference centers with the required centers after reduction. Relative blowups here commute with arbitrary base change on the parameter base, as one sees in smooth local coordinates for the smooth embedded centers. Hence $X(1)$ and $X(u_i(1))$ are isomorphic modulo $m$. Base change from $\mathbb Z/m$ gives the assertion for every $R$-algebra of characteristic $m>1$.

For the last assertion of §1, choose $n_i\in N$ with the same projective matrix as $u_i$ modulo $b_i$ and replace $u_i$ by $n_i^{-1}u_i$. This is effective by enumerating products of conjugates of the relators, using the identity for modulus one and for the reference. All images in $Q$ are unchanged. In particular one can take $b_i$ eventually divisible by each fixed power of every prime outside $D$.

## 4. Which isomorphisms survive?

Fix a prime $\ell\nmid D$ and two members of the sequence. Let $I_j$ be their set of isomorphisms over $\mathbb Z/\ell^j$. Each $I_j$ is nonempty. Choose projective embeddings over $R$ and measure Hilbert polynomials of special-fibre graphs in the product embedding. For this pair the following are equivalent.

1. The generic fibres are geometrically isomorphic.
2. The inverse limit of the $I_j$ is nonempty.
3. Some single isomorphism modulo $\ell$ lifts to arbitrarily high precision, with no compatibility required of those lifts.
4. Some finite list of Hilbert polynomials contains the graph polynomial of an element of $I_j$ for arbitrarily large $j$.

The implication from 1 to 2 uses the integral witnesses of §3. Conversely [Grothendieck existence for morphisms, Stacks Project, Lemma 30.28.3](https://stacks.math.columbia.edu/tag/0898) over the complete noetherian ring $\mathbb Z_\ell$ algebraizes a compatible system, and its inverses, uniquely. This gives 1 by the characteristic-zero criterion. The implications from 2 to 3 and from 3 to 4 are immediate.

For 4 to 2, restrict at every level to the indicated finite list. At each level this gives a finite set. Indeed each graph is flat over the finite base ring, so is a point of one of finitely many relative Hilbert schemes of fixed polynomial for the projective product. Each such scheme is of finite type and has only finitely many points over the finite local ring. The reduction maps preserve the special-fibre polynomial. The resulting finitely branching tree has vertices at arbitrarily high levels and hence an infinite branch. This is precisely a compatible system.

Thus for a negative pair the special-fibre isomorphisms that lift to level $j$ form a decreasing family of nonempty subsets with empty intersection. Each such subset is infinite, since a finite one would force a common element. Even though two fixed smooth projective models are being compared, **no finite list of graph polynomials witnesses the comparisons to unbounded precision**.

## 5. A fixed special fibre and an undecidable lifting problem

One may arrange $b_i$ divisible by a chosen good prime $\ell$ for every $i$. All special fibres are then canonically identified with a single smooth projective variety $Z/\mathbb F_\ell$ by the family. For each $i$ let $S_j(i)\subseteq\operatorname{Aut}(Z)$ consist of the automorphisms that lift to an isomorphism from the reference to member $i$ modulo $\ell^j$. Every set is nonempty. The indices for which
$$
 \bigcap_{j\ge1} S_j(i)\ne\varnothing
$$
form a c.e.-complete set. Taking the input variety arbitrarily close to the reference at the start does not remove the obstruction. Taking $b_i=\ell^{i+1}$ makes even the identity lift through level $i+1$.

In this example any lift of a given special-fibre isomorphism is unique after excluding finitely many more primes. Indeed the complex reference has no vector fields, by extension from the unmodified open to the product of K3 surfaces across codimension at least two. Upper semicontinuity gives the assertion on vector fields of the special reference after shrinking. Two lifts from level $j$ to $j+1$ of the same isomorphism differ by a derivation with values in the square-zero ideal, hence by a vector field on $Z$. The obstruction lies in the choice of special-fibre automorphism even when there is no ambiguity at any individual lifting step.

## 6. An exact test over arbitrary rings

In fact for every nonzero commutative $R$-algebra $A$ with identity there is the formula
$$
 X_{i,A}\simeq_A X_{j,A}
 \quad\Longleftrightarrow\quad
 \operatorname{char} A>0\quad\text{or}\quad u_j u_i^{-1}\in N .
$$
The only remaining case is a ring of characteristic zero. Its localization at all nonzero integers is nonzero because none of these integers kills the identity. Passing to a residue field of the localization gives a characteristic-zero field. Thus any isomorphism over $A$ forces the same group criterion, which supplies a witness already over $R$.

For a fixed negative pair the class of $R$-algebras over which it becomes isomorphic is therefore not closed under ultraproducts. For example, take a nonprincipal ultraproduct of the rings $\mathbb Z/\ell^j$ at one good prime. Every nonzero integer stays nonzero eventually, so the ultraproduct has characteristic zero. This also works with distinct good prime fields. In particular no first-order sentence in the language of rings with the given base constants tests isomorphism of these two fixed base changes on all such fields, by Łoś's theorem. The schemes in this assertion are the base changes of the fixed models. No ultraproduct of morphisms of unbounded complexity is assumed to be an algebraic morphism.
