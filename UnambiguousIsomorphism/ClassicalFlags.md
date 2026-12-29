# Unambiguous tensor comparison using symplectic and unitary flags

Let $k=\mathbb F_q$ be fixed, of characteristic $p$. As in [Sylow modes](SylowModes.md), work with a fixed number of named spaces and polynomially many vectors and subspaces in tensor products of bounded arity, allowing duals. Denote the automorphism group by $H\le\prod_i\operatorname{GL}(V_i)$. Ordinary isomorphism of a concise bilinear map $T:X\times Y\to Z$ uses just the two spaces $X,Y$ and the kernel of the linearization in $X\otimes Y$. The action on $Z$ is then forced. Input length $n$ includes the dimensions, with size conventions unchanged by isomorphism.

We give a **total UP criterion** using the Sylow $p$-subgroups of the projected groups on the named spaces. It includes the condition measured on invariant intervals in [Sylow modes](SylowModes.md), and also applies to natural symplectic and special unitary groups of unbounded rank. The projected groups and their possible forms and flags are all unknown.

Here is a family covered by the criterion. Use either the identity $\sigma$ of $k$, or its involution of order two when available. Write $A^*=\bar A^t$ using this choice. For a flag $F$ in a space of dimension $r$ put $U(F)$ equal to the group preserving $F$ and acting identically on its successive quotients. On two blocks of length $r$ put
$$
  \mathcal U_\sigma(F)=
   \left\{
   \begin{pmatrix} C&0\\0&C^{-*}\end{pmatrix}
   \begin{pmatrix} 1&A\\0&1\end{pmatrix}
           : C\in U(F),\quad A=A^*
   \right\}.
$$
These are strict unipotent radicals for symplectic or unitary flags through a maximal totally isotropic space, for the form $\omega((x,y),(u,v))=x^*v-y^*u$.

Fix a bound $b$ on the jumps of $F$. The new criterion includes **every** input for which each projection contains some conjugate of $\mathcal U_\sigma(F)$, with the flag, dimensions and type allowed to differ across projections. Even the ambient projection need not preserve the form. One can mix these projections with the linear cases of [Sylow modes](SylowModes.md). The proof also covers a logarithmic total cost of exceptional larger steps.

## 1. The criterion

Fix $\lambda\ge1$ an integer and $c=c(n)$ a polynomial-time computable nonnegative integer of size $O(\log(n+2))$. Use
$$
 a=9(5+[k: \mathbb F_p])^2,\qquad
 b_0=\lambda+1+\lceil\sqrt{2c}\rceil,\qquad
 D=a\lambda+\lceil\sqrt{a(c+1)}\rceil+3b_0+14,\qquad B=D^2+1.
$$
In particular $D^2=O(\log(n+2))$. For flags use increasing subspaces, including both endpoints. The socle flag of a $p$-group is obtained from zero by repeatedly taking the full fixed space on the quotient. Call a flag with jumps $d_j$ admissible if
$$
                    \sum_{j: d_j\ge8\lambda+4} d_j^2
                          \le32(c+B).                            \tag{1}
$$

Let $S$ be a Sylow $p$-subgroup of $H$ and $P_i$ its projection on $V_i$. An interval of $P_i$ means a subquotient $W/U$ with $U<W$ invariant. In each interval of dimension $m>D$ test the following alternatives on the image $P$ of $P_i$ there. Use $V$ for the interval space.

1. The deficiency $\binom m2-\log_q|P|$ is at most $\lambda m+c$.
2. On $V$ or its dual there is a nonzero vector $v$ in an invariant subspace of dimension at most $b_0$ with the following property. The space of covectors $\phi$ satisfying
$$
                \phi(v)=0,\qquad 1+s v\phi\in P
                          \quad\text{for every }s\in k
$$
has codimension less than $m/3$ in the full dual of the space being used. Use the contragredient action for the dual test.
3. The dimension is even and $P$ contains some Siegel radical as in [Opposite radicals](OppositeRadicals.md), for one of the allowed $\sigma$. This is the group of upper shears by all self-adjoint blocks in some two-block coordinates.

