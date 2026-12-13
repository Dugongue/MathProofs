# A subgroup membership dichotomy for Artin groups

Let $\Gamma$ be a finite simple graph with integer labels $m_{uv}\ge 2$ on its edges. The Artin group $G=A(\Gamma)$ has one generator per vertex, with the two alternating words of length $m_{uv}$ on $u,v$ equated for each edge. A missing edge imposes no relation. Call an edge heavy if its label exceeds two. A graph is chordal if it has no induced cycle of length at least four.

## 1. The classification

**Theorem.** For a fixed $G$ the following are equivalent.

1. Given words $h_1,\ldots,h_r,g$ one can decide whether $g\in\langle h_1,\ldots,h_r\rangle$.
2. Every finitely generated subgroup is finitely presented.
3. One can compute such a presentation from the subgroup generators.
4. The graph $\Gamma$ is chordal, each maximal clique contains at most one heavy edge, and each heavy edge belongs to only one maximal clique.

When these conditions fail there is a fixed finitely generated subgroup with c.e.-complete membership under many-one reductions. This statement needs no assumption on the word problem in arbitrary Artin groups. For a finitely presented ambient group one can enumerate words in a fixed subgroup's generators and proofs of equality from the relators, so membership is always c.e.

The graph condition is a form of the classical coherence criterion of Gordon and Wise. Below we prove the implications needed for the theorem, obtaining the negative direction from explicit right-angled subgroups and the positive direction from a graph of groups. We use the standard parabolic embedding theorem of van der Lek, so induced labelled subgraphs give subgroups.

## 2. Obstructions

Write $R_m$ for the right-angled Artin group on a cycle of length $m$, with consecutive generators commuting. We show that if condition 4 fails, $G$ contains some $R_m$ for $m\ge4$.

