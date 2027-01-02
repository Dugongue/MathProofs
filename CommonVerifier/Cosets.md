# Counting entire families of first maps

A matrix on one slot can vary over exponentially many possibilities while the subspace used to record it stays fixed. We give a common verifier using such subspaces. It counts both ordinary and special-linear comparisons, including zero. The guessed **ordinary** count determines which lists must be supplied, even when different methods use different slots. Soundness comes from one successful exclusion test, and the verifier need not guess which one.

Use the conventions and finite-algebra arithmetic of [Tensors, §§1–2](Tensors.md). Let $X,Y$ be dense trilinear forms of the same format over the same explicit finite field $k$. Relabel the slots for any ordered choice of first and second, with the remaining slot third. Let $h$ be the number of ordinary comparisons from $X$ to $Y$.

## 1. Two algebras on the source

Form the unital algebra
$$
 P=\{(a,b): X(ax,y,z)=X(x,by,z)\text{ for all }x,y,z\},
 \qquad (a,b)(c,d)=(ac,db).
$$
One may also use any prescribed unital subalgebra given by a polynomial-time rule, for example the scalar pairs. Put $C=\operatorname{pr}_1 P$. The image of $P^\times$ is $C^\times$. Indeed units lift across a surjection of finite dimensional algebras. Modulo the radical the source is a product of simple algebras. The induced surjection to the target modulo its radical retains a selection of these factors, so a unit can be lifted there using identities on the omitted factors. The image of the source radical equals the target radical since it is nilpotent and the quotient by it is semisimple. Correct the lifted unit by a radical element to obtain the specified image exactly. Each unit $(a,b)$ supplies the automorphism $(a,b^{-1},1)$ of $X$.

Let $Q$ be the analogous **full** algebra of the last two slots. The kernel of projection of the ordinary self-group to its first matrix is exactly
$$
                 \{(1,c,d^{-1}):(c,d)\in Q^\times\}.
$$
Consequently for each attainable first comparison matrix $g$ all of $gC^\times$ is attainable, and each first matrix has exactly $|Q^\times|$ lifts. The number of actual comparisons in one such class is
$$
                         F=|C^\times|\,|Q^\times|.
$$
In particular $F$ is known with a unique arithmetic transcript from the source alone. No faithfulness of either projection of $P$ is needed.

## 2. How to certify one class

Record only the row-reduced linear subspace
$$
                          W=g C
$$
of matrices from the first source space to the first target space, using fixed vectorization. Its invertible matrices are precisely $g C^\times$ because the inverse of any invertible element of a unital matrix algebra belongs to the algebra by Cayley–Hamilton. Two such spaces containing a common invertible matrix are equal. Distinct ones may intersect on singular matrices.

The representative is recoverable from the space. Check closure under right multiplication by a basis of $C$. Use constructive module isomorphism on the two right $C$-modules $C,W$ in fixed bases, as in [the module calculation](Tensors.md). If there is an isomorphism take the image $g_0$ of the identity under the deterministic output. Require $g_0$ invertible and $W=g_0 C$. If $W=gC$ for an invertible $g$, any such isomorphism gives $g_0=gu$ with $uC=C$, hence $u$ a unit. Thus these checks always pass for the intended spaces. This step avoids any search for a canonical nonsingular element of an arbitrary matrix space.

Test that $g_0$ occurs as the first map by solving the simultaneous module isomorphism problem on the last two slots, fixing the first map exactly as in [Tensors, §2](Tensors.md) with the scale set to one and no pins. Use its deterministic lift $f=(g_0,f_2,f_3)$ or reject. A class containing any attainable matrix passes because the whole invertible part is attainable. All verified spaces are genuine, and the representative choice adds no ambiguity.

## 3. Proving that none were missed

Use a fixed polynomial list of presentations (slot orders, algebras $P$, budgets and tests). For a presentation let $B$ be its polynomial bound on the number of spaces. A sorted distinct list of at most $B$ verified spaces must still be proved complete. Here are three sufficient tests, usable together.

1. For each listed $W$ introduce a fresh linear functional on the quotient of the ambient matrix space by $W$. Require it to have value one on the image of the variable first map. Adjoin these equations to the ordinary comparison equations with inverse matrices. Test whether one is in the span of monomial multiples of these equations up to fixed total degree. A missing invertible first map lies outside **every** listed space and admits all these functionals at once. Evaluation would contradict the identity. The test also works on the empty list.
2. Suppose the invertible first maps are covered by a computable list of sets $a D^\times$ with given invertible $a$ and unital matrix algebras $D$ containing $C$. One always has the ambient option $a=1,D=\operatorname{End}(V_1)$ after identifying the two coordinate spaces. More selective covers can use intrinsic flags or the example below. For a member of the cover, count the listed representatives in it by testing $a^{-1}g_0\in D$. Accept completeness if this number equals $|D^\times|/|C^\times|$ for every member. Right multiplication by $C^\times$ preserves membership, so these equalities exhaust the cover. This version requires the whole cover to be attained. To allow false positives, supply instead the sorted list of **all** spaces $gC$ for $g\in aD^\times$ for each cover member, provided each index fits the polynomial budget. Check the spaces and sizes by §2 without requiring attainability. Then apply the fixed-first-map test to each and require precisely the union of passing spaces, without repeats. These auxiliary lists are unique. Cover validity must follow from the specified rule on every input where it is used.
3. Bound the number of ordinary comparisons outside the listed spaces strictly below $F$, by the [squared norm bound](Bounds.md) for example. Every omitted class contributes $F$ actual comparisons. This permits a positive upper estimate even when the true omitted count is zero.

