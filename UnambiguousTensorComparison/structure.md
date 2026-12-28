# Sylow subgroups determined by flags

Let $x,y$ be dense tensor tuples over $k=\mathbb F_q$, of characteristic $p$. Use the named spaces, dual actions and simultaneous determinant equations of the [finite-field comparison audit](../FiniteFieldTensorEPAudit/README.md). Write $H_x,H_y$ for the self-comparison groups with homogeneous determinant conditions, and $X$ for the requested comparisons. If $g\in X$, then $X=gH_x$ and $gH_xg^{-1}=H_y$. All statements include ordinary and special-linear comparison.

The result below is an exact unsigned count. Its unambiguous cases require no supplied group orders or Sylow generators. The general UP question remains open.

## 1. The count

Fix a positive integer $d$. Use either of the following regimes.

* The field size is bounded by a fixed constant and $d$ is arbitrary but fixed.
* The field is unrestricted and $d=1$.

For a $p$-subgroup $P$ and each named space $V$, let $I$ be the image on $V$ of the augmentation ideal of $k[P]$. Equivalently it is the linear span of the matrices $g-1$ for $g\in P$. Write
$$
 R_i=I^iV,\qquad L_j=\{v:I^jv=0\},\qquad R_0=V,\quad L_0=0.
$$
Inside each interval from $R_{i+1}$ up to $R_i$, in the order of increasing $j$, take
$$
                         R_{i+1}+(R_i\cap L_j).
$$
Concatenate in decreasing $i$ and discard repetitions. Denote the resulting tuple of ascending flags by $F(P)$. Its width is the maximum dimension of one successive quotient, using zero for an empty maximum.

On each side choose a $p$-subgroup $D_z\le H_z$ by a fixed polynomial procedure providing generators, $z=x,y$. The trivial subgroup is allowed. A useful choice requiring only the input is the intersection of $H_z$ with the group of upper unitriangular matrices in the named bases. The two choices need no compatibility under comparison. Let
$$
 c_z=\#\{P\in\operatorname{Syl}_p(H_z):D_z\le P\}.
$$

**Theorem 1.** A polynomial-time verifier has no accepting words if $X$ is empty. If $X$ is nonempty, let $w$ be the common width of the flags of all Sylow $p$-subgroups on either side. The number of accepting words is
$$
                \begin{cases}
                   c_x c_y & w\le d,\\
                   0 & w>d .
                \end{cases}
$$
The count also allows procedures for $D_z$ with exactly one complete computational transcript on every input.

Consequently the comparison has a UP verifier on the promise that on positive inputs $w\le d$ and each $D_z$ lies in a unique Sylow $p$-subgroup. This is an ordinary UP inclusion for any input construction guaranteeing the promise. There is no claim that the promise itself is efficiently recognizable. With $D_x=D_y=1$ it suffices that the Sylow $p$-subgroup be normal and have the stated width. The general formula for these trivial choices gives the square of the Sylow number when the width bound holds.

## 2. The flag of a subgroup

Every finite $p$-group acting on a nonzero vector space in characteristic $p$ fixes a nonzero vector. Indeed its orbits of size greater than one contribute multiples of $p$, while the number of fixed vectors includes zero and is divisible by $p$. Apply this also on successive quotients. It follows that all $g-1$ are simultaneously strictly triangular, so $I^{\dim V}=0$ for $V\ne0$. Thus the flags above are exhaustive, and $P$ acts trivially on every successive quotient since $(g-1)R_i\subseteq R_{i+1}$. Conjugating $P$ transports its flags. In particular every normalizer of $P$ preserves them.

Given generators, one can form $I$ by spanning their differences from the identity and closing under products. The identity $(gh-1)=(g-1)+(h-1)+(g-1)(h-1)$ proves equality since the group is finite and every inverse is a positive power. Dimension bounds the number of strict enlargements. Alternatively compute $R_{i+1}$ as the sum of the images of $R_i$ under the generating differences, and $L_{j+1}$ as the common inverse image of $L_j$ under these differences. All the subspaces have unique reduced echelon descriptions.

For any flags $F$ on the named spaces write $\mathcal P(F)$ for their stabilizer in the ambient product of general linear groups and $U(F)$ for the kernel on all successive quotients. On one side, suppressing the subscript $z$, put
$$
                  K=H\cap\mathcal P(F),\qquad B=H\cap U(F).