First suppose the graph contains an induced cycle of length $k\ge4$. Restrict to its parabolic. No triple is spherical since each triple contains a pair with infinite Coxeter exponent. Thus this parabolic is locally reducible. By [Jankiewicz and Schreve, Theorem 1.1 and equation (1.1)](https://arxiv.org/abs/2010.06046) it contains a right-angled Artin group with generators indexed by nonempty irreducible spherical subsets. Two distinct indices commute when nested or when all cross labels equal two. Here the indices are the vertices and the heavy edges. In the resulting commutation graph every edge of label two remains, and each heavy edge is subdivided once. A heavy edge cannot commute across to a third vertex since this would require a triangle. Hence we get $R_m$ for $m=k+$ the number of heavy edges on the cycle.

Next suppose some clique contains two heavy edges sharing an endpoint. Restrict to the resulting triangle. Its three labels are finite with at most one equal to two. In the nonspherical case apply the same locally reducible theorem, since every spherical subset has size at most two. In the spherical case apply [Jankiewicz and Schreve, Theorem 1.2](https://arxiv.org/abs/2010.06046), which covers every rank-three spherical type. Keep just the indices of size one or two. The graph on them again subdivides each heavy edge once, since no heavy edge commutes with the remaining vertex across both endpoints. This gives $R_5$ or $R_6$ as in their proof of Theorem 7.2. In particular the type $H_3$ triangle with labels $5,3,2$ gives $R_5$.

If a clique has two disjoint heavy edges but no two incident heavy edges, their four endpoints have all cross labels two. The two dihedral groups therefore give a direct product, each containing a nonabelian free subgroup. For example, by the Crisp–Paris theorem on squares of standard generators, the two squares on a heavy edge freely generate. Thus we have $F_2\times F_2=R_4$.

Finally, suppose a heavy edge $uv$ belongs to distinct maximal cliques $C,C'$. We may assume the preceding cases are absent. Choose $x\in C\setminus C'$ and $y\in C'\setminus C$ nonadjacent, possible since the union cannot be a clique. Both commute with $u,v$. Hence $\langle x,y\rangle$ is a free factor of a direct product with the dihedral group on $u,v$ in this four-vertex parabolic. This again contains $R_4$.

Every $R_m$ with $m\ge4$ is incoherent by Droms' characterization of coherent right-angled Artin groups. A finitely generated subgroup without a finite presentation inside $R_m$ is the same obstruction in $G$. This proves $2\Rightarrow4$.

For $m\ge5$, [Kazachkov, *The membership problem for right-angled Artin groups and mapping class groups*](https://arxiv.org/abs/2611.37215), in the sections on the pentagon and longer cycles, constructs a fixed finitely generated free subgroup with undecidable membership. More specifically, his arithmetic progression construction takes **any** c.e. set $E$. A fixed deterministic two-counter machine accepts $j\in E$ precisely when the encoded starting configuration $n(j)$ reaches the terminal index $t$. The progression domains are disjoint, so the component of the sink $t$ is its forward basin. His double coset realization and centralizer extension give

$$
b^{-k} e b^k\in H\quad\Longleftrightarrow\quad t-k\text{ is connected to }t.
$$

Choosing $k=t-n(j)$ gives the reduction, with $H$ independent of $j$. Choosing $E$ c.e.-complete yields the asserted strength. For $m=4$ one can use Mikhailova's construction with a finitely presented group with complete word problem, or the more precise construction in Section 5 below. All these membership instances transfer by the embeddings since the images of finitely many generators are fixed words. This proves $1\Rightarrow4$ and the hardness assertion.

## 3. Positive direction

We use the following general consequence of [Kapovich, Weidmann and Myasnikov, *Foldings, graphs of groups and the membership problem*, Definition 5.6 and Theorems 5.8, 5.13](https://www.math.uni-kiel.de/algebra/de/weidmann/research/material-research/fold-pdf).

**Lemma.** Suppose a finite connected graph of groups has finitely generated vertex groups with decidable rational subset membership and finite-rank free abelian edge groups with specified bases and injections. Its fundamental group has decidable subgroup membership. If the vertex groups are effectively coherent, and one can compute presentations identifying the generators in the vertex groups, then the fundamental group is effectively coherent as well.

**Proof.** Check the benign graph conditions. Free abelian edge groups are Noetherian and have decidable subgroup membership. For an incident edge image $D$ and a finitely generated subgroup $K$ of the vertex group, one can test $K\cap gD\ne\varnothing$ by asking whether the rational subset $K^{-1}gD$ contains $1$. A witness can then be found by enumeration since the word problem is decidable.

To compute $K\cap D$, start with $J=0$ in the coordinates of $D$. Given a finitely generated $J\le K\cap D$, the complement $D\setminus J$ is effectively rational. Indeed put $J$ in Smith normal form and take the union over coordinates violating the required divisibility or the required zero coordinate. Each coordinate restriction is a finite union of residue classes or positive and negative rays, represented by regular languages in the new basis and its inverses. Substitute the edge injection to get a rational subset of the vertex group. Test $1\in K^{-1}(D\setminus J)$. On success enumerate a witness and adjoin it to $J$. There can only be finitely many strict increases by the ascending chain condition. On failure $J=K\cap D$.

This verifies all the folding hypotheses. Theorem 5.13 gives subgroup membership. Theorem 5.8 supplies a finite induced graph of groups for a finitely generated subgroup, with vertex and edge subgroups given by finite generators. Use the effective vertex presentations, abelian edge presentations and the induced injections to form the usual finite presentation of its fundamental group. Expressions for the edge images in the vertex subgroup generators can also be found by enumeration. This gives the final assertion. $\square$

Assume condition 4. The maximal cliques of a connected chordal graph have a clique tree, meaning that the cliques containing each fixed vertex form a connected subtree. For a disconnected graph join the component trees with edges of empty intersection. Place the standard parabolic of each clique at its tree vertex and the parabolic of the intersection at each tree edge. The fundamental group is $G$ by the presentation of an amalgam along a tree. The connected subtree property identifies exactly the copies of each generator, and every defining relation occurs in a clique. Empty intersections give trivial groups. The empty graph itself gives the trivial group.

Every intersection has only labels two, by uniqueness of the maximal clique of each heavy edge. Every vertex group is free abelian or a dihedral Artin group times a finite-rank free abelian group. These have decidable rational subset membership by [Gray and Nyberg-Brodda, Theorem 4.4](https://arxiv.org/abs/2409.11335), or by their Lemmas 4.2 and 4.3. The lemma therefore proves $4\Rightarrow1$.

## 4. Effective presentations

For completeness, the vertex groups above have an effective finite-index subgroup $F\times\mathbb Z^d$ with $F$ free of finite rank. For an odd dihedral label $m$ use the standard presentation $\langle x,y\mid x^2=y^m\rangle$ and quotient by the infinite cyclic central subgroup generated by $x^2$. For an even label $m=2k$ use $\langle x,y\mid [x,y^k]=1\rangle$ and quotient by $\langle y^k\rangle$. The presentations are given in [Gray and Nyberg-Brodda, equations (7) and (8)](https://arxiv.org/abs/2409.11335). The quotients are $C_2*C_m$ and $\mathbb Z*C_k$. In the first case use the kernel of the map to $C_2\times C_m$, in the second the kernel of projection to $C_k$. Both are free of finite rank by the subgroup theorem for free products, with effective bases by Schreier rewriting. The central extension splits over this free subgroup by lifting a free basis. The resulting finite-index direct product is normal. Extra free abelian factors are carried along.

For a finitely generated subgroup of $F\times\mathbb Z^d$, compute its free projection and a basis by Stallings folding. Lift the basis to words in the input generators by enumeration. Each original generator differs from a word in the lifts by an explicit central vector. These finitely many differences generate the full central kernel, since the lifts generate a free group isomorphic to the projection and the differences commute with everything. Integer lattice reduction gives a basis of the kernel and a direct product presentation.

To handle the original vertex group, intersect the input subgroup with the normal finite-index direct product by the finite quotient and Schreier rewriting. Use the preceding presentation of the intersection. Adjoin representatives of its finitely many cosets in the input subgroup, their multiplication table modulo the intersection and their conjugation action on its generators. The correction words are found by enumeration using the ambient word problem. These relations give a presentation since they reduce every word to one coset representative and a word in the intersection. The generators have known ambient images and can be rewritten in the original generators and conversely. This proves effective coherence at the vertices, so the lemma gives $4\Rightarrow3$. The implication $3\Rightarrow2$ is immediate.

## 5. Two unchanged exponents in a direct product

**Proposition.** For any c.e. relation $W\subseteq\mathbb N^2$ there are a fixed finitely generated subgroup $H\le F_2\times F_2$ and fixed elements $x,y,z$ such that

$$
x^{i+1}y^{j+1} z y^{-(j+1)}x^{-(i+1)}\in H
\quad\Longleftrightarrow\quad (i,j)\in W .
$$

The shifts by one can equivalently be absorbed into the fixed surrounding letters.

**Proof.** Put $K=\mathbb Z^2*\mathbb Z^2$ with the two copies denoted $A(p),B(p)$ for $p\in\mathbb Z^2$. The words $w_p=B(-p)A(p)$ for distinct nonzero $p$ form a free family. In a reduced word in these letters and inverses, adjacent opposite signs merge their meeting syllables into a nonzero difference since the indices differ. Equal signs have syllables of different factors at their common boundary. Every original letter has two syllables, so these boundary mergers are disjoint and no further reduction is possible.

Let $J$ be generated by those $w_{(i+1,j+1)}$ with $(i,j)\in W$. In

$$
Q_0=\langle K,z_0\mid [z_0,w_{(i+1,j+1)}]=1\text{ for }(i,j)\in W\rangle
$$

Britton's lemma for the extension centralizing $J$ gives $[z_0,w_p]=1$ exactly when $w_p\in J$. For $p=(i+1,j+1)$ this is equivalent to $(i,j)\in W$. Equivalently $A(p)z_0 A(p)^{-1}=B(p)z_0 B(p)^{-1}$.

This finitely generated recursively presented group embeds by Higman's embedding theorem into a finitely presented group $Q$. Take a finite-rank free presentation $\pi:F\to Q$. The equalizer $H_0=\{(g,h):\pi(g)=\pi(h)\}$ is finitely generated by the diagonal generators together with the defining relators in one factor. Indeed diagonal conjugation generates the full normal closure there. Lift the two pairs of corresponding coordinate vectors of $A,B$ to $x,y\in F\times F$ and lift $(z_0,z_0)$ to $z$. The desired membership equivalence follows from the preceding conjugation equality in $Q$. Embed $F$ into $F_2$ by distinct conjugates of a free generator by powers of the other and take the product embedding. $\square$

In particular take $W$ to be the solvability relation of any fixed integral bilinear system with two affine parameters. It is c.e. by enumeration of integral tuples. For a complete example use [D. Ganz, *Manin's bilinear conjecture and the decidability of map extension*, v2, Theorem D(1)](https://hexagonmath.org/abs/2612.00484v2) and ignore one parameter, or take $W$ to be a universal enumeration of the c.e. sets. Each parameter appears twice with opposite signs. With a single occurrence between fixed words, the admitted exponents would instead be empty or the intersection of a coset of a subgroup of $\mathbb Z$ with the allowed input range, by cancellation.

## 6. Twisted right-angled groups

On a mixed graph let $T$ have commuting relations on undirected edges and $v^{-1}uv=u^{-1}$ on directed edges $u\to v$. Write $R$ for the ordinary right-angled Artin group of the underlying simple graph. Subgroup membership in $T$ is decidable exactly when this graph is chordal. The decidable direction is also proved in [*On subgroup separability and membership problems in twisted right-angled Artin groups*](https://doi.org/10.1080/00927872.2025.2592856).

Here is a direct transfer. Let $\sigma_v$ be the automorphism of $R$ inverting exactly the generators $u$ with $u\to v$. These sign changes commute. Map $v$ to $(v,\sigma_v)$ in $R\rtimes\langle\sigma_w:w\in V\Gamma\rangle$. The defining relations hold. The first coordinate of a word is obtained by reading the same generators with signs changed by the accumulated automorphism of the preceding prefix. This rule is its own inverse on signed words since the prefix automorphism ignores signs.

If the first coordinate is trivial in $R$, one can reduce its word to the empty word by commuting adjacent letters on edges and cancelling inverse pairs. The inverse reading rule carries each cancellation to a cancellation, since $\sigma_v$ fixes $v$. It carries each swap to the corresponding commuting or twisted swap in $T$. Indeed on $u\to v$, moving $u^\epsilon$ across $v^\delta$ changes the sign of $\epsilon$ and preserves $\delta$ for either choice of signs. Suffixes are unaffected because the automorphisms commute. This proves injectivity. The map identifies the kernel of all exponent parities in $T$ with the corresponding kernel in $R$, since the reading rule preserves parities and any all-even word has trivial automorphism. These are finite-index subgroups.

Subgroup membership transfers in both directions across finite index by Schreier rewriting and finite coset enumeration. Thus the criterion follows from the ordinary right-angled case. In the nonchordal case even a fixed subgroup has c.e.-complete membership, since the map $v\mapsto v^2$ from $R$ to $T$ embeds by the ordinary right-angled normal form applied to the first coordinate.
