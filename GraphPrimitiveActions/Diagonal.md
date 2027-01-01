# Diagonal groups and regular nonabelian minimal normal subgroups

Let $X$ be a simple graph, neither empty nor complete, on a set $\Omega$ of size $n$ which is not a prime power. Suppose a primitive subgroup $H\le G=\operatorname{Aut}(X)$ is supplied, with its socle $D$ and simple factors. We treat the diagonal types SD and CD, the types HS and HC with two minimal normal subgroups, and type TW with one regular nonabelian minimal normal subgroup.

**Proposition.** In these cases one can deterministically find an element of $G\setminus H$ if one exists, or establish $H=G$, in polynomial time in the permutation input length and $n$. For two graphs with their full groups in these types one can find a comparison or certify emptiness in the same bound.

We use [Aschbacher, *Overgroups of primitive groups*](https://doi.org/10.1017/S1446788708000785), especially Lemma 2.2, Definition 2.3, Propositions 7, 9 and 11 and Lemmas 5.4–5.5. His terms for these three families are diagonal, doubled and complemented, respectively. For primitive permutation groups the generalized Fitting group there is the socle. The following tests use only the supplied subgroup and the graph.

## 1. Size of the socle

Write $D=T_1\times\cdots\times T_r$, with all factors isomorphic to a nonabelian simple group $T$. Fix a vertex $o$. In the diagonal case $D_o$ is a product of full diagonals on disjoint parts of a partition of the $r$ factors. There are no singleton parts, as a factor contained in $D_o$ would fix every vertex by normality in the transitive $D$. If the partition has $s$ parts, then $n=|T|^{r-s}$ with $s\le r/2$. In the doubled case each of the two minimal normal subgroups is regular and $|D|=n^2$. In the complemented case $|D|=n$. Thus in every case
$$
                        |D|=|T|^r\le n^2 .
$$
We can use full multiplication tables for $D$ and its factors.

## 2. All comparisons respecting the socle

For two transitive socles $D,D'$ of the indicated kind, use distinguishable origins $o,o'$ chosen by the input orders. It suffices to seek comparisons sending $o$ to $o'$, since $D'$ is transitive. Give each element $a\in D$ the pair of bits
$$
             c(a)=\big(\mathbf 1_{ao=o},\ \mathbf 1_{\{o,ao\}\in E(X)}\big)
$$
and define $c'$ likewise. Use zero for adjacency to oneself.

A group isomorphism $\alpha:D\to D'$ taking $c$ to $c'$ gives a well-defined bijection
$$
                           ao\longmapsto\alpha(a)o'.
$$
The first bit gives exactly $\alpha(D_o)=D'_{o'}$. The second, applied to $a^{-1}b$, gives preservation of adjacency between $ao$ and $bo$. The bijection conjugates $D$ onto $D'$ by $\alpha$. Conversely any graph comparison taking origin to origin and conjugating the socles induces precisely such an isomorphism. This test uses the whole table on $D$, so it does not require a choice of coset representatives compatible with permutations of simple factors.

