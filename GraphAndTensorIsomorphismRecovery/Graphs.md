# Graph isomorphism through a large subset orbit or a single order comparison

Fix constants $0<\varepsilon\le1$, $0<\eta<1$ and $0<\delta<\min(\varepsilon,\eta)$. For a graph $F$ write $a(F)=|\operatorname{Aut}(F)|$. All graphs are finite, simple and undirected. A module is a vertex subset to which every outside vertex is either completely adjacent or completely nonadjacent. A graph of order at least four is **modular-prime** if every proper module has size at most one.

Let $\mathcal C$ consist of graphs on $N$ vertices satisfying **all** the following requirements.

* The graph is modular-prime, regular of degree $D\ge N-1-N^\eta$ and has diameter two.
* Its vertex connectivity equals $D\ge3$, and its complement has vertex connectivity at least $N^\delta$.
* Every vertex orbit has size at least $N^{1-\eta}$. Every nonidentity automorphism moves at least $N^\delta$ vertices.

## 1. One-sided and two-sided statements

The following two equivalences use the same graph class. On a promise, UP requires exactly one accepting path on yes instances and none on no instances. No claim is needed outside the promise.

**Theorem A.** $\mathrm{GI}\in\mathsf{UP}$ if and only if the following problem is in promise UP. Given $F\in\mathcal C$ and a marked subset $S$, distinguish

$$
\begin{array}{ll}
\text{yes} & |\operatorname{Orb}_{\operatorname{Aut}(F)}(S)|\ge 2^{N^{1-\varepsilon}},\\
\text{no} & |\operatorname{Orb}_{\operatorname{Aut}(F)}(S)|=1.
\end{array}
$$

The orbit size is the index of the **setwise** stabilizer. The equivalence holds even with $N/3\le |S|\le N/2$. In the reduction the only two possible indices are $1$ and $2^k$ for a prescribed polynomially bounded $k$.

**Theorem B.** The following conditions are equivalent.

1. $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$.
2. On arbitrary graphs the exact automorphism order, strong generators and the least isomorphism between two inputs or a failure symbol are computable in total $\mathsf{FUP}$.
3. On equal-order, equal-degree pairs $F_+,F_-\in\mathcal C$, the question $a(F_+)>a(F_-)$ is in promise **UP** when
   $$\left|\log_2 a(F_+)-\log_2 a(F_-)\right|\ge N^{1-\varepsilon}.$$
4. There is a uniform unambiguous polynomial-time integer score on $\mathcal C$ with
   $$|s(F)-\log_2 a(F)-b_{N,D}|\le C N^{1-\varepsilon}$$
   for a fixed constant $C$ and some offsets $b_{N,D}$ common to each order and degree. No algorithm for the offsets is needed.

Condition 3 remains equivalent even when the graphs are on the **same vertex set** and their edge symmetric difference consists of **vertex-disjoint alternating four-cycles** and isolated vertices. Thus the two graphs can be required to differ by simultaneous disjoint degree-preserving switches. A one-sided multiplicative upper estimate within $2^{N^{1-\varepsilon}}$ implies condition 4 by taking the integer part of its logarithm. Both comparison orientations in condition 3 are promised inputs. Reversing a pair supplies the other answer, whereas the marked subset problem of Theorem A has just one orientation. We do not infer a two-sided complexity bound from $\mathrm{GI}\in\mathsf{UP}$ alone.

