[Proof index](README.md) · [Sources](Sources.md)

# Joining the named and moving factors

The inputs here are the [named-factor theorem](Heavy.md), the [light mixed canonization bound](Light.md), and the [table lemma on regular local groups](../FixedParameterCanonization/Mixed.md#lem-fibertable). We use the coordinate constructions of [Ye, Chu and Lin](Sources.md#ycl), abbreviated YCL. The proof uses the frames and movement tests of their Sections 18.5–18.6 and 24.1–24.3. The frame data are stored as actual subspaces so that every choice can be made on one orbit at a time.

## The line problem

Use the mixed action of YCL Definition 6.34 with initial algebra $`F\,1_V`$ over a finite field of characteristic $`p`$. Thus the ambient group is a product of alternating groups on letters and wreath products on typed positions, each with its listed local group. The actual group $`H`$ is any supplied subgroup. We have the ambient projective lifts with the commutation on disjoint supports required there. For a linear position with local group in $`\mathrm{GL}_{a_i}(q_i)`$ set $`w_i=a_i\lceil\log_2 q_i\rceil`$. Give individual letters and trivial positions weight one. Write

```math
W=\sum_i w_i,\qquad u\ge\max(5,k),\qquad
\lambda=\lceil\log_2(u+2)\rceil,\qquad r\ge\max(\lambda,3,\max_i w_i),
```

where $`k`$ is the number of positions including letters. The weights are constant on types. Set

```math
\mathcal H=\{i:w_i\ge\lambda\},\qquad \mathcal L=\{i:w_i<\lambda\}.
```

All heavy groups have defining characteristic $`p`$. On the light positions assume each local group is either in characteristic $`p`$ or given by permutation matrices of degree at most $`w_i`$. The latter condition suffices for all the compressed permutation slots of YCL Proposition 24.8. We use the light mixed result on any remaining light positions with the **same** $`u`$, for arbitrary commuting algebra, in time $`2^{O(W+u)}N^{O(1)}`$.

**Line theorem.** Under these conditions a line $`Fx`$ can be canonized under $`H`$, with the full coset of labels taking it to the chosen line, in deterministic time

```math
2^{O(W+u+r^2)}N^{O(1)} .
```

Here $`N`$ includes all the explicit actions, lists and regular domains and counts $`p`$ by value. The zero vector is treated separately.

Use subgroup trials throughout. For $`D\le H`$ canonize the translates $`X^h`$ under $`D`$ for representatives of all $`hD`$. Keep all branches with the least image. Each branch meeting that image has the same residual orbit and therefore the same chosen image. Thus combining the tying cosets gives all maps to it. For successive choices move the whole input by the representative and continue in the target stabilizer.

Fix all heavy names by such trials. The log index is at most $`|\mathcal H|\lambda\le W`$. Give each heavy position its own type. If there are no heavy positions the light result suffices. Otherwise put $`t=12r\lambda^2`$ and use the invariant family of batches

```math
 B=\mathcal H\cup I,\qquad I\subseteq\mathcal L,\qquad |I|\le t.
```

## An equivariant description of a batch

As in YCL Definition 6.35 let $`M_B`$ be the full batch group, taking the alternating group on each batch piece of a letter orbit and the full local wreath factors on the batch positions of each type. Take the full complementary group $`\widehat Y_B`$ on the remaining positions, keeping complementary alternating pieces only when they have size at least five and fixing the shorter pieces pointwise. These groups have commuting lifts by YCL Lemma 6.36. In particular even where a cut in an alternating factor leaves only scalar commutation a priori, the retained complementary alternating group is perfect, so the scalar character is trivial.

Form

```math
 U_B=\langle x\rho(v):v\in\widehat Y_B\rangle_F,\qquad
 P_B=\{g\in M_B: U_B\rho(g)=U_B\}.
```

Use the whole ambient complement in this span. Let $`s(g)`$ for $`g\in P_B`$ be the restriction of a lift to $`U_B`$. A frame $`\xi`$ is an ordered list of at most $`4r`$ vectors or linear forms in the heavy local spaces with their positions and primal or dual choices attached. Allow the empty frame, repetitions and zeros. Put

```math
 L_\xi=\{g\in P_B\mid \xi^g=\xi,\ g\text{ acts trivially on }B\cap\mathcal L\},
 \qquad
 D_\xi=\langle s(l):l\in L_\xi\rangle_F .
```

Trivial action includes every local arrow. The span defining $`D_\xi`$ is an algebra containing the identity because the lift errors are scalars. It commutes with the ambient complement on $`U_B`$. The batch description consists of the located span $`U_B`$ and the table of located subspaces

```math
                     (\xi,xD_\xi)_\xi.
```

Only the line of $`x`$ matters. A move $`h`$ taking $`B`$ to $`B'`$ transports $`\widehat Y_B,M_B`$ to their counterparts and carries $`U_B`$ to the span for the moved input. It transports the full span stabilizers by conjugation and carries each frame to its image under the local matrices and duals. The condition of acting trivially on all light batch positions is preserved. Thus conjugation carries $`D_\xi`$ to the corresponding algebra at $`\xi^h`$, as scalar discrepancies do not change spans. The descriptions consequently form a genuine equivariant table, including under moves between two batches.

## Choosing a batch image

To store an occurrence, identify its batch with a fixed model batch in its orbit. Work under the actual stabilizer $`H_B`$ there. First pass to

```math
 H_B^\circ=H_B\cap(M_B\times\widehat Y_B)
```

by trials of index at most $`48^{|B|}`$ by YCL Lemma 6.36. This keeps the cut signs and accounts for all discarded short complementary letter actions. Within this group pass further to the kernel on **all** light batch positions and their local arrows. The log index of this second step is at most

```math
 t(\lambda^2+\lambda)=O(r\lambda^4)=O(r^2+u).
```

Indeed a light local order has logarithm at most $`w_i^2`$, and the last bound follows from $`2r\lambda^4\le r^2+\lambda^8`$ and $`\lambda^8=O(u)`$. Call the resulting subgroup $`H_0`$. It can still correlate its heavy and complementary coordinates.

In each trial move the whole input and form its span. Since $`\widehat Y_B`$ preserves the span, canonize this subspace under the actual heavy projection of $`H_0`$ by the named-factor theorem. Lift the full winning coset to $`H_0`$ and apply a representative. Write $`U`$ for the resulting span. Compute the **ambient** $`P_B`$ at $`U`$ as well. To do this, canonize $`U`$ under all of $`M_B`$, by enumerating its light part and using the named-factor theorem on the independent heavy product. The source stabilizer in the returned coset is $`P_B`$. This second calculation defines the algebras only and grants no new moves to the actual group.

Let $`T`$ be the image stabilizer of the chosen span inside $`H_0`$. To store a frame row, move it to its model frame under $`T`$. At that frame $`\xi`$ every element of $`T_\xi`$ has batch projection in $`L_\xi`$ because the light batch moves were already fixed. Each such batch lift is a unit of $`D_\xi`$ and hence fixes $`xD_\xi`$ setwise. It follows that on this subspace the action is exactly that of the actual projection of $`T_\xi`$ to $`\widehat Y_B`$. Use the light mixed algorithm once, on $`U`$ with algebra $`D_\xi`$, for this subgroup in the ambient complement. Pull the result back with the entire projection kernel. With empty complement the action on this row is trivial.

This produces a canonical row value in model coordinates and the coset of maps from the model to the occurrence. Canonize the table of stored rows by the [regular local group lemma](../FixedParameterCanonization/Mixed.md#lem-fibertable) under $`T`$. The chosen span and this whole table are the image of the batch description. Compare these descriptions across the trials, coalesce tying cosets, and store the result as an atom including the batch location. Apply the same table lemma to all these batch atoms under the heavy-name stabilizer. Both applications use the original groups on regular fibers. In particular changing one representative in the first span calculation can only change the row input by the same residual group. There is no independent choice of complementary moves for different rows.

There are at most $`2^u`$ batches. A mark costs $`O(r)`$ bits, so all frames together number $`2^{O(r^2)}`$. Compute the test subgroups by stabilizing marks and regular identity points. Compute their algebras by linear closure under generator lifts. The individual spaces and algebras have polynomial size in the original data. All local groups have order at most $`2^{r^2}`$ and the table lemma costs $`2^{O(k)}`$ times a polynomial in this largest order and the table size. There are just two nested table calculations after the heavy and light calls. These bounds give the asserted time for the descriptions.

## Removing the remaining freedom

Let $`S`$ be the stabilizer of the chosen table of batches, and $`x`$ the current vector after applying a winning map. For a heavy space $`V_i`$ define movement by

```math
 \operatorname{mov}_{V_i}(Y)=\dim [V_i,Y]+\operatorname{codim} V_i^Y,
 \qquad [V_i,Y]=\langle v(y-1):v\in V_i,\ y\in Y\rangle .
```

Following YCL Definition 18.13 call a perfect subgroup $`Y\le S`$ eligible if the total heavy movement is at most $`4r`$ and the light support has size at most $`t`$, counting moved names and fixed names with a nontrivial arrow. Such a subgroup is supported on one batch $`B`$. Its action lies in $`M_B`$ because any parity character on a cut piece is trivial by perfection. Thus $`Y\le P_B`$ at the current span and its complementary action is trivial.

For $`a\in Y`$ and each frame $`\xi`$ the preserved description gives

```math
                  (xD_\xi)s(a)=xD_{\xi^a}.
```

Since $`1\in D_\xi`$, there exists $`d\in D_{\xi^a}`$ with $`xs(a)=xd`$. Both operators commute with the full complementary action. Its translates of $`x`$ span $`U_B`$, so $`s(a)=d`$ there. Every target frame occurs. Hence $`s(Y)`$ belongs to every frame algebra.

Mark at each heavy space bases of $`[V_i,Y]`$ and of the annihilator of $`V_i^Y`$. The total length is allowed. An element $`l`$ of the resulting $`L_\xi`$ fixes the former subspace pointwise, and $`V_i(l-1)\subseteq V_i^Y`$ by the dual marks. Thus both products of the differences of $`l`$ and $`a`$ vanish on $`V_i`$. On the light batch positions $`l`$ is trivial. Consequently $`Y`$ and $`L_\xi`$ commute. For fixed $`l`$ the scalar commutator of $`s(l)`$ with the lifts of $`Y`$ is a character of $`Y`$, hence trivial. The lifts of $`Y`$ therefore centralize $`D_\xi`$ and belong to it. Their projective image is abelian and perfect, so trivial. In particular $`Y`$ fixes $`Fx`$. This is the source argument of YCL Lemma 24.6.

By YCL Lemma 18.14 and Proposition 18.16 we obtain the normal join $`K`$ of the eligible subgroups and a solvable $`J_0\le S`$ with $`[S:KJ_0]\le2^{O(W)}`$. Since $`K`$ fixes the entire residual orbit, in each subgroup trial it suffices to canonize under $`J_0`$ and restore $`K`$ in the transporter.

The solvable position image has order $`2^{O(k)}`$ by the primitive block bound. In its kernel each solvable local permutation projection has order $`2^{O(w_i)}`$ by the same bound. For the local matrix groups in characteristic $`p`$ use their actions on the direct sums of the composition factors of their natural modules. The completely reducible solvable images have order at most $`q_i^{3a_i}`$ by the bound used in [Mixed linear actions](../FixedParameterCanonization/Mixed.md). The remaining kernel is unitriangular at every such coordinate. Hence a $`p`$-subgroup of index $`2^{O(W)}`$ suffices. Use subgroup trials and canonize the line under that $`p`$-group by the invariant flag argument for projective subspaces in the named-factor theorem. This step explains the stated restriction on local groups in other characteristics. Every exact map to the resulting line carries each equivariant description to its chosen image, so the resulting coset is complete. This proves the line theorem.

## Returning to homogeneous coordinates

**Coordinate theorem.** In the hypotheses of [Lemma 2.2 on homogeneous leaves](../FixedParameterCanonization/Mixed.md#lem-mixed), replace the bound there by

```math
                 2^{O(\log^2(d+2))}N^{O(1)} .
```

In particular the bound covers the construction of the table and the solution of any one entry under any supplied subgroup of its location stabilizer. No further recursive requests are made by an entry. The whole table has polynomially many rows in the original dimension, irrespective of the local lists used within an entry.

To prove this, let $`m`$ be the dimension of the homogeneous leaf over its endomorphism field and let $`a`$ be the degree of its permutation source. Put $`R_d=\lceil\log_2(d+2)\rceil`$ and assume $`a,m\le(2^{O(R_d^2)}N)^{O(1)}`$. The group $`H`$ acts linearly by $`\rho`$ on the leaf and is given on a permutation cover as in that lemma. Use the refined projections of YCL Lemmas 7.20 and 23.16. They have $`(m+2)^{O(1)}`$ labels and are jointly injective on the fourth tensor power. Their genuine linear transitions satisfy

```math
 \pi_\alpha D_{\alpha,g}=\rho(g)^{\otimes 4}\pi_{\alpha^g},
 \qquad D_{\alpha,g}D_{\alpha^g,h}=D_{\alpha,gh}.
```

The entry on input $`x`$ is $`x^{\otimes 4}\pi_\alpha`$ in the indicated space $`W_\alpha`$. All scalar changes here are fixed as part of the action. Fix a label $`\alpha`$ and $`J\le H_\alpha`$. We may treat any vector $`z\in W_\alpha`$. The zero case needs no restriction.

For the line through a nonzero $`z`$ use YCL Lemma 7.23 and Proposition 24.8. In their notation the projective action of $`H_\alpha`$ factors through $`\varphi:H_\alpha\to A_\alpha`$. There is a subgroup $`A_\alpha^1`$ with a cover $`\theta:\widehat G\to P_\alpha^1`$ where $`A_\alpha^1\le P_\alpha^1`$. Take

```math
             J_1=J\cap\varphi^{-1}(A_\alpha^1),
 \qquad      \widetilde J=\theta^{-1}(\varphi(J_1)).
```

Use subgroup trials for $`J_1`$ in $`J`$. Its index is at most $`[A_\alpha:A_\alpha^1]`$, and the slot tests of that proposition give the necessary orbit search and lifts. In a trial use the line theorem with the pulled-back ambient action of $`\widehat G`$ and the actual group $`\widetilde J`$. The kernel of $`\theta`$ acts by scalars. Project the answer by $`\theta`$ and take its full inverse image in $`J_1`$. The line action factors through both maps, so these are exactly all labels taking the translated line to its chosen image. Combine the tying trials.

We verify the parameters and the scope of the line theorem at this application. Use

```math
 u=\max(64,129\lceil\log_2(m+2)\rceil),\qquad
 \lambda=\lceil\log_2(u+2)\rceil.
```

A compressed alternating slot in YCL Proposition 24.8 either contributes letters of weight one or retains a permutation group on $`s_v+2<\lambda`$ letters, including the sign pair, represented by binary permutation matrices. A whole slot whose local group was removed contributes a trivial local position. All other whole slots use classical groups in the coefficient characteristic with natural width $`O(\log_2\mu(T_v))=O(R_d)`$, where $`\mu`$ is the minimum faithful permutation degree of the simple group. These alternatives give exactly the light and heavy group hypotheses above. The original coefficient representation on $`W_\alpha`$ does not change when a local group is given by matrices over another field.

By YCL Proposition 24.8 and Corollary 24.9, the number of positions is at most $`u`$, the least allowed $`r`$ is $`O(R_d+\log_2(2+\log_2(m+2)))`$, and

```math
 \log_2[A_\alpha:A_\alpha^1]+W+u
       =O(\log_2(a+2)+\log_2(m+2)).
```

The sum bound uses the permutation source of the original homogeneous leaf, before taking any tensor power. Squaring the estimate for $`r`$ adds at most $`O(R_d^2+\log_2(m+2))`$. All cover and list lengths and the construction cost including coset traversal are bounded by $`(2^{O(R_d^2)}N)^{O(1)}`$. This proves the required bound for the line calculation including every trial.

## Two scalar choices

To recover the exact vector in the coordinate, use the genuine matrices of $`J`$ after the preceding pullback. On the chosen line let $`e`$ be the vector with first nonzero coordinate one. A transported vector has form $`\gamma e`$. The actual line stabilizer has a character on $`e`$ with image of order $`b`$. Compute the character kernel, order and lifts as in YCL Lemmas 5.18 and 5.19. This includes the labels acting trivially in the formal projective cover. Since $`b`$ divides the order of a group on the original permutation cover, its prime factors are at most the cover degree. They can be found by trial division.

The possible multipliers form precisely the set of $`b`$-th roots of $`\gamma^b`$ in the coefficient field. Choose one from this common value alone by extracting roots in a fixed order of the prime factors, using deterministic finite field factorization with $`p`$ charged by value. Indeed if $`b=\ell b'`$ and the current value is $`\mu^b`$, all its $`\ell`$-th roots are $`\mu^{b'}\zeta`$ for $`\zeta^\ell=1`$. Every such $`\zeta`$ is a $`b'`$-th power in the cyclic group of $`b`$-th roots of unity in the field. Thus every chosen root admits a continuation. Lift the desired multiplier ratio and retain the whole character kernel. This is the scalar choice for a single coordinate, as in [the homogeneous entry argument](../FixedParameterCanonization/Mixed.md).

Canonize the list of these **vector** entries by a single table operation over the acting group, using their models and full cosets. The entries are not replaced by projective lines. Joint injectivity gives a common fourth tensor power. If it is nonzero, any two vectors yielding that power are proportional, by contraction in three factors with a linear functional nonzero on the first vector. Comparing a nonzero coordinate shows the ratio lies in the original field, and its fourth power is one. Thus the remaining stabilizer acts on the transported original vector with orbit of size at most four. Traverse this orbit, choose the least vector and retain all maps to it. A zero fourth power forces the vector to be zero. This last step gives the second scalar choice and proves the coordinate theorem.

The external table operation just described is for the whole leaf. The local frame and batch tables inside a single entry are solved on regular domains, so their sizes enter only its local cost. Consequently substituting the coordinate theorem for the earlier homogeneous bound preserves the polynomial counts of subsequent table requests.
