# Extending through a nonzero semisimple restriction

Work over $k=\mathbb F_3$. Given trilinear forms $T,T'$ in three modes, suppose subspaces $X_i$ and $X'_i$ are marked and the three quotient isomorphisms are prescribed. The task is to recover the determinant triples of **all** transporters respecting those data. No maps on the subspaces or choices of complements are prescribed. Write $N_i$ for the mode kernels of the restricted form on $X_1\times X_2\times X_3$ and $A_i=X_i/N_i$. These kernels need not be kernels of the original tensor.

Suppose the induced concise restriction is a semisimple multiplication form
$$
\sum_j \operatorname{Tr}_{E_j/k}\operatorname{tr}(x_j y_j z_j),
\qquad x_j,y_j,z_j\in M_{d_j}(E_j)
$$
for finite extensions $E_j/k$. The same promise is made on the target. Only the restrictions are constrained. Terms involving one or more quotient directions are arbitrary.

**Results.** With an ordinary tensor isomorphism decision oracle one has the following deterministic reductions.

1. If all $N_i=0$ and each $d_j$ is even or one, the determinant set is recoverable in polynomial time. Matrix sizes and extension degrees are unlimited.
2. For all $d_j=1$, allow arbitrary $N_i$. There is a polynomial bound in the table length and a smoothness parameter $B$. The basic sufficient condition is that each $|E_j|-1$ has largest prime divisor at most $B$. A stronger version below only requires this for certain **residual subfields** defined by mixed terms. Thus even fields of uncontrolled multiplicative order are admissible when the residual subfields are small.

The second result needs the fixed-head lifting argument from *Determinant recovery at bounded three-sided slice rank*, but no slice rank bound. Both results concern the full extension. An abstract isomorphism of the restrictions alone may fail to extend. All uses of the oracle below preserve the original tensors and every earlier required marking.

## Coordinates and permitted tests

The standard reduction for simultaneous tensor systems of bounded order to ordinary three-tensor isomorphism allows named maps, subspaces, quotients and fixed labels, by the packing argument in *Determinant transport through large nonsplit simple factors* and [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135). A subspace is included by an injective arrow and a quotient by a surjection. A map required on a quotient can be pinned by naming corresponding basis vectors. For clarity, a constant one-dimensional space can be fixed by its nonzero multiplication tensor.

