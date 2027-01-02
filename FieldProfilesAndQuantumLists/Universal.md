# The existential theory of the coefficient field in one cubic graph

A single graph suffices to test the solvability of **every** finite system of polynomial equations over the ground field. Only the binary dimension varies. In fact the test is complete for succinct systems. The limit of the optimal normalized rank sum is an explicit integer independent of the field in the stated models. A single unit in the finite-order numerator carries the answer.

## 1. Statement

Use the two packing models of [Cubic](Cubic.md), writing $p(m)$ for the largest total rank. The following theorem uses one graph for all the indicated models. An equation list has variables, the constants zero and one, and equations of addition, multiplication and equality. We also permit any fixed finite collection of integer polynomial templates of bounded arity. Include those of [Fields, §§1–2](Fields.md) throughout. An instance string $x$ describes a Boolean circuit giving the template and variable indices at each equation address. Address and index bits are explicit circuit ports. We permit dummy equations. All unused variables may be zero. Malformed strings are rejected.

Call $x$ true according to the following rules.

* For arbitrary idempotents over **any** field $K$ of characteristic different from two, use unrestricted variables over $K$.
* For orthogonal projections over $\mathbb Q$ and $\mathbb Q(i)$, use rational variables in $[-1,1]$.
* For orthogonal projections over $\mathbb R$ and $\mathbb C$, use real variables in $[-1,1]$.

**Theorem.** For any prescribed girth $g\ge3$ there are a fixed connected simple cubic graph $X$ of girth at least $g$ and integers $Q,L,d$ with $Q>L+2$, $L\ge8$, $d\ge2$, satisfying the following. Write $t(x)$ for the integer with binary expansion $1x1$. Let $b(u)=1$ if $u=t(x)^d$ for a true string and zero otherwise. Then at every positive order
$$
 \delta(m)=Qm-p(m)=
 \begin{cases}
 m& m<L,\\
 j+2-b(u)&m=Lu+j,\quad u\ge1,\quad 0\le j<L.
 \end{cases} \tag{1}
$$
In particular $1\le\delta(m)\le L+1$. The common supremum of $p(m)/m$ is $Q$ and is never attained. At $m_x=Lt(x)^d$ the deficit is one or two, respectively for truth or falsity.

There is a second fixed graph for which the minimum fitting rank at block size $r$ in the unrestricted idempotent model, or minimum ambient dimension for common projection rank $r$ on its complement in the orthogonal models, has the following form with $n=|V(X)|$ and $r_x=Qm_x-1$,
$$
 D(r_x)=nr_x+m_x+1_{\{x\text{ false}\}},\qquad
 \inf_{r\ge1}D(r)/r=n+1/Q . \tag{2}
$$
The [field consequences](Fields.md) include the rational Hilbert tenth equivalence and the full spectrum of computably enumerable degrees for a fixed graph in a fixed positive characteristic.

## 2. Reading arbitrary field entries

We use the [grid theorem](../FixedGraphSpectra/Grid.md), including its last-coordinate test and tableau construction. On an auxiliary space of order $u$, impose the grid equations and the Boolean tests specifying $t\ge3$, correct syntax of the decoded string and the incidence predicates of its equations. Here and below the requirement on $t$ is a sentence interpreted on the grid when the root has rank one. A polynomial in unary $t$ suffices to read all addresses of the succinct instance. Indeed if $t=t(x)$, both the number of variables and the number of equations are at most $2^{|x|}\le t$. For each template use a predicate on the variable indices asserting that some equation of this type has that tuple of indices. It is decidable in polynomial time in $t$ by scanning the addresses. This needs a fixed number $d$ of axes.

Use a master matrix for the variable table, with a separate read for each argument of a template. As in Grid §3, require commutation with the spare shift, its zero test and each comparison against the spare axis. Impose independence of the unused coordinates by commutation with their shifts. Multiply equality of each read with its master by the matching indicator. For each template multiply its polynomial by the incidence predicate and require zero. These are polynomial identities. The loss is the rank of the grid root $B$. It is positive in every nonzero solution. At loss one all reads are diagonal in the grid basis and the equations hold pointwise, including when indices coincide.

We now implement the scalar matrices in a sign system so that the three rules of §1 hold exactly. Work in order $8u$. Require eight orthogonal idempotents summing to identity, each written as the positive part of a sign, with a sign interchanging the first and each specified other part by conjugation. Here orthogonality for arbitrary idempotents means mutual annihilation. Denote the first by $P$. Conversely these conditions force eight equally sized parts, and in the intended lift use coordinate parts and swaps.

