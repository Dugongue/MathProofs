# Infinite compatible witnesses without losing homotopy classes

A tower of solution sets of finite systems can have points at every stage and still lack a coherent point. A second issue arises even with a coherent point. Two compatible families of maps can agree up to homotopy at every stage without admitting compatible homotopies. The loop-lifting property in [Polynomial diagrams](Diagrams.md) resolves that second issue in the following construction.

## Statement

Every closed subset $F$ of $\mathbb Z^{\mathbb N}$ with the product of discrete topologies can be realized by a nested sequence of finite zero-one matrices with a common marked identity block of size four and designated further such blocks. The matrices grow by adding rows and columns. For every fixed $0\le t<1/4$ write $Y_j$ for their expected-cost sublevels and $D$ for the disjoint-support sphere in the common block. Use the space

$$
\mathcal R_\infty=\{(r_j): r_j:Y_j\to D\text{ retracts onto }D,\quad r_{j+1}|_{Y_j}=r_j\}
$$

with the subspace topology from the product of compact-open mapping spaces.

The degrees on the designated blocks induce a **homeomorphism** from the quotient by path components of $\mathcal R_\infty$ onto $F$. The degree map itself has a continuous section. The same tower works at every stated threshold. The statement uses compatible finite-stage maps. It asserts no uniform continuity for an extension to a norm completion of the infinite probability simplex.

## A countable system with unique auxiliary coordinates

The complement of $F$ is a union of countably many open cylinders, each prescribing a finite tuple $x_i=a_i$ on some index set $I$. Forbid that cylinder by requiring

$$
N=\sum_{i\in I}(x_i-a_i)^2\ne0.
$$

Here is an explicit encoding using only polynomial equations over the integers. For each cylinder independently take $n_0=N$, $c_0=1$, and impose for $j\ge0$

$$
n_j=2n_{j+1}+b_j,\qquad b_j^2=b_j,\qquad
c_{j+1}=c_j(1-b_j),\qquad
y_j=c_{j+1}(1+4y_{j+1}).
$$

Euclidean division fixes the $n_j,b_j$ uniquely. For $N\ne0$ a first odd remainder occurs, after which the $c$ values are zero. The $y$ values are then zero from that index onward and uniquely determined earlier by backward substitution. For $N=0$ one would have $3y_0+1=4^r(3y_r+1)$ for every $r$, impossible over the integers. The equations therefore have exactly one lift per allowed tuple. Each auxiliary coordinate depends only on the finite input tuple for its cylinder. Forgetting auxiliary coordinates is a homeomorphism on the full solution space, with the inverse continuous by this finite dependence.

## From a countable system to compatible maps

Exhaust the variables and equations by increasing finite subsystems $I_j$ including all variables used by their equations. Apply the construction of [Diagrams.md](Diagrams.md), always keeping previously chosen spheres, joins, cells and columns. Each ingredient for an equation is fixed when introduced, and all nonempty faces are used as columns. Relative subdivision is performed by the same facewise rule, so later systems preserve the old matrices literally. Each input variable has its own marked block from the first stage at which it appears.

Let $S_j$ be the discrete set of integer solutions at stage $j$. There is a natural map from $\mathcal R_\infty$ to the inverse limit $S$ of these sets by degrees. The latter limit is precisely the countable solution space in its product topology.

For surjectivity choose one retraction for the first tuple of a coherent solution. At the next stage any representative of the required class restricts to a map homotopic through retractions to the chosen one. Extend that homotopy by the homotopy extension property of $Y_j\subseteq Y_{j+1}$, a closed semialgebraic pair. The final map has the desired restriction exactly. Repeat. Choosing one representative at each first-stage tuple, and thereafter one such lift per finite-stage tuple over its already chosen predecessor, gives a section on the inverse limit. Its coordinate at each stage depends only on the discrete tuple at that stage. Thus this section is continuous. It need not be effective.

For injectivity on path components let $(r_j)$ and $(s_j)$ have the same degree sequence. Choose a path between their first-stage retractions. Suppose a compatible path has been chosen through stage $j$. At stage $j+1$ take any path between the given endpoints. Its restriction differs from the prescribed path by a loop class downstairs. Surjectivity on fundamental groups from [Diagrams.md](Diagrams.md) lets us prepend a loop upstairs so the restricted path becomes homotopic to the prescribed one relative to both endpoints.

Correct that last homotopy to exact equality by homotopy extension, using the cofibration

$$
(Y_j\times[0,1])\cup(Y_{j+1}\times\{0,1\})
\ \subseteq\ Y_{j+1}\times[0,1].
$$

The distinguished sphere lies in $Y_j$, so it remains fixed throughout. Induction now gives a path in $\mathcal R_\infty$ because each coordinate path is continuous. This proves injectivity.

Finally, degree on a compact sphere is locally constant in the compact-open topology. Indeed sufficiently close maps to a round sphere are homotopic by normalized linear interpolation. Hence the degree map is continuous. The induced bijection from the quotient by path components has continuous inverse obtained by composing the section with the quotient map. This proves the statement.

## Two consequences

* **Projections.** Observing only selected blocks realizes projections of closed subsets of a product of two integer sequence spaces, by interleaving the two coordinate lists. Conversely degree observations on the constructed towers are projections of their closed integer solution spaces. In particular projection can discard the uniqueness of the full homotopy class.
* **A tower with no coherent retraction despite all finite stages being feasible.** Require $y_j=1+4y_{j+1}$ for every $j\ge0$. Every finite initial segment can be solved backwards from a freely chosen terminal integer, but the divisibility identity above rules out an infinite sequence. The tower realization gives the same distinction for actual retractions.

If the forbidden cylinders of $F$ are effectively enumerable, the equations can be supplied stage by stage, using finite prefixes of all chains introduced so far. The unique auxiliary coordinates at any valid input tuple can be obtained from that tuple by the stated divisions and finite backward substitutions. These observations make no claim that the section into retractions is computable.
