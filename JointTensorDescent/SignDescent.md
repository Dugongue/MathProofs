# Determinant characters from pointed comparisons and hidden subspaces

Fix a finite field $K=\mathbf F_q$ of characteristic $p$. We use ordinary comparisons of explicit named systems of vector spaces and tensors of bounded order, allowing duals. A comparison transports the data by one invertible map on each space. Write $N$ for input length. A character can be a determinant on a named space, on a transported subquotient, or a product of such determinants. Fix a generator of $K^\times$ and write its exponents additively in $\mathbf Z/(q-1)$. For $q=2$ there are no extra determinant conditions.

We read a character on the **actual comparison** using tests on separately pointed copies. The copies can give ambiguous answers at most points. One suitable orbit suffices, and no orbit or stabilizer needs to be given. Applications below concern three simultaneous determinants with candidate flags on only two modes, and one measured mode with arbitrary hidden matrix spaces. The hypotheses are sufficient conditions on the input data. We do not derive them for unrestricted tensors.

## 1. A flow on fixed names over each moving point

Let $S,T$ be ordinary systems with nonempty finite label sets $X,Y$ carried by comparisons. A label can be a tuple. Let $C$ be a fixed finite cyclic group. Suppose a value $\chi(f)\in C$ is specified for each comparison, including automorphisms, additive under composition. For each **fixed** $z\in X,z'\in Y,a\in C$ suppose there is a polynomial-size ordinary comparison test $G(z,z',a)$ satisfying the following.

* If some comparison $f:S\to T$ sends $z$ to $z'$ with value $a$, the test succeeds.
* On at least one source automorphism orbit $O$ in $X$, the stabilizer of a point has zero character. For $z\in O$ the test succeeds only if there is a comparison realizing that match and value.

The zero-character condition holds at every point of $O$ by conjugation. Thus for a possible match starting in $O$ there is just one correct value. Assume polynomially many labels and uniform polynomial-time construction of the tests.

**Theorem 1.** There is a polynomial-size ordinary attachment giving a single named $C$-translation equal to $\chi(f)$ above each original comparison $f$. Every such $f$ extends. If only the first condition holds, each $f$ still has an extension with the correct value. One can use polynomially many such attachments on the same comparison.

**Construction.** Keep $f$. Independently over each **moving** label $x$ introduce translations

$$
                    u_{x,z,z',a}\in C .
$$

The indices $z,z',a$ are fixed names on both sides. The variable is the shift from the torsor over $x$ to the corresponding torsor over $fx$. A nonzero shift requires both $G(z,z',a)$ and the existence of a source automorphism sending $x$ to $z$. Impose

$$
 \sum_{z',a}u_{x,z,z',a}=[z=x],\qquad
 \sum_{z,a}u_{x,z,z',a}=[z'=fx],\qquad
 \sum_{z,z',a}a\,u_{x,z,z',a}=t ,
$$

