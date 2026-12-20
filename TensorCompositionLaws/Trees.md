# Programming a tree from one site

A device must prepare any member of a family after a parameter arrives. Where can it receive the parameter? The answer depends on which side of each edge must work without it.

Let a finite nonempty tree carry finite-dimensional spaces $V_v$ over any field. Let $W\ne0$ be a subspace of their tensor product. For a vertex set $A$, write $S_A(W)$ for the span of contractions of members of $W$ by arbitrary covectors on the complementary factors, and $d_A$ for its dimension. Each edge gives two **sides**, the vertex sets of the components after its removal.

## Simultaneous minimum and products

Choose a root $r$. At each vertex a core expands an incoming index into a physical factor and one index per child. At the root the incoming space is $W$. The composite must be the inclusion of $W$. For every edge the minimum index dimension is $d_A$ on the side away from $r$, and all minima occur together.

Indeed the vectors produced below the edge span every contraction on that side. Conversely, for the subtree $A$ at $v$ with child subtrees $C$, we have

$$
S_A(W)\subseteq V_v\otimes\bigotimes_C S_C(W).
$$

Extend bases of the child supports to ambient bases. Any coefficient outside a child support vanishes by contracting all other indices. This proves the inclusion, also at the root where the left side is $W$. Use the inclusions as cores in these bases. The same construction handles an arbitrary set of required outputs by taking its span, with the intended output supplied as a parameter.

Group two independent systems vertex by vertex. For their tensor product every oriented support is the tensor product of the two corresponding supports. Pure covectors span and their contractions factor, proving both inclusions. Thus loads multiply before optimizing the root. For direct sums in separate local blocks, oriented supports instead add as direct sums, since both sides of a cut are nonempty and the two output spaces can be contracted separately.

## The best location and shared locations

Give edge $e$ positive capacity $c_e$ and put $q(A)=d_A/c_e$ for either side. The least possible maximum ratio of required to available dimension is

$$
\max_{A\cap B=\varnothing}\min(q(A),q(B)),
$$

with empty maximum zero. At threshold $t\ge0$, every side with $q(A)>t$ must contain the root. Conversely any vertex in all these sides works. Pairwise intersecting subtrees have a common vertex. To see this, root the tree temporarily anywhere. Each subtree has a unique nearest vertex to that base, its top, lying on the path to every vertex in the subtree. The deepest top belongs to every other subtree by considering a common point with its own subtree. This proves the formula, including ties.

For several tasks, allow separate cores but at most $k$ installed locations, one selected per task. Intersect each task's forced sides to obtain its feasible subtree, using the whole tree when no side is forced. An empty result rules out the threshold. Otherwise the minimum number of locations equals the largest number of pairwise disjoint feasible subtrees. Repeatedly install the deepest remaining top and remove all tasks served there. Every subtree meeting the chosen subtree contains that top by the same path argument. Hence the chosen subtrees are disjoint and certify optimality.

## Sharp size of a failed leaf

Suppose the available dimensions are integers $1\le b_e\le b$, with $b\ge1$. A world supplies a nonzero tensor. A family is bad if no single root and common cores within budget can handle its span. **Every bad family contains a bad subfamily of size at most $2b$.**

Two disjoint forced sides suffice. Each is forced already by at most $b_e+1$ worlds, by choosing that many independent contractions from individual tensors. Thus we can pass to a finite minimal bad family $I$ and choose disjoint forced sides there. For either side let its critical set consist of worlds whose removal unforces it. The two critical sets cover $I$, since otherwise a deletion leaves both sides forced.

For every $x\in I$ start with a nonzero contraction of its tensor on the given side. Extend it to $b_e+1$ independent contractions from the family. The worlds used contain $x$ and every critical world. If $|I|>b+1$, each critical set has a point of $I$ outside it, since it fits inside some such selection. Starting with this outside point shows its size is at most $b$. Summing gives the claim. In the other case use $b+1\le2b$.

On one edge take bases indexed from zero through $b$ and the $2b$ tensors

$$
e_i\otimes f_0,\qquad e_0\otimes f_i\qquad (1\le i\le b).
$$

Both supports have dimension $b+1$. Deleting any tensor reduces one support to $b$, so the constant is sharp. For $b=2$ any three worlds fit. One binary observation splitting the four worlds into two nonempty classes suffices, and zero observations cannot work. In particular one bit can suffice for programming even when identifying the tensor takes two.

A fixed collection of observations works exactly when each minimal bad family is split by at least one observation. Indeed otherwise it lies in one reply class, and every failed class contains a minimal bad family. The [adaptive bound](Observations.md) controls how many worlds suffice to defeat *every* permitted decision tree at once.
