# Removing code closure under finite actions

For a finite simple graph $`G`$ with alphabet $`V`$, call letters confusable if they are equal or adjacent. The strong power $`G^{\boxtimes n}`$ tests confusability in every coordinate. A code is an independent set. Write $`\alpha`$ for the maximum code size and $`\Theta`$ for its ordinary Shannon capacity, the limit of the $`n`$th roots of the maximum sizes in the strong powers.

Let $`S`$ be a finite monoid of maps $`V\to V`$ containing the identity. A map acts on all positions of a word simultaneously. An $`S`$-closed code contains the images of all its members under every map. Let $`I_n`$ be its maximum possible size and $`\Lambda`$ the limit of $`I_n^{1/n}`$, whose existence is proved below.

We give two different ways to remove the closure requirement.

* For any group of graph automorphisms one induced subgraph has exactly the required base. Its vertex set can be found by deletions. The loss in code length is bounded independently of the desired precision.
* For a single map preserving confusability, including noninvertible maps, the base is uniformly approximable given ordinary graph capacities. The result extends to a family with nested kernels under the factorization hypothesis below. Its finite list of ordinary graphs can depend on the required accuracy.

## A common prefix for every comparison

Start with $`U=V`$. If $`s,t\in S`$ agree or have confusable outputs on each letter of $`U`$, delete from $`U`$ every letter where they differ. Iterate to stability, applying a deletion only when it removes a letter. Thus any two maps distinct on the final $`U`$ have nonconfusable outputs at some letter of $`U`$.

Every subset with this last property survives every deletion by induction. Hence $`U`$ is the unique largest such subset. It is invariant under $`S`$. Indeed, if $`s,t`$ differ somewhere on $`r(U)`$ then $`sr,tr`$ differ on $`U`$, and a witness to their nonconfusability gives one in $`r(U)`$. Consequently $`U\cup r(U)`$ has the property and is contained in $`U`$.

The letters in a word of a closed code form a subset with the property, since the two image words are either identical or distinguishable. Thus if $`U`$ is empty every positive-length size is zero. Otherwise fix the word $`w`$ listing $`U`$ once, of length $`N=|U|`$. Let $`J_n`$ be the largest size of a set $`C\subset U^n`$ such that **each image set** $`s(C)`$ is a code. Equal images of distinct words are allowed. The identity requires $`C`$ itself to be a code. Then
```math
 I_n\le J_n\le I_{n+N}.
```
For the second inequality use the closed family of words $`s(w)s(x)`$ for $`s\in S`$ and $`x\in C`$. Different prefixes are distinguishable. Equal prefixes mean the maps agree on $`U`$, leaving a single image code to check. Concatenation makes $`J_n`$ supermultiplicative and $`1\le J_n\le N^n`$. The inequalities prove existence and equality of the two exponential bases.

**Exact removal.** If every $`s`$ sends nonconfusable pairs in $`U`$ to nonconfusable pairs, then
```math
 J_n=\alpha(G[U]^{\boxtimes n}),\qquad \Lambda=\Theta(G[U]).
```
Indeed all the image conditions hold automatically for every independent set on $`U`$. The finite inequalities hold also with any extra graph factor left untouched, inserting the prefix only on the acted-on coordinates. In particular a single noncomputable base obtained using a group of automorphisms would immediately give a single ordinary graph with the identical capacity.

## A simultaneous coding lemma

The following argument uses the method of Gargano, Körner and Vaccaro on Sperner capacities. Compare the exposition by [Alon and Alweiss](https://arxiv.org/abs/1905.10483). We prove the version needed here.

Suppose $`H_1,\ldots,H_r`$ are graphs on a common nonempty finite set $`X`$, with a common transitive group $`\Gamma`$ of automorphisms. Let $`a_l`$ be the largest size of a subset of $`X^l`$ which is a code in each separate $`H_i^{\boxtimes l}`$. Then
```math
 \lim_{l\to\infty} a_l^{1/l}=\min_i\Theta(H_i).
```
The limit exists by concatenation and the upper bound is immediate. Proceed by induction on $`r`$. At length $`l`$ take two equally large codes $`A,B`$ in $`X^l`$, the first simultaneous for the first $`r-1`$ graphs and the second for the last graph, trimming to the smaller optimum $`m`$. Use $`\Delta=\Gamma^l`$ acting transitively on $`X^l`$.

Form a directed multigraph on $`\Delta`$. For each label $`x\in X^l`$ pair the occurrences $`x\in\sigma A`$ bijectively with the occurrences $`x\in\tau B`$, drawing a directed edge $`\sigma\to\tau`$ labeled $`x`$ for every pair. The occurrence counts agree by transitivity and equal code sizes. Each state has $`m`$ outgoing edges with distinct labels forming a simultaneous code for the first graphs, and $`m`$ incoming edges with distinct labels forming a code for the last graph. From one starting state at least $`m^h/|\Delta|`$ paths of length $`h`$ have a common endpoint. At the first edge where two paths differ they have the same tail, so their labels distinguish them in every one of the first graphs. At the last differing edge they have the same head, giving the last graph. Thus these paths give a simultaneous code of length $`hl`$. First let $`h`$ tend to infinity, then $`l`$, to finish the induction.

## A chain of observation kernels

For $`s\in S`$ its kernel on $`U`$ is the equivalence relation $`sa=sb`$. Assume the distinct kernels are linearly ordered by inclusion
```math
 R_0\subsetneq R_1\subsetneq\cdots\subsetneq R_h.
```
Here $`R_0`$ is equality. Write $`S_j`$ for the maps of kernel $`R_j`$, and $`X_j=U/R_j`$. Assume that when $`j<k`$, $`s\in S_j`$ and $`t\in S_k`$, the factor map $`sa\mapsto ta`$ preserves confusability on $`s(U)`$. This holds in particular for the monoid of powers of any one confusability-preserving map $`f`$. Its kernels grow with the exponent, and strict inclusion forces the larger exponent on the coarser side, so the factor is a further power of $`f`$. Maps with the same kernel need not give identical confusability tests in the general theorem.

Each $`s\in S_j`$ induces an injection $`X_j\to V`$. Pull $`G`$ back by this injection to a graph $`G_{j,s}`$ on $`X_j`$. Use an additional one-element set $`X_{h+1}`$ above the last level. Write $`p_j:X_j\to X_{j+1}`$ for the natural projections.

A count vector $`u`$ on $`U`$ with total $`n>0`$ determines pushed-forward counts $`u_j`$ on every $`X_j`$. For each $`j\le h`$ fix a parent word $`y`$ of counts $`u_{j+1}`$. Let
```math
 T_j(u)=\{x\in X_j^n : x\text{ has counts }u_j,\ p_j(x)=y\},
 \qquad H_{j,s}(u)=G_{j,s}^{\boxtimes n}[T_j(u)].
```
These sets are nonempty by the consistency of counts. Permuting positions shows that the parent choice is immaterial up to simultaneous isomorphism. The group of permutations preserving $`y`$ acts transitively on $`T_j(u)`$ and preserves every graph $`H_{j,s}(u)`$. Denote the simultaneous maximum code size for these graphs by $`b_j(u)`$.

**Exact count at a fixed composition.** Among sets in the definition of $`J_n`$ consisting entirely of words of counts $`u`$, the maximum is
```math
 \prod_{j=0}^h b_j(u).
```
Indeed take the images of the chosen words on successive quotients. At each parent, the number of distinct children is bounded by $`b_j(u)`$ since all the maps of this level are injective on the quotient. Conversely start at the unique top word and take optimal child sets separately at every parent. Children of distinct parents at level $`j+1\le h`$ are distinguishable for every $`s\in S_j`$. Their parents are distinguished by any $`t\in S_{j+1}`$, and the factor map carries confusability to confusability. Thus the unions of the child sets still pass all their tests. Inductively the claimed size is attained.

## A finite list of ordinary graph queries

Define
```math
 B(u)=\prod_{j=0}^h\min_{s\in S_j}\Theta(H_{j,s}(u)).
```
For any $`b\ge1`$ put $`k=b+N`$ and $`M_b=\max_{|u|=k}B(u)`$. Then
```math
 M_b^{1/k}\le\Lambda\le
 \big((k+1)^{N(h+1)}M_b\big)^{1/b}.
```
For the lower bound, fix $`u`$. In $`T_j(mu)`$ choose the parent to be $`m`$ repetitions of the original parent. The subfamily imposing counts $`u_j`$ separately in every block carries precisely the simultaneous strong powers of the graphs $`H_{j,s}(u)`$. Apply the simultaneous coding lemma independently at each level, then use the fixed-composition formula and let $`m`$ increase. This gives $`\Lambda\ge B(u)^{1/k}`$.

For the upper bound take an optimal $`J_{mb}`$ family and retain a most frequent letter-count vector $`v`$, losing at most a factor $`(mb+1)^N`$. Choose $`u`$ of size $`k`$ with $`mu_a\ge v_a`$ for every $`a\in U`$, possible by rounding $`v_a/m`$ upward and padding. At each level $`T_j(v)`$ embeds into $`T_j(mu)`$ by appending a fixed word with the missing counts and extending its parent accordingly. In particular $`b_j(v)\le b_j(mu)`$.

Fix a level. In $`T_j(mu)`$ take the repeated parent as above and permute positions uniformly and independently within each parent letter class. For every word the probability that all $`m`$ blocks have the prescribed counts $`u_j`$ is at least $`(k+1)^{-Nm}`$. To see this, first give each position an independent child drawn with the prescribed relative frequencies for its parent letter. Conditioning on the aggregate counts gives the uniform permutation law. The desired event implies those aggregate counts, so conditioning only helps. In one block and one nonempty parent class expose the child counts successively, conditioning on the preceding prescribed counts. Each next count is binomial with integer mean equal to the required count. This mean is a mode by the ratio of successive probabilities, hence has probability at least $`1/(k+1)`$, also valid for deterministic counts. There are at most $`|X_j|\le N`$ child counts across the classes.

Some common permutation therefore retains at least that fraction of an optimal simultaneous code. The retained code is a code for every $`H_{j,s}(u)^{\boxtimes m}`$, so
```math
 b_j(v)\le (k+1)^{Nm}\min_{s\in S_j}\Theta(H_{j,s}(u))^m .
```
Multiply across levels, restore the count-vector loss and pass to $`mb`$th roots. This proves the bounds.

The log-width tends effectively to zero since $`M_b\le N^k`$ by the lower bound and $`\Lambda\le N`$. Thus the requested accuracy determines a finite list of ordinary capacity queries in advance. Conversely the identity action gives every ordinary graph capacity. All the individual queries above concern vertex-transitive graphs. This proves equivalence of the uniform approximation problems for this class, including its single-map subclass. The finite group result at the start is stronger in a different direction since it gives one induced subgraph independent of the accuracy.
