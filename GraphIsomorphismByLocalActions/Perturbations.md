# Graph isomorphism under a hidden low-rank perturbation of a bounded-degree graph

## The theorem

Fix a nonnegative integer $d$. Let $A$ be the adjacency matrix of a simple undirected graph $X$ on $n$ vertices. Suppose over $\mathbb F_2$ that

$$
A=R+S,\qquad R=R^{\mathsf T},\qquad
\operatorname{rank} R\le k,\qquad \max_x |\operatorname{supp} S_x|\le d.
$$

Subscripts denote rows. The diagonal counts against the error budget. Neither summand is given.

**Theorem.** Given $d,k$ and the graph, one can canonize $X$ and, against any graph $Y$, decide isomorphism, produce a witness when one exists and count all isomorphisms in deterministic time

$$
2^{O_d(k^2)}(n+2)^{O_d(1)}.
$$

In particular $k=O(\sqrt{\log(n+2)})$ suffices for polynomial time, without any lower bound on the sizes of classes of similar rows. For canonization use the same bounds on all graphs being compared. The promise is used for the running time and completeness of the construction. Successful comparisons always certify actual isomorphisms.

A difficulty is that there can be $2^k$ mutually indistinguishable classes by size. Ordering them by brute force costs up to $(2^k)!$. Instead we ask for the majority bits of just a few classes. Even the majority of a singleton can be useful. Errors affect only a limited number of coordinates across all the chosen tests.

## The parameters behind the bound

Make an auxiliary graph on the vertices of $X$ by joining distinct $x,y$ when the Hamming distance of $A_x,A_y$ is at most $2d$. Let $\mathcal C$ be its components and $m=|\mathcal C|$. Equal $R$ rows force membership in the same component, so $m\le 2^k$. We may assume $n>0$.

Let $U$ be the row space of $R$ and $W$ the span of $R_x+R_y$ over auxiliary edges. Write

$$
h=\dim W,\qquad r=\dim(U/W),\qquad
B=\bigcup_{w\in W}\operatorname{supp}w,\qquad u=|B|.
$$

Each edge difference has weight at most $4d$. Taking a basis from these differences proves $u\le 4dh$. Summing along paths shows that rows in a component agree outside $B$. Call vertices outside $B$ ordinary. An ordinary coordinate evaluates on $U$ through $U/W$. Two ordinary vertices giving the same functional have equal columns of $R$, hence equal rows by symmetry. Choosing one ordinary vertex from each component containing one proves $m\le 2^r+u$.

We will prove the sharper bound, with $e=u+2dr$,

$$
(r+1)m^r(e+1)!\,(d+2)^u\,u!\,(n+2)^{O_d(1)}
$$

when $r,u$ are supplied as upper bounds. Here and below an upper bound can replace a parameter throughout. For the rank theorem use length bound $k$ and budgets $4dk$ for **both** $e$ and $u$, since $h+r\le k$. The algorithm never needs $B$, $W$ or the summands.

## Ordering the components

For each $C\in\mathcal C$ let $p_C$ be the coordinatewise majority of its $A$ rows, with a tie giving zero. Choose any $z\in C$ for the argument. Outside $B$, a discrepancy between $p_C$ and $R_z$ at a coordinate costs at least $|C|/2$ errors in that column among rows in $C$. There are at most $d|C|$ errors in total there. Thus at most $2d$ ordinary coordinates disagree.

Take an ordered list of distinct components. Color each vertex by its bits in the corresponding majority vectors. The signature of a component is the multiset of these colors on its vertices. For each distinct signature let $t_i$ count the components having it. The excess is $\sum_i(t_i-1)$.

**Claim.** Some list of length $r$ has excess at most $e$.

Indeed choose representatives of components whose rows give a basis modulo $W$. This is possible since each component gives just one coset and all rows span $U$. Exclude $B$ and all the ordinary coordinates with majority errors for these representatives. This excludes at most $e$ vertices. Equal colors on unexcluded vertices imply equality of evaluation on the chosen basis and on $W$, hence on all of $U$. These vertices have equal $R$ rows and belong to the same component. In particular among components of a given signature at most one can be entirely unexcluded. Each of the other components consumes a different excluded vertex, proving the claim.

