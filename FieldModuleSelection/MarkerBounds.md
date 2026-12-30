# Size bounds for fixed markers on matrix-algebra modules

Work over $K=\mathbf F_4$. For the unadorned semisimple module problem the three logarithmic thresholds of [Joint determinant tests for transported matrix algebras](MatrixFactors.md) are necessary and sufficient for polynomial-size fixed markers. The lower bounds hold uniformly in the extension degrees. In particular restriction of scalars from a field of degree divisible by three does not remove them.

## 1. Model and result

The underlying data consist of a product $A$ of matrix algebras over finite extensions of $K$, with multiplication and unit, and based left modules $V_s$ with their actions. There are no additional constraints on their simultaneous automorphisms. Group equal matrix degrees $d$, field degrees $e$ and multiplicity lists $(m_s)_s$ together. Each group of $r$ such factors can be written using $E=\mathbf F_{4^e}$ as
$$
              \prod_{i=1}^r M_d(E),\qquad
              \bigoplus_{i=1}^r E^d\otimes_E E^{m_s}
$$
on its part of $V_s$. We may choose these coordinates separately in each factor for the proof. Let $w_s\in\mathbf F_3^k$ and require
$$
          \chi(g)=\prod_s(\det_K g_s)^{w_s}=\mathbf 1 .
$$
The list of active parameters of a group is as follows.

* Include $d$ if $c=\sum_s m_s w_s\ne0$.
* Include each $m_s>0$ with $d w_s\ne0$.
* Include $r$ if at least one of the previous entries was included.

A fixed marker adds spaces and tensors of arity at most $h\ge3$, allowing duals. The resulting ordinary automorphism group must induce **exactly** the kernel of $\chi$ on the original data. Its lifts may have arbitrary kernel and need not be chosen compatibly with multiplication. Let $D\ge2$ bound the largest individual dimension, including the original spaces.

**Theorem.** For all sufficiently large active ranks $b$ among $d,m_s$ one has
$$
               D\ \ge\ \binom{b}{\lceil b/h\rceil}.
$$
Every active factor count satisfies
$$
               r\ \le\ 40 h(1+\log_2 D).
$$
In particular for fixed arity, polynomial-size markers along a family exist exactly when every active parameter is $O(\log L)$ in the original input length. Sufficiency follows from Sections 1–2 of [the matrix-algebra construction](MatrixFactors.md) applied at identical endpoints. That construction uses only arity at most three.

The theorem is specific to the indicated automorphism group and the requirement of lifting all the permitted witnesses. Additional original tensor data can shrink the required group, as in the examples of the positive construction. An arbitrary reduction of decision problems is also outside the scope of the lower bound.

## 2. Active rank

Choose one factor in the group. If $b=d$ is active, let $\operatorname{GL}_b(E)$ act on its natural index in every module and by conjugation on that matrix factor. If $b=m_s$ is active, act on the indicated multiplicity index of $V_s$ only, fixing the algebra. Both actions are faithful on the modules, since in the first case $c\ne0$ requires a positive multiplicity. In either case the character is
$$
                       N_{E/K}(\det_E X)^a
$$
with $a=c$ or $a=d w_s$ nonzero. Thus the entire subgroup $\operatorname{SL}_b(E)$ must lift.

We detail the restriction-of-scalars step in applying [Exact largest dimension for finite-field determinant attachments, §§1–3](../DeterminantCharacterReductions/PeakSize.md). Suppose $D<\binom b{\lceil b/h\rceil}$. In the preimage of the displayed special linear subgroup take a subgroup minimal for surjecting onto it. By the lifting argument in Section 1 there, the kernel is a $2$-group for sufficiently large $b$. The hypotheses used in that argument are the quotient $\operatorname{SL}_b(E)$ and a faithful family of matrix representations in characteristic two of dimensions at most $D$. In detail, the kernel is nilpotent by minimality. Its odd Sylow images on each space have Frattini quotients of rank at most $2D$. The special linear quotient acts trivially there since a nontrivial cross-characteristic representation needs dimension at least $|E|^{b-1}-1>2D$. Perfectness then centralizes those images, and the vanishing Schur multiplier of the large special linear quotient eliminates the odd part. This step uses no identification of $E$ with the field of the given spaces.

The determinant-one diagonal subgroup has a complement to that kernel in its preimage. All coordinate permutations act on the complement by conjugation after correcting their lifts by kernel elements, by Schur–Zassenhaus. Extend scalars of the spaces to $E$. The complement is split diagonalizable there. Its weights are classes of vectors in
$$
       (\mathbf Z/(|E|-1))^b/\langle\mathbf 1\rangle .
$$
The orbit of any weight under coordinate permutations has size at most $D$. By the counting argument in Section 2 of the cited note, each such class has a unique representative of support less than $\lceil b/h\rceil$. This estimate is uniform in $|E|$.

Extend the actions on the weight spaces to the full diagonal subgroup using those representatives. Any component of a marked tensor that was nonzero must have signed sum of representatives constant on the $b$ coordinates, since it was invariant before extension. Its support has size at most $h(\lceil b/h\rceil-1)<b$, so the sum is zero. All marked tensors are preserved. The representatives commute with multiplication by four on the weights, by uniqueness and invertibility of four modulo $|E|-1$. Consequently for each diagonal element the extended maps commute with the fourth-power descent from $E$ to $K$ and are defined over $K$.

