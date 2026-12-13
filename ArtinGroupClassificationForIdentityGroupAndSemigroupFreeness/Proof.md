# Four decision problems and the four-vertex path

Let $A(\Gamma)$ be an Artin group on a finite labelled graph, in the convention that an absent edge imposes no relation. All decision problems below concern a **fixed** ambient group. For a nonempty finite tuple $X$ let $X^+$ denote its semigroup of nonempty products, and $X^*$ its monoid including the empty product.

**Theorem.** Each of the following four problems is decidable for $A(\Gamma)$ if and only if rational subset membership is decidable for $A(\Gamma)$.

1. Is $1\in X^+$?
2. Is $X^+$ a subgroup?
3. Is the evaluation map from nonempty words on the tuple injective?
4. Is $X^+$ abstractly a free semigroup?

The graph criterion is precisely the absence of the induced labelled graphs in [Gray and Nyberg-Brodda, *Membership problems in braid groups and Artin groups*, Theorem 4.4](https://arxiv.org/abs/2409.11335). For a right-angled Artin group with edges denoting commutations, these obstructions reduce to the four-cycle and the four-vertex path.

## 1. Reduction to two groups

Rational subset membership tests the first property immediately. For the second, test for every generator whether its inverse belongs to $X^+$. For the third, two distinct words with the same value have a longest common prefix. Cancelling this prefix leaves either a nonempty identity or a pair with different first letters. In the latter case, for two distinct indices $i,j$ we have $1\in x_i X^*(x_jX^*)^{-1}$. These are rational subset tests, and each positive test witnesses noninjectivity.

For the fourth, find the indecomposable elements of $X^+$ by retaining the distinct input elements outside the rational subset $X^+X^+$. Every indecomposable occurs in the input. In an abstract free semigroup they form a basis. Thus it suffices to test if the retained set is nonempty, generates every original element by nonempty products and passes test 3. Equality of input elements is itself decidable by rational subset membership.

If rational subset membership fails to be decidable, [Gray and Nyberg-Brodda, Theorems 4.4 and 4.5](https://arxiv.org/abs/2409.11335) give a subgroup isomorphic to either $F_2\times F_2$ or the path group

$$
P=\langle a,b,c,d\mid [a,b]=[b,c]=[c,d]=1\rangle.
$$

All four problems transfer by a fixed embedding, since finitely many images can be hard-coded and the semigroup is preserved up to isomorphism. We handle $P$ first.

## 2. Two positive languages in the path group

Let $E\subseteq\mathbb N$ be any computably enumerable set. We construct fixed finite tuples $A,T$ in $P$, each freely generating a group, a fixed $t$, and computable $n_j$ with

$$
j\in E\quad\Longrightarrow\quad A^*b^t\cap b^{n_j} T^*\ne\varnothing,
$$

$$
j\notin E\quad\Longrightarrow\quad U b^t\cap b^{n_j}L=\varnothing,
\qquad U=\langle A\rangle,\quad L=\langle a,d\rangle,\quad T\subseteq L.
$$

Use a deterministic machine with a finite number of nonnegative counters, accepting $E$ from $(j,0,\ldots,0)$, clearing all counters before reaching a terminal state. Increment and zero-test with conditional decrement suffice by the standard register machine simulation of two stacks by integers in fixed base. Use states $0,\ldots,M-1$, start $s_0$, terminal $s_*$. Encode the configuration by $s+M\prod_l p_l^{r_l}$ for register values $r_l$ and distinct primes $p_l$ starting with $2$. Thus $n_j=s_0+M2^j$ and $t=s_*+M$.

As in [Kazachkov, *The membership problem for right-angled Artin groups and mapping class groups*](https://arxiv.org/abs/2611.37215), the instructions give progression rules

$$
\alpha_i+P_i k\longrightarrow\beta_i+Q_i k,\quad k\in\mathbb Z,\qquad 1\le i\le r.
$$

An increment sends $s+Mk$ to $s'+Mpk$ for the register prime $p$. A nonzero branch sends $s+Mpk$ to $s'+Mk$. A zero branch sends $s+M(h+pk)$ to $s''+M(h+pk)$ for $1\le h<p$. An unconditional jump preserves the counter factor. The domains are disjoint, $t$ is a sink and each actual step has $k\ge0$. Connectivity to $t$ after forgetting orientations is equivalent to reaching $t$ by forward steps, since the endpoints of every edge agree on whether they reach the sink.

Use Kazachkov's proposition *Arithmetic realization* in the section *Realization by double cosets*. With

$$
z_0=bc^{-1},\qquad
z_i=a^i b^{P_i} c^{-Q_i} a^{-i},\qquad
w_i=a^i b^{\alpha_i} c^{-\beta_i} d^{-i}\quad(1\le i\le r),
$$

the tuple $A=(z_0^{-1},z_1,\ldots,z_r,w_1,\ldots,w_r)$ is a free basis of $U$ and $Ub^nL=Ub^mL$ holds exactly for connected indices $n,m$. Inverting the first basis letter does not change that result. This proves the desired disjointness on rejection.

Take $T=(a^i d^{-i})_{1\le i\le r}$. These letters freely generate a group in the free group $L$. In a reduced word in them and their inverses, adjacent opposite signs merge the meeting powers of the same generator into a nonzero difference because the indices differ. Equal signs produce different generators at the boundary. Thus no syllable disappears. For every actual step $n=\alpha_i+P_i k\to m=\beta_i+Q_i k$ we have

$$
z_i^k w_i(z_0^{-1})^m
  =a^i b^n c^{-m} d^{-i} c^m b^{-m}
  =b^n(a^i d^{-i}) b^{-m}.
$$

The left side is a word in $A$ without inverses. Multiplying these identities along the accepting path gives $u b^t=b^{n_j}v$ with $u\in A^*$ and $v\in T^*$. This proves the required positive intersection.

For instance, one may use as $E$ the complete parameter set of any fixed system in [D. Ganz, *Manin's bilinear conjecture and the decidability of map extension*, v2, Theorem D(1)](https://hexagonmath.org/abs/2612.00484v2), enumerating integral tuples by height to test the equations. Thus both reductions below apply directly to such bilinear families. The halting set suffices independently for undecidability.

## 3. Encoding paths

We will work in $P*F$ for finite-rank free groups $F$. Each such free product embeds in $P$. Indeed, the four-vertex path is connected and is no nontrivial join, as its complement is connected. By [Kim and Koberda, *Embedability between right-angled Artin groups*, Lemma 25(5) and Theorem 2](https://arxiv.org/abs/1105.5056), its extension graph is connected of infinite diameter and the right-angled Artin group on each finite induced subgraph embeds in $P$. Adjoin to the original path as many vertices as needed, successively choosing each at distance greater than one from the entire finite set already chosen. The new vertices are isolated in this induced graph, giving the required free factors. All graphs used below have fixed size for the chosen machine.

For any finite directed graph with edge weights $g$ in a group $K$, introduce distinct free generators $q_v$ for its vertices. Replace an edge from $v$ to $w$ of weight $g$ by the group element

$$
q_v^{-1}g q_w\ \in K*F(\{q_v\}).
$$

A path evaluates to this same expression with the endpoints of the path and the product of its weights. If a nonempty closed path has weight $1$, its edges give a nonempty identity. Conversely, if there is no such path, cut any nonempty sequence of edges into maximal composable blocks. Each block contributes its two endpoint letters separated by its weight. These letters cannot cancel internally, even at weight $1$, since a block with that weight has unequal endpoints. Nor can a cancellation occur between blocks, by maximality. The reduced expression, reading out the individual free letters, has exactly two per block. This proves that no product is the identity. It also shows that the value determines the ordered list of block endpoints and weights. In particular, if each path is determined by its endpoints and weight, then the edge elements freely generate a semigroup.

## 4. Identity and group problems in the path group

Fix the input $n=n_j$. Start with a directed chain of distinct vertices, with loops at individual vertices. Each stage below is a fresh vertex with the indicated loops. Connect successive stages by edges of weight $1$, except for the specified powers of $b$.

* The first stage has one loop for each letter of $A$. Then for each $a'\in A$ in fixed order, add a stage with the single loop $a'$ followed by a stage with the single loop $(a')^{-1}$.
* Connect the last of these to the first stage of the next part by an edge of weight $b^t$.
* The next part has a stage with loops for the inverse letters of $T$. Then for each $v\in T$ add a stage with the single loop $v$ followed by one with the single loop $v^{-1}$.
* Finish by an edge of weight $b^{-n}$ to a new vertex with no loops.

Let $R$ be the set of weights of paths from the first vertex to the last. Every such weight belongs to $U b^t L b^{-n}$, so on rejection $1\notin R$. On acceptance take the words $u,v$ from Section 2, using $u$ and the inverse word for $v$ at the two multiple-loop stages. In each subsequent pair of single-loop stages take both loops once, giving weight $1$ for the pair. This gives a path of weight $1$.

There is one additional requirement for the group problem. We must use **every** loop at the two multiple-loop stages. To arrange this, insert at the end of each multiple-loop stage a word listing each of its letters once. At its subsequent single-loop stages spell the inverse of this inserted word, taking one extra turn at the appropriate sign of each pair. Choose the listing in reverse of the order of those pairs. The mandatory one turn at each of the two loops of a pair still cancels, and the extra turns spell exactly the inverse word. Thus the path of weight $1$ can be chosen to visit every edge.

Take two disjoint copies of this chain. Join the last vertex of the first to the first vertex of the second by an edge of weight $z$, and return from the last vertex of the second to the first vertex of the first by one of weight $z^{-1}$, where $z$ generates a new free factor. Use Section 3 with $K=P*\langle z\rangle$.

On rejection no nonempty closed path of weight $1$ exists. A closed path avoiding the connecting edges remains at a single stage, whose loop labels form a free positive alphabet or a single infinite-order element. Any other closed path can be cyclically rotated to have weight

$$
r_1 z r_2 z^{-1} \cdots r_{2k-1} z r_{2k} z^{-1},\qquad
k\ge1,\quad r_i\in R.
$$

Every $r_i$ is nontrivial, so this is reduced in the free product. Cyclic rotation preserves the property of evaluating to $1$. Thus the generated semigroup omits $1$ by Section 3.

On acceptance use the path covering all edges in each copy and both connecting edges. This closed path has weight $1$ and visits every edge. Its product of edge elements therefore gives a positive identity involving every generator. Rotating any chosen occurrence to the front expresses its inverse by the remaining nonempty product. Hence the semigroup is a group. This proves both undecidability assertions for $P$ with a fixed number of generators.

## 5. The two freeness problems in the path group

Use four vertices $s,p,q,f$. Give the edges $s\to p$, $p\to f$ weights $1,b^t$ respectively and place loops labelled by $A$ at $p$. Give the edges $s\to q$, $q\to f$ weights $b^n,1$ respectively and place loops labelled by $T$ at $q$. Apply Section 3 with $K=P$. There is no nonempty closed path of weight $1$ in either outcome.

Within one branch, endpoints and weight determine the path by cancellation of the prescribed outside weights and freeness of the loop alphabet. The only paths using different branches with the same endpoints run from $s$ to $f$. Equal weights for two such paths occur exactly on acceptance by Section 2. The path encoding therefore gives free generation exactly on rejection.

Each edge element is indecomposable in the generated semigroup. A sequence equal to a single edge must consist of one composable block by Section 3, with the same endpoints and weight as the edge. Within its branch this determines the edge, and there is no direct edge $s\to f$. These edge elements are also pairwise distinct. Thus they are exactly the indecomposables. In an abstract free semigroup these would be a free basis, proving the same criterion for abstract freeness.

## 6. The direct product case

For $F_2\times F_2$ the identity and group problems are undecidable by Gray and Nyberg-Brodda, Theorem 4.5(ii), applied to the four-cycle. We give a direct argument for both freeness versions to specify the relation to abstract freeness.

Take an ordinary Post correspondence instance $(u_i,v_i)$. In a graph with initial vertex $s$, terminal vertex $f$, and internal vertices $p,q$, make two branches through $p,q$ respectively. For each index $i$, include an edge from $s$ to each internal vertex and a loop at each internal vertex with index $i$. Add one exit edge from each internal vertex to $f$ with special index $\#$. In the first free group use for every edge from $r$ to $w$ the element $q_r^{-1} I_i q_w$, where the $I_i$ including $I_\#$ and the vertex symbols are distinct basis letters. In the second free group use the positive word $u_i$ on the first branch and $v_i$ on the second. Prefix the output on an edge leaving $s$ by a fresh opening delimiter, and put a fresh closing delimiter alone on each exit. Each finite-rank free group embeds in $F_2$, for instance by using distinct conjugates of one basis letter by powers of the other.

The first coordinate recovers the maximal composable blocks, their endpoints and all index sequences, by the same cancellation argument as Section 3 with positive index letters. These data fix all edges except the branch of each complete $s$ to $f$ path. In the second coordinate the words are positive, and the delimiters locate the output of each complete path. Indeed an opening delimiter immediately followed in the delimiter sequence by a closing one corresponds to a complete path whenever the block data say that this block is complete. The delimiter positions in that sequence are prescribed by the block data. Equal outputs with different choices on any such block give a Post correspondence solution, since at least one index precedes its exit. Conversely any solution gives two equal products along complete paths. Every edge contributes exactly one positive index letter, making the distinct edge elements indecomposable. Undecidability of Post correspondence now proves both assertions.

This exhausts the two subgroup alternatives, completing the classification.