Require at least one success on every such interval. Additionally construct the following list of subgroups of $S$ and require (1) on the socle flags of all their projections in the original named spaces.

* Include $S$.
* On each interval of dimension $m\le D$ include the kernel on $S$ of the action there.
* On each larger interval for which the projected group has a unique invariant complete flag, use this flag in a triangular basis. For each adjacent pair of positions include the kernel on $S$ of the corresponding first-superdiagonal entry.

All these groups $R$ are normal in $S$ with index at most $q^B$, because the entry in the last case is additive. The tests are invariant under conjugacy. Whether the complete flag of a $p$-group is unique can be tested by whether its socle flag already has all jumps one. Indeed if a fixed space at any such stage has dimension greater than one, distinct invariant lines can be extended to distinct complete flags. The zero-entry kernels are independent of the adapted basis.

**Theorem.** The conjunction of the stated requirements belongs to UP. Its conjunction with comparison to an arbitrary target is also in UP, as is nonisomorphism under the requirements on both sides. The unique successful recognition supplies generators and order of the entire automorphism group, and the positive tensor comparison case supplies all determinant counts. One may additionally impose prescribed determinants in the tensor problem.

### Polynomial tests given $S$

A direct sum of two nonzero invariant spaces of equal dimension $d$ cannot occur as an interval with $2d>D$. In the first alternative its deficiency would be at least $d^2$ by the two projected orders. In the second, a nonzero rank-one difference from the identity respecting the two summands must be supported in one summand only, so the corresponding codimension is at least $d$. In the third alternative every invariant subspace is comparable with the distinguished half-space of the radical, by [Opposite radicals](OppositeRadicals.md), Section 5. In particular it cannot have two complementary invariant half-spaces. Also a trivial interval has dimension at most $D$, directly from the alternatives.

The invariant-subspace count of [Sylow modes](SylowModes.md), Section 1, now applies with $D$ in place of $D_0$. For an invariant $h$-space and the fixed prefix of dimension $h$, the quotient of their sum by their intersection is a split interval of the indicated type. Thus the codimension of their intersection in either is at most $D$. The intersection and the image modulo the prefix can be listed by at most $D$ successive invariant hyperplanes or lines respectively, since every trivial subquotient has dimension at most $D$. Each step has at most $q^D$ choices and there are at most $q^{D^2}$ complementary graphs. This gives at most $(\dim V_i+1)(D+1)q^{3D^2}$ invariant spaces. List them by adjoining lines in fixed spaces of quotients, rejecting overflows, including a fixed space of dimension exceeding $D$.

For the second alternative the invariant spaces on an interval, and also those on its dual by annihilators, are available from this list. Try all vectors of the indicated small spaces. For a given $v$, first fix it, then take the kernel on the quotient by its line. This gives exactly the group of shears at $v$. The largest $k$-space of their covectors is found by intersecting the nonzero scalar translates. These are polynomial unitriangular operations, as are image orders and the kernels in the list. For the third alternative use the polynomial test in [Opposite radicals](OppositeRadicals.md), Section 5, which works in characteristic two as well. Thus no choices of witnesses for the alternatives enter the certificate.

## 2. The possible large simple factors of a module

Let $S\le L\le H$ and take an irreducible section of dimension $m>D$ in a composition series of one named space as an $L$-module. Write $G$ for the group induced by $L$ and $P$ for the image of $S$, which is Sylow in $G$.

The first alternative forces $\operatorname{SL}_m(k)\le G$ by [Sylow modes](SylowModes.md), Section 2, since $m^2>a(\lambda m+c+1)$. The second also forces this inclusion by the transvection-center argument in that section applied to the representation or its dual. The third forces the same inclusion or
$$
                       J\le G\le\operatorname{Sim}(\omega)
$$
for a nondegenerate alternating or skew-Hermitian form, with $J$ its special isometry group. This is [Opposite radicals](OppositeRadicals.md), Result 1. Thus $J$ in the three possibilities will denote the special linear, symplectic or special unitary group. Every normal subgroup of $G$ is scalar or contains $J$, by the normal subgroup arguments of [Sylow modes](SylowModes.md), Section 3, and [Opposite radicals](OppositeRadicals.md), Section 4.

