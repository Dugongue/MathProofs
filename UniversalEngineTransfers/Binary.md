# Binary witnesses that preserve topology up to unit error

A common conversion replaces each constraint by a new variable selecting an allowed tuple. Linking that tuple to the original variables by equality preserves discrete feasibility. Even for a free Boolean variable this can disconnect the interval of mixed solutions into two isolated points. We give a different conversion with a uniform error guarantee.

## Construction and theorem

Let each variable $i$ range over a nonempty finite set $A_i$. Write $p_i$ for a probability distribution on it and $D$ for the product of these simplices. List the local forbidden tuples as $e$, each with a nonempty scope $I_e$ of distinct variables and a specified letter $e_i$ for $i\in I_e$. Repetitions in the list are permitted. The original space $X$ consists of all $p\in D$ with

$$
\prod_{i\in I_e}p_i(e_i)=0 \quad\text{for every }e.
$$

Equivalently, every choice of letters from these supports solves the system. This is a union of products of faces. Its vertices are discrete solutions and its edges are single-variable changes between solutions. For Boolean variables the resulting cubical space is related to the solution complexes studied by [Schnider and Weber](https://arxiv.org/abs/2307.03446).

Give each $e$ a new variable with alphabet $I_e$ and distribution $q_e$. For each incidence $(e,i)$ forbid the single pair in which the selector chooses $i$ and the original letter equals $e_i$. The total violation is the nonnegative quadratic

$$
B(p,q)=\sum_e\sum_{i\in I_e} q_e(i)p_i(e_i).
$$

Write $Y_t=\{B\le t\}$.

**Theorem.** Projection $Y_0\to X$ is a homotopy equivalence. For every $0\le t<1$, inclusion $Y_0\hookrightarrow Y_t$ is a homotopy equivalence. The number of new variables is the length of the forbidden list, their alphabet sizes are the scope sizes, and there is one forbidden pair per incidence. The endpoint $1$ cannot be included in general.

The construction is local. One can append any further forbidden lists on old or new original variables, including unary pins, and use the same theorem. This size statement uses the forbidden list representation. Converting a succinct constraint description into that list can be expensive.

## Proof

Put $m_e(p)=\min_{i\in I_e}p_i(e_i)$ and $P=\sum_e m_e$. Projection takes $Y_t$ onto $Z_t=\{P\le t\}$ because each independent selector can choose a minimizer. In particular $Z_0=X$.

**Step 1.** Projection $Y_t\to Z_t$ is a homotopy equivalence at every $t\ge0$. Here are details to handle discontinuous ties. Compact semialgebraic sets are neighborhood retracts by [semialgebraic triangulation](https://www.impan.pl/shop/en/publication/transaction/download/product/84789) and the neighborhood retract property of finite polyhedra. For the latter one may realize the complex as a subcomplex of a simplex, retract a neighborhood in the barycentric subdivision by retaining and renormalizing the weights on its vertices belonging to the subdivided subcomplex, then extend the inverse coordinates of any homeomorphic embedding by the Tietze extension theorem and project to the ambient simplex.

Choose neighborhood retractions $R_Y,R_Z$ for $Y_t,Z_t$, respectively. Empty spaces give an immediate conclusion. For $\delta>0$ define $s_\delta(p)$ by normalizing, separately for each selector, the weights

$$
[\delta+m_e(p)-p_i(e_i)]_+, \qquad [u]_+=\max(0,u).
$$

These are continuous after normalization and have cost $B(p,s_\delta(p))\le P(p)+N\delta$, with $N$ the list length. For all small enough $\delta$, the compact product of simplices restricted by $B\le t+N\delta$ lies in the domain of $R_Y$. Indeed any contrary sequence would have a limit point in $Y_t$ outside this open neighborhood.

Define $g(p)=R_Y(p,s_\delta(p))$. For $(p,q)\in Y_t$, interpolate linearly from $q$ to $s_\delta(p)$ and apply $R_Y$ throughout. Affinity in the selectors jointly gives a homotopy from the identity to $g$ after projection. In the opposite order, the projected $g(p)$ approaches $p$ uniformly as $\delta\downarrow0$, since the retraction moves points of the enlarged sublevel by a uniformly vanishing amount, again by compactness. The straight segments joining these base points therefore lie in the domain of $R_Z$ for sufficiently small $\delta$. Applying $R_Z$ along them gives the second homotopy.

**Step 2.** For $0\le t<1$, $Z_t$ strongly deformation retracts onto $X$. The empty list is immediate. Otherwise fix $\eta=(1-t)/(2N)$ and, at each $p\in Z_t$ with $P(p)>0$, put $b=\min(\eta,P(p))$. Give each letter $a\in A_i$ a deletion weight

$$
w_i(a)=\max_{e\, :\, i\in I_e,\ e_i=a}
\left[1-\frac{p_i(a)-m_e(p)}b\right]_+
$$

with empty maximum zero. Each letter with positive weight can be charged to one incident tuple with $p_i(a)\le m_e(p)+b$. For a fixed variable distinct letters are charged to distinct tuples. Hence

$$
D_i=\sum_a p_i(a)w_i(a)\le P(p)+Nb\le (1+t)/2<1.
$$

At time $u\in[0,1]$ replace each entry by

$$
p_i^u(a)=\frac{p_i(a)(1-u w_i(a))}{1-uD_i}.
$$

Every minimizing letter has weight one, so its probability weakly decreases and vanishes at the endpoint. Consequently $P(p^u)\le P(p)$ and $p^1\in X$. On $X$ use the identity throughout. This extension is continuous because $D_i\le (N+1)P(p)$ and the total variation of the change in each row is at most $D_i$ (the initial row is a mixture of the retained and discarded laws). The deformation preserves every coordinate face setwise in the sense of mapping it into itself.

**Step 3.** The projections commute with inclusions. Step 1 at $0$ and $t$, and Step 2 on the base, imply the theorem by composition of homotopy equivalences.

For sharpness take Boolean equality, forbidding the two unequal pairs. If $x,y$ are probabilities of the letter one then

$$
P=\min(x,1-y)+\min(1-x,y)=1-|x+y-1|.
$$

The exact space consists of two points while $Z_1$ is the full square. Step 1 transfers this change to the binary system.

## Composition, symmetries and an application

The entire proof works on fixed points of any group of permutations of variables, letters and tuple occurrences preserving the data. The minimizing distributions $s_\delta$ and the deformation are equivariant, and Step 1 uses neighborhood retractions of the fixed sets themselves. The action factors through a finite group. Thus the comparison survives the additional requirement of symmetry at every point of a path.

Given any finite simplicial complex with at least one vertex, take two variables ranging over its vertices and its nonempty maximal faces, and require incidence. Projection of the mixed solution space onto the first distribution has image exactly the geometric realization of the complex. Its homotopy equivalence follows by the proof of Step 1 with one selector choosing a maximal face $F$ and cost $\sum_{a\notin F}p(a)$ for that choice. Consequently the binary conversion above, applied to the forbidden nonincidences, gives a quadratic whose every sublevel from zero up to but excluding one realizes that homotopy type. All alphabets can even be bounded uniformly by using a different presentation, as follows.

For a finite complex $K$ use a Boolean variable for each vertex and forbid simultaneous selection of any minimal nonface. Require at least one selected vertex. The resulting cubical space consists precisely of points of the unit cube with support in $K$ and maximum coordinate one. Dividing by the coordinate sum maps it homeomorphically onto $|K|$, with inverse division by the maximum. The last requirement can have large arity. To bound it, use a binary tree of Boolean variables above the leaves. Pin its root to one and require at each internal node that a one have at least one child equal to one. Use the barycentric subdivision of $K$ first, so minimal nonfaces are pairs of incomparable nonempty faces.

To verify this tree replacement, describe each Boolean coordinate by its support, one of $\{0\},\{1\},\{0,1\}$ ordered by inclusion. The face poset of the solution space consists of all valid support assignments. A node whose support permits one needs a child forced to one. Thus the root forces a path to an already forced leaf. Conversely any forced leaf provides a valid choice by activating its path and setting other internal nodes to zero.

For a fixed leaf support assignment with at least one forced leaf, the poset of internal extensions is contractible. Process internal nodes from the bottom upward. If the subtree contains a forced leaf, enlarge that node's support by one, then shrink it to the singleton one. The children already justify this change and the parent never loses a forced child. If the subtree has no forced leaf, the node is necessarily zero by the path argument. Each substep is an order map comparable to the preceding map, hence induces a homotopy on order complexes by the standard prism triangulation. At the end the assignment is constant on this fiber. Over the whole upper cone of any valid leaf support assignment, first shrink the leaves to that assignment, preserving every valid extension, and then use the fiber contraction. The dual of [Barmak's poset theorem](https://arxiv.org/abs/1005.0538) gives a homotopy equivalence on order complexes, which are the barycentric subdivisions of the two spaces. For a single leaf pin the leaf itself.

Every forbidden tuple now has arity at most three. Applying the theorem gives **binary constraints on alphabets of size at most three, with one forbidden pair per edge and a bipartite incidence graph**, realizing the homotopy type of $K$ throughout $0\le t<1$. The construction preserves homotopy type, and the number of discrete witnesses may change.
