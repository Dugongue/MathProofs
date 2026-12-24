[Proof index](README.md) · [Sources](Sources.md)

# Canonizing a subspace under commuting units

## The letter theorem

Let $`H\le S_s`$ be given by generators and $`V`$ be an $`m`$-dimensional space over an explicit finite field $`F`$ of characteristic $`p`$. Let $`\rho`$ be a projective right action specified by matrix lifts on generators. Let $`A,B\le\operatorname{End}_F(V)`$ be unital algebras given by bases. They commute elementwise with each other and the lifts. The explicit size $`N`$ charges $`p`$ and $`s`$ by value.

**Theorem.** In deterministic time $`2^{O(s)}N^{O(1)}`$ one can choose a canonical vector in

```math
              \{x\rho(h)ab:h\in H,\ a\in A^\times,\ b\in B^\times\}
```

and return all attaining labels as a coset. One can recover the units over any specified successful label. The constants are absolute.

**Subspace consequence.** For a unital algebra $`C`$ commuting with the lifts, this canonizes a subspace $`U`$ under $`U\mapsto U\rho(h)c`$ with $`c\in C^\times`$, with all attaining labels. For $`r=\dim U>0`$, use a basis matrix with $`r`$ rows as the vector, with right multiplication by $`C`$ and left multiplication by the full matrix algebra of degree $`r`$ using opposite multiplication. Right multiplication by the lifts commutes with both. Take the row space of the canonical matrix. Every label attaining this space admits a basis change to the canonical matrix. This dimension enlargement occurs once. Zero is immediate.

The proof uses the algebraic results and counting lemmas of YCL, Chapters 13–16, and the accompanying [path](Paths.md) and [synchronization](Synchronization.md) arguments. We distinguish fixed models from input-dependent maps to them, including at tests where all labels succeed.

## Unit models

A canonical image belongs to the orbit and is constant on it. Use fixed bases, field encodings and orders from the action data. For a computed subgroup use a fixed list of generators, for instance least representatives on the basic orbits of a fixed ordered base, obtained by successive point constraints. Use reduced bases of linear spaces. When lifts are given only modulo $`D^\times`$ for a unital algebra $`D`$, the linear space $`Dv`$ of an invertible representative $`v`$ is independent of that representative. Choose a deterministic free generator of this rank-one left $`D`$-module by module isomorphism. It belongs to $`D^\times v`$ since an element generating $`D`$ as a left ideal is a unit. This also works for right cosets and for a fixed semilinear type after a fixed field identification. In particular selecting new witnesses from canonical data need not depend on earlier choices.

To canonize a subspace $`Z`$ under $`A^\times`$, use the three tagged summands $`A,V,Z`$ with their projections, maps of left multiplication on $`A`$, evaluation $`a\mapsto va`$ from $`A`$ to $`V`$ for each basis vector $`v`$, and the inclusion of $`Z`$. Extend these maps by zero. Simultaneous intertwiners on the first two summands act by right multiplication by the same unit, by evaluating at $`1`$. The inclusion records exactly the subspace. Canonize the matrix tuple by Qiao and Sun, Corollary 1.2. Use deterministic finite-field factorization and matrix algebra structure from YCL, Proposition 5.16, for the randomized primitives of Qiao and Sun, Theorems 3.2 and 3.4, since $`p`$ is charged by value. Identify the first two canonical summands with the fixed model by deterministic module isomorphism of the fixed maps, ignoring the inclusion. The image of the inclusion in those coordinates is a canonical subspace. YCL, Proposition 6.32, gives a correcting unit.

For two units canonize $`xB`$ under $`A^\times`$. The resulting space $`Z`$ is cyclic over $`B`$. To choose a generator, pass to $`Z/Z\operatorname{rad} B`$ and matrix coordinates on the semisimple quotient. In a full matrix factor of degree $`n`$ over its center the top has at most $`n`$ copies of the natural row module, since it is cyclic. Identify copies by matrix units and echelon bases. In $`j`$ copies use the first $`j`$ distinct standard rows for the entries of one generator. Their simultaneous products realize all $`j`$-tuples of rows. Combine the factors and take a fixed linear lift, which generates by nilpotence of the radical. YCL (6.48) shows that two cyclic generators differ by a unit. This proves polynomial canonical choice for the two-unit orbit. YCL, Lemma 13.2, gives correcting units for each specified successful label.

## Equivariant restrictions and moving rows

