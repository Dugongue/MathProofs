# Counting companions in a single piecewise isomorphism class

A companion of a smooth projective variety over $\mathbb Q$ is a smooth projective variety isomorphic to it over every completion, including the real place. Write $c(Y)$ for the number of rational isomorphism classes of companions, counting the class of $Y$. See [Mazur, §5](https://arxiv.org/abs/math/9307231) for the local to global problem.

## 1. Results

**Theorem A.** For every integer $h\ge 2$ there is a fixed smooth projective family $Y_t$ on $\mathbb P^1_{\mathbb Q}$ with
$$
 c(Y_t)\in\{1,h\}
$$
on rational parameters. The set where the answer is $h$ is computably enumerable complete under many-one reductions. All rational fibres are piecewise isomorphic over $\mathbb Q$, meaning they admit finite partitions into matching isomorphic locally closed pieces. They share a dense open up to rational isomorphism. They are geometrically integral, of Kodaira dimension zero, and simply connected and mutually diffeomorphic over $\mathbb C$.

Moreover the $h$ companions in the second case have **pairwise distinct classes even in**
$$
 R=\left(K_0(\mathrm{Var}_{\mathbb Q})[\mathbb L^{-1}]\otimes_{\mathbb Z}\mathbb Q\right)_{\mathrm{red}},
 \qquad \mathbb L=[\mathbb A^1].
$$
Thus the number of distinct classes in $R$ represented by companions cannot be computed even when the input class and the family are fixed.

**Theorem B.** For each fixed $m\ge1$, one smooth projective family over $(\mathbb P^1)^{m+1}$ realizes **every** function $f: \mathbb N\to\{1,\ldots,m+1\}$ with computably enumerable upper level sets $\{n:f(n)\ge j\}$ as the exact companion count along a computable sequence of rational parameters. It has the same geometric and ring separation properties as in A.

**Theorem C.** A single smooth projective family $P(s,t)$ has the following behavior on rational pairs. The two fibres $P(s,t),P(t,s)$ are always companions and piecewise isomorphic over $\mathbb Q$. The relation on $s,t$ that these two fibres are isomorphic over $\mathbb Q$ is universal among computably enumerable equivalence relations under computable reductions. When they coincide up to isomorphism the companion count is three. Otherwise it is four. In both cases there are exactly three classes in $R$ among the companions.

The distinction between A and C is that the first problem supplies only one variety and asks about all of its companions. The second supplies a pair with the local comparisons guaranteed in advance.

## 2. Geometric input and all forms of a product

Use the family $X_t$ in [Symmetries, §§2–3](Symmetries.md), with the proofs of its construction included here. For rational parameters write $s\sim t$ if $X_s$ and $X_t$ are geometrically isomorphic. This is a universal computably enumerable equivalence relation and the class of $1$ is computably enumerable complete. Every such isomorphism is rational, the geometric automorphism groups are torsion-free, and an isomorphism of products matches entire factors. These statements hold after extension to algebraically closed fields of characteristic zero.

There is also a piecewise isomorphism between **any** $X_s$ and $X_t$. They are blowups of a fixed $W$ at centres $C_s,C_t$ on a fresh level. For $s\ne t$ the centres are disjoint copies of the same product of surfaces, obtained by fixing two surface coordinates. Over the complement of their union use the identity. Match the unchanged centres with each other and the exceptional divisors with each other. Each normal bundle is constant on its centre, since the earlier modifications miss that level. For a common dense open for all parameters remove the entire level. In particular the Galois modules $H^2_{\mathrm{et}}(X_{\overline{\mathbb Q}},\mathbb F_2)$ of these fibres are isomorphic by the blowup formula and have a trivial direct summand from the exceptional divisor.

For a finite continuous Galois set $D$ over $k$, write $X^D$ for the restriction of scalars from its finite étale algebra of the base change of $X$. This is the product with factors indexed by $D$ and descent permuting them. It works in families, by finite étale descent of the split product with the exterior tensor product of a relatively ample bundle. It commutes with base change and takes disjoint unions to products.

**Product lemma.** Group a finite list of rational parameters by $\sim$, with representatives $u_i$ and multiplicities $d_i$. Over any characteristic-zero field $k$, forms of their product correspond bijectively to tuples of Galois sets $D_i$ of cardinalities $d_i$, up to independent isomorphisms. The form is $\prod_i X_{u_i}^{D_i}$.

Indeed the geometric automorphism group is the product of the wreath products $G_i^{d_i}\rtimes S_{d_i}$ with $G_i=\operatorname{Aut}(X_{u_i,\bar k})$. All actions of the absolute Galois group on these automorphism groups are trivial. An isomorphism to the split model is defined over a finite Galois extension, so descent gives a finite-image homomorphism up to conjugation. On any orbit of the permutation action choose one position. Its stabilizer in the finite image acts there through a finite subgroup of $G_i$, hence trivially. Transport an identification of that copy to each other position along the group action. Independence of the transport follows from triviality at the stabilizer. In the new identifications the action is purely by permutation. Conversely every permutation action descends as above, and conjugacy projects to isomorphism of the sets. This proves the lemma.

An isomorphism over even one completion implies geometric isomorphism over $\overline{\mathbb Q}$. Spread the map, inverse and inverse identities to a finitely generated nonzero $\mathbb Q$-algebra and specialize at a closed point. Thus the lemma accounts for **all** companions. Local comparison is precisely comparison of the restricted sets separately in each geometric class.

## 3. An exact local calculation

Let $L=\mathbb Q(\sqrt{13},\sqrt{17})$, with group $V=C_2^2$. Every decomposition group is cyclic. At odd primes away from $13,17$ this follows from unramifiedness. At $13$ and $17$ the other radicand is a square, by $17\equiv4\bmod 13$ and $13\equiv8^2\bmod 17$. At $2$ use $17\equiv1\bmod 8$, and at infinity both square roots are real.

Write $1$ for a fixed point, $B$ for the regular set, and $D$ for the disjoint union of the three coset actions $V/H$ with $|H|=2$. The relation
$$
                         S=B+2\cdot1,\qquad T=D
$$
gives nonisomorphic sets with identical restrictions to every cyclic subgroup. Each nonidentity element fixes two points on each side. This is the classical degree-six example in [Lin, Shinder and Zimmermann, §2](https://arxiv.org/abs/2012.04806).

For $a,b\ge0$ the **complete** list of absolute Galois sets locally isomorphic to $a\cdot1+bB$ is
$$
          (a-2j)\cdot1+(b-j)B+jD,\qquad
          0\le j\le\min(b,\lfloor a/2\rfloor).
          \tag{1}
$$
In fact pass to a common finite Galois quotient containing $V$ as a quotient. By Chebotarev every element occurs up to conjugacy as an unramified Frobenius. Local isomorphism forces equality of fixed-point counts, so the kernel of projection onto $V$ fixes everything. In a $V$-set with $a'$ singleton orbits, $b'$ regular orbits and $j_H$ orbits of type $V/H$, the element generating $H$ fixes $a'+2j_H$ points. Thus all $j_H$ equal some $j$, $a'=a-2j$, and counting the elements gives $b'=b-j$. Conversely the cyclic restriction test proves local isomorphism, and orbit multiplicities separate the entries.

This threshold is sharp for the number of copies of one geometric factor. By [Lin, Shinder and Zimmermann, Proposition 2.5](https://arxiv.org/abs/2012.04806), finite Galois sets of cardinality at most five with equal permutation character are isomorphic. Consequently **every** form of **any** product here with all multiplicities at most five has just one companion. Six copies suffice for failure.

## 4. Families and counts

Set $m=h-1$. Take
$$
                  Y_t=X_1^{\,mB+1}\times X_t^{\,(2m-1)\cdot1}.
$$
If $t\not\sim 1$ the two sets cannot mix, and (1) gives a unique class for each. If $t\sim1$ the combined set is $mB+2m\cdot1$ with exactly $m+1$ choices. This proves the counts and completeness in A. The geometric assertions follow from those for $X_t$, since the products split over $\mathbb C$ and only ordinary factors vary over $\mathbb Q$.

For B take
$$
             X_{u_0}^{\,mB}\times \prod_{i=1}^m X_{u_i}^{\,2\cdot1}.
$$
Its count is exactly $1+\#\{i\ge1:u_i\sim u_0\}$, since all other classes have only trivial actions. For input $n$ use symbols $(n,0),\ldots,(n,m)$, joining $(n,i)$ to $(n,0)$ when $f(n)\ge i+1$. Take the equivalence relation they generate on all symbols. Its pairs can be enumerated by finite paths. Universality gives a computable assignment of rational parameters preserving and reflecting this relation. The asserted equality follows. In particular the family has the uniform upper bound $m+1$, and its own counts have enumerable upper level sets by the same formula.

For C put
$$
                         P(s,t)=X_s^S\times X_t^T.
$$
Interchanging $s,t$ always gives a local isomorphism, by the restrictions of $S,T$. If $s\not\sim t$, the two labels must remain separate, hence the swap cannot give an isomorphism over $\mathbb Q$. The choices are independently $S$ or $T$, giving four companions. If $s\sim t$ one may interchange the blocks and the total set $S+T$ is locally equivalent to $2S$, giving three companions by (1).

For these fibres piecewise isomorphism persists under the operation $X\mapsto X^A$ for a fixed finite Galois set $A$. To see this, take a finite stratification for the piecewise isomorphism with locally closed pieces on both sides. In this application the pieces on each side are the common open and two disjoint closed pieces. Over a splitting field first stratify tuples by the number of entries in the closed union, a locally closed condition. On each such stratum, the assignments of pieces to coordinates give disjoint open and closed parts. The product isomorphisms commute with the descent permutations and descend stratum by stratum. This proves the needed assertion for C.

## 5. Why reduction and inversion of the affine line do not erase the count

For smooth projective $Z$ consider
$$
 \Phi(Z)=\sum_i [H^i_{\mathrm{et}}(Z_{\overline{\mathbb Q}},\mathbb F_2)]z^i
$$
in the polynomial ring over the split Grothendieck ring of finite-dimensional continuous $\mathbb F_2$-representations of the absolute Galois group. Only direct sum relations are imposed. This gives a ring map on $K_0(\mathrm{Var}_{\mathbb Q})$ by [Bittner's presentation](https://arxiv.org/abs/math/0111062). Indeed the projective bundle and smooth blowup decompositions hold equivariantly by the hyperplane class and Gysin maps. For a centre of codimension $d$ the extra summands for the blowup are the cohomology of the centre shifted by $2i$ for $1\le i<d$, exactly the exceptional divisor minus the centre. Tate twists over $\mathbb F_2$ are trivial. Künneth gives multiplicativity and $\Phi(\mathbb L)=z^2$.

Write $M=H^2_{\mathrm{et}}(X_{1,\overline{\mathbb Q}},\mathbb F_2)$. Every $X_t$ has this same module as shown in §2. First cohomology vanishes by simple connectivity and comparison. Thus the degree-two coefficient for a form with sets $A_i$ is
$$
                         [M]\sum_i[\mathbb F_2[A_i]].
$$
Take two companions with different **total** numbers of $V$-fixed points among their sets. The difference of their polynomials has zero constant and linear terms. In its degree-two coefficient, each fixed point contributes $[M]$, and every other term is a module induced from the preimage of a proper subgroup of $V$, by the tensor identity for permutation modules.

Here is an additive test that works even on powers of that coefficient. Pass to a common finite quotient mapping onto $V$ and restrict to a Sylow two-subgroup $U$, which still surjects onto $V$. On a module $E$ take the dimension over $\mathbb F_2$ of
$$
              E^U\Big/\sum_{J<U}\operatorname{Tr}_{J}^{U}(E^J),
$$
where transfer sums over left coset representatives. This is additive for direct sums, is one on the trivial module, and vanishes on modules induced from proper subgroups of $U$. Indeed every invariant in such an induced module is the transfer of its identity-coset component. Every nonfixed permutation orbit remains a union of nonfixed orbits upon restriction to $U$, and tensoring with any module preserves induction from a proper subgroup.

If the fixed-point difference is $e\ne0$, the test on $M^{\otimes n}$ is positive because $M$ has a trivial direct summand. The test on the $n$-th power of the coefficient is $e^n$ times this positive number and is nonzero. This works for every $n\ge1$. Any proposed additive relation, including after clearing rational denominators, would involve only finitely many modules and hence be visible in one such common quotient. It follows that no power of the polynomial difference vanishes even after rationalization and inversion of $z$. Its coefficient at $z^{2n}$ already witnesses this for the $n$-th power.

In A and B only one geometric class contributes choices. The lists (1) have pairwise different fixed-point totals. In C the totals are $4,2,0$, and both choices with total two are piecewise isomorphic by §4. This proves all the assertions about $R$. $\square$