An isomorphism of direct products of nonabelian simple groups permutes the individual factors, which are the minimal normal subgroups. Require matching factor counts and isomorphic factors. Use fixed identifications with $T$ on both sides. By two-generation of nonabelian finite simple groups, one can find these identifications and list all automorphisms by trying the images of a generating pair and propagating products. See [Guralnick and Kantor, *Probabilistic generation of finite simple groups*](https://pages.uoregon.edu/kantor/PAPERS/gkfinal.pdf). There are at most $|T|^2$ images to try per factor.

Choose one automorphism per **source** factor and let $A$ be their product in the chosen coordinates. The total number of trials is at most $|D|^2\le n^4$. For each, seek arbitrary coordinate permutations $\pi$ carrying $c\circ A^{-1}$ to $c'$. This is the [table comparison procedure](README.md) on $r$ arguments with alphabet $T$, in time polynomial in $|T|^r$. A successful trial gives all the isomorphisms $\pi A$ for $\pi$ in a transporter $\pi_0 R$, with generators for $R$.

In self-comparison take the same origin and identifications. Check the induced permutations from $\pi_0 A$ and from $\pi_0 z A$ for every generator $z$ of $R$. If any is outside $H$, return it. Otherwise the whole trial lies in $H$. Indeed division by the representative gives the maps induced by the generators of $A^{-1}RA$, and the induced action on cosets respects composition. Since $D\le H$ is transitive, this detects any element of $G$ outside $H$ normalizing $D$, even one moving the origin. In particular it suffices when $D$ is the socle of $G$. For two graphs supplied with their full groups any comparison necessarily conjugates their socles, so these trials already solve comparison. One success and the full source group give the whole isomorphism coset.

## 3. Detecting the other overgroups

We handle the possibility that $G$ does not normalize $D$. As $H$ is primitive, so is $G$. It cannot contain $\operatorname{Alt}(\Omega)$ by the graph hypothesis. Apply Aschbacher's Propositions 7, 9 and 11 with ambient symmetric group, subgroup $H$ and overgroup $G$. Besides equality of socles there are two possibilities to test.

**An added centralizer.** If $H$ is complemented the new socle can be $D C_{\operatorname{Sym}(\Omega)}(D)$. List the centralizer of the regular $D$ by all right multiplications after identifying $ao$ with $a$. Test each element for graph preservation and nonmembership in $H$. In this case all preserve the graph. The centralizer meets $D$ trivially by centerlessness and is nontrivial. Its intersection with $H$ is normal in $H$, hence trivial since $D$ is the unique minimal normal subgroup of $H$. The test therefore finds a strict enlargement.

**A product action.** In the remaining case $G$ is semisimple in Aschbacher's terminology. Let $E$ be a transitive minimal normal subgroup of $H$, obtained as the product of an $H$-orbit of factors of $D$. In the doubled case either orbit works. The cited propositions and Lemma 5.4(3) give $b=1$ in the notation of that paper, so each simple factor of $E$ lies inside one component of the overgroup. Lemma 5.5(2)–(5) now gives the following description.

* The action is on a Cartesian product with coordinates $\Gamma_i$ of equal size $m$. The socle of $G$ contains the independent natural alternating group on each $\Gamma_i$, since $H$ is not semisimple.
* The factors of $E$ split into parts $I_i$. The product $E(I_i)$ of the factors in $I_i$ acts only on coordinate $i$ and is transitive there.

Here $m\ge |T|$. For doubled or complemented $H$, the regularity of $E$ makes each $E(I_i)$ regular on its coordinate. For diagonal $H$, Lemma 5.5(8) says each $I_i$ is a union of parts of the diagonal partition. Its point stabilizer is the product of those diagonals, so the coordinate degree is a positive power of $|T|$.

No product structure of the overgroup needs to be supplied. Try every nonempty subset $I$ of the factors of $E$, at most $2^r\le n^2$ choices. Form the two partitions into orbits of $E(I)$ and of $E(I^c)$, with complement in the factors of $E$. When their cells meet pairwise across the two partitions in exactly one vertex, they identify the vertex set with a product of two sets. Test every transposition of the **values of the first coordinate**, applied identically across all other values, for graph preservation and nonmembership in $H$. Here the first coordinate is labeled by the cells of $E(I^c)$.

For $I=I_i$ these partitions recover exactly coordinate $i$ and the tuple of remaining coordinates. All tested transpositions then preserve the graph. Indeed for every ordered vertex pair the action of such a transposition on that pair can be matched by an element of the independent alternating group by double transitivity. If all the transpositions were in $H$, so would be the independent symmetric group $R_i$ on that coordinate. Then $D\cap R_i$ would be normal in $R_i$ and contain $E(I_i)\ne1$. It would contain $\operatorname{Alt}(m)$ since $m\ge5$. This is impossible since a simple subgroup of $T^r$ embeds in $T$ by some coordinate projection, whereas $m!/2>|T|$. Thus at least one trial finds the required element.

Every returned element is individually checked. The overgroup alternatives and Section 2 exhaust all possibilities, proving the proposition. $\square$