On the $P$ corner impose the preceding system. Lift grid and Boolean signs by signs commuting with $P$ and restrict them by multiplication by $P$. Use $P$ for the identity there. Each freely assigned scalar table or read is a compression $PSP$ of a fresh sign, with no commutation required of $S$ itself. Use a designated sign whose positive event is the corner root extended by zero. Include the reversals of all sign polynomial equations, fixing letters and scalars and reversing products.

In the idempotent model a diagonal table $A$ with arbitrary entries lifts on the first two parts by
$$
 S=\begin{pmatrix}A&I\\I-A^2&-A\end{pmatrix}
$$
and by identity elsewhere. This squares to identity. Its compression is diagonal and symmetric. Although the whole sign need not be symmetric, it appears only through this compression. Other base signs in the grid witnesses can be taken symmetric by the permutation and diagonal construction. Thus the reversals hold by transposing the corner equations. This is a diagonal version of the general corner construction of [Rank bodies, §3](../RankConeClosednessAndUniversality/RankBodies.md).

For orthogonal projections the compression of a self-adjoint sign is a self-adjoint contraction. At loss one it acts on individual grid lines by scalars in the ground field, fixed by conjugation and in $[-1,1]$. No orthonormal change of basis over the rationals is needed for this conclusion. Conversely for an allowed scalar $a$ choose four entries of the same real subfield with squares summing to $1-a^2$. Over the rationals this follows by clearing a square denominator and applying the four-square theorem. Together with $a$ they give a unit vector $w$ in five coordinates. Reflection across the hyperplane perpendicular to $e_1-w$ sends $e_1$ to $w$ and has entries in the same field, using identity if $w=e_1$. Do this separately at each site using five of the eight parts. This realizes the required compressions and all reversals.

Thus a positive-dimensional solution always has positive loss, and loss one is possible exactly for $b(u)=1$.

## 3. A competitor with unit loss in every order

Use the same eight parts, imposing the following on their first corner of order $u$. Split it by a sign into an active part and a reserve $J$, also writing $J$ for its idempotent. On the active part use the cyclic system of [Finite-rank oscillations, §2](../MeasurementExtremaAndRankProfiles/rank.md), abbreviated FR. Require signs preserving that splitting and impose there
$$
 UVU^{-1}=V^2,\qquad K=VWV^{-1}W
$$
where $K,W$ are signs and $U,V$ are each products of two signs. Let $B_0$ be the positive part of $K$ on the active space extended by zero. Require a sign $F$ on the corner with $B_0 FJ=FJ$ and hence $\operatorname{rank}J\le\operatorname{rank}B_0$. The loss is $\operatorname{rank}B_0$, using a designated event as before.

In order $u>0$ the active part is nonzero. Its loss cannot vanish because the spectrum of $V$ over the algebraic closure is permuted by squaring, whereas zero loss would make it closed under negation. In odd order use the odd cycle witness of FR with no reserve, translation for $V$, doubling for $U$ and alternating $W$. Exactly the wrap contributes loss one. In even order reserve one dimension, use the odd witness on the rest and interchange the reserve with the lost line by $F$. These witnesses are rational symmetric on sign letters and satisfy the reversed equations. This achieves loss one at every $u>0$.

## 4. Retaining one unit through the sign encoding