We record the necessary properties of Sylow subgroups and flags in these groups. Write $q_0=|k_0|$ for the unitary case. The quotient of the indicated ambient group by $J$ has order prime to $p$, by determinant and, for similitudes, multiplier. The Sylow orders in the three cases are
$$
         q^{\binom m2},\qquad q^{r^2},\qquad q_0^{\binom{2r}2}
                 \quad (m=2r\text{ in the last two cases}).
$$
They distinguish the cases where applicable.

In the first case the Sylow subgroup is full upper unitriangular in a suitable basis. In the other two cases it is the displayed $\mathcal U_\sigma(F)$ with $F$ complete. To check this directly, each $p$-subgroup of the isometry group fixes a totally isotropic flag up to dimension $r$. For the symplectic case all lines are isotropic. For the unitary case the number of isotropic lines in dimension $2s$ is
$$
            \frac{q^s+(q^s-1)q_0 q^{s-1}-1}{q-1}.
$$
Indeed for $(x,y)$ isotropic and fixed $x\ne0$, the condition on $y$ is $x^*y\in k_0$. This number of lines is prime to $p$, so a fixed line exists. In both cases continue on the orthogonal quotient by a fixed isotropic line. The quotient is again nondegenerate of dimension two less, of the same type. The full flags obtained are completed in the original space by orthogonal complements.

In a hyperbolic basis for the resulting flag, a $p$-group preserving it acts trivially on every one-dimensional grade. The isometry equations place it inside $\mathcal U_\sigma(F)$. Conversely this is a $p$-subgroup of $J$. Its order follows from counting $C$ and the self-adjoint matrices, giving the displayed formulas. The complete invariant flag is unique. Its first half-space is forced by the Siegel radical, and the actions inside that half-space and on the quotient are both full unitriangular in appropriate orders. We use the basis order
$$
                   e_1,\ldots,e_r,f_r,\ldots,f_1
$$
with $\omega(e_i,f_j)=\delta_{ij}$. Every complete flag through a maximal isotropic space and continued by orthogonal complements is realized by a hyperbolic basis by choosing dual partners as in [Opposite radicals](OppositeRadicals.md), Section 4. The special group is transitive on these flags. In the unitary case the determinant of an isometry carrying one such flag to another has norm one and can be corrected within the flag stabilizer. Indeed the diagonal pairs $(C,C^{-*})$ with $C$ diagonal give determinants $t/\bar t$, which fill the norm-one group by counting. Thus these flags are exactly the complete flags fixed by some Sylow subgroup.

## 3. Generating by flag stabilizers

We use the generation proof of [Sylow modes](SylowModes.md), Section 3, with the list in Section 1 above. The exact requirement at an irreducible section, for $S\le L\le H$, is that every normal subgroup $M$ of $G$ be generated by elements each normalizing a subgroup $A\le P$ whose preimage in $S$ is listed. For small sections use $A=1$. For a large special linear section this was proved there using elementary matrices.

For a symplectic or unitary section scalar $M$ normalizes $P$. Otherwise $M$ contains $J$. In a basis for $P$ the following transformations generate $J$.

* Take $P$ itself.
* For $1\le j<r$ use the simultaneous signed interchange of $e_j,e_{j+1}$ and the corresponding $f$ vectors, via the determinant-one two-dimensional matrix on those indices and its inverse conjugate transpose on the partners.
* Use the signed interchange of $e_r,f_r$.

Indeed these interchanges generate an element swapping all the pairs up to signs. Conjugating the Siegel radical by it gives the opposite radical. The two generate $J$ by [Opposite radicals](OppositeRadicals.md), Section 3.

Each interchange normalizes the kernel in $P$ of the corresponding first-superdiagonal entry. For $j<r$, omit dimensions $j$ and $2r-j$ from the complete flag. Within the isometry group, the strict unipotent group for the shortened flag is exactly this kernel. All other entries on its diagonal blocks are forced, since the two simple entries removed from the original flag are negative conjugates by the inverse-transpose formula. At $j=r$ just omit dimension $r$. In each case the interchange preserves the shortened flag and hence normalizes the kernel. The preimages of these kernels in $S$ were included because the invariant complete flag is unique.

