# One covered mode and arbitrary permutation quotients

Fix $k=\mathbb F_q$ of characteristic $p$. We seek all simultaneous triples $(\det f,\det g,\det h)$ of comparisons $h A(x)=B(fx)g$ for $x\in X$. This decides special-linear isomorphism by testing membership of $(1,1,1)$.

**Theorem.** Suppose all possible $f$ belong to $PH$ for a given isomorphism $P$ and a matrix group $H\leq\mathrm{GL}_k(X)$ given by generators. Suppose also that a homomorphism $\pi:H\to S_m$ with solvable kernel is given on generators. Then deterministic polynomial time with ordinary TI decision queries over $k$ suffices. There is **no restriction on the two other modes**, on the composition factors of the permutation image or on prime divisors of the kernel order. The permutation degree counts towards input length. For solvable $H$ no permutation data are needed.

A second version uses **only the matrix generators and translate**. Suppose every simple direct factor of the socle of $H/\operatorname{Rad}(H)$ of Lie type in characteristic $p$ admits a faithful permutation action of degree at most $(N+2)^c$, for input length $N$ and fixed $c$. Here $\operatorname{Rad}$ denotes the solvable radical. Then a randomized polynomial-time Turing reduction with bounded error suffices.

These are sufficient conditions for [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5). The cover must contain the entire comparison set, but its elements need not all occur. Membership in an arbitrary supplied matrix group is never imposed on a TI query. The proof is informal except for the indicated group lemma.

## 1. Replacing a hidden permutation action

First test ordinary isomorphism. If yes, composing one comparison with all source automorphisms shows that their $X$-actions lie in $H$. This uses no witness algorithm.

Compute an $H$-composition flag of $X$, writing $V$ for each successive quotient. Enlarge the permutation representation $\eta$ starting at $\pi$. We do not assume that a TI query can determine the $\pi$-value.

Apply [the small-orbit argument](Solvable.md), Sections 1–3, to $K=\ker\eta$. The constituent images of $K$ are solvable because $K\subseteq\ker\pi$. Whenever one is nonabelian we obtain a matrix moved by $K$ with an entire $H$-orbit of size at most $(\dim_k V)^5$. The lemma uses irreducibility under $H$ and solvability only in the image of $K$. Append this orbit action to $\eta$ on a disjoint set. Normal generators of the new kernel come from lifting permutation relations for the combined action. Each step reduces $|K|$ by a factor at least two and $\log_2 |H|\le(\dim X)^2\log_2 q$. Stop when every constituent image of $K$ is abelian.

Form
$$
 B_V=\operatorname{span}_k(K|_V),\qquad C_V=\operatorname{End}_{B_V}(V).
$$
The first is computable by normal closure and span, the second by linear equations. The algebra $B_V$ is a product of fields. Its radical is normalized by $H$, so the image of the radical on $V$ is a proper invariant subspace by nilpotence, hence zero. The action is faithful as an algebra of operators. Thus in the decomposition $V=\bigoplus_i E_i^{a_i}$ for $B_V=\prod_i E_i$,
$$
 C_V=\prod_i\operatorname{Mat}_{a_i}(E_i),\qquad \operatorname{End}_{C_V}(V)=B_V.
$$
For the latter equality commute first with the block projections, then the fields, then the matrix units.

**Conjugation on the centralizer.** The group $H$ preserves $C_V$ by conjugation because it normalizes $B_V$. Every element of $K$ acts trivially on $C_V$. Thus the representation on $C=\bigoplus_V C_V$ factors through the explicit permutation group $\eta(H)$. Conjugate by the matrix generators to obtain its matrices. This replaces the unavailable value of $\pi$ by an action that a tensor query can see. Even if this representation has a large kernel, anything in $H$ fixing $C$ pointwise acts on each $V$ through $B_V^\times$ by the double centralizer equality.

## 2. Recovering the observable image

Expose the flag and its quotients, and use evaluation $C_V\times V\to V$. On the target take these structures transported by $P$. Every genuine comparison extends and evaluation forces precisely the required conjugation map. Encoding is justified in [the adjoint argument, Section 3](Operators.md). Apply [the permutation-cover image theorem, Section 6](../TensorSearchAndDeterminants/Determinants.md) to $C$ with covering group $\eta(H)$. This allows nonfaithful representations, arbitrary composition factors and other retained arrows.

Obtain one genuine action $u_0$ on $C$ between the tensors and generators $u_1,\ldots,u_t$ of the source automorphism image on $C$. Include the source identity as well. We need no words representing these matrices in $H$.