Write $`x^h`$ for an input moved by a lift, up to units. A proper restriction is a nonempty coset $`R(x)`$ of moves with

```math
                    R(x^g)=g^{-1}R(x),\qquad R(x)^{-1}R(x)<H.
```

An identity-label unit change leaves $`R`$ unchanged. Choose $`a\in R(x)`$ and continue on $`x^a`$ under $`R(x)^{-1}R(x)`$. Choices of $`a`$ leave one orbit. The source stabilizer preserves $`R(x)`$ on the left. Hence every label attaining the final image belongs to $`R(x)`$, and prepending $`a`$ to the answer recovers all of them. If all labels stabilize the unit orbit use the unit model and return all labels. For an independently chosen subgroup $`L\le H`$ try all $`rL`$, canonize the moved inputs under the same $`L`$ and keep the least image and every attaining piece, with $`r`$ prepended. Their union is the full coset. These two operations have different costs.

**Orbit-table rule.** Consider a transitive set of $`t`$ rows with fixed transitions acting genuinely on the objects modulo local units. Test every generator at every row with fresh local units. Fullness of the entire orbit is invariant. If full, the unit model at every row is common to all inputs in the orbit, by composing generator matches. Choose these models independently using the preceding construction and keep the maps from them to the input. Compute model algebras and arrows from the models themselves. A row occurring twice can have two different identifications.

If not full, move each entry to one fixed reference row. Canonize it there under the row stabilizer and recover all attaining labels. This gives an orbit name and a coset to its model. Equal names have the same model stabilizer, and changing the first transport to the reference row differs by a stabilizer element there. This is the atom presentation of Tables, Definitions 1.2–1.3. Use the table procedure on the original $`s`$ letters, Mixed, Lemma 2.6, costing $`2^{O(s)}`$ times a polynomial in the explicit records. It uses the stored cosets, with no further recursive calls for the entries. Since a generator failed, the result is a proper label restriction. For $`t=1`$ a single proper restriction on the non-full problem suffices. When several row orbits are possible use a fixed order on the orbits and test fullness of each whole orbit. The first failed generator or row is never singled out as an invariant.

When a stabilizer requires normalization before conversion to an ordinary problem, try cosets of the normalized subgroup, moving the input first. Compare results using the fixed unit models in the original row coordinates. A change of lift by coefficient units leaves these models unchanged. This implements the translated requests of YCL, Section 13.4. Charge the normalization at the same degree to its persistent forest.

## Independent sides

Use YCL, Proposition 13.10, with $`\delta=1/12`$ to normalize the group. Consider one normalized branch. Zero and the case of scalar lifts are immediate. Otherwise use the two candidate partitions of YCL, Proposition 14.23, on disjoint parts of sizes in $`[s/3,2s/3]`$. For $`H=X\times Y`$ put

```math
     D=\langle A,\rho(X)\rangle_F,\quad E=\langle B,\rho(Y)\rangle_F,
     \qquad P=\rho_X(\sigma)a,\quad Q=\rho_Y(\tau)b .
```

The algebras commute since opposite lifts commute by perfection. Choose the first candidate for which $`\dim(xE\cap xD)<m`$. Existence is the strict-split argument of Proposition 14.23. The dimensions are invariant since $`xE`$ moves by $`P`$, $`xD`$ by $`Q`$ and both move by $`PQ`$ as subspaces.

Test $`xE`$ modulo $`A^\times`$ under $`X`$ and $`xD`$ modulo $`B^\times`$ under $`Y`$. Generator tests are specified two-unit comparisons by cyclicity. At a non-full test request a restriction on the corresponding problem $`(A,E)`$ or $`(B,D)`$ on that side in the original dimension, and pull it back. If both are full, choose the canonical subspaces under their respective unit groups and move the input by the two correcting units over the identity label. Each leaves the opposite space unchanged. We now have fixed $`U=xE`$ and $`T=xD`$.

Choose generators $`z_U,z_T`$ of $`U,T`$ over $`E,D`$ respectively using the cyclic construction. Find $`e\in E^\times,d\in D^\times`$ with $`z_Ue=z_Td`$ by the specified two-unit test, using commutation of $`D,E`$. Existence follows from the common generator $`x`$. Take a deterministic common generator $`o`$ from the fixed data alone. Apply YCL, Lemma 14.17, with $`o`$ as source. Thus

