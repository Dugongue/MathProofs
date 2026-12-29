# A dichotomy for every prescribed finite kernel

For a fixed finite group $K$ let $m_K(n)$ be the smallest order of a finite simple graph whose full automorphism group admits an epimorphism onto $A_n$ with kernel isomorphic to $K$. One may alternatively require the full group to be isomorphic to $A_n\times K$.

**Theorem.** Both versions have the same asymptotic classification. Write $B=\binom n{\lfloor n/2\rfloor}$, $D=2^n-2n-2$, and let $d(n)$ be $D,D,D+B,D+2B$ in residues $0,1,2,3$ modulo four respectively. For sufficiently large $n$ depending on $K$,

* If the center of $K$ has odd order, then $d(n)\le m_K(n)\le d(n)+O_K(1)$.
* If $K$ has a central involution, then $B\le m_K(n)\le |K|(n+4B)+O_K(1)$.

The estimates also hold for the direct product version. In particular a fixed centerless kernel costs the same as the trivial kernel up to a bounded additive term. For example $S_3$ and $C_6$ have the same order but yield different orders of growth. For $C_4$ the smaller scale is possible even though its involution has no direct complement.

We use [Alternating quotients with an odd-order kernel](OddKernels.md), including its numerical comparison caveat, and [Ganz, *Alternating quotients of graph automorphism groups*](https://hexagonmath.org/pdf/2612.09928v1). Passing to a subgroup alone would be insufficient since the lower bound constructs new automorphisms.

## 1. The centralizer reduction

The lower bound $d(n)$ holds even for a varying kernel $K$ with odd-order center whenever the conjugation action of $A_n$ in $\operatorname{Out}(K)$ is trivial. Let $G^*$ denote the full group and $\pi:G^*\to A_n$ the epimorphism. Triviality here means that each element acts on $K$ by an inner automorphism. Thus $C=C_{G^*}(K)$ surjects onto $A_n$, by correcting each lift with an element of $K$. For fixed $K$ the condition is automatic for large $n$, by simplicity and the order of $\operatorname{Out}(K)$.

Suppose the degree is less than $d(n)$. Take a subgroup $G$ of $C$ minimal subject to surjectivity and put $N=G\cap K$. Then

$$
 G^*=GK,\qquad [G,K]=1,\qquad N\le Z(K).
$$

In particular $N$ is odd. Use the orbits of $N$ as fibres. The lifting lemma, label descriptions, compatibility and independence assertions in Sections 1–3 of [the odd-kernel proof](OddKernels.md) apply to $G$ with kernel $N$. Only the refined action is needed. The action on the fibres is faithful as an action of $A_n$, the degree is at most $2^{n+1}$, and minimality is available for the character and splitting argument.

Two changes handle the steps using fullness of the automorphism group.

1. Every element of $K$ permutes the $N$-orbits and commutes on those orbits with $A_n$. A fibre and its image have the very same stabilizer in $A_n$. The uniqueness of the ordinary support or partition from that stabilizer shows that $K$ fixes **each label**. There is a nonempty support or a partition by faithfulness on fibres. The symmetric action on its label orbit is faithful. Thus no element of $G^*$ can act on labels as an odd letter permutation, since its factor in $K$ fixes them and its factor in $G$ acts evenly. The middle-layer argument of Section 4 applies with these labels. In particular some product of a transposition in each block acts nontrivially on the middle fibres.
2. In the descending induction of Section 5 the simultaneous reversal acts on all points over each large label by a **single** member of $G$, and elsewhere by the identity. This permutation commutes with $K$ because $K$ preserves each label and commutes with every member of $G$. The pair witnesses from that section are in $G$, so the reversal is in $G^*$. It fixes the labels and hence belongs to $K$. Consequently it belongs to $Z(K)$. Its induced permutation on the fibres has order two by the middle-layer conclusion. This contradicts odd order of the center.

All size estimates and layer costs are unchanged, yielding the claimed lower bound. For any kernel the general lower bound $B$ is the one in Ganz's theorem.

## 2. Adding a bounded group

For a colored core of minimum degree at least two, mark each selected vertex by a single pendant path whose positive length depends injectively on its color. Leave vertices of a default type unmarked. Repeated leaf deletion recovers the core, so the automorphism group is exactly its color-preserving group. There are no extra automorphisms on the paths once their attachment vertices are fixed.

For any finite group $Q$ take vertices $l_q,r_q$ of two different colors, indexed by $q\in Q$. For each pair $(q,h)\in Q^2$ put a vertex of color indexed by $h$ adjacent to $l_q,r_{qh}$. All these colors are distinct from the first two. An automorphism induces permutations $\alpha,\beta$ with $\beta(qh)=\alpha(q)h$. Taking $h=1$ and then $q=1$ gives precisely simultaneous left translations. The intermediate vertices are determined by their two neighbors. For $|Q|\ge2$ this is a connected core of minimum degree at least two. Path marking gives a fixed graph with automorphism group $Q$.

The graphs in Section 6 of [the odd-kernel proof](OddKernels.md) are connected, since the ordered pairs are connected by row and reversal edges and every higher vertex has a downward path. Their order tends to infinity. Adding the disjoint fixed graph for $K$ gives the direct product upper bound $d(n)+O_K(1)$, omitting the extra component for the trivial group.

## 3. Absorbing a central involution

Let $c$ be a central involution of $K$, $Q=K/\langle c\rangle$, and choose a section $s:Q\to K$ of sets with $s(1)=1$. Take a graph $X$ with full group $A_n\times\langle t\rangle$, where $t$ has order two, and with at most $n+4B$ vertices. The two-layer construction of [Ganz, Proposition 2.2](https://hexagonmath.org/pdf/2612.09928v1) has these properties. In particular $t$ commutes with every automorphism of $X$.

Use the core of Section 2 for $Q$ and attach one copy of $X$ to each $l_q,r_q$, joining that core vertex to every point of its copy. Call these copies left and right sheets. Within each side use the classes

$$
 [k,x],\qquad [kc,x]=[k,tx],\qquad k\in K,\quad x\in V(X).
$$

The sheet indexed by $q$ has coordinates $[s(q),x]$. For every $q,h$ join left sheet $q$ to right sheet $qh$ by the perfect matching

$$
 [k,x]\longleftrightarrow [ks(h),x]\qquad(k\langle c\rangle=q).
$$

Centrality makes the rule well defined. Each ordered pair of sheets has just one such matching. Mark the original core vertices by their colors, including the intermediate vertices, leaving the sheet points unmarked. The enlarged core has minimum degree at least two even if $Q$ is trivial. Each sheet is recognized by its adjacent marked vertex.

Left multiplication on $k$ gives an action of $K$, inducing the left translations on the marked core. It preserves the internal graphs since changes of representative use only $t$. There is a commuting diagonal action of $A_n$ on $x$. These actions give a faithful direct product, since the only elements of $K$ fixing all core vertices are $1,c$, and $c$ acts as $t$ on all sheets.

Conversely, compose any automorphism with a left translation to fix the core pointwise. Its restrictions to the sheets lie in $\operatorname{Aut}(X)$. In the section coordinates every matching is the identity or $t$. The restrictions on the two sheets of a matching are conjugate by that matching, hence identical by centrality. The incidence graph of the sheets is complete bipartite, so one common automorphism acts everywhere. The diagonal involution is already $c$. This proves that the full group is exactly $A_n\times K$. There are $2|Q|=|K|$ sheets and only bounded extra cost. This proves the theorem.