On the original modules, scalar extension splits each affected index into the copies for the different embeddings $E\to E$. The weights there have representatives $4^j\mathbf e_i$ for a single coordinate $i$, or zero on unaffected parts. These are already the sparse representatives. Hence the extended maps on the modules are the intended full diagonal scalings over $E$. Scaling one coordinate by an element with nontrivial norm contradicts the character condition. This proves the rank bound.

## 3. Active factor count

Suppose $r>40h(1+\log_2 D)$. Choose an active index as in Section 2, now in every one of the $r$ factors. Let $U$ be the Sylow three-subgroup of $E^\times$. A generator $\xi$ has nontrivial norm to $K$ because the norm is onto and $K^\times$ has order three. In particular one must use the full $U$ here if $3\mid e$.

In each factor scale the first coordinate of the chosen index by $z_i\in U$. The character on these scalings is $N_{E/K}(\prod_i z_i)^a$. Permutations of the factors lift on the original data by the identical model coordinates and have determinant one on the modules in characteristic two. Therefore the marker must lift
$$
          D_0\rtimes A_r,\qquad
          D_0=\{z\in U^r\mid \prod_i z_i=1\}.
$$
We use the argument of [One-cube phases with hidden alternating blocks, §2](../BalancedCubeDeterminants/Monomial.md), with cyclic groups of possibly larger three-power order. The needed support and local consistency lemmas are [Permutation parity needs exponentially large fixed tensor markers in odd finite characteristic, Lemmas 1 and 3](../DeterminantTransportAndParity/PermutationParity.md). Those two lemmas are group-theoretic and do not use odd characteristic.

In the preimage of $D_0\rtimes A_r$ take a Sylow three-subgroup $P$ of the preimage of $D_0$. It maps onto $D_0$. Its normalizer maps onto $A_r$ by Sylow conjugacy. Take $J$ minimal in that normalizer for surjecting onto $A_r$, with nilpotent kernel $R$ by minimality. Over the algebraic closure consider all simple $P$-types $\rho$ in the spaces and their quotients $P_\rho=P/\ker\rho$. Since three is odd the spaces split into isotypic parts.

Put $t=\max(1,\lceil5\log_2 D\rceil)$. A type has $J$-orbit of size at most $D$. By Lemma 1 the image of its stabilizer contains the alternating group outside some support $S_\rho$ of at most $t$ labels. Choose the least support, which exists by intersection since any two complements overlap in at least two points. These supports are equivariant and unchanged by fourth powering.

For any five labels $T$ the stable derived subgroup of the preimage of $A_T$ in $J$ maps onto $A_T$ and acts trivially on types and their quotients supported off $T$. Indeed for such a type let $Y$ be the complement of its support. The preimage of $A_Y$ acts on its $R$-orbit. By the permutation estimate in the cited monomial argument, a permutation group of degree at most $D$ with a transitive nilpotent normal subgroup has no $A_Y$ section. Hence the image equals the image of $R$ and is solvable. The stable derived subgroup thus fixes the type. Its action on $P_\rho$ is implemented by conjugating matrices in degree $\dim\rho$. Adjoin $P_\rho$ to these matrices to get a finite matrix group with irreducible normal three-subgroup. By the matrix bound of that same argument there is no $A_Y$ section since $|Y|>8\log_2 D+4$. The action is therefore solvable and perfect, hence trivial. Restriction to $T\subseteq Y$ proves the assertion.

Use a variable in $P_\rho$ with support $S_\rho$. For each set of at most $ht$ labels require all variables supported within it to lie jointly in the image of $P$. On the original modules the only nontrivial types are the characters
$$
                z\longmapsto z_i^{4^j}
$$
pulled back from $D_0$. Such a type has singleton support $\{i\}$ since the coordinate characters at distinct labels are distinct even up to fourth powers. Prescribe on all these characters the values obtained by setting $z_1=\xi$ and every other $z_i=1$. If a character repeats this prescription agrees, since its coordinate projection on $D_0$ ranges over all of $U$. Each homogeneous singleton constraint prescribes identity.

Every proper restriction has a solution by compensating on an omitted coordinate to arrange product one and lifting to $P$. The homogeneous equations have all the five-label reindexings required in Lemma 3, by the triviality assertion just proved and the permutation action on the designated characters. Since $2ht+5t+5<r$, Lemma 3 gives a simultaneous solution.

Act on each isotypic part by the selected element of $P_\rho$. Frobenius-conjugate types have the same support and their values there come from one element of $P$, so the actions descend to $K$. Every tensor component on a product of isotypic parts or duals is $P$-invariant because the projections commute with $P$. The chosen actions agree there with one element of $P$, by the joint image equation on the union of the supports. Thus all tensors are fixed. On the original modules the result is precisely the single scaling by $\xi$, with character $N_{E/K}(\xi)^a\ne\mathbf1$. This contradiction proves the factor-count bound.