```math
   M_0=T\cap U,\quad D_*=\{d\in D:Ud\subseteq U\},\quad
                  E_*=\{e\in E:Te\subseteq T\}.
```

Evaluation at $`o`$ maps $`D_*`$ onto $`M_0`$ as an algebra and $`E_*`$ onto its opposite. Multiplication is $`(od_1)(od_2)=od_1d_2`$. The respective actions are right and left multiplication. A common generator is a unit in $`M_0`$ by Lemma 14.17, and each unit generates both spaces by unit lifting. In particular the variable input is invertible.

Retain physical right lifts $`P`$ preserving $`U`$ and left lifts $`Q`$ preserving $`T`$, independently. Every comparison of normalized inputs has these properties. Write $`p_0=oP`$ and $`q_0=oQ`$. The action on the intersection is $`z\mapsto q_0 z p_0`$. Both sides still project onto all labels.

## A history with a common origin

Keep a unital subalgebra $`M\le M_0`$ and $`w\in M_0^\times`$, initially $`M_0,o`$. The physical vector is $`wu`$ with $`u\in M^\times`$. Keep precisely the original right and left lifts satisfying

```math
                  p=p_0\in M^\times,\qquad
                  q=w^{-1}q_0w\in M^\times .
```

They act by $`u\mapsto qup`$ and multiply in the order $`(p,q)(p',q')=(pp',q'q)`$. Each side projects onto all its labels and the sets are independent. Kernel image algebras $`A_M,B_M`$ are obtained by intersecting the initial kernel algebras with $`M`$, conjugating the left one by $`w`$ first. Their units are the full kernel images by the unit-lifting argument of YCL, Lemmas 13.4 and 14.19. The history must keep all exact matches between the current normalized inputs. It can forget earlier auxiliary filters whenever the two displayed membership tests already keep all such matches. This is safe because every newly admitted move is an original physical move.

**One-sided projection.** For a fixed unital subalgebra $`L\le M`$, suppose all exact matches at the current stage have $`p\in L^\times`$. Then

```math
                            u'L=q u L
```

for those matches. Test the orbit of $`uL`$ under the left side, modulo left kernel units. The test is performed in the initial $`V`$, on the letters of $`Y`$ only. Pull $`L`$ back to a unital algebra $`\widetilde L\le D_*`$ by evaluation at $`o`$. Use the two-unit problem on $`wu`$ with $`B,\widetilde L`$ and the original lifts of $`Y`$. In fact for two current normalized vectors $`wu,wu'`$,

```math
       (wu)Q t=wu',\quad t\in\widetilde L^\times
       \quad\Longleftrightarrow\quad
       q u L = u'L
```

where the right side requires a retained $`Q`$ and the left side quantifies over $`t`$. To verify the nontrivial direction, $`(wu)Q=wu't^{-1}`$ as vectors. Its $`D`$-space is $`T`$, since $`wu'`$ is a unit in $`M_0`$ and $`t`$ is a unit of $`D`$. Thus $`Q`$ preserves $`T`$ and its evaluation acts by left multiplication. The formula forces $`q=u'l^{-1}u^{-1}\in M^\times`$ where $`l=ot`$. Conversely equality of the right ideals here gives a unit of $`L`$ as the ratio of their invertible generators, and that unit lifts. The mirrored statement for $`Lu`$ uses $`X`$, $`A`$ and the preimage of $`wLw^{-1}`$ in $`E_*`$. These are the pullbacks of YCL, Lemma 14.20, expressed in a fixed physical space.

At a non-full test request just one restriction on this smaller side. It pulls back to a proper restriction on $`H`$ because every actual comparison of normalized inputs satisfies the indicated orbit identity. At a full test the orbit of the subspace under the label group is already its kernel orbit. Choose an actual canonical subspace $`Z`$ under the left kernel units, on the regular space of $`M`$, and change the input by a correcting left unit over the identity. Every exact comparison after this change still has $`p\in L^\times`$, since the changed maps were on the left only. Choose a deterministic right $`L`$-module generator $`v`$ of $`Z`$ by isomorphism with $`L`$. It is invertible since $`Z=uL`$ for an invertible generator. The new history has

```math
                   w'=wv,\qquad M'=L,\qquad u'=v^{-1}u .
```

Indeed the left images now satisfy $`q\in vL^\times v^{-1}`$ by the common subspace condition. These requirements project onto all left labels by fullness. For the right labels we use this cut only when there already exists a retained right lift in $`L^\times`$ over each. Thus the two independent conditions keep every comparison and have full projections.

