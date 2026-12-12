# Detecting involutions and counting real forms

*Research draft. This applies [the finite-precision family](FinitePrecision.md) and the underlying K3 and group constructions. All assertions concern algebraic automorphisms and forms.*

## 1. A dichotomy inside one family

There is a sequence of smooth projective geometrically integral varieties $Y_i$ over $\mathbb Q$ for which the following conditions on $i$ are equivalent.

* The geometric automorphism group contains a nonidentity element of finite order.
* There is an involution of order two defined over $\mathbb Q$.
* The complex variety has more than one real form.
* It has exactly two real forms.
* There are infinitely many $\mathbb Q$-forms up to $\mathbb Q$-isomorphism.

The common set of indices is c.e.-complete. In the negative cases there is exactly one form over each characteristic-zero field, relative to its algebraic closure. In the positive cases the forms over such a field $k$ are classified by quadratic étale $k$-algebras, including the split one. In particular deciding whether the geometric automorphism group is torsion-free is co-c.e.-complete on the sequence.

All members lie in one smooth projective family over a rational projective line. They are simply connected, of Kodaira dimension zero and mutually diffeomorphic over the complex numbers. They admit smooth projective models over a common localization of $\mathbb Z$ at finitely many inverted primes, all isomorphic over every algebra of positive characteristic over this localization.

## 2. Separating factors even in products

Let $X_i$ be the models from [§3 of the finite-precision paper](FinitePrecision.md), taking the system in [the group paper](AlgebraFurther.md) with free endpoints, distinguished by the two added levels. In particular each vertex has one marked curve on which the two even deck generators act as free generators. Put
$$
 Y_i=X_0\times X_i .
$$
The arithmetic and topological assertions follow at once by products with the constant reference.

First, all geometric automorphisms of $X_i$ are rational and the group is torsion-free. By the recovery argument each automorphism is given on the product downstairs by a tuple of even deck words, one per triple of surfaces. The two curve marks and the two-form condition force this restriction. The first curve representation is faithful by freeness of the input generators, so this is an embedding into a finite product of free groups. All the words and lifts are defined over $\mathbb Q$. The same proof shows that every geometric isomorphism between two members is rational.

More precisely all these groups are identified with the very same group $H_0$. In the fixed model before the two endpoint levels, both endpoint matrices must be identity for an automorphism of $X_i$. Indeed the first fixes $1$ and the second fixes $u_i(1)$, with trivial stabilizers in $K$. Every solution with both endpoints trivial lifts. Thus $H_0$ is the kernel of the joint endpoint map of the unpinned system.

We claim that an abstract isomorphism of any two products of the same finite number of these models is a permutation of the blocks followed by isomorphisms of the matched factors. Working geometrically, descend birationally to the product of all the underlying K3 surfaces. Pullback permutes the individual two-form lines, since the only nonzero two-forms of square zero are the multiples of individual volume forms. Their kernels give rational dependence on single factors, and the inverse and minimality of K3 surfaces give a regular product isomorphism up to permutations. The maps from the modified products commute with this isomorphism by separatedness.

The level surfaces $T$ are distinguished among the factors by having trivial automorphism group. They are permuted and act by identity under the fixed identifications. The irreducible components of the locus downstairs with positive-dimensional blowdown fibre are exactly the first centers in individual blocks times all the other unmodified blocks. Indeed the exceptional sets in separate blocks contribute by union. Different levels in the same block are disjoint, and centers from different blocks project surjectively to each other's block, so none is contained in another.

Each such component singles out one $T$ by its constant projection. For every individual surface copy in that block there is a component prescribing a single marked curve on that copy and unrestricted values on all other nonlevel copies. Its image must be at the very same level of the destination $T$, where the same coordinate mark is prescribed. In particular the permutation of the $T$ factors carries **all** their respective surface copies along with them. The product map is now blockwise. Its birational lifts are blockwise regular as well. Fix general geometric points in all other source blocks, restrict the given isomorphism to that slice and project to the appropriate target block. This extends the blockwise rational map to a morphism, and the inverse supplies its inverse. The resulting product agrees on the dense open, proving the claim.

It follows that, with isomorphic factors identified by a rational isomorphism when one exists,
$$
 \operatorname{Aut}(Y_{i,\overline{\mathbb Q}})\simeq
 \begin{cases}
 H_0\times H_0 & X_i\not\simeq X_0,\\
 (H_0\times H_0)\rtimes S_2 & X_i\simeq X_0.
 \end{cases}
$$
The action in the second line exchanges factors. This description holds over every algebraically closed extension and every element is rational.

## 3. Descent and forms

In the first case the group is torsion-free. In the second any finite subgroup injects into $S_2$ by torsion-freeness of the kernel. Writing $s$ for the swap, an element $(a,b)s$ squares to $(ab,ba)$. Thus every nontrivial finite subgroup has order two and is conjugate to $\langle s\rangle$ by an element of $H_0^2$, since $(a,a^{-1})s=(a,1)s(a,1)^{-1}$. The swap is rational after our rational choice of identification.

For completeness the descent calculation is as follows. A $k$-form becomes isomorphic to the given model over a finite Galois extension by finite presentation of the isomorphism. Comparing this identification with its Galois conjugates gives a homomorphism into the geometric automorphism group, because every element of the latter is defined over $k$. Another identification conjugates the homomorphism. Two forms giving conjugate homomorphisms over a common extension are isomorphic over $k$, since after adjusting the identification the comparison is Galois invariant and descends. This is the usual description by nonabelian first cohomology, also used in the [study of real forms](https://comptes-rendus.academie-sciences.fr/mathematique/articles/10.5802/crmath.441/).

The calculation of finite subgroups now gives only the trivial homomorphism in the first case. In the second case it gives exactly the continuous characters into $S_2$, with distinct characters still distinct by projection onto $S_2$. Every such character occurs. For its quadratic étale algebra $L/k$ take the Weil restriction to $k$ of the base change of $X_0$ to $L$. Over a splitting field this is the product of two copies of $X_0$ with Galois action permuting the factors according to the character. This construction is projective, for instance by descent of the external product of identical very ample line bundles with the permutation linearization.

There are two quadratic étale algebras over the real numbers and infinitely many over the rationals. The dichotomy and complexity statements follow from the complete class of $X_0$. As a further consequence, even deciding whether the geometric automorphism group is abstractly isomorphic to the fixed group $\operatorname{Aut}(X_0^2)$ is c.e.-complete on this sequence. The two possible groups differ already by torsion.
