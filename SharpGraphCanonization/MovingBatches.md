[Corrections and proof guide](Audit.md) · [Sources](Sources.md)

# The full fiber in a moving light batch

This supplies details of the subgroup and cost steps of [Light](Light.md). Use [YCL](Sources.md#ycl), Definitions 6.26, 6.34 and 6.35. In a local position of a type $`j`$ the group $`G_i`$ is the prescribed **ambient** group $`L_j`$. The width is computed from this group even if the current subgroup has a smaller local image. Keep these widths when passing to a complement. A complementary letter set of size below five has trivial action. Omit all its letters in the child. On the batch side the alternating actions of degrees three and four are retained.

## A class at one batch

Fix an ordered ambient basis. For a batch $`B`$ put $`Y=\widehat Y_B`$ and
```math
 U=\langle x\rho(y):y\in Y\rangle,\quad
 A=\{c|_U:c\in C,\ Uc\subseteq U\},\quad
 P=\{a\in M_B:U\rho(a)c=U\text{ for some } c\in C^\times\}.
```

For $`a\in P`$ choose $`s(a)=(\rho(a)c_a)|_U`$ preserving $`U`$. By YCL Lemma 6.38 its ambiguity is exactly an $`A`$-unit on the right. It normalizes $`A`$ and commutes with the $`Y`$-lifts on $`U`$. For a triple $`\xi=(I,U_0,J_0)`$ set
```math
 L_\xi=\{a\in P:a\text{ fixes }I\cup U_0\text{ trivially and }J_0\text{ pointwise}\},
 \qquad D_\xi=\sum_{a\in L_\xi}s(a)A .
```
Trivial fixation includes the local arrow. The product defect of $`s`$ is an $`A`$-unit. In particular each summand is independent of the chosen lifts. The resulting space is an algebra, and $`s(a)^{-1}D_\xi s(a)=D_{\xi^a}`$ for every $`a\in P`$.

The description is the class of $`(U,(xD_\xi)_\xi)`$ modulo one simultaneous $`C`$-unit. An equivalent generator $`xc`$ of $`xC`$ has span $`Uc`$ and the conjugate algebras on it. At a fixed span every such change acts by an $`A`$-unit, and $`x c D_\xi=xD_\xi`$. Thus equality of classes is tested by matching spans modulo units and then comparing the **whole** list after any one alignment. At fixed span an $`A`$-unit can be chosen independently in an equation for one row because it has no effect on any row. This fact does not permit independent choices of the permutation label.

A move $`h`$ carrying $`B`$ to $`B'`$ also carries $`Y,M_B`$ and the defining subgroups of the triples to their counterparts by conjugation. If $`U'=U\rho(h)c`$, conjugation by the indicated isomorphism of spans transports the corrected lifts modulo $`A'`$-units, since it transports the restriction algebra and conjugates the ambient lifts up to scalar. Thus this test for equality of descriptions is equivariant across batches, including before imposing the cut signs.

## Two distinct subgroups

Work at a model batch in its actual setwise stabilizer. Try the cosets of its intersection $`H_0`$ with $`M_B\times Y`$. The index bound $`48^{|B|}`$ of YCL Lemma 6.36 includes the short complementary pieces. In each trial use the projection $`J`$ of $`H_0`$ on $`M_B`$ for canonizing the span class. The pure permutation subgroup is a stabilizer of a **set**, consisting of the identity point in each local regular fiber. There are at most $`\prod_{i\in B}|G_i|`$ possible images of this set, since each contains exactly one point in each fiber. This index bound works inside any $`J`$, regardless of whether the pure permutation subgroup is normal. Subgroup trials and the two-unit matrix calculation in [Letters](Letters.md) return all labels in $`J`$ to a common span class. In particular using a different row basis has no effect on that class, since all basis changes are available in the left matrix algebra. Choose a concrete common span $`U`$ by the winning matrix and align the input there.

Pull back the answer to $`H_0`$. Its target stabilizer is precisely
```math
 T=\{(a,b)\in H_0:a\in P\}.
```
For the test algebras compute $`P`$ in the full $`M_B`$ at $`U`$ by a separate span call. This can be much larger than the projection of $`T`$. For the true label fiber the distinction matters. For example, on a diagonal subgroup of a product both projections can be surjective while fixing the first component forces the second to be the identity.

At a model triple let
```math
 T^0_\xi=\{(a,b)\in T_\xi:a\in L_\xi\},
 \qquad R_\xi=\operatorname{pr}_Y(T^0_\xi).
```
Try the cosets of $`T^0_\xi`$ in the actual stabilizer $`T_\xi`$. At each trial translate the row first. For $`(a,b)\in T^0_\xi`$ one has
```math
 (xD_\xi)s(a)\rho(b)=(xD_\xi)\rho(b).
```
Indeed $`s(a)`$ and its inverse are in $`D_\xi`$. This identity holds also for every translated row at that triple. If $`R_\xi`$ gives a coset $`D`$ to its winning row, the exact solution inside this trial, before prepending its representative, is
```math
 \{(a,b)\in T^0_\xi:b\in D\}.
```
Membership in $`T^0_\xi`$ is essential. This preimage keeps the entire kernel and imposes every original correlation. The child is legitimate since $`U`$ is invariant under the **full** $`Y`$, and $`D_\xi`$ commutes with its lifts there. The zero input and a complement with no moving or local positions require no further call.

Store the common row and its located coset. The table procedure compares all rows under $`T`$ using those records. A branch attaining the selected description has the same $`H_0`$-orbit of descriptions as every other winning branch, so has the same chosen span and row list. Taking all ties therefore returns all achieving labels at the model batch. The second table procedure over moving batches uses only these stored cosets. In particular the span trials and the two table procedures do not cause repetitions of any child request.

## Recovering exact labels and charging the trials

Let $`S`$ be the final stabilizer of the batch table. For a perfect $`K\le S`$ with support size at most $`t`$ choose a batch containing that support. It fixes the complement trivially, and parity on every cut is trivial. Use the current span at this batch and the current generator $`x`$. Because descriptions are classes, every $`a\in K`$ admits a correction to the same span. Every such correction satisfies
```math
 (xD_\xi)s(a)=xD_{\xi^a}.
```
Thus $`xs(a)=xd_\xi`$ for some $`d_\xi\in D_{\xi^a}`$. Both operators commute with $`Y`$, so they agree on its translates of $`x`$ and hence on $`U`$. Since $`\xi\mapsto\xi^a`$ is a permutation, $`s(a)`$ is in every test algebra. Its inverse belongs as well by inverse closure in finite dimension. YCL (6.62) gives $`s(a)\in A^\times`$. Lift this unit to $`C`$ to see that $`x\rho(a)C=xC`$.

For each support take the terminal derived group of the kernel of the action off that support. It is perfect and contains every perfect subgroup of this kernel, by induction on the derived series. Their join over supports of size at most $`t`$ is consequently the normal group $`K_t(S)`$. There are at most $`2^u`$ supports. By normality it fixes the entire residual orbit, so a coset calculation with the solvable subgroup of YCL Lemma 6.23 restores every label on multiplying back by $`K_t(S)`$. This is the terminal step of [the earlier mixed proof](../FixedParameterCanonization/Mixed.md#lem-mixed).

Let $`\lambda=\lceil\log_2(u+2)\rceil`$, $`t=\lambda^2`$, and let $`a_i'`$ be the retained widths. At any node, the log number of recursive children is at most the maximum over its batches of
```math
 O\left(\lambda^4+|B|+\sum_{i\text{ in the seed}}(1+\log_2 a_i')\right).
```
To use this inequality along a path one must charge the actual child. The seed class and seed size are fixed at the node, so all seeds have the same charge. The numbers of extra sets and triples and the index for the triple trials together cost $`O(\lambda^4)`$ bits. For the cut trials $`|B|`$ differs from the fixed seed size by at most $`\lambda^2`$. Consequently the same upper bound holds with **any** chosen batch there. Also $`1+\log_2 a_i'=O(w_i)`$ because the log local order is at most $`w_i^2`$. The seed and cut charges sum to $`O(W)`$ as their positions disappear. There are at most $`\lambda^2`$ whole-class steps and $`2\lambda^2`$ other steps because widths are inherited and a partial step removes at least $`u/(2\lambda^2)`$ positions. Hence the overhead is $`O(\lambda^6)=O(u)`$. Adding one leaf per node to charge its local cost, the maximum path product bounds the total number of leaves by induction. All local sizes and operations are as in the light theorem. This proves the asserted $`2^{O(W+u)}N^{O(1)}`$ bound.
