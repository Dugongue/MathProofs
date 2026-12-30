# Certifying a characteristic elementary abelian subgroup

The nonabelian clause of the [Hall test](Hall.md) asks for a particular characteristic subgroup. This section gives a verifiable sufficient condition for identifying it and an infinite family on which the test works.

## The subgroup test

Let $P$ be a nontrivial Sylow subgroup of the proposed nilpotent group at an odd prime $p$. Fix a constant $c\ge1$. Guess the [canonical table](Recognition.md) of a normal elementary abelian subgroup $A\le P$, checking these properties directly. Require the following.

1. $P/A$ is elementary abelian of order at most $n^c$.
2. In its conjugation action on $A$ there is a coordinate system obtained by the deterministic rule below in which every $x\in P/A$ satisfies

$$
                      \operatorname{rank}(x-I)\ge 2\,\mathrm{wt}(x).
$$

The weight is the number of nonzero coordinates. Enumerate quotient elements using coset membership and generator traversal. Greedily choose an independent list among those of rank two after subtracting the identity, in a fixed order. Require a basis and check the inequality on the whole quotient. The action is well-defined since $A$ is abelian. Coordinates of elements in $A$ and the quotient use elementary abelian group operations as in [the graded calculation](Graded.md). This is polynomial for fixed $c$.

**Lemma.** A passing $A$ is the unique abelian subgroup of maximum order in $P$, and $Z(J(P))=A$.

Indeed, let an abelian subgroup $B$ have image of dimension $s>0$ in $P/A$. There is an image vector of weight at least $s$ by prescribing ones in $s$ pivot coordinates. A lift from $B$ centralizes $B\cap A$, so

$$
             |B|\le p^s |A|p^{-2s}<|A|.
$$

The remaining abelian subgroups are contained in $A$. Since $A$ itself is elementary abelian, the conclusion follows with either the elementary abelian or the abelian convention for $J$. This proves uniqueness of the auxiliary word even when $P$ came from an incorrect main table.

## An example with unbounded index

Fix an odd prime $p$. Let $V=(\mathbb F_p^3)^r$ and let $T=C_p^r$ act independently on the $r$ triples, one factor on each. The action of $t\in\mathbb F_p$ on a triple is

$$
 (a,b,c)\longmapsto
 \left(a+tb+\binom{t}{2}c,\ b+tc,\ c\right).
$$

This is an action by the binomial addition identity. Let $P=V\rtimes T$ act on $V$ by translations and these linear transformations. The normal translation subgroup $A=V$ passes the test since each nonidentity coordinate contributes exactly two to the rank. The rank-two elements are the nonzero vectors supported on one factor, so any greedy basis as specified gives the same weight up to permutation and scaling. The index $p^r$ is unbounded.

Make a colored graph with a main copy of $V$ and two more copies $L_D,R_D$ for every $T$-orbit $D$ on $V$. Name the copies by separate colors. Join each main vertex by identity matchings to its corresponding vertices on every other copy. Join $L_D(x)$ to $R_D(y)$ just when $y-x\in D$. This is a simple graph of size at most $(1+2|V|)|V|$. Every element of $P$ acts diagonally by automorphisms. The matchings imply that every graph automorphism is determined by a map of $V$ preserving the $T$-orbit of every ordered difference.

Such a map acts separately on the triples because equality in any given triple is preserved. On one triple, differences with zero third component preserve the second component of the difference, and differences with zero second and third components are fixed. The third component of every difference is preserved. The map therefore has the form

$$
                 (a,b,c)\longmapsto
                 (a+\alpha_c(b),\ b+\beta(c),\ c+\gamma).
$$

For $c\ne c'$ the middle coordinate forces the parameter for the difference to be $t=(\beta(c)-\beta(c'))/(c-c')$. Hence

$$
 \alpha_c(b)-\alpha_{c'}(b')=
        t(b-b')+\binom{t}{2}(c-c').
$$

Varying $b,b'$ shows both functions have the same slope $t$. Thus this slope is independent of the pair, $\beta(c)=tc+\mathrm{const}$ and $\alpha_c(b)=tb+\binom{t}{2}c+\mathrm{const}$. The full group is exactly $P$.

Each color is a single $P$-orbit, so the list in the Hall test contains only one as a value. For the normalizer calculation every color is also one regular $A$-orbit. Walk counts with prescribed colors between main vertices through $L_D,R_D$ read the orbit of their difference. On other copies use the two additional matching steps through the main layer. Therefore each difference color class has size at most $|T|=p^r$. In fact the standard basis differences each have at most $p$ images of the same color, since only one triple is involved. The greedy basis from the [normalizer calculation](Hall.md#a-polynomial-verification-rule) consequently costs at most $p^{3r}=|V|$, because the differences in classes of size at most $p$ already span. The normalizer test succeeds and uses only polynomial work. The first Frattini split for the action of $P$ on the main layer has $p^r$ children. The commutator subgroup acts by the first two coordinates in each triple, and all $p$th powers act trivially on the third coordinates. The unrestricted affine group on those children has order $p^{\Theta(r^2)}$, exceeding any fixed power of the graph size. This example distinguishes the costs of the two sufficient tests.
