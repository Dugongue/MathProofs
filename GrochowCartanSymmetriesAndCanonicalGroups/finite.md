# Finite full linear symmetry groups

## Problem and model

[Grochow, Question 6.4](https://arxiv.org/pdf/1112.2012#page=10), also [thesis Question 4.9.6](https://home.cs.colorado.edu/~jgrochow/grochow-thesis.pdf#page=151), asks for the complexity of conjugacy of finite groups of symmetries arising from symmetry-characterized functions. We give a polynomial-time result in the explicit group model and a separate signed result for certain generator presentations. The key point is that a rigid invariant line restricts the possible abstract automorphisms very sharply.

Work first over an algebraically closed field $k$ of characteristic zero. Let $V\ne0$ and let $f$ be a nonzero homogeneous form of degree $d>0$. Assume
$$
 G=\{g\in\mathrm{GL}(V): f(gv)=f(v)\}
 \text{ is finite},\qquad
 (\operatorname{Sym}^d V^*)^G=k f .
 \tag{1}
$$
This is the same-degree characterization convention. Comparing with invariant polynomials of **all** degrees would already allow powers of $f$. All linear stabilizers here are full groups, and invariants are polynomial identities. The proof works verbatim with an invariant line in a functorial linear representation where scalars act with nonzero weight and the stabilizer of its chosen vector is $G$.

**Theorem 1.** For a group as in (1) the natural representation is irreducible, its normalizer is $k^\times G$, and
$$
 |\operatorname{Out}(G)|\le k(G),\qquad
 |\operatorname{Aut}(G)|\le |G/Z(G)|\, k(G)\le |G|^2 ,
$$
where $k(G)$ is the number of conjugacy classes. Between two such groups, if conjugacy holds, one nonzero intertwiner for one admissible abstract isomorphism supplies the entire linear transporter.

**Theorem 2.** Given finite matrix groups by their lists of elements on this promise, conjugacy, a conjugator, and the full transporter reduce deterministically in polynomial time to computing the isomorphism coset of their abstract multiplication tables. Consequently the problems have polynomial-time algorithms using [Qiao and Zhang, Theorem 9.1](https://arxiv.org/pdf/2612.33273#page=97) as a stated input. This last conclusion inherits the status of that preprint. Only the abstract group coset theorem is imported. The proofs of Theorem 1 and the reduction are independent of it.

The inputs need not include the forms. Charge the lists and use exact field arithmetic and equality. The same polynomial bound holds in bit complexity for explicit rational entries or entries in a common explicitly presented number field using ordinary rational linear algebra. For generator inputs one gets a polynomial in the **group orders** and the input length in the arithmetic model by listing the groups. No polynomial bound in the lengths of arbitrary short generating lists is implicit.

## 1. Rigidity forces irreducibility

Every $a$ normalizing $G$ preserves the fixed line in (1). Thus $f(av)=c f(v)$ for some nonzero $c$. Choose $\lambda$ with $\lambda^d=c$. Then $\lambda^{-1}a\in G$, proving the normalizer formula. Scalar matrices in $G$ are exactly the $d$-th roots of unity acting by scalars.

If $V=U\oplus W$ with both summands nonzero and invariant, all matrices acting by $t$ on $U$ and by one on $W$ centralize $G$. Their projective images are all distinct for $t\in k^\times$, contradicting finiteness of the projective normalizer. Complete reducibility proves irreducibility. In fact even without complete reducibility the endomorphism algebra must consist of scalars. A nonscalar commuting matrix $D$ would give the infinitely many distinct projective units $I+tD$ outside the finite zero set of their determinant.

The argument so far works in all characteristics. For the remaining assertions of Theorems 1 and 2 it suffices that the characteristic be zero or prime to the order of each group. Write $\rho$ for the natural representation. The stabilizer of its isomorphism type under $\operatorname{Aut}(G)$ is exactly $\operatorname{Inn}(G)$. Indeed a realizing intertwiner normalizes the group, so it differs from a group element by a scalar. Conversely every inner automorphism acts trivially on that isomorphism type. Thus $\operatorname{Out}(G)$ acts freely on the orbit of this particular simple module. There are $k(G)$ simple types by the split semisimple decomposition of the group algebra and its class-sum center. This proves the bound.

For two groups $G,H$ and a single conjugator $X_0$ taking $G$ to $H$, the set of all conjugators is
$$
 X_0 k^\times G=k^\times H X_0.
$$
In particular there are exactly $|G/Z(G)|$ projective conjugators. The same argument takes the target form back to a scalar multiple of the source form when their degrees agree. Rescaling to exact form equality is a separate scalar-root operation.

## 2. Algorithms

Check the dimensions and construct the tables by matrix multiplication and lookup. A table isomorphism coset algorithm either rejects or supplies an abstract isomorphism $\sigma:G\to H$ and generators for $\operatorname{Aut}(G)$ as permutations of the elements. Traverse the generated group from the identity, recording new permutations and comparing complete arrays. By Theorem 1 there are at most $|G|^2$. For each $\phi$ in the resulting coset solve
$$
 X\rho(g)=\rho'(\phi(g))X
$$
by linear equations on the entries of $X$. One nonzero solution suffices. Its kernel and image are invariant and both representations are irreducible. If the groups have different orders there is no need to run this procedure. Arithmetic on the matrices of the input lists and ordinary linear systems has polynomial bit complexity under the above number-field convention. Even when the promise is geometric, a nonzero solution descends to the common coefficient field by linear algebra. The transporter over that field consists of ground-field scalar multiples of the same list.

Here is a more general reduction which does not need the normalizer formula. For two absolutely irreducible representations of table groups in nonmodular characteristic, fix $\sigma$ as before. Traverse the orbit of the target representation pulled back to $G$ under the supplied automorphism generators. Store one permutation per reached isomorphism type, testing equality by a nonzero intertwiner. At most $k(G)$ types are reached. This traversal detects the source type and the generator-edge differences give the stabilizer by Schreier's lemma. Thus even if the given finite groups are proper subgroups, absolute irreducibility suffices for the polynomial decision and search bound. Fullness in Theorem 1 gives the extra order bound and the particularly simple transporter.

## 3. Succinct groups and signed comparison

The following consequence uses the signed comparison theorem of *Abstract comparisons of permutation group sections and their solvable extensions*. Its use is separate from the table-group preprint.

**Theorem 3.** Suppose the abstract groups are given by permutation sections $U/K$ with a matrix for each generator of a faithful representation over an explicitly presented finite field, in a common field on the two sides. Assume the two geometric matrix commutants are scalar. Linear conjugacy has a promise $\mathrm{SPP}$ test in the lengths of the permutations, matrices and field descriptions. This includes full finite geometric symmetry groups as in (1), even in modular characteristic.

For a proposed abstract comparison, evaluate its generator images in the target matrices by permutation stabilizer-table words in the preimage group, killing the kernel letters. Solve the intertwiner equations on these generators. If an invertible solution exists the entire space is its product with the commutant and therefore one-dimensional. Check dimension one and invertibility of a basis vector. This test works even for indecomposable nonsemisimple modules, and it detects geometric conjugacy as well since the linear solution space commutes with field extension. The successful abstract comparisons form a coset or the empty set, by composition and inverse of intertwiners. The signed theorem therefore applies. For radical-free sections its stronger selector also supplies a comparison and hence a conjugator by signed bits.

The same decision argument applies whenever there is an arbitrary tested comparison coset procedure and one can evaluate the represented generator images. For instance, with uniquely encoded finite-field matrix groups one can use the small-prime radical case of *Arbitrary solvable radicals and intrinsic permutation quotients* when the quotient has polynomial faithful permutation degree and the radical primes are polynomially bounded. These latter hypotheses concern the abstract groups. They do not follow from small matrix dimension alone.

## 4. Generators alone, with the degree uncharged

There is a complementary impossibility result. Take $k$ algebraically closed of characteristic zero. Supply only generating matrices, charging dimensions and number of generators in the field model, with **no** degree, coefficient height, element order or group order parameter. There is no deterministic field-arithmetic algorithm with bounded running time even for three generators in dimension two. This holds on the promise that the two full symmetry groups come from forms of the **same** degree satisfying (1). It also holds with univariate factorization over $k$ with arbitrary root order.

For odd $m\ge7$ use $d=m$ or $d=m+2$. Take generators
$$
zI_2,\qquad \operatorname{diag}(u,u^{-1}),\qquad
 \begin{pmatrix}0&1\\1&0\end{pmatrix}
$$
where $z,u$ have exact orders $d,m$ respectively. Write $G(d,m)$ for this group. It fixes the degree-$d$ form
$$
 f_{d,m}=(xy)^{(d-m)/2}(x^m+y^m).
$$
The diagonal generator fixes only the two monomials whose exponent difference is $\pm m$, by oddness and the degree bound. The swap equates their coefficients, proving the invariant-line assertion.

To verify fullness, consider the projective zeros. They are the roots of $X^m=-1$, with zero and infinity added in the second case. Their projective stabilizer $H$ is finite because a projectivity is determined by three distinct images. It contains the dihedral group generated by the order-$m$ rotation and inversion. We give a short argument that there are no extra projectivities.

A nonidentity finite-order projectivity in characteristic zero has exactly two fixed points. Every point stabilizer is cyclic since in an affine chart at a fixed point the multiplier has trivial kernel on a finite subgroup of the affine group. Let $e_i$ denote the stabilizer orders at representatives of the finitely many orbits with nontrivial stabilizer on the entire projective line. Counting nonidentity fixed pairs gives
$$
        \sum_i(1-1/e_i)=2-2/|H|.
$$
There are at most three terms. One or fewer is impossible, and two would force both stabilizers to be the whole group, contradicting the noncommuting dihedral subgroup.
Hence there are three, with $\sum 1/e_i>1$. Since one is at least $m\ge7$, the other two must both equal two. The large stabilizer has index two and its orbit consists precisely of zero and infinity, both fixed by the rotation. Thus $H$ preserves that pair. Its elements are scalings and scaled inversions, and preserving the nonzero finite zeros requires the scalar to be an $m$-th root of unity. This gives exactly the indicated dihedral group. The displayed linear generators project onto it since $m$ is odd, and already include every stabilizing scalar. Their group is full and has order $2dm$.

Now use $z$ in common on the two sides and rotations $u,v$. In the yes family take $z,u,v$ independently primitive of order $d$, for odd $d\ge9$. The generated groups coincide. In the no family take $z,u$ independently primitive of order $d$ and $v$ primitive of order $d-2$. The orders of the groups differ. Both families are Zariski dense in $(k^\times)^3$. Indeed a nonzero polynomial of fixed degree cannot vanish on a product of three sets each larger than its individual degrees, by successive interpolation. Take $d$ arbitrarily large and use that the number of primitive roots tends to infinity with the order.

A bounded field computation accepts a constructible set, by unrolling the arithmetic and equality branches. With factoring queries of bounded degree, encode a possible ordered output by the coefficient identities for a full factorization with multiplicities, distinctness and its degree cases. Project the finitely many valid accepting paths by elimination over algebraically closed fields. Correctness for all valid replies still implies that the resulting constructible set contains the yes family and misses the no family. This is impossible because a dense constructible set in an irreducible torus contains a nonempty open. This proves the lower bound.

With a common degree supplied and the dense coefficient space charged, solving the linear equations for invariance under the generators recovers the form up to a nonzero scalar. Conjugacy is then equivalent to linear equivalence of the forms by (1) and extraction of a scalar root in the correctness argument. This observation and the lower bound concern different measures of input size. In particular the latter does not exclude a bit algorithm with explicit orders or cyclotomic descriptions.

## Scope

For (1) the representation is on the full linear variable space. The invariant line argument does not automatically apply to the abstract component group of a positive-dimensional stabilizer. Such a quotient need not even come with a preferred faithful linear action on that space. Nor does it apply merely from knowledge of a proper finite subgroup fixing a form. Deciding the geometric promise itself from arbitrary generators is not a step in these algorithms.
