# Growth rates from the grids of simple permutations

A permutation class is a set closed under taking patterns, that is, deleting entries and retaining relative order. Write $c_n$ for its number of permutations of length $n$. A permutation is simple if its only nonempty consecutive segments whose values form intervals are singletons and the whole permutation.

A monotone grid specifies a fixed finite array of increasing, decreasing or empty cells. One cuts positions into consecutive columns and values into consecutive rows, requiring the indicated behaviour in each cell. The row-column graph has a vertex for each row and column, with an edge for each allowed cell. A pseudoforest is a graph with at most one cycle per component.

**Theorem.** Fix any finite list of monotone grids with pseudoforest row-column graphs. The limit of $c_n^{1/n}$ exists and is finite under either of the following hypotheses.

1. Each member of the class fits some grid on the list. No finite basis is required.
2. The class has a finite nonempty forbidden basis, and each of its simple permutations of length at least four fits some grid on the list.

In the second assertion the grid hypothesis applies only to the simple quotients. Substitution trees can have arbitrary depth.

This is a sufficient condition for [Pantone and Vatter, Question 2.4](https://arxiv.org/pdf/2610.30369). The general finitely based question remains open here. The proof first approximates a gridded permutation by deleting few points. To use this for substitution trees we perform the deletion only at one root, after separating out the effect of recursive substitutions.

## 1. Cutting cycles

By [Bevan, Brignall and Ruškuc, Proposition 2.4](https://arxiv.org/pdf/2410.05834) we may replace each grid by a pseudoforest grid in which the signs of the allowed cells are products of a row and a column sign. Orient each row's value order and each column's position order by those signs. Within each cell the two oriented orders agree. Thus the points on each edge of the row-column graph occur in the same order in the lists at its two ends. Conversely, such lists determine a gridded permutation, by matching occurrences of each edge in order.

Join points on a common line (row or column) by a directed arc from earlier to later in its oriented list. A sequence of pieces can be concatenated by concatenating their lists at every line. Every gridded permutation is the concatenation of the strongly connected components of this digraph in any topological order.

A **template** splits each line into a bounded ordered list of sublines, each holding a consecutive part of the oriented list. It specifies allowed pairs of sublines above allowed cells. We use only templates whose graph on sublines is a forest and for which the pairs above any one cell form an order-preserving matching. Thus lists agreeing on the order of each refined cell still agree after merging sublines. Empty sublines and cells are allowed.

**Cutting lemma.** For each integer $q\ge 2$ there is a finite family of templates for each grid such that deleting at most $m/q$ points of any $m$-point gridding leaves a concatenation of pieces each fitting one of those templates.

First consider only the cells of a cycle. Split into strongly connected components. A singleton needs just one edge. In each larger component use the distance layers $B_1,\ldots,B_t$ of [Bevan, Brignall and Ruškuc, Section 3.3, Proposition 3.11](https://arxiv.org/pdf/2410.05834). With the starting point chosen there, $B_i$ consists of points at directed distance $i-1$ and lies in cell $i$ in cyclic numbering. In particular an arc from $B_i$ to $B_j$ forces $j\le i+1$.

Delete a least populated residue class of layer indices modulo $q$, measuring population by the total number of points. The remaining runs of consecutive layers concatenate in descending order of their indices, since across a gap all arcs point from larger to smaller indices. Each run has at most $q-1$ layers and fits a path template. Indeed, on each cycle line group the consecutive layer indices using that line into pairs or singletons. The groups are intervals of its list in descending group order, by the same arc inequality. Use one subline per group. Each layer then gives one refined edge, and consecutive edges share just their common subline. Repetitions of a cell are ordered the same way at both ends. This is the path refinement in the proof of Lemma 3.13 of the same paper, applied to a run.

Now restore trees attached to the cycle. At each cycle line the surviving cycle entries have piece indices nondecreasing along its list. Extend these indices monotonically to the other entries there. At the next line outwards the order on the connecting cell agrees, so extend again. Continue outwards. Use any constant index if there are no prescribed entries, introducing a single empty piece first if needed. This makes the entire gridding a concatenation in the prescribed order. Within each piece extend its subline divisions in the same way. At a new line give the points on its parent edge the subline indices they have at the parent and extend monotonically over the whole line. Each new subline thus has at most one parent, so the refined graph stays a forest. The number of sublines per line is bounded in terms of $q$ and the original grid. For a tree component one piece with no splits suffices. Disjoint components can be concatenated in any order. This proves the lemma.

## 2. Counting bounded inflations of the pieces

Fix the finite grids and templates, and an integer $H\ge 1$. Let $\mathcal E$ consist of the permutations obtained by taking a concatenation in one grid as above, forgetting the gridding, and replacing each point by an arbitrary nonempty permutation of length at most $H$. Such a replacement is an inflation, with each block consecutive in both positions and values. The empty permutation is included.

**Counting lemma.** Every subclass of $\mathcal E$ has a rational ordinary generating function.

Here are details of the encoding, including the removal of ambiguities. Within a template the union of the oriented subline orders is acyclic. Indeed the lists of a forest can be merged into a common linear order by adding lines outwards from a root. The new list and the order constructed so far agree on their intersection, the points of the parent edge. Hence a piece can be written as a word of refined cells in such a linear order. Conversely a word gives the lists on the sublines by restriction, and then the coarse lists by joining sublines in their prescribed order.

Label each letter also by its inflating block. There are finitely many possible labels. A subsequence within a word of the same template gives a pattern, as does a subsequence of pieces with this relation on matched words. Higman's lemma applied twice, with the finite choices of grid and template treated by equality, makes $\mathcal E$ well-quasi-ordered. It is hereditary since one may restrict the words and shrink or remove individual blocks. Consequently every subclass is specified within $\mathcal E$ by finitely many forbidden patterns, the minimal excluded members of $\mathcal E$.

We give a unique regular encoding using monadic second-order logic on finite words. The standard word theorem that such sentences define regular languages follows by encoding set variables as extra bit tracks and individual variables as singleton tracks. Atomic tests are regular, Boolean operations preserve regularity, and existential quantification projects away a track.

Use one letter per inflated block, weighted by its positive length. Record the grid, template, refined cell, block permutation, and a bit indicating the start of a piece. The grid is constant and the template constant within a piece. Both orders of the decoded quotient are definable on this word. On a common line compare piece order first, then subline index, then word order, reversing the result for a negative orientation. Different columns determine position order and different rows determine value order. The inflated permutation is equally available in the logic by taking up to $H$ copies of each letter, ordered internally by the recorded block. Quantification over its points amounts to a finite choice of copy index and quantification over letters, and a set of points uses one track per copy. Thus avoidance of each relative forbidden pattern is testable.

For precision the following rules choose one representation.

* Annotate the decoded permutation in position order by a grid choice, starts of inflation blocks, and a template and refined cell for each block. Require the blocks to be intervals in both orders of lengths at most $H$. On the quotient require a valid coarse gridding and, separately on each strongly connected component of its oriented digraph, a valid template assignment. Each component must use a single template, and the subline indices must be nondecreasing on each oriented line restricted to that component.
* Choose the lexicographically least valid annotation in position order, using fixed finite orders on the data. Every represented permutation has a valid annotation because a strongly connected component lies within a single concatenated piece and can inherit its template. Conversely each valid annotation can be encoded by concatenating the components in topological order and using the forest construction inside each.
* Require the word pieces to be exactly these components. Order them by repeatedly taking the available component with earliest minimum position in the quotient. Inside each component use the same rule on points for the subline orders, breaking ties by quotient position.

All tests are monadic second-order tests. For the first two rules, alternative annotations are finite collections of unary sets on the inflated points. Block starts specify the consecutive blocks, their first positions represent quotient points, and validity uses order comparisons and reachability. Reachability from $x$ to $y$ says every set containing $x$ and closed under outgoing arcs contains $y$. For the last rule, at each piece start check that its component has no incoming arc from another remaining component and that no other available component has smaller minimum position. The same suffix test works within a piece for the subline orders. These tests require no quantification over alternative linear orders. The least annotation and the two deterministic orders fix the entire word, including the block patterns. This proves uniqueness.

The resulting regular language has rational weighted generating function by the finite automaton transfer matrix, with weights $z^j$ for blocks of length $j$. This proves the counting lemma.

## 3. A single layer of substitutions

For an infinite proper class $\mathcal C$ put

$$
L=\liminf_{n\to\infty} c_n^{1/n},\qquad U=\limsup_{n\to\infty} c_n^{1/n}.
$$

We have $1\le L\le U<\infty$ by heredity and the Marcus–Tardos theorem. Finite classes already have limit zero. Every subclass of $\mathcal C$ with rational generating function has upper growth at most $L$. Indeed an infinite such subclass has a proper growth rate by [Pantone and Vatter, Proposition 2.2](https://arxiv.org/pdf/2610.30369), since deleting the last entry gives the required polynomial bound on consecutive ratios.

For fixed $H$ consider the members of $\mathcal C$ expressible as inflations of permutations fitting the given grids, using blocks of size at most $H$. Their upper growth is at most $L$. To see this, fix $q>2H$ and apply the cutting lemma to the quotient, deleting also the corresponding whole blocks. From a permutation of size $n$ this deletes at most $\delta n$ entries for $\delta=H/q$. The remainder belongs to $\mathcal C\cap\mathcal E$ for the resulting templates. Its counts $a_n$ therefore have upper growth at most $L$. The original counts in this single layer are bounded by

$$
\sum_{0\le j\le\delta n}\binom nj^2 c_j a_{n-j},
$$

since the missing positions, values and their induced permutation determine the reconstruction. With $c_j\le K^j$ for $K\ge 1$ and $a_i\le C_\epsilon(L+\epsilon)^i$, the upper growth is at most

$$
\exp(2h(\delta)) K^\delta (L+\epsilon),\qquad
h(x)=-x\log x-(1-x)\log(1-x).
$$

Let $q$ tend to infinity and then $\epsilon$ to zero. This proves the bound and, by taking $H=1$, proves assertion 1.

## 4. Recursive substitutions

Assume hypothesis 2. Use the unique substitution decomposition of [Albert and Atkinson, as stated in Brignall, Proposition 1.1 and the following paragraph](https://oro.open.ac.uk/23475/1/simples-survey.pdf). Each nonempty permutation is a singleton, a sum or skew sum with first child indecomposable in that operation, or an inflation of a simple permutation of length at least four. The ordered children are unique.

Let $b$ be the largest forbidden length. Give each nonempty member a state recording all patterns of length at most $b$ that occur in it and whether it is sum or skew decomposable. Use only states that occur. Given the root operation, including its quotient, and the ordered child states, the parent state and membership in $\mathcal C$ are determined. Indeed any short pattern uses short patterns in the blocks it meets, ordered according to the quotient. The root determines decomposability, and the first-child convention is checked from its state. In particular any child can be replaced by any member of the same state.

Write $X_i(z)$ for the ordinary generating function of state $i$. Each legal root with output $i$ contributes the product of its child series to $X_i$, with a singleton contributing $z$. These are disjoint contributions by uniqueness. Draw a directed edge from the output to each child state of every legal root.

Suppose $L<U$. Choose $1/U<r<s<1/L$ such that no radius of any of the finitely many state series belongs to $[r,s]$. This is possible by choosing a small interval inside the gap. Call a state divergent if $X_i(r)=\infty$. There is at least one, and all others have finite value at $s$. Divergence passes from a child to its parent by fixing the other children. Choose a sink strongly connected component $D$ of the digraph induced on divergent states. Thus each child outside $D$ of a root with output in $D$ has finite series at $s$.

We use the following observation on returning to a state. A context follows a path of root choices from a state $i$ to a hole of state $i$, filling all off-path children with fixed permutations of their prescribed states. Its cost $d$ is the total number of entries outside the hole. Suppose a collection of positive-cost contexts can be concatenated and read back uniquely after filling the last hole with a fixed member of state $i$. Then

$$
\sum_{\text{contexts}} s^d\le 1.
$$

Otherwise some finite subcollection has weight $W>1$. For words of $p$ contexts the total weight is $W^p$, spread over at most $1+p d_{\max}$ costs. For some fixed $p$ and cost $a$ we get $N$ distinct such words with $Ns^a>1$. Concatenating $t$ of these words and filling the hole gives at least $N^t$ permutations of length $ta+d_0$ for a fixed $d_0$. Since $c_{n+1}\le(n+1)c_n$, the bounded gaps between these lengths cost at most a polynomial factor. Hence $L\ge N^{1/a}>1/s$, impossible.

No legal root with output $i\in D$ can have two children in $D$. Otherwise follow one of them by a fixed return path to $i$ in $D$, fixing all other choices except the second child, which ranges over its entire state. These contexts have a common path of fixed depth and child indices, so unique decoding follows from the canonical substitution trees. Their total weight at $s$ is infinite, contrary to the observation.

Next consider the total contribution $B_i(r)$ of roots with output $i\in D$ and no child in $D$. It is finite. For each possible child state $j$ outside $D$ choose a common finite cutoff $H$ large enough that

$$
X_j(r)\le \sum_{n=1}^{H} [z^n]X_j(z)\,s^n .
$$

This follows from $X_j(r)<X_j(s)<\infty$ for the finitely many relevant states. Multiplying these inequalities at each root bounds its total contribution by that from blocks of length at most $H$ evaluated at $s$. For simple roots of length at least four the resulting sums count distinct permutations by uniqueness, all in the single layer of Section 3 because the simple quotient is a pattern in $\mathcal C$. Their series converges at $s<1/L$. The singleton and the two binary operations contribute finite amounts as well.

Finally take as transitions the roots with exactly one child in $D$, filling all other children concretely and using that unique child as the next state. Give a transition cost equal to its number of entries outside the child. Within $D$ every edge is realized by such a transition, of positive cost. For each $i\in D$ the nonempty first-return walks to $i$ are uniquely readable contexts. The decomposition tree identifies the unique continuing child in $D$, and successive visits to $i$ specify the breaks. Their total weight at $s$ is at most one, so their total weight at $r$ is at most $r/s<1$.

All walks from $i$ back to $i$, including the empty walk, now have finite total weight at $r$ by the geometric series. All walks from $i$ to any $j\in D$ also have finite total weight there, by appending one fixed walk back. Every finite permutation of state $i$ follows such a walk until reaching a root with no child in $D$. Summing over its final state $j$ and multiplying the walk sums by the finite $B_j(r)$ gives $X_i(r)<\infty$. This contradicts divergence and proves assertion 2.