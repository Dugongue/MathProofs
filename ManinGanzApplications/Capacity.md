# Reducing graph capacity to dense Cayley graphs of alternating groups

*Catalogue 204 · An equivalence, with the decision question still open*

For a nonempty finite graph $G$, write $A_k(G)=\alpha(G^{\boxtimes k})$ and $\Theta(G)=\sup_k A_k(G)^{1/k}$. Two words can share a code when some coordinate has distinct nonadjacent letters. Supermultiplicativity gives convergence of the roots, also along multiples of a fixed length. The [computability question](https://arxiv.org/abs/2010.06873) asks for one algorithm approximating $\Theta$ to arbitrary rational accuracy. We use constant compositions, related to [Vrana's probabilistic refinements](https://arxiv.org/abs/1903.01857). We give the quantitative reduction directly. No priority claim is intended.

**Theorem.** Put $F_m=2^{\lceil\sqrt m\rceil}$. Each of the following would suffice, and each is necessary, for a positive answer.

1. On Cayley graphs $Y$ of alternating groups $A_{m+1}$, $m\ge5$, of diameter two and degree at least $(1-1/(m+1))|A_{m+1}|$, return a rational $U$ with $\Theta(Y)\le U\le F_m\Theta(Y)$. The graph can be supplied explicitly with its group labels.
2. For such $Y$ and a positive rational $b$, compute a finite block limit $B(Y,b)$ such that if $\Theta(Y)>F_m b$, then $A_k(Y)>b^k$ for some $1\le k\le B(Y,b)$.
3. The same bound as in 2, with block length replaced by length of a path between specified marks of one fixed integer cubic as described in Section 3.

The approximation factor in 1 tends to infinity. It can even be replaced throughout by any computable integer factor $F_m\ge2$ with $\log F_m=o(m)$. No convergence modulus for the latter hypothesis is required.

## 1. Keeping the same composition in every block

Let $G$ have $v$ vertices. For $m>v$, and nonnegative integer counts $c$ summing to $m$, let $T_c$ be the graph induced in $G^{\boxtimes m}$ by words with these counts. Put $M_m=\max_c\Theta(T_c)$. Then
$$
 M_m^{1/m}\ \le\ \Theta(G)\ \le\ ((m+1)^v M_m)^{1/(m-v)}. \tag{1}
$$
The lower bound follows by concatenating blocks. For the upper bound take an optimal code of length $k(m-v)$. Retain the largest class with common total counts $a_i$, losing a factor at most $(km+1)^v$. Choose $c_i\ge\lceil a_i/k\rceil$ with sum $m$, possible by rounding up and filling the slack. Append the same suffix to every retained word so that its new counts are $kc_i$.

Apply one random permutation of all $km$ positions to the code. A given word lands with counts $c$ in **each** of its $k$ successive blocks with probability
$$
 \frac{\binom m{c_1,\ldots,c_v}^k}{\binom{km}{kc_1,\ldots,kc_v}}
 \ \ge\ (m+1)^{-vk}.
$$
Indeed use independent letters of law $c/m$. Counts $c$ are a most probable outcome in one block, hence have probability at least $(m+1)^{-v}$. Transferring one occurrence from an overrepresented positive-probability letter to an underrepresented one increases the multinomial probability until the counts are $c$. Zero-probability letters can be dropped. Conditioning on total counts $kc$ divides the probability of all blocks having counts $c$ by a number at most one.

For some common permutation at least that fraction of the retained words survives, giving a code in $T_c^{\boxtimes k}$. Hence
$$
 A_{k(m-v)}(G)\le(km+1)^v (m+1)^{vk} M_m^k.
$$
Taking $k$th roots and passing to the limit proves (1). No additivity under disjoint union is assumed.

## 2. Realizing each composition on a simple group

Fix a word $w$ of counts $c$. Since $m>v$ it has a repeated letter. Even permutations act transitively on its type class because an odd permutation can be corrected by swapping two identical positions before applying it. Pull $T_c$ back along $\pi\mapsto\pi w$ on $A_m$, making each fiber a clique and joining two different fibers exactly for adjacent images. The resulting graph $X$ is invariant under left translations, hence Cayley. Projection and any section both preserve distinguishability. Thus $A_k(X)=A_k(T_c)$ at every length.

View $A_m$ as a point stabilizer in $A_{m+1}$. In each left coset place a translated copy of $X$, and join all vertices in different cosets. Equivalently use the Cayley connection set for $X$ together with every element outside the stabilizer. The result $Y$ has at least the claimed degree. It has diameter two unless complete, in which case its capacity is one and no query is needed. Projection from each copy to $X$ using fixed coset representatives, and inclusion of one copy, still preserve distinguishability. In particular $A_k(Y)=A_k(T_c)$ for all $k$.

If 1 holds, maximize its answers over compositions, using one for complete cases, obtaining $M_m\le U_m\le F_m M_m$. By (1) we have the certified interval
$$
 \left[(U_m/F_m)^{1/m},\ ((m+1)^v U_m)^{1/(m-v)}\right].
$$
Test widths at successive $m$ with outward rational rounding of error at most $1/m$ per endpoint. Since $1\le U_m\le F_m v^m$, the log ratio tends to zero and the upper endpoints stay bounded. Stop when the desired accuracy is reached. Conversely arbitrary-accuracy computation gives 1 since capacities are at least one.

## 3. A bounded search on one fixed cubic

For 2, general approximation can distinguish the overlapping alternatives $\Theta(Y)<F_m b$ or $\Theta(Y)>b$ by refining enclosures until at least one strict inequality is certified. In the first case output 1. In the second search for a witnessing block. Conversely, given the bound in 2, test all blocks through it. Success proves $\Theta(Y)>b$, failure proves $\Theta(Y)\le F_m b$. Take $b=1,2,4,\dots$ up to the first failure. It occurs by the first $b\ge |Y|$. The upper bound $F_m b$ is within factor $2F_m$ by the previous success or the trivial lower bound one. Since $\log(2F_m)=o(m)$ this suffices in Section 2.

For 3, number the finite inputs $(Y,b)$ by integers $j$. Use the equivalence relation on naturals with singleton classes except that $2j$ and $2j+1$ are joined exactly when a block with $A_k(Y)>b^k$ exists. This is computably enumerable by exhaustive finite code search. The [cubic construction](Cubic.md) realizes this equivalence on a fixed row of marks of a single integer polynomial of total degree at most three, by unit coordinate moves among its integer zeros. The endpoints for input $j$ are the marks of $2j$ and $2j+1$ in that row. Both the polynomial and the row are fixed once for this relation.

Replace the witness in 2 by a path between these endpoints. Bounded paths can be searched finitely since there are only twice the ambient dimension many possible steps at each vertex. Both arguments in the preceding decision procedure apply with path search. The missing bound concerns only inputs with the specified capacity gap. Undecidability of unrestricted cubic connectivity gives no negative answer to this restricted question.