The classical counting reduction is due to [Mathon](https://doi.org/10.1016/0020-0190(79)90004-8). See [Booth and Colbourn](https://cs.uwaterloo.ca/research/tr/1977/CS-77-04.pdf) for earlier regular graph reductions and [Köbler, Schöning and Torán](https://doi.org/10.1007/978-1-4612-0333-9) for the structural complexity of isomorphism. We use the degree completion and tagged paths of [Local bijections, coupling of subtrees and recovery of exact group orders](../IsomorphismOrdersAndOrbitCharacters/Local.md). The repeated tests below are connected before taking complements. This is important since a disconnected graph with a nonsingleton component has a proper module, which survives complementation.

## 2. Two transformations

### Degree completion

Let $B$ be connected and choose an odd $r\ge9$ with $r\ge\Delta(B)+2$. From $K_{r+2}$ delete the edges of a two-edge path and, on the remaining $r-1$ vertices, a perfect matching. Write $P$ for the resulting graph and $z$ for the center of the deleted path. Its degree is $r-1$ and all other degrees are $r$. Every edge lies in a triangle by the minimum degree bound. The two endpoints of the deleted path can be exchanged. The remaining vertices, apart from $z$, admit precisely the permutations of the matched pairs and independent flips. Thus

$$
a(P)=2^{(r+1)/2}\left(\frac{r-1}{2}\right)!.
$$

For each $v\in B$ add $b_v=r-\deg_B(v)$ fresh copies of $P$, attaching each by one edge from $v$ to its copy of $z$. The graph $R(B)$ is connected and $r$-regular. Exactly the original vertices are incident with at least two bridges. Hence every automorphism restricts to one of $B$, every such automorphism extends, and with $b=\sum_v b_v$ we have

$$
|R(B)|=|B|+(r+2)b,\qquad
a(R(B))=a(B)\,a(P)^b\prod_v b_v!.
$$

Here and below $|B|$ denotes the number of vertices of a graph. The multiplier depends only on the degree multiset and $r$. A marked subset of old vertices has exactly the same orbit size after degree completion.

### A Cartesian product and its complement

Let $X$ be a connected $r$-regular graph on $m$ vertices. Take $t\ge r+7$, put $Z=\overline{C_t}$ for the complement of a cycle, write $Y=X\square Z$ and put $F=\overline Y$, $N=mt$, $d=r+t-3$. In $Y$ the fibers over vertices of $X$ are copies of $Z$. Between fibers over adjacent vertices the edges form a matching of equal labels, and all other fiber pairs are nonadjacent.

**Lemma.** For $r\ge 2$ and $N>2d+2$, the graph $F$ is modular-prime of degree and vertex connectivity $D=N-1-d$, has diameter two and has exactly the automorphism group $\operatorname{Aut}(X)\times\operatorname{Aut}(C_t)$. The complement has connectivity at least $t-3$. For $m\ge4$ every nonidentity automorphism moves at least $2t$ vertices.

**Proof.** For modular primeness work in $Y$, since complementation preserves modules. If a module contains two vertices of one fiber, each of their matched neighbors in every adjacent fiber distinguishes them and so belongs to the module. Connectivity propagates both labels everywhere. Any point outside the module adjacent to a member in its own fiber would distinguish that member from at least one of the two labels in a different fiber. Since each fiber is connected, the module is all vertices. Otherwise, if the module meets two fibers, choose one member in each. The $t-3$ neighbors of the first member within its fiber are outside the module. At most one sees the second, a contradiction.

An edge within a fiber has at least $t-6$ common neighbors, since the endpoints exclude at most four other points of the cycle. An edge changing the base vertex has at most $r-1$ common neighbors, all within a single label. Thus the within-fiber edges and their connected components are intrinsic. A permutation of fibers must preserve $X$ and the label permutations agree across every matching, hence globally. This proves the group assertion, including the converse. A nontrivial base permutation moves at least two whole fibers. A nontrivial label permutation alone moves at least $t-2$ points per fiber, since a cycle symmetry is a rotation or reflection. In particular a vertex orbit has size $t$ times the corresponding base orbit. Marking whole fibers over a set in $X$ leaves its set orbit size unchanged.

Deleting fewer than $t-3$ vertices from $Y$ leaves every fiber connected and nonempty and at least one edge of every intervening matching. Indeed, a disconnected induced subgraph of $Z$ would give a complete bipartite subgraph spanning those points in $C_t$. A cycle of length greater than four has no such subgraph on four or more vertices. For $F$, the degree exceeds $N/2$, giving diameter two. If deleting vertices disconnects $F$, the remaining vertices partition into two nonempty sets $A,B$ with every cross pair adjacent in $Y$. We claim $|A|+|B|\le d+1$. For a singleton side this follows by degree. Suppose both sides have at least two members. If one side has two in a common fiber, their common neighbors lie in that fiber, forcing the opposite side and then both sides into it. Otherwise each side uses distinct fibers. Two points in distinct fibers have at most $r$ common neighbors if their labels agree, and at most two if their labels differ. Thus $|A|+|B|\le 2r\le d+1$. This proves the claimed bound. At least $N-d-1$ vertices must therefore have been deleted, and deleting the neighbors of one point attains it. $\square$

For comparison, a factorial power formula is available if only simultaneous regularity, 3-connectivity and modular primeness are required. For connected $H$ take $R=R(H)$ with $r$ as above, $k\ge2$, and $X=\overline{R^{\sqcup k}}$. Write $m=|X|$. In $X\square K_3$ each within-fiber edge lies in exactly one triangle. Each edge changing the base vertex lies in at least $m-2-2r>1$ triangles by the common-neighbor bound in $X$ (already $|R|\ge 1+2(r+2)$). Thus the fibers are intrinsic again. The module argument applies to the triangle fibers as well, since they are connected and have internal degree two. Deleting fewer than three vertices preserves connectivity of every triangle fiber and leaves an edge of every matching. Consequently this single regular, 3-connected, modular-prime graph has order $3k|R|$ and automorphism order

$$
6\,k!\left(\frac{a(R)}{a(H)}\right)^k a(H)^k.
$$

In particular, for an upper estimate $U$ and $\rho=U(H)/a(H)>1$, replacing $a(H)$ by $U(H)$ on the right overestimates the true order by $\rho^k$. Any estimate on the resulting graphs whose logarithmic error is $o(k)$ is eventually strictly smaller than that replacement. This holds also for nonintegral estimates. Only $\rho>1$ is needed.


## 3. Gap amplification with connected repetitions

Take two graphs $G,H$ on $n\ge13$ vertices with equal degree multisets, handling the other cases directly. For a tag $j\in\{2,3,4,5,6,7\}$ and $L=G$ or $H$, take a copy of $L$, a path on $n+1$ vertices, and an apex adjacent to all of $L$ and just the $j$th vertex of the path. Call this graph $T_j(L)$. The apex is its unique vertex of degree $n+1$. Removing it identifies the path by size. The six positions are in distinct orbits of path reversal, and none is fixed by reversal. It follows that

$$
T_i(L)\simeq T_j(L')\quad\Longleftrightarrow\quad i=j,\ L\simeq L',
\qquad a(T_j(L))=a(L).
$$

Form a cycle of length $k\ge5$, attaching the same list of fresh tagged graphs at every cycle vertex by one edge to each apex. Use lists of either two or six entries. All apices now have degree $n+2$, larger than all other degrees. Exactly the cycle vertices have at least two apex neighbors. Thus an automorphism permutes the cycle dihedrally and acts at each site by any permutation of isomorphic entries and any compatible internal maps. Conversely each such choice works. The order is $2k$ times the $k$th power of the order contributed at one site.

For the comparison, use the following lists, where $(j,L)$ denotes $T_j(L)$.

$$
\begin{aligned}
B_+:\quad &(2,G),(2,H),(3,G),(3,H),(6,G),(7,G),\\
B_-:\quad &(2,G),(4,H),(3,G),(5,H),(6,G),(6,G).
\end{aligned}
$$

Write $e=1$ if $G\simeq H$ and $e=0$ otherwise. Internal factors agree on both sides. The first list has two possible exchanges, each allowed exactly for $e=1$. The second has one unconditional exchange. Consequently

$$
\frac{a(B_+)}{a(B_-)}=2^{k(2e-1)}.
$$

All tags are interior, so both graphs have identical degree multisets. Complete degrees with the same least odd $r\ge n+4$, then apply the product and complement with a common $t$. The resulting graphs $F_+,F_-$ have identical order and degree, and the ratio remains **exactly** $2^{k(2e-1)}$.

**Disjoint switches.** Use identical vertex names for corresponding copies. Every changed tag moves one edge from an apex $a$ and the old path point $u$ to the same apex and the new path point $v$. In the first completion there is one more branch at $v$ than needed in the second. Move this branch with center $z$ from $v$ to $u$, using the same vertex names on all other branches. Thus the only change for this entry replaces $au,vz$ by $av,uz$. All four vertices are distinct and the changed entries have disjoint vertex sets. The Cartesian product copies these switches separately for each label. Complementation reverses the two sides of every switch. This verifies the additional restriction in condition 3. In particular every vertex loses at most one neighbor and gains at most one. Only $12kt$ vertices are incident with changes, a fraction $O(n^{-3})$ of all vertices. Indeed even the path vertices alone require $\Omega(kn^2)$ branches of order $\Omega(n)$ before taking the product.

For the marked subset use instead the list $(2,G),(2,H)$ and mark the first apex at every site. The independent exchanges give orbit size $2^{ke}$. Keep the marked old vertices at degree completion and then take their full fibers. The size of their orbit is unchanged. One can equally mark the entire first attached graph at each site and all the degree-completion branches attached to its vertices. This realizes the same orbit with $N/3\le |S|\le N/2$. Indeed, the two completed attachments at a site have equal size by the degree-multiset test. Each contains at least $(2n+2)(1+2(r+2))$ vertices. The remaining cycle vertex with its branches contributes at most $1+r(r+2)$ vertices, less than either attachment since $r\le n+5$. Taking full fibers preserves these fractions.

### Sizes and symmetries

The completed graph $X$ has $m$ vertices with $k\le m\le C_0 k n^3$ for an absolute $C_0$. Every vertex orbit has at least $k$ elements by rotation, extended to the identical decorations and their copies of the degree-completion branches. In fact the rotation can be chosen to have every cycle of length $k$. The product action multiplies these vertex orbit sizes by $t$.

Choose a fixed rational $\theta$ with $\delta<\theta<\min(\eta,\varepsilon)$ and set

$$
t=\lceil k^{\theta/(1-\theta)}\rceil.
$$

Take $k$ a sufficiently large fixed polynomial in $n$. Indeed

$$
k^{1/(1-\theta)}\le N\le 2C_0 n^3 k^{1/(1-\theta)}.
$$

Since $\delta<\theta<\varepsilon$, increasing the fixed polynomial degree ensures $t-3\ge N^\delta$ and $k>(2C+1)N^{1-\varepsilon}$ for any desired fixed $C\ge1$. Since $\theta<\eta$, we can also require $t\ge r+7$, $r+t-3\le N^\eta$, $N>2d+2$, $N-1-d\ge3$ and $C_0 n^3\le N^\eta$. The last condition gives $kt\ge N^{1-\eta}$. The product lemma proves all remaining class requirements. The choice of the complement of the cycle instead of a complete graph in the large fibers prevents an individual label transposition from having small motion.


### Finishing Theorems A and B

A UP machine for the large subset orbit problem decides unrestricted GI on the marked construction. For the converse, a subset has a nontrivial orbit if and only if some marked vertex can be carried to some unmarked vertex. This is a disjunction of polynomially many GI tests with a designated vertex, encoded by a distinct color. No general closure of UP under disjunction is required.

Here is the standard GI disjunction construction. Use colored connected encodings $\langle A,B\rangle$ of ordered pairs by tagging each old color by its side and joining a uniquely colored new apex to all old vertices. To combine the tests $A\simeq A'$ and $B\simeq B'$, compare

$$
\langle A,B\rangle\sqcup\langle A',B'\rangle
\quad\text{and}\quad
\langle A',B\rangle\sqcup\langle A,B'\rangle .
$$

The two possible component matchings give exactly the desired disjunction. A balanced binary tree, padding with false tests if needed, keeps the size polynomial since each level increases total size by a constant factor at most. An empty disjunction rejects. Encode all colors only at the end by attaching $(i+1)(h+1)$ leaves to every vertex of color $i$, for $h$ old vertices and common color indices starting at zero. Original degrees are now at least $h+1$ and distinct colors have disjoint degree ranges. The two old orders may be assumed equal, since unequal ones reject. This proves Theorem A.

For Theorem B, a verifier for condition 3 gives GI by using $(F_+,F_-)$ and nonisomorphism by using $(F_-,F_+)$. Under condition 4 the sign of the score difference agrees with the true order comparison since $k>2CN^{1-\varepsilon}$. Each call has a unique accepting path. Splitting the final output bit gives both UP verifiers.

Conversely given GI and its complement in UP, guess the truth bit and run its verifier to obtain a unique accepting answer. A deterministic computation making polynomially many adaptive calls retains this property by simulating each and rejecting immediately on any failed call. Prescribed point images can be imposed by fresh colors, preserving any old colors as part of each new color. For the automorphism group, fix the first $i-1$ vertices in turn and test every possible image of vertex $i$. For every feasible image, greedily choose the least remaining images that preserve feasibility. The resulting transversals at all levels form strong generators by successively undoing the point images. Multiplying the numbers of feasible images gives the order. Greedy completion also finds the least isomorphism or detects failure. This yields condition 2, and exact order gives conditions 3 and 4. These arguments establish the equivalences without a general UP or coUP upper bound.

### A one-sided certificate of group equality with a large gap

The same construction gives another equivalent condition for Theorem B. Given $F\in\mathcal C$ and generators of $J\le\operatorname{Aut}(F)$, suppose a promise UP verifier accepts when **$J$ is the full group** and rejects when

$$
[\operatorname{Aut}(F):J]\ge 2^{N^{1-\varepsilon}}.
$$

Even this condition, with no requirements between the extremes, suffices for Theorem B. One may further promise that **each vertex orbit under $J$ itself** has size at least $N^{1-\eta}$. Conversely exact order in $\mathsf{FUP}$ gives such a test by computing $|J|$ deterministically from its generators. For the group algorithms and canonical tables used here see [the earlier counting argument](../IsomorphismOrdersAndOrbitCharacters/Classes.md).

**Proof.** First amplify any proposed subgroup $H\le\operatorname{Aut}(G)$ on a graph with $n\ge13$ vertices. Take the cycle construction with **one** tagged copy $(2,G)$ per site. The cycle is still identifiable. On deleting all the degree-$(n+2)$ apices its component is the unique component of size $k$, since we choose $k>n+1$. Thus the base automorphism group has order $2k\,a(G)^k$ and the independent copies of $H$ together with the full dihedral action give a subgroup of index $[\operatorname{Aut}(G):H]^k$. Generate it by acting on the old graph vertices in the respective copies and rotating and reflecting the sites with fixed identifications.

As a separate consequence, applying this same one-entry construction to two inputs with identical degree multisets yields a direct isomorphism reduction into $\mathcal C$. Isomorphisms between the products recover the fibers by triangle counts, the old vertices by bridges, the cycle by its size after apex deletion, and then the tagged graphs. Conversely each original isomorphism extends. Thus restricting ordinary GI to $\mathcal C$ itself also preserves the one-sided UP question.

Take the full preimage of this subgroup under degree completion. Generators are explicit. Lift each generator by mapping the attached copies to the copies of the corresponding vertex in order, and add permutations of identical branches and the internal generators from the deleted matching and path. This generates the full preimage since it includes the kernel. On the product adjoin all cycle symmetries of the label factor. Both operations preserve the subgroup index. The size and orbit bounds of Section 3 are unchanged. The subgroup itself still contains the site rotations lifted with identical decorations and the full label action, hence has vertex orbits of size at least $kt$. We obtain a generated subgroup $J$ of the new graph with

$$
[\operatorname{Aut}(F):J]=[\operatorname{Aut}(G):H]^k.
$$

Every proper $H$ therefore lands in the promised rejection region, without needing to recognize how far $H$ is from the full group.

Now guess the canonical table for a subgroup $H$ of the original graph. In a fixed vertex order the entry $(i,j)$ must be the least permutation in the group fixing the first $i-1$ vertices and mapping $i$ to $j$, or a blank for impossibility. Check each listed permutation preserves $G$. Compute the group generated by the entries and verify that its table agrees exactly with the guessed one. This is deterministic polynomial time by successively imposing point images on permutation cosets. Each subgroup has exactly one valid table since the entries generate by successively undoing point images. Apply the amplified promise test to this subgroup. Only the full table survives and it has a unique accepting continuation. Thus the full group and its order are in $\mathsf{FUP}$, treating smaller graphs directly.

For completeness exact order decides GI. Add one universal vertex to each graph to make connected graphs $G',H'$. This reflects isomorphism since universal vertices are interchangeable. The order of the disjoint union divided by $a(G')a(H')$ is two on isomorphic inputs and one otherwise. This proves the additional equivalence.

**The reverse polarity.** Assuming just $\mathrm{GI}\in\mathsf{UP}$, strict containment of an explicitly generated subgroup in the automorphism group has a UP test, even without a gap. Compute the successive point orbits for the proposed subgroup. The subgroup is proper precisely when some corresponding orbit of the full group contains a point outside the known orbit, since the products of orbit sizes are the two orders. Each possible missing image is a colored GI test. The disjunction construction in Theorem A combines these into one instance. This proves a sufficient condition in this direction without presuming that UP is closed under complementation.

## 4. Disjoint-union closure suffices for disconnected inputs

The next result concerns an arbitrary family $\mathcal A$ of graphs, possibly with fixed color names. Suppose one uniform total unambiguous polynomial-time procedure on the family gives a multiplicative upper bound $u$ for $a$ with

$$
1\le u(F)/a(F)\le 2^{C |F|^{1-\varepsilon}}.
$$

Alternatively one can use the scores of Theorem B with an unknown common offset depending only on the number of vertices. Suppose $\mathcal A$ is closed under disjoint union, keeping color names.

**Theorem C.** On this family isomorphism is in $\mathsf{UP}\cap\mathsf{coUP}$ in the promise sense, without requiring closure under taking components. If arbitrary vertex individualizations are also available with the same hypotheses, exact order, strong generators and the least transporter or failure are in $\mathsf{FUP}$ on the family.

**Proof.** For two graphs $G,H$ on $n\ge1$ vertices, write $g_j,h_j$ for their multiplicities of the various connected types in their union. There is no need to compute these types. Compare the three orders through

$$
R=\frac{a(G^{\sqcup 2k})a(H^{\sqcup 2k})}{a((G\sqcup H)^{\sqcup k})^2}
=\prod_j\frac{(2kg_j)!(2kh_j)!}{(k(g_j+h_j))!^2}.
$$

The internal orders cancel by independent actions on components. With $s=k(g_j+h_j)$ and $b=k|g_j-h_j|$ the factor is

$$
\prod_{i=1}^b\frac{s+i}{s-b+i}.
$$

It is one for $b=0$. Otherwise $b\ge k$, $s\le 2kn$, and every term is at least $1+b/s\ge1+1/(2n)$. By the binomial theorem $(1+1/(2n))^{2n}\ge2$. Consequently $\log_2 R=0$ for isomorphic inputs and $\log_2 R\ge k/(2n)$ otherwise. The three score arguments have equal order $2kn$, so any common size offset cancels. Their combined error is at most $4C'(2kn)^{1-\varepsilon}$ with $C'$ absorbing any integer rounding. Choose polynomial $k$ so this is strictly less than $k/(4n)$, possible since it suffices to have $k^\varepsilon>16 C' n(2n)^{1-\varepsilon}$. Comparing with $k/(4n)$ decides the question. The point-image argument above gives the additional conclusions under individualization. $\square$


### Uniform decomposition bounds

For a polynomial-size rooted decomposition let $a_u$ be the true subtree order and $b_u$ the order of the local bag. Write

$$
a_u=\gamma_u b_u\prod_{v\text{ child of }u} a_v
$$

with a positive rational $\gamma_u$ accounting for gluing and permutations of bags. Given upper estimates $c_u\ge\gamma_u$ and $l_u\ge b_u$, the product $U=\prod_u c_u l_u$ obeys

$$
\frac{U}{a_{\rm root}}=\prod_u\frac{c_u}{\gamma_u}\prod_u\frac{l_u}{b_u}.
$$

This is immediate by cancellation. If a **single uniform** $\mathsf{FUP}$ procedure produces the tree and polynomial-bit estimates and the product on the right is at most $2^{O(n^{1-\varepsilon})}$ throughout a union-closed family, Theorem C applies. The estimates are rational, so the logarithmic score can be obtained by binary length and a shift comparison. Exact local orders eliminate the second product but give no bound on the first. It suffices for exact local orders to have local colored decision with individualization and both answers unambiguous, by the same point-image reduction.

For unrestricted GI the existence of such a uniform procedure on $\mathcal C$ alone is equivalent to $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$. Here use Theorem B directly, without any union closure of $\mathcal C$. The reverse direction uses one bag with exact order and coupling one. The equivalence also holds on every larger class, in particular on all 3-connected regular graphs or all 3-connected modular-prime graphs. Existence of an algorithm separately for each finite graph would instead permit its order to be hardwired and would not establish the equivalence. Allowing the one-bag tree makes this an equivalence for estimation, without any guarantee of an informative decomposition.

## 5. Exact gluing with missing edges and unordered windows

The setting is motivated by [Chen and Li](https://arxiv.org/abs/2612.35979) and [Hajiaghayi and JafariRaviz](https://arxiv.org/abs/2611.01399). We state the local hypotheses explicitly. We use the elementary permutation group operations and orbit searches described in [the local bijection argument](../IsomorphismOrdersAndOrbitCharacters/Local.md), including polynomial-time pointwise stabilizers, order, membership and lifts of prescribed point images.

Let $W_1,\ldots,W_m$ be a cover of the vertices of $G$ by distinct windows. The local graph on $W_i$ is induced. Color each vertex by the **full** set of indices of windows containing it, together with any original color. Write $A_i$ for the local automorphism group before adding the index colors and $L_i$ for the resulting subgroup. Put $s_i=[A_i:L_i]$. Write $U_i$ for the union of the first $i$ windows, and $B_i=U_{i-1}\cap W_i$ with $U_0=\varnothing$.

Let $H_i$ be the group on $U_i$ satisfying just the first $i$ local constraints, with all index colors. This is the group of compatible prefix maps. In general it is neither the projection of the final group nor the group preserving every edge induced on $U_i$. For example take windows $\{a,b\},\{c,d\},\{a,b,c,d\}$ and the single edge $ac$. After the first two windows the swap of $a,b$ is still allowed. Even edge coverage at the final step does not make the prefix an induced-graph problem.

Set $H_0=1$ and define

$$
P_i=H_{i-1}|_{B_i},\quad Q_i=L_i|_{B_i},\quad
c_i=|Q_i|,\quad z_i=[P_i:P_i\cap Q_i].
$$

The full index colors guarantee these restriction actions exist. Let $E_*$ be the set of edges contained in no window and put $w=|\operatorname{Orb}_{H_m}(E_*)|$. Assume the unordered cover is invariant under the automorphism group, and let $I$ be the image of that group on the indices.

**Theorem D.** The order is exactly

$$
a(G)=\frac{|I|}{w}\prod_{i=1}^m \frac{|A_i|}{s_i c_i z_i}.
$$

For a canonically ordered cover $|I|=1$. For an edge cover $w=1$. The product $\prod_i |L_i|/c_i$ bounds the window-fixing subgroup from above, with equality exactly when $w=1$ and $P_i\le Q_i$ for all $i$.

**Proof.** At each step the two restrictions must agree. A common permutation lifts independently to the two groups and the kernel consists of the two pointwise stabilizers. Counting gives

$$
|H_i|=|H_{i-1}|\,|L_i|\frac{|P_i\cap Q_i|}{|P_i||Q_i|}.
$$

Every element of $H_m$ preserves the set of vertex pairs covered by windows and the graph on those pairs. Its subgroup preserving $E_*$ is exactly the kernel of the global action on windows. Apply orbit-stabilizer twice. All the discarded factors $w,z_i$ are positive integers, giving the equality test. $\square$

In particular if $B_i$ is exactly the intersection with a parent window $W_j$, $j<i$, then $P_i$ is contained in the restriction of $L_j$ to $B_i$. Containment of this parent image in $Q_i$ suffices for $z_i=1$ and is weaker than equality of the two local images. For an arbitrary rooted forest of overlapping windows ordered with parents first, $c_i$ is at least the order of the child action on its parent intersection. If each such order is at least $\gamma$, the savings relative to $\prod|A_i|$ for the window-fixing group are at least $\gamma^{m-f}\prod_i s_i$ for $f$ roots.


### An algorithm parameterized by indices instead of group orders

Suppose the unordered covers are produced uniformly and carried to one another by every graph isomorphism. Number the two covers arbitrarily. If the numbers of windows differ reject the pair. Assume the following data are available.

* For any specified matching of window indices, the colored local comparisons give an isomorphism or failure and generators of each source $L_i$. Here index colors on the target are pulled back through the specified matching. Colored GI with individualizations suffices.
* A generated group $K\le S_m$ contains $I$. All possible index matchings of graph isomorphisms lie in a specified coset $\tau K$ from source to target. The full symmetric group is always valid.

**Theorem E.** Given these data the full isomorphism problem, including a least transporter or failure, strong generators and exact source order, has deterministic overhead and number of data calls polynomial in the input size and

$$
[K:I],\qquad w,\qquad
\max_i\min\bigl\{|Q_i|,\ [P_i:P_i\cap Q_i],\ [Q_i:P_i\cap Q_i]\bigr\}.
$$

Here data calls include comparisons of two copies of the source. The first term inside the minimum is redundant but displays the usual small-boundary-action case. If a uniform boundary coset intersection procedure is supplied on these calls, the last parameter can be omitted. Thus polynomial bounds on the relevant parameters give polynomial time for deterministic primitives and $\mathsf{FUP}$ for unambiguous polynomial-time primitives. The orbit searches discover the indices they use, so they need no advance numerical bounds.

**Proof.** First prescribe a matching. Test the colored local pairs. Their nonempty solution sets are cosets of the $L_i$. Maintain at step $i-1$ a prefix representative $\sigma$ and group $H_{i-1}$, and let $\lambda$ be the new local representative. On the common boundary set $\mu=(\lambda|_{B_i})^{-1}(\sigma|_{B_i})$. We need $\mu p=q$ for $p\in P_i,q\in Q_i$. The compatible prefix maps exist precisely when the coset $\mu^{-1}Q_i$ is reached from $Q_i$ by left multiplication by $P_i$. Equality of cosets is a subgroup membership test. This orbit has size $[P_i:P_i\cap Q_i]$, and the stabilizer of the starting coset is $P_i\cap Q_i$. Replacing the equation by $\mu^{-1}q=p$ reverses the roles. Alternate the two searches until the smaller orbit is exhausted. Either search returns the intersection generators by the ordinary Schreier construction, and records transporters to the visited cosets. Lift a compatible pair by imposing its point images on the boundary. Together with the two pointwise stabilizers, lifts of the intersection generators give the next group by the kernel argument of Theorem D. Generator lists can be compressed after each operation.

At the end, for a surviving representative $\sigma$, transport $E_*$ under $H_m$ to $\sigma^{-1}E_*'$ with $E_*'$ the uncovered target edges. This search has $w$ entries. It gives emptiness or a solution and generators of the window-fixing subgroup. Compute that subgroup independently on identical source windows if necessary. Thus a specified index permutation on the source is testable for membership in $I$, and a positive test also returns a lift.

Enumerate **left cosets** $gI$ in $K$ by left multiplication starting at $I$, using the just-established membership test to identify duplicates. This requires $[K:I]$ entries. It provides generators of $I$ by Schreier's lemma. Lift them by the prescribed matching procedure. Adjoining the kernel generators gives the full graph automorphism group. Test one matching $\tau g$ for each enumerated coset. If a solution exists for $\tau g i$ with $i\in I$, composing with the inverse of a lift of $i$ gives a solution for $\tau g$. Thus all possible isomorphisms are covered. Given one, greedy minimization in its coset gives the least, and the group algorithms give strong generators and order.

For clarity, in a left action with stored transporters $t_v$ from a starting point to $v$, taking the initial transporter to be the identity, the elements $t_{sv}^{-1}s t_v$ for all generator steps and their inverses generate the starting stabilizer by telescoping around closed walks. This proves the orbit assertions used above. With unambiguous primitives use a fixed traversal and simulate the calls sequentially, rejecting any failed computation branch. If there are at most $p$ such calls of length at most $\ell$ and deterministic work $T$, the cost is $O(T+p\,t(\ell))$ for a nondecreasing primitive time bound $t$, with answer handling included. $\square$

For example one may have factorially many allowed window permutations with $K=I=S_m$. The index search then has just one entry. The algorithm does not require an ordering respected pointwise by every graph isomorphism.

