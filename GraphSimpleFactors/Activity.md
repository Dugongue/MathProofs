# How many simple factors can one vertex see?

Let $H=\prod_{i\in I} U_i$ be a permutation group on $n\ge2$ vertices with all $U_i$ nonabelian simple. Put
$$
 A(x)=\{i: U_i\text{ does not fix }x\}.
$$
This set is constant on $B=Hx$ since each factor is normal. Write $A(B)$ for it. The kernel on $B$ consists exactly of the inactive factors by the normal subgroup description in the [overview](README.md). Logarithms are binary.

## 1. A local index inequality

**Lemma 1.** Restrict to $I=A(B)$ and let $D$ be the stabilizer of $x$ in this active product. Then
$$
       2^{|I|}\le |B|,\qquad
       \prod_{i\in I}|\operatorname{Out}(U_i)|\le |B|^{O(1)} .
$$

**Proof.** Split $I$ into $P$ and $F$ according as the projection $D_i$ into $U_i$ is proper or full. Write $U_J=\prod_{j\in J}U_j$ and $D_J$ for the projection to those coordinates. Then
$$
 |B|=[U_P:D_P]\,[U_F:D_F]\,[D_F:D\cap U_F].
$$
The first term is at least $\prod_{i\in P}[U_i:D_i]$.

The subdirect product $D_F$ is a product of diagonal simple groups on disjoint sets of coordinates with arbitrary isomorphisms along each diagonal. Project away the last coordinate. The kernel is normal in that simple coordinate by surjectivity. A full kernel splits off that coordinate. With trivial kernel the last coordinate is an onto homomorphism from the previous product of diagonals. Exactly one direct factor maps onto it, since the images are commuting normal subgroups, and this map is an isomorphism. This proves the description by induction.

A diagonal of length $l\ge2$ with group $T$ contributes $|T|^{l-1}$ to the second index, at least $2^l$. The normal subgroup $D\cap U_F$ of $D_F$ contains no singleton diagonal factor, since such a factor would lie in the kernel on $B$. Hence every singleton of type $T$ contributes $|T|$ to the third index. This proves the first inequality even when the proper and full projections are linked.

For the second use the [outer automorphism bound](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=16) $|\operatorname{Out}(T)|=O(\log |T|)$ from the classification of finite simple groups. The coset action of degree $d_i=[U_i:D_i]$ for a proper projection is faithful by simplicity. Thus its outer order is at most $d_i^{O(1)}$ by $|U_i|\le d_i!$. For length at least two charge $|T|^{O(l)}$ to $|T|^{l-1}$ and for a singleton charge a polynomial in $|T|$ to the third index. All exponents are absolute. $\square$

## 2. A polynomial list from fractional covers

Call $J\subseteq I$ covered at cost $c$ if there are nonnegative weights with
$$
 \sum_x w_x\le c,\qquad \sum_{x:i\in A(x)} w_x\ge1\quad(i\in J).
$$
Here $I$ is again the full set of factors. For fixed integer $c\ge1$ these subsets can be listed deterministically in polynomial time. The coverage can be distributed across many vertices.

**Lemma 2.** For any $n$ sets of maximum size $d$ on a finite ground set, the number of subsets covered at cost $c$ is at most
$$
                (1+n2^d)^c\, e^{cd}.
$$

**Proof.** Let $S$ be uniform on the covered subsets. Each has size at most $cd$ by summing the inequalities. For each $S$ choose one cover and pad to total weight $c$ with the empty set. Pick a set according to these normalized weights and intersect it with $S$, obtaining $Y$. There are at most $1+n2^d$ possible $Y$. Conditional on $S$, every member survives with probability at least $1/c$.

Use membership bits $S_i$ in fixed order. Given a prefix $S_{<i}$ of positive probability let $p$ be the conditional probability that $S_i=1$. The conditional mutual information between $S_i$ and $Y$ at this prefix is the average relative entropy of the posterior bit distribution with respect to its prior. Whenever $i\in Y$ the posterior is concentrated at one, giving $\log(1/p)$. All other terms are nonnegative. The event has conditional probability at least $p/c$. Use the usual zero convention for $p=0$.

The bit entropy is at most $p\log(1/p)+p\log e$ since $-(1-p)\ln(1-p)\le p$. Averaging and using both chain rules gives
$$
 \mathsf H(S)\le c\,\mathsf I(S;Y)+(\log e)\,\mathbb E|S|
       \le c\log(1+n2^d)+cd\log e.
$$
Exponentiating proves the claim. The random choice serves only to count. $\square$

By Lemma 1 use $d\le\log n$. Test coverage by rational linear programming. The family is downward closed, so start at the empty set and extend a passing set only by larger indices. Every covered set occurs once, with at most $|I|$ tests per passing set. At cost five the list has size at most $(1+n^2)^5 n^{5\log e}$. No search over all subsets of logarithmic size is necessary.