For the mirrored cut $`q\in L^\times`$ canonize $`Lu`$ on the right. With $`Lu=Lv`$, choose $`w'=wv`$, $`M'=v^{-1}Lv`$ and $`u'=v^{-1}u`$. In both cases the projected labels in the new history have generator lifts obtained by the specified tests. A common cut where both images belong to $`L^\times`$ and $`u\in L^\times`$ simply replaces $`M`$ by $`L`$.

**Restoring both spans.** Compute the unital algebras

```math
             D_1=\sum_{\sigma\in X} A_Mp_\sigma,\qquad
             E_1=\sum_{\tau\in Y} q_\tau B_M
```

from kernel algebras and selected generator lifts, as in YCL, Proposition 14.21. The kernel algebras must be included in full even when their units do not span them. If both equal $`M`$, call the history spanning. Otherwise use both one-sided tests on $`uD_1,E_1u`$, respectively. Both hypotheses hold for every retained lift. A non-full test terminates with one smaller restriction. At full tests canonize the two spaces by independent left and right kernel units. These changes preserve the opposite spaces. Write $`Z_R=uD_1,Z_L=E_1u`$ for the common results.

Choose a fixed common generator $`v`$ by first taking generators separately by regular module isomorphism and then equating them with two commuting units, now by left and right multiplication on $`M`$. Put

```math
             M'=D_1\cap v^{-1}E_1v,\qquad w'=wv,\qquad u'=v^{-1}u .
```

An exact comparison has $`p\in D_1^\times`$ and preserves $`E_1v`$ by right multiplication, so $`p\in (M')^\times`$. Likewise $`v^{-1}qv\in(M')^\times`$. Conversely these requirements give precisely the independent retained lifts stabilizing the two aligned spaces. Both project fully by the two tests. The new input is invertible in $`M'`$ by inverse closure. The dimension has decreased. Repeat until spanning. This argument allows the origin to change even when the left and right spans have equal dimension but differ as subspaces.

## Semisimple systems

We use the setting of YCL, Definitions 14.25 and 15.25. A finite-dimensional algebra $`W`$ carries subalgebras $`D_A,D_B`$ which are products of full matrix algebras over finite extensions of $`F`$. Label lifts $`p_h,r_h`$ normalize them and multiply modulo the respective units. On a charged subspace $`V'\le W`$ the action is

```math
                  z\longmapsto R^{-1}zP,\qquad
        P=a p_h,\quad R=b r_h,\quad
        a\in D_A^\times,\quad b\in D_B^\times .
```

The space is stable under these coefficient algebras on the corresponding sides and under the indicated label actions. Write $`m'=\dim_F V'\ge\max(\dim_F D_A,\dim_F D_B)`$. The normalized group has a presentation on three disjoint parts of sizes in $`[s/4,s/2]`$ with large alternating series, as in YCL, Proposition 16.9. This presentation need not agree with the independent split. The two systems may both depend on the entire label.

We need one of three conclusions. Fullness means that every label fixes the unit orbit of $`z`$. A proper label restriction is as above. A **side restriction**, say on the right, gives a fixed subgroup of the pairs $`(h,P)`$ projecting onto $`H`$ with kernel the units of a proper unital subalgebra of $`D_A`$. It provides an identity-label change of the input to make every comparison of normalized inputs use that subgroup on the right. The same statement holds on the left. In particular the subgroup, its kernel algebra and the lift cosets are common in the new frame. For the word-based representation of side restrictions we use the return to physical pairs in YCL, Lemma 15.31, and the corresponding argument in [Synchronization](Synchronization.md).

The recursive budgets are those of YCL, Definition 15.26. In the following list dimensions include the degree of field extension over the current field.

- (a) One terminating non-full restriction on the same group in dimension at most $`m'`$.
- (b) On an orbit of length $`t\ge2`$, at most $`t^2`$ entries over row stabilizers, each convertible on normalized translates in dimension at most $`m'/\sqrt t`$.
- (c) For a single $`b\ge 2^{Cs}`$ at most $`b^3`$ entries in dimension at most $`m'/b^{1/16}`$.
- (d) At most $`2^{O(s)}`$ entries on at most $`3s/4`$ letters in dimension at most $`2^{O(s)}m'`$.

Only the proper label restriction can make recursive requests. It uses at most one family.

