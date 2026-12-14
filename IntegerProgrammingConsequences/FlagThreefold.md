# Prescribed integral homology in three-dimensional flag complexes

**Theorem.** For every finite abelian group $A$, there is a simply connected, three-dimensional flag complex with a four-colorable graph on

$$
O\!\left(\sqrt{\log(2|A|)}\right)
$$

vertices whose sole possibly nonzero reduced integral homology is $H_2=A$. Given the orders of cyclic summands in binary, the graph is constructible in polynomial time. More precisely, for $A=\bigoplus_\nu\mathbb Z/N_\nu$, the homotopy type is the wedge of mapping cones of maps $S^2\to S^2$ of degrees $N_\nu$.

In particular the numbers of integral homology types and homotopy types on exactly $n$ vertices in this class are both $2^{\Theta(n^2)}$. The vertex bound is optimal in the worst case even for cyclic groups.

This strengthens the [unrestricted dimension bound](FlagHomologyTypes.md). It uses the array from the [toric fiber construction](ToricHomologyTypes.md), combining the row index of the array and a spatial coordinate into one vertex label. Related work includes [Newman's construction for general complexes](https://arxiv.org/abs/1707.09271), [his bounds on homotopy types](https://arxiv.org/abs/1804.06787) and [Adamaszek's classification of small flag complexes with first homology torsion](https://arxiv.org/abs/1208.3892).

## 1. A grid of integer generators

Omit trivial factors and concatenate the binary expansions of the $N_\nu$, each read from the leading bit. Mark the start and end of every block. Take $k$ minimal among positive integers for which these digits fit in a $k$ by $k$ grid. Pad with singleton blocks of value one. Use only padding in the trivial case. Every nontrivial factor uses at most $2\log_2 N_\nu$ bits. Read the grid in order of rows, reversing the horizontal direction in every other row so that consecutive positions are neighbors.

Start with a complete tripartite graph with vertex parts

$$
U=\{*\}\cup([k]\times\{0,1,2,3\}),\qquad
V=\{*\}\cup[k],\qquad
W=\{*,X,D,C_0,C_1\}.
$$

The three stars are distinct basepoints and $[k]=\{1,\ldots,k\}$. Its flag complex $B$ is the join of three discrete spaces. Thus $B$ is homotopy equivalent to a wedge of $16k^2$ two-spheres. A basis for $H_2(B)$ consists of the difference tensors

$$
((i,a)-*)\otimes(j-*)\otimes(c-*).
$$

Here $i,j$ give a grid position and $a,c$ a slot in a four-by-four array there. We write $e_{ac}$ when the position is clear.

Each added vertex is joined to selected subsets of the three parts, each of size at least two. There are no edges between added vertices. The flag complex $L$ of the resulting graph is obtained by attaching cones on the joins of the three selected sets. These links are again wedges of two-spheres up to homotopy. By excision and the exact sequence of the pair, the reduced homology of $L$ is the kernel in degree three and cokernel in degree two of the map

$$
\bigoplus_{\text{added vertices }v} H_2(\operatorname{link}_L v)
\longrightarrow H_2(B)
$$

given by inclusions up to signs. Equivalently $L$ is the homotopy cofiber of the corresponding map from a wedge of two-spheres to a wedge of two-spheres. Indeed one may homotope all link maps to agree at chosen basepoints and collapse the tree of cone edges over those basepoints. In particular $L$ is simply connected.

## 2. Local arithmetic

For fixed $i$, one added vertex can impose one relation pattern simultaneously at the positions $(i,j)$ for **any** nonempty subset $J$ of column labels. Select $\{*\}\cup J$ in $V$ and a pair in each of $U,W$. In $U$ use symbols with first index $i$ and possibly the star. The difference tensors of the link give one relation per $j\in J$. A pair containing a star selects an ordinary symbol and a pair of ordinary symbols takes their difference. The available relations are therefore a single slot set to zero, equality of two slots in one array row or column, and the vanishing of an alternating sum on a rectangle.

Index positions linearly by $t$ starting at zero. Put $O=C_{t\bmod 2}$ and let $I$ be the other $C$ column. First impose

$$
e_{0D}-e_{0I}-e_{1D}+e_{1I}=0,\qquad
e_{1I}=0,\qquad
e_{1D}=e_{3D}=e_{3I}=e_{0I}.
$$

Each chain of equalities means the successive pairwise equalities. These relations give $e_{0D}=2e_{0I}$. Next impose

$$
e_{0O}-e_{0D}-e_{2O}+e_{2D}=0,\qquad e_{2D}=0.
$$

For bit one set $e_{2O}=e_{2X}=e_{0X}$. For bit zero set $e_{2O}$ and $e_{2X}$ separately to zero. Set every unused slot in rows one through three to zero. We obtain

$$
e_{0O}=2e_{0I}+\text{bit}\cdot e_{0X}.
$$

Set $e_{0I}=0$ at every block start and $e_{0O}=0$ at every block end. All these instructions require only a constant number of added vertices per grid row $i$. Group the positions by bit, parity, start and end markers and use one vertex for each required relation in each nonempty group.

## 3. Transferring values between positions

Within each block identify consecutive copies of $e_{0X}$ and identify each output with the next input. The latter two slots have the same column label since the roles of $C_0,C_1$ alternate.

* For each pair of horizontally adjacent columns $j,j+1$ and each $c\in\{X,C_0,C_1\}$, let $R$ be the set of rows requiring this identification of slot $(0,c)$. If $R$ is nonempty add one vertex with selected sets $\{*\}\cup\{(i,0):i\in R\}$, $\{j,j+1\}$ and $\{*,c\}$. This gives precisely one difference per required row. The direction of traversal affects only its sign.
* At each vertical change from row $i$ to $i+1$ in column $j$, each required identification uses one vertex selecting $\{(i,0),(i+1,0)\}$, $\{*,j\}$ and $\{*,c\}$. There are only $k-1$ such changes.

Thus the whole construction takes $O(k)$ vertices. Its clique number is four, and the added vertices form the fourth color class.

## 4. Verification and counting

At each position the local arithmetic eliminates the twelve slots below row zero and the two slots $e_{0D},e_{0O}$ by unit pivots. This leaves the input and block generator. The input at the first position is zero. Every subsequent input in a block is determined by the previous output, and the block generators are identified along a path. These are again unit pivots. The last output equals the integer represented by the block times the common generator by binary evaluation, and the end relation sets this multiple to zero. Thus the presentation is square and integrally equivalent to the block orders on the diagonal with extra ones. The kernel vanishes and the cokernel is $A$.

Integral basis changes on the two wedges of spheres are realized by homotopy equivalences. This follows from the Hurewicz isomorphism in degree two, which also ensures that the matrix determines the homotopy class. The diagonal form therefore gives the claimed wedge of mapping cones, since the unit summands are contractible.

For all large $n$, every cyclic order up to $2^{cn^2}$ for a sufficiently small absolute $c>0$ fits in at most $n$ vertices. Attaching leaves to a single vertex pads to exactly $n$ vertices while preserving the properties above. Distinct cyclic orders give distinct homology and homotopy types. There are at most $2^{\binom n2}$ labeled graphs, giving the reverse bound and the claimed worst-case optimality.
