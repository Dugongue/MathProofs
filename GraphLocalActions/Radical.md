# A FewP bound from a transitive solvable radical

The full automorphism group in this chapter can be **nonsolvable**. Neither a subgroup nor a chain of blocks is given. Use a graph or explicit fixed-arity relation table $X$ on $n$ points. Write
$$
 G=\operatorname{Aut}(X),\qquad R=\operatorname{Rad}(G)
$$
where $R$ is the largest solvable normal subgroup. It exists because the product of two solvable normal subgroups is solvable by the extension property. It is characteristic.

[Local radicals, Theorem 1](LocalRadicals.md) strengthens the primitive case to unambiguous recovery without knowing the radical order. The counting formula below also applies to imprimitive transitive radicals, where that theorem need not apply.

## 1. Statement

Use any of the following three promises on $R$.

1. $R$ acts primitively.
2. $R$ acts transitively and $\sum_p v_p(n)^2\log_2 p\le C\log_2(n+1)$ for a fixed positive integer $C$.
3. $R$ acts transitively and satisfies the partition, eligible chain and cost bounds of [Verification, Theorem 3, case 2](Verification.md), with the tests evaluated on $R$ in $X$.

**Theorem 1.** On each of these promises, positive graph isomorphism belongs to promise FewP. It suffices to promise the source. More precisely let $s(G)$ denote the number of subgroups maximal by inclusion among the solvable subgroups of $G$. Then $s(G)$ is polynomially bounded on the promise. There is a polynomial verifier with zero accepting words on nonisomorphic inputs and exactly
$$
       \sum_{M\ \mathrm{maximal\ solvable\ in}\ G} [G:M]
       =\sum_{\mathcal O}|\mathcal O|^2
       \ \le\ s(G)^2
$$
accepting words on isomorphic inputs on the promise, where $\mathcal O$ runs through conjugacy orbits on those subgroups.

**Theorem 2.** If additionally $|R|$ is specified correctly, full automorphism recovery has a unique polynomial-time transcript. On two such inputs the whole comparison coset, including emptiness, has a unique transcript. Thus comparison belongs to promise $\mathsf{UP}\cap\mathsf{coUP}$. In particular this requires no extra input when the radical is promised regular, since then $|R|=n$.

## 2. The common subgroup

For any solvable $M\le G$, the group $RM$ is solvable, by normality of $R$ and solvability of $RM/R$. Hence every maximal solvable subgroup contains $R$. The intersection of **all** maximal solvable subgroups is itself solvable and normal, because conjugation permutes the family, so this intersection is exactly $R$. Moreover their union is $G$, since each cyclic subgroup is solvable.

Each maximal solvable $M$ satisfies $N_G(M)=M$. Indeed adjoining any normalizing element gives a cyclic extension of $M$, still solvable. Consequently its conjugacy orbit has length $[G:M]$. This argument works even if $G$ is solvable, with the single member $G$.

## 3. Computing the list above a supplied group

For a **given** solvable subgroup $J\le G$ satisfying the chosen promise condition in place of $R$, we can deterministically list all maximal solvable subgroups of $G$ containing $J$ in polynomial time. This assertion makes no promise on $G$ or its radical.

* In case 1 use [Envelopes, Corollary 3](Envelopes.md). Intersect the small solvable groups there with $G$ by testing each element on the table. No generators of $G$ are needed.
* In case 2 use [Envelopes, Corollary 4](Envelopes.md).
* In case 3 use the same proof as Corollary 4, restricting to eligible chains for $J$. Every maximal chain of a solvable overgroup is eligible for $J$, since the overgroup acts primitively and solvably on each interval and preserves the table. Use the strengthened solvable covers of Corollary 3 at primitive steps for $J$, and the solvable small models of Corollary 4 at the other steps. The cost and number of trials are polynomial by the eligible chain hypotheses. Intersect with the table by the tuple procedure in [Verification, Section 1](Verification.md). Deduplication and inclusion tests give precisely the maximal solvable overgroups.