Finally diagonal similitudes normalize $P$ and realize any determinant and multiplier pair occurring in $M$. First use the identity on the first half and multiplication by the multiplier on the second half, then correct the remaining determinant by a diagonal isometry as above. A realizing matrix is in $M$ because it differs from an element of $M$ by an element of $J$.

This proves the requirement for all sections. To recall the lifting argument, process the irreducible sections in succession, using the common kernel $K$ in $L$ of the earlier actions. In the current section $\rho$, write $M=\rho(K)$, $K'=K\cap\ker\rho$. Lift one of the indicated generators to $x\in K$ and let $R=S\cap\rho^{-1}(A)$. Commutators of $x$ with $R$ lie in $K$ and project into $M\cap A$. This projection is realized in $S\cap K$ since $\rho(S\cap K)=P\cap M$ by Sylow orders, hence it is realized in $R\cap K$. Therefore $xRx^{-1}\le K'R$. Now $R$ is Sylow in $K'R$, since $R\cap K'=S\cap K'$ is Sylow in $K'$. Sylow conjugacy adjusts $x$ on the left by $K'$ to normalize $R$. This generates $K$ modulo $K'$. The final kernel is a normal $p$-subgroup of $L$ and lies in $S$.

Consequently $L$ is generated by the listed normalizers. Enlarge each normalizer within $L$ to the subgroup preserving the socle flags of the corresponding projections of $R$. They still generate $L$. When $L$ is specified by imposing additional subspace stabilizations on $H$, each of these enlarged groups is obtained deterministically by [filtered transport](SylowModes.md), Section 5. Indeed by (1) we can list all actions on the large steps together at polynomial cost. On the other steps the dimensions are bounded, allowing the vector and subspace transporter of [Luks and Miyazaki](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=4) with the triangular kernel handled by successive translations.

## 4. Selecting one Sylow subgroup

Guess the socle flags of the projections of $S$ in canonical reduced coordinates. Check (1). Compute the strict kernel of these flags in $H$ and call it $S$. This is deterministic filtered transport with the identity on all grades. Require that its projected socle flags be exactly the guessed flags. Also compute the order of the full flag stabilizer in $H$, requiring its $p$-part to equal $|S|$. This forces $S$ to be Sylow, since otherwise its normalizer in a strictly larger $p$-subgroup would be larger and would stabilize the guessed flags. Conversely every Sylow subgroup meeting the stated requirements gives such a guess, since the strict kernel is a $p$-subgroup containing it. Verify all requirements of Section 1. We can now recover the whole $H$ as in Section 3.

For each named space choose a deterministic maximal chain in the complete lattice of $H$-invariant subspaces, by testing the listed invariant spaces of $P_i$ against the recovered generators. Order all the resulting simple factors of the modules deterministically. This choice uses only $H$ in the given coordinates. Refine the chains to complete flags one factor at a time. Start with $L=H$. At each step require that $S$ fixes the selected refinement, then add its stabilization as a constraint, taking inverse images in the named space. Thus we can continue to obtain generators of the current $L$ by Section 3.

On a small factor of dimension at most $D$, list the current image and choose the first complete flag with orbit size prime to $p$. This is possible by a Sylow subgroup, and matrices and flags can be listed within the bound $q^{D^2}$ up to a polynomial factor.

### A dichotomy for later factors

On a larger factor distinguish the original image $G$ of $H$ from the current image $G'$ of $L$. For the original image use the special group $J$ of Section 2. Let $K\triangleleft H$ be the common kernel of the earlier factor actions. Its image in $G$ is normal, so contains $J$ or is scalar. Since $K\le L$, the first case gives $J\le G'$.

In the second case $L/K$ acts faithfully on the earlier factors together, preserving complete flags there. Thus it has a normal Sylow $p$-subgroup, by taking strict kernels. Passing to an image preserves this property. In particular $G'$ modulo the image of $K$ has a normal Sylow $p$-subgroup. The image of $K$ is central of order prime to $p$. The preimage of that normal Sylow subgroup is the product of this central group with a Sylow $p$-subgroup of $G'$, by orders. Its Sylow subgroup is therefore unique and normal also in $G'$.

