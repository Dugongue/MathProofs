# Canonizing a graph by successive restrictions across a cut

Consider a bipartite adjacency matrix between two vertex classes. Vertices with identical rows are interchangeable as far as this matrix is concerned. They can still have very different roles in the rest of the graph. We use the action on **distinct rows** to control the cost of comparing the matrix, while retaining every constraint on the original vertices. After fixing one matrix, the action on the distinct columns can become small enough to govern the next matrix.

Here all colors have fixed names. We allow a color on each vertex and on each ordered pair of vertices. An ordinary graph uses two pair colors. For a cut, we store both directed colors together in each entry of the cross matrix. A canonical labeling gives a numbered copy identical on isomorphic inputs, one map onto that copy and generators for the full automorphism group there.

## 1. A sufficient condition

Fix integers $d\ge 1$ and $b\ge 0$. Write $\mathcal G_d$ for the groups whose nonabelian composition factors have order at most $d$. In particular all solvable groups qualify. Call an action **eligible** if the pointwise stabilizer of some ordered tuple of at most $b$ points in its induced permutation group belongs to $\mathcal G_d$. The empty tuple is allowed.

Use a deterministic polynomial-time rule invariant under isomorphism to select an ordered cut $A,B$ of the current input into nonempty parts. The rule also selects ordered partitions $(A_i)_i$ of $A$ and $(B_j)_j$ of $B$. A rule may stop instead on a class with a polynomial-time canonical labeling algorithm. The rule applies to the current colored input, including the colors introduced at earlier cuts.

For each pair $i,j$ let $M_{ij}$ be the cross matrix on $A_i\times B_j$. In the input passed to the child on $A$, keep the old colors, record the part indices and append to the pair colors within $A_i$ the bits

