# Exact minimum orders for alternating quotients

Let $m(n)$ be the smallest number of vertices of a finite simple undirected graph whose full automorphism group surjects onto $A_n$. Let $b(n)$ be the corresponding least size of a finite set with any family of unary and binary relations, allowing ordered pairs. Put $B=\binom n{\lfloor n/2\rfloor}$.

**Theorem.** For every sufficiently large $n$,

$$
 b(n)=2B,\qquad
 m(n)=
 \begin{cases}
 4B & n\equiv3\pmod4,\\
 2B & n\not\equiv3\pmod4 .
 \end{cases}
$$

The upper constructions for the displayed formulas have full group $A_n\times C_2$. The lower bounds allow arbitrary kernels. If the kernel is required to have odd order, both minima instead have order $\Theta(2^n)$, with lower bound $2^{n-2}$.

[David Ganz, *Alternating quotients of graph automorphism groups*](https://hexagonmath.org/pdf/2612.09928v1), hereafter [G], asks for the leading constants. We use its consistency theorem on small supports. On the remaining supports we pass to a minimal subgroup mapping onto $A_n$. A dependence between two different large labels would give a central extension splitting on small alternating groups, hence splitting globally. For even degree a second issue arises from unordered partitions into equal halves. When the half size is odd, a cyclic order on the four orientations over each partition gives a graph of order $2B$.

This is a proposed proof for independent review. Sections 1 through 5 treat $n=2s+1$, with $C=\binom n{s-1}=sB/(s+2)$. Sections 6 and 7 treat $n=2s$. Section 8 treats odd-order kernels in both parities. Throughout, $n$ is sufficiently large.

## 1. Supports below four central binomial coefficients

Let $G$ act faithfully on $M<4B$ points with a quotient map $\pi:G\to A_n$ and kernel $K$. Write $L=[n]$ and $A(S)=\operatorname{Alt}(L\setminus S)$. The $K$-orbits are called fibres. The induced $A_n$-action on fibres is faithful. Indeed $4B<2^{n-2}$ for all sufficiently large $n$ by Stirling's formula. If all fibres were invariant, every point stabilizer would still map onto $A_n$, contradicting [G, Lemma 4.1], the unaffected stabilizer result of [Babai](https://arxiv.org/abs/1512.03547). Now use simplicity.

Every fibre stabilizer $D$ in $A_n$ satisfies

$$
 A(S)\le D\le (A_n)_{\{S\}}
$$

for a unique $S$ of size at most $s$, its support. Here the right group preserves $S$ setwise. We give details because the index bound in [G] is smaller.

* A proper transitive subgroup of $A_n$ has index greater than $4B$ for large odd $n$. In the primitive case Bochert's base bound gives at least $\lfloor n/2\rfloor!/2$ (see [Dixon and Mortimer, *Permutation Groups*](https://doi.org/10.1007/978-1-4612-0731-3)). In the imprimitive case the index is at least $n!/(t!^\ell\ell!)$ for $\ell$ blocks of size $t$, with both numbers at least three by oddness. The alternating group is transitive on such partitions. This expression is at least $(\ell^{1-1/t}/e)^n$, sufficient for all large $\ell$. For each of the finitely many remaining $\ell$, Stirling gives $\ell^{n-o(n)}$.
* If every orbit has size at most $s$, the product of their factorials is at most $s!^2$, by transferring letters to larger parts up to size $s$. Thus the index is at least $n!/(2s!^2)=(s+1)B/2$.
* Otherwise let the largest orbit have size $h=n-a>n/2$, $a\ge1$, and let $S$ be its complement. If the transitive projection on this orbit misses $\operatorname{Alt}(h)$, its index in $\operatorname{Sym}(h)$ is at least $\binom h{\lfloor h/2\rfloor}/2$, by the same primitive and imprimitive bounds on $h$ letters. For two blocks the partition index is exactly this bound. For three or more blocks the preceding estimate still works with $t\ge2$, using $\ell^{1/2}/e$ for large $\ell$. Hence

$$
 [A_n:D]\ge \tfrac14\binom na\binom h{\lfloor h/2\rfloor}.
$$

This exceeds $4B$ uniformly for large $n$, since $\binom na 2^{-a}$ tends uniformly to infinity for $1\le a\le s$ by log concavity and the two endpoint values. Thus the projection contains $\operatorname{Alt}(h)$. The kernel of the action on $S$ projects onto a normal subgroup containing $\operatorname{Alt}(h)$, since otherwise the projection would have order at most $a!$ by simplicity and the trivial centralizer of $\operatorname{Alt}(h)$. This gives $A(S)\le D$.

The stabilizer $D=A_n$ has empty support. Uniqueness follows from the unique orbit of size greater than $n/2$. All supports are equivariant. Any $\sigma\in S_n$ acts on the fibres by using, at each fibre, any even permutation agreeing with $\sigma$ on its support. This is well defined by $A(S)\le D$ and composes by equivariance. It is faithful because the kernel intersects $A_n$ trivially, hence centralizes $A_n$, and the centralizer of $A_n$ in $S_n$ is trivial.

## 2. The part controlled by consistency

For a fibre $i$ with support $S_i$, write $H_i$ for the permutation group induced on it by $K$. The inverse image of $A(S_i)$ induces exactly $H_i$. Indeed

$$
 |i|\le M/\binom n{|S_i|}<2^{n-|S_i|-2},
$$

since $\binom nk\ge2^k$ for $k\le s$. The pointwise stabilizer of the fibre inside that inverse image maps to a normal subgroup of $A(S_i)$. If the image were trivial, the faithful action induced on that fibre would have quotient $A(S_i)$ with transitive kernel, contradicting [G, Lemma 4.1]. This proves the assertion, as in [G, Lemma 4.4].

Fix an odd permutation $\sigma$. On all fibres of support size at most $d=s-2$ there exist bijections $u_i:i\to\sigma i$ such that on any one or two of those fibres a single element of $G$ realizes the maps and projects to a permutation agreeing with $\sigma$ throughout their supports.

Here is the justification for using [G, Proposition 5.1] beyond its stated degree range. If $|T|\le2d=n-5$, the subgroup above $A(T)$ has a lift of every element fixing all fibres supported in $T$ pointwise. Each pointwise stabilizer separately is normal in that subgroup and surjects by the previous paragraph. The intersection still surjects, since the commutator of two such normal subgroups is contained in both and maps onto the perfect group $A(T)$.

Choose a reference lift of an even completion on each support. If its restriction is $v_i$, the possible restrictions are $v_i\circ h_i$ for $h_i\in H_i$. For each pair, the allowed variables form a left coset of the joint image of $K$ on the two fibres. Indeed, take one lift on the union, and use the preceding simultaneous lifting to remove any change fixing that union. Each even permutation fixing $T$ pointwise, for $|T|\le 2d$, has a lift as above, whose conjugation transports the joint images and is the identity on variables supported in $T$. These are exactly the homogeneous symmetries in [G, Theorem 3.2]. On $2d+2=n-3$ or fewer letters a single even completion and lift solves all constraints there. That theorem therefore gives the required maps. The same argument works on any invariant subfamily of these small fibres.

## 3. Independent corrections for the largest supports

Start with the full automorphism group $G^*$ of the structure under consideration and its given quotient. Choose an inclusion-minimal subgroup $G$ still mapping onto $A_n$ and put $K=\ker(\pi|_G)$. Apply Sections 1 and 2 to $G$. Each new fibre is inside an original fibre, whose support is contained in the new support. Indeed the alternating group on the complement of the new support preserves the old support, which is smaller than that complement. Thus an odd action on the new fibres by even completions gives the same odd action on the original fibres. By faithfulness there it is outside $G^*$.

Call a support large if its size is $s-1$ or $s$. The total number of points over *each* such support is at most four for $s-1$ and at most three for $s$, since $M<4B$, the relevant orbit sizes of supports are $C,B$, and $4B/C<5$ for large $s$.

**Independence claim.** For different supports $S,T$ with $|S|\ge |T|$ and $S$ large, the joint image of $K$ on any fibres $i,j$ over them is $H_i\times H_j$.

Suppose the subdirect product is proper. Factoring out the subgroups obtained with the other coordinate equal to the identity identifies a common nontrivial quotient of the two images, with the two maps from $K$ agreeing. This quotient is solvable since $H_i\le S_4$. Passing to a simple abelian quotient gives a nonzero homomorphism $\chi:K\to C_p$ factoring through both actions.

Conjugation on these homomorphisms factors through $A_n$ because inner automorphisms of $K$ act trivially. The subgroup $A(T)$ fixes $\chi$ by the lifts fixing $j$ pointwise. Both $\operatorname{Alt}(S)$ and $A(S)$ preserve the bounded set of characters into $C_p$ factoring through some fibre over $S$. There are at most four such fibres with images of order at most 24, and $p\le3$. Hence the two alternating groups act trivially there by simplicity and size. Together with $A(T)$ they generate $A_n$. Indeed $L\setminus T$ meets both blocks since $S\ne T$ and $|T|\le |S|$, and it has at least two letters in one block. A crossing three-cycle together with the two block alternating groups generates all three-cycles by conjugation and multiplication. For instance cycles with two letters on the first side and one on the second yield cycles with two on the second by conjugating one by another.

Thus $G/\ker\chi$ is a central extension of $A_n$ by $C_p$. It splits over every alternating group supported on at most eight letters. Choose a translate of $S$ disjoint from these letters. The character still factors through the action on the translated fibre by invariance. Inside the preimage of the small alternating group the pointwise stabilizer of this fibre surjects by Section 2 and its kernel is killed by $\chi$, giving a section in the central extension.

For clarity, these small splittings suffice by the following presentation. Put $t_i=(i,i+1)$, $1\le i<n$. The elements $x_i=t_1t_i$ present $A_n$ with $x_1=1$ and relations

$$
 (x_i^{-1}x_j)^{m_{ij}}=(x_ix_j^{-1})^{m_{ij}}=1\quad(i\ne j),
$$

where $m_{ij}=3$ for adjacent indices and $2$ otherwise. Indeed in the presented group, simultaneous inversion of generators defines an involutory automorphism. Adjoin an involution $z$ acting in this way. Then $zx_i$ satisfy the adjacent-transposition presentation of $S_n$ and generate the extension, proving the required upper bound on its order. The natural map onto $A_n$ gives equality. Now choose the unique splitting on each six-letter set containing the support of $x_i$ and the letters $1,2$. Uniqueness follows from perfectness and centrality. Two such sets differing in one letter give compatible lifts by restriction from their union. Connectivity by single exchanges makes the lift of $x_i$ independent of the choice. Each relation holds on a common six-letter set, which proves the splitting.

The inverse image of this section in $G$ is a proper subgroup still surjecting, contrary to minimality. This proves the independence claim.

## 4. Assembling an extra automorphism

For each large support choose a single lift of an even completion of $\sigma$ on that support, and use its action on every point above it. For the smaller supports use Section 2. The resulting bijection on points preserves the relevant relations, as we now check.

Pairs on small fibres already have witnesses, as do pairs with the same large support. For different supports with one large, whenever two letters remain outside their union, lift an even completion on the union and use independence to adjust the images of the two points within their fibres.

Only two disjoint $s$-sets remain. The fibres above an $s$-set carry an action of its setwise stabilizer modulo $A(S)$, which is the symmetric group on the set. As there are at most three points above the support, this action on fibres factors through sign. Thus there are plain orbits of fibres, one fibre per support, and at most one orbit corresponding to the two orientations of each set. Indeed the sign action is the ordinary orientation action by the stabilizer description, and each of the two fibres in such an orbit must be a singleton. On these orientations the completion rule is natural transport.

If either fibre is plain, correct the parity of $\sigma$ by a transposition inside its set, then adjust both points by independence. For $M<2B$ every fibre over an $s$-set is plain, proving the binary lower bound. For the stronger undirected lower bound take $s$ odd and $M<4B$. If both points are oriented, exchange the two sets by mutually inverse bijections matching their orientations and fix the remaining letter. This permutation is odd since $s$ is odd. Composing $\sigma$ with it gives an even permutation realizing the required images in reverse order, sufficient for an unordered pair.

The point permutation therefore preserves all relations, yet is outside $G^*$ by its action on the original fibres. This contradiction proves the odd-degree lower bounds.

## 5. Graphs without extra point vertices

Fix an orientation $\lambda$ of $L$. An orientation of a set is a signed ordering modulo the sign rule. On the two orientations of every $s$-set, join orientations carried into one another by a single exchange fixing the intersection. Call these exchange edges. For disjoint supports define the ordered test

$$
 u\wedge v\wedge p=\lambda
$$

where $p$ is the one remaining letter. This adapts the orientation tests of [G, Section 2].

First, the exchange graph alone recovers its supports. For two supports at Johnson distance one, the common neighboring supports either contain the common $(s-1)$-set or lie inside the union. There are respectively $s$ and $s-1$ choices. In the first type, the composition of the two exchanges agrees with direct exchange. In the second it differs by a transposition, since one common letter is removed and reinserted. Hence the two oriented vertices have either $s$ or $s-1$ common neighbors. Distinct vertices on the same support have none. Supports at distance two have only four possible common neighboring supports, and at greater distance none. Thus the relation of having more than four common neighbors recovers the Johnson graph with each vertex replaced by two independent twins.

The twin classes are exactly the pairs over each support. Indeed adjacent supports have different open neighborhoods, and for two sets at distance at least two one can exchange a letter of the first for a letter outside their union without decreasing the distance. The induced automorphism of the Johnson graph comes from a permutation of $L$. To see this, its maximal cliques are stars through an $(s-1)$-set and tops inside an $(s+1)$-set, as follows by examining the common neighbors of an edge. A common neighbor of the first type and one of the second type are nonadjacent. Stars are larger since $n>2s$. Their intersections recover adjacency of $(s-1)$-sets, so descent recovers the letters and incidence recovers every level. Relative to the letter permutation, exchange matchings force a common orientation flip by connectivity.

Use the exchange relation and the ordered test as separate binary relations. The common flip cancels in the test, so the letter permutation must be even. All even permutations and the common flip work. This proves $b(n)\le2B$.

For even $s$ the test is symmetric. Add the test edges to the exchange graph. Exchange edges lie in triangles by the star count. Test edges lie in none. Three disjoint supports are impossible, and two exchanges cannot connect disjoint supports. For a triangle with two test edges, one support would be obtained from another by exchanging a letter with the leftover letter while both are disjoint from the third support. Transport by this transposition reverses the total orientation, so both tests cannot hold. Thus exchange edges remain recognizable, proving $m(n)\le2B$.

Finally use two copies $U,V$ of the oriented sets. Put exchange edges only in $U$. Between copies use the identity matching and all test edges in the order $U,V$. The two degrees differ by the exchange degree $s(n-s)$, so the copies are invariant. For each vertex of $V$ its matched neighbor in $U$ is identifiable. Its support is disjoint from all the other neighbors' supports, whereas those other supports are the $s$-subsets of one $(s+1)$-set and intersect each other. The matching therefore forces the same action on both copies. The test again forces even sign, proving $m(n)\le4B$.

## 6. Even degree lower bound

Let $n=2s$ and $B=\binom{2s}s$. We prove $b(n)\ge 2B$ for all sufficiently large even $n$.

### Supports and independent adjustments

Suppose the full automorphism group of a binary structure on $M<2B$ points surjects onto $A_n$. Again use a minimal subgroup $G$ surjecting under that map, with kernel $K$. Consider both the original fibres and the refined $K$-orbits. The support argument in Section 1 has one change. A proper transitive stabilizer can preserve a partition $J=\{S,S^c\}$ into two halves. Indeed the estimate for imprimitive groups with $\ell\ge3$ still works with $t\ge2$, and the largest-orbit argument works for $a\le s-1$. If all orbits have size at most $s$, either they are two halves or their factorial product is at most $s!(s-1)!$, giving index at least $sB/2$.

The partition stabilizer has index $B/2$, so such a fibre stabilizer has index less than four inside it. It contains

$$
P_J=\operatorname{Alt}(S)\times\operatorname{Alt}(S^c)
$$

by simplicity, using the action on those cosets. This product preserves no other equipartition, since each factor must fix the two blocks separately. The same index argument applies when the two halves are separate orbits. Thus labels are equivariant and are either these partitions or ordinary supports of size at most $s-1$. The latter labels have the same one-fibre lifting property as before. Apply the consistency argument on ordinary supports of size at most $s-3$, since $2(s-3)\le n-5$.

Call all remaining labels large. In total there are at most three points over each partition and at most two over each ordinary large support, by dividing the budget by the corresponding orbit size. We recall why two different labels, at least one large, permit independent kernel adjustments. A proper subdirect image of $K$ on the two fibres gives a common nontrivial quotient of the two images, by taking on each side the quotient by the elements occurring with identity on the other. The large side is solvable, so there is a common nonzero character $\chi:K\to C_p$ for some prime $p$. Conjugation on characters factors through $A_n$. The character is fixed by $P_J$ for a partition label and by the alternating groups on both sides of a large ordinary support. Indeed these groups permute the bounded set of characters factoring through any one of the at most three fibres over the label, so act trivially by simplicity. For a small ordinary support $T$ the character is fixed by $A(T)$ by pointwise lifting.

These groups generate $A_n$. For two distinct partitions the two block systems cross. For an ordinary support $T$ and a partition, the complement of $T$ meets both halves. For different ordinary supports take the larger one as the two blocks, and the complement of the smaller meets both. In each case alternating groups on intersecting sets of size at least three generate the alternating group on the union, as follows by conjugating 3-cycles. For an intersection of just one letter, conjugate a cycle using the shared letter and two letters on one side to replace the shared letter by one on the other side. The new cycle overlaps the first side in two letters, permitting one to adjoin letters one by one. Hence $\chi$ is invariant. The central extension $G/\ker\chi$ splits on every alternating subgroup on at most eight letters. For an ordinary large label translate its support away from those letters and use pointwise lifting. For a partition translate it so the letters lie in one half. The preimage of the alternating group on that half stabilizes the translated fibre and its pointwise stabilizer surjects, since the induced group on at most three points has no such simple quotient. In either case the pointwise stabilizer intersects $K$ inside $\ker\chi$, by invariance and factorization through that translated fibre. The presentation argument above gives a global splitting, contrary to minimality.

### The partition fibres

Fix an odd $\sigma$. Use the small-support bijections from Section 2 on all small ordinary fibres. For each large ordinary support use a single lift agreeing with $\sigma$ there, on all points over it. Two ordinary supports leave two unused letters, so the usual completion and adjustment argument works. On each partition $J$ we will likewise use a single lift sending $J$ to $\sigma J$, ensuring compatibility within the label.

The action of the partition stabilizer on its at most three fibres factors through its quotient by $P_J$, of order four. Hence each fibre is fixed or belongs to a pair exchanged by a character of order two. Such a pair consists of singleton fibres, and globally there is at most one such orbit. If the character just records exchange of halves, these labels are the two individual halves, transported naturally by $\sigma$. For fixed fibres transport is automatic. These choices can be realized over each partition by an even lift, correcting parity inside one half. For two distinct partitions a transposition in a common cell corrects parity while preserving all halves. For a partition and an ordinary support $T$ a transposition in one half outside $T$ does the same. Independent adjustments then realize each required pair of points.

It remains to treat characters nontrivial on permutations preserving both halves. They exist only for even $s$. Indeed modulo $P_J$ the subgroup preserving both halves has order two, with its nonidentity element represented by odd permutations on both sides. For odd $s$ a bijective exchange of halves by $s$ transpositions is odd, so composing it with a transposition on one side gives an even block swap whose square is that nonidentity element. Every character of order two kills the square.

For even $s$ the two possible remaining characters have the following description. Orient either half $U$ and define $C(u)$ on its complement by $u\wedge C(u)=\lambda$. Identify $u$ with $\epsilon C(u)$ for a fixed sign $\epsilon$. Since $C^2=1$, this gives two labels over each partition. The two signs give the two different characters, as an even block swap acts oppositely in the two models, and odd permutations within both halves reverse the label in both. These exhaust the possibilities by the order-four quotient. The action on the orbit is determined by the stabilizer action on one partition, by transporting with even permutations.

Choose any bijection of these two labels over each $J$ to the two over $\sigma J$. This can be achieved by a single even lift there, since both permutations of the pair are available. For an ordinary support $T$ of size at most $s-2$, each half has at least two letters outside $T$. Correct parity outside $T$ and, if needed, reverse the chosen label by transposing two unused letters in each half. For $|T|=s-1$ the ordinary layer consists of plain singletons, since the paired partition layer already costs $B$ and $2\binom{2s}{s-1}>B$. Each half contains two letters on the same side of $T$, so the same corrections preserve $T$ setwise.

For distinct partitions the even permutations preserving both partitions can flip either label independently. If all four intersections of halves have size at least two, transpose two letters in each of two cells in the same row or column. Otherwise choose representatives $U,V$ differing by a single exchange $\tau=(x\ y)$. Transpositions in the two large diagonal cells together reverse both labels. There is also an even permutation $g$ interchanging the two diagonal cells by mutually inverse bijections and exchanging $x,y$, a product of $s$ transpositions. It sends both representatives to their complements and commutes with $\tau$. Write $v=\delta\tau u$ with $\delta=\pm1$. Returning the images to the original representatives gives

$$
\epsilon C(gv)=-\delta\tau\,\epsilon C(gu),
$$

because complementing an orientation anticommutes with an odd relabelling. Thus $g$ reverses the relative sign. Together these permutations give all independent flips. An even map of the underlying partitions to their prescribed images exists by parity correction in a common cell. Composing with these flips realizes the required labels. The independent kernel adjustments proved above finish the pair witnesses.

Finally the resulting permutation lies outside the original group. A refined ordinary support contains its original ordinary support, and cannot refine a partition since its complementary alternating orbit is larger than a half. A refined partition can only refine the same partition or an empty ordinary support, by the orbits of $P_J$. The induced action on original support labels is therefore that of $\sigma$. There is at least one nonempty ordinary label or partition by [G, Lemma 4.1] and the faithfulness argument of Section 1. On either such orbit the natural $S_n$ action is faithful by simplicity of $A_n$ and its trivial centralizer. No even permutation induces the same action. This contradiction proves the lower bound.

## 7. Exact even-degree constructions

Let $n=2s$ and $B=\binom{2s}{s}$. Use the $2B$ oriented $s$-sets. Write $Cu$ for the orientation on the complement specified by $u\wedge Cu=\lambda$. Then $C^2 u=(-1)^s u$ and $\tau Cu=\operatorname{sgn}(\tau)C\tau u$.

For even $s$ use exchange edges and the matching $u$ to $Cu$. The exchange edges are exactly those in triangles, since matching edges have complementary supports and a two-step exchange cannot reach the complement. The exchange graph recovers the Johnson graph as before, now with $s-1$ common neighbors for both orientation choices at distance one. For complementary supports every neighbor of one has distance $s-1>1$ from the other, so they too have distinct open neighborhoods. Its support automorphisms are letter permutations possibly followed by complementation. Indeed at the middle level stars and tops have equal sizes, but two distinct stars sharing a vertex meet in just one vertex, while a star and a top meet in zero or two. The intersection-in-one graph of maximal cliques has two connected components, the stars and the tops. Complementation interchanges them, and a star-preserving action descends to the preceding level as in Section 5.

Complementation cannot lift to the exchange graph. An exchange triangle of supports through a common core has two triangles above it, whereas a triangle inside a common top has none, by the sign comparison in Section 5. Complementation exchanges the types. Thus only letter permutations with a possible common orientation flip survive. The matching forces even sign and the full group is $A_n\times C_2$.

### Odd half size

Group the vertices by their underlying unordered bipartition $P$ into halves. Each block consists of a four-cycle under $C$. Two partitions are adjacent if one is obtained from the other by a single exchange. For adjacent $P,Q$ there is a unique transposition $\tau$ taking $P$ to $Q$, since $s$ is large. The two neighbors of $u$ over $Q$, for $u$ over $P$, are

$$
\tau u,\qquad C\tau u.
$$

Use no other edges. This is symmetric since $\tau C = C^{-1}\tau$ and $C\tau C\tau=1$. Even permutations and the common sign reversal are automorphisms.

We recover the blocks intrinsically. Vertices $u,Cu$ have one common neighbor over each adjacent block, hence $s^2$ in total. The opposite vertices $u,-u$ have none. Distinct blocks have at most $2s$ common neighboring blocks for large $s$. Indeed fix one half of the first. For a common neighbor its unique half at distance one from the first must be adjacent to a half of the second at distance at most two from the first. At most one such second half exists. Now the Johnson common-neighbor count gives $2s-2$ or four, or there are none. Consequently vertices of different blocks have at most $4s$ common neighbors. The relation of having more than $4s$ common neighbors recovers exactly the separate four-cycles.

Every automorphism on the resulting partition graph is a letter permutation. In fact its maximal cliques are indexed by $(s-1)$-sets $R$, each clique consisting of partitions with a half containing $R$. To check this, lift a clique by fixing a half of one member and lifting the others at distance one from it. Mutual distances at most two imply distance one for distinct adjacent lifts, since complementary distance $s-1$ is too large. Thus we get a Johnson star or top for a maximal clique, and complementary lifts of tops give stars. Every star projects to a maximal clique by the same lifting argument. Two distinct indexing sets give one common partition when they differ by one exchange, two when disjoint, and none otherwise. Indeed they must lie in the same half or in opposite halves, with two remaining letters to distribute in the latter case. Hence intersections of size one recover the Johnson graph below the middle level. This recovers the letters by Section 5, and the cliques through each partition determine its two halves.

Let a graph automorphism induce the letter permutation $\sigma$. In a block based at $u$ use coordinates $C^a u$ modulo four, and base the image at $\sigma u$. The action has form $a\mapsto \epsilon_P a+t_P$ with $\epsilon_P=\pm1$ because the four-cycle was recovered. For an adjacent block base it at $\tau u$ and its image at $\sigma\tau u$. The edge rule is $a+b\in\{0,1\}$ modulo four, also in the image coordinates. Varying $a$ with $b=-a$ forces the signs equal. Connectivity gives a single sign $\epsilon$. The edge rule now forces

$$
t_P+t_Q=0\quad(\epsilon=1),\qquad
t_P+t_Q=1\quad(\epsilon=-1)
\pmod 4
$$

in these compatible bases. The parity of $t_P$ is independent of the choice of base, since changing the base by $C^c$ changes the offset by $(\epsilon-\operatorname{sgn}\sigma)c$. A negative sign would therefore two-color the partition graph, which has triangles. For positive sign the zero sum shows that exchange edges go to exchange edges.

The exchange-graph argument for even half size used only the star and top counts and holds here too. Hence the automorphism is natural letter transport with a possible common flip. Its letter permutation must be $\sigma$ since the action on partitions is faithful. Its sign on each four-cycle is $\operatorname{sgn}\sigma$, so $\sigma$ is even. Thus again the full group is $A_n\times C_2$, proving the upper bound with no auxiliary vertices.

## 8. Odd-order kernels force the full exponential scale

The second question in [G, Questions] asks whether the central binomial scale survives for odd-order kernels. We prove that the minimum order in that case is $\Theta(2^n)$. More precisely, for all sufficiently large $n$ a binary structure with such a quotient has at least $2^{n-2}$ points. The upper bound uses graphs with trivial kernel. For the earlier trivial-kernel lower bound see the discussion of Liebeck in [G].

### A missing layer

Suppose $M<2^{n-2}$. Use $G^*,G,K$ as in Section 3 and suppose $\ker(\pi:G^*\to A_n)$ has odd order. Put $s=\lfloor n/2\rfloor$. For both groups the same support descriptions apply, with ordinary labels of size strictly less than $n/2$ and, for even $n$, unordered partitions into halves. Here are the checks at this larger budget.

* The transitive estimates with three or more blocks and the primitive estimate still exceed the budget. For a largest orbit of size $h=n-a>n/2$ with $a>0$, a projection missing $\operatorname{Alt}(h)$ would give index at least a constant times $2^n\binom na 2^{-a}/\sqrt n$. The minimum of the binomial factor times $2^{-a}$ on $1\le a\le s$ is at least $n/2$ for large $n$, by the endpoint argument. The intransitive estimates without a majority orbit, apart from two equal halves, also exceed the budget since $sB$ has order $\sqrt n\,2^n$.
* For an equal partition the relative index inside its stabilizer is $O(\sqrt n)$, less than $s$. Both alternating factors therefore act trivially on those cosets by simplicity and order, giving the same partition label as before. The one-fibre argument on ordinary supports uses exactly $M<2^{n-2}$.

Among sizes

$$
s-\lfloor 2\sqrt n\rfloor\le k\le s-3
$$

some $k$ is absent from the ordinary supports of the refined fibres. Indeed the sum of the binomial coefficients on this interval exceeds $2^{n-2}$. For a fair binomial variable of variance $n/4$, the probability outside distance $2\sqrt n$ of its mean is at most $1/16$ by Chebyshev. Symmetry gives the assertion since the bounded number of omitted central terms has total probability $O(1/\sqrt n)$. Each present size costs at least its binomial coefficient.

Call ordinary supports smaller than $k$ small, and all other labels large. Each large label has $O(\sqrt n)$ points above it. This follows from the central binomial estimate and the fact that moving at most $2\sqrt n+2$ steps away from the middle reduces a binomial coefficient by a bounded factor, by multiplying consecutive ratios $1-O(1/\sqrt n)$. For partitions use the orbit size $B/2$.

### Independence at this budget

The minimal choice of $G$ implies that $K$ is nilpotent. Indeed for every Sylow subgroup $D$ of $K$, conjugacy in $K$ and normality of $K$ give $G=K N_G(D)$. Minimality gives $G=N_G(D)$, so every Sylow subgroup of $K$ is normal.

For different labels with one large, the joint images of $K$ on any two fibres are independent as before. To detail the two changes, a common nontrivial quotient is now nilpotent and still gives a common nonzero character to $C_p$. Moreover the alternating groups on both blocks of a large label lift fixing **all points above that label** pointwise. For each factor take its inverse image in $G$. The pointwise kernel on these points maps onto the factor, since otherwise the image on $O(\sqrt n)$ points would have a quotient isomorphic to an alternating group on $n/2-O(\sqrt n)$ or more letters. This is impossible by order. Hence those factors fix the character, with no need to bound the number of characters. For a small label use the one-fibre lifting argument. The generation, local splitting and presentation proofs of Sections 3 and 6 now apply unchanged, contradicting minimality.

### Simultaneous reversal

For each large label choose a transposition in each of its two blocks and lift their product, using one lift for all points with this label. On small labels act identically. Call this bijection $u$. Its action on the refined fibres above any large label is independent of the two transpositions, since the block alternating groups act trivially there. It has square one on the set of fibres.

The bijection preserves every binary relation. Within one large label the chosen group element witnesses this. For a large label against a small support $T$, both blocks have at least two letters outside $T$ by the missing size. Choose both transpositions there. For two different large labels the four cells of the two bipartitions have a diagonal or an antidiagonal both of whose cells have size at least two. Indeed every row and column has size at least four, so each contains such a cell and there is a matching. Use one transposition in each matched cell. These choices give the desired fibre images in both labels. In each mixed case independent kernel corrections realize the specified points. Hence $u\in G^*$.

This element fixes every original support label. For small fibres this follows from the identity action. For a large label the alternating groups on its blocks fix the refined fibre, hence its containing original fibre. Thus any original ordinary support is a union of blocks, and an original equal partition must be the same partition, since the two simple factors cannot permute two halves nontrivially. The chosen double transposition preserves all these possibilities. As in Section 6, at least one original orbit of labels is nontrivial and the alternating action on it is faithful. Consequently $u$ belongs to the original odd-order kernel. Its induced permutation on the refined fibres has order dividing two, so it is the identity.

### The resulting odd action

Above every large ordinary support, its stabilizer in $A_n$ now fixes every fibre. Indeed the block alternating groups and one double transposition generate this stabilizer. Over a large partition the same conclusion holds for the subgroup preserving both halves individually.

Choose an odd $\sigma$. On small supports use Section 2 with $d=k-1$. On each large label take one lift of $\sigma$ corrected to even by a transposition inside one block. On fibre indices it does not matter which block or transposition is used, by the preceding paragraph. For two different large labels correct instead in a common cell of size at least two. Against a small support correct outside that support in a block. Independent kernel corrections realize all the prescribed pairs. Within one label a single chosen lift suffices. Thus the permutation lies in $G^*$, yet on original labels it acts as $\sigma$. Indeed large labels refine only the original labels described above, and small supports refine ordinary supports contained in them. Faithfulness of the symmetric action on any nontrivial orbit of original labels gives the contradiction.

### An upper bound with trivial kernel

For completeness, use two differently colored copies of the letters with an identity matching. For each size from two to $n-1$ take both orientations of each subset, colored by size, and join them to their constituent letters in the first copy. For size two join an ordered pair also to its first letter in the second copy. Between successive oriented sizes join an oriented set to every one-letter deletion with its induced orientation, obtained by moving the deleted letter to the front with its sign and then removing it. Finally divide the top color into two according to the sign of the orientation followed by the missing letter relative to $\lambda$.

The letter permutation determines every ordered pair and then every higher orientation by the deletion edges. The final colors permit exactly the even letter permutations, all of which act. Remove colors by adding one anchor adjacent to the members of each color and giving the anchors single pendant paths of distinct lengths from one to the number of colors. Before attaching paths every vertex has degree at least two. Iterated leaf removal therefore recovers that core, and the attached paths identify and fix the anchors without introducing new automorphisms. This costs $O(n^2)$ extra vertices on top of $O(2^n)$, proving the asserted order.

These are informal research proofs for independent review. The lower bounds use the consistency and unaffected-stabilizer results specified in Sections 1 and 2.
