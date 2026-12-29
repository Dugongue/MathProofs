# An intrinsic normal subgroup certificate in defining characteristic

Let $k=\mathbb F_q$ be fixed of characteristic $p$. Consider dense comparison on named spaces, allowing dual and repeated slots and simultaneous prescribed products of determinant powers. Let $H$ be the rational homogeneous source stabilizer with the determinant conditions imposed. Put $V=\bigoplus_v V_v$. For a $p$-subgroup $P\le H$ put
$$
 J_P=\operatorname{span}_k\{g-1:g\in P\}\subseteq\operatorname{End}_k(V),
 \qquad Q=O_p(H).
$$
Here $Q$ is the largest normal $p$-subgroup. The algebra $J_P$ is the represented augmentation ideal. It is nilpotent since a finite $p$-group in characteristic $p$ fixes a nonzero vector on every nonzero module and can be simultaneously unitriangularized.

**Theorem 3.** Suppose on positives
$$
       \dim J_Q/J_Q^2\le d,\qquad \dim V/J_QV\le r
       \tag{1}
$$
for fixed constants $d,r$. Then comparison is in UP. There is no supplied group, order, flag or generating list. The theorem allows nonnormal Sylow subgroups. It applies directly to ordinary and special-linear tensor comparison. With two-sided guarantees for the two homogeneous groups the same method gives the exact comparison count with one transcript, including zero.

## 1. Sections for fixed graded maps

We recall the special case of the [flag procedure](../UnambiguousTensorComparison/structure.md) needed here. Take descending flags $F$ on the named spaces and write $U(F)$ for maps acting identically on every grade. Given source and target flags and fixed isomorphisms on all grades, one can decide comparison and obtain generators for the homogeneous kernel in deterministic polynomial time. Determinants are fixed by the graded maps and the two adapted bases. For the remaining equations choose a block lift, pull back the target and restrict the unknowns to $U(F)$.

Here are details. Give a primal block its filtration degree and a dual block the opposite degree. The strict triangular group raises total degree in the difference from the identity, even on repeated and dual slots. Process the explicit graded components in order of increasing degree. Given a current coset $aP$ satisfying all earlier components, the next component of $gx-x$ on $P$ is additive in $g$ since earlier differences vanish. Test the residual from $a^{-1}y-x$ against the prime-field span of these differences. On success correct $a$ by a word in the generators and replace $P$ by the kernel. One can use a series with factors of order $p$ from the triangular entries. Order positions by increasing distance from the diagonal with prime-field coordinates within each entry. The leading maps on each successive subgroup are additive. A list with independent successive leading pivots and unique ordered normal words starts with elementary unitriangular generators. Cancel each generator image by later images whenever possible, keeping the corrected generators, as in [the jet kernel argument](Tori.md). Their independent leading pivots and the order count prove they generate the kernel. This bounds the list throughout. A zero tensor imposes only the corresponding zero test. The method gives both the kernel order and, when feasible, a representative with fixed arithmetic choices.

## 2. Bounded enumeration on the first two spaces

Define the radical flag $F_P$ on every vertex by $J_P^iV_v$ for $i\ge0$, starting at $V_v$. Use simultaneous levels and pad by zero after termination. These flags are strict until zero on each vertex by nilpotence. Write $D_P=J_P/J_P^2$ and $E_i=J_P^iV/J_P^{i+1}V$. Multiplication gives surjections
$$
                          D_P\otimes E_i\longrightarrow E_{i+1}.
$$
Every map normalizing $P$ induces a linear map on $D_P$ by conjugation and maps on all the $E_i$. Its maps on $D_P$ and $E_0$ determine the rest by these surjections. This applies equally to maps carrying one such subgroup to another.

Guess flags $F$ in their unique echelon encodings, compute $K=H\cap U(F)$ by Section 1 and check $F=F_K$ and (1) for $K$. The represented ideal can be computed from generators by closing their differences under products and linear span. Positive words suffice by finiteness. Put
$$
 L=H\cap\operatorname{Stab}(F)=N_H(K).