$$
In particular $B$ is a normal $p$-subgroup of $K$.

**Lemma 2.** The two tests
$$
                       F=F(B),\qquad p\nmid [K:B]
$$
select precisely the flags of Sylow $p$-subgroups of $H$, one flag per subgroup. For a passing flag, $K=N_H(B)$.

**Proof.** If $F=F(P)$ for a Sylow subgroup, then $P\le B$ and hence $P=B$. The index test follows. Conversely, for a passing flag choose a Sylow subgroup $P$ containing $B$. If $B<P$, the left action of $B$ on $P/B$ fixes a positive multiple of $p$ cosets, since it fixes the identity coset and $[P:B]$ is divisible by $p$. Those cosets are precisely $N_P(B)/B$. But $N_P(B)$ preserves $F(B)$ and so lies in $K$, contradicting the index test. Therefore $B=P$. The two normalizer inclusions follow from $F=F(B)$ and $B\triangleleft K$. The recovery of $P$ as $H\cap U(F)$ proves injectivity. $\square$

This local test differs from verifying that a proposed $p$-subgroup is maximal among subgroups acting trivially on one chosen flag. Its intrinsic flag forces every normalizing extension to enter the index test.

## 3. Comparing two given flags

We need three operations for flags of width at most $d$. Compute generators of $B$, compute $[K:B]$, and decide whether a comparison takes one specified flag to the other. There is no guess of the comparison itself. Unequal dimension sequences fail immediately.

For $d=1$ and unrestricted fields these operations follow from [Arithmetic and graded sections, Sections 1–3](../FiniteFieldTensorEPAudit/circuits.md). On every grade take an independent scalar and use the full product of the scalar fields as the graded algebra. Its units are precisely all allowed invertible maps on the grades of a flag stabilizer. The successful graded count in the homogeneous self-comparison is $[K:B]$. The strict triangular calculation retains the ordered generating lifts of $B$. For two distinct flags use the adapted basis isomorphism as the reference map and include its determinant in every right side. These procedures have one verified transcript for either answer, including arithmetic factorizations. The same strict triangular calculation provides the optional groups $D_z$ in Section 1.

Here is a separate deterministic proof for bounded $q,d$. It handles a product containing arbitrarily many nonsolvable diagonal groups, and it works when the tensor arity varies.

**Lemma 3.** Over bounded fields, comparison respecting two specified flags of bounded width is decidable in deterministic polynomial time. For self-comparison one obtains the group order and generators, including generators of the kernel on the grades.

**Proof.** Work in bases adapted to the flags. If $S,T$ are the source and target basis matrices with columns in original coordinates, the required tuple has form $T a S^{-1}$ for block upper triangular $a$. Act on $S^{-1}x$ with target $T^{-1}y$. For each determinant character $\theta$ replace the right side $\delta$ by $\delta/\theta(TS^{-1})$. Below, $x,y$ denote the adjusted data.

*Keeping generating lists small.* The ambient block upper triangular group has a descending chain ending in the identity with polynomially many levels of bounded index. Require the diagonal blocks to be identity one at a time. On the resulting unitriangular group require the remaining entries to be zero in order of increasing distance above the diagonal, skipping positions already forced to be zero. Each next entry is additive when earlier entries vanish, by matrix multiplication. Thus at each step a coset label inside the preceding group is a diagonal block or a field entry. Start with the generators consisting of the small diagonal block groups and elementary additions across strict upper blocks. The elementary additions generate the kernel by elimination.

For clarity, any list of generators in this ambient group can be compressed after each step as follows. Write the chain as $T_0>\cdots>T_m=1$, omitting trivial steps. For the sought subgroup store lists $A_i\subset T_i$ of representatives for distinct cosets $aT_{i+1}$, initially just the identity. To insert an element in $T_i$, strip its representative by multiplication by $a^{-1}$ on the left, then proceed to the next level. At a missing label store the residue and stop. Insert every given generator. Repeat the following check until no list grows. At level $i$, for each $a\in A_i$ and $s$ in the union of the lists at levels $j\ge i$ and their inverses, insert $sa$ starting at $i$.

All representatives belong to the original subgroup. Write $J_i$ for the group generated by the lists at levels $j\ge i$, with $J_m=1$. When the checks pass, the union $A_iJ_{i+1}$ contains the identity and is closed under left multiplication by every generator and inverse for $J_i$, by the successful stripping. Hence it equals $J_i$. The cosets are disjoint. Moreover $J_0$ contains the input generators by their insertions. This proves correctness, gives the order as $\prod_i|A_i|$ and bounds the stored list by the sum of the indices. Each growing pass fills at least one new place. Matrix arithmetic therefore suffices in polynomial time.

