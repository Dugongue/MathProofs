# Exact alternating quotient minima with cyclic kernel of order four

Let $m_4(n)$ be the minimum number of vertices of a simple graph admitting an epimorphism from its full automorphism group onto $A=A_n$ with cyclic kernel of order four. Let $b_4(n)$ refer to arbitrary named unary and binary relations, allowing ordered pairs. Put $s=\lfloor n/2\rfloor$, $B=\binom ns$.

**Theorem.** For every sufficiently large $n$,
$$
 b_4(n)=4B,\qquad m_4(n)=
 \begin{cases}
 4B& n=2s,\\
 4B+4\binom n{s-1}& n=2s+1 .
 \end{cases}
$$
The formulas are unchanged if one requires the full group $A\times C_4$ with the first projection.

This answers the exact-order question for a central involution without a direct complement in the prescribed kernel. The key obstruction is a reflection on a four-point set. In odd degree the cost of ruling it out for graphs is an entire penultimate layer. In even degree two signed actions on partitions can be coupled through the folded Johnson graph.

We use the support and central extension arguments of [BinaryCore](BinaryCore.md), Sections 1–2, and a missing-size argument as in [OddKernels](../HexagonExtremalProblems/OddKernels.md). See [Alternating quotients of graph automorphism groups](https://hexagonmath.org/pdf/2612.09928v1) for the original problem.

## 1. A central action at bounded binomial cost

Suppose $H$ is the full group on $M<8B$ points, with $N=\ker\pi=\langle r\rangle$ cyclic of order four. Put $c=r^2$. Conjugation on $N$ factors through $A$ and is trivial by simplicity. We first show that $H$ is a direct product in this range.

Take $G\le H$ inclusion-minimal mapping onto $A$, with $K=G\cap N$. As in BinaryCore the stabilizers $D$ of $K$-orbits in $A$ have unique labels. An ordinary label $S$ is a subset of the letter set $L$ of size less than $n/2$ with
$$
\operatorname{Alt}(S^c)\le D\le A_{\{S\}} .
$$
An equipartition $J=\{U,U^c\}$ in even degree gives
$$
\operatorname{Alt}(U)\times\operatorname{Alt}(U^c)\le D\le\operatorname{Stab}_A J .
$$
The same estimates work with $3B$ replaced by $8B$. The primitive and at least three block transitive estimates are $\omega(2^n)$. A missing majority projection costs $\omega(B)$ uniformly since $2^{-a}\binom na\ge n/2$ eventually for $1\le a\le s$. Without a majority the orbit factorial bounds cost $\omega(B)$ except for two equal parts. The index within an equipartition stabilizer is less than sixteen, still too small for either alternating factor to act on the cosets.

In fact $K=1$. Otherwise some $K$-orbit is nontrivial. The image of $K$ there is a nontrivial cyclic group with quotient $C_2$, giving a nonzero character $\chi:K\to C_2$ factoring through the action. The character has this property on every translate by centrality. On any eight letters, translate the label so these letters lie inside the ordinary complement or one half. Their alternating group lifts pointwise on the translated orbit. Indeed the pointwise kernel in the preimage must surject by simplicity, since the orbit has at most four points. Its intersection with $K$ is killed by $\chi$. Thus the central extension $G/\ker\chi$ splits on each eight-letter subgroup. The adjacent-transposition presentation argument of BinaryCore Section 2 splits it globally, violating minimality. Hence $G=A$ and $H=A\times N$.

Use the labels of the individual points for this natural copy of $A$. They are equivariant and $N$ preserves each label because it commutes with $A$. Some label is nonempty and $S_n$ is faithful on its label orbit, so an odd letter action on the labels is impossible in $H$.

Call the label size the smaller block size, counting partitions as size $s$. Since every size among $s-12,\ldots,s-2$ costs $(1+o(1))B$ if present, one such size $k$ is missing. For each label larger than $k$ the number of points above it is bounded, so both alternating factors on its blocks act trivially there by simplicity and order. Thus over an ordinary such label the stabilizer acts through the simultaneous parity in its blocks. Over a partition it acts through the order-four quotient $Q$ of its stabilizer by the block alternating factors.

At each label larger than $k$ apply one transposition in each block and act by the identity on smaller labels. The chosen action over a label is independent of both transpositions. Call it the reversal. This point permutation belongs to $H$. Within a label it has an even witness. For two different large labels take two opposite cells of their two-by-two intersection table, both of size at least two. Such a diagonal exists since every row and column has some cell of size at least two. One transposition per selected cell works for both labels. Against a smaller ordinary support use both transpositions outside it, possible by the missing size. This witnesses every pair.

The resulting permutation fixes all labels, hence lies in $N$. It is nontrivial on the size-$s$ labels. Otherwise choose an odd letter permutation $\sigma$ and transport every ordinary point by an even completion on its support. Over each partition use a single even lift obtained by correcting parity inside one half. Triviality of reversal makes the induced action there independent of this correction. Between two different partitions correct parity within one common cell. Against an ordinary support correct outside it in one half. Two ordinary supports permit joint completion except for disjoint top sets in odd degree. There we can correct inside one set since its reversal is trivial. All pairs would have witnesses, yielding the forbidden odd action. Thus size $s$ occurs with nontrivial reversal.

Consequently this simultaneous reversal is precisely $c$. Call a point active if moved by $c$. Such points occur in $N$-orbits of length four. On sizes above the gap, activity is equivalent to being moved by a transposition in each block.

## 2. Lower bounds

**Odd degree.** A top active orbit costs $4B$, proving the binary lower bound. Suppose for the graph problem that $M<4B+4\binom n{s-1}$. Each $s$-set has just one active orbit and no $(s-1)$-set has one. Over every $s$-set $S$, the stabilizer acts on the active orbit by identity for even parity on $S$, by $c$ for odd parity.

Identify the four active points with
$$
  [u,a],\qquad a\in\mathbf Z/4,\qquad [-u,a]=[u,a+2]
$$
for the two orientations $u$ of $S$. Here $r$ adds one, and $A$ acts by transporting $u$. Choose the identification over one $S$ and propagate by $A$ using the stated stabilizer action. The same model has a natural $S_n$ action. Define the reflection $R[u,a]=[u,-a]$.

We claim that reflection on the active top, identity elsewhere, is an automorphism for $s$ even. For $s$ odd compose reflection with natural transport by an odd $\sigma$, and on all other points use transport by even completions of $\sigma$ on their ordinary supports. For a uniform argument take $\sigma=1$ for even $s$.

On all points outside the active top the indicated pair images have even witnesses. In the exceptional case of disjoint $s$-sets one corrects parity inside either inactive set since the full set stabilizer fixes those points. Against an active point over $S$ and a point over $T$ of size at most $s-2$, an even completion on the union can be followed, if needed, by a reversal over $S$ using two transpositions off $T$ in the source. If $T$ is an inactive support of size $s-1$ or $s$, only setwise preservation of $T$ is needed. To realize either parity of the action on $S$, choose in each of $S,S^c$ two letters with the same membership in $T$. Transposing independently on those pairs permits the required parity on $S$ and overall even sign after composing with $\sigma$.

It remains to check the graph on the active top. Fixing an orientation over each of two supports, adjacency is a function of the coordinate difference $b-a$ by $N$-invariance. Within one support this function is invariant under negation by symmetry. For intersecting distinct supports $S,T$ with $|S\setminus T|\ge2$, one may reverse either support independently by an even permutation, using a transposition in its exclusive part paired with one outside the union. Thus only the parities matter, and $\sigma$ itself can be corrected off both supports. For adjacent sets choose the two orientations to agree under the exchange transposition. An even permutation swapping those orientations exists by parity correction off the union. Symmetry again makes the difference function invariant under negation. This covers all intersecting pairs.

For disjoint supports normalize the chosen orientations $u,v$ by $u\wedge v\wedge p=\lambda$, with $p$ the leftover letter, $\lambda$ a fixed total orientation and wedge denoting concatenation. In these bases the same difference function $f$ is used for every ordered disjoint pair, by even transport. Reversing the order requires correcting one reference sign exactly when $s$ is odd, hence
$$
                        f(d)=f(-d+2s).
$$
Reflection followed by $\sigma$ has just this effect, because $\sigma$ reverses the total orientation exactly when $s$ is odd. This completes the verification.

For odd $s$ the action on labels is impossible. For even $s$ the alleged automorphism must be in $N$ because it fixes the labels, whereas on the active orbit it is a reflection with exactly two fixed points. Both contradictions prove the graph lower bound.

**Even degree.** Suppose $M<4B$. Each partition has exactly one active orbit of length four because it costs $2B$ per such orbit over all partitions. Again no $(s-1)$-set has an active orbit. On the active orbit over a partition, $Q$ acts by translations modulo four since it commutes with the regular $N$-action. Reversal is translation by two. Over inactive points above the partition $Q$ acts through half exchange at most.

Recall that $Q$ is cyclic of order four for $s$ odd and a Klein group for $s$ even. Indeed the product of $s$ swaps interchanging the halves is even for $s$ even. For $s$ odd, correct it by a transposition on one side, giving an even element whose square represents reversal. For distinct partitions their common stabilizer contains a simultaneous reversal. Unless the partitions differ by a single letter exchange it also contains independent reversals, by using a transposition in each of two cells in the same row or column. This applies because in this case all cells have size at least two.

For adjacent partitions an even permutation interchanging the halves in both exists by interchanging opposite cells and correcting parity within a large cell. With the identification of the two partitions by the unique exchange transposition $\tau$, the translations induced by such a permutation on the two active orbits differ by two. Here is the check. Identify their actions by any even map taking the first partition to the second. Conjugation between the two partition quotients using $\tau$ instead changes a block swap by the class of reversal, since an odd map stabilizing a partition can be represented, modulo the even stabilizer, by a single transposition in a half. Commuting this with a block swap contributes one transposition in each half. The simultaneous swap commutes with $\tau$, as it preserves the pair of singleton cells. Hence the translations have the stated difference, and the uniform generator $r$ allows us to subtract one of the two. We obtain independent reversals on a pair of active orbits by elements of $H$. Against an inactive orbit a simultaneous reversal suffices.

Now use an odd relabelling, correcting inside a half on each partition by one lift and using even completions on all ordinary supports. For two different partitions first correct parity inside a common cell. Relative to the separate choices, the remaining actions on both sides are at most reversals, just shown to be available for each pair. Against an ordinary support of size at most $s-2$, each half has two letters outside that support. This allows parity correction and an optional reversal. At size $s-1$ the full ordinary stabilizer fixes the points, so use two letters in each half with the same membership in the support. Pairs inside one partition have their chosen witness, and all ordinary pairs permit joint completion. This gives an automorphism acting oddly on the labels, a contradiction.

## 3. A four-point graph over an adjacent pair

We use the following observation in the constructions. On two blocks indexed by $\mathbf Z/4$, join $a$ on the left to $b$ on the right if $b-a\in\{0,1\}$. This bipartite graph is an eight-cycle. Consecutive left indices have one common right neighbour and opposite ones have none. The same holds from the other side. Thus a map to a block pair with the same rule respecting sides is
$$
              a\mapsto e a+t,\qquad b\mapsto e b+t',
              \qquad e=\pm1 .
$$
Indeed each map is dihedral and the signs must agree by using all four pairs $b=a$. The offsets satisfy $t'-t=0$ for positive sign and $t'-t=1$ for negative sign. We will arrange a further condition on parities ruling out the latter case.

## 4. Odd degree constructions

Use the model $[u,a]$ of Section 2 over sets of a given size. For sets differing by a single exchange let the exchange matching use the exchanging transposition $\tau$, sending $[u,a]$ to $[\tau u,a]$. Over disjoint $s$-sets use the normalized bases of Section 2. A test of difference $d$ between them is well-defined since the simultaneous change of both orientation signs leaves $d$ unchanged.

For the binary construction use only the $s$-sets. Name the support classes as one equivalence relation, the exchange matching relation, the directed relation $x\mapsto rx$, and the ordered disjoint test of difference zero. A permutation preserving these induces a permutation of the letters via the ordinary Johnson graph. Recall its short reconstruction for $k$-sets with $2k<n$. A maximal clique consists of the sets through a fixed $(k-1)$-set or inside a fixed $(k+1)$-set, since any two adjacent members force every other member into one of those two cliques and the exclusive parts are mutually nonadjacent. The first cliques are larger. Intersections among them recover the Johnson graph one step down. Iteration recovers the letters, and the incidence determines all original sets.

Remove the natural transport by the letter permutation for the first three relations. The directed cycles allow only translations within each support, and the exchanges force a common translation by connectivity. An odd letter permutation would change the disjoint test by two. Thus the full group is exactly $A\times N$, which clearly acts.

For the simple graph take two layers, top size $s$ and bottom size $s-1$. Use exchanges within each layer. Also use the disjoint test on top of difference zero for $s$ even and one for $s$ odd. This is symmetric by the formula $d\mapsto -d+2s$. The cross edges are as follows.

* From $S$ to $T=S\setminus\{p\}$ join $[u,a]$ to $[D_pu,b]$ for $b-a\in\{0,1\}$, where $p\wedge D_pu=u$.
* From $S$ to a disjoint $T$ join exactly the points with the same coordinate parity.

No other edges are used. The top and bottom degrees are respectively
$$
 s(s+1)+(s+1)+2s+s(s+1)=2s^2+5s+1,\quad
 (s-1)(s+2)+2(s+2)+(s+1)(s+2)=2s^2+6s+4.
$$
Within the top, exchanges are precisely the edges in triangles. A triangle through a common $(s-1)$-set transports either orientation back to itself. A triangle cannot use one or three disjoint edges by the sizes. With two disjoint edges the two neighbours opposite a common point would be related by an exchange fixing its support pointwise. That transposition reverses total orientation, so the disjoint test matches to the opposite sign of the exchange image. This excludes the last possibility.

Each layer of exchanges alone has two components, one per parity. Each is the exchange graph on oriented sets since a triangle inside a $(k+1)$-set reverses the starting orientation and the Johnson graph is connected. In one such component, having more than four common neighbours detects adjacency of the underlying sets. For adjacent sets the ordinary common neighbours divide into the two cliques above, giving $n-k-1$ paths through the first and $k-1$ through the second. Their endpoint signs are opposite between the two families, and both counts exceed four. Distinct lifts of one set have no common neighbour, and sets at distance at least two have at most four. Equal neighbourhoods in this recovered relation therefore detect each two-point fibre. Indeed ordinary Johnson open neighbourhoods are distinct. For nonadjacent distinct sets one may exchange a letter of the first outside the second for a letter outside their union, preserving distance, and adjacent sets are already distinguished.

It follows that each component has an induced letter permutation, and after removing that permutation the orientation sign is uniform by exchange connectivity. Between two two-point fibres from opposite layers there are exactly two edges for containment, four for disjointness with equal parity and zero otherwise. Containment forces the componentwise letter permutations to coincide. For each pair of components the images of all $(s-1)$-sets inside a given $s$-set determine the image of that $s$-set. The four-edge case makes the two layers act the same way on the parity classes.

Relative to the resulting letter permutation, each layer acts by one uniform permutation of the four coordinates commuting with translation by two, hence of the form $a\mapsto ea+t$ with $e=\pm1$. The deletion maps commute with transport. Section 3 therefore forces a common positive sign and equal offsets by the parity condition. The top disjoint test rules out every odd letter permutation. This leaves exactly $A\times N$.

## 5. Even degree construction

Fix a total orientation $\lambda$. For an oriented half $u$ define $Cu$ by $u\wedge Cu=\lambda$. Thus $C^2u=(-1)^su$ and $\tau C=\operatorname{sgn}(\tau)C\tau$ under relabelling. Each partition $J$ has two blocks $X^+(J),X^-(J)$ of four points each.

* For odd $s$ take the four oriented halves in each block. Let $r$ act by $C$ in the first block and by $C^{-1}$ in the second.
* For even $s$ let $Z_\epsilon(J)$ consist of the two classes of oriented halves modulo $u\sim\epsilon Cu$, for $\epsilon=\pm1$. Put $X^\epsilon(J)=Z_\epsilon(J)\times\{0,1\}$, with
$$
 r([u],0)=([u],1),\qquad r([u],1)=([-u],0).
$$

In both cases $r^2$ reverses orientation. The parity index over one partition is the underlying half in odd $s$ and the extra bit in even $s$. Both models admit natural transport by $A$, commuting with $r$. For adjacent partitions $J,J'$ the unique exchange transposition $\tau$ induces a bijection $h$ from $X^+(J)$ to $X^-(J')$, transporting orientations and leaving the extra bit unchanged when present. It commutes with $r$ by the identity for $\tau C$. Its inverse uses the same transposition in the reverse direction.