These cases can be distinguished by checking whether the current image preserves the unique complete flag of its Sylow subgroup supplied by $S$. In the second case it does by normality. In the first it cannot by irreducibility of $J$, which follows from its elementary matrices or its transvections and the spanning isotropic vectors. In the second case choose this unique flag, with orbit size one. In the first case the current image contains $J$, so we can choose a complete flag in the full orbit of Section 2.

### Intrinsic choice of a flag in the full orbit

The original type is determined by dimension and Sylow order. For special linear type take a deterministic complete flag in the fixed coordinates. Its orbit size is the number of complete flags, the product of $(q^h-1)/(q-1)$ for $1\le h\le m$.

For the other types recover the form up to scalar. Use the representation of $G'$ on all matrices of sesquilinear forms for the appropriate involution, with action $C\mapsto g^{-*} Cg^{-1}$. Find the largest invariant subspace on which generator actions commute. Start with the simultaneous kernels of the differences between the two products for each generator pair, then take the largest invariant subspace inside by successive intersections with inverse images under the generators. This space is fixed by the derived group. It contains the line of the form since $G'$ acts by similitudes, and the derived group contains $J$ by perfectness.

The space of forms fixed by $J$ is exactly that line. Indeed composing with the inverse of the matrix of the given form identifies invariant matrices with endomorphisms centralizing $J$. Such endomorphisms preserve every isotropic line, using the images of the differences of transvections from the identity. Hence they are scalar, by testing all lines in the two halves of a hyperbolic basis and the sums of corresponding basis vectors, which are isotropic for the chosen alternating or skew-Hermitian form. This proves recovery without any guess of form.

Normalize the recovered line deterministically. Even a rescaling that changes skew-Hermitian to Hermitian conventions leaves isotropic subspaces and orthogonal complements unchanged. Build an isotropic flag one line at a time in the successive orthogonal quotients and complete by orthogonal complements. The choices are deterministic in the fixed coordinates. In the unitary case one finds an isotropic line already in any two-space, by taking a radical if singular and using the norm on an orthogonal basis otherwise. Use linear algebra and the fixed field for these operations. The orbit size is the product of the numbers of isotropic lines in dimensions $2s$, $1\le s\le r$, from Section 2, using $(q^{2s}-1)/(q-1)$ in the alternating case.

### Completion of the certificate

Each chosen refinement is determined by the current group, the original group and the fixed coordinates. The abstract sequence of stabilizers is therefore independent of the guessed Sylow subgroup. Each step has index prime to $p$ by the flag orbit description. Thus throughout this abstract sequence there is a Sylow subgroup of $H$ still present, justifying the large-factor description even before considering which guess succeeds. The final stabilizer preserves complete flags in every named space and has a unique Sylow subgroup, the intersection with the strict kernels.

This is the only possible surviving $S$, and it passes all tests. Its socle flags are forced, proving uniqueness. The product of the recorded indices times the final flag stabilizer order gives $|H|$. As in [Sylow modes](SylowModes.md), Section 7, compare two successfully recognized objects by matching their selected socle flags. Every comparison can be made to do this by a target automorphism by Sylow conjugacy. The flagged comparison is deterministic by (1). Isomorphic targets of qualifying sources always qualify. This proves the stated UP assertions. For bilinear maps lift the resulting pairs to triples on the spanning values. Their determinant image is computed on the full group generators, and each attainable determinant triple on a positive pair occurs $|H|$ divided by the image size times.

## 5. Classes satisfying the criterion

The interval condition $E(P_i)\le c$ of [Sylow modes](SylowModes.md), Section 1, implies our requirements on the corresponding projection. Every interval passes the deficiency test, and all listed $R$ are normal of index at most $q^B$. Thus Section 4 there gives the stronger bound
$$
                  \sum_{j: d_j\ge4\lambda+2}d_j^2\le4(c+B)
$$
for the projected socle flags.

Next suppose a projection contains a conjugate of $\mathcal U_\sigma(F)$, where the jumps $a_l$ of $F$ satisfy
$$
                         \sum_{l: a_l>\lambda}\binom{a_l}2\le c.        \tag{2}
