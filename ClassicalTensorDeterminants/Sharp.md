# The sharp exterior threshold for large classical projections

Let $k=\mathbf F_q$, $q>2$, of characteristic $p$. Write $T\in X\otimes Y\otimes Z$ for a nonzero tensor with independent changes of basis and put $n=\dim X$. Use the supports in the other two modes, of dimensions $y,z$. Suppose the projected stabilizer on $X$ contains one of the following groups in its natural representation. A defining form need not be given.

| Contained group | Threshold $\tau$ |
|---|---|
| $\mathrm{SL}(X)$, or $\mathrm{SU}(X)$ for a quadratic field involution | $\binom n2$ |
| $\mathrm{SO}(X)$ of a nonsingular quadratic form in odd characteristic | $\binom n2$ |
| $\mathrm{Sp}(X)$, or the commutator group of $\mathrm O(X)$ with perfect polar form in characteristic two | $\binom n2-1$ |

**Theorem.** For all sufficiently large $n$, if $\max(y,z)<\tau$, then on its supports the tensor has the following form in suitable bases.
$$
 Y=U\oplus(X^*\otimes W^*),\qquad
 Z=W\oplus(X^*\otimes U^*),
$$
$$
 T=\sum_{i,j} e_i\otimes u_j\otimes(e_i^*\otimes u_j^*)
   +\sum_{i,l} e_i\otimes(e_i^*\otimes w_l^*)\otimes w_l .
 \tag{1}
$$
At $\max(y,z)=\tau$ each row admits exceptions. In particular the range of the normal form is sharp for each family. This gives the full joint determinant criterion in this range by *A quadratic range for three simultaneous determinants*.

The proof keeps arbitrary, possibly nonsemisimple, actions on the other two spaces. Its main steps are a small-quotient test for a natural module tensored with a simple module, two opposite filtrations of the bilinear map, and removal of an extension by testing its class on a torus.

## 1. The group acting on the two auxiliary spaces

Replace $Y,Z$ by their supports, which preserves the projected stabilizer. Extend scalars for the structural argument to an algebraic closure $\mathbb K$ of $k$. All groups acting below are finite.

Use $H$ equal to the natural special linear, special unitary or symplectic group in the corresponding types, and to the natural image of the simply connected finite group of spin type in orthogonal type. The latter image is the derived orthogonal group in these ranks and is contained in the promised projection. Write $C$ for the universal central cover of the nonabelian simple group $H/Z(H)$. It maps onto $H$.

Take the fiber product of $C$ with the preimage of $H$ in the original tensor stabilizer, over $H$, and within this product take an inclusion-minimal subgroup $G$ mapping onto $C$. Its kernel $N$ is a $p$-group. Here are details of the argument, adapting *Exact largest dimension for finite-field determinant attachments*, Section 1.

The group $G$ is perfect and $N$ lies in its Frattini subgroup by minimality. Every Sylow subgroup of $N$ is normal in $G$ by the Frattini argument, since its normalizer maps onto $C$. For a prime $l\ne p$ consider such a Sylow subgroup and its image $R$ on any one of $X,Y,Z$. On an $m$-space the rank of $R/\Phi(R)$ is at most $2m$. Indeed $R$ is monomial over $\mathbb K$ by the monomial representation theorem for finite prime-power groups. Its diagonal kernel needs at most $m$ generators and its permutation image has order at most $l^m$ by the valuation of $m!$.

