[Proof index](README.md) · [Sources](Sources.md)

# Canonization on named linear factors

**Theorem.** Let $`G_i\le \mathrm{GL}_{a_i}(q_i)`$ be listed groups, with all fields of characteristic $`p`$. Let $`H\le\prod_{i=1}^s G_i`$ be given by joint generators. Suppose $`H`$ acts projectively on $`V`$ over an explicit finite field $`F`$ of characteristic $`p`$, with lifts $`\rho(g)`$, and let $`C`$ be a unital $`F`$-algebra of endomorphisms commuting with those lifts. Put

```math
w_i=a_i\lceil\log_2 q_i\rceil,\qquad W=\sum_i w_i,\qquad
r=\max\bigl(\{3,\lceil\log_2(s+2)\rceil\}\cup\{w_i:i\le s\}\bigr).
```

One can canonize $`xC`$ with the full coset of labels taking it to the chosen space, in deterministic time

```math
2^{O(W+r^2)}N^{O(1)},
```

where $`N`$ counts $`p`$ by value. This includes lines and arbitrary subspaces. For the latter, stack a basis of length $`k`$ on $`k`$ copies of $`V`$ and take the full matrix algebra on the copies. The cyclic space is the direct sum of $`k`$ copies of the original subspace. No action outside the supplied subgroup is required.

