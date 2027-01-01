# Combining the chain count with recovery of translations

Use graphs or fixed-arity tables with full group $G$ on $n\ge2$ points. Let the solvable radical $R$ of $G$ be transitive. For $x$ a point put $D=R_x$. In the interval $[D,R]$ write $e(A,p)$ for the maximum exponent of a $p$-power index extension above $A$, using the compatible Hall tuple version of [Chains, Section 1](Chains.md). One can use the unrestricted maximum instead. For each chain of prime-power steps from $D$ to $R$, and tuple compatible with it, charge a step $A<B$ of index $p^d$ the amount
$$
     \left(d(e(A,p)-d)+ d^2\,\mathbf 1_{\{\text{there is a subgroup strictly between }A,B\}}\right)\log_2 p.
$$
Let $W_2$ be the maximum sum of these charges. As before we are imposing a promise on $R$, without providing the verifier with $R$ or the weight.

**Theorem.** Assume $W_2\le c\log_2(n+1)$ for a fixed positive integer $c$.

1. Positive comparison belongs to promise FewP, requiring the promise only on the source. The exact word count on isomorphic pairs is the sum of squared conjugacy orbit lengths of maximal solvable subgroups of $G$.
2. Suppose also that **one** maximal $G$-invariant chain has
$$
            \sum_{i\in I} d_i^3\log_2 p_i\le a\log_2(n+1)
$$
for fixed $a$, where $I$ consists only of steps of width $p_i^{d_i}$ with $d_i>1$ on which the radical stabilizer acts regularly on the children. Then full group recovery and, with the promises on both inputs, recovery of the comparison coset including emptiness have unique polynomial-time transcripts. In particular comparison is in promise $\mathsf{UP}\cap\mathsf{coUP}$.

Unlike the weight in [Chains](Chains.md), the second term in $W_2$ is quadratic. For example if every $p$-exponent in $n$ is counted without structure, $e(A,p)\le v_p(n)$ and the weight is at most $\sum_p v_p(n)^2\log_2 p$. At the other extreme, when consecutive steps over the same prime are excluded as in Chains, Theorem 1, the compatible weight is zero even at arbitrarily high individual exponents. The additional charge in part 2 is then zero since a primitive regular solvable action has prime degree.

## 1. A polynomial list condition that persists on enlargement

By the count in Chains, Section 2, the total number of invariant chains for $R$ is at most $4n^5(n+1)^c$. The proof of that count only uses the first term in the weight. On every prime-power chain the sum of $d^2\log_2 p$ over imprimitive local actions in $R$ is at most $c\log_2(n+1)$, since local imprimitivity is equivalent to existence of an intermediate invariant partition by transport.

For a proposed transitive solvable subgroup $T$ impose two tests.

* The total number of invariant chains, with endpoints, is at most $4n^5(n+1)^c$.
* On each chain of prime-power widths the sum of $d^2\log_2 p$ over steps imprimitive in $T$ is at most $c\log_2(n+1)$.

Both tests persist on passing to solvable overgroups. Chains can only disappear, and an imprimitive interval for an overgroup on a shared chain was already imprimitive for the subgroup. Both tests are polynomial by capped pair closure and enumeration as in Chains. All width budgets are checked by products of integer powers.

For every $T$ passing the tests one can list all maximal solvable subgroups of $G$ containing $T$. Use [Radical, Section 3](../GraphLocalActions/Radical.md), case 3, since our tests bound even all chains and control the charge on every eligible one. To recall the argument, a maximal chain of any solvable overgroup of $T$ is among the enumerated chains. On primitive steps for $T$ use the polynomial solvable cover of [Envelopes, Corollary 3](../GraphLocalActions/Envelopes.md). On the other steps use the $p^{O(d^2)}$ solvable model list of Corollary 4 there. Each model has order polynomial in its local degree. Combining one choice per depth and transporting it by $T$ covers every desired solvable overgroup by a solvable tree group. Intersect with the relations, discard groups missing $T$, and take inclusion-maximal results. Each operation is polynomial under the tests, and coverage proves the list exact.