*Small group images.* For a homomorphism $\rho$ with polynomially many image elements, list the image and one lift of each element by traversal from the identity using generators and inverses. This also generates its kernel. If $t_c$ lifts $c$ with $t_1=1$, use
$$
                        t_{\rho(s)c}^{-1}s t_c
$$
for generator letters $s$ and image elements $c$. Substitution along a word telescopes for an element of the kernel. Compress the resulting list before another step. This treats the determinant characters successively. Maintain a representative $r$ with remaining candidates $rJ$. To enforce $\theta(ra)=\delta$ for $a\in J$, find a lift of $\delta/\theta(r)$ in the image of $J$, right multiply $r$ by that lift and replace $J$ by the kernel. An absent value proves infeasibility.

*Data levels.* In each tensor table take the direct summands obtained by specifying a grade in every slot. Use reverse flag order for primal grades and the opposite order for dual grades, assigning levels from zero. The strict upper blocks send a component only to strictly higher total levels, since the contragredient matrices are lower block triangular. The diagonal action preserves every summand. Order the summands by increasing total level, resolving ties in a fixed order. Earlier output coordinates depend only on earlier input coordinates. For summand $j$ the diagonal action $M_j$ is a representation of the whole parabolic. Its image has polynomial size. Indeed if $b$ chosen slots have dimension at least two, the summand has dimension at least $2^b$. With $C=\max_{a\le d}|\mathrm{GL}_a(k)|$, the image size is at most $(q-1)C^b$, since all one-dimensional factors together act by a single scalar. The dimensions of all summands add to the dense input dimension. This also covers repeated slots and duals. Skip zero-dimensional tables and test fixed scalars directly.

*One summand.* Suppose that $rJ$ consists precisely of the solutions through the preceding summands. Then $J$ fixes $x$ through those summands. For $a\in J$ let
$$
  f(a)=(ax-x)_j,\qquad v=(r^{-1}y-x)_j.
$$
The next condition is $f(a)=v$, and triangularity gives
$$
                   f(ab)=f(a)+M_j(a)f(b).
$$
List the image of $M_j|_J$ with lifts and find generators of $N=\ker(M_j|_J)$. On $N$, $f$ is additive. Compute its image over $\mathbb F_p$ by taking the span of generator images. To lift any vector in this span, express it in these images and multiply the corresponding powers in a fixed order. Compute $N_0=\ker(f|_N)$ by imposing one prime-field coordinate at a time using the small image procedure.

Each element of $J$ has form $n t_c$, $n\in N$. Hence the image above $c$ is $f(t_c)+f(N)$. Testing these translates and lifting gives an element $a_0$ with displacement $v$ if there is one. The subgroup $J'=\{a\in J:f(a)=0\}$ is generated by $N_0$ and one zero-displacement lift over each feasible $c$ for displacement zero. Indeed two such lifts over the same $c$ differ on the left by a member of $N_0$. The cocycle identity gives the new solution set $ra_0J'$. Compress and continue. An empty step rejects.

This proves the comparison claim. In a self-comparison one may keep $r=1$ throughout. Finally impose identity on each diagonal block by the small image procedure to obtain the kernel and its order. All procedures use polynomially many steps and fixed choices. $\square$

## 4. Proof of the count and consequences

Guess a pair of flags of width at most $d$, using one reduced echelon encoding per subspace and strict inclusions, with canonical lengths and padding. On each side perform the tests of Lemma 2 and require $D_z\le B$ by checking its generators on the successive quotients. Require a successful comparison respecting the two flags by Section 3.

If $X$ is empty the last test always fails. Otherwise, for any two Sylow subgroups $P,Q$ on the respective sides and any $g\in X$, the subgroup $gPg^{-1}$ is conjugate to $Q$ in $H_y$. Left multiplying $g$ by that conjugating element gives a comparison carrying $F(P)$ to $F(Q)$. In particular all widths agree. This argument imposes no condition on the image of $D_x$. When the width bound holds every pair counted by $c_xc_y$ passes and Lemma 2 excludes all other pairs. A successful flag comparison contributes exactly one word by Section 3. This proves Theorem 1.