Conjugation on this Frattini quotient factors through $C$. A nontrivial such action is impossible for large $n$. To see this, $H$ contains a copy of $\mathrm{SL}_r(k)$ with $r\ge(n-2)/2$, using the two paired hyperbolic halves and the conjugate dual action in unitary type, or using $r=n$ in linear type. Its preimage in $C$ contains a section by central closure of $\mathrm{SL}_r(k)$ in large rank [Steinberg, Theorem 1.1](https://www-users.cse.umn.edu/~reiner/REU/REU2019notes/steinberg-covering-groups.pdf). Triviality on this section implies triviality on $C$ by simplicity modulo the center and perfectness. Any nontrivial representation of the section in characteristic $l$ has dimension at least $q^{r-1}-1$. The elementary abelian row subgroup acts nontrivially by normal generation. Over an algebraic closure its nontrivial characters form one orbit under the lower $\mathrm{SL}_{r-1}(k)$ by trace duality, proving the bound. This exceeds $2m$.

The kernel on the Frattini quotient in $\operatorname{Aut}(R)$ is an $l$-group, so the perfect $G$ centralizes $R$. This holds on every space, and on the abstract $C$ coordinate the kernel acts trivially. Thus the prime-to-$p$ part of $N$ is central in $G$. Factoring out the Sylow $p$-subgroup of $N$ gives a perfect central extension of $C$, which is trivial by the universal central extension property. This proves the claim about $N$.

Hence any simple $\mathbb K G$-module factors through $C$, since the $N$-fixed space is nonzero and invariant. This is also true on any quotient of a tensor product of such simple modules. We use this observation only on subquotients, without requiring a splitting of $G$ or of its two original modules.

## 2. Which simple modules fit?

Use [Lübeck, *Small degree representations of finite Chevalley groups in defining characteristic*, Sections 1–2 and Theorem 5.1, Table 2](https://doi.org/10.1112/S1461157000000838). We spell out the consequences to avoid ambiguity about twisted groups and small differences of dimensions.

On simples of $C$, the central $p$-part is trivial. Thus one uses the finite simply connected group of Lie type as in Lübeck's introduction. Theorems 2.2 and 2.3 describe its simples by tensor products of Frobenius twists of restricted simple modules. In unitary type the defining group parameter is $\sqrt q$, and in the other types it is $q$. Two nontrivial tensor factors already cost at least $n^2$ dimensions by the table. In the notation here the smallest degrees beyond the natural module and its dual, before twisting, are as follows.
$$
\begin{array}{c|c}
\text{type}&\text{degree}\\ \hline
 A & \binom n2\\
 B,\ D\ (p\ne2)& \binom n2\\
 C & \binom n2-1-\mathbf 1_{p\mid n/2}\\
 D\ (p=2)& \binom n2-1-\mathbf 1_{2\mid n/2}
\end{array}
$$
Consequently every simple of dimension $<\tau$ is trivial, a Frobenius twist of $X$ or $X^*$, or, in the last two rows with $p\mid n/2$, a twist of one extra module $P$ of dimension $\tau-1$. These actions all factor through $H$. In particular any $G$-module of dimension less than $n$ is trivial. Indeed it has trivial composition factors, and a perfect subgroup of a unitriangular group is trivial.

Here is the model for $P$. Let $B$ denote the nondegenerate alternating form, the polar form in even orthogonal type. Let $J\in\Lambda^2 X$ be the inverse bivector, normalized up to sign as $\sum_i e_i\wedge f_i$ in symplectic bases. Then
$$
 P=\ker(\Lambda^2 X\xrightarrow{B}\mathbb K)/\mathbb K J .
$$
Indeed $B(J)=0$ in the case considered. The kernel is the orthogonal of $J$ for the perfect induced pairing on the exterior square, so this quotient is self-dual. It has dimension $\tau-1$ and contains the weight of $e_1\wedge e_2$ for a hyperbolic highest-weight basis over $\mathbb K$. This is the highest exterior weight, the second fundamental weight from the natural end of the diagram. Its simple constituent already uses the whole dimension by the table, and remains simple on the finite group by Theorem 2.3.

## 3. Small images of the endomorphism module

We claim that every $H$-stable subspace of $\operatorname{End}(X)$ of dimension $<\tau$ consists of scalars, over $\mathbb K$. This is equivalent by trace duality to the assertion that every nonzero quotient of this size is one-dimensional and trivial.

In linear and unitary type the traceless matrices modulo their scalar part are simple of dimension $n^2-1-\mathbf 1_{p\mid n}$. This also follows from the highest root weight and the same table and restriction theorem. The other constituents of the full matrix space are trivial. Thus any smaller submodule has only trivial factors and is fixed pointwise by perfectness. Its matrices are scalar by irreducibility.

For the remaining types identify $X^*$ with $X$ by the form $B$, writing $\ell_v=B(v,-)$. We use only the original $k$-points to move the matrices, whose entries may lie in $\mathbb K$. In symplectic type conjugate a nonscalar $F$ by $I+t v\ell_v$, for $v$ rational over $k$. The coefficients through degree two belong to the submodule by $q>2$. If $B(v,Fv)\ne0$ for some $v$, the quadratic coefficient gives the square $v\otimes v$. Isometries and polarization give at least $\binom{n+1}2$ dimensions, also in characteristic two where we use the span of tensor squares. Otherwise $B(-,F-)$ is alternating and $F$ is self-adjoint. Take a rational $v$ for which $Fv$ is independent of $v$, possible by testing basis vectors and their sums. The linear coefficient gives the alternating tensor $v\wedge Fv$ in the tensor square, where $Fv\in v^\perp$.

In the latter argument $Fv$ need not be rational. The stabilizer of $v$ induces the full symplectic group on $v^\perp/k v$, absolutely irreducible in its natural action. Thus the span in question contains $v\wedge v^\perp$, and by transport all orthogonal wedges. They span the contraction kernel of dimension $\binom n2-1$. For example a form vanishing on all such pairs pairs each rational $v$ by a multiple of $\ell_v$, hence is proportional to $B$.

In orthogonal type take a totally singular rational plane $L=\langle u,v\rangle$ and put $A=u\ell_v-v\ell_u$. The isometries $I+tA$ belong to $H$. Indeed the quadratic and polar identities follow from singularity and $A^2=0$. Scaling $u$ and reciprocally scaling a hyperbolic partner conjugates this root group by rescaling its parameter, so these transformations are commutators. Conjugating $F$ and using the quadratic coefficient gives $AFA\in L\otimes L$. Some such coefficient is nonzero. Otherwise $Fv$ is orthogonal to every singular plane through $v$, so is proportional to $v$ for each rational singular $v$. Here the planes span $v^\perp$ by splitting off a hyperbolic partner. Independent orthogonal singular vectors have singular sum, so the proportionality scalars coincide on them. Any two nonorthogonal ones have a common independent orthogonal singular vector. The singular vectors span by Witt decomposition, contradicting nonscalarity.

The group on $L$ contains $\mathrm{SL}_2(k)$ by the hyperbolic embedding inside a larger special linear group. If the nonzero tensor in $L\otimes L$ has any nonzero diagonal coefficient in a rational basis, a unipotent shear and its quadratic coefficient give a square. Otherwise it is already alternating by polarization. Having a square gives all squares of singular vectors by transitivity. In odd characteristic their span has dimension $\binom{n+1}2-1$. To see this, a quadratic form over $\mathbb K$ vanishing on all rational singular vectors has polar form vanishing on every pair spanning a totally singular plane. The preceding proportionality argument makes this polar form a multiple of $B$, which proves the dimension. In characteristic two squares on a singular plane give its skew tensor by polarization.

The orbit of one skew tensor spans all wedges of totally singular pairs. Indeed any isometry on two such planes extends by Witt's lemma and can be made a commutator on the ambient space. Enclose both planes in a nondegenerate subspace of dimension at most eight by adding partners to the polar radical of their sum. Extend there, then commute the extension with a swap of this space and an orthogonal isometric copy, as in *Determinant comparison with a hidden classical form*, Section 2. The same argument applies to singular lines. By the proportionality argument, the annihilator of the indicated wedges in alternating forms is zero in odd characteristic and the line of $B$ in characteristic two. This gives precisely the required lower bound in both cases, proving the claim.

## 4. Testing triples of simple modules

Put $D=X^*$. We prove the following small-quotient rule.

> If $S$ is a simple $G$-module with $\dim S<\tau$, every nonzero quotient of $D\otimes S$ of dimension $<\tau$ is one of
> $$
> S=\mathbb K,\quad D\otimes S\longrightarrow D,\qquad
> S=X,\quad D\otimes S\longrightarrow\mathbb K .
> $$
> Up to identifications the maps are respectively the identity and evaluation.

Take a simple quotient $R$ of the proposed nonzero quotient. If either $S$ or $R$ is trivial, simplicity of $X$, Schur's lemma and Section 3 prove the assertion, including the whole quotient. It remains to exclude invariant tensors in
$$
 X\otimes S^*\otimes R
 \tag{2}
$$
when both are nontrivial small simples from Section 2. We will also record that some subgroup of $H$ of order prime to $p$ has no fixed vectors on
$$
 X\otimes D\otimes D .
 \tag{3}
$$
For this latter fact it is important to use the untwisted dual.

### Linear and unitary groups

Use determinant-one diagonal matrices in a basis, orthonormal in unitary type. Each entry ranges over the multiplicative group or the norm-one group, subject to product one. In each case the cyclic order exceeds one and is prime to $p$. The weights of each factor in (2) are singleton coordinate weights with exponent a signed $p$-power. The three exponents on distinct or partly repeated indices cannot sum to the trivial character. Indeed a singleton occurrence cannot cancel, since an unused index forces the constant residue vector to be zero. Thus any invariant tensor is supported on equal triples of indices. For (3) even these terms are excluded by the sum $1-1-1=-1$.

A nonzero diagonal tensor of form (2) has nonzero entries at every index by transitivity of determinant-corrected permutations. Contraction in the first mode has rank one at a coordinate and rank equal to the number of nonzero coordinates at any covector. This is impossible for an invariant tensor. In linear type the group is transitive on nonzero covectors. In unitary type a sum of three distinct coordinate covectors has the same norm as one in characteristic two. In odd characteristic a sum of two can be scaled to norm one. The unitary isometry between the corresponding lines extends by orthogonalization and its determinant can be corrected on a complementary line. This gives the contradiction for the special unitary group too.

### Odd characteristic outside linear and unitary type

For an orthogonal group choose an orthogonal basis in which each of the two square classes occurs at least four times. This is possible in high dimension, since two identical diagonal square classes can be replaced together by the opposite classes over a finite field. Indeed the sum of two squares represents every scalar by counting the two translates of the square set, and the perpendicular vector to $(x,y)$ given by $(-y,x)$ has the same norm. Rescale within each class to equal entries. Even sign changes separately in each class belong to the derived orthogonal group by commuting a single sign change with a swap. Their weights admit no zero sum of three coordinate weights, also on every twisted natural or dual. This handles (2) and (3).

In symplectic type $-I$ suffices for (3), for three natural or twisted natural factors in (2), and for the case of two primitive factors there. The case of one primitive factor is dealt with below.

### Two natural twists in even characteristic

For symplectic and even-characteristic orthogonal groups, use many mutually orthogonal split planes and, in minus type, one anisotropic plane. On a split plane use the diagonal torus of order $q-1$, and on an anisotropic plane use the norm-one rotations of order $q+1$ in the quadratic extension. These groups act independently. They lie in the derived orthogonal group in characteristic two since the rotations admit inversion by an isometry and have odd order. The two geometric weights of each plane are $+1,-1$ on its own cyclic coordinate. A twist scales these by a power of two, still a unit. Thus with two natural twists in (2), only tensor components with all three factors on the same plane can occur. Contractions at two linearly independent first-half coordinate covectors belonging to distinct split planes then have disjoint row and column spaces. Both have the same rank as their sum, by the hyperbolic special linear subgroup, so both ranks vanish. The first support of any nonzero invariant is all of $X$, a contradiction.

For (3) in these even-characteristic groups, take a different torus. We can take all planes anisotropic, except possibly a single split plane, since pairing two anisotropic planes gives a split four-space. For instance the graph of an isometry of the two anisotropic planes is totally singular in characteristic two. All anisotropic planes are scalar multiples of the extension norm and are isometric by norm surjectivity. The same choices are available inside the symplectic group by choosing a quadratic refinement.

If there is a remaining split plane combine it with one anisotropic plane. The resulting four-space of minus type is isometric to the space $\mathbf F_{q^4}$ with form
$$
 x\longmapsto\operatorname{Tr}_{\mathbf F_{q^2}/k}(x^{q^2+1}).
$$
Indeed the polar pairing is perfect by trace duality and the number of zeros is $1+(q-1)(q^2+1)$ by norm surjectivity, different from the split count $q^3+q^2-q$. Witt decomposition gives the identification. The norm-one rotations on this four-space have order $q^2+1$ with weights $\pm1,\pm q$ and again admit inversion by an isometry. On each other plane use its norm-one rotations. No three weights on the same factor sum to zero, since $q\ge4$ and the three-term sums on the four-space have absolute value at most $3q<q^2+1$ and are nonzero as integers. A singleton cannot cancel. This proves the assertion about (3).

### One primitive factor

In symplectic type in either characteristic and orthogonal type in characteristic two, use an orthogonal sum of planes, all but at most one with rotations of order $q+1$ as above. In symplectic type in odd characteristic take all planes with these rotations using multiplication on a quadratic extension, which has determinant one on each plane. After dualizing as needed, the three factors of (2) are $X$, a natural twist indexed by $a$, and a primitive twist indexed by $b$, with $0\le a,b<f$ for $q=p^f$.

The primitive weights are zero or supported on two distinct planes with entries $\pm p^b$, by the exterior model. A zero weight cannot contribute when the two natural factors use different planes. When they use the same plane, the only possible contribution is precisely a zero primitive weight. We explain why these latter contributions do not affect the argument.

If $a\ne0$, contraction in $X$ at a weight on a plane with order $q+1$ precludes cancellation by a natural weight on that same plane, since $p^a\not\equiv\pm1\bmod(q+1)$. This forces a primitive weight on two planes and forces $p^b\equiv\pm1\bmod(q+1)$ on the first, hence $b=0$. But contraction in the twisted natural factor at a weight on any order-$(q+1)$ plane would likewise need a primitive weight with $p^a\equiv\pm1\bmod(q+1)$, impossible. A nonzero invariant must have full support on each simple factor.

Suppose now that $a=0$. A nonzero tensor induces an injection of the primitive dual into $X\otimes X=\operatorname{End}(X)$ via the invariant pairing. This contradicts Section 3 for **any** $b$. Thus one primitive factor is impossible.

### Two primitive factors in characteristic two

Use the torus from the split planes and at most one anisotropic plane. The two primitive factors each decompose into a zero weight space and spaces on unordered pairs of distinct plane indices. Each pair space has dimension at most four. For a first-mode coordinate covector on a split plane $i$, a contraction of the invariant tensor is supported entirely on the matching pair spaces $\{i,j\}$ on both remaining factors. Indeed a nonzero primitive weight has support two. Every occupied index needs at least two occurrences in the three factors, since the individual entries are units. This forces both pairs to be the same and to contain $i$.

For each split plane $i$ take the corresponding first-half coordinate covector. Write $R$ for the common rank of these contractions and $r_{ij}$ for the rank in their pair block $\{i,j\}$. Thus $\sum_{j\ne i} r_{ij}=R$. Contraction at the sum of two different such covectors has rank $R$ again by the hyperbolic special linear subgroup. Outside the common block the ranks add, whence
$$
 R\ge 2R-r_{ij}-r_{ji}.
$$
Sum over unordered pairs of split indices. If there are $h$ split planes, this gives $\binom h2 R\le hR$, so $R=0$. Full first support is again impossible. This finishes the small-quotient rule.

## 5. Two filtrations

Write the tensor as a $G$-equivariant surjection
$$
 F:D\otimes A\to B,\qquad A=Y^*,\quad B=Z.
$$
Here $B$ now denotes the output module. Take any composition filtration of $A$ and filter $B$ by the corresponding images. On each layer $S$ of $A$, the associated image layer is a quotient of $D\otimes S$, possibly zero. By Section 4 every composition factor of $B$ is $D$ or trivial. Interchanging $Y,Z$ gives the surjection $D\otimes B^*\to A^*$ and shows every composition factor of $A$ is $X$ or trivial.

Denote composition multiplicities by brackets. The first filtration gives
$$
 [B:D]\le[A : \mathbb K],\qquad
 [B : \mathbb K]\le[A:X].
$$
The reversed tensor gives the opposite inequalities, using dual composition factors. Thus no layer can have zero image. Our system of maps is filtered by the following two systems with $D$ fixed.
$$
 \mathcal P\colon D\otimes\mathbb K\to D,\qquad
 \mathcal I\colon D\otimes X\to\mathbb K ,
$$
respectively the identity and evaluation. Each identification on a layer can be taken $G$-equivariant by the small-quotient rule.

## 6. Why the filtration splits for the tensor

We show by induction that after forgetting the group each partial system is isomorphic to a direct sum of $\mathcal P$ and $\mathcal I$. Isomorphisms here act on the input and output, with the identity on $D$. For a quotient layer $\mathcal P$ lift the unit vector in its input and take its images under $D$ for the output lift. This is a splitting.

Consider a quotient layer $\mathcal I$ with preceding system $E\simeq\mathcal P^u\oplus\mathcal I^v$. Its $\mathcal I^v$ part is intrinsic. Indeed a map from $\mathcal I$ to $\mathcal P$ is a pair $f\colon X\to\mathbb K,\ b\colon\mathbb K\to D$ satisfying
$$
 f(x)\lambda=\lambda(x)b(1)\qquad(x\in X,\ \lambda\in D).
$$
This forces both maps zero when $n>1$. Hence the sum of images of all maps from $\mathcal I$ gives precisely the indicated part. Since a group element acts compatibly on $D$ and both basic systems have their natural actions, this part is $G$-stable. On the quotient $\mathcal P^u$, the action on its input $\mathbb K^u$ is trivial since $nu\le\dim B<\tau$, hence $u<n$. Its output action is the natural one on $D$ times the identity.

First quotient by the intrinsic $\mathcal I^v$ part. Choosing vector-space splittings of the new layer, the cross term of the map into the prior output is
$$
 C:D\otimes X\longrightarrow D\otimes\mathbb K^u .
$$
Changing the input and output splittings changes $C$ by a sum of maps
$$
 (\lambda,x)\mapsto \lambda\otimes a(x)+\lambda(x)b
$$
with $a:X\to\mathbb K^u$ linear and $b\in D\otimes\mathbb K^u$. Conversely these changes are arbitrary. Thus the class modulo these maps is fixed by $G$, since transporting any splittings by $G$ gives another choice and the action on the quotient and preceding layers is the indicated one.

This class is in a quotient of $u$ copies of (3), with action factoring through $H$. The subgroup found in Section 4 has order prime to $p$ and no invariants there. By averaging it has no invariants on the quotient either. Thus the class is zero. Lift the resulting changes of splittings to the original system using the chosen decomposition of $E$. There is now only an extra term into the output $\mathbb K^v$ of $\mathcal I^v$. Every such term $D\otimes X\to\mathbb K^v$ has the form of evaluation of $\lambda$ against a linear map $X\to X\otimes\mathbb K^v$, so an input shear into the $\mathcal I^v$ summand removes it. This completes the induction without asserting a group-equivariant splitting.

In tensor notation this is exactly (1) over $\mathbb K$. The recognition procedure in Section 3 of *A quadratic range for three simultaneous determinants* descends it to $k$. For clarity, the intersections of the two slice supports in each mode for two independent rational first-mode covectors recover $U,W$. The containment in $X\otimes(U\otimes Z+Y\otimes W)$ and the two induced isomorphisms
$$
 (Z/W)^*\simeq X\otimes U,\qquad
 (Y/U)^*\simeq X\otimes W
$$
are checked by ranks, unchanged by extension. Choose rational bases and complements using these identifications. A shear from the complement of $W$ to $W$ removes the remaining term in $X\otimes U\otimes W$. Thus ordinary linear algebra constructs the frames.

## 7. Determinants and sharpness

Let $a=\dim U$ and $b=\dim W$. In model coordinates the joint determinant triples of automorphisms are
$$
 (t,\ u t^{-b}v^{-n},\ v t^{-a}u^{-n}),\qquad t,u,v\in k^\times ,
$$
with $u=1$ if $a=0$ and $v=1$ if $b=0$. Indeed $t,u,v$ are the determinants on $X,U,W$, and the actions on the two quotients are forced by the two displayed identifications. Every such choice works on the direct sums. Multiply by the ratios of target to source basis determinants for comparisons in raw coordinates. An unused complementary dimension in any mode frees its determinant. Hence on the stated promise, for any fixed $q$, all three simultaneous prescriptions can be tested in deterministic polynomial time, including on an arbitrary target by the same recognition test. Bounded values of $n$ have bounded support sizes in this range and can be handled directly.

At the threshold take the tensor of
$$
 X^*\times X^*\longrightarrow \Lambda^2 X^*/L,\qquad
 (\lambda,\mu)\longmapsto \lambda\wedge\mu\bmod L .
$$
In the rows with $\tau=\binom n2$ take $L=0$. In the other row take $L$ spanned by the invariant perfect alternating form on $X$. The specified group acts by naturality. The first two supports are full since the wedge with any nonzero vector has rank $n-1$ before the quotient, and the last support has dimension $\tau$. But (1) would require $a+nb=n$, forcing $b+na$ to be either $1$ or $n^2$. This excludes the model and proves sharpness. The obstruction is to this normal form and leaves the unrestricted decision reduction open.