**Individual rectangles.** Decompose using primitive central idempotents $`e_i`$ of $`D_A`$ and $`f_j`$ of $`D_B`$. Test the tuple of $`z_{ji}=f_j z e_i`$ on each orbit with independent units at each rectangle. The transition maps compose on the unit orbits by the two lift systems. On an orbit of size $`t`$ the dimension of a rectangle $`f_j V'e_i`$ is at most $`m'/t`$ by directness and transport. At failure use the orbit-table rule. On a normalized subgroup fixing both indices, perfection kills the field motions. Centralize both matrix algebras by inner corrections and adjust the lifts to have sign discrepancies by YCL, Lemma 14.24 and Proposition 14.27. The map $`v\mapsto R_h^{-1}vP_h`$ on this rectangle is now projective over $`F`$ and commutes with the two coefficients. The conversion restricts to the charged rectangle because all adjustments are coefficient units. The zero rectangle is immediate. Thus this is (a) or (b).

At full tests fix a canonical unit model $`\bar z_{ji}`$ at each incidence, using independent units, and keep any maps from these models to the input. The bipartite support and the individual homogeneous algebras

```math
          \{(b,a):b\bar z_{ji}=\bar z_{ji}a\}
               \le f_jD_B\times e_iD_A
```

are fixed. Work with prescriptions of the field type at the natural row spaces of the matrix factors, as in YCL, Lemma 15.28. Implement generator conjugations by fixed semilinear maps and multiply along words. A model-to-model pass transports the entire homogeneous algebra by substitution, including singular pairs. Projection onto an endpoint is onto the units of its projected algebra by unit lifting. Hence at the chosen endpoint the permissible maps above a word form a coset $`C_z^\times U_{z,h}`$, in the notation where $`z`$ indexes a leaf. The maps compose as cosets by composing passes and then using inverse passes. For an identity word, cancelling the physical lifts on the chosen side gives the same scalar at each incidence of the vertex.

If $`V_z`$ identifies the model endpoint with the input endpoint, comparison to a second input with identifications $`V'_{z^h}`$ requires the physical map $`S_i`$ at their common vertex to satisfy

```math
                      V_z S_i\in C_z^\times U_{z,h} V'_{z^h}.
```

This follows by going from the model to the input, across the comparison and back to the destination model. Changing an identification multiplies it on the left by a model unit. This is the fixed-model convention for the leaf calculation.

**Proper endpoint.** If an endpoint projection is proper, choose a fixed such orbit and side. Use YCL, Lemma 15.29, with $`u_0`$ centers of rank $`p_0`$, field degree $`\ell`$ and $`w_0`$ incidences per center. For multiplicity $`r`$ of the natural module in the rectangle,

```math
               u_0 w_0\ell p_0 r\le m',\qquad
               u_0\ell p_0^2\le m'.
```

For $`r\ge p_0`$ use the projected leaf cosets just obtained. For $`r<p_0`$ take the row span in the $`r`$ copies on a right center or the common kernel on rows of the $`r`$ columns on a left center. These are intrinsic by the annihilator descriptions of Lemma 15.29 and are transported by the physical maps. Use the fixed equivariant cover there, determined by the action and the numerical parameters. Take sums on the right and intersections on the left. As proved there, these subspaces are nonzero and proper. Canonize their dimensions as a table of colors if a generator fails, returning that proper restriction. Otherwise use the standard coordinate subspace of the common dimension as model and a basis completion for each $`V_z`$. The preserving algebras are proper, the maps have the prescribed field types and all simultaneous scalars survive. For the resulting number $`v`$ of leaves, Lemma 15.29 gives $`\ell p_0^2\sqrt v\le 2^{O(s)}m'`$.

**Surjective endpoints.** If both projections are onto at every edge, use [Paths](Paths.md) on the independently fixed rectangle models. Its edge maps for the input come by transport from those models, so their scalar transition data are common. A failing path table uses the orbit-table rule with family (a) or (b) and the dimension estimate of YCL, Lemma 15.30. A full label result ends this comparison. In the remaining case its first endpoints give the centers and its ordered pairs give leaf occurrences with $`\ell p_0^2\sqrt v\le m'`$. The repeated endpoint occurrences have the same physical map in every true comparison.