**Cyclic Sylow subgroups.** If $P=\langle u\rangle$ is cyclic, put $N=u-1$ on a named space. Then $R_i=N^iV$ and $L_j=\ker N^j$. A Jordan block of length $a$ contributes one dimension in $R_i/R_{i+1}$ for $i<a$, first reached at $j=a-i$. Thus the width on that space is the largest multiplicity of an equal Jordan length. In particular a normal cyclic Sylow subgroup with pairwise distinct Jordan lengths on each named space gives unambiguous comparison over arbitrary finite fields. There is no bound on the number of distinct lengths. Using only the successive images would give width equal to the number of blocks.

**Many Sylow subgroups.** If $H_z$ is the full general linear group on one space, its upper unitriangular subgroup is itself Sylow, so $c_z=1$ for the indicated choice of $D_z$. The powers of its augmentation ideal give a complete flag. This checks that the uniqueness condition can hold even when the number of Sylow subgroups is large.

**A second use of the section procedure.** Suppose a fixed polynomial procedure on the source supplies a width-$d$ flag $F$ preserved by $H_x$ on positive instances. Guess only its target flag and apply Section 3. All comparisons carry $F$ to the same flag, so exactly one guess passes on positives. This criterion needs no Sylow hypothesis.

**Boundary.** If $H_x$ has order prime to $p$, the Sylow flag above has one full layer on each nonzero space. Large such layers are outside Theorem 1, even for rigid inputs. Also the numbers $c_z$ need not equal one. For example, over $\mathbb F_2$ let $V$ have basis $e_1,e_2,e_3$ and take as source and target the projection $A$ onto $\langle e_2,e_3\rangle$ along $\langle e_1+e_3\rangle$ in $V\otimes V^*$. Its centralizer is $\mathrm{GL}_2(2)$ on the plane, with three Sylow $2$-subgroups. An upper unitriangular element of the centralizer fixes $e_1$ and $e_1+e_3$, hence $e_3$, and it fixes $e_2$ since it preserves the plane. Thus even with the indicated unitriangular intersections both $D_z$ are trivial and the count is nine, although each Sylow has distinct Jordan lengths $2,1$ and the width is one. A signed calculation of the number of subgroups does not select one of the nine words.

## 5. Obtaining a Sylow subgroup by successive extensions

There is a checkable case in which even the flag guesses disappear. Begin separately on each side with an input-derived $p$-subgroup $D$ such as the unitriangular intersection in Section 1. Form $F(D)$. If the width exceeds $d$, report that the procedure is inconclusive. Otherwise compute a Sylow $p$-subgroup $S$ of $K=H\cap\mathcal P(F(D))$ as follows.

For width one take $S=H\cap U(F(D))$, since every quotient action is scalar of order prime to $p$. For bounded fields and bounded width start with $K$ given by Lemma 3. At each diagonal block take the image of the current group, choose a Sylow $p$-subgroup of this bounded image by exhaustive search in fixed order, and replace the current group by its inverse image. Use the kernel generators and the lifts of the chosen image subgroup, compressing as in Lemma 3. Each restriction has index prime to $p$. In the final group every diagonal image is a $p$-group, as is the kernel on all blocks. Thus the final group is a Sylow subgroup of $K$.

The normal $p$-subgroup $H\cap U(F(D))$ of $K$ contains $D$ and lies in $S$. If $S>D$, replace $D$ by $S$ and repeat. Each such replacement at least doubles the order, so the number of stages is polynomial in the input length. If $S=D$, then $D$ is Sylow in $H$. Indeed a larger containing $p$-group would supply a strictly larger normalizer of $D$ inside $K$, by the same fixed-coset argument as in Lemma 2.

On success on both sides, compare the two final flags directly. The Sylow conjugacy argument of Section 4 proves that this loses no solution. The procedure need not find the same flags under changes of basis. Only the success of the successive width tests is needed. In particular the total language of positive comparisons for which both procedures succeed is in deterministic polynomial time in the bounded-field regime and in $\mathsf{UP}\cap\mathsf{coUP}$ in the width-one regime. For the latter statement use the unique complete arithmetic transcript for either output, including an inconclusive width test. This conclusion assumes that the initial groups are computed deterministically in the bounded-field regime, and deterministically or by such unique transcripts in the width-one regime. An inconclusive test gives no negative conclusion about unrestricted comparison.