We use [Ye, Chu and Lin](Sources.md#ycl), abbreviated YCL. In particular the group structure, the tests for perfect subgroups, and the width estimates below are theirs. We explain the changes required to choose a common image of an orbit, as opposed to matching two given inputs.

## Rules for the calculation

Each call returns an actual image and every label taking the input to it. Choose models using fixed orders in the ambient data. Standardize each current group by the lexicographically least transversals of a successive point stabilizer chain. Compute them by minimizing one point image at a time. Likewise use fixed echelon bases and scalar normalizations for linear spaces and projective maps. These choices keep later calculations independent of the representation of the preceding coset. At successive stages apply a returned representative to the entire object and continue in the target stabilizer. A different representative gives an input in the same residual orbit. For a subgroup $`B\le H`$, run all trials $`hB`$ by moving the object first by $`h`$ and canonizing under $`B`$. Keep the least output and combine all tying cosets. Each trial meeting the winning image has the same $`B`$-orbit of outputs, so these are precisely all maps to the winner. Use full preimages through every projection.

Equality of two cyclic spaces is equivalently the existence of a unit of $`C`$ carrying one generator to the other, by YCL Lemma 6.31. Thus a winning generator can be standardized, when needed, by picking a generator of the chosen space alone. For example, take its quotient by the radical of $`C`$ acting on it, and use fixed matrix coordinates in each simple block. A cyclic module over $`\mathrm{Mat}_e(K)`$ is a space of $`c`$ by $`e`$ arrays with $`c\le e`$, where the array $`[I_c\ \ 0]`$ generates. Lift by linear elimination. The lift generates since the radical is nilpotent. YCL Lemma 19.2 recovers a correcting unit. No enumeration of $`C^\times`$ is needed.

All label groups in the proof are subgroups of products of explicitly listed groups on **fixed** positions. Even when a solvable group appears during a change of group we keep its old coordinates. The total number of coordinates used at any node is $`O(W)`$ and their individual orders are $`2^{O(r^2)}`$, as checked below. Their maximum element orders have log sum $`O(W)`$. Thus we can canonize a table of located atoms over these labels in local time $`2^{O(W+r^2)}`$ times a polynomial in the current data. This is the fixed-position case of the table lemma on regular local groups in [Mixed linear actions](../FixedParameterCanonization/Mixed.md). Indeed a two-sided action is solved one coordinate at a time by orbit traversal on its listed group. Every simple section of a subgroup of the product comes from one coordinate, by filtering through successive projection kernels. Thus in the proof of the table theorem in [Tables](../FixedParameterCanonization/Tables.md) the transitive normal simple group at any nonabelian merge has order at most the largest local order. Enumerating the corresponding top of order at most its cube costs only local time.

To use this rule, pull each row to a fixed model location by a chosen label, canonize its payload under the model location stabilizer, and store the actual canonical payload there, its stabilizer and the coset from that model to the actual row. Changing the initial identification gives the same model and coset. Compute one such answer per occurrence. Arbitrary later restrictions of the table act on these cosets. They never invoke the original payload algorithm again.

## Cyclic submodules with moving algebra blocks

We first describe a calculation used in two places. Its algebra decompositions, matrix units and submodule computations use YCL Propositions 5.13–5.16, with the characteristic charged by value. Suppose a group acts by linear lifts normalizing an algebra $`A`$ on a space $`U`$. Products of lifts agree modulo $`A^\times`$. Then their action on $`A`$-submodules is genuine. We canonize a cyclic submodule $`X`$ by the successive quotients of $`U`$ by $`UI^l`$ for $`I=\operatorname{rad}A`$, as in YCL Proposition 20.7. All modules are right modules. Suppose the image one stage earlier has been chosen. Work now modulo $`UI^{l+1}`$ and write

```math
B=UI^l/UI^{l+1},\qquad Z=X+B,\qquad T=ZI\cap B.
```

Here $`X`$ denotes its current image. Since $`BI=0`$, $`T=XI\cap B`$ is determined by the preceding choice $`Z`$ and lies in $`X`$. First canonize $`(X\cap B)/T`$ inside $`B/T`$. It embeds into $`X/XI`$, so in any matrix block $`\mathrm{Mat}_e(K)`$ of $`A/I`$ its multiplicity is at most $`e`$. Write the ambient block as $`c`$ by $`e`$ arrays. Its submodule consists of all arrays with columns in a specified subspace of $`K^c`$ of rank $`j\le e`$.

Store the column spaces as located atoms in a table indexed by the occurring blocks. In the stabilizer of a model block try the cosets of the subgroup fixing its center pointwise. For this subgroup the column action is projective over $`K`$. Indeed an automorphism of the matrix algebra fixing the center is inner. Correct the lift on the right to intertwine the matrix units. Its action is then the same on all columns, uniquely up to scalar, independent projectively of the original lift. These operations and their compatibility with changes of block are those of YCL Lemma 20.6. A column space is canonized by the stacked-basis construction, of prime dimension

```math
cj[K : \mathbb F_p]\le ce[K : \mathbb F_p].
```

If the number of center trials per block is at most $`f`$, the sum of the squares of these request dimensions is at most $`f(\dim_{\mathbb F_p} B)^2`$, by summing first over occurrences. The table calculation combines them without any more column requests. If the lifts commute with $`A`$, each block and center is fixed, and one can process the blocks successively with $`f=1`$.

Write $`B_1=X\cap B`$ after this choice. The remaining datum is an $`A`$-linear section of

```math
 Z/B_1\longrightarrow Z/B
```

with image $`X/B_1`$. Use a fixed section from linear equations as origin. Transport by inverse on the input and direct lift on the output. The two changes of algebra cancel and $`A`$-units act trivially on sections, giving a genuine affine action. Its difference space is $`\operatorname{Hom}_A(Z/B,B/B_1)`$ of prime dimension $`h\le \dim_{\mathbb F_p}B`$, by evaluation on one cyclic generator. For $`h>0`$ use prime-field coordinates and homogenize this action with last coordinate one and canonize the line, a cyclic request of prime dimension $`h+1`$. It is at most $`\dim_{\mathbb F_p}U`$ since $`h>0`$ requires $`Z/B\ne0`$. For $`h=0`$ there is no request. A section recovers $`X`$ completely. Each step uses only the chosen images of earlier data.

Consequently, writing $`m=\dim_{\mathbb F_p}U`$, the total squared request dimension is at most $`(f+4)m^2`$, and each request has dimension at most $`m`$. When $`f=1`$ the sum of the dimensions is at most $`3m`$. This last, slightly looser, linear estimate will suffice at a change of group.

## Canonical tests on a batch of factors

Use the active and passive factors and parameters of YCL Definitions 20.1 and 20.8. A batch $`B`$ consists of the prescribed seed and at most $`4t`$ additional active positions. Process all these batches in a fixed order. For the current label group let $`K_B`$ be the kernel on the complement, $`D_B`$ the kernel on the batch, and $`D_B^0`$ the subgroup of $`D_B`$ whose lifts commute literally with the lifts of $`K_B`$. Write $`u(B)`$ for the sum of $`1+\lceil\log_2|G_i|\rceil`$ on the batch and $`b(B)`$ for the sum of the logs of their maximum element orders. By YCL Lemma 20.2, $`D_B^0`$ is normal, the quotient has order at most $`2^{2u(B)}`$, and each quotient element has order at most $`2^{2b(B)}`$.

First canonize the span

```math
U_x=\langle x\rho(d):d\in D_B^0\rangle_F
```

modulo a $`C`$-unit. Enumerate the quotient just described and for each trial choose the canonical subspace modulo $`C^\times`$ by the span construction in [Mixed linear actions](../FixedParameterCanonization/Mixed.md). Since these are spans under a normal subgroup and the units commute, this chooses a common span $`U`$ and the full coset on labels. Apply a representative followed by a correcting unit. For the residual group $`H_1`$ choose corrected lifts $`s(g)`$ preserving $`U`$. They are unique modulo units of

```math
A_0=\{c|_U:c\in C,\ Uc\subseteq U\}.
```

All such units lift, and on $`D_B^0`$ the original lifts suffice, by YCL Lemma 20.3.

Use the frames and extra tests $`\xi`$ of YCL Definition 20.1. A frame has at most $`4t`$ marked vectors or linear forms in the active matrix spaces of $`B`$. Include every additional test of up to fourteen vectors at one position, with the empty choices allowed. Put

```math
 L_\xi=(H_1)_\xi\cap K_B,\qquad
 A_\xi=\sum_{l\in L_\xi}s(l)A_0,\qquad X_\xi=xA_\xi .
```

Here $`x`$ is the currently normalized generator. Conjugation transports these algebras with the rows. Changing the normalizing correction or changing the generator of the cyclic space has no effect on the submodules, by the unit rule. Form a table of these rows. At a model row the group on its payload factors through

```math
 E=(H_1)_\xi/L_\xi ,
```

an actual subgroup of the complementary product. Indeed the dropped lifts are units of $`A_\xi`$. By YCL Lemma 20.5 the image of $`D_B^0`$ in $`E`$ fixes the block indices and centers for $`A_\xi`$. This remains true on intersection with any current subgroup. A center image is cyclic and a generator lifts from a section of the preceding quotient. Thus its order is at most $`2^{2b(B)}`$.

Apply the cyclic submodule calculation to each model occurrence with $`f=2^{2b(B)}`$. Its requests are precisely complementary cyclic canonizations. Pull back through $`E`$, keeping $`L_\xi`$, and store the located atoms. Canonize the entire table locally over $`H_1`$. Hence the factor $`2^{2u(B)}`$ for the span does **not** multiply the number of recursive calls. Only the chosen common span enters the row calculations. For each occurrence the sum of the squared child dimensions is at most $`5\cdot 2^{2b(B)}m^2`$, with $`m`$ the incoming prime dimension.

After all batches, the remaining group $`S`$ preserves each chosen test at its normalized span. The current generator may always be renormalized there, since later labels preserve the preceding descriptions. Any perfect subgroup of $`S`$ trivial on passive positions and of total active movement at most $`4t`$ is supported in one of the batches. Indeed the nontrivial projections of a perfect group cannot be contained in central kernels, so each contributes at least one to movement. Its elements preserve that batch’s tests and lie in its $`K_B`$. Thus YCL Lemma 20.10 applies to the source conditions for this batch. More explicitly, the normalized translates of $`x`$ by $`D_B^0`$ span $`U`$. On $`x`$ each such perfect subgroup element agrees with a member of each target row algebra. Both commute with the $`D_B^0`$ lifts, so they agree on $`U`$. The frame and extra-test argument of that lemma places the corrected lifts in $`A_0^\times`$. The subgroup therefore stabilizes the current cyclic space. This reasoning uses the group at the time the batch was constructed, which contains the final $`S`$.

By YCL Lemma 20.11 one can form the normal subgroup generated by these perfect subgroups and a supplement satisfying the movement gap. The normal subgroup fixes the whole remaining orbit, so canonize under the supplement once, then restore the normal subgroup in the returned coset. All exact maps to the final answer have satisfied the preceding equivariant choices.

## Changing the group

We give the canonical version of YCL Proposition 19.12 needed here. Suppose $`\pi:H\to H'`$ has kernel $`N_1`$, with $`D\triangleleft H`$ a $`p`$-subgroup contained in $`N_1`$ and $`N_1/D`$ central modulo $`D`$ of order at most $`M`$. We reduce a cyclic request of prime dimension $`m`$ to cyclic requests over subgroups of $`H'`$ of **total** prime dimension at most $`3M^3m`$.

First use the cyclic submodule calculation with $`A=C`$. The lifts commute with $`C`$, so it gives ordinary projective subspace requests of total charge at most $`3m`$, counting a rank $`k`$ subspace in prime dimension $`n`$ with charge $`kn`$. Count the homogenized lines in this sum as well. We stop at ordinary subspaces here, before stacking their bases.

To reduce an ordinary request to irreducible ones, choose a proper nonzero invariant subspace of dimension $`\ell`$ over the working field, in ambient dimension $`a`$. Canonize first the image in the quotient, of rank $`k_1`$, and then the intersection with the invariant subspace, of rank $`k_2`$. The remaining datum is a section as before, now linear over the working field. The scalar discrepancies cancel. Its genuine affine difference space has dimension $`k_1(\ell-k_2)`$. In units of the field degree the total charge is

```math
k_1(a-\ell)+k_2\ell+k_1(\ell-k_2)\le (k_1+k_2)a.
```

Recompute invariant subspaces under the current stabilizer as necessary. This is YCL Lemma 19.5 with common images.

In any genuine affine calculation pass through simple prime-field quotients. After choosing the projected point take a fixed lift as origin for the fiber and continue there with the residual group. The dimensions sum to at most the incoming prime dimension. On a simple quotient the linear kernel translates by either zero or the full space. In the latter case send the point to zero by linear elimination and correct lifts of linear generators by translations, including the displacement kernel. In the former case the action descends to the linear image. For a nonprincipal cocycle the whole action factors through one listed coordinate by YCL Lemma 7.36, so enumerate that image locally. For a principal cocycle translate a fixed point to zero and retain a genuine simple linear vector request, treating zero directly. Thus the resulting irreducible projective subspaces and genuine simple vectors together still satisfy the charge bound.

For an irreducible projective request under $`L\le H`$, $`D\cap L`$ acts projectively trivially. By YCL Lemmas 19.10 and 19.11 pass by coset trials to a subgroup $`L_0`$ of index at most $`M`$ where the kernel lifts commute with every lift, and extend the field by degree at most $`M^2`$ so that the kernel lifts have split eigenvalues. In each trial extend the input subspace. This is injective by descent of equality of subspaces, and the resulting answer is read back by applying its label to the original subspace. Repeat the ordinary reduction. On direct subquotient branches the commuting and splitting properties persist. At an irreducible endpoint a nonzero eigenspace of each kernel lift is invariant, so that lift is scalar. The projective action therefore descends through $`\pi`$. Use the stacked-basis request there and take the full preimage.

A genuine simple linear vector encountered at either stage has acting group $`L_1\le H`$. The normal $`p`$-subgroup $`D\cap L_1`$ acts trivially. The remaining kernel acts by elements of the endomorphism field, since it is central modulo this subgroup. With that field as scalars the line of a nonzero vector descends projectively through $`\pi`$, with no increase in prime dimension. Canonize the line in the image and lift the full answer. The residual action on its nonzero vectors is by a cyclic scalar image of the actual line stabilizer upstairs. A generator lifts to a label, so this image has size at most the maximum label order, $`2^{O(W)}`$. Traverse this orbit to choose the vector and all maps. The cost is local and does not depend on enumerating the coefficient field.

Only the subgroup trials and extension degree increased the charge after the first reduction. This proves the claimed $`3M^3m`$ bound. When replacing $`H'`$ by a group surjecting onto it, inflate each request to the full preimage of its subgroup, then project its answer. No choice of section as a homomorphism is involved.

## Termination and cost

Use the group changes and the two width measurements of YCL Chapters 21 and 22. We give the bookkeeping to specify where local canonization is allowed. All constants in these estimates are absolute.

First consider the small-section terminal calculation of YCL Definition 21.6, initially with no extra solvable factor. In this calculation alone use $`t=\lceil r^{1/8}\rceil`$. Here small means every nonabelian simple section has log order at most $`\lceil r^{7/4}\rceil`$, with the width and individual order bounds of YCL (21.15). At a movement gap use YCL Proposition 21.5, trying the prescribed subgroup of index $`2^{O(W)}`$ by the coset rule, then making the preceding change with $`M=1`$. Use the product cover in its equation (21.7). In particular do not replace a subgroup of the cover by the whole product. As in YCL Lemma 21.8 and Proposition 21.9, at most eight changes are needed. The quadratic weight decreases by a factor at most a constant times $`1/t`$ at each change, starting at most $`rW`$, so after eight changes the remaining active image has order $`2^{O(W)}`$ and can be enumerated.

The solvable radical retained at each of these changes remains on the **preceding** listed positions. Each new generation has total width $`O(W)`$, individual width $`O(r)`$, and by YCL (21.9) and (21.12) its orders and element orders satisfy the asserted bounds. In particular the kernel of a new position's matrix model has order $`O(h+1)`$ for model dimension $`h`$, with log bounded by a constant times its width. The first generation is faithful. Keeping at most eight prior generations thus preserves all the local table bounds.

At a solvable terminal group, take composition series of its projected matrix modules. The image on each semisimplification has order at most $`q^{3a}`$ for dimension $`a`$ over the field of size $`q`$, by the solvable linear group bound used in [Mixed linear actions](../FixedParameterCanonization/Mixed.md). The kernel is unitriangular. The joint kernel on all the semisimplifications thus maps to a $`p`$-group with remaining kernel of order at most $`2^{O(W)}`$, by the preceding bounds on model kernels. A Sylow $`p`$-subgroup has index $`2^{O(W)}`$ in the terminal group. Use coset trials. To canonize a subspace $`X`$ under this $`p`$-subgroup even with projective lifts, encode it by the space of endomorphisms with image in $`X`$. Conjugation is genuine and the sum of images recovers $`X`$. Use prime-field coordinates and a full invariant flag with trivial factors, obtained successively by fixed vectors. For a subspace, canonize its intersection with the penultimate flag space. If necessary the remaining datum is the class modulo that intersection of a vector with last coordinate one. On this quotient canonize the vector from last coordinate to first. With later coordinates fixed each next coordinate moves by translations, handled by linear elimination. These operations are polynomial and recover the full transporter. This terminal argument uses the named domains and does not claim polynomial canonization for an arbitrary additional solvable permutation group.

For general positions use YCL Definition 22.1. Each active position has one representation for the inherited width $`w_i`$ and a second of dimension $`n_i`$ over the field of size $`Q_i`$ for movement and quadratic weight $`\sum_i n_i^2\log_2 Q_i`$. Both have central kernels. Start with both measurements equal to the given representation. In YCL Proposition 22.6 take $`t`$ a sufficiently large absolute constant to halve the quadratic weight. At level $`j`$ the inherited total width is at most $`W`$, the quadratic weight at most $`2^{-j}rW`$, and the accumulated passive positions satisfy the small-section conditions, by YCL Lemma 22.7. In particular (22.15) charges new passive positions to disjoint dimensions, so there is no accumulation of previous active domains in this part of the algorithm. Use (22.12) and (22.25) for the change of group, with both the index and $`M`$ at most $`2^{O(W/\sqrt r)}`$. Including all trials, the total prime dimension sent to the next level from a residual calculation of dimension $`m`$ is at most $`3\cdot 2^{O(W/\sqrt r)}m`$. After $`\lceil\log_2 r\rceil`$ levels enumerate the active image of order $`2^{O(W)}`$. Whenever the active image is enumerated, continue on the actual kernel in the passive product with the small-section calculation. The bounded initial range of $`r`$ is direct enumeration since the original log order is at most $`rW`$.

For clarity, within one level let $`A`$ denote the incoming sum of the active masses $`u_i=1+\lceil\log_2|G_i|\rceil`$, $`e`$ their maximum, $`v=r_0(t+1)`$ and $`M_0=\max(1,2e,\lceil\sqrt{Av}\rceil)`$, with $`r_0=O(r)`$ as in YCL Definition 20.8. At mass at most $`M_0`$ enumerate the active image. Otherwise every batch contains a seed of mass between $`M_0/2`$ and $`M_0`$. The complementary calls discard that seed. There are $`2^{O(v)}`$ batches and row occurrences per node. Weight a node by $`m^2 2^{cW_c}`$, where $`W_c`$ counts its retained width and $`c`$ is large enough that $`2b_i\le cw_i`$ on active positions. On a complementary call the deleted weight exponent absorbs $`2b(B)`$. The squared-dimension bound for rows thus gives a total child weight at most $`2^{O(v)}`$ times the incoming weight. Depth within the level is at most $`2A/M_0`$, giving total weight ratio at most $`2^{O(v+Av/M_0)}`$. Local enumeration costs $`2^{O(M_0+te+v)}`$ apart from the table and linear algebra work.

In the small-section calculation these exponents are $`O(W+r^2)`$ by YCL Lemma 21.8. The number of changes there is bounded. In the general calculation $`v=O(r)`$, $`e=O(r^2)`$ and $`A=O(2^{-j}rW)`$. Consequently $`M_0+te+v=O(W+r^2)`$ and the log of the weight multiplier including the change of group is

```math
O\bigl(r+2^{-j/2}r\sqrt W+W/\sqrt r+1\bigr).
```

Here the constant factor three in the dimension bound contributes only a constant in the logarithm after squaring. The sum through all levels is $`O(W+r^2)`$ by geometric summation and $`2r\sqrt W\le r^2+W`$. This bounds both the number of positive nodes and each squared prime dimension by $`m_{\rm initial}^2 2^{O(W+r^2)}`$. Zero dimensions are handled at the parent.

At each node use compressed permutation generators on the current listed domains, explicit matrices and prime-field bases. Evaluate fresh generators before descent. The local extensions of degree at most $`M^2`$, current dimensions, table sizes and domain lengths all fit the claimed bound. Only the new action, algebra and vector pass to a child. In particular the polynomial costs of the local table algorithms are added over the counted nodes. They do not multiply the number of complementary calls. This gives the stated deterministic time and completes the proof.