In either leaf case use [Synchronization](Synchronization.md), with the stated bounds and $`\ell p_0^2\le m'`$. Its proper label restriction has family (c) or (d) or no recursive calls. Otherwise the returned single marker at each selected center gives the side restriction. In detail, over the identity choose the inverse of the model-to-input map at each selected center, with identities elsewhere. These are independent units in the product coefficient algebra. After this change, the allowed physical pairs are exactly the preimage of the model transporter cosets at all these vertices. The common scalar condition on identity words makes this rule independent of the word used for a label, by YCL, Lemma 15.31. The unit kernel is proper as an algebra even when two unit groups happen to coincide. Every actual comparison between these normalized inputs obeys the rule. This completes the canonical counterpart of YCL, Proposition 15.32.

## A canonical residue and the radical layers

Take a spanning history with $`J=\operatorname{rad}M`$ and $`W=M/J`$. Bars denote residues in $`W`$. The independent kernel algebras are $`A_M,B_M`$. The goal is a restriction on labels or proof that every label fixes the original unit orbit. Temporary congruence filters may be dropped when a full test succeeds. An identity-label change of a history input is always made by actual physical units.

**Residue step.** On $`\bar u\in W^\times`$ use right system $`\bar p`$ and left system $`\bar q^{-1}`$. The systems multiply in ordinary order and the action is $`\bar u\mapsto\bar q\bar u\bar p`$. Initially the kernel algebras are the residue images of $`A_M,B_M`$. Each unit of either lifts, independently, by YCL, Lemmas 13.4 and 14.19. Keep the current systems with kernels $`D_A^\times,D_B^\times`$ projecting onto all labels. They may become dependent on both factors of the permutation label. For a fixed label the allowed matrices on opposite sides remain independent.

When both kernel algebras are semisimple, apply the semisimple argument on the regular space $`W`$ with charge $`\dim W`$. A label restriction terminates. A side restriction gives a correcting unit on that side, which lifts to the history. Move the input by this unit, impose the resulting fixed subgroup on that side, and repeat. All maps comparing the normalized inputs survive by the side restriction property. The sum of kernel algebra dimensions decreases. A full result means every label admits a match modulo $`J`$.

If a current kernel algebra has nonzero radical $`N_0`$, put

```math
                  L=\{a\in M:(WN_0)\bar a\subseteq WN_0\}.
```

By YCL, Lemma 16.5, this is proper and every unit whose residue normalizes the algebra belongs to $`L^\times`$. Indeed if $`WN_0`$ were two-sided, its central identity would imply $`(WN_0)N_0=WN_0`$, contrary to nilpotence. On the right this gives $`p\in L^\times`$ for every retained map with a lift over each label. Apply the one-sided projection to $`uL`$. On the left it gives $`q^{-1}\in L^\times`$, hence $`q\in L^\times`$, and we use $`Lu`$. At a full projection pass to the smaller history and restore both spans. This may discard the temporary coupled filters. After the last alignment every exact match satisfies the new independent conditions, and every lift allowed by them is an original history lift. Thus the resulting smaller problem retains the entire set of exact labels. Restart with its residue.

**Preparing a layer.** Suppose every label passes modulo $`J^i`$ for $`i\ge1`$. For any two equivalent normalized inputs the classes modulo $`J^i`$ now lie in the same orbit under the kernel units alone. To see this, compose any connecting map with the inverse of a self match having the same label. Take the fixed two-unit representative in $`M/J^i`$ under the images of $`A_M,B_M`$ and lift the aligning units. The representative is invertible. Take a fixed linear lift $`v`$ of the representative to $`M`$, a unit because $`J`$ is nilpotent. Change origin from $`w`$ to $`wv`$ and use $`v^{-1}u`$ as the coordinate, conjugating the left algebra and lifts accordingly. This keeps the whole history and both spanning conditions. In the new coordinates,

```math
                          u\equiv1\pmod {J^i}.
```

The congruence is common, including the choice of the origin. In particular the following algebra data are computed from this frame alone.

Let $`\Gamma`$ consist of label lifts $`(p,q)`$ with $`qp\equiv1\bmod J^i`$. It projects onto every label. Set

```math
   \mathcal R=\{(a,b)\in A_M\times B_M:a-b\in J^i\},\qquad
   C=\{\bar a:(a,b)\in\mathcal R\}.
```

