# Reading a vertex-minor through an unbounded rank of short responses

All graphs are finite simple undirected graphs. We use ordinary vertex-set monadic second-order logic (MSO) and calculate matrices over the two-element field. A class has decidable satisfiability if, given a sentence, one can decide whether some member satisfies it. This is equivalent to decidability of the common theory by negation.

The [vertex-minor grid theorem of Geelen, Kwon, McCarty and Wollan](https://arxiv.org/abs/1909.08113) supplies every fixed circle graph as a vertex-minor in every class of unbounded rank-width. The standard use of vertex-minors in this context involves counting modulo two, as in [Courcelle and Oum](https://mathsci.kaist.ac.kr/~sangil/pdf/courcelleoum2004.pdf). We give a sufficient condition under which ordinary logic can read arbitrarily large graphs even if it cannot read the entire vertex-minor. The amount of linear information required is unbounded rank, possibly a vanishing fraction of the number of requested coordinates.

## Graph pairs and changes of coordinates

For adjacency matrix $A$ on $V$ consider the binary space of pairs $(x,Ax)$. At each vertex separately apply an invertible two by two binary matrix to its two bits. Denote the new first and second vectors by $a(x),b(x)$. Require a set $R\subseteq V$ and a graph with adjacency matrix $H$ on $R$ satisfying

$$
 \{(a(x)|_R,b(x)|_R): a(x)|_{V\setminus R}=0\}
     =\{(y,Hy): y\in \mathbb F_2^R\}. \tag{1}
$$

Every vertex-minor permits such a description. For a local complementation at $v$ let $c=Ae_v$, with $e_v$ the unit vector. The new adjacency is $A'=A+cc^\top+\operatorname{diag}(c)$. On graph pairs make the coordinate changes
$$
 x'=x+e_v(Ax)_v,\qquad y'=Ax+\operatorname{diag}(c)x.
$$
These are invertible local shears, since $c_v=0$. Multiplying out gives $A'x'=y'$ and the first-coordinate change is a bijection. Deletion imposes a zero first bit and discards the pair at that position. Future local maps on surviving positions commute with imposing these discarded-coordinate constraints, proving (1) by composition. This is the elementary graph-pair form of the isotropic-system calculation. For related background see [Dahlberg, Helsen and Wehner](https://arxiv.org/abs/1805.05306).

Take disjoint $T,E\subseteq R$. For every two-element subset of $T$ suppose there is a vertex of $E$ whose neighborhood **in $T$** is exactly that pair. Call these vertices probes. There is no restriction on edges inside $E$ or inside $T$. Such outputs are supplied by the circle graph theorem for arbitrarily large $T$ in a class of unbounded rank-width. Draw disjoint chords each cutting off its own small disjoint arc, one chord per vertex of $T$. For each pair draw a new chord joining interior points of the corresponding arcs, using distinct endpoints throughout. It crosses exactly those two original chords. The other crossings are immaterial.

## The rank criterion

Fix a nonnegative integer $k$. Consider the set of responses

$$
 \mathcal D_k=\{a(x)|_T: |\operatorname{supp}(x)|\le k,\
                      \operatorname{supp}(a(x))\subseteq T\}.
$$

**Theorem.** Suppose members of a graph class admit data as above, for the same $k$, with $\dim\langle\mathcal D_k\rangle$ unbounded. There is a fixed first-order interpretation with finitely many unary parameters that produces every finite simple graph from the class. Hence its ordinary MSO satisfiability is undecidable.

Neither the output vectors in $\mathcal D_k$ nor the observed parity sets $b(x)$ have a weight bound. A general binary vector on all of $T$ need not be determined by the responses.

**Proof.** Use the six possible local invertible matrices as unary colors. Add unary parameters naming $T$, a subset $I$ of $T$ and a set $J$ of probes. For a tuple of at most $k$ distinct vertices the bits of $x$ denoting that tuple, and of $Ax$, can be read at any coordinate by first-order formulas. Use equality to tuple entries for $x$ and a fixed Boolean exclusive-or of adjacency bits for $Ax$. Thus $a(x),b(x)$ are readable too. The test that $a(x)$ vanishes outside $T$ is a universal first-order test over vertices.

The interpreted domain is $I$. Two distinct vertices $i,j$ there are adjacent when some $w\in J$ satisfies
$$
 b(x)_w = a(x)_i+a(x)_j
 \quad\text{for every tested tuple with }\operatorname{supp}(a(x))\subseteq T . \tag{2}
$$
Quantification over tuples uses a finite conjunction over lengths zero through $k$. No counting modulo two on unbounded sets is involved.

Choose the data at rank at least the order of the desired graph. Write the response vectors as rows of a matrix. Choose as $I$ the required number of independent columns. Projection of its row space onto $I$ is surjective. For each desired edge on $I$, include in $J$ one probe for that pair. By (1) each such probe $w$ for a pair $u,v$ satisfies $b(x)_w=a(x)_u+a(x)_v$ on every admissible tuple. If a different pair $i,j$ passed (2), the nonzero linear functional with coefficients the symmetric difference of the two pairs would vanish on every projected row and hence on the whole space on $I$. This is impossible. Thus every desired graph is obtained.

Arbitrary parameters can only produce simple graphs, by symmetry and the explicit inequality guard. Require the colors to partition $V$ and $I\subseteq T$ when translating a query. Existentially quantify the unary parameters and relativize a first-order sentence to the interpreted graph. Existence of a finite nonempty graph satisfying the sentence is equivalent to satisfiability of the translation on the original class with a nonempty domain guard. This is undecidable by [Trakhtenbrot's theorem](https://arxiv.org/abs/2104.14445). Alternatively encode a finite structure with one directed binary relation in a simple graph using disjoint unary colors for elements, tuple centers and argument positions. Join centers to position vertices and positions to elements. Define the relation by existence of such a tuple star. Every structure has an encoding and every colored graph decodes to a structure, so the reduction works directly with existential set parameters. $\square$

The proof never tests (1) on hostile parameter choices. It needs (1) only for constructing a witness when the original finite satisfiability question has a positive answer.

**Extensions.** One may use any fixed MSO-definable family of vectors $x$ for which membership in $Ax$ is also MSO-definable, with additional vertex or vertex-set parameters ranging over the family. The two defining predicates need only agree with the intended vectors on the intended witnesses. Replace tuple quantification in (2) by quantification over those parameters, yielding an MSO interpretation. Also, allowing inputs within distance $k$ of a fixed-dimensional subspace, varying by graph, suffices for the original first-order conclusion. Partition the admissible inputs by their chosen reference vector in the subspace. Within each part add one fixed member to every member. The sums have weight at most $2k$, remain admissible and their projected images lose at most one rank per nonempty part. The number of parts is bounded, so the theorem applies with $2k$.

## A test on the eliminated matrix

Partition the vertices into hidden coordinates $D$ and retained coordinates $R$. Suppose
$$
 A=\begin{pmatrix}P&M\\M^\top&Q\end{pmatrix}
$$
with $P$ invertible, and put $Z=P^{-1}M$. Swap the two bits on $D$ and keep them on $R$. The constraint on an input $(z,y)$ is $Pz+My=0$, hence $z=Zy$. Equation (1) holds with
$$
 H=Q+M^\top P^{-1}M.
$$
The inverse of an invertible alternating matrix is alternating, by substituting $v=P^{-1}u$ in $v^\top Pv=0$. Thus $H$ has zero diagonal.

Suppose $H$ has the indicated probes. Join two selectors $i,j$ in an auxiliary graph if the columns $Z_i,Z_j$ have Hamming distance at most a fixed $d$. If the number of selectors minus the number of connected components of the auxiliary graph is unbounded, the theorem applies with $k=d+2$. In fact take $y=e_i+e_j$ and $z=Z_i+Z_j$. Forest edges give independent vectors $y$, by examining a leaf in any nonempty subforest. No upper bound is needed on the sizes of the columns themselves. Nor must any two probes have close columns.

For instance, take $n$ selectors and an even number of hidden vertices at least $n$. Use any invertible alternating $P$ and let $Z_i$ for selector $i$ consist of ones on the first $i$ hidden positions and zeros elsewhere, for $1\le i\le n$. Give the probes arbitrary columns. Take any graph $H$ with the required probes and choose
$$
 M=PZ,\qquad Q=H+Z^\top PZ.
$$
These specify simple graphs with unbounded response rank at $k=3$. For fixed $k$, only the first $k-1$ selector unit vectors can individually be obtained by inputs of weight at most $k$, since the hidden solution for selector $i$ is uniquely its prefix of length $i$. Even the union of any bounded number of Hamming balls of bounded radius contains only boundedly many prefix columns, since distances between them are differences of lengths. Testing differences instead of unit vectors is essential to this calculation.

In contrast, for a fixed displayed elimination one can force the short response rank to vanish by giving the selector columns disjoint supports each of size greater than $k$. Indeed every nonempty sum of them then has weight greater than $k$. This does not preclude a different choice of coordinates or vertex-minor. In particular the argument gives a sufficient criterion, without claiming that arbitrary unbounded rank-width forces it.

## An application without complete probes

A complementary recovery works for graphs locally equivalent to sparse graphs. Suppose a graph class contains graphs locally equivalent to graphs $H$ of maximum degree at most a fixed $\Delta$ and unbounded treewidth. Then its ordinary MSO satisfiability is undecidable.

Use (1) with $R=V$. For every $i$ the pair $(e_i,H e_i)$ has support on at most $\Delta+1$ positions. Each invertible local map preserves the positions of nonzero pairs. Consequently a tuple of at most $\Delta+1$ positions suffices for the **first** vector of its preimage. Test $a(x)=e_i$ and $b(x)_j=1$ by a first-order tuple search to recover each adjacency. Symmetrize the result and exclude loops. This recovers the required graphs on good parameters. Restrict the interpretations to maximum degree at most $\Delta$ by a first-order sentence.

For clarity, the resulting class has undecidable incidence MSO satisfiability by [Seese's bounded-treewidth necessity theorem](https://www.sciencedirect.com/science/article/pii/016800729190054P). Incidence MSO can be evaluated here by ordinary MSO. Color the square of the interpreted graph with $\Delta^2+1$ colors, possible greedily and certifiable by first-order constraints. At a vertex every neighbor now has a distinct color. Name an edge by the endpoint of smaller color and the larger color. An edge set uses one vertex-set variable per larger color and incidence is first-order on the representations. Existentially guessing the coloring and the local maps therefore reduces incidence satisfiability on the interpreted class to ordinary MSO satisfiability on the original one. The parameters that fail to describe a local equivalence cause no error, since Seese's theorem is applied to the entire class of guarded outputs.

A useful relaxation allows $H$ to have a bounded-degree induced subgraph of unbounded treewidth on $R_0$ with arbitrary edges to the rest, provided the outside parts of its columns indexed by $R_0$ differ by bounded weight from vectors in a subspace of bounded dimension. Indeed the preimages of $(e_i,H e_i)$ for $i\in R_0$ then differ in boundedly many positions from one of boundedly many fixed pairs, by local inversion. Name those reference pairs by unary predicates. For each reference pair name the changes in both bits by a bounded tuple with finitely many bit choices. Checking that the modified pair is of the form $(x,Ax)$ would require knowing $Ax$ on the dense reference. Supply the product of each reference first vector by $A$ as an additional unary parameter. With correct parameters one computes the product on every modified first vector by a bounded exclusive-or. The preceding adjacency search now works on the named domain $R_0$. For arbitrary parameters retain the same guards and use the same interpreted-class argument.