$$
By Sylow conjugacy the projected Sylow subgroup $P_i$ contains such a group in suitable coordinates. In particular every $a_l\le b_0$. Write $E$ for the first half-space and $E'$ for the second in these coordinates.

The Siegel radical shows every $P_i$-invariant subspace is comparable with $E$, so $E$ is invariant by a complete invariant flag. On $E$ the projected group contains $U(F)$, and on $V_i/E$ it contains the strict group for the reversed dual flag. These two flags are themselves invariant, since their terms are the unique invariant subspaces of the respective dimensions under the strict groups.

On either half the projected group satisfies $E(P)\le c$ in the notation of [Sylow modes](SylowModes.md). Indeed on any invariant interval of dimension $m$ the pointwise kernel on the lower term has image containing the strict group for the induced flag, by the shear argument. If the induced jumps are $h_l$, the loss from $\binom m2$ is at most $\sum_l\binom{h_l}2$. Jumps from original steps of size at most $\lambda$ are paid for by $\lambda m$, and those from larger steps cost at most $c$ in total over any invariant chain. Here the chain terms are all comparable to the original flag terms, so the jumps induced from any one step divide its dimension into parts. This proves the assertion and handles every interval on one side of $E$.

For any listed $R$, the projected socle flag in $V_i$ is $P_i$-invariant. Intersect it with $E$ and project it to $V_i/E$. Write $x_j,y_j$ for these two lists of jumps, allowing zeros, so $d_j=x_j+y_j$. On each of the two flags the corresponding image of $R$ acts trivially on the grades. The same simultaneous-image proof of [Sylow modes](SylowModes.md), Section 4, therefore bounds the sum of squares of the jumps at least $4\lambda+2$ in each list by $4(c+B)$. If $d_j\ge8\lambda+4$, its larger component is at least $4\lambda+2$, and $d_j^2$ is at most four times that component's square. This proves (1).

### Intervals crossing the two halves

Consider $U<E<W$ with both endpoints invariant, and put $D'=W/E\subseteq E'$ and
$$
                  L=(D')^\perp=\{z\in E : z^*y=0\text{ for all }y\in D'\}.
$$
Both $L$ and $U$ are invariant under $U(F)$, since the action on the second half in the given subgroup is contragredient with the involution.

If $L=U$, the pairing identifies $D'$ with the conjugate dual of $E/U$. In the interval the Siegel radical induces the entire corresponding Siegel radical on these two smaller spaces. Indeed the maps from $D'$ to $E/U$ are given by restriction of the self-adjoint pairing matrices to $D'$, and all self-adjoint forms on a subspace extend by a complement.

If $L$ is not contained in $U$, take $z\in L$ outside $U$ in the first term $F_a$ of $F$ strictly containing $U$. This is possible by comparability with $F_a$. The whole projected $p$-group preserves $F_a$, since on $E$ it contains $U(F)$ and $F_a$ is the unique invariant space of that dimension for $U(F)$. Thus $F_a/U$ is invariant and has dimension at most $b_0$. Every $C=1+z\phi$ with $\phi$ vanishing on $F_a$ belongs to $U(F)$, and its paired inverse conjugate transpose acts trivially on $D'$. The Siegel radical also supplies arbitrary shears into the center $z+U$ from $D'$ by taking
$$
                             A=z w^*+w z^*
$$
for varying $w$, since the second summand vanishes there. Hence the available covectors in the second alternative have codimension at most $b_0<m/3$ when $m>D$.

If $L<U$ use the dual interval. Identifying it through $\omega$ gives the interval from $W^\perp=L$ to $U^\perp$, with the optional field involution. The annihilator of $U^\perp/E$ in the first half is now $U$, which is not contained in $L$. The indicated subgroup acts in these dual coordinates as before, since it preserves $\omega$. The argument just given applies. It uses only this contained subgroup for the shears. Invariance of the small support space for the full dual $p$-group follows as before from the forced flag terms, independent of whether the whole group preserves the form. The field involution does not change the dimension or the condition of possessing all scalar multiples. This completes the proof of inclusion under (2).

