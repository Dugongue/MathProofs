# Canonizing gain graphs with large switching groups

We give two ways to replace dependence on the ambient group by a smaller parameter. The first uses a rank of the regular cover divided by the size of a fiber. The second uses all walks to bound the size of a fiber *before* constructing the graph to canonize. The parameters can behave very differently.

Let $A$ be a finite group given by an ordered multiplication table. A connected vertex-colored simple graph has gains $g_{ij}\in A$ on oriented edges with $g_{ji}=g_{ij}^{-1}$. Equivalence allows a color-preserving permutation $\pi$ of sites and elements $s_i\in A$ satisfying
$$g'_{\pi i,\pi j}=s_i g_{ij}s_j^{-1}.$$
Products along a walk are taken in traversal order. Keep the group and its order of elements fixed. All time bounds are polynomial in explicit input length apart from the indicated parameter factors. Components may be treated independently and sorted, with maximal component parameters. No priority claim is made for spanning-tree normalization or the closed-walk characterization, which are classical. See [Cavaleri and Donno](https://arxiv.org/abs/2111.12428).

## 1. A switching-invariant cut parameter

Replace each vertex by $A$ and each oriented edge by the matching $x=g_{ij}y$ between its two fibers. Write $M(X,Y)$ for the binary crossing matrix of this cover for a partition of the sites. Define
$$\rho(X)=\operatorname{rank}_2 M(X,\bar X)/|A|.$$
Switches simply permute each fiber, so this number is intrinsic. Let $w$ be the minimum over subcubic leaf trees of the maximum $\rho$ of an edge cut, zero for a singleton. Use $h$ for the order of the subgroup of gains of closed walks at any one vertex. Changing basepoint conjugates that subgroup.

**Theorem 1.** Assuming the [rank-width canonization transfer](../RankWidthCanonization/README.md), canonical representatives and witnessing equivalences are computable in time $f(h,\lceil w\rceil)N^{O(1)}$. The colored graph calls need rank-width at most
$$\max\{hw,1+h+2h(h-1)\}.$$
Moreover $w$ is bounded above by the minimum over switches and trees of the maximum sum of binary ranks of the separate gain indicators.

*Proof.* For any switch the cover matrix is the sum of tensor products of gain indicators with regular permutation matrices. Rank subadditivity gives the last assertion.

Choose a root and spanning tree. Switch by the products from the root along the tree. The tree gains become identities. The remaining gains generate exactly the closed-walk subgroup $H$, since each is realized by a tree path followed by the edge and a return path, and all walk products belong to $H$. For equivalent inputs with possibly different trees, write the movement between normalized copies as $t_i$. Along a source path with product $u$ and corresponding target product $v$ we have $v=t_o u t_i^{-1}$, where $o$ is the source root. Thus $t_i=v^{-1}t_o u$. In particular $t_oHt_o^{-1}=H'$ using loops at the image root, since normalized target tree paths have product one. Hence $t_i\in H't_o$ for every site.

Try every simultaneous conjugation by $a\in A$ of the normalized gains and record the resulting subgroup $J=aHa^{-1}$ by its sorted elements. Within each trial allow switches by $J$ only. The sets of resulting classes coincide for equivalent inputs. Indeed for source choice $a$ take target choice $at_o^{-1}$, making every residual movement a member of $J$. The converse follows by composing allowed equivalences.

In a trial the full cover is the disjoint union of $|A|/h$ copies of the $J$-cover on the right cosets $Jz$, identified by right multiplication. This holds simultaneously on every cut. Thus the rank of the smaller crossing matrix is exactly $h\rho(X)$. Within each fiber add a colored hub joined to the points and mark every right multiplication $x\mapsto xc$, $c\ne1$, by a path of length three with two fresh internal vertices colored by position and $c$. The point color is separate. Fiber bijections commute with all right multiplications, so are exactly left multiplications. The inter-fiber matchings realize precisely the required gain equations. Expanding each leaf of a witnessing tree to a binary tree on this gadget gives the claimed bound. No witnessing tree is needed by the algorithm.

In a canonical graph order the hubs by position and read each first point as identity, using the right multiplications to read the rest of its coordinates. Read the gains from the matchings and take the least trial output with its subgroup tag. All choices have witnesses by construction. The output without its tag is still a canonical member of the input class. $\square$

For a tree support, $h=1$ regardless of the written gains. More generally the reduction works even if every group element occurs as an edge gain and only a small subgroup is visible on loops.

## 2. Reducing the fiber by all colored walks

Choose a root $o$. Use any fixed isomorphism-invariant alphabet of step colors on directed support edges, for instance ordered endpoint colors with root marks. For a word $u$, put
$$W_u(i,x)=\#\{\text{walks from }i\text{ to }o\text{ of word }u\text{ and gain }x\}.$$
At $i$ let $K_i$ consist of all left translations preserving all these functions of $x$. Put
$$b=\min_o\max_i |K_i|.$$

**Theorem 2.** For support treewidth $t$, gain graph canonization with witnesses takes $f(t,b)N^{O(1)}$ time. This result is independent of the rank-width hierarchy theorem. In particular, it is fixed-parameter tractable in treewidth alone whenever some root gives, at each vertex, a word with a number of walks to the root coprime to $|A|$. One may use different words at different vertices.

*Proof.* For fixed $o$, the column $W_{\emptyset}$ is the unit vector at $(o,1)$. Prepending a letter applies the corresponding adjacency operator of the regular cover, since for an initial edge $ij$ the remaining gain must be $g_{ij}^{-1}x$. In length order, then lexicographic order, retain a column if independent over the rationals of the earlier ones. Generate only one-letter left extensions of retained words. Indeed a skipped word is a combination of strictly earlier words and prepending a common letter preserves their order, so no extension of a skipped suffix can be retained. The list spans every column, has length at most $n|A|$, and retained words have length less than this bound since all proper suffixes were retained. Walk counts therefore have polynomial bit length and the independence tests have polynomial bit cost by minor bounds.

The retained words are invariant under rooted equivalences. Such an equivalence permutes the coordinates by $(i,x)\mapsto(\pi i,s_i x s_o^{-1})$. The finite list hence determines the same $K_i$ as all words and the orders of these groups are invariant. Retain only minimizing roots.

For each retained root try every $a\in A$, interpreting a coordinate $x$ as $xa$. Matched trials use $a'=s_o a$, so the interpreted coordinates transform by left multiplication alone. At site $i$ the list gives a vector-valued function $F_i$ on the interpreted coordinates. Consider the arrays $(F_i(xc))_{c\in A}$ in fixed order. Take as $D_i$ the set of $x$ producing the lexicographically least array. Two choices $x,y$ give the same array exactly when $yx^{-1}$ stabilizes $F_i$ by left multiplication. Its stabilizer is $K_i$ since right translation commutes with left translation. Consequently $D_i$ has size $|K_i|$ and in matched trials is carried to $s_iD_i$.

Construct an ordinary colored graph with a rooted support copy of hubs and a separate point for every $x\in D_i$ adjacent to its hub. Store the following directed relations as colored paths with two internal vertices distinguished by position, relation type and group value.

- Within a fiber, on distinct ordered points $x,y$, store $x^{-1}y$.
- Across every oriented edge $ij$, on every pair $x\in D_i,y\in D_j$, store $x^{-1}g_{ij}y$.

These data are preserved by matched trials. Conversely the within-fiber data force each point map to be left multiplication by one element $s_i$, including for singleton fibers. The cross data give the gain equation by cancellation using any pair of points. No path-count condition is needed for the reverse implication.

Replace every bag of a tree decomposition by the hubs in it and their retained fibers. Every path gadget attaches to two vertices now sharing a bag, so one additional bag of size four suffices per path. Width is at most $\max\{3,(t+1)(b+1)-1\}$. Invoke [Lokshtanov, Pilipczuk, Pilipczuk and Saurabh](https://arxiv.org/abs/1404.0818) for bounded-treewidth canonization. If a plain graph is desired, encode each color by a distinct number of pendant leaves, at least two, and recover the original vertices by their degrees. This preserves the width bound. Choose the first point of each fiber in the canonical ordering. The cross values at these points are the gains switched by their inverses. Minimize these decoded outputs over retained roots and all trials. They are equivalent to the input, and matched trials give identical decoded outputs. Retain the choices for witnesses.

Finally each $W_u(i,\cdot)$ is constant on free $K_i$-orbits. Thus $|K_i|$ divides every total count at $i$ and also $|A|$, giving the coprimality assertion. $\square$

In fact $|K_i|\le h$. The union of the nonzero supports at $i$ is a coset of the root loop group by concatenation with a fixed path and its reverse. A nonempty invariant set of size $h$ contains an orbit of size $|K_i|$. The inequality may be arbitrarily strict. On an odd cycle every vertex has a unique shortest walk to the chosen root, while the gain around the cycle can generate a cyclic group of any order.

## 3. A different reduction by a reduced Laplacian

Let $\tau$ be the number of spanning trees of the connected support. Suppose $R$ is a specified normal subgroup of $A$ such that $Q=A/R$ is nilpotent of order coprime to $\tau$. It is enough to give the group and take the intersection of all such kernels, as explained below.

**Theorem 3.** Gain graphs of support treewidth $t$ admit canonization with witnesses in $f(t,|R|)N^{O(1)}$ time. For nilpotent $A$ of order coprime to $\tau$, support treewidth alone suffices. No restriction on the order of the closed-walk subgroup or on the walk-count stabilizers is required.

*Proof.* First fix a root $o$ and permit only switches equal to the identity there. We construct an equivariant normalization of the quotient gains under these switches. Use the lower central series of $Q$, starting at $Q$ and repeatedly commuting with $Q$ until the identity. Move from the trivial quotient to $Q$ one central extension at a time. For successive quotients write the step as $E\to E/Z$ with central abelian kernel $Z$ in additive notation. Fix a section $\sigma$ of this map by group order, choosing the identity over the identity.

Assume the gains have already been normalized in $E/Z$. Write the current directed gains in $E$ as $z_{ij}\sigma(\bar g_{ij})$. Use both orientations independently. The section need not preserve inverses. A rooted switch by $u_i\in Z$ changes $z_{ij}$ by $u_i-u_j$. Require the sum of the new $z_{ij}$ over neighbors $j$ to vanish at every nonroot $i$. With $u_o=0$ this is the system
$$L_o u=-\left(\sum_{j\sim i} z_{ij}\right)_{i\ne o},$$
where $L_o$ is the reduced support Laplacian. By the matrix-tree theorem its determinant is $\tau$. The adjugate followed by multiplication by an inverse of $\tau$ modulo $|Z|$ gives a unique solution. Trivial layers can be omitted. Lift the switch to the original group at each site, keeping the root fixed.

To check independence, compare two inputs related by a rooted switch after aligning the underlying rooted graph. At the start of this step the intervening switch projects to a rooted stabilizer of the normalized lower quotient. Any such stabilizer is trivial, since its value propagates along edges from the identity at the root. Thus the switch in $E$ lies in $Z$ pointwise. The two corrected gain systems agree by uniqueness of the reduced Laplacian solution. This proves the induction, including independence of the chosen lifts. The section is fixed across inputs. All integer matrix operations have polynomial bit cost by determinant bounds, and the finite group steps use only the explicit table.

To remove the rooted restriction, try all roots and global conjugations. If the original movement is $s_i$, pair a source conjugation by $a$ with target conjugation by $as_o^{-1}$. The new movement is rooted. After normalization its image in $Q$ is trivial by propagation. It therefore lies in $R$ throughout. Use the construction of Theorem 2 with $D_i=R$ at every site, storing $x^{-1}g_{ij}y$ in the **full** group. Values need not belong to $R$. Left multiplication carrying $R$ onto itself is exactly multiplication by a member of $R$. The same width argument and decoding apply. Minimizing over trials proves the claim.

For the optional smallest kernel first divide by the stable term of the lower central series of $A$. Every map to a nilpotent group kills that term, and the quotient is nilpotent. In this finite nilpotent quotient divide out all Sylow factors for primes dividing $\tau$. Every homomorphism to a group of order coprime to $\tau$ kills those factors. Their product is generated by the elements of prime-power order for the indicated primes. Only primes dividing the table group order need testing for divisibility of $\tau$. Pulling the kernel back gives the asserted intersection. $\square$

**Corollary 4.** Under [Ganz, Theorem A](https://hexagonmath.org/pdf/2612.06960v1), when $R=1$ and the support excludes a subdivision of $K_d$, the running time can be taken to be $N^{O(\log(d+2))}$, even with unbounded support treewidth.

*Proof.* After normalization encode each undirected edge by a single path of length three. The two internal vertices carry the respective outward directed gain at their nearer endpoint, with their color sort separate from the original vertices. This allows reversal exactly when the gain data permit it. There is no direct edge between hubs in this encoding. A subdivision of a clique of order at least four has all its branch vertices among the hubs. Suppressing the edge paths gives the same subdivision in the support. Thus the parameter needed for the colored canonization theorem is at most $\max(4,d)$. Decode and minimize over trials as above. $\square$

## 4. Combining the reductions

**Theorem 5.** With $R$ as in Theorem 3, one may use the parameter

$$b_R=\min_o\max_i |K_i\cap R|$$

in place of either $b$ or $|R|$ in the treewidth bound. If $b_R=1$, the excluded-subdivision bound of Corollary 4 applies too. In particular the treewidth-only conclusion holds when, for one root and at each vertex, the greatest common divisor of the walk totals over words is coprime to $|R|$.

*Proof.* Under switching the left stabilizer at site $i$ is conjugated by $s_i$, so normality gives invariance of the intersection orders. Use minimizing roots and matched conjugations as in Theorem 3. After quotient normalization the remaining movement is rooted and belongs to $R$ sitewise. Recompute the walk columns on the normalized graphs. The coordinate correspondence is now exactly left translation by these residual movements. In the array minimization of Theorem 2 allow starting coordinates $x$ only in $R$, still using every $c\in A$ in the array. The minimizing set has size $|K_i\cap R|$, and is equivariant under the remaining movements. Use the point construction of Theorem 2. For singleton fibers decode the switched edge values directly and use the single paths of Corollary 4. Divisibility follows as in Theorem 2. $\square$