All input tests on $J$ in these three cases are polynomial, with early termination at the stated caps. The conditions persist on passing from $J$ to **any solvable overgroup** inside $G$. For case 1, primitivity persists. In case 2 the numerical condition is unchanged. In case 3 the larger subgroup has fewer or equal invariant partitions, and each of its eligible chains is also eligible for $J$. This follows since the smaller group's local orders cannot be larger and the optional component test concerns the graph and partitions alone. Imprimitivity of a transitive overgroup on a step implies imprimitivity of the subgroup on it. Thus the cost of a retained chain cannot increase.

Applying the list bound abstractly with $J=R$ bounds the number of **all** maximal solvable subgroups by a polynomial, since all contain $R$. This use of $R$ is for counting. The verifier in Theorem 1 is never supplied $R$.

## 4. Exact ambiguity

Guess one subgroup $M$ using the canonical table in [Verification, Section 1](Verification.md). Check that it consists of symmetries, is solvable and satisfies the chosen condition. Apply Section 3 with $J=M$ and require the list to consist only of $M$. This certifies actual maximality in $G$. Conversely on the promise **every** maximal solvable subgroup passes by Section 2 and persistence of the condition.

Guess a comparison $f$ and require it to be the least map in $fM$, by stabilizer chain minimization. Each subgroup contributes exactly $[G:M]$ words on isomorphic inputs, and none otherwise. The self-normalizer identity of Section 2 proves the formula and Theorem 1. No branch chooses a chain, model or generating tuple in the internal list algorithm.

In fact the same count gives a promise FewP statement without mentioning the radical whenever at least one maximal solvable subgroup passes the chosen structural condition and the sum of the indices of the passing ones is polynomial. The radical hypotheses above ensure both facts by group theory.

## 5. Certifying the radical given its order

Guess a solvable subgroup $J$ of the specified order by its canonical table, with the same subgroup and structural checks. List its maximal solvable overgroups inside $G$. Require that their intersection equal $J$. Use the following concrete test, which avoids any general subgroup intersection algorithm.

Let $L$ be generated by the listed groups. Require that conjugation by its generators permutes the list, checking group equalities by generator membership. Compute the permutation image on the list. Its kernel in $L$ has order $|L|$ divided by the order of that image. By self-normalization in $G$, this kernel is precisely the intersection of the listed groups, all of which lie inside $L$. Each contains $J$, so it suffices to check that the kernel has order $|J|$.

The list is nonempty, and every member contains $R$. Hence a passing $J$ contains $R$ and equals it by the promised order. Conversely $R$ passes, since its list consists of **all** maximal solvable subgroups, is closed under conjugation and intersects in $R$. Its union is $G$, so the generated group $L$ recovers $G$.

On two inputs, any comparison carries the recovered radicals onto each other. Choose a longest invariant chain for the first radical and try all longest chains for the second. In case 1 each has only the trivial interval for degree greater than one. In cases 2 and 3 their lists are polynomial by the same counting bounds as before, since a longest chain of a solvable transitive group is eligible. On the chosen chains use the local conjugator lists, transports in the radicals, and tuple procedure of [Verification, Sections 1 and 3](Verification.md). To see why they still cover every actual comparison, transport it at two nodes of a depth using elements of the two radicals. The difference between the transported maps lies in the source radical stabilizer since the comparison conjugates radicals. Hence one coset of the local radical action per depth still suffices. All outputs are checked as comparisons on the actual data. One success gives the entire comparison coset using the recovered full group. This proves Theorem 2.

**Further version.** Instead of the order of $R$, one may specify the correct number $s(G)$ of maximal solvable subgroups. Reject counts exceeding the polynomial bound of Section 3 before guessing any tables. In Theorem 1's setting guess the sorted canonical tables of the subgroups, verify each as in Section 4 and require exactly the specified number of distinct entries. Every member passes under the promise, so this forces the list, and its generated group is $G$. For comparison fix one listed source group and try all listed target groups as its image under conjugation. The same longest-chain argument works on each pair, since all satisfy the inherited conditions. This version also gives unique transcripts for recovery and both comparison answers.

If $G$ is itself solvable, the single maximal subgroup is $G$ and the radical equals $G$. The counting proof then gives one accepting word. In general a polynomial bound on the number of possible entries alone does not specify that number. Without the stated additional information we claim the FewP result of Theorem 1, with no assertion of unique recovery in that generality.