The identity-label lifts in $`\Gamma`$ are $`(a,b^{-1})`$ for $`(a,b)\in\mathcal R^\times`$, and their first residues fill $`C^\times`$. Generator lifts, specified tests and the lift of a prescribed kernel residue are given by YCL, Lemma 16.2. Start with $`\Gamma_0=\Gamma,C_0=C`$. Keep subgroups projecting onto $`H`$ with kernel exactly those original kernel lifts whose first residue is in $`C_0^\times`$. They retain all exact comparisons of the current inputs at the next congruence. Every first residue in the subgroup normalizes $`C_0`$ as an algebra, as ensured by the side restriction construction.

**The layer quotient.** We use YCL, Lemma 16.3, in the same frame for every input. In $`M/J^{i+1}`$ let $`I=J^i/J^{i+1}`$, $`J_*=J/J^{i+1}`$ and let $`N_i`$ be the preimage of the intersection of the two coefficient images modulo $`I`$. Write $`A_N,B_N`$ for their images in $`M/J^{i+1}`$ intersected with $`N_i`$. Put

```math
          K_i=(A_N\cap J_*)+(B_N\cap J_*),\qquad U_i=N_i/K_i .
```

There are left and right copies of $`C`$ induced by $`B_N`$ and $`A_N`$, and a common retraction $`\pi:U_i\to C`$. The maps $`[z]T_g=[qzp]`$ define a linear action of $`\Gamma`$ with $`\pi([z]T_g)=\bar p^{-1}\pi([z])\bar p`$. For kernel first residue $`c`$ the action is $`[z]\mapsto c^{-1}[z]c`$ using the two embeddings. The variable vector $`[u]`$ satisfies $`\pi([u])=1`$. Its comparisons are exactly next-layer comparisons after an allowed kernel correction of first residue one.

For the last assertion with two varying representatives $`u,u'`$ congruent to $`1`$, equality in $`U_i`$ means $`u'-qup\in I\cap K_i`$. Write this difference as $`a_0-b_0`$ with $`a_0\in A_N\cap J_*`$ and $`b_0\in B_N\cap J_*`$. Since $`qup-1\in I`$ and $`IJ_*=J_*I=0`$,

```math
                 (1+b_0)^{-1}qup(1+a_0)=u'
                    \quad\text{in } M/J^{i+1}.
```

The corresponding kernel pair lifts, has first residue one and belongs to every current subgroup. Conversely it acts trivially on $`U_i`$. The dimension bound is

```math
            \dim C\le\dim U_i\le\dim C+\dim I\le\dim M .
```

**Layer refinement.** If $`C_0`$ has nonzero radical, form $`L`$ as at the residue step. Both $`p,q`$ belong to $`L^\times`$ since their residues are inverses and normalize $`C_0`$. Also $`u\in L^\times`$ since $`\bar u=1`$. Make the common cut and restore the spans, retaining all exact comparisons. Restart the smaller history.

Otherwise $`C`$ itself is semisimple because the first stage tested $`C_0=C`$. Use YCL, Lemma 16.6. In the faithful matrix realization $`c\mapsto R_c`$ with injection $`\lambda:U_i\to\operatorname{End}_F(W\oplus(W\otimes_C U_i))`$, the lifts $`S_h`$ for $`\Gamma_0`$ give the comparison

```math
               \lambda([u]) R_a S_h
                       = R_b S_h\lambda([u']),\qquad a,b\in C_0^\times .
```

Indeed the two coefficient multiplications represent the two embeddings and conjugation by $`S_h`$ represents $`T_g`$. Applying $`\pi`$ gives $`\bar p^{-1} b^{-1}a\bar p=1`$, so the two free coefficients agree. The charged space is $`\lambda(U_i)`$, of dimension $`\dim U_i`$, and is stable under both coefficients and the label maps. The larger matrix realization is local data only.

Apply the semisimple argument there. A proper label restriction terminates. A full result proves full matching at the next congruence by the correction just proved. For a side restriction both sides must use the very same matrix, so apply its aligning change on **both** sides by lifting the indicated common kernel residue. In the original coordinates this is an identity-label change from $`\Gamma_0`$ preserving $`u\equiv1\bmod J^i`$. Impose the inverse image of the returned side subgroup under $`g\mapsto(h,\mathcal S_g)`$ of YCL, Lemma 16.6. This is exactly the operation of YCL, Proposition 16.7. The inverse image projects onto $`H`$ since every allowed represented lift over each label is realized in $`\Gamma_0`$. Its kernel consists of the old kernel lifts with first residue in the smaller coefficient algebra's unit group. Faithfulness on $`W`$ permits reading that coefficient at $`1`$, and conjugation transports the smaller algebra. Repeat with this new $`C_0`$. The simultaneous change is essential for preserving the condition $`\pi([u])=1`$.

On full success restore the original history systems and align the next congruence anew under their full identity-label kernels. It is enough to retain existence of successful lifts for all labels. The new preparation recomputes them in the common frame. If no cut or restriction occurs, nilpotence eventually gives full exact matching.

## Equivariance and cost

At the start of a normalized call, compare two inputs related by a label and arbitrary correction units. All decisions made before a proper restriction use common action data, or a fullness test on an entire invariant family. The first two aligned subspaces have common models, reached by physical units over the identity. In the history, every comparison of two normalized inputs is still realized by a retained lift over its original label. In a one-sided test the image relation follows from that retained lift and the membership condition on the opposite side. At the residue and radical tests it follows by taking the indicated quotients. The side markers transform by the actual physical maps, so after their identity-label alignments all comparisons are still allowed. A change of origin is common and only rewrites coordinates. Thus, inductively, the first non-full test produces a restriction satisfying $`R(x^g)=g^{-1}R(x)`$, including for identity-label unit changes. A full result only uses lifts that are actual history moves, and hence proves fullness in the original problem. All auxiliary presentations can be discarded when continuing on a proper subgroup. This also explains why a smaller orbit representative need not be transported back through discarded filters. We continue on the original input moved by one label of the restriction, and use the original units to recover the final representative.

We detail the cost because repeating expensive comparisons after each change of coefficient algebra would give a different bound. At a fixed history, residue side changes strictly decrease the sum of the two coefficient dimensions. In each layer side changes strictly decrease $`\dim C_0`$. The nilpotence index is at most $`\dim M+1`$. Every history change either terminates or strictly decreases the common algebra dimension. Until the terminating non-full test, all these operations use only specified tests, unit canonization and the local work of the path and synchronization procedures. They cost $`2^{O(s)}`$ times a polynomial in current explicit data in total. The only smaller-side projection request terminates the restriction and uses the initial dimension on at most $`2s/3`$ letters. The semisimple requests use the budget of their charged space, which is at most $`\dim M<m`$. In particular even family (a) strictly decreases the initial dimension. The branches of families (b)–(d) have the reductions stated above. Thus a call has exactly the allowances of YCL, Section 13.4, with at most one probe family. No extra calls are made for successes on the way down.

For clarity, use the accounting of YCL, Lemmas 13.13–13.14, on this call tree. Keep the forest of Proposition 13.10 when passing to a subgroup on the same letters, including a row stabilizer, and start a new one only at a degree drop. Use the same fixed normalized subgroup and forest in all its coset branches. On a path with initial degree $`s_0`$ and dimension $`m_0`$, the fresh degrees sum to at most $`4s_0`$. The accumulated log indices for all normalizations are $`O(s_0)`$. Contract each chain of terminating smaller-dimension restrictions on unchanged letters. A continuation on the proper group uses the original dimension, as a sibling of the probes. On a path, charged dimensions, including successive field degrees, are bounded by

```math
              M_* = m_0\,2^{O(s_0)},\qquad
              \prod b_e^{1/16}\le M_* ,
```

where $`b_e`$ denotes $`t`$ or $`b`$ on same-degree branching probe edges. The latter follows by multiplying the dimension decreases, since growth occurs only at degree drops. A contracted chain has length at most $`M_*`$. The integral group mass in YCL, Lemma 13.14, bounds proper continuations and nonidentity normalizations on a path by $`O(s_0)`$. Distributing equal shares between a continuation and the family of probes, and then equally among probes, charges a constant per contracted level plus $`O(\sum_e\log b_e+s_0)`$ bits along any path. Thus even after restoring the chains there are $`2^{O(s_0)}m_0^{O(1)}`$ visits.

All recursive records use compressed groups on the given letters, fresh bases and the charged spaces, with fields stored as in YCL, Lemma 13.5. Matrix models and tensor realizations of the layer do not enter recursive dimensions. The only ordinary child records consist of an input vector, generator lifts, coefficient bases and the current permutation presentation. Translated row problems are converted on normalized groups within the stated dimension bounds. Local algebra calculations and table records therefore have size polynomial in $`2^{O(s_0)}N`$ with an absolute exponent. The cost bound follows. The final vector is a fixed unit representative, and the constructions retained every attaining label. YCL, Lemma 13.2, recovers its correcting units.