$$
Indeed a flag stabilizer normalizes its strict kernel, and the radical flag is intrinsic to $K$. Try at most $C_0=q^{d^2+r^2}$ choices on $D_K$ and $E_0$, propagating to later grades by the displayed surjections. Discard failures of well-definedness, invertibility or vertex preservation. Deduplicate the graded tuples and use Section 1 to keep precisely the realizable ones. Extraneous initial parameters are harmless since a realized tuple stabilizes the flags. We have the complete multiplication table of $L/K$ and $|L|$. Require $O_p(L/K)=1$ by direct inspection of this constant-size table. Since $K$ is a normal $p$-subgroup of $L$, this says $K=O_p(L)$.

## 3. Forcing completeness

First, $Q\le K$. Otherwise the $p$-group $QK$ has $N_{QK}(K)>K$ by the normalizer condition for $p$-groups, obtained for example by counting the $K$-fixed cosets modulo $p$. But
$$
             N_{QK}(K)=(Q\cap L)K=K
$$
because $Q\cap L$ is normal in $L$ and a $p$-group.

The true $Q$ satisfies $H\cap U(F_Q)=Q$ since $F_Q$ is $H$-invariant and its strict kernel in $H$ is a normal $p$-subgroup containing $Q$. Applying Section 2 to $Q$ gives $[H:Q]\le C_0$ on promised positives. On any $Q$-grade the action of $K$ factors through $K/Q$, a $p$-group of order at most $C_0$. Its group algebra augmentation ideal has $C_0$th power zero. Indeed the regular representation is faithful on the algebra and can be put in unitriangular group form. Hence every element of $J_K^{C_0}$ acts by zero on every $Q$-grade, giving
$$
           \{g\in K:g-1\in J_K^{C_0}\}\le H\cap U(F_Q)=Q.
           \tag{2}
$$

Form the represented algebra $k[K]/J_K^{C_0}$, where $k[K]$ denotes the matrix span. Its dimension is at most $1+d+\cdots+d^{C_0-1}$, because products of lifts of a basis modulo $J_K^2$ span each successive graded quotient. The image of $K$ therefore has constant size. Enumerate **every subgroup of this image** and take its preimage $P$ in $K$. Generators are available by the usual coset traversal and Schreier differences, since the image is bounded. By (2) one preimage is $Q$. This step needs no bound on the abstract generator rank of $K$.

Skip $P$ failing (1) or $H\cap U(F_P)=P$. The equality can be tested by containment and order using triangular sifting, or by testing the generators of the computed strict kernel for membership in the preimage. For each remaining $P$ compute $|H\cap\operatorname{Stab}(F_P)|$ by Section 2 and require this order to be at most $|L|$. The candidate $Q$ forces $|H|\le |L|$, so $L=H$ and $K=Q$. Conversely the true flag passes all checks. It has one encoding.

## 4. Comparison

Apply the same procedure to the target. On positives its group is conjugate to the source group. Every comparison transports the two $p$-cores to one another. Use Section 2 across the two flags and run Section 1 on every distinct resulting graded tuple. Accept exactly when the resulting list of successes is nonempty. Neither a successful tuple nor a lift is guessed. On negatives each successful test would itself give an actual comparison, irrespective of the structural promises. On positives every flag and calculation is forced. The count is the number of successful distinct tuples times the source strict-kernel order.

For scale, the regular module of the abelian group $C_{p^a}\times C_{p^a}$ has represented algebra $k[s,t]/(s^{p^a},t^{p^a})$. The top dimension is one and the augmentation quotient has dimension two, while the middle layers have unbounded width. A concrete tensor system realizing precisely the regular group consists of coordinatewise multiplication on the permutation module and the two named right translations as endomorphisms. Multiplication restricts the stabilizer to permutations, and the centralizer of the right regular action is the left regular group. Separately, the matrices of $1+t k[t]/(t^m)$ on $k[t]/(t^m)$ have both bounds equal to one and unbounded abstract generator rank, since their $p$th powers have support only in degrees divisible by $p$. These examples illustrate the two numerical distinctions in (1). When $Q=1$ the whole space is the top, so this theorem alone gives no large-dimensional result in that case.