## 6. Testing an additional form condition

The total test of Section 1 does not assert recognition of every possible embedding of a prescribed subgroup. One exact specialization is available. Impose in one or more modes that the projected Sylow subgroup $P_i$ **itself** preserves a form of the indicated type and in the same coordinates contains $\mathcal U_\sigma(F)$ for some $F$ satisfying (2). This additional test is polynomial given the verified Sylow subgroup.

Try the invariant half-spaces $E$ from the list in Section 1. For each, test whether $P_i$ contains all shears from the quotient into $E$ arising from some Siegel radical. Use the invertible-form test in [Opposite radicals](OppositeRadicals.md), Section 5, on the additive group of shears in $P_i$ from the quotient into the chosen $E$. If a compatible form exists, the additive shear group obtained there must be exactly a Siegel radical, since isometries acting identically on $E$ and the quotient have precisely this constraint. Check equality by orders.

Find the space of alternating or skew-Hermitian forms invariant under $P_i$ and vanishing on $E\times E$, by linear equations over $k_0$. Test whether some such form has a nonzero pairing between $E$ and a complement. In the coordinates of the detected radical the cross matrix $C$ of any such form satisfies
$$
                          AC=C^* A\qquad(A=A^*),
$$
by invariance under the shears. Taking $A=1$ makes $C$ self-adjoint and it must commute with all self-adjoint matrices. Diagonal projections and the symmetric pairs of off-diagonal matrix units force $C$ scalar. Thus any nonzero cross matrix is invertible, yielding a nondegenerate form. Choose a hyperbolic basis through $E$.

Finally in the action on $E$ find the chain of all cuts whose full shears are present as in [Sylow modes](SylowModes.md), Section 6. The cuts are comparable and include every term of any flag with its strict group contained in this action. Conversely their shears generate the strict group of their chain. Refinement can only decrease the sum on the left of (2), so test that chain. In the isometry stabilizer of $E$ the kernel on $E$ is exactly the Siegel radical, which is already present. Thus containing the required strict group on $E$ suffices to contain its full preimage $\mathcal U_\sigma(F)$. This proves the additional test.

## 7. Examples

**Ordinary tensors.** In even dimension $m=2r$ take
$$
     T(x,y)=x\wedge y\bmod k\tau,\qquad
                 \tau=\sum_{j=1}^r e_j\wedge f_j
$$
in a basis $e_1,\ldots,e_r,f_1,\ldots,f_r$ of $V$, with $r\ge2$. Here $\tau$ has rank $2r$ as an alternating matrix, so no nonzero multiple is decomposable. The map is concise and $T(x,y)=0$ exactly for dependent inputs. In particular any automorphism $(a,b)$ in the two input modes satisfies $ax\wedge bx=0$ for all $x$, so $b$ is proportional to $a$. The remaining condition is precisely that $\bigwedge^2 a$ preserve $k\tau$, equivalently that $a$ be a symplectic similitude for the inverse form. Both input projections are thus the full conformal symplectic group.

The general criterion of [Sylow modes](SylowModes.md) fails for these tensors for every fixed linear allowance $\lambda$ and logarithmic cost bound. Already the full interval has deficiency $\binom{2r}2-r^2$, quadratic in $r$. Our criterion applies by Section 5 with a complete flag on one half.

**A unitary example with a named subspace.** Over $k$ of order $q_0^2$ and in even dimension, take a nondegenerate skew-Hermitian form with matrix $A$. In $(V^*)^{\otimes(q_0+1)}$ prescribe the full inverse image of the line of the formal homogeneous polynomial
$$
                          (x^{q_0})^t A x
$$
under multiplication of linear forms. Here $x^{q_0}$ is entrywise. This uses fixed arity, and the polynomial determines its matrix because the ordered monomials $x_i^{q_0}x_j$ are distinct. Hence the stabilizer is exactly the unitary similitude group, which also satisfies Section 5 and has quadratic deficiency in the full interval.

The requirements here still exclude many groups, for example projections with a trivial Sylow subgroup in unbounded dimension relative to the cutoff. They do not decide unrestricted tensor isomorphism in UP.