where $C$ is identified with its residue ring, brackets denote zero or one, and $t$ is one translation shared by all moving labels. For the trivial group simply use zero. Every sum is over fixed indices. The first equation uses the constant $-[z=x]$ at the source and zero at the target as the prescribed sum of torsor positions. The second uses zero and $[z'=y]$ over the target label $y$. Translating a sum relation adds the sum of shifts, giving the equations displayed.

**Realization.** Use the coordinate algebra of a set, whose primitive idempotents must permute. Set maps are linear maps on these idempotents, and relations are record sets with projections. A torsor has its translations named, so its maps are translations. Addition, multiplication by fixed scalars and partial sums use graphs of fixed operations. The variable $t$ is pulled back to the records over each moving label. An independent ordinary comparison can enable a shift by placing its source object at position zero and its target object everywhere else, on both sides.

For the moving condition, at position zero above $x$ put the original $S$ pointed at $x$, and at position zero above $y$ put $T$ pointed at $y$. At all nonzero positions on both sides put $S$ pointed at the fixed $z$. For $y=fx$, shift zero lifts using $f$. A nonzero shift must match the pointed $x$ to the pointed $z$, and conversely that match and its inverse followed by $f$ suffice. This is the moving support rule of [Hidden blocks](../FieldModuleSelection/HiddenBlocks.md). Place decorations on the records by direct sums with the position algebra acting by projections, summing the tensors within corresponding positions. Idempotents force precisely the independent comparisons at matched positions. All copies use the original data before the new attachments.

**Proof.** For every actual $f$ set just the edge $(x,fx,\chi(f))$ to one above each $x$ and the rest to zero. Conversely fix $x\in O$ on a successful comparison. Every nonzero edge at $x$ starts in $O$ and ends in $fO$. On the two disjoint sets of names $O,fO$, choose potentials by taking the character of a map from the pointed source at $x$ to the indicated pointed object. Such maps exist and their characters are independent of the choice by the stabilizer hypothesis. Each active edge label $a$ is the target potential minus the source potential. The two margin equations therefore give

$$
                  t=\operatorname{pot}(fx)-\operatorname{pot}(x)=\chi(f).
$$

This argument needs no positivity of the coefficients or division by the size of an orbit. The separate support condition involving $x$ is essential to exclude circulations on other orbits. $\square$

## 2. Reading a large quotient by its columns

Suppose comparisons induce maps on based spaces $V,V'$ of dimension $r$, compatible with composition. These may be subquotients. Use a polynomial label set as above, possibly all tuples up to fixed length. Suppose fixed pointed matches have ordinary tests, and for each matrix entry there are ordinary tests of its possible values over the match, allowing all true values. Assume some label has stabilizer acting trivially on $V$, and on its orbit over possible matches only actual entry values are allowed.

**Corollary 2.** The determinant of the induced matrix can be read on the same comparison by an ordinary attachment.

For each fixed match test the match itself and evaluate a polynomial-size arithmetic branching program for the determinant, using the division-free construction recalled in [Variable targets](../ClassicalTensorDeterminants/VariableQuiver.md). To multiply an additive variable $s$ by a variable entry use

$$
              s=\sum_{v\in K}s_v,\qquad t=\sum_{v\in K}v s_v ,
$$

requiring a successful value test for each nonzero $s_v$. The variables are shifts in $(K,+)$. Addition and multiplication by constants are fixed homomorphisms. Use initial value one and prescribe the sink value. For a true evaluation route each edge through the corresponding value. On the stated orbit the matrix is unique over a possible match, so the evaluation is forced. Apply Theorem 1 with $C=\mathbf Z/(q-1)$ and the proposed determinant exponent.

For example, suppose a spanning family indexed by moving labels is transported at its labels. Choose a source basis from the family. Over a fixed pointed match guess the target label of one basis vector, testing the extra match on the same pointed copy. Reading its coordinates gives entry tests for that column. An unknown bounded tuple whose stabilizer acts trivially on the span suffices regardless of group structure. The same proof applies to quotient vectors. One can use different tuples on polynomially many successive quotients of transported flags. Additional ordinary constraints on the comparison remain in place.

All uses below have bounded nesting depth of independent copies. For a polynomial disjunction require binary shifts summing to one, enabling each by its respective test. Arithmetic program edges use separate names and fixed-arity equations, so path length contributes no nesting. The ordinary systems pack into one explicit ordinary three-tensor pair over $K$ by [One three-tensor carrying three arbitrary determinant characters](../DeterminantCharacterReductions/ThreeCharacters.md), with trivial determinant requirements. The reductions are deterministic polynomial-time many-one reductions.

## 3. Recovering the profile from a few tracked roles

Supply flags on designated **tracked** roles with layers $E_i$ of dimension $O(\log N)$, indexing all tracked roles together. Supply for each step a polynomial list containing every possible image by ordinary comparisons. The flags and lists need not be part of the ordinary system. Assume the ordinary source automorphism group $G$ preserves each source step. Whenever comparisons exist the actual target steps are then unique. Remove duplicate candidates and choose quotient frames and lifts at the source and for each adjacent nested pair at the target. Extra roles may be left untracked.

Write $H$ for the image of $G$ on the tracked layers. For a fixed integer $d\ge1$ put

$$
 H^{[d]}=\bigcap_{1\le |I|\le d}\pi_I^{-1}\pi_I(H)
               \ \le\ \prod_i{\rm GL}(E_i),
$$

where $\pi_I$ projects to the indicated layers. We recall two ingredients of [Determinants from small flag layers](../SquareZeroDeterminants/Decompositions.md), separating them from the hypotheses on untracked roles.

**Realization.** Demand an ordinary comparison independently. Introduce external maps $x_i$ of the tracked layers in quotient coordinates. For each such $I$, require that $x_I$ be induced by a single ordinary comparison. Different $I$ may use different comparisons.

Enumerate consistent adjacent candidate pairs on $I$. For assignment $j$ let $A,B_j$ be the original objects with these steps marked at source and target and the quotient spaces attached by projections and inclusions. Put them in exchangeable slots $0,1$ at both ends. Use independent decoration objects $U,V$ isomorphic exactly when some other assignment succeeds. For each $i\in I$ put all vectors of the corresponding layer in each slot and on the external space as labels. A linear map from coordinate indicators to the indicated vectors forces precisely their induced permutation. Decorate each record

$$
             (\text{slot},\ \text{slot vector},\ \text{external vector})
$$

by $U$ on the source exactly in slot zero at equal coordinates, on the target exactly in slot one at equal coordinates, and by $V$ elsewhere. When $U\simeq V$ the slots may stay put and all external maps work. Otherwise the slots exchange and the forward comparison must induce $x_I$, by the images of the equal-coordinate records. Its inverse works in the second slot. Exactly one assignment succeeds if the ordinary problem is positive, forcing that exchange and releasing all others. Only polynomially many records are used.

Fix one original comparison $f$ and denote by $\bar f$ its tuple of tracked quotient maps. The possible external tuples are exactly $\bar f H^{[d]}$. Their action on labels below refers to this ordinary system including the slots, before further determinant tests. Its source automorphism image on the external layers is $H^{[d]}$, by taking ratios of comparisons.

For a tracked role the determinant readout is

$$
             \frac{\det V'}{\det V}\prod_i\det x_i,
$$

where the product runs over its layers and $V,V'$ concatenate the lifted frame columns. On each external layer named graded exterior multiplication forces the top line to give its determinant, using dimension $2^{\dim E_i}$. The nonzero vectors of this line, with translations by powers of a generator named, give the exponent. The target frame determinant itself is read by the program of Section 2, each entry enabled by an ordinary comparison realizing its adjacent pair. Precisely one exponent $a$ passes, so shifts $u_a$ enabled by these tests with $\sum_a u_a=1$ give $\sum_a a u_a$ as the frame exponent. The same rule works for any lifted frame whose columns are read using a bounded number of adjacent pairs.

**Index test.** For each prime $\ell\mid q-1$ take a Sylow $\ell$-subgroup $P$ of $G$, its image $Q$ in $H$, and a Sylow $\ell$-subgroup $R$ of $H^{[d]}$ containing $Q$. Then

$$
                         \pi_I R=\pi_I Q \qquad (|I|\le d).
$$

Indeed $\pi_I Q$ is Sylow in $\pi_I H$ and $\pi_I R$ is an $\ell$-group contained there. If $R=Q$ for all these primes then every homomorphism $\Delta:H^{[d]}\to(K^\times)^s$ has $\Delta(H^{[d]})=\Delta(H)$. The image index divides the group index and has no possible prime factor. This applies jointly to arbitrarily many determinants, including those on further subquotients acted on by $H^{[d]}$. Multiplying by the constant values at $f$ gives the same conclusion for the comparison coset.

For instance if $\dim_{\mathbf F_\ell}\Omega_1 Z(Q)\le b$ for every such prime then $d=b+1$ suffices **with completely arbitrary untracked roles and data** for prescribed determinants of the tracked roles. Here $\Omega_1 Z(Q)$ consists of central elements of order dividing $\ell$. Choose at most $b$ layers one by one to detect this elementary abelian subgroup, reducing the kernel dimension at each step. Their joint projection detects $Q$, since any nontrivial normal subgroup of a finite $\ell$-group meets its center nontrivially by the class equation. For $r\in R$ match those layers by some $u\in Q$. Matching them and any one more layer must use the same $u$ by injectivity, proving $r=u$. No choice of layers or Sylow group is required by the reduction.

## 4. Three determinants from two filtered spaces

Consider a bilinear map $T:X\otimes Y\to Z$ with comparisons on all three spaces. Allow extra named bounded-order tensors on $X,Y$ and their duals. Track just $X,Y$ as in Section 3. Denote their flags by $X_i,Y_j$, with layers $E_i,F_j$. Use the lexicographic flag in $X\otimes Y$ with steps

$$
                  L_{ij}=X_{i-1}\otimes Y+X_i\otimes Y_j .
$$

The successive quotients of its image under $T$ are

$$
 W_{ij}=T(L_{ij})/T(X_{i-1}\otimes Y+X_i\otimes Y_{j-1}),
$$

each canonically a quotient of $E_i\otimes F_j$.

**Theorem 3.** The joint determinant profile on $X,Y$ can be imposed by ordinary comparison without any further hypothesis. To include $Z$ it suffices that for each nonzero $W_{ij}$ there exist at most $b$ vectors from the tracked layers whose common stabilizer in $G$ acts trivially on $W_{ij}$. Here $b$ is fixed and the tuples need not be known. The product of the two maximum layer dimensions can be of order $\log^2 N$.

A raw three-tensor uses the same statement by dualizing its two input roles and inverting their determinants. In case $T$ is not onto, ordinary comparison first requires equal image dimensions. Any isomorphism induced on the image can be extended with arbitrary nonzero determinant when the complement has positive dimension. In that case the extra hypothesis on $W_{ij}$ is unnecessary and the output determinant is free.

**Proof of the index condition.** Choose $d$ at least four, the maximum additional tensor order and $b+2$ when needed. In the notation of Section 3 split the two flags $P$-equivariantly by averaging projections. Also choose a $P$-equivariant projection onto $\ker T$ in $X\otimes Y$, by averaging a projection onto this invariant subspace. For $r\in R$ act on the two spaces by direct sums using these splittings. Each component of the projection between two product layers is preserved, since the action there agrees with that of some element of $P$ on at most four tracked layers. Thus the maps preserve $\ker T$. The same component argument applies to every extra tensor. The maps induce an isomorphism on the image of $T$, extendible to $Z$. This gives an element of $G$ above $r$, proving $R=Q$. This already proves the assertion for $X,Y$.

**Reading the omitted map.** Assume $T$ onto. All actual target spaces $W'_{ij}$ are fixed once comparisons exist, though their defining flag steps can be unknown. Each external pair $x_i,y_j$ on $E_i,F_j$ transports the kernel of the canonical quotient to its target, by agreement with a genuine comparison on those layers. Thus it induces a map $w_{ij}$ on $W_{ij}$. For automorphisms this is a representation of $H^{[d]}$. The desired output determinant is obtained from the product of the $\det w_{ij}$ by the frame ratio in Section 3. The index test now applies to all three determinants simultaneously.

Here are explicit ordinary tests reading $w_{ij}$. For each $W_{ij}$ choose a basis from the images of the pure basis tensors of $E_i\otimes F_j$, using their chosen lifts and applying $T$. Use these same image vectors as lifts into $Z$. Do this also at the target for each guess of the two adjacent pairs, ignoring invalid choices and wrong dimensions. These choices depend on just those pairs. Hence the lifted target frame determinant is available by Section 3.

Use as moving labels all tuples of at most $b$ vectors from all external layers, tagged by their respective layers. A tuple supplied by the hypothesis has stabilizer in $H^{[d]}$ acting trivially on $W_{ij}$, by matching its layers and $i,j$ together in $G$. For a fixed pointed match of tuples make entry tests by guessing the adjacent pairs, also on tuple layers, and the images of the two basis vectors defining one source column. Require an original comparison making all these matches in the guessed quotient coordinates. Take the coordinates of the image pure tensor in the target quotient as proposed column entries. Every actual external tuple of maps has these entries among the allowed choices, since it agrees with an original comparison on all involved layers at once. On the orbit of the specified tuple all successful choices induce the same matrix. This verifies Corollary 2 for the ordinary system of Section 3. It ties every quotient determinant to the same external maps, although the pointed tests use separate copies. All tuple and vector lists have polynomial size. This proves the theorem. $\square$

For example when the two individual layer images have abelian order prime to $p$ one vector per layer suffices. Indeed the generated algebra on a layer is a product of finite fields by semisimplicity and commutativity. A vector nonzero in each field component detects the action. This argument needs no bound on the number of field factors. More generally only the action on the particular quotient must be determined, and different quotients can use unrelated tuples.

## 5. A single tracked mode and hidden matrix spaces

Allow any number of hidden roles $Y_a$, and put $Y=\bigoplus_a Y_a$. In addition to tracked-only tensors, allow tensors in

$$
            {\rm Hom}(Y_a,Y_c)\otimes B ,
$$

where $B$ is a product of at most $h$ tracked roles or their duals, with $h$ fixed. Call the matrix coefficients obtained by evaluating the tracked arguments **slices**, extended by zero on the other summands of $Y$. In particular this covers a raw three-tensor with just one tracked mode, writing its slices as maps between the two other roles.

Use Section 3 and for each $\ell$ there put

$$
               P_0=\ker(P\to Q),\qquad D={\rm End}_{K[P_0]}(Y).
$$

Conjugation acts on $D$ through $Q$. Say a $Q$-module is supported on $I$ when $\ker(\pi_I|_Q)$ acts trivially on it.

**Theorem 4.** Suppose for every $\ell\mid q-1$ the conjugation module $D$ is a direct sum of $Q$-modules each supported on at most $b$ tracked layers, with $b$ fixed. The joint determinant profile on the tracked roles reduces to ordinary tensor isomorphism. No group, module decomposition, or data on the hidden roles beyond the original tensors need be supplied.

**Proof.** Take $d$ at least $1,3b,h+b$ and the maximum tracked-only tensor order. Split the tracked flags $P$-equivariantly as before. In particular $P_0$ acts trivially on the tracked roles. Hence $D$ contains the slices and all vertex projections onto the spaces $Y_a$. It is semisimple, since $Y$ is completely reducible for $P_0$ by averaging, and its commuting algebra is a product of matrix algebras over division rings.

Fix a decomposition of $D$ as in the hypothesis. For $r\in R$ act on each summand by a $P$-element matching $r$ on the indicated support. This gives a well-defined invertible linear map $\alpha$ of $D$, as matching elements differ by a map acting trivially there. It preserves multiplication. Indeed the component of multiplication from two summands to a third is $P$-equivariant. On their joint support of size at most $3b$ one common element of $P$ gives all three actions. It follows that $\alpha$ is an algebra automorphism. It fixes every $P$-fixed element, including the vertex projections.

Regard $Y$ as a left $D$-module. For each simple algebra factor record the multiplicity of its unique simple module in $Y$. The sum of the central primitive idempotents having each given multiplicity is $P$-fixed, since conjugation by every $P$-element is realized on $Y$. Thus $\alpha$ preserves the multiplicities. The original action of $D$ on $Y$ and the action twisted by $\alpha$ are isomorphic by complete reducibility and equality of these multiplicities. Hence some invertible map $u$ on $Y$ satisfies

$$
                    u A u^{-1}=\alpha(A)\qquad(A\in D).
$$

It respects each hidden role since the vertex projections are fixed.

Finally the original matrix tensors lie in $D\otimes B$ and are fixed by $P$. Split them into components on the chosen summands of $D$ and the tracked layers. On each component the new maps agree with an element of $P$ on at most $b+h$ layers. Thus $u$ and the direct sums defined by $r$ preserve all the matrix tensors. The tracked-only tensors are preserved by the same argument. This proves $r\in Q$ and finishes the index test. $\square$

**A sufficient condition.** It suffices that $D$ be spanned as a vector space by products using at most a fixed number $c$ of slices and any number of $P$-fixed elements of $D$. Indeed contraction of each matrix tensor on a fixed list of tracked layers gives a $P$-equivariant map from a module supported on at most $h$ layers. Multiplication with the fixed elements and among the images gives a sum of submodules supported on at most $ch$ layers each. Choose a finite spanning subfamily. The resulting surjection from their direct sum to $D$ splits by averaging. Equivalently one can add the summands successively, taking a module complement to each intersection in the new summand. Thus the support hypothesis holds with $b=ch$.

**Why some restriction matters for this argument.** For $q>2$ take $m$ tracked lines $L_i$ and $m$ hidden lines $Y_i$, with the only named tensors nonzero arrows $L_i\otimes Y_i\to Y_{i+1}$ around a cycle. The tracked scalars satisfy exactly $\prod_i a_i=1$, by choosing the first hidden scalar and propagating. Every proper coordinate projection is full. Thus $H^{[d]}$ has a spurious determinant image for every $d<m$. This does not obstruct other ordinary constructions on the cycle. It shows why local agreement alone cannot establish the general one-mode reduction.

## 6. Short products without the full commutant

We give two variants having no reference to a Sylow subgroup in their hypotheses. They impose all determinant requirements on the tracked roles as in Section 5. Use a fixed $c$ throughout.

**Projective hidden modules.** In the setting of Theorem 4 let $B_0$ be the unital algebra generated by the slices and vertex projections in $\operatorname{End}(Y)$. It suffices that

* $B_0$ is spanned by words involving at most $c$ slices, with arbitrary vertex projections, and
* $Y$ is projective as a left $B_0$-module.

In particular every semisimple slice algebra with the stated word bound qualifies. One need not span the whole commutant of $P_0$.

Indeed $B_0$ is $P$-stable and the contraction argument of Section 5 gives the required support bound $b=ch$ for it. Construct $\alpha$ on $B_0$ by the same argument, including preservation of multiplication, vertex projections and every $P$-fixed vector. Put $J=\operatorname{rad}(B_0)$. The induced automorphism of $B_0/J$ fixes every $P$-fixed vector of the quotient because any such vector has a $P$-fixed lift by averaging. The sums of central primitive idempotents with equal simple multiplicity in $Y/JY$ are such vectors. The $\alpha$-twist of $Y$ therefore has isomorphic top. It is projective as well. An isomorphism of tops lifts by projectivity to a map onto the twisted module modulo $J$. Its cokernel equals its own product by $J$ and hence vanishes by nilpotence. Equal dimensions give an isomorphism. This supplies $u$ in Theorem 4 and the rest of its proof applies.

**Arbitrary polarities of two hidden arguments.** Now allow up to two hidden occurrences in each tensor, with either choice of dual on each, counting repeats. Use the same bound $h$ on the remaining occurrences. For the proof form

$$
                W=\bigoplus_a(Y_a\oplus Y_a^*)
$$

with the hyperbolic symmetric form pairing each space with its dual. If any tensor has just one hidden occurrence, adjoin a single orthogonal scalar vertex $K$ of norm one, shared by all such tensors. Lift the original hidden maps by their dual actions and the identity on this vertex. Regard each coefficient with two hidden occurrences as an arrow from the dual of its second factor to its first. Regard single occurrences as arrows from the scalar vertex. Extend these by zero as before. Form the algebra $B_0$ on $W$ generated by all these slices, their adjoints and the vertex projections, distinguishing spaces from their duals. Write $*$ for adjunction.

Suppose $B_0$ is split semisimple, spanned by products using at most $c$ slices or adjoint slices combined and arbitrary vertex projections. In even characteristic these assumptions suffice. In odd characteristic impose the following extra condition on each simple factor fixed by $*$. At least one of the following holds.

* Its matrix degree is odd.
* The multiplicity of its natural module in $W$ is even.
* It contains the rank-one scalar vertex projection.

In particular for a full matrix algebra with a scalar vertex there is no parity restriction.

**Proof.** The lifted $P$ acts by isometries. As before the algebra $B_0$ is a sum of modules of support at most $ch$, since taking adjoints commutes with this action. Use the construction of Section 5 on $B_0$, with $d$ also at least $2ch$. The resulting $\alpha$ commutes with $*$ since each component of this linear operation between summands has joint support at most $2ch$. It fixes all vertex projections. We show that $\alpha$ can be implemented by an isometry of $W$.

The central primitive idempotents are permuted within their $P$-orbits, since the sum on each orbit is $P$-fixed. Group them into singletons and pairs under $*$. The corresponding groups of summands of $W$ are mutually orthogonal and nonsingular. On each singleton or pair separately choose an element of $P$ inducing the same permutation there as $\alpha$ into its target. Choosing it at one idempotent suffices at its adjoint. After composing there with the inverse of this isometry, we need only implement a $*$-automorphism preserving each indicated factor. The vertex projections restricted to the summands are still preserved.

For an exchanged pair the two summands of $W$ are totally isotropic and perfectly paired. On the first implement the automorphism of the full matrix factor by any intertwiner on its natural module repeated across the multiplicity space. Use the inverse dual on the other. This implements the second action by compatibility with $*$.

On a fixed factor identify its summand with $U\otimes M$ on which the algebra acts as $\operatorname{End}(U)\otimes1$. The form there is $B_U\otimes B_M$ for nonsingular bilinear forms. Indeed the involution on the split matrix algebra is adjunction for some nonsingular matrix $B_U$, by composing the involution with transposition and using innerness of matrix automorphisms. Each block of the Gram matrix in multiplicity coordinates then satisfies $A^{\mathsf T}B=B A^*$ for all $A$, so is a scalar multiple of $B_U$. The square of adjunction gives $B_U^{\mathsf T}=\pm B_U$, and symmetry of the product gives the same sign for $B_M$.

An inner implementer $s$ on $U$ for the remaining automorphism is a similitude of $B_U$, since its conjugation commutes with adjunction. Write $\lambda$ for its multiplier. If $\lambda$ is a square, rescale $s$ to an isometry and use the identity on $M$. This always works in even characteristic and for odd matrix degree, in the latter case by determinants. With the scalar vertex projection present on this factor, $M$ has dimension one and $s$ preserves a nondegenerate line, again giving a square multiplier. In the remaining allowed case $K$ has odd characteristic and $\dim M$ is even. Then $B_M$ admits a similitude of multiplier $\lambda^{-1}$. For an alternating form scale one half of a symplectic basis. For a symmetric form the two forms have the same determinant square class and dimension and hence are isometric over the finite field. Tensoring the two similitudes implements the desired action isometrically.

Assemble these isometries and restore the chosen $P$-maps. The resulting implementer fixes the vertex projections. If it acts by $-1$ on the scalar line, negate the entire implementer. Thus its restrictions to the dual roles are the required inverse duals and it is the identity at the scalar vertex when present. The component argument of Theorem 4 now lifts $r$ to the original automorphism group. This proves the joint determinant assertion. $\square$

## 7. A single rectangular array of slices

For an application to a single tensor, the hypothesis of Theorem 4 can equivalently be written

$$
       D=\sum_{|I|\le b}\operatorname{End}_{K[P_I]}(Y),\qquad
       P_I=\ker(P\to\pi_I Q).
$$

Indeed every summand on the right is stable under $P$ by normality and is supported on $I$. Conversely every module supported on $I$ commutes elementwise with $P_I$. Overlaps are removed by averaging as before. This criterion permits products of operators from different summands, charging their union of supports, and inverses of nonsingular maps between hidden vertices without changing their support.

Let $T:X\to\operatorname{Hom}(Y_1,Y_2)$ be a single tensor, with just $X$ tracked. Write $A_v=T(v)$. Suppose there is an invertible $A_u$ for some $u$ in the first $a$ layers together, and that products of length at most $c$ in the matrices $A_u^{-1}A_v$ for $v\in X$, including the empty product, span $\operatorname{End}(Y_1)$. Here $a,c$ are fixed. Then the determinant on $X$ is covered, without a bound on the hidden dimensions.

Indeed $A_u$ and its inverse intertwine $P_I$ with $I$ the first $a$ layers, by the equivariant splitting of that flag segment. Each $A_v$ is a sum of terms supported on individual layers. Expanding the products gives all endomorphisms of $Y_1$ in the sum with $b=a+c$. Composing on the left or right with $A_u$ or its inverse gives all remaining corners with the same bound. Thus the displayed sum already fills $\operatorname{End}(Y_1\oplus Y_2)$. This uses reverse arrows in the proof even though the original tensor points only from $Y_1$ to $Y_2$.
