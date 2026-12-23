# Star edge colorings and products of vertex labels

A star edge coloring is proper and has no bichromatic path of four edges or bichromatic four-cycle. The [complete-graph question](https://www.openproblemgarden.org/op/star_chromatic_index_of_complete_graphs) asks whether $O(n)$ colors suffice for $K_n$. [Dvořák, Mohar and Šámal](https://arxiv.org/abs/1011.3376) obtained a near-linear upper bound using progression-free sets and coloring by sums.

We prove a superlinear lower bound for all refinements of product colorings, even on dense bipartite graphs. The group can vary with the order, have arbitrary size and be noncommutative. The result also allows errors in the product rule. It leaves the unrestricted complete-graph question open.

## Statement

**Theorem.** Fix $C,\delta>0$. Let a simple bipartite graph have at most $n$ vertices on each side and a proper edge coloring $c$ with at most $Cn$ colors. Give the two sides injective labels $a_x,b_y$ respectively in a group $G$, with injectivity required separately on each side. Give each color $i$ an arbitrary prediction $p_i\in G$. If

$$
a_x b_y=p_{c(xy)}
$$

on at least $\delta n^2$ edges, then for all sufficiently large $n$ the graph contains a bichromatic four-edge path or four-cycle. The threshold depends only on $C,\delta$.

In particular, on bipartite graphs of fixed positive density, if each color determines the product of the endpoint labels, the number of colors required for a star coloring is $\omega(n)$. This includes arbitrary splitting of the classes of a group multiplication table. The statement extends to arbitrary oriented graphs on $n$ vertices with a product $a_xb_y$ assigned to the arc $x\to y$. Randomly split the vertices into left and right sides and keep only arcs from left to right. Some split preserves at least a quarter of the correct predictions, so the bipartite theorem applies. This covers $K_n$ with any chosen order for multiplying the labels at each edge.

There is also an entropy formulation. On any sequence of dense bipartite graphs with star colorings using $O(n)$ colors, let $Z$ denote the product of the endpoint labels of a uniform random edge and $I$ its color. Then $H(Z\mid I)\to\infty$ uniformly over the labelings. Indeed the best prediction success probability is $\mathbb E\max_z\Pr(Z=z\mid I)$, which tends to zero by the theorem. The conditional entropy is at least the negative logarithm of this probability by the entropy bound using the largest atom and Jensen’s inequality.

## A pattern in an abelian group

We first need a density statement for squares of finite abelian subgroups and of intervals of powers. In this section use additive notation.

**Lemma 1.** Let $T$ be a finite subgroup or a progression $\{0,g,\ldots,(m-1)g\}$ of $m$ distinct elements in an abelian group. If $E\subseteq T^2$ has density at least $\eta>0$ and $|T|$ is sufficiently large in terms of $\eta$, then for some $s\ne0$ all four points

$$
(x,y),\quad (x+s,y),\quad (x+s,y-s),\quad (x+2s,y-s)
\tag{1}
$$

belong to $E$.

**Proof.** Write $m=|T|$ in either case. Use four disjoint vertex classes indexed by

$$
T+T,\quad -T-T-T,\quad T-T,\quad T,
$$

respectively, each of size at most $3m$. For a transversal $(u_1,u_2,u_3,u_4)$ define

$$
s=\sum_{i=1}^4u_i,\qquad
x=-u_2-u_3-2u_4,\qquad y=u_3+u_4.
$$

The $i$th point in (1) is independent of $u_i$. Include the triple omitting class $i$ as an edge of a three-uniform hypergraph precisely when that point lies in $E$. Tetrahedra in this hypergraph are exactly the transversals for which (1) holds, allowing $s=0$ for now.

For each $(x,y)\in E$ and $h\in T$, the tuple

$$
(x+h,-x-y-h,y-h,h)
$$

gives a tetrahedron with $s=0$. These tuples are distinct and the tetrahedra are edge-disjoint, since any three entries determine the fourth when their total is zero. Thus at least $\eta m^3$ edges must be deleted to destroy all tetrahedra. By the [hypergraph removal lemma](https://arxiv.org/abs/math/0602037), there are $\Omega_\eta(m^4)$ tetrahedra. Only $O(m^3)$ have $s=0$. This proves the claim, with no assumption on the order of $s$. $\square$

## Finding a product region with many edges

Return to multiplicative notation. Call a finite symmetric set $Q$ containing the identity a $K$-approximate group if $Q^2$ is covered by at most $K$ left translates of $Q$. Then $|Q^j|\le K^{j-1}|Q|$ for positive integers $j$.

**Lemma 2.** Fix $L,\rho>0$. Suppose $A,B,S\subseteq G$ have size at most $Ln$ each, and $E\subseteq A\times B$ has size at least $\rho n^2$ with $ab\in S$ for every $(a,b)\in E$. As $n\to\infty$ there are sets $T$ of size tending to infinity, each either a finite abelian subgroup or an interval of distinct powers of one element, and $u,v\in G$ such that

$$
|\{(h,k)\in T^2:(uh,kv)\in E\}|\ge c|T|^2
$$

for some $c>0$ depending only on $L,\rho$.

**Proof.** Constants in this proof may depend on $L,\rho$. Keep the elements $a\in A$ incident to at least $\rho n/(2L)$ pairs of $E$, calling the resulting set $A_0$. At least $\rho n^2/2$ pairs remain, so $|A_0|,|B|=\Theta(n)$.

Apply [Tao’s noncommutative product theorem, Theorem 5.4, (ii) to (iv)](https://arxiv.org/abs/math/0601431) with counting measure on the discrete group. Its hypotheses hold for $A_0,B$ because a positive fraction of their pairs has products in a set of size $O(n)$. We obtain a $K$-approximate group $Q$ of order $\Theta(n)$ with $K=O(1)$ and an element $a_0$ such that

$$
A_1=A_0\cap a_0Q,\qquad |A_1|=\Omega(n).
$$

Only this one-sided concentration is used. To retain actual edges, observe that each element of $A_1$ still has $\Omega(n)$ neighbors in $B$. Thus for some constant $\gamma>0$ the elements $b\in B$ having at least $\gamma n$ neighbors in $A_1$ account for $\Omega(n^2)$ pairs of $E$ with first entry in $A_1$. For every such $b$,

$$
|S\cap a_0 Q b|\ge\gamma n .
$$

Choose a maximal collection of pairwise disjoint sets $a_0Qb_i$ among these translates. There are at most $L/\gamma$ of them by their disjoint intersections with $S$. Every such $b$ lies in $Q^2b_i$ for some $i$ by maximality. For one choice $b_0$ of $b_i$ we therefore have

$$
|E\cap(a_0Q\times Q^2b_0)|=\Omega(n^2).
\tag{2}
$$

We next explain why $Q^4$ contains a set $T$ of the stated type with $|T|\to\infty$. By [Breuillard, Green and Tao, Theorem 2.10 and Definitions 2.6–2.9](https://arxiv.org/abs/1110.5008), $Q^4$ contains a coset nilprogression of size $\Omega(n)$, bounded rank and bounded normal-form parameter. It is a union of cosets of a finite subgroup $F$, containing $F$ itself. In the quotient of the subgroup generated by the coset nilprogression by $F$ its volume is bounded above by a constant times the product of one plus twice each side length. Local properness ensures that the powers of each generating direction up to a constant fraction of its side length are distinct in the quotient. Their lifts, using powers of a fixed representative, belong to the coset nilprogression. Thus if $|F|$ stays bounded, some side length tends to infinity and supplies the required interval.

For completeness, finite groups of unbounded order have abelian subgroups of unbounded order in the uniform sense needed here. If all abelian subgroups of a finite group have order at most $b$, all prime divisors of its order are at most $b$ by Cauchy’s theorem. In any Sylow subgroup $P$ take a maximal abelian normal subgroup $D$. Its centralizer in $P$ is $D$, since otherwise the nontrivial normal subgroup $C_P(D)/D$ of $P/D$ meets the center nontrivially. Lifting an element of this intersection outside $D$ and adjoining it to $D$ gives a larger abelian normal subgroup. Hence $P/D$ embeds by conjugation in $\operatorname{Aut}(D)$ and $|P|\le b\,b!$. This bounds the group order in terms of $b$. Together with the volume bound, this shows that the largest available $|T|$ tends to infinity.

For each pair $(a,b)$ counted in (2) and each $h,k\in T$ there is a unique solution to $a=uh$, $b=kv$. These $u,v$ lie respectively in $a_0Q^5,Q^6b_0$, giving $O(n^2)$ possible pairs $(u,v)$. Averaging proves the lemma. $\square$

## The coloring argument

Identify vertices with their labels separately on each side and retain only edges on which the prediction is correct. For any fixed product $z$, there are at most $n$ such edges because $ab=z$ determines $b$ from $a$.

Choose an integer $R>2C/\delta$. Discard products predicted by more than $R$ colors. At most $Cn/R$ products are discarded, so at least $\delta n^2/2$ edges remain. For each remaining product keep the largest single color class among its retained edges. The resulting edge set $E$ has size at least $\delta n^2/(2R)$, uses at most $Cn$ products, and on $E$ two edges have the same color exactly when their products agree.

Apply Lemma 2 with $S$ the set of predicted products. On the resulting $T^2$, the pairs $(h,k)$ with $(uh,kv)\in E$ have density bounded below independently of $n$. The subgroup generated by $T$ is abelian. Use Lemma 1 in that subgroup, writing its operation additively. The product of the endpoint labels at $(h,k)$ is $u(h+k)v$, with the outside multiplication taken in $G$.

Along the four points in (1) the inside sums are alternately $x+y$ and $x+y+s$, which are distinct. The edges run successively between the left and right coordinates

$$
x\ \longrightarrow\ y\ \longrightarrow\ x+s\
\longrightarrow\ y-s\ \longrightarrow\ x+2s
$$

in the translated copies of $T$. The two right vertices differ and consecutive left vertices differ. If $2s=0$ this is a four-cycle, and otherwise it is a four-edge path. In both cases the two colors alternate, proving the theorem. $\square$