Make each positive block a clique and all negative vertices independent. Between opposite signs over the same partition join points with equal parity index. Between $X^+(J)$ and $X^-(J')$ over adjacent partitions join $x$ to $h(x)$ and $rh(x)$. Use no other edges. Clearly $A\times N$ acts, and the two signs have degrees $3+2+2s^2$ and $2+2s^2$.

The positive blocks are read off as cliques within their type. The negative blocks are determined by the sets of positive blocks met. Each such set is the closed neighbourhood of the partition in the folded Johnson graph. Adjacent closed neighbourhoods have intersection of size $2s$ and distinct nonadjacent ones have intersection size at most four. In fact paths of length at most two lift from a fixed half to ordinary Johnson paths with a unique choice of endpoint half, since the complementary distances add up to $s$. The ordinary counts give the claim. In particular the closed neighbourhoods are all distinct. Counting common incident negative blocks for positive blocks recovers folded adjacency, and the induced permutation of negative blocks must agree with that on the positive blocks.

We recall why every folded automorphism comes from the letters. In a clique lift all representatives to be adjacent to one chosen half. Their pairwise distances are at most two, so adjacency after folding forces adjacency before folding. Maximal cliques are therefore projected stars or tops, the latter being stars by complementation. Each projected star is indexed by its fixed $(s-1)$-set. For distinct indices one obtains one common partition for adjacent indices, two for disjoint indices and none otherwise, by placing the two sets in equal or opposite halves. Thus ordinary Johnson reconstruction on $(s-1)$-sets gives the letter action. The incident stars determine each partition.

Write $\sigma$ for the induced letter permutation. In coordinates given by the powers of $r$, each individual block map has a sign and offset by Section 3. The signs are equal on opposite types over adjacent partitions. The bipartite graph on block indices using these pairs is connected, since the folded graph is connected and has triangles. All signs therefore agree.

In either case for $s$, attach to each block map a bit recording whether it reverses parity indices relative to transport by $\sigma$ on halves or identity on extra bits. This bit is the parity of the offset when the two origins have corresponding parity indices. The same-partition edges force the two bits over a partition to agree. On an adjacent pair choose origins $x,hx$ and similarly corresponding origins over its image. This is possible since the image exchange transposition is $\sigma\tau\sigma^{-1}$. Negative sign would force opposite bits over every adjacent pair by Section 3, contradicting a triangle. Hence the sign is positive and all block maps intertwine the exchange bijections.

To rule out odd $\sigma$, start at a positive block over $J$ with half $U$. Exchange all $s$ letters of $U$ with their opposite partners in succession via disjoint swaps. This gives a closed folded walk. For odd $s$ prepend a triangle through a fixed $(s-1)$-subset of $U$, which fixes $U$ pointwise in the composite. Thus the walk has even length in both cases and its product $g$ is even and swaps the halves. Following the matching bijections returns to the starting block and acts there by $g$. Along the image walk the action is by $\sigma g\sigma^{-1}$. These two actions must be translations by the same power of $r$, because the block map has positive sign.

For odd $s$ the first translation is by one or three, and odd $\sigma$ interchanges these by $\sigma C=C^{-1}\sigma$. For even $s$, write $gu=\delta Cu$ for an oriented $U$, $\delta=\pm1$. The first translation in the positive block is by zero for $\delta=1$ or two for $\delta=-1$. An odd $\sigma$ replaces $\delta$ by its negative. This again contradicts equality.

Remove the natural action of the resulting even $\sigma$. All remaining block shifts coincide by connectivity and intertwining. The graph thus has full group $A\times N$ and exactly $8(B/2)=4B$ vertices, completing the proof.