We give details because uncontrolled amplification would allow a higher-rank root to pass a test intended for one-dimensional roots. Use [Ganz, Theorem 9.1 and §§9–11](https://hexagonmath.org/pdf/2612.09426v1#page=30) for each sign system. The equations are over $\mathbb Z[1/2]$ with reversals. The encoding gives idempotent partitions and conflicts. Every full solution recovers the original signs by their named binary partitions in that same order. Conversely any exact witness lifts repeating its original positive parts diagonally, preserving self-adjointness when present. The proof uses an amplification by $16\cdot 2^a$ after padding all signed sums to the same power of two. Use a common padding for both systems. Write this amplification as $l=2^h$. Only the recovery and lift assertions are needed.

Add $h$ sign pairs $(Z_i,X_i)$ commuting with all **original** signs, commuting across pairs and anticommuting within pairs. The commutations with original signs are joint tables on the named binary partitions. Use the magic squares of FR §3 on every two distinct pairs to impose the pair relations, possible since $h\ge2$. Indeed with top-left square $(Z_i,Z_j;X_j,X_i)$, require commuting rows and columns of product one except the last column of product minus one. Comparing the two expressions for the final entry gives the anticommutations, and the commuting rows and columns give all cross commutations. Conversely the standard bit signs and bit flips fill these tables by products.

The joint eigenspaces of the $Z_i$ are identified by the flips $X_i$, intertwining all original signs. Restricting to the all-positive sector therefore recovers the sign system in order divided by $l$. Additional encoding events need not preserve this sector. Conversely the lift is diagonal on the original signs, so the pairs can act on its copy index. By a joint table take the intersection of the original designated event with the all-positive sector, and name it as a binary event $T$. Thus every full solution in positive dimension has order $Lu$ with $L=8l$, and $\operatorname{rank}T$ is precisely the unamplified loss in the selected copy. All intended witnesses give that rank too.

## 5. From events to an exact graph profile

Use a separate clique for every partition with one vertex per occurrence of an event. Put in all conflicts. To synchronize occurrences of an event, join each occurrence to every other choice of every partition containing that event. Use distinct names within each partition, introducing copies identified by opposite binary conflicts when needed. A forced zero event can instead be joined to a fresh singleton partition. A full packing of every clique gives exactly a solution. Indeed a clique with rank sum equal to the dimension sums to identity, and the synchronization gives both inclusions of images and both inclusions of kernels by multiplication by these sums. Exact solutions conversely fill the cliques.

In each system take $L+2$ disjoint copies of this graph. For the grid add one singleton vertex adjacent to the positive $T$ in every copy. For the competitor add two such singletons separately. Pad by isolated vertices to a common clique count $q>L+2$. Take the complete join of the two systems and an independent set of $q-1$ vertices. Their clique lists align into $q$ cliques.

For arbitrary idempotents the join formula of FR §1 takes the maximum of summed optima over dimension splits. In the orthogonal case we only need an upper bound allowing induced forms, together with explicit standard-form witnesses. For orthogonal projections the upper bound follows by restricting to orthogonal spans. For arbitrary idempotents keep one span and quotient the sum by that span for the other side. Each image on the other side injects and stays disjoint from the sum of its neighbouring images because its original idempotent kills the first span and the neighbours. This suffices to reconstruct idempotents by choosing kernels containing the neighbour sums. Unused dimensions can be added, and direct sums give the converse. This argument for orthogonal packings over rational fields may use the same subspaces with their induced forms in the upper bound. All soundness arguments above hold with these positive definite forms, and the attaining direct sums use standard forms.

Measure loss from $qm$. For $m<L$ the independent set alone costs $m$. For $m=Lu+j$ as in (1), put $Lu$ in the competitor and $j$ in the independent set, costing $2+j$. Repeat identical full witnesses and take the complement of $T$ at the extra singletons. Thus optimal loss is at most $L+1$. Each occupied system must have at least one full copy since every imperfect copy costs at least one. Consequently its size is a multiple of $L$, and each of its extra singletons costs at least the loss of a full copy by adjacency to $T$. This already proves (1) below $L$. Above it the independent dimension is congruent to $j$ modulo $L$ and cannot exceed $j$ in an optimum since $L>2$. The occupied systems cost at least one in total, and cost one only if the entire $Lu$ is in the grid with unit loss. Exactly then $b(u)=1$, and repeating that full witness attains the improvement. This proves (1) for the join with cap $q$. Apply [Cubic](Cubic.md) and add its integer translation to $q$ to obtain $X,Q$.

Finally use the transfer of FR §1, from NuShen's [One Missing Dimension, Appendix A](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Graph-Theory/One-Missing-Dimension/paper.pdf). Adjoin a private clique matched with the vertices of $X$, joining each member to all original vertices except its match. Add a vertex adjacent just to the original vertices. Take the complement as fitting graph. Then
$$
 D(r)=nr+\min\{m:Qm-\delta(m)\ge r\}.
$$
In rational orthogonal models the transfer proof takes the complement of the private clique span. For the lower bound it suffices that (1) is an upper bound on total rank for arbitrary induced positive forms. The proof of [Cubic](Cubic.md) also works for these forms by using their Gram matrices. For the upper bound use the standard attaining witnesses and rational coordinate padding as in FR. Equation (2) follows since the preceding order has capacity below $r_x$ and the next has capacity above it. The infimum is unattained and the correction satisfies
$$
 1\le QD(r)-(Qn+1)r\le Q+L
$$
by failure at the preceding order, with capacity zero at order zero.

All assertions on unrestricted fields here exclude characteristic two. Only the separate cubic conversion is used in all characteristics.
