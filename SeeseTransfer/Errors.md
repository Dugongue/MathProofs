# Collective cancellation on sparse displays

All vector spaces are binary. A supplied predicate is a fixed ordinary MSO formula on a finite host with unary parameters and bounded copying. A host is nonuniversal if these transductions cannot output all finite simple graphs.

Let $H$ be a simple graph on $n$ terminals with $m$ edges. Its edges index marked points called markers. The terminal-edge assignment may be completely external. For terminal $i$ write $s_i$ for the word indicating the edges incident with it. Such a display occurs in a circle graph by using disjoint small arcs for terminals and a chord between the corresponding arcs for every requested edge. The [vertex-minor theorem](https://arxiv.org/abs/1909.08113) supplies the geometry at unbounded rank-width.

## Rank on short pieces

Suppose a supplied binary code $C$ on the markers contains all $s_i$. Only membership of $C$ is required. Under nonuniversality there is a constant $b$ depending on the host and formulas such that
$$
 \dim C\ \ge\ \frac{m}{8(b+1)}.
$$
If $H$ has girth at least $2h$, for any positive integer $h$, then
$$
 m-\dim C\ \le\ b m/h. \tag{1}
$$

To see this, use the column matroid of any generator matrix for $C$. A marker subset is independent exactly when every binary prescription on it extends to a word of $C$. This is ordinary MSO. The finite-field [matroid grid theorem of Geelen, Gerards and Whittle](https://www.math.uwaterloo.ca/~jfgeelen/Publications/grid.pdf) and the [interpretation of grid matroids](../SeeseOneSided/Operators.md) bound the width of these matroids. In detail, unbounded width gives arbitrarily large square-grid cycle matroids as minors. Guess a contraction basis and retained set. Test independence after contraction by adjoining the basis. Circuits of size four in the grid are unit squares. Mark horizontal edges and their row and column indices modulo six. Two horizontal edges in the same square are vertically consecutive. Two horizontal edges in distinct squares sharing a vertical edge and on equal row parity are horizontally consecutive. The residues orient the successors. Restrict to a square subarray, use connectivity along each direction and mark a diagonal and arbitrary entries to read any graph. This contradicts nonuniversality.

Thus there is a subcubic tree on the markers in which the spans of generator columns on the two sides of every edge intersect in dimension at most $b$. Root by subdividing an edge. Detach a lowest remaining subtree containing at least $h$ leaves while that many remain. With $h=1$ detach individual leaves. Each removed piece has fewer than $2h$ leaves, and at most $m/h$ separating cuts are used, with a possible small final remainder. For a piece $P$ let $r(P)$ be the dimension of the projection of $C$ there. Each split increases the sum of projection ranks by at most $b$, since the two smaller spans intersect inside the intersection for the full tree cut. Consequently
$$
 \sum_P r(P)\le\dim C+ b m/h.
$$

A piece of $s$ edges has $r(P)\ge\sqrt{s}$. Indeed it contains the restricted star words, whose rank is the sum over nontrivial components of their orders minus one per component, by the kernel of the incidence map. If this sum is $r$, simplicity bounds $s$ by $r(r+1)/2\le r^2$ for $r\ge1$. Therefore $\sum_P r(P)\ge m/\sqrt{2h}$. Taking $h=8(b+1)^2$ proves the first estimate. At girth at least $2h$ each piece is a forest, so $r(P)=|P|$, proving (1).

## Reading only a few collective queries

For a set $z$ of markers let $\partial z$ be the terminals of odd degree in that edge set. Suppose a supplied family $\mathcal Z$ consists of marker sets of at most $r$ edges, for fixed $r\ge1$, and a supplied test gives $\partial z$ for every $z\in\mathcal Z$. The family can depend on the instance. It need not be closed under sums.

**Theorem.** Along displays of girth tending to infinity in a nonuniversal host, at most $2rn$ markers belong to the union of these queries for all sufficiently late displays. Thus a superlinear number of touched markers forces ordinary universality even if each marker is used only once.

Put $D=\operatorname{span}\mathcal Z$, $d=\dim D$ and $M'$ equal to the union of the supports. A basis selected from the family has the same union, so $m'=|M'|\le rd$. Supply the following code on $M'$ by a test on the word $y$ given by
$$
 \exists X\subseteq V(H)\quad\forall z\in\mathcal Z\quad
       z^\top y=(\partial z)^\top X.
$$
Terminal and marker sorts are marked. Both dot products have bounded support on the tested side since $|\partial z|\le2r$. Every restricted star is a word, by taking $X$ a singleton. For a fixed $X$ the solution set has dimension $m'-d$ as an affine space, so the code has dimension at most $m'-d+n$. Apply (1) on the restricted graph with a fixed integer $h>2br$, using the width bound for this new supplied code. For sufficiently late displays,
$$
 d-n\le bm'/h\le brd/h\le d/2 .
$$
This proves the assertion.

One may replace the growing girth assumption by growing minimum nonzero weight of $D\cap\ker\partial$. Indeed the orthogonal complement of the displayed code is precisely $D\cap\ker\partial$, by taking first $X=0$ and then all singleton $X$. Absence of a nonzero dual word on a piece implies full projection rank there. No claim is made for a family consisting of short cycles with identically empty answers.

Such sparse target graphs can have arbitrarily large edge-to-vertex ratio. For any fixed $g\ge3$ take a random simple graph on $n$ vertices with edge probability $n^{-1+1/(2g)}$. The expected edge count is of order $n^{1+1/(2g)}$ and the expected number of cycles of length below $g$ is at most $g n^{1/2}$. Some graph attains at least the expected difference. Deleting one edge from each short cycle gives the conclusion, and choosing increasing $g$ gives the required sequence.

## A source of queries

Use the [pivot relation](../SeeseGrowth/Pivots.md) with final adjacency $B$. For input $1_z$ on marker sites, test for a certified inverse trial $M(x,y)=(1_z,Y)$ with $y=Ax$ as in the inner span argument there. This is a supplied family since $z$ has bounded size and the certificate tests are fixed. On success $Y|W=\partial z$ on the terminal set $W$. The theorem allows the certificates to depend on each entire query.

In a Schur presentation $B=Q+M^\top P^{-1}M$ over the binary field with invertible hidden block $P$, there is an even simpler case. Suppose the entries of $Q,M$ are supplied. All bounded queries with $Mz=0$ are recognizable by bounded XOR, and $Qz$ gives the answer. Neither $P^{-1}$ nor products on arbitrary large inputs are needed.

## Nonlinear response lists

The estimates allow a supplied family $F$ containing zero and all the stars without being a space. Suppose $|F+F|\le K|F|$ with $K$ fixed. Its linear span is supplied and
$$
 \dim\operatorname{span} F\le \log_2|F|+\log_2 K+K^5 .
$$
Here is a proof of the finite sumset estimate. Choose nonempty $X\subseteq F$ minimizing $\lambda=|X+F|/|X|$. For a finite nonempty set $T$ order its elements $t$ arbitrarily. Let $X_t$ consist of those $x$ with $x+t$ new in the successive union of $X+t$. The new contribution of $X+F+t$ is at most $|X+F|-|(X\setminus X_t)+F|$, since every discarded translate was covered earlier. By minimality this is at most $\lambda|X_t|$. Summing gives $|X+F+T|\le\lambda|X+T|$. Iteration yields $|5F|\le|X+5F|\le K^5|F|$, where $jF$ denotes a $j$-fold sumset. This is the minimal-growth-set argument for Plünnecke's inequality.

Take $Y\subseteq4F$ maximal with $F+y$ pairwise disjoint. Then $|Y|\le K^5$ and $4F\subseteq 2F+Y$ by maximality. Thus $2F+\operatorname{span}Y$ is closed under addition and equals $\operatorname{span}F$. Every word is a sum of at most $2+4\lceil K^5\rceil$ members of $F$, giving the ordinary MSO test. Counting words proves the dimension bound. In particular on growing-girth displays nonuniversality forces
$$
 \log_2|F|\ \ge\ m-bm/h-\log_2 K-K^5
$$
whenever girth is at least $2h$.

If instead a nonempty supplied $F$ is invariant under translation by every star, its stabilizer $\{z:F+z=F\}$ is a supplied code containing the stars and has size at most $|F|$. The same argument applies with no doubling hypothesis or additive loss.
