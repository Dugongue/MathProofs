# Fixed kernels of alternating quotients at the central binomial scale

These are proof notes for independent review. Write $m_K(n)$ for the minimum number of vertices of a finite simple undirected graph admitting an epimorphism from its **full** automorphism group to $A_n$ with kernel isomorphic to a given finite group $K$. Put

$$
s=\lfloor n/2\rfloor,\qquad B=\binom ns .
$$

[David Ganz, *Alternating quotients of graph automorphism groups*](https://hexagonmath.org/pdf/2612.09928v1) obtains the bounds $B$ and $n+4B$ with the kernel unrestricted, using a central involution for the upper bound. We use his idea of oriented subsets. We develop the fixed-kernel argument from the beginning, including the support analysis and the centralizer reduction. The additional step is to retain just the pairs of vertices whose **relative signs** affect adjacency. The connected components of the resulting graph measure a normal subgroup of the prescribed kernel exactly.

**Theorem.** Suppose $K$ is fixed and has a central involution. In each residue class modulo four there are fixed nonnegative integers $a_0,\ldots,a_D$, depending only on $K$ and that class, such that for all sufficiently large $n$

$$
0\le m_K(n)-\sum_{d=0}^D a_d\binom n{s-d}\le O_K(n^2).
$$

Here $a_0>0$, every $a_d$ with $d>0$ is even, and $a_0$ is even if $4\nmid n$. The coefficients are specified by the finite minimum in Sections 3–7. In particular $m_K(n)/B$ tends, on each class, to a positive integer at most $2|K|$. The same minimum $m_K(n)$ results if one requires the full group to be $A_n\times K$.

**Explicit family.** For $K=C_{2^r}$ with $r\ge3$, on **all** four classes we have

$$
|K|B\le m_K(n)\le |K|B+O_K(1).
$$

This includes groups in which the involution has no direct complement. Section 8 gives the proof. The lower bound uses an obstruction to putting a matching between neighboring partitions when a single regular orbit supplies all the signs.

## 1. Small actions and splitting

Fix a constant $C$. We first work under the hypothesis that the order of the graph is at most $CB$. All thresholds here may depend on $C,K$. Let $L=[n]$ and $A=A_n$.

**Labels.** If $H\le A$ has index at most $CB$, then it has one of the following labels.

* An ordinary support $U$, of size $j<n/2$, stabilized setwise by $H$, with $\operatorname{Alt}(U^c)\le H$.
* An unordered partition $\{U,U^c\}$ into equal halves, stabilized by $H$, with $\operatorname{Alt}(U)\times\operatorname{Alt}(U^c)\le H$.

Alternating groups on subsets fix the remaining letters. The labels are unique and equivariant. For the first kind the majority orbit is $U^c$, including the possibility $H=A$. For the second kind both alternating factors must stabilize each half of any invariant partition into halves, by perfectness, which forces uniqueness. A majority alternating factor precludes such a partition.

To prove the assertion, use Bochert's bound as stated by A. Maróti, *On the Orders of Primitive Groups*, p. 1 of the preprint, introduction for a primitive group on $h$ letters missing $\operatorname{Alt}(h)$. Its symmetric index is at least $\lfloor(h+1)/2\rfloor!$. An imprimitive transitive group with $\ell$ blocks of size $t\ge2$ has symmetric index at least $h!/(t!^\ell\ell!)$. For $\ell\ge3$ this exceeds any fixed multiple of $2^h$ eventually, uniformly. Indeed it is at least $(\sqrt{\ell}/e)^h$ by the elementary factorial bounds and $\ell\le h/2$, and for each remaining fixed $\ell$ it is $\ell^{h-o(h)}$ by Stirling's formula. Two blocks give the half partition. Thus a transitive group missing $\operatorname{Alt}(h)$ has symmetric index at least $\binom h{\lfloor h/2\rfloor}/2$ for large $h$.

For an intransitive $H$ without a majority orbit, except for two equal halves, the product of its orbit factorials is at most $s!^2$ in odd degree and $s!(s-1)!$ in even degree. These bounds follow by moving letters to larger parts up to the cap $s$. The index in $A$ is at least $n!$ divided by twice that product, too large. For a majority orbit of size $h=n-j$, $1\le j<n/2$, its projection must contain $\operatorname{Alt}(h)$. Otherwise the index in $A$ is at least

$$
\frac14\binom nj\binom h{\lfloor h/2\rfloor}>CB .
$$

For the inequality use the central binomial estimate and $\binom nj 2^{-j}\ge n/2$ for large $n$, by log concavity and the endpoint values. The pointwise stabilizer of the remaining letters induces a normal subgroup of the majority projection. It is nontrivial since otherwise $|H|\le j!< h!/2$. It contains $\operatorname{Alt}(h)$ by simplicity and the trivial centralizer of $\operatorname{Alt}(h)$ in $S_h$. Finally for any half partition the relative index in its stabilizer in $A$ is at most $2C$. Both alternating factors act trivially on those cosets by simplicity and order. This proves the label assertion.

**Splitting.** Write $G$ for the full automorphism group and identify the kernel with $K$. Conjugation induces a trivial map $A\to\operatorname{Out}(K)$ by simplicity and order. Correcting lifts by elements of $K$ therefore gives a central extension

$$
1\longrightarrow Z(K)\longrightarrow P=C_G(K)\longrightarrow A\longrightarrow1 .
$$

Apply the label assertion to the stabilizer in $A$ of each $K$-orbit $i$ on vertices. Its index is at most the graph order. Write $N_i$ for the subgroup of $Z(K)$ fixing $i$ pointwise. It is unchanged on translating $i$ by $P$, and $\bigcap_iN_i=1$.

Take any seven letters, or any six. Write $F$ for their alternating group and $P_F$ for its preimage. For each $i$ translate its label so a block containing an alternating factor includes these letters. The alternating factor on the whole block has order greater than $|K|!$. Its preimage has a pointwise stabilizer of the translated orbit surjecting onto the factor. Indeed the image of the pointwise stabilizer is normal and cannot be trivial by the order bound on the orbit action. Restrict to $P_F$. Modulo $N_i$ this gives a section over $F$, because the intersection with the central kernel is precisely $N_i$. Hence $P_F/N_i$ is a direct product of $F$ and a central abelian group. It follows that $[P_F,P_F]$ maps onto $F$ with kernel contained in every $N_i$, so gives a section in $P_F$ itself. This section is unique by perfectness.

For clarity the passage to $A$ uses the following presentation. For $t_i=(i,i+1)$ take $x_i=t_1t_i$ with $x_1=1$ and relations

$$
(x_i^{-1}x_j)^{m_{ij}}=(x_ix_j^{-1})^{m_{ij}}=1\quad(i\ne j),
$$

where $m_{ij}=3$ for adjacent indices and two otherwise. These present $A$, since inverting all generators preserves the relations. In the extension by an involution $z$ acting by that automorphism, the $zx_i$ generate and satisfy the adjacent-transposition presentation of $S_n$. This gives the required upper bound on the order and the displayed permutations give surjectivity. Lift $x_i$ by a section on any six letters containing $1,2,i,i+1$. Choices differing by one letter agree by restriction from the union, and successive exchanges connect the choices. Each relation holds on a common six-letter set. Thus $P$ contains a section of $A$, proving $G=A\times K$ with the indicated quotient.

Apply the labels now to **vertex stabilizers in this copy of $A$**. The group $K$ fixes all labels since it commutes with $A$. There is a nonempty support or a partition, since $A$ acts faithfully. The action of $S_n$ on the orbit of any such label is faithful. Its restriction to $A$ is faithful by simplicity, so the kernel centralizes $A$ and is trivial. In particular no automorphism acts on all labels by an odd letter permutation.

## 2. Isolating the orientations

Take $C=2|K|+1$ from now on. Section 7 constructs graphs within this budget independently of the reduction. Set $D=2C+4$. For each $d=3,\ldots,D$, ordinary supports of size $s-d$, if present, cost at least $\binom n{s-d}\ge B/2$ eventually. Thus some such size $k$ is absent. Call labels with smaller size low, and all others high, counting partitions as size $s$. Each high label has at most $2C$ vertices over it, since the number of partitions in even degree is $B/2$. Both block alternating groups fix every vertex over it by simplicity and order.

On low vertices the $A$-action extends to $S_n$ by applying any even permutation agreeing with the proposed permutation on the support. This is well defined by the complement alternating factor and is an action by equivariance. Every pair of low vertices admits a common even completion, by two spare letters.

For a high ordinary layer of size $j$ take a finite $K$-set $X_j$ with commuting involutory permutation $\tau$, allowing fixed points for now. Write orientations as orderings modulo even permutations, with minus reversing the orientation. The vertices in the layer have coordinates

$$
[u,x],\qquad [-u,x]=[u,\tau x],\qquad x\in X_j,
$$

where $u$ orients a $j$-set $U$. Even permutations act on $u$ and $K$ on $x$. Indeed choose $X_j$ to be the vertices above a reference label with a chosen orientation and transport using $A$. The stabilizer of the orientation is the product of the two alternating factors. Reversing by a transposition in each block induces $\tau$.

For even $n=2s$ use $X_*$ over a reference half partition. Fix the increasing orientation $\lambda$ on $L$ and let $Cu$ satisfy $u\wedge Cu=\lambda$, with wedge denoting concatenation. In formulas involving orientations $C$ denotes this operator. Then $C^2u=(-1)^su$ and $\sigma Cu=\operatorname{sgn}(\sigma)C\sigma u$. The extra identification is

$$
[Cu,x]=[u,\rho x],\qquad \rho^2=\tau^s,\qquad \rho\tau=\tau\rho .
$$

Indeed transport from the reference orientation to its complementary orientation gives $\rho$, commuting with $K$. Transport is equivariant for $A$, and complement commutes with reversal, giving these identities. Conversely these rules on the finite sets suffice to define the stated actions, with $|X_*|$ vertices per partition.

Call a $\tau$-orbit above a given label a **site**. A site is active if it has two vertices. Sites carry an $S_n$-action by simply transporting the sets, since orientations have been forgotten. For ordinary supports the site is $(U,\alpha)$ with $\alpha$ a $\tau$-orbit in $X_j$. For halves we have additionally

$$
(U,\alpha)=(U^c,\rho\alpha).
$$

An $A$-orbit of sites in this last case consists of unordered partitions if $\rho\alpha=\alpha$, and of distinguished halves otherwise.

Every pair of high sites admits simultaneous reversal by an even permutation. For their chosen supports $U,V$ consider the four cells cut out by membership in them. Each row and column has an entry at least two. Thus some diagonal or antidiagonal has both entries at least two, and transposing two letters in each gives the assertion. This works also for coinciding labels. Consequently between distinct active sites adjacency is empty, complete, or a perfect matching. Against an inactive site adjacency is independent of sign. If three cells have size at least two, two transpositions in one row or column can reverse just one sign, ruling out a matching.

Keep only active sites and only perfect matchings between distinct sites. Write $\Gamma$ for the graph on these sites recording the presence of a matching, remembering also the matching on vertices for each edge. This is $A\times K$-invariant. Each edge has two opposite cells of size at most one and the other two large.

## 3. What the retained data must force

Two consequences of fullness will be used as conditions on the finite sets and matchings.

1. The components of $\Gamma$ are unions of $A$-orbits of sites. There is a normal subgroup $E\le K$ acting faithfully on the union of the active vertices as exactly the independent simultaneous reversals of all sites in each component.
2. For an odd $\sigma\in S_n$ there is no permutation of active vertices inducing the prescribed $\sigma$ on sites and carrying every matching to the corresponding matching. We call such a permutation an odd lift. It suffices to test one odd $\sigma$, by the $A$-action.

Here are the details that allow us to discard all other data. A permutation fixing every site and preserving the matchings has to reverse or preserve both ends of any edge together. It can reverse precisely an arbitrary union of components. Extend it by the identity elsewhere. Likewise, for a putative odd lift use the natural action on low vertices and inactive sites. In either case the extended permutation preserves the whole graph. For a pair of high sites an even permutation can reproduce the proposed site images, by correcting parity inside a large common cell. Thus the kinds of relations between sites agree, and also the internal edge status at a single site. The only dependence on relative signs comes from the retained matchings. For a high site against a low vertex, each block of the high label has at least two letters outside the low support, by the missing size. One can prescribe the restriction to the low support and the desired sign at the high site simultaneously. Start with the proposed letter permutation, correct parity outside the low support in a single block if needed, and toggle the sign by a transposition in each block there. Low pairs were handled in Section 2.

An odd lift is therefore impossible by Section 1. In particular some active site must exist. The component reversals fix all labels and thus belong to $K$. They form a subgroup $E$ normal in $K$, since $K$ preserves the retained data. Each reversal commutes with $A$, so each component is $A$-invariant. This proves both conditions. Moreover some active site must have size $s$. Otherwise every active support has size at most $s-1$ and the natural odd action on its orientations preserves every matching by correcting parity outside the union of the two supports.

## 4. A finite family of choices

Keep the layers of sizes $s-d$, $0\le d\le D$, using only the partition layer at $d=0$ in even degree. Empty layers are allowed. Take finite sets as in Section 2 of sizes at most $2C$, now with $\tau$ fixed-point-free, and a normal subgroup $E\le K$. Require an active layer of size $s$. Choose an invariant family of matchings as above, allowing only the indicated cell patterns, and impose the two conditions of Section 3.

We show that for all large $n$ in a fixed residue class modulo four these choices and tests have a **common finite description**. This matters because simply minimizing over arbitrary graphs on the sites would still leave a problem growing with $n$.

**Matching data.** Use ordered representatives $(U,\alpha),(V,\beta)$ of distinct sites and take one representative $x_\alpha$ of each $\tau$-pair. The four cell sizes in order $11,10,01,00$ are

$$
t,\quad j-t,\quad h-t,\quad n-j-h+t,\qquad j=|U|,\quad h=|V|.
$$

For a matching, two opposite entries are zero or one. The remaining entries are $s$ plus bounded constants. There are finitely many possibilities depending on the offsets and the parity of $n$, and the parities of all entries are fixed on the chosen residue class. Other pairs have no matching. Arrange the four cells as consecutive increasing intervals in the stated order and use increasing orientations on $U,V$. Record absence, or one bit specifying whether $[u,x_\alpha]$ is matched to $[v,x_\beta]$ or its opposite. All other pairs with these cell sizes and types are reached by even transport since a large cell permits a parity adjustment. Two such transports differ by a stabilizer acting on the four cells. As only two opposite cells have size greater than one, its sign effects on $U,V$ agree. Hence transport of the bit is well defined.

Check reversal of the pair, replacement of a half by its complement with the stated identification, and the $K$-action. These comparisons suffice because they account for all changes of representatives and symmetries required in addition to even transport. Equality of sites is determined by the empty cells and the types. All comparisons are constant eventually on the residue class. Indeed reordering the four intervals by a permutation of whole blocks contributes a sign given by the products of lengths of inverted blocks, both globally and in the restricted orders. If needed correct global parity by one transposition inside a large block, affecting just the orders containing that block. Forming $Cu$ from increasing orders uses the same block-shuffle sign. The changes from choosing $x_\alpha$ or its partner are given by the finite permutations. This describes all sign checks.

**Components.** Form the finite graph of $A$-orbits of sites, recording which pairs of orbits have edges and allowing loops. Each connected part of this finite graph must contain an edge for which the two cuts $\{U,U^c\},\{V,V^c\}$ differ. Without such an edge, paths preserve the cut and the components cannot be unions of whole orbits.

Conversely suppose such an edge is present. Inside one block of the second cut transpose two letters on opposite sides of the first cut. Such a block exists since the cuts differ. Correct parity by a transposition within a large cell disjoint from those two letters. This even permutation fixes the second site and moves the first to a site differing by one exchange. They are connected by a path through the second site. Even transport gives all such exchanges in that orbit, by a spare transposition preserving the pair of supports. Exchanges connect all subsets of a fixed size and hence also all half partitions. Thus the entire first orbit lies in one component. Every site in any neighboring orbit has a neighbor in that orbit by transitivity, so connectivity propagates. This proves the criterion. With it, the check on $E$ merely compares its actions on the finite sets with all choices of one reversal per connected part, including faithfulness.


**Odd lifts.** Suppose the component condition holds. If $P$ is a lift over odd $\sigma$, then for $a\in A$

$$
P a P^{-1}(\sigma a\sigma^{-1})^{-1}
$$

fixes the sites and preserves all matchings, hence is a component reversal. Since these commute with $A$, the expression gives a homomorphism from $A$ to an elementary abelian group. It is trivial by perfectness. Thus $P$ intertwines the two actions of $A$. Transitivity on oriented sets now gives on each layer

$$
P[u,x]=[\sigma u,f(x)] .
$$

Indeed writing the image with orientation $\sigma u$ determines the second coordinate uniquely, and intertwining makes it independent of $u$. The permutation $f$ must preserve each $\tau$-pair as a set, commute with $\tau$, and in the half layer satisfy

$$
f\rho=\tau\rho f
$$

because $\sigma Cu=-C\sigma u$. Conversely these coordinate conditions give a well-defined bijection over the prescribed site map. For each such choice check the matching bits. By intertwining it suffices to test each ordered representative once. For that test one may replace $\sigma$ by any odd permutation, since even postcomposition preserves the matchings. Take a transposition inside a large cell. Its sign effects are determined by cell membership. Thus the absence of an odd lift is also a finite test independent of $n$ on the residue class.

## 5. Realizing the retained data

Given any choice passing the tests, put the matching edges on its vertices. We construct a simple graph with exactly $A\times K$ as full group by adding $O_K(n^2)$ vertices. The auxiliary vertices will force the prescribed site action while leaving the sign test intact.

Let $Q=K/E$, which acts on the $\tau$-pairs since $E$ preserves each pair. Start with a colored graph, using distinct colors for the different roles described below and distinguishing layers. Give all active vertices of each layer one color.

* Use letter vertices and vertices for unordered pairs of letters, the latter joined to their two letters.
* Use vertices $l_q,r_q$ for $q\in Q$ in separate colors. For each $q,h\in Q$ put a vertex colored by $h$ adjacent to $l_q,r_{qh}$. This forces precisely simultaneous left translations, since the two permutations satisfy $\beta(qh)=\alpha(q)h$.
* For each $\tau$-pair type $\alpha$ put a marker. In each $Q$-orbit of types use one color and choose a reference type $\alpha_0$. Join the marker of $\alpha$ to the $l_q$ for which $q\alpha_0=\alpha$. Thus all marker permutations are forced by the translation, including for types in the half layer.
* For ordinary supports join each vertex above $(U,\alpha)$ to the marker of $\alpha$ and the letters in $U$.
* For halves add a vertex for each $(i,\alpha)$ consisting of a letter and a half type, joined to that letter and that marker. Join each active vertex above $(U,\alpha)$ to these vertices for $(i,\alpha)$ with $i\in U$ and $(i,\rho\alpha)$ with $i\notin U$. This is independent of the representative. When $\rho\alpha=\alpha$, also join it to the unordered pairs of letters lying in a common half of the partition.

All auxiliary vertices are determined by their roles and the letter permutation and translation. The displayed incidences distinguish exactly the sites within each layer. In particular the same-half pairs determine the unordered partition when no half is distinguished. Each site still has both signs. The color count is bounded in terms of $K$. To remove colors, add two anchors for each nonempty color class, joined to all its vertices. Make the anchors a clique and attach one pendant path of different positive length to each anchor. The core has minimum degree at least two, so iterative leaf removal recovers it, and the paths fix each anchor individually. Thus the cost of color removal is bounded and there are no additional automorphisms.

The given $A\times K$ acts, faithfully by the letters, translations and the faithfulness of $E$ on signs. For any automorphism compose away its translation by a member of $K$. It now acts on sites by a letter permutation. Odd permutations are excluded by the second test. Compose away the even permutation and the remaining freedom is precisely the component reversals, already in $E$. This proves the claim.

When every site is described by an ordinary or distinguished subset with its own type, one only needs the letter vertices and the bounded type and translation markers. In such coordinates join to the type and the letters of the distinguished subset directly. This costs $n+O_K(1)$ auxiliary vertices. We will use this observation when the half types are two disjoint copies with $\rho$ interchanging them and $K$ preserving each copy.

## 6. The minimum

The cost of a choice before auxiliary vertices is

$$
W(n)=\sum_{s-D\le j\le s,\ j<n/2}|X_j|\binom nj
+\mathbf 1_{2\mid n}\frac{|X_*|}{2}B,
$$

with the last term omitted for odd $n$. By Sections 1–3, discarding everything except active sites from a minimizing graph gives a passing choice of cost at most $m_K(n)$, once the budget is established. By Section 5 every passing choice is realizable with the stated additive cost. Hence

$$
\min W(n)\le m_K(n)\le \min W(n)+O_K(n^2).
$$

Each $W(n)/B$ is a rational function of $n$ on the residue class, since the offsets are fixed. A finite set of rational functions has an eventual ordering, by the signs of the leading coefficients of the pairwise differences after clearing positive denominators. Thus one fixed choice attains the minimum eventually. The coefficients are the cardinalities in the display, with the indicated halving. The free $\tau$-action gives even cardinalities. For $n=2s$ with odd $s$, $\rho^2=\tau$ forces all $\rho$-cycles to have length four. This proves the asserted parity and positivity follows from the required top layer. The splitting in Section 1 implies equality of the two graph minima.

## 7. A construction for every central involution

Let $c\in Z(K)$ have order two, $Q=K/\langle c\rangle$, and choose representatives $b(h)\in K$ of $h\in Q$ with $b(1)=1$. Use two copies, called left and right, of the vertices

$$
[u,k],\qquad [-u,k]=[u,kc],
$$

where $u$ orients a distinguished $s$-set $U$ and $k\in K$. The sites are $(U,q)$ in each copy, with $q=k\langle c\rangle$. Even when $n=2s$ we distinguish the half. In the half notation of Section 2 this means using two versions of $K$ in each copy with $\tau$ multiplying by $c$ and $\rho$ sending $(k,0)$ to $(k,1)$ and $(k,1)$ to $(kc^s,0)$. Taking version zero as representative gives precisely the displayed coordinates. Let $K$ act on $k$ by left multiplication.

Use the following matchings, all invariant under $A\times K$.

* Within each copy and each $q$, match $[u,k]$ to $[t u,k]$ when $t$ exchanges one letter of $U$ with one outside. The exchanged letters are uniquely determined by the two supports.
* From left to right on the same support match $[u,k]$ to $[u,kb(h)]$ for every $h\in Q$. Each ordered pair of copy types receives one matching.
* From left to right on disjoint supports with the same $q$, match $[u,k]$ to $[v,k]$ when $u\wedge v=\lambda$ in even degree or $u\wedge v\wedge p=\lambda$ in odd degree, where $p$ is the remaining letter.

All rules respect the sign identification. In the last rule the order of the copies specifies the wedge order. The site graph is connected by exchanges and the same-support edges. Thus the component reversals are exactly $\langle c\rangle$. No odd lift exists. Indeed a lift over $\sigma$ must have the form $[u,k]\mapsto[\epsilon\,\sigma u,k]$ for a sign depending initially on the site. Exchange matchings force equal signs along exchanges, and same-support matchings force agreement across all types. One common sign cannot compensate for reversal of the global orientation in the disjoint-support test.

Section 5 now gives cost $2|K|B+n+O_K(1)$, establishing the budget used in Section 2 and completing the general theorem.


## 8. Cyclic 2-groups of order at least eight

Let $K=\langle g\rangle$ have order $2^r$, $r\ge3$. Write $c$ for its unique involution. In the retained data the nonempty component reversal group $E$ is elementary abelian, so $E=\langle c\rangle$ and $\Gamma$ is connected. On every $X_j$ or $X_*$, $c$ acts as $\tau$. Thus $K$ acts freely there, since every nontrivial subgroup contains $c$. All cardinalities are multiples of $|K|$. In odd degree the required top layer therefore costs at least $|K|B$.

In even degree suppose the half layer consists of just one regular $K$-orbit in $X_*$. Then $\rho$ commutes with the regular action of an abelian group and is itself the action of a single element $b\in K$. We claim that **no matching in this layer can connect different cuts**.

Indeed two distinct half partitions admitting a matching must, on choosing representatives, be related by a single exchange $V=tU$. This follows from the two small opposite cells and the equal row and column sums, using complementation if necessary. Write a matched pair as $[u,x],[tu,y]$, absorbing the choice of sign into $y$. By the half identification and then the action of $b$ we obtain a matched pair

$$
[Cu,x],\qquad [C(tu),y]=[-tCu,y].
$$

On the other hand there is an even permutation taking $(U,V)$ to $(U^c,V^c)$ and conjugating $t$ to itself. Interchange the two singleton cells and exchange the two large cells by bijections, correcting parity within one large cell. It sends $u$ to $\pm Cu$ and $tu$ to $\pm tCu$ with the same sign. Applying it to the original pair and, if needed, applying $c$ to both vertices gives the matching partner $[tCu,y]$ for $[Cu,x]$. This is the opposite partner at the very same site, a contradiction.

Consequently a single regular half layer alone cannot give a connected $\Gamma$. If there is also an active ordinary layer, it contributes at least $|K|B/2$ by the fixed offset bound, in addition to the half layer's $|K|B/2$. Two or more regular orbits in the half layer already give $|K|B$. This proves the lower bound.

For the upper bound take just **one** copy of the distinguished $s$-set coordinates of Section 7. Keep the exchange matchings within each type. On the same support match $[u,k]$ to $[u,kg]$. On disjoint supports match $[u,k]$ to $[v,kg]$ with the same global wedge condition as in Section 7, reading the supports in order from type $q$ to type $q\bar g$ in $Q=K/\langle c\rangle$. Both rules give undirected matchings without ambiguity. The image $\bar g$ has order at least four, so an unordered pair of consecutive types has just one forward direction. This allows even the antisymmetric wedge test to be used within one copy.

The exchanges and same-support edges connect all sites. They force a common sign for any proposed odd lift, and the disjoint-support edges exclude that lift. The only component reversal is $c$. With the distinguished-subset realization of Section 5 this already gives an additive error of $n+O_K(1)$. The order condition on $\bar g$ is used in the upper bound, so this argument leaves the smaller cyclic groups outside the explicit family.

### Removing the letter vertices

Retain only the bounded translation gadget and the markers for the types $q\in Q$, adjoining each active vertex to its type marker. Use colors as in Section 5 to distinguish the gadget, markers and active vertices. It suffices to recover the common letter permutation from the edges on the active vertices after composing away the type translation.

Within each type consider the exchange graph. Supports of two oriented vertices differ by an exchange exactly when the vertices have at least five common neighbors within that type, for all large $n$. Indeed opposite orientations of the same support have no common neighbor, and supports differing by two exchanges have only four possible intermediate supports, with at most one orientation over each. More distant supports give none. For a single exchange $U\to V$, the common neighboring supports consist of the $n-s-1$ other extensions of $U\cap V$ and the $s-1$ other $s$-sets in $U\cup V$. The path of two exchanges via the first family transports an orientation exactly as the direct exchange does, since the same letter is replaced twice. Via the second family it gives the opposite, since the two moved letters swap their roles. Thus both possible orientations of the target pass the threshold.

The recovered relation is the Johnson graph with each vertex doubled. Equal open neighborhoods recover exactly the pairs over a support. Indeed adjacent supports cannot have identical open neighborhoods, and for distinct nonadjacent supports one can exchange a letter of the first outside the second for a letter outside both if available, keeping distance at least two. For disjoint complementary halves, any exchange leaves distance at least two.

Recall directly why the automorphisms on supports are letter permutations, with a possible complementation in even degree. In the graph of $j$-sets with single exchanges, $2\le j\le n/2$, maximal cliques are all extensions of a $(j-1)$-set or all $j$-sets inside a $(j+1)$-set. For an adjacent pair their common neighbors fall into precisely these two families, and a member from each outside the pair cannot be adjacent to the other. The sizes distinguish the families for $2j<n$. At equality, two different cliques of the first family meet in one vertex exactly for adjacent $(j-1)$-sets, whereas cliques from opposite families meet in zero or two vertices. Connectivity therefore forces preservation of the first family or its complete exchange with the second. Complementation interchanges them. After correction one descends to $(j-1)$-sets, since intersections recover adjacency and each $j$-set is determined by its incident cliques of the first family. Induction ends at the letters.

In even degree a complemented letter permutation cannot lift to the exchange graph. Relative to the map $u\mapsto C\sigma u$, any lift differs by one sign per support. Since $C(tu)=-tCu$ for an exchange, those signs must alternate along every exchange, impossible on a triangle. Thus each type acts on its supports by some letter permutation.

Finally the cross-type edges recover equality of supports for consecutive types. In odd degree the bipartite graph on supports between these types consists of equality and disjointness. To distinguish equality edges directly, fix a support $U$ and consider the neighbors of $U$ in the next type **with the recovered Johnson adjacency**. They are $U$ itself, isolated, and all $s$-subsets of $U^c$, forming a clique. In even degree the two possible target supports are $U$ and $U^c$. For a cross-type edge with endpoints $x,y$, ask whether there is another such edge with endpoints exchange neighbors of $x,y$ respectively. This holds for equality by commutation with exchange. It fails for complementation since complement transport reverses the required sign on an exchange, and a neighbor of $U$ cannot be a neighbor of $U^c$ for large $s$. Thus in either case the letter permutations agree on all supports for consecutive types, hence agree everywhere. The preceding sign argument applies without any letter vertices. Only a bounded number of auxiliary vertices remain, proving the explicit estimate.