Apply this list algorithm abstractly to $R$. Every maximal solvable subgroup of $G$ contains $R$ by normality, so their number is polynomial, and each passes both tests. Guess the canonical table of one such subgroup $M$, checking maximality by applying the list algorithm to $M$ itself. Then choose a comparison $f$ least in $fM$. This gives $[G:M]$ choices for $M$ on positive inputs. Since $N_G(M)=M$ by maximality, this index is the conjugacy orbit size. Summing over $M$ proves part 1.

## 2. Unique recovery

Guess a transitive solvable $T$ by its canonical table and impose the two tests. Generate $H$ by the maximal solvable subgroups on its list. Require that $T$ be normal in $H$ and the intersection of the list. Use the conjugation action and order test of [Translations, Section 3](Translations.md). This forces $R\le T\le H\le G$. The true $T=R$ passes and gives $H=G$.

Try all prime-power chains of $H$. They are among those of $T$. At a representative parent let $S$ and $J$ be the local actions of $T$ and $H$, respectively. Use the following choices.

* Where $S$ is primitive, use the polynomial cover from [Local radicals, Lemma 3 and Section 3](../GraphLocalActions/LocalRadicals.md) on the known primitive solvable group $S$. This covers every full local group with primitive radical containing $S$ as a subgroup of that full local group.
* Wherever the width $p^d$ has $|J|\le p^{d^2+d}$, also permit a translation trial at cost $d^2\log_2 p$. Use $P=O_p(S)$, $Q=P_x$ for a child $x$, and try $[P,C_{S_x}(Q)]$. If $P$ itself is regular elementary abelian also try $P$. Retain only regular elementary abelian candidates normal in $J$. Use their full affine normalizers. For $d=1$ one may simply try a Sylow $p$-subgroup of $S$, applying the same tests.
* At a translation trial also permit the full list from Translations, Section 2, when $P$ is transitive, at additional cost $d^3\log_2 p$.

Keep total quadratic cost at most $c\log_2(n+1)$ and additional cubic cost at most $a\log_2(n+1)$. Enumerate large local groups explicitly only after checking the degree and order budgets. Every position has a constant number of procedure choices, so choosing the procedures over a chain has only polynomial cost since its length is at most $\log_2 n$. The trial counts and product of local group orders then follow the two budgets. As in Chains, use $H$ transports and intersect the resulting tree groups with the relations, requiring all answers to lie in $H$.

Consider the particular maximal chain of $G$ in part 2. Every local full action is primitive affine. If the interval is a cover for $R$, the local radical of the full action contains the primitive image of the $R$-stabilizer, and $S$ is primitive too. Use the first procedure. At all remaining steps the total quadratic cost is within budget by $W_2$. The true translations $V$ are contained in $S$ and normal in $J$. For a nonregular radical image the commutator formula of Translations, Section 6, gives $V$ exactly. At a prime degree step a Sylow subgroup gives $V$. At the remaining regular steps the full translation lists fit the additional budget by the choice of chain. These choices give a trial containing $G$ and force $H=G$. Since $T$ is solvable normal in $H$ and contains $R$, it follows that $T=R$. Conversely $T=R$ passes since all intersections consist of genuine automorphisms.

For comparison choose a maximal $G$-invariant chain of the recovered source and try the matching maximal chains of the recovered target. At steps with primitive local radical, use the polynomial radical conjugator coset of Chains, Section 4. These steps are detected by enumerating up to the polynomial order cap there, since primitive radical forces that order bound. All other steps are noncovers for $R$, so their full affine groups fit the quadratic budget. Find the unique minimal normal translation groups in the explicit primitive local actions and use all affine maps. Any comparison matching the chains is included in these cosets. The tuple procedure and recovered source group now give the entire answer. This argument needs no cubic budget for comparison after recovery. $\square$
