# Simultaneous multiplicity spaces and linked Sylow actions

## 1. A bound by the action on centers alone

Take a dense concise trilinear form over $k=\mathbb F_q$ with three named slots, ordinary stabilizer $G$ and characteristic $p$. Write $N$ for the explicit bit length. We use the [three-adjoint construction](../TensorAmbiguityAndWidths/Dimension.md), the [irreducible loss bound](../TensorAmbiguityAndWidths/Loss.md) and [filtered transport](../TensorAmbiguityAndWidths/Widths.md). Their pertinent statements are specified below. These are informal proofs, with the same dependencies as those results.

For an oriented pair $i\to j$ around the triangle let $A_{ij}$ consist of pairs of linear operators which give equal forms when applied respectively in slots $i,j$. Use opposite multiplication in the second coordinate. Write $J$ for the radical of an algebra, and $S=A/J$. Define
$$
 H=\ker\!\left(G\longrightarrow\prod_{i\to j}\operatorname{Aut}_k(S_{ij})\right),
 \qquad
 b(T)=\left|\operatorname{im}\!\left(G\longrightarrow
               \prod_{i\to j}\operatorname{Aut}_k(Z(S_{ij}))\right)\right|.
$$
The first map uses conjugation on both operators. Its kernel $H$ fixes every semisimple algebra element. At a slot with outgoing algebra $A$ and incoming algebra $B$, take the flag
$$
                   V^u=\sum_{i+j=u} J_A^i V J_B^j .
$$
On its grades the algebras commute. Matched simple factors $M_a(E)$ and $M_b(F)$ of their semisimple quotients and a field factor $L$ of $E\otimes_k F$ give a matrix algebra $M_{ab}(L)$. Its homogeneous part is a sum of $m$ natural modules. Use all nonzero parts on all grades of the three slots. An element of $H$ acts on each part by one matrix in $\mathrm{GL}_m(L)$ repeated $ab$ times.

Index the multiplicity spaces by $i$, let $M_i=L_i^{m_i}$ and let $H_i$ be the individual projected image of $H$ there. All data determining the spaces are computable with unique transcripts by Section 5 of the three-adjoint construction. The projected groups are unknown. Set
$$
 d_i=[L_i:k],\qquad Q_i=q^{d_i},\qquad
 R=\prod_i [\mathrm{GL}_{m_i}(L_i):H_i]_p,\qquad t=\log_q R .
$$
Here the subscript takes the $p$-part. This uses **individual** indices. No independence of the images is assumed, including among parts within a single grade.

**Theorem 1.** Fix polynomial budgets $B,B'$ in $2+N$. On the class
$$
                   R\le B,\qquad \max_i Q_i\le B',
$$
the following hold.

* Class membership has a UP test. Neither the number of parts nor the dimensions $m_i$ are bounded.
* For any proposed maps on the three centers, the exact comparison count with those maps is computable with a single verified polynomial-time transcript, including zero. This holds for both ordinary and prescribed-determinant comparison.
* A verifier has exactly one accepting word per realized triple of center maps, hence at most $b(T)$ on positive pairs. Polynomial $b(T)$ gives promise FewP. If polynomially many candidate triples covering all possibilities can be listed with unique transcripts, the total count including zero is in promise FUP, so both polarities are in promise UP.

By the last assertion one can use, for example, a bounded number of simple factors with arbitrary matrix sizes. A center map permutes matched factors and specifies one field isomorphism at each. The number of field isomorphisms per match is at most the degree. These checks need no restriction on the size of the stabilizer modulo the product of the three pair unit groups.

**Stronger convention.** In fact omit from the product $R$ any parts with $Q_i^{m_i}$ below a further fixed polynomial bound, using an intrinsic rule respected by comparisons. For example omit all such parts. They may have completely arbitrary images and dependencies. We call the remaining multiplicity spaces the selected spaces. All products defining the loss, and all lists of flags below, are on the selected spaces only. An empty selection has loss zero and maximum selected degree zero. The proof works for any such selection including the empty list. The selection must itself be computable in polynomial time with unique transcripts. With a common size convention for pairs, the two tensors must make corresponding selections for the specified center map.

