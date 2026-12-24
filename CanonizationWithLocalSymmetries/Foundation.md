# Canonical images from alternating quotients

This part supplies the string theorem and the recursion used in [the main paper](README.md). We use the classification of finite simple groups and the structural results of [Claude, Graph Isomorphism in Time n to the O(log n), Note 000178](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000178-graph-isomorphism-n-log-n), abbreviated A. Section numbers prefixed by A refer to that version.

**Theorem F.** For $d\ge2$, write $\widehat\Gamma_d$ for groups whose composition factors embed into $S_d$. Given $G\le S_n$ by generators in this class and a string on its points, one can deterministically compute a canonical image, a transporter and the full stabilizer in $n^{O(\log d)}$ time times a polynomial in input length. Assume $n\ge2$ by padding. We may cap $d$ at $n$.

There are two ways to supply the configuration bound. Sections 1–4 use structural lemmas of A and give a separate derivation. Alternatively, given the general string theorem of [Liston, Theorem 2](https://doi.org/10.5281/zenodo.24024501), only the one-part case of Sections 1–3 is needed. Encode each configuration on $k$ letters on $k^7$ tuples under the diagonal $S_k$ action. The cost $k^{O(\log k)}$ fits at $k\le d$. Liston's proof uses the inherited decompositions of [Hajiaghayi and JafariRaviz](https://arxiv.org/abs/2611.01399). Here we use a family of pinned tuples in common coordinates.

## 1. Canonical choices

Use right actions with $x^g(a^g)=x(a)$. On a $G$-invariant window $W$ return the entire coset sending the letters there to a chosen image. It satisfies $C(x^h)=h^{-1}C(x)$ for $h\in G$.

Domains have fixed orders. Choices depending on a subgroup can use canonical generators. At each level of the pointwise stabilizer chain in point order take the lexicographically least transporter to each possible image of the next point. Greedy successive image choices using orbit tests compute these in polynomial time. They generate by stabilizer descent. Use the same rule to choose a coset representative. We use standard polynomial permutation group operations as in A §5, including kernels and lifts for explicit actions.

* Read one invariant window, apply a transporter to the full string, then read the remaining window under the stabilizer of the chosen first image. All choices of the transporter differ on the right by that group.
* To descend to a fixed subgroup $H$, partition $G$ into $g_iH$, canonize $x^{g_i}$ under $H$ and take the least answer. Keep all ties. Input shifts permute the trials up to shifts inside $H$.
* A nonempty coset $C_0(x)=Bg$ with the same covariance suffices for a single continuation. Shift by $g$ and recurse under $g^{-1}Bg$. This target group is invariant under input shifts. Covariance puts the full input stabilizer in $B$, so the continuation returns every transporter.

Compose the maps in order. For a union known to form one coset, translate by one member and generate from the translated constituent groups and differences of representatives.

## 2. One family of pins

Use A §§6–7. A giant representation $\phi:G\to S_{\mathcal P}$ acts on $k$ letters partitioned into $s$ parts of size at least eight. The group $S_{\mathcal P}$ preserves the partition setwise. The image contains $A$, the product of the alternating groups on the parts. Put $K=\ker\phi$. Superscripts on letter tuples use $\phi$. The group acts also on a window $\Omega$, with ambient degree and window size bounded by $n$. Assume $s=1$ or that each part has at least $18\log n+s$ letters. Logarithms are binary.

For a pin tuple $p$ put $A_p=A_{(p)}$. Use the splitting $(S_{\mathcal P})_{(p)}=A_p\rtimes Q_p$ of A §7, numbering the remaining letters of each part in order and allowing swaps of the first two in addition to matching corresponding positions of permuted parts. A reduced call has group $L$ satisfying $\phi(L)\cap A=1$ with $L\cap K$ the stabilizer in $K$ of a string on $\Omega$.

Recall $\lambda(B,a)$ of A Definition 6.1. In a descending chain of subgroups count disjoint steps $Y\triangleright B'$ with quotient $A_5$ for which $B'$ is transitive on $a^Y$ and $Y_{(a^Y)}\le B'$. Take the maximum count. On a $B$-orbit $O$ put $\Lambda(B,O)=\log |O|+\lambda(B,a)$ for $a\in O$. This decreases weakly on passage to a subgroup and suborbit. A Theorem 6.2 gives $\Lambda<3\log n$.

**Lemma F1.** Using reduced canonization calls, one can either finish on $\Omega$ or obtain an $A$-noninvariant relation $R_x$ of arity at most $18\log n$ with $R_{x^h}=R_x^{\phi(h)}$. There are $k^{O(\log n)}$ calls and that much additional work up to polynomial factors. When $\Omega$ is transitive, for each cell $a$ and integer $j\ge1$, at most $k^{O(j)}$ calls containing $a$ satisfy

$$
\Lambda(L,a^L)>\Lambda(G,\Omega)-j.
$$

**Reading.** In fixed coordinates keep pins $p$, successive read slices with union $W$ and letters $w$, and their stabilizer $B$ fixing the pins pointwise. Its image contains $A_p$. Initially both pins and read set are empty. Adding pins takes a pointwise stabilizer. Adding a $B$-orbit to the read set requires preserving its letters. Encode successive slices by their indices together with the letters, with a fresh symbol elsewhere. Then $B\cap K$ is a string stabilizer in $K$.

For an unread $B$-orbit $U$ and current string $z$, test whether $H=\operatorname{Aut}_B^U(z)$ has image containing $A_p$. For each generating three-cycle of $A_p$ take a lift $b$ in $B$ and compare canonical images of $z$ and $z^b$ on $U$ under $N=B\cap K$. Equality supplies a lift in $H$ by composing transporters. Failure is an obstruction invariant under shifting $z$ by $B$, since $\phi(B)$ normalizes $A_p$. On success the lifts generate $H_0\le H$ with image $A_p$. For $L=B\cap\phi^{-1}(Q_p)$ we have

$$
B=H_0L,\qquad H=H_0(H\cap L).
$$

Compute $L$ by cancelling the alternating components of generators by lifts and retaining $N$. Thus the $B$-orbit of the letters equals their $L$-orbit. Canonize under $L$, apply the transporter to the full string and update $B$ to the conjugate of $H$ by that transporter. Both $N$ and $L$ are reduced. New read letters and group are identical for all prior representatives. Unread letters may differ by the updated group.

**Common state.** Initially read orbits, choosing least size then least cell, until done or stopped at an obstruction $O$. If done we have the full answer. Otherwise start with the empty prefix. At later stages keep a nonempty $A$-invariant family $S$ of actual pin tuples $\tau$, covariant with $x$, with a single common state $(p,W,w,B,O)$. Each tuple carries a map $\beta_\tau$ sending it to $p$ and the string to this state. Under $x\mapsto x^h$ corresponding maps satisfy

$$
\beta_\tau^{-1}h\widetilde\beta_{\tau^h}\in B.
$$

This holds initially by the reading rule. Extend every tuple by an unused letter $b$ and five further distinct unused letters $\sigma$ from one part, in all orders. In parent coordinates normalize the extension to the least representative of its $B$-orbit using successive point stabilizers. Fix the new pins pointwise. The image still contains the new alternating product. Inside $O$ use the [round procedure in A §7](https://github.com/anthropics/crypto-notes/blob/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000178-graph-isomorphism-n-log-n/tex/relation.tex#L100-L144).

Starting with $V=\varnothing$, if the current group is transitive on nonempty $O\setminus V$, select that whole remainder. Otherwise select the union of all orbits there of size at most $|O|/2$. Read the selected set by the orbit rule, recomputing orbits inside it after each success. On success add the set to $V$ and continue. Stop on failure or completion. Color each extension by the normalized pins, read slices and their letters, and the stopping outcome including any obstructing orbit. Store its total transporter. Corresponding extensions normalize to identical pins, and the strings then differ by the pin stabilizer. The reading rule gives identical records and the displayed transporter property for the child.

If any color fiber is not $A$-invariant return the least such fiber as the relation. This is covariant because $\phi(G)$ normalizes $A$. Otherwise use the following test.


**Progress test.** An obstruction of size at most $|O|/2$ passes immediately. Use the actual failing orbit as $O'$ and the group after all preceding successful reads, including any partial selection, as $B'$. The size term drops by at least one and $\lambda$ cannot increase. Otherwise the newly read set $V$ consists of completed selections and $O'=O\setminus V$ is empty or one obstructing orbit. Indeed a large failure can arise only when the entire remainder was transitive and the first orbit in it failed.

In the common normalized coordinates of this color, write $b,\sigma$ again for the new pins. In $B$ let $Y$ fix $b$, act evenly on the set of five pins, and preserve $V$ and its new letters. The kernel of its action $\psi$ on the five pins is the updated group $B'$. Indeed preservation of the letters on $V$ with pins fixed forces preservation of each successive slice. The first slice is a pin-group orbit, the next an orbit of its letter stabilizer, and so forth. Later shifts preserve all earlier slices.

Compare an actual extension with each even reordering of its last five entries. All have the same color. If $r,r'$ are their maps from the same parent frame to the common child frame, then $r^{-1}r'$ fixes the standardized $b$, realizes the reordering or its inverse on the five letters, and preserves the new letters on $V$. To see the last assertion, the two preimages of $V$ coincide. In parent coordinates the pointwise pin subgroup is independent of the order of the five letters. Each completed selection is specified by orbit sizes or is the whole remainder. Shifts during its reading preserve the selection and the pulled-back group afterwards is exactly its letter stabilizer in the preceding group. Induct over completed selections. Thus $\psi$ is onto and the sixty maps together with $B'$ generate $Y$.

Pass exactly when $\psi(Y_{(O')})=1$. This excludes completion. For a pass, $B'$ and $Y$ are transitive on $O'$ and $B'\triangleleft Y$ contributes one step before a chain for $B'$. Hence every pass gives

$$
\Lambda(B',O')\le\Lambda(B,O)-1.
$$

**Existence of a pass.** Apply A Lemma 7.2 to the image of the stabilizer of the letters on $O$ in the parent group. It supplies two parts, possibly equal, and a three-cycle on the first whose restriction to their union cannot be realized there. Choose the five pins to contain its support and $b$ in the second part, avoiding the five. These choices exist when there are at least $s+5$ unused letters per part. Transport the choice from any parent back to an actual extension. After normalization the forbidden cycle and parts are transported too, since the shifts belong to $B$.

Unless there is a small failure, $Y$ stabilizes both parts. On their union its image contains the alternating group on the five letters acting trivially elsewhere. Indeed squares act evenly on the unused letters in each part. Cancel their actions there using $A_{p,b,\sigma}\le\phi(B')$ and use that squares generate $A_5$. If $M=Y_{(O')}$ has nontrivial image on the five letters, its image is all of $A_5$ by normality. Taking commutators on the two parts with the isolated $A_5$ shows that $M$ realizes the forbidden cycle there, by perfectness. Yet $M$ preserves the shifted string on all of $O$, a contradiction. This is the two-part argument of A §7 in the normalized frame.

In the one-part case with fewer than six unused letters, append all remaining letters in every order. The new alternating group is trivial, so reading finishes. Invariance of every fiber would lift every even permutation of the remaining letters by comparing the normalized maps on the whole of $O$, contrary to obstruction.

Take the least passing color and keep its entire fiber as $S$. The test depends only on the common record and the parent. An obstructing orbit has size at least two, so its potential is at least one. The bound on $\Lambda$ allows at most $3\log n$ rounds including the final one. This also justifies the spare letters required in the multipart case.

**Count.** After $i$ successful rounds there are at most $k^{6(i+1)}$ extensions to examine. For one extension the tested orbits are disjoint with $O(k^3+1)$ reduced calls at each, including unsuccessful tests. A call at $a$ has group inside the common parent and orbit inside its obstruction. Thus its $\Lambda$ is at most the initial value minus $i$. Sum over $i<j$ and include the initial reading. This proves Lemma F1.

## 3. A single continuation and the degree bound

A configuration query canonizes a homogeneous but not 6-homogeneous coherent configuration of arity seven in the sense of A §5, returning all labeling maps. Colors have fixed names. Compress palettes in sorted order for a call and restore the original names afterwards.

**Lemma F2.** Under the hypotheses of A §10, a giant step either finishes or yields a covariant coset of a proper subgroup containing $K$. It preserves the reduced calls of F1. It needs at most $s$ configuration queries on part sizes, and for $s>1$ one auxiliary string canonization on $4s^2$ cells under a group of thickness at most $\max(s,4)$. Thickness is the largest $q\ge5$ for which $A_q$ is a section, with the small-group convention of A §5. We assume $s=1$ or $k\ge(180\log n)^8$ with all parts of size at least $k^{3/4}$.

Apply F1. Given its relation of arity $t$, run the canonical Weisfeiler–Leman refinement of A §10 in dimension $w=45t+\lceil c_0\log k\rceil$ on the letters and parts with membership and the relation. Sort signatures to name the colors. We first construct a coset $C$ in $S_{\mathcal P}$, equivariant under that group and with source stabilizer missing part of $A$.

Take the smallest part homogeneity $h$, truncated at $40t$. Homogeneity through $h$ means that at each length up to $h$ all injective tuples inside that part have equal color. If all parts reach the cap, A Theorem 9.1 gives an equivariant system of rectangular arrays, with parts for rows and equivalence classes for columns, including a nontrivial matching between parts. Map these to standard arrays of sorted shapes using all row, column and equal-shape permutations. Their coset loses alternating symmetry by that matching. This case cannot occur for one part.

Otherwise among the parts attaining $h$ use the smallest size. For each such part canonize its restriction to lengths at most $1,7,w$ according as $h=0$, $1\le h\le5$, or $h\ge6$. Respectively sort colors, make a configuration query, or enumerate shortest bases. In the last case A §8 guarantees a base of length less than $w$. For each base $u$ sort the points by the distinct colors of $(u,a)$ and minimize the transported table over these bases. All tied maps give the full labeling coset, by transport of bases. As in A §10 these restrictions break alternating symmetry, by transitivity on the first failing length or, in the one-part high case, by encoding the relation itself. Take the least resulting table and move all parts attaining it to the first slots of that size using all their minimizing maps. Allow all remaining compatible part bijections. This is the required $C$, with generators from within-part groups, swaps of equal copies and arbitrary residual maps. Work outside queries is $k^{O(t+\log k)}$ up to polynomial factors.

**Restricting the coset.** Write $\pi$ for reduction modulo $A$, $P=\pi\phi(G)$ and $\pi C=cQ$, with $Q$ the target group. Under an input shift the coset is left translated by a member of $P$, so $Q$ and $PcQ$ are unchanged. On the $2s$ letters representing the quotient inside $S_2\wr S_s$, canonize the graph of $c$ under $P\times Q$ acting by

$$
(i,j)^{(g,q)}=(i^g,j^q).
$$

It becomes the graph of $u=g^{-1}cq$. This is a right action, with inversion arising on the permutation represented by the graph. The canonical $u$ is unchanged by input shifts and choices of $c$. The intersection $(cQ)u^{-1}\cap P$ equals $g(uQu^{-1}\cap P)$, whose parenthesized group is the first projection of the graph stabilizer of $u$. For $s=1$ compute this directly in $S_2$.

Lift $u^{-1}$ to a fixed $\sigma$ in $S_{\mathcal P}$. Take the preimage of that intersection inside $C\sigma$, then pull back through $\phi$. These are ordinary lifts and kernel computations, since $\phi(G)$ contains $A$. The result is nonempty, transforms by left multiplication by the inverse input shift and contains a full $K$-fiber. Its source group is proper because the source group of $C$ misses part of $A$. This proves F2.

**The row recursion.** We give the accounting also for the matrix extension in the main paper. Use cells $U\times Z$ and $G\le\operatorname{Sym}(U)\times\operatorname{Sym}(Z)$ with row image in $\widehat\Gamma_d$. For ordinary strings take $|Z|=1$. Assume for now that one-row calls can be finished separately and that the allowed column kernels persist under the operations below. Let $n$ bound the cell count and the explicit action degrees, increasing it by a constant factor if necessary.

Process the window one orbit at a time by Section 1. For a transitive node with orbit $O$ and row projection $B$, keep A §11's inherited chain of invariant partitions of $B$ starting with the trivial partitions. Restrict the chain at each child, dropping repetitions. Stop on one row. Otherwise start with the coarsest inherited partition with at least two blocks and coarsen it, retaining at least two blocks and keeping every intermediate partition in the chain, until the induced action $P$ on its $m\ge2$ blocks is primitive. Write $K$ for its kernel. Use the recognition lemma of A §11. A Cameron action has $r$ coordinates of $j$-subsets of $[k]$, with $1\le j\le k/2$, between the alternating base product and the symmetric wreath product.

* Outside Cameron actions with $k\ge8$, descend to $K$. The index is $m^{O(\log d)}$ by the Grohe–Neuen–Schweitzer primitive order estimate as used in A §13, including its small-$k$ case.
* In a Cameron action with $k\ge8$ and $r\ge2$, descend to the kernel on coordinates. Insert the $r-1$ partitions by initial coordinate segments. The index is at most $d^{r-1}$ for $d\ge6$ by the Babai–Cameron–Pálfy bound as used in A §13. Increase smaller $d$ to six throughout.
* With $k\ge8$ and $r=1$, apply F2 with one part. Here $k\le d$ by the alternating section. Each reduced call descends to $L\cap K$ at index at most two. A proper continuation from F2 gives just one more call by Section 1. The shifted group still contains $K$, so its image on the blocks strictly decreases. All chain partitions remain invariant.

If the chain has $\ell+1$ distinct partitions put $\delta=\log |B|-\ell$. Use potential $\Lambda(G,O)+\delta$, at most $4\log n$. Keep the group on its full domain even when a window has a nontrivial action kernel. The first term uses the **whole cell orbit**. The second uses only rows. Indeed $\delta$ is the sum of $\log a-1$ over consecutive branching ratios $a\ge2$. Restriction to a suborbit only decreases these ratios, deleting terms at one, and insertion decreases the sum. The coordinate insertion drops it by $r-1$. The fibers of $O$ over $B$ have equal size by transitivity. Thus confinement to one of $m$ row blocks shrinks the cell orbit by a factor at least $m$, giving a drop of at least $\log m$ for the first case and for reduced children.

Fix a cell. A recursive call contributes at most one orbit child containing it. By F1 and monotonicity the number of children at that cell with drop less than an integer $j\ge2$ is $d^{O(j)}$, also counting the first two cases by their indices. Only a proper continuation can drop less than one. Along a path of these continuations each step retains more than half the preceding cells. The first block partition on the path remains nontrivial on each projected orbit, since whenever at least two blocks remain they meet that orbit in equal sizes. Thus every subsequent partition used is at least as coarse as its restriction. The kernel on the original blocks is contained in the current block kernel, so the images on the original blocks decrease strictly at every step. Their first order is at most $d!$. Such a path has at most $1+\log(d!)$ nodes.

Choose $D=d^{O(1)}$ bounding that path length and giving at most $D^j$ children of drop below $j$. For root potential below integer $i$, follow the exceptional path. Induction bounds the tree at the cell by

$$
D+D\sum_{1\le j<i}D^{j+1}D^{5(i-j)}\le D^{5i}.
$$

Sum over cells. Local work is $n^{O(\log d)}$ including queries once the general configuration bound is available. For $|Z|=1$ the terminal operation is trivial. This proves Theorem F subject to the configuration bound.

We also use this as an oracle reduction with unrestricted row group, setting $d$ at least the row degree. Queries are on at most the thickness of the original row group because each is on the letters of an alternating section. For an ordinary Young kernel on columns, a one-row leaf sorts letters inside its kernel orbits after canonizing their multisets under the induced quotient of the row group. Section 2 of the main paper proves the more general terminal rule. This terminal call uses the ordinary string reduction just established, with the same query ceiling and no further matrix terminal.


## 4. Removing the configuration queries

This section follows A §12 with canonical target groups. Let $m$ be sufficiently large. First consider a table on $D^7\times Z$ for $|D|,|Z|\le m$ under a subgroup of $\operatorname{Sym}(D)\times\operatorname{Sym}(Z)$ whose kernel on $D$ is a Young subgroup on $Z$ (the full product of symmetric groups on its orbits). Let $\theta$ denote the thickness of the initial image on $D$.

Apply A Lemma 12.2 to the current image on $D$. If its thickness is at most $m^{3/4}$, finish by the oracle reduction of Section 3 with rows $D^7$. Otherwise the lemma gives a giant representation through that image on $k\le m$ letters in $s<m^{1/4}$ parts of size greater than $m^{3/4}$, with kernel in the row image of thickness at most $m^{3/4}$. Each part size is at most $\theta$. For large $m$ this meets F2's threshold even with $n$ of order $m^8$.

Apply F2. In every reduced group the image on $D$ has thickness at most $m^{3/4}$, by the kernel bound and the embedding of its giant image in $S_2\wr S_s$. Here we use the maximum bound on thickness in an extension from A §5. Its column kernel remains Young, since requiring letters on a union of kernel orbits just refines the equal-column partition. The auxiliary graph action of F2 has thickness at most $\max(s,4)$. Use the oracle reduction on all these calls. Only the at most $s$ part queries of F2 can exceed $m^{3/4}$. A proper single continuation preserves the column kernel and decreases the order of the row image, hence there are at most $1+\log(m!)$ stages. In all, work and calls are $m^{O(\log m)}$, all queries have size at most $\theta$, and at most $m^3$ exceed $m^{3/4}$.

Now let the input be a homogeneous, non-6-homogeneous configuration of arity seven on $m$ points. Take maximal homogeneity $1\le h\le5$. Try every ordered injective $h$-tuple $(u,v)$, with $v$ its last entry, moving it to the first $h$ slots. As in A Theorem 12.1 the pair colors off the diagonal over $u$ on the remaining points including $v$ are regular of equal in- and out-degree within each color. There are at least two colors.

1. If each degree is at most $m/2$, sort the other vertices by pair color from $v$ into standard intervals. The remaining product of symmetric groups has thickness at most $m/2$.
2. Otherwise the unique dominant color is symmetric. Its complement off the diagonal gives a regular graph of degree $1\le a<m/2-1$. Nonadjacent pairs have a common fixed number of common neighbors by coherence. If this number is zero the graph is a union of equal cliques. Send them to standard blocks with the clique of $v$ distinguished. Both size and number of cliques are at most $m/2$, giving the required thickness for the residual wreath action.
3. If the number is positive, put the $a$ neighbors $D$ of $v$ and the other unpinned points $Z$ in standard intervals. Canonize incidence between $D$ and $Z$ under their full symmetric groups by the preceding table procedure, ignoring the first six row coordinates. Its queries are on at most $a$ points. Apply its transporter and retain the **target** stabilizer. Its kernel on $D$ permutes equal columns. Every column has a neighbor, and each neighbor has degree $a$, so each kernel orbit has size at most $a$. The image on $D$ also has thickness at most $\max(a,4)$. Thus the target group has thickness at most $m/2$.

For every trial canonize the entire configuration in this residual group using the table procedure on all points with a singleton column set, encoding at each seven-tuple the colors of all initial segments. Corresponding pinned trials on relabeled inputs give the same preliminary target structures. Their remaining identifications differ by elements of the indicated target groups, so the final tables agree. Minimize over the full labeled tables and keep all tied maps. Isomorphisms permute trials and transport these maps, which proves the full coset assertion.

There are at most $2m^5$ table calls. Brute force for bounded sizes and palette compression as in Section 3 give a recurrence for a monotone cost bound

$$
f(m)\le m^9 f(\lfloor m/2\rfloor)+m^{c\log m} f(\lfloor m^{3/4}\rfloor).
$$

Local work is included by increasing $c$. For $L=\log m$, taking $C$ sufficiently large makes both $9L+C(L-1)^2$ and $cL^2+9CL^2/16$ at most $CL^2-1$ for all sufficiently large $L$. Increasing the initial constant gives $f(m)=2^{O(\log^2 m)}$. This closes the recursion without using a canonization oracle. Theorem F follows.