Try all lists up to the length bound, including the empty list. Keep those with excess within budget. Sort components by signature using a fixed order on multisets, allowing every ordering within ties. Since $a!b!\le (a+b-1)!$ for positive $a,b$, the number of orders per retained list is at most $(e+1)!$. This family of orders is nonempty and is carried to the corresponding family by every isomorphism.

## From one component order to a sparse graph

Give components distinct ordered names. Refine by repeatedly appending to each vertex color its neighbor counts into every current color, naming the resulting signatures in sorted order. Stop when no cell splits. The cells are equitable, meaning that the degree from a vertex of one cell into any cell depends only on the two cells. Complement each pair of cells with edge density above one half, using the same rule on pairs of distinct vertices within one cell. Leave empty sets of possible pairs alone. Record these decisions and denote the resulting equitable graph by $F$.

Call a cell good if it contains an ordinary vertex. For good cells $P,Q$ fix ordinary $x_0\in P,y_0\in Q$. For ordinary $x\in P$ and **every** $y\in Q$ we have

$$
R_{x,y}=R_{y,x}=R_{y_0,x}=R_{x,y_0}=R_{x_0,y_0}.
$$

The component agreements used here hold at the ordinary coordinates $x$ and $y_0$. There is no assertion of agreement at all exceptional coordinates within a component. On eligible positions in $Q$, the flip minimizes the degree of $x$ by equitability. In particular it does at least as well as flipping by the displayed constant. Summing over good $Q$ leaves degree at most $d$ into the good cells. Equitability transfers this to every vertex of $P$. Thus removing the bad cells, totaling at most $u$ vertices, leaves maximum degree at most $d$.

Find such a deletion of whole cells with budget $u$. If a surviving cell has degree above $d$, choose the first such cell. In cell order choose positive contributions to its degree until the sum exceeds $d$. At most $d+1$ contributing cells suffice. A solution must delete the chosen cell or one of the contributors, possibly itself. Branch on these options, debit the cell size and discard over-budget branches. Stop at the first success in a fixed traversal order. This costs at most $(d+2)^u$ times polynomial work and is invariant given the component order.

## Reconstruction and counting

Order the deleted vertices in all possible ways. Retain their cell names and induced graph in $F$. Color the remaining graph by cell names and ordered adjacency to the deleted vertices. Use [Babai and Luks on canonical labeling](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf) for this bounded-degree graph. To implement ordered colors by plain graphs, attach two new leaves and a private path of length at least two to every old vertex, with distinct lengths for the different color indices. The old vertices have degree at least three and the paths recover their colors. The extra degree is three and the graph size is polynomial. Keep the color dictionary when comparing encodings.

Using the canonical order on the remainder and the specified order on deleted vertices, restore all of $F$ and undo all recorded flips. Minimize the resulting adjacency string over the constructed orders. The family is invariant and every string represents $X$, proving canonization.

For counting fix **one** source component order from the family and one source deleted order. Try the target component orders without repetitions, comparing the ordered refinement data, cell sizes and flip decisions. Use the same deterministic deletion rule. Match the deleted vertices in all orders consistent with their data. In each branch count color-preserving residual isomorphisms by [bounded-valence isomorphism](https://ix.cs.uoregon.edu/~luks/iso.pdf) with successive individualizations. For each next source vertex count the possible target images extending the current choices, choose any successful image and continue. The nonempty fibers at a step have equal size by composition, so multiply these counts. This counts maps of the old vertices only. The same choices produce a witness. Each full isomorphism determines just one target component order and deleted order, and every counted map restores the original adjacency. Sum the branch counts. One can avoid storing duplicate orders by requiring a target list to occupy precisely the positions of the chosen source list in its component order.

All counts have polynomial bit length. The cases of an empty graph or an empty remainder use the unique empty bijection where applicable. This proves the bounds. No bound on $k$ of order $\sqrt{\log n}$ for arbitrary graphs is asserted.