The cover in rule 2 with a single ambient algebra works for every input on which $[\operatorname{GL}(V_1):C^\times]$ meets the budget, without a rank or exclusion hypothesis. Even in varying characteristic there is no need to choose a primitive field element or a generating set of a matrix group. If the auxiliary index exceeds budget the rule reports failure. All tests are deterministic with uniquely verified arithmetic and fixed conventions, including their failure outcomes.

## 4. A count forces every short list

**Theorem.** Define the domain by requiring that for at least one presentation the true list of attainable spaces fits its budget and passes a completeness test. On this domain a single unambiguous transcript gives $h$ and the exact count for every prescribed triple of nonzero determinants. Off the domain no transcript is accepted.

Guess a canonical nonnegative integer $H$ up to the product of the three general linear orders. For **every** presentation require $F\mid H$. If $H/F\le B$, require exactly $H/F$ sorted distinct verified spaces and run the fixed completeness checks. Otherwise require a blank entry. Require at least one successful completeness check on a supplied list.

Any passing check forces $H=h$ by §§1–3. At this value, in every supplied list the number of distinct genuine classes already exhausts the true number, whether or not that list's own completeness check works. Thus the count forces the positions of all blanks and the contents of all nonblank entries. Conversely on the domain the true count and those lists pass. This includes $h=0$, when all lists are empty but some test must still prove completeness. The input length bounds all integer lengths, and auxiliary fields and witnesses have canonical padding. This proves uniqueness on the union. It also works for presentations with unrelated values of $F$.

## 5. Determinants inside a space

Take the first supplied presentation, and sum over its spaces. Using the lift $f$ of §2 the comparisons in one space are the products
$$
                f\,(a,b^{-1},1)(1,c,d^{-1}),
        \qquad (a,b)\in P^\times,\quad(c,d)\in Q^\times .
$$
All products are comparisons. Once the first map is chosen there are exactly $|P^\times|/|C^\times|$ choices of its first factor, and for each one the second factor is forced by the full comparison. Thus this display has a known constant repetition count.

For a prescribed triple divide its entries by the corresponding determinants of $f$. Count the choices for which
$$
             (\det a,\ (\det b)^{-1}\det c,\ (\det d)^{-1})
$$
equals the result. Use the product of simple matrix factors modulo each radical as in [Tensors, §6](Tensors.md). The opposite coordinate acts on the dual by transpose and has the same determinant before inversion. On each simple factor the norm of its determinant ranges independently over $k^\times$ with uniform multiplicity. The three coordinates above are monomials in these norms, with exponents from composition multiplicities. Count the monomial equations by integer Smith form as in [Lines, §§3–4](../NegativeIsomorphismCertificates/Lines.md). Explicitly, after unimodular operations each nonzero diagonal $d$ contributes $\gcd(d,q-1)$ solutions if the transformed right side raised to $(q-1)/\gcd(d,q-1)$ is one, and none otherwise. Zero rows require identity and free variables give $q-1$ choices each. Multiply by the two uniform fiber sizes and divide by the repetition count just proved. Restore the original slot order.

In particular the transcript gives both the ordinary and determinant-one answers. Filtering on either desired answer, or on any polynomial-time test of the resulting counts, gives the common verifier on the corresponding total language with the domain condition included.

## 6. A family with large individual orbits

Over any explicit field take
$$
          X(x,y,z)=z_1 x_1^t y_1+z_2 x_2^t y_2
$$
with two blocks of equal size $d\ge2$ on each of the first two slots. Use $Y=X$, also allowing different known coordinate presentations by transporting the following cover. The two lines of minimum nonzero slice rank in the third slot are the coordinate lines. Thus every self-map preserves or exchanges the two corresponding first-slot kernels. The first matrices lie in the two cosets of the invertible block diagonal algebra, given by the identity and the block exchange. Conversely all of them occur by inverse transpose in the second slot and the corresponding permutation in the third. The full $P$ projects to exactly the block diagonal algebra, by imposing the adjoint equation separately on each coordinate slice. Thus there are just two spaces to verify by rule 2. In the same first slot the orbit of a line supported in the first block contains every line there, at least $q^{d-1}$ choices. The two-space certificate is independent of this orbit size. One can check the displayed form before using this cover, or simply use the first exclusion rule whenever it succeeds. No general recognition of hidden block coordinates is assumed.