For each resulting task an action $u$ gives a list of isomorphisms on the $C_V$. Solve
$$
 L_V=\{z:V\longrightarrow V': zc=u(c)z\text{ for every }c\in C_V\}.
$$
For the self tasks $V'=V$. As there is a genuine witness with constituent $z_*$, we have $L_V=z_*B_V$. Find an invertible $z_V$ by summing an arbitrary nonzero member of each $L_V e_i$ for the primitive idempotents of $B_V$. Each summand in the coordinates of $z_*$ is multiplication by a nonzero field element on its own block. Decompositions are deterministic in fixed characteristic by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/abs/1708.03495).

## 3. Forgetting the extra equations

Choose splittings of both flags and lift the $z_V$ block diagonally to $Q$. Every required label map lies in $Q\Lambda^\times$ for the algebra of upper block triangular matrices with diagonal blocks in the respective $B_V$. All strict upper blocks are allowed. They form a nilpotent ideal and the quotient is a product of fields. Apply the [basic label algebra theorem](../TensorDeterminantsBeyondTriangularLabels/Basic.md) to the original tensor equation and this single label restriction, discarding the auxiliary diagram. This step uses the earlier written algorithm for unrestricted field degrees. It computes the full simultaneous determinant set with $g,h$ unrestricted.

Every returned triple is genuine for the underlying tensor pair. Every lift of the specified action belongs to the relaxed problem. On the source let $\delta$ denote the determinant homomorphism and $\rho$ the action on $C$. The union $R$ of returned source sets lies in $\operatorname{im}\delta$, contains $\delta(\ker\rho)$, and includes the determinant of a lift of every $u_j$ for $j\ge1$. Thus $\langle R\rangle=\operatorname{im}\delta$. Indeed its preimage surjects onto $\operatorname{im}\rho$ and contains the full kernel. This argument is checked in [RelaxedImage.lean](RelaxedImage.lean). Any triple in the nonempty target task translates this group into the required answer.

The conclusion also applies to a label flag transported by all comparisons with separate covers on successive quotients. Run Section 1 on each quotient and take the direct sum of their observable spaces with the product permutation action. Off-diagonal maps between the original quotients need no cover.

## 4. Finding a permutation quotient in randomized time

Write $\bar H=H/\operatorname{Rad}(H)$. We use [Babai, Beals and Seress, §§3–4](https://people.cs.uchicago.edu/~laci/papers/09matrix.pdf). Restrict scalars to $\mathbb F_p$. Equality modulo the radical is available in randomized polynomial time by testing solvability of the normal closure of a difference, using their Theorem 4.3 and Remark 3.5. Thus we may work with representatives in the black-box quotient. No matrix group membership or number theory oracle is used.

By their Theorem 4.12 obtain generators representing each simple component $T_i$ of the socle in $\bar H$, and faithful polynomial-degree permutation actions for those outside defining characteristic. For the remaining simple components use the blind descent algorithm of Theorem 4.4 with the promised degree bound. Its alternative output, a nonidentity element of a proper normal subgroup, is impossible for a simple group. Thus we have faithful polynomial-degree actions on every component, including generator images.

In each component find a nonidentity element with polynomial-size orbit under its abstract automorphism group by [the small conjugacy class lemma, Section 2](../TensorSearchAndDeterminants/Determinants.md). Obtain a representative by evaluating its permutation word in the corresponding generators modulo the radical. Enumerate its orbit under conjugation by the original generators, retaining their permutations on this orbit. Each orbit has polynomial size because $H$ permutes the components, their number is at most $\log_2|H|$, and all isomorphisms from one component to another differ by automorphisms. Equality tests use the quotient just described.

The union of these orbits generates the socle, by normality and simplicity in each factor. Its pointwise kernel in $\bar H$ centralizes the socle and is trivial. Indeed any nontrivial normal subgroup contains a minimal normal subgroup and these lie in the centerless socle. The resulting permutation action of $H$ therefore has kernel exactly the radical. For trivial socle take the trivial action.

All randomized group operations above use the polynomial-time guarantees in that paper, with repetition for polynomially small failure probability. Cap traversals and subsequent calls at their polynomial bounds, reporting failure on malformed data or overruns. On simultaneous success the preceding deterministic reduction applies. In particular this gives a bounded-error reduction, without a general deterministic recognition claim.

The permutation quotient is an input about the cover, not about the hidden witness. For an arbitrary tensor one could take $H=\mathrm{GL}_n(k)$, but its large projective special linear section need not admit the small permutation action used here. The theorem does not establish the unrestricted reduction.