$$
 [M_{ij}(x,\cdot)=M_{ij}(x',\cdot)] \qquad (x,x'\in A_i)
$$

for every $j$. Use zero outside the indicated parts. Do the same on $B$ with column equality for each $i$. Denote the children by $A^+,B^+$. These decorations record equivalences within individual parts. They do not name the classes of an equivalence.

Write $R_{ij}$ and $C_{ij}$ for the row and column classes. Each matrix descends to a table $D_{ij}$ on $R_{ij}\times C_{ij}$ with distinct rows and distinct columns. To see distinctness, any witness column distinguishing two rows has an entire column class with the same distinction. The argument for columns is symmetric.

For a set $S$ of part pairs put

$$
 L_S=\{g\in\operatorname{Aut}(A^+)\times\operatorname{Aut}(B^+)
       \mid gM_{ij}=M_{ij}\text{ for every }(i,j)\in S\}.
$$

These groups act on every $R_{ij}$ and $C_{ij}$. Start with $S$ empty. Adjoin any pair outside $S$ on which **either** the action of $L_S$ on $R_{ij}$ **or** its action on $C_{ij}$ is eligible. Stop when no pair can be added.

**Theorem 1.** If at each cut this procedure reaches all pairs, the graph has a deterministic polynomial-time canonical labeling, including the full coset of labeling maps. The test and the labeling can be performed together. Each child is canonized once. The other quotient action at an eligible step is unrestricted, as are the kernels on both sides.

The theorem also applies to a supplied decomposition when that decomposition is part of the structure to be preserved. Using a noninvariant decomposition to canonize the underlying graph would require a separate argument.

Eligibility passes to subgroups, by intersecting the tuple stabilizer with the subgroup. Indeed $\mathcal G_d$ is closed under taking subgroups and quotients. Intersecting a composition series with a subgroup gives successive sections embedding in the original factors, and refining these sections proves the subgroup assertion. For quotients use the images of the series. Consequently, if some order reaches all pairs, every maximal run does. At a premature stop the first missing pair of a successful order would still be eligible.

## 2. Canonical images under a group

Use left actions. On a fixed ordered domain and under a fixed group $L$, a canonical image of $X$ is a member of $LX$ depending only on this orbit. It need not be the least member in any particular order. We keep a map $g$ taking $X$ to the chosen $Y$, together with $L_Y$. All such maps form $L_Yg$.

Three conventions will be useful.

* When a part of the data has been fixed, apply the chosen map to **all** data and continue under its output stabilizer. Different winning maps give one orbit under that stabilizer.
* For an action through a homomorphism, lift the chosen map and take the full inverse image of the output stabilizer. This includes the whole kernel. In particular, movements on the two sides of a table can remain correlated throughout.
* To canonize under $L$ using a subgroup $H$ of small index, write $L=\bigcup_t Hg_t$. Canonize $g_tX$ under $H$ for each $t$ and choose the least of the resulting images. The collection of $H$-orbits examined depends only on $LX$. If $u_*$ is one winning map and $u_t$ are the maps from the winning branches, adjoin $u_tu_*^{-1}$ to the generators of $H_Y$. These generate $L_Y$, since every $v u_*$ with $v\in L_Y$ lies in a winning branch and differs on the left from its winning map by an element of $H_Y$.

Ordinary permutation group operations suffice for orbits, stabilizers of ordered tuples, generator compression, and lifting image elements with their kernels. For the last operation one may use the generators of the joint action on the original and image domains, fixing the image domain pointwise for the kernel. See [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). To test eligibility, examine tuples in fixed coordinate order and use [Luks's composition series algorithm](https://ix.cs.uoregon.edu/~luks/compfac.pdf). A simple factor of prime order is cyclic, and the other factors are tested by their orders. A simple abelian factor can also be recognized directly by testing commutation modulo the next subgroup.

Every choice made on a fixed numbered group can be made independently of its generators. For example, at each point in order, take the stabilizer of the preceding points and record the lexicographically least permutation for each attainable image of the current point. Successive point stabilizers find these permutations, which together generate the group. Auxiliary choices below use only such fixed data, or data already canonized.

## 3. Strings and matchings

We recall the one-sided matching argument, closely related to Miller's canonical intersection. See [Wiebking, §4.2, Lemma 4.8](https://publications.rwth-aachen.de/record/821407/files/821407.pdf#page=58) and [Babai and Luks, §4.2](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf#page=8). We give the recursion for the convention on nonabelian factors used here.

**Lemma 2.** Suppose $L$ acts on two disjoint sets $U,V$ preserving each, with $L^U\in\mathcal G_d$. A bijection $f:U\to V$ can be canonized under $L$ in polynomial time with all maps. The same holds for a string on $U$ with a fixed alphabet.

**Proof.** View $f$ as a matching. Process its restriction to a current invariant subset $W$ of $U$. In the singleton case minimize the partner by its orbit, retaining its stabilizer. For a string the singleton color is already fixed. In the intransitive case process the orbits in order of their least elements, fixing the output on each before the next.

In the transitive case of size $m>1$, choose an invariant partition into $r>1$ blocks that admits no coarsening other than the one-block partition and itself. Start with singletons. For every two different blocks take the least invariant equivalence identifying them, by closing their translates under the generators and taking equivalence closure. Use the first strict coarsening that retains at least two blocks and repeat. When none exists the induced action is primitive.

By [Babai, Cameron and Pálfy](https://doi.org/10.1016/0021-8693(82)90323-4) the block image has order at most $r^{c_d}$ for a fixed integer $c_d$. Branch over the cosets of the kernel of this image. In each branch process the $r$ blocks in fixed order under the kernel and its successive stabilizers. Compare the resulting whole restrictions, combining all ties as in Section 2. The target partners of different blocks require no independent choices, since each surviving group acts on the entire target.

The branching step gives at most $r^{c_d+1}$ calls on $m/r$ points. Their total potential with exponent $c_d+2$ is at most $m^{c_d+2}/r$. An intransitive split into two or more pieces also strictly decreases the integral potential. All local operations are polynomial in the input size. This proves the lemma. $\square$

## 4. Distinct column words

**Lemma 3.** Let $G\in\mathcal G_d$ act on a set $R$ of coordinates. An explicitly listed family of words on $R$ over a fixed ordered palette can be canonized as an unordered multiset under $G$ in polynomial time with all maps. The palette may have polynomially many occupied colors.

**Proof.** Order the orbits of $G$ consecutively. Within each orbit use a depth-first order of a tree obtained by recursively splitting transitive sets into primitive systems of blocks as in Lemma 2. Inside a block use its setwise stabilizer, which is transitive there. All these choices are made in the fixed numbered coordinate system.

A prefix cuts at most one orbit. At a node with $r$ children the action on those children has at most $r^{c_d}$ possibilities. Once that action is specified, there is at most one partially read child, and its possible further images are governed by a translate of its setwise stabilizer. The product of child counts down a path is the size of the starting orbit. Thus every prefix has at most $|R|^{c_d}$ translates. A consecutive pair $S\subset S\cup\{u\}$ has at most $|R|$ times as many translates as $S$. List these flags by generator traversal under the original $G$.

At stage $j$ we fix the histograms of word restrictions on all translates of the prefix of length $j$. The empty histogram data at length zero amount to the total multiplicity. Assume the previous histograms fixed. For each translated consecutive flag, each occupied restriction $a$ on its smaller set $S$, and each palette color $z$, record the number of words extending $a$ by value $z$ at $u$. Include zero entries. This is a string on a polynomial-size domain preserved by the current group. Its domain depends only on previous histograms and the fixed flags. The action transports the arguments of $a$ and keeps $z$ unchanged.

Apply Lemma 2 to this string, lifting with the full kernel. Every new histogram is read from any predecessor flag. Conversely the new histograms determine the string, and restriction recovers the preceding histograms. Hence the final stage gives exactly the multiset and its full stabilizer. $\square$

## 5. A single table and the full cut

**Lemma 4.** Let $D$ be a table on $R\times C$ with distinct columns. Suppose $L$ acts on $R,C$ and its action on $R$ is eligible. Then $D$ has a polynomial-time canonical image under $L$ with all maps.

**Proof.** First suppose $L^R\in\mathcal G_d$. Apply Lemma 3 to the set of column words under $L^R$. Lift to $L$, act on the table, and retain the inverse image $L_0$ of the stabilizer of the canonical word set $P$. Order $P$ by its words. The remaining datum is the bijection

$$
 C\longrightarrow P,\qquad c\longmapsto D(\cdot,c)
$$

in these new coordinates. The group $L_0$ acts on both sets, and its action on $P$ factors through a subgroup of $L^R$. Apply Lemma 2 with $P$ as the bounded side, using the inverse bijection. The matching and the word set together recover the table. Every stabilizer of the table preserves both data, so lifting this last result gives precisely the desired coset.

For general eligibility choose the first successful tuple in the numbered row domain. The inverse image of its pointwise stabilizer has index at most $|R|^b$. Use the preceding argument within each coset and combine all ties at the level of the **whole table**. This completes the proof. $\square$

**Proof of Theorem 1.** After the two child calls, transport all matrices into the numbered child copies and start with the product of their automorphism groups. Number each quotient by the least members of its classes. At each step take the first eligible pair and orientation in the fixed order. Apply Lemma 4 to the quotient table, transposing when required. Lift the maps, transport all the remaining matrices and retain the full stabilizer of the chosen output. Because the equivalences have been preserved, fixing the quotient table is equivalent to fixing the original matrix.

Inductively, the retained group is precisely $L_S$ transported into the current coordinates. The numbered child copies, previously fixed tables and current group agree across isomorphic inputs. Their remaining data differ by one element of that group. This proves both the canonicity of each further choice and the exactness of the final group. The original graph determines the cut, the parts and all auxiliary equivalences. Forgetting these decorations therefore keeps the full labeling coset.

The tree has at most $n$ leaves and $n-1$ internal cuts on $n$ vertices. Each path adds at most $O(n^2)$ bits to a pair color. At each cut there are at most $n^2$ tables. The tuple trials of Lemma 4 end before processing the next table, so their costs add over the cuts and tables. This proves the polynomial bound. $\square$

## 6. A cascade of arbitrary length

Let $V_0,\ldots,V_t$ be ordered color classes of size $m\ge 6$, with $t\ge 2$. Put a cycle on $V_0$ and make the other classes independent. There are no other same-parity edges. Between consecutive classes use arbitrary bipartite matrices with distinct rows and distinct columns. All other pairs of classes have empty matrices.

Cut by parity and use the individual classes as parts. The equivalence bits within each part are either equality or universal. The children have immediate canonical labelings, using the cycle order up to dihedral symmetry on $V_0$ and the full symmetric groups elsewhere. Both sides have actions with unbounded alternating factors.

The dihedral action on $V_0$ is solvable, so it starts the procedure with $b=0$. After fixing $M_{01}$, every movement on $V_1$ is determined by the movement on $V_0$, by distinctness of the columns. Thus the induced group on $V_1$ is a quotient of a subgroup of a solvable group. Repeating this argument fixes the full chain. For large $m$ and fixed $d$, each untouched noninitial layer still carries its independent symmetric action until an incident nonconstant table has been processed. The number of successive restrictions can consequently grow without bound.

The example has an uncolored version. Require all consecutive matrices to have row and column sums at least two. Attach to each vertex of $V_i$ one private pendant path of length $i+1$. Repeated deletion of vertices of degree at most one recovers the base, and the attached lengths recover its ordered classes. Every base comparison preserving those classes extends uniquely to the paths.

The hypothesis has a concrete limitation. With just two independent classes, one nonconstant matrix with distinct rows and columns, and no other information, the initial quotient actions are both full symmetric groups. For growing class sizes even a fixed number of point marks leaves unbounded alternating factors. The theorem supplies no general reduction of such a table to eligible ones.