## 2. Operations available with prescribed flags

The unit groups on the three pairs commute with one another because the algebras commute at shared slots. They normalize a comparison with specified center maps to induce the corresponding entrywise identifications on the matrix algebras, by innerness of the remaining matrix automorphisms. In particular the normalized self-comparisons with identity center data are precisely $H$. For a specified triple, reject incompatible sizes, grades and field maps. Use the fixed identifications of the three-adjoint construction. A normalized comparison then has free invertible maps on the multiplicity spaces, repeated across the natural modules, with arbitrary strict corrections on the original radical flags, subject throughout to the actual tensor equation. This description is exact by Section 2 of that construction. In particular an element of a semisimple quotient is detected on the grades, since an idempotent factor acting by zero there would lift to a strictly filtration-increasing, hence nilpotent, operator on a faithful module.

Suppose the chosen flags on each selected $M_i$ have grades of $k$-dimension at most $w$ with $q^w$ polynomial. For each such flag, preserve it in self-comparisons, or carry it to its specified counterpart in comparisons. Leave omitted spaces free. [Widths, Theorem 1](../TensorAmbiguityAndWidths/Widths.md) then gives counts, transporters, and stabilizer generators in polynomial time. It uses [Qiao and Zhang, Theorem 8.10](https://arxiv.org/pdf/2612.33273#page=96) on affine quotients.

Indeed refine each original grade first by parts, then by natural-module copies, then by the given flags within each copy. Use as generators the actual repeated actions of the parabolics, along with all original strict corrections. One can enumerate the individual fields here, and ordinary elementary generators and invertible diagonal entries suffice. Thus repeated matrices stay linked. One can also require trivial action on chosen grades by restricting the generating sets. For a transporter use adapted source and target bases and the fixed field identifications. Determinant triples may be imposed. All choices use fixed orders and the arithmetic verification of the three-adjoint construction.

Write $\Gamma$ for the joint image of $H$ on the selected spaces. This separates the Sylow calculation from any kernels or omitted actions. Guess one tuple $z$ of complete $L_i$-flags, using unique echelon codes. Compute generators for
$$
                 P=\Gamma\cap\prod_i U_{z_i}
$$
by projecting the self-comparison group required to act trivially on each selected one-dimensional grade. Here $U$ denotes a full upper unitriangular group. Compute orders of $P$ and its individual projections $P_i$ by triangular group operations. Test that $\prod_i[U_{z_i}:P_i]\le B$.

Enumerate the flags fixed by $P_i$ and take their product list. A $p$-group of order $Q^{\binom m2-u}$ fixes at most $Q^{2u}$ complete flags on an $m$-space over size $Q$. Indeed when the common fixed space has dimension $a$, there are at most $Q^{2(a-1)}$ first lines and taking the quotient by one costs a kernel of size at most $Q^{m-a}$, dropping loss by at least $a-1$. Recurse by linear algebra. Thus there are at most $B^2$ tuples. Reject if any listed tuple gives a strictly larger strict group. This makes $P$ Sylow since a containing Sylow would fix a listed tuple. Conversely every Sylow is obtained this way. Now the tested product is exactly $R$, and every listed tuple has the same strict group.

## 3. Which coarser flags to use

For a tuple in this list, use bases adapted to its flags. A window of $b\ge2$ positions in space $i$ means a consecutive interval of basis indices. On $P_i$ the corresponding triangular subquotient is a group image. Its loss in base $Q_i$ is $\binom b2$ minus the base-$Q_i$ logarithm of its order. Write $t_i=\log_q[U_{z_i}:P_i]$, so that $\sum_i t_i=t$.

Use an absolute positive rational $c$ from [Loss, Section 2](../TensorAmbiguityAndWidths/Loss.md). The input statement there is that an irreducible group on $b\ge2$ dimensions over a finite field of size $Q$, omitting $\mathrm{SL}_b(Q)$, loses at least $c b^2$ in base $Q$ on its Sylow $p$-order. Its proof includes the large primitive group theorem. Integer powers suffice to compare orders to these thresholds.

* Select all windows with loss at least $cb^2$. Form $P^*$ as the subgroup of $P$ acting trivially on all these windows.
* Mark all internal cuts of every window on which $P^*$ acts trivially. One coarsening erases all marked cuts.
* For every cut $j$ in each space take the homomorphism from $P$ to $(L_i,+)$ recording the adjacent entry in position $(j,j+1)$. Group the cuts by **equality of kernels in the joint group $P$**. For each class use one coarsening erasing all its cuts, keeping the others.

All these computations use triangular groups only. In particular, to kill the action on a window take kernels on successive upper diagonals in order. To test kernel inclusion of adjacent maps evaluate one on generators for the kernel of the other. Include the original tuple among the coarsenings.

**Width bound.** In space $i$ greedily take disjoint selected windows longest first. Their summed squared lengths are at most $t_i/(c d_i)$ by projecting onto disjoint triangular coordinates. All selected windows lie in the corresponding chosen ones extended by their length on either side. Thus the total number of their triangular entries, counted once per position, is at most $9t_i/(c d_i)$. Across all spaces this gives
$$
                   \log_q[P:P^*]\le 9t/c .
$$
Each projection of $P^*$ therefore has loss at most $(t_i+9t/c)/d_i$ in base $Q_i$. Every marked adjacent entry is zero on it. Counting possible entries bounds the number of marks in that space by this same quantity. There is no need to bound the sum of the losses of $P^*$ across all spaces.

For a common-kernel class with $h>0$ cuts in space $i$, all $h$ entries are determined by just one of them on $P_i$. Indeed the kernel relations on $P$ descend under its surjection onto $P_i$. Thus $h-1\le t_i/d_i$. This remains true if their images are proper additive subgroups. Every coarsened grade consequently has $k$-dimension at most
$$
                2\max_i d_i+(1+9/c)t ,
$$
with the omitted spaces subject to their separate polynomial bound. The exponential in this dimension to base $q$ is polynomial. This is important when one class runs across arbitrarily many spaces. Enumerating every joint change of lines could be exponential even at zero loss.

Compute the full stabilizer inside $H$ of each coarsening of each listed tuple by Section 2. Pool the resulting generators.

## 4. The pooled generators give all of $H$

Choose for the proof a composition series of each selected space for $H$, over its own field. Some listed tuple refines them all, by triangularizing the action of $P$ on each grade. Fix such a starting tuple. The following details explain why the common-kernel rule works also for arbitrarily many linked actions.

A composition grade of dimension $b\ge2$ is exceptional if the induced group omits $\mathrm{SL}_b$. Otherwise its projective image contains a nonabelian simple $\mathrm{PSL}_b$, except for $b=2$ and $Q_i=2,3$. Use the names simple and small for these two nonexceptional cases respectively. One-dimensional grades have no refinement choices. Every exceptional grade is selected in the window test, since Sylow images are Sylow. Thus $P^*$ acts trivially on exceptional grades. On every nonexceptional grade $P$ induces a full unitriangular group, which fixes a unique complete flag.

**Simple grades.** Pass to the image on all composition grades, taking projective images on nonexceptional ones. Its perfect residual, the last derived subgroup, is trivial on small grades and maps onto each simple $\mathrm{PSL}$ by perfectness and the abelian diagonal quotient. On the simple grades it therefore gives diagonal copies on disjoint classes, with possible isomorphisms between coordinates. Indeed, in adjoining a coordinate to a subdirect product the kernel on the previous coordinates maps either onto the new simple group or trivially. In the second case a surjection from a product of simple copies factors through one copy, by normality and commutation.

Intersect this perfect residual with the kernel on exceptional grades. Its simple projection is a normal subgroup of the diagonal product, hence a subproduct. This follows by commuting a nontrivial coordinate with its simple factor. Call the retained classes free. Every element trivial on exceptional grades is projectively trivial on omitted simple classes. Its commutators with the perfect residual have trivial projections there, and the projective centralizer of $\mathrm{PSL}$ in $\mathrm{PGL}$ is trivial. Indeed a lift acting by scalar corrections on $\mathrm{SL}$ gives a trivial character by perfectness, and the elementary matrices have only scalar centralizer. In particular all cuts inside omitted simple classes are marked.

In a free class the projective coordinates of any element correspond under the identifications in their conjugation actions, by normality of the diagonal product. On $P$ the actions are inner since the diagonal quotient is prime to $p$, so the projected Sylow groups correspond. A flag is identified with its upper unitriangular Sylow subgroup. Matched isomorphisms of simple groups therefore identify flags, the starting flags included. They identify the panels through the starting flags as well. Indeed the panel stabilizers are the atoms above the Sylow normalizer by [Panels, Section 2](../TensorAmbiguityAndWidths/Panels.md), also in the special-linear group modulo scalars. In particular ranks agree by counting atoms, and field sizes agree by counting alternates in a panel. No advance assumption of equal fields in a class is needed.

In a panel the kernel on alternatives of the action of $P$ is exactly the kernel of the corresponding adjacent entry. This follows on its two-dimensional subquotient, where the unitriangular action translates the alternative lines by that entry. Since the panel actions in the class correspond equivariantly, **all cuts affected by a single matched panel move have the same kernel**. The move is available with all other flags unchanged by the free diagonal subgroup. Hence it lies in a computed coarsening stabilizer. Full flags in one grade can be reached from any one by successive panel changes, by adjacent elimination. The moves at the starting flag suffice in the generated subgroup. Transport them along any walk already realized to obtain all panels at the current flag. This reaches all attainable choices in the class independently.

**Small grades.** We give the argument separately since a subgroup of translations may impose many additive dependencies. The small grades have a common field size $2$ or $3$ when present, because the characteristic is fixed. Their projective groups are $S_3$ in the first case and $A_4$ or $S_4$ in the second. Use affine coordinates on their lines with the current lines as zero.
The regular translation groups $W_j$ are copies of $\mathbb F_3$ or $\mathbb F_2^2$ respectively. Their linear groups are $C_2$ or $C_3,S_3$, respectively. Each $W_j$ is a simple module for $H$ under conjugation. Within each isomorphism type the linear parts correspond. Since $P$ fixes the zeros, all cuts of this type have equal kernels on $P$.

Project $H$ onto exceptional and small grades together, still projectively on the small ones. In this image take the kernel on exceptional grades and, for field size three, intersect also with the product of the alternating groups on the small ones. Denote the result by $M_0$, and put $J_0=M_0\cap\prod_j W_j$. Then $[M_0,M_0]\le J_0$ because the indicated quotients by translations are abelian. The invariant subspace $J_0$ splits across the isomorphism types, since it is a submodule of a direct sum of simples, and a simple summand can project nontrivially only onto copies of its own type.

Call a type active if the kernel in $P$ on exceptional grades acts nontrivially there. Inactive types have all their cuts marked by the $P^*$ test. In an active type choose a witnessing element $a$. Its image lies in $M_0$, since a $3$-element is even. It acts linearly without nonzero fixed vectors on the whole type, and also on its quotient by the corresponding part of $J_0$ by coprime averaging. In this last affine quotient every $g$ in the projected group fixes zero. Indeed $a^{-1}gag^{-1}$ belongs to $M_0$ and commutes with $a$ modulo $J_0$. Thus it fixes the unique fixed point of $a$, so $gag^{-1}$ fixes zero as well, implying $g(0)=0$.

All attainable tuples for the active type are therefore translates by its part of $J_0$. Each can be realized leaving the other flags unchanged. Lift the corresponding pure translation. It fixes exceptional grades and therefore omitted simple grades. Correct any free simple movements by the independent diagonal groups. The entire resulting motion is contained in a single common-kernel coarsening stabilizer. In particular the algorithm need not list the translation orbit.

**Conclusion.** All changes on exceptional, omitted simple and inactive small grades that are attainable while preserving the other flags belong to the stabilizer erasing the marked cuts. For any element of $H$ we can first cancel its changes on free simple classes and active types by elements already in the generated subgroup. The residual element lies in this last stabilizer. This proves that the pooled generators give exactly $H$, with the kernel on omitted spaces included automatically.

## 5. Choosing the flags uniquely

Every invariant subspace of a selected space occurs as a cut of a listed tuple by triangularization on the subspace and quotient. Check these subspaces for invariance under the pooled generators. In each selected space take a composition series by successive minimal strict enlargement in this invariant list, resolving ties by a fixed order of reduced bases. The complete filtered list makes this choice independent of the proposed flags. Require the guess to refine these canonical series.

Call a composition grade large if its dimension over $k$ exceeds
$$
                   D=2\max_i d_i+(1+9/c)t .
$$
All large grades are free simple by the marked-window bound. All copies in such a class are large. The classes are now identified without guessing any isomorphisms of simple groups. On two large grades in one class the joint image of $P$ has order equal to that on either grade. On two in different classes the order is the product, since the joint image of $H$ contains independent projective simple groups and the image of $P$ is Sylow. Scalars have order prime to $p$. These tests use triangular operations in the current flags.

In each large class require the flag on the first grade in a fixed order to be the reference flag in a fixed echelon basis of that subquotient. This fixes the flags on all its copies uniquely, because the Sylow image on a copy is determined by that on the first grade. Such simultaneous choices exist by the independent free actions. Thus every surviving proposal has the same large-grade flags.

Let $L$ be the subgroup of $H$ preserving these large-grade flags. Compute it again by Section 2 on the canonical series, refining only the large grades by their specified flags and leaving every other composition grade free. The bound $q^D$ is polynomial. The input to this calculation, including all orders and basis rules, is now identical for every surviving proposal. Use these new generators with the specified ordering.

The group $L$ contains a Sylow of $H$. Indeed the guessed Sylow of $\Gamma$ lifts to one of $H$ by taking a Sylow in its preimage. Compute a specific Sylow of $L$ as follows. Use its joint permutation action on the disjoint union of the vectors of the new grades of the selected spaces, and of the full omitted multiplicity spaces. These sets have polynomial total size. Use [Kantor's polynomial-time Sylow algorithm](https://www.sciencedirect.com/science/article/pii/0022000085900522) in this permutation image, with fixed algorithm and generator orders. Take the full preimage, lifting generators and the kernel by the group operations of Widths. It is a Sylow because the kernel acts strictly triangularly in all the original spaces and is a $p$-group.

Use this specific subgroup to choose complete flags refining the canonical series in the selected spaces. Keep the large flags, and on each other composition grade repeatedly take the first common fixed line in a fixed basis order, then continue on the quotient. The field sizes are polynomial, and nonzero fixed spaces are guaranteed. Require precisely this tuple as the original guess.

This tuple passes. Its strict intersection is the image of the chosen Sylow, its computed invariant series and large classes are the same intrinsic ones, and its large flags are unchanged. The fresh calculation of $L$ therefore makes the same choices. Uniqueness follows in reverse from uniqueness of the large flags and the fixed calculation. All omitted actions are handled inside the transporter. This proves the UP membership test.

## 6. Counting

The orbit size of the large flags is the product over large classes of
$$
                  \prod_{r=1}^b\frac{Q^r-1}{Q-1}
$$
for the dimension $b$ and field size $Q$ of one grade in that class. Indeed flags in one class correspond to one common Sylow image, and classes move independently. Multiply by the computed order of $L$ to obtain $|H|$. The determinant image of $H$ on the original three slots is generated by the pooled generators and has size at most $(q-1)^3$.

On a pair of inputs in the class, run the unique tests independently. For a proposed center map use the normalized problem of Section 2. The chosen source tuple need not map to the chosen target tuple. Compare it with **all** target tuples fixed by the selected target Sylow image, using the specified center map to identify multiplicity labels and their field embeddings. If a normalized comparison exists, it transports the source $H$ onto the target counterpart by conjugation, hence transports Sylows. Correct by a target element conjugating the transported Sylow to the chosen one. Consequently one of these polynomially many flag transports succeeds. Conversely every success is a normalized comparison. Take the first success by a deterministic rule. If all fail the count is zero.

The normalized comparisons form one coset of $H$, so their determinant triples are exactly the corresponding coset of the computed image, each with multiplicity $|H|$ divided by that image size. Use the following conversion for the original comparisons.

Let $P_A=\prod A_{ij}^\times$ and let $P_c$ be its kernel on the three semisimple algebras by inner automorphisms. Every original comparison with the proposed center maps occurs exactly $|P_c|$ times as a normalized comparison times an element of $P_A$, because the normalizing equation specifies one fiber of the surjection onto the product of inner groups. Orders follow from the orders of the general linear groups on the factors and a factor $q^{\dim J}$ for each radical. For $P_c$ use scalar groups on the factors. The determinant image of $P_A$ is obtained as in Section 2 of the three-adjoint construction. Each simple factor contributes every ground-field scalar raised to its outgoing and negative incoming module multiplicities, by surjectivity of the finite-field norm. Each image value has equal multiplicity. Convolve the two determinant counts, take the prescribed triple or sum all triples, and divide by $|P_c|$. In particular normalization need not preserve the individual determinants. This proves Theorem 1.

## 7. An example with unbounded residual projective action

For $s\ge2$ take $A=M_s(R)$ where $R=k\oplus U$ with $U^2=0$ and $m=\dim_k U\ge1$. Use the concise trilinear form
$$
                         T(X,Y,\lambda)=\lambda(XY)
$$
on $A,A,A^*$. Here $q$ can be fixed and $m$ arbitrarily large.

The pair algebra on the first two slots is precisely right and left multiplication by the same element, by setting $X$ and $Y$ in turn equal to the identity. For a pair involving the third slot, moving the operator to the output gives the left multiplications on the first slot or right multiplications on the second, with the corresponding duals. Indeed an identity $a(X)Y=b(XY)$ forces $a=b$ and $a(X)=a(1)X$, and the other side is analogous.

All three semisimple quotients are split $s$ by $s$ matrix algebras. On either input the combined filtration is $A\supset M_s(U)\supset0$. On the dual it is $A^*\supset M_s(U)^\perp\supset0$, since the images of dual multiplication by radical elements span precisely the annihilator of the radical. For the latter equality, their common preannihilator consists of the elements killed by radical multiplication, exactly $M_s(U)$ for $m>0$. The multiplicities are therefore one and $m$, in reversed order on the dual.

Every element of $\mathrm{GL}(U)$ extends entrywise to an algebra automorphism and hence to a comparison, using the inverse dual on the last slot. These maps act identically on the semisimple quotients. They induce the full general linear group on each large multiplicity, by the natural or dual action. Thus $R=1$, there is just one center map, and all counts have unique transcripts. Nevertheless $[G:K_1K_2K_3]\ge|\mathrm{GL}(U)|$ for the three slot-projection kernels $K_i$. Their product acts on the first slot by left and right multiplication. If such an action fixes the identity, it is inner conjugation and fixes every central matrix, whereas a nonidentity element of $\mathrm{GL}(U)$ moves some central matrix. The large multiplicities are genuinely linked. Listing their projective matrices would already cost at least $|\mathrm{PGL}_m(k)|$ words.

The reduction does not control every tensor. When the three pair algebras are scalar it can still require large projected Sylow groups on the original slots. Unrestricted FewP remains open in this argument.