The restriction coordinates can be supplied or recovered. Regard the third mode as dual output. The algebra of pairs acting on the first input and output with $bT(x,y)=T(ax,y)$ on the concise restriction is left multiplication, by setting inputs equal to one in hidden coordinates. Its first module is regular. Use the analogous right algebra on the second input. Explicit finite algebra decomposition over the fixed field is polynomial by [Rónyai's theorem as stated in Ivanyos and Qiao, Theorem 19](https://opus.lib.uts.edu.au/bitstream/10453/130877/1/main_arxiv_v2.pdf). In a regular module over $M_d(E)$ take a basis $w_i$ over $E$ of the first diagonal corner and use $\sum_i e_{i1}w_i$ as generator. Sum over factors. These two generators give elements $a,b$ corresponding to hidden units. The product on the output $T(R_b^{-1}x,L_a^{-1}y)$, where $R_b=T(-,b),L_a=T(a,-)$, is $x(ab)^{-1}y$ in hidden coordinates. Decompose this unital algebra and identify its dual by the displayed trace pairing. Match field models of the same degree by finite-field factoring. Record all basis changes for the final signs.

The first two maps of any core transporter, after relabeling equal blocks, are
$$
x\mapsto P x^\sigma Q^{-1},\qquad y\mapsto Q y^\sigma R^{-1},
$$
and the third is $z\mapsto R z^\sigma P^{-1}$. Here the three matrices are units and $\sigma$ is a common field isomorphism. Indeed evaluation at units writes a bilinear isotopy as an algebra isomorphism with independent left and right unit multiplications. Apply Skolem–Noether and trace duality. The action on the center by conjugation of scalar multiplication operators is therefore the common block permutation and field map. This action can be marked: add a space of scalar operators, evaluated on the first mode of the concise restriction, and its action is uniquely forced by faithfulness.

First find one extendible center map and generators for the projected source automorphisms on the center. Use the finite list consisting of each block idempotent and the Frobenius conjugates of a field generator on each block. It spans as an algebra, has polynomial size, and every possible center map carries the list to the target list. Pin images successively by testing all candidates. For generators, stabilize earlier list entries and find one extendible image representative for each possible next image, completing the list by the same tests. The resulting transversals generate by the stabilizer chain. Only projected maps are needed. Field generators can be obtained by combining generators of the prime-power degree subfields, or by using the union of their conjugate lists instead. In each prime-power degree subfield it suffices to choose an element outside the unique maximal proper subfield.

In each projected case it remains to find **one** determinant triple of a lift, together with the determinant subgroup for source automorphisms trivial on the center. Indeed determinants are homomorphisms, so the signs of arbitrary lifts of the projected generators and the signs of the kernel generate the full image. All searches include the quotient pins (identity for source automorphisms). An empty first search reports non-equivalence.

## Concise restrictions

On each even block the left and right multipliers contribute determinant one, since each determinant is a norm raised to the even matrix size. The fixed center map gives the contribution of coefficient maps and block permutations. On a field block the remaining maps are multiplications by three scalars of product one. Their determinants are their quadratic characters since norm to $k$ equals the quadratic character.

Each individual sign can be tested with an ordinary marking. Identify the two field models according to the already fixed center map, so that the tested mode map on this block is $x\mapsto a x$. To require $a\in c(E^\times)^2$ introduce two auxiliary copies of $E$, with scalar actions of the center marked, forcing their maps to be multiplications by $b_1,b_2$. Identify the copies by an identity arrow, so $b_1=b_2$. Use the product from these copies into the tested block, ordinary multiplication on the source and $c$ times multiplication on the target. The equation is precisely $a=c b_1^2$. A nonsquare $c$ can be found by successively extracting square roots starting at $-1$ until the order cannot be doubled. Thus one may pin signs successively and read off a lift's three determinants without constructing its matrices.

For the kernel on the center, the field signs form a binary vector subgroup. Obtain generators by the same chain of individual sign pins, keeping earlier signs trivial when probing the next sign, and completing each successful prefix. This requires polynomially many calls. Since the $X_i$ have no restricted kernels, quotient and restricted determinants now give the total signs by block triangularity.

## Invisible restricted kernels and residual subfields

Assume now the active core blocks are fields. Fix a projected center map as before. On the active spaces the unknown maps are scalar multiplications block by block in the aligned coordinates. We explain how to restrict each possible scalar $a$ to a computable coset $a_0 D^\times$ of a subfield $D\subset E$ before needing any smoothness. Using $D=E,a_0=1$ throughout is always valid.

Choose a different mode $j$ from the tested mode $i$, and a named head vector in the remaining quotient. Evaluate $T$ with this head lift, the variable from $X_i$, and the other variable in $N_j$. This gives a map $X_i\to N_j^*$ independent of the head lift, since $N_j$ kills the all-tail restriction. Project its kernel to $A_i$, then to the tested field block, to get a subspace $S\subset E$. The target yields $S'$. Every lift necessarily carries $S$ to $S'$. Use all these pairs, with the prescribed head correspondence. Compute the linear spaces
$$
D=\{b\in E:b S\subset S\text{ for all pairs}\},\qquad
Z=\{b\in E:b S\subset S'\text{ for all pairs}\}.
$$
The first is a finite subring containing one and therefore a field. Reject different dimensions in a matched pair or $Z=0$. Any nonzero $a_0\in Z$ gives equality in each inclusion, and $Z=a_0D$. In particular $[D:k]$ divides the dimension of every nonzero $S$. One subspace of dimension coprime to $[E:k]$ reduces this component to the base field.

Let $B$ bound the largest prime factors of all the resulting $|D|-1$. The subfields are source invariants and are unchanged in source automorphism tests. Trial division through $B$ suffices. To probe $a\in c(D^\times)^t$ for $t\mid |D|-1$, use the square marking with the following changes. Constrain the auxiliary scalar $b$ on $E$ to preserve the subspace $D$, forcing $b\in D^\times$. Successive squaring and multiplication of auxiliary copies along a binary addition chain force multiplier $b^t$ on another copy. Use an arrow from this copy into the tested block with target scaling $c$. This is equivalent to $a=c b^t$. It costs polynomial size even for exponentially large $t$.

Enumerate the cosets one prime refinement at a time, from $t=1$ to $t=|D|-1$. For a refinement $t\mapsto t\ell$ choose an element $z$ of $D^\times$ which is not an $\ell$-th power. It is found by factoring the degree-$\ell$ cyclotomic polynomial for a primitive $\ell$-th root, then extracting $\ell$-th roots while possible by small-characteristic factoring. The final element has full $\ell$-part order. The $\ell$ powers $z^{tj}$ for $0\le j<\ell$ give the needed representatives of the smaller cosets inside the old subgroup. At most $B$ tests per step suffice. Apply this in succession to every active scalar, using the identity branch for the stabilizer chain and completing successful prefixes to obtain representatives. The result is one extendible active map and generators for the active projection of the center kernel, now with the actual active matrices known.

## Finishing without a global witness assumption

At this stage we know the graded maps on both $A_i=X_i/N_i$ and the original heads. The induced maps on the full quotients by $N_i$ still have off-diagonal entries from the heads to $A_i$. For each head basis vector, its image modulo $N_i$ has fixed head component. Read its active component one coordinate at a time by taking the further quotient by the still untested active directions and pinning the class of that basis vector. On source and target use corresponding directions under the known active map. These tests are ordinary quotient markings, preserving all earlier pins. For the kernel fixing graded maps, these entries add under composition. Thus the successive tests are a stabilizer chain of indices at most three, giving generators of this last projected kernel as well.

We have reduced every needed lift to a prescribed map on the quotients by $N_i$. The product on $N_1\times N_2\times N_3$ vanishes. Apply the fixed-quotient portion of *Determinant recovery at bounded three-sided slice rank* with tails $N_i$. This part is polynomial for arbitrary head dimensions since it uses linear morphism spaces, isometries of a finite algebra and a translation image, with no search for subspaces or quotient maps. It supplies signs for each projected representative and all signs in the final kernel. The original marks impose no further conditions: fixing the full quotient maps already fixes their action on $X_i/N_i$ and on the original heads, and the auxiliary scalar tests constrain only those projected maps. Combining images up the successive kernels proves the second assertion.

This handles nonzero restrictions with arbitrary interactions between the restricted kernels and the remaining arguments. It does not assume that a core isomorphism, a list of scalar signs, or a solution of the subfield equations lifts. Only ordinary queries on the full tables make that decision.
