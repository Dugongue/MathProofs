# Keeping the order of choices across a network

A parameter used at several places must have one value. Independent
parameters allow a different simplification. Dualize a failed
existence claim **before** cutting a network apart. Each part then
reports which boundary values a single local obstruction can realize.
Even when there are many real parameters in total, one can apply the
polynomial filling separately at each part.

## An exact transfer for linear relations

Let a tree have a finite-dimensional vector space $V_v$ at each
vertex over $\mathbb F_p$, and a shared space $W_e$ at each edge.
An edge carries one vector $y_e\in W_e$ used by both endpoints.
At vertex $v$ require

$$
 b_v=\sum_{e\ni v} A_{ve} y_e+
      \sum_{i\mid x_v\in C_{vi}} a_{vi} u_{vi} .                 \tag{1}
$$

Here $A_{ve}:W_e\to V_v$ are fixed linear maps, $a_{vi},b_v\in V_v$,
and the $u_{vi}$ are freely chosen scalars. Local uncertainty
$x_v$ ranges independently over a simple polytope $P_v$, with closed
polytopes $C_{vi}\subseteq P_v$. The question is whether **every**
joint parameter choice admits a simultaneous solution, with all
unknowns chosen after revelation. Spaces of dimension zero are allowed.

**Theorem.** Root the tree arbitrarily. One exact message per nonroot
vertex is a subset of $W_e^*\times\mathbb F_p$ on its parent edge.
For fixed $p$, bounded local parameter dimension, and bounded sum of
incident edge dimensions at each vertex, the universal question
reduces to a polynomial amount of ordinary linear algebra and local
polytope intersections of bounded order. The number of parameters,
number of pieces and dimensions of $V_v$ may all grow.

To prove this, fix the parameters temporarily. Inconsistency is
equivalent to the existence of functionals $\lambda_v\in V_v^*$ with

$$
\begin{aligned}
 \lambda_v a_{vi}&=0 &&(x_v\in C_{vi}),\\
 \lambda_v A_{ve}+\lambda_w A_{we}&=0 &&(e=vw),\\
 \sum_v\lambda_v b_v&=1 .
\end{aligned}                                                   \tag{2}
$$

These equations express a functional annihilating all available
columns, scaled to be one on the global target. Such a functional
exists outside any linear subspace by extending a basis. Failure of
the universal claim thus quantifies both the parameters and these
functionals existentially.

A message contains every pair $(\eta,t)$ realizable inside the
subtree, imposing the first two lines internally, with
$\eta=\lambda_v A_{ve}$ on the parent edge and with the sum of the
target evaluations there equal to $t$. At a vertex choose one pair
$(\eta_j,t_j)$ per child edge and a proposed outgoing pair. Ask whether
there are a local parameter and a functional annihilating its active
columns and satisfying

$$
 \lambda_v A_{ve}=\eta,\qquad
 \lambda_v A_{ve_j}=-\eta_j,\qquad
 \lambda_v b_v=t-\sum_j t_j .
$$

Omit the first equation at the root and set $t=1$ there. An affirmative
root answer is exactly a counterexample. The induction in both
directions uses the independence of the parameter sets on distinct
subtrees. If the same external event selects two local states, this
independence must be proved or the event kept in the interface.

## Discharging the continuous question

Write all scalar equations for the local functional as
$\lambda_v d_j=c_j$. In $V_v\oplus\mathbb F_p$ add always available
columns $(d_j,-c_j)$ to the columns $(a_{vi},0)$ with their original
regions. There exists a parameter and a functional meeting the
requirements precisely when the universal test of
[Filling](Filling.md) for target $(0,1)$ **fails**. Indeed any
separating functional normalized on the last coordinate has the
form $(\lambda_v,1)$. This accounts for all the signs in the test.

If $s_v=\sum_{e\ni v}\dim W_e$, there are at most $p^{s_v}$ choices
of all boundary functionals. For each choice aggregate all allowed
child totals by successive addition of subsets of $\mathbb F_p$.
Only the required local value of $\lambda_v b_v$ matters, so at most
$p^{s_v+1}$ filling tests suffice per vertex. This proves the bound
even with many zero-dimensional edges. One can pin a boundary choice
at the root for a failed claim and then recover compatible descendants.
Local failures have ordinary witnesses consisting of a parameter and a
functional. For rational polytopes a point in an open failing chamber
can be chosen rationally by maximizing common slack in the defining
strict inequalities. For successful instances and supplied parameters,
the original linear system recovers the choices.

There is a useful version without a preferred tree. Put each group
of uncertainty and its rows at a vertex. Introduce copies of shared
unknowns and impose equality along connecting paths. Alternatively,
on a cut send partial contributions to the annihilation equations
of columns crossing that cut. Only the dimension of the space of
possible contributions need be charged. For example a bundle of
shared columns with an endpoint map of rank $k$ on one side sends a
vector in a $k$-dimensional space on that side, regardless of the
number of columns. Use coordinates in an image basis and impose
the edge equation in the original dual space. For internal vertices
used only to add partial contributions, (1) can express ordinary
vector addition by fixed linear equations.

## What premature elimination loses

In a plane with basis $e_1,e_2$ take the target $e_1$ and an always
available column $e_2$. One uncertain piece offers $e_1$ on the
left closed half of an interval and $e_1+e_2$ on the right closed
half. The piece's intersection of attainable spaces is zero, yet
the combined system always spans $e_1$. Requiring the uncertain
piece to deliver a fixed vector would give the wrong answer.

Over the binary field, even recording the linear span of all possible
annihilators can be wrong. If an uncertain piece offers $e_1$ or
$e_2$ on the two halves, its possible annihilators form the union
of the two coordinate axes. An always available column $e_1+e_2$
leaves just zero in that union. Passing the span would retain the
functional $(1,1)$, a spurious obstruction for target $e_1$.

## Coding interpretation and a different order of play

Let a message be a vector $z$ over a prime field. A sensor of type
$a_i$ reveals $a_i^T z$ only on its region. Exact recovery of $b^T z$
for all messages at a fixed parameter is equivalent to the span
test. If it fails, a separating functional gives two messages with
identical readings and different answers. This also excludes nonlinear
decoders. Thus (1) applies to recovery in a distributed code with
local sensors and permanent shared measurements. Such a measurement
on endpoints $v,w$ gives a column supported on both, and its decoding
coefficient is the common $y_e$. Multiple such measurements are put
in one edge space. The tree theorem permits arbitrarily many independent
real sensor conditions across the network.

Suppose instead that a first set of coefficients must be chosen
before some of the sensor conditions are known. A different reduction
is needed. Here is an exact rule for any fixed number of stages.
Let $x_j$ be revealed in order in independent simple polytopes.
After stage $j$ one may contribute an arbitrary vector in $U_j$,
the span of a fixed list of columns available on products of closed
regions of $x_1,\ldots,x_j$. Stage zero has no revealed parameters.
The goal is to sum the contributions to $b$ on **every** play.
Choices may depend only on the revealed history.

The subspace $R_j$ of demands still servable just after revelation
$j$, before contributing at that stage, satisfies

$$
 R_s=U_s,\qquad
 R_j=U_j+\bigcap_{x_{j+1}}R_{j+1} .
$$

Indeed one fixed current contribution must leave a residual servable
for every next revelation. This proves the recursion in both directions,
with a policy obtained by retaining a decomposition of each residual.

Represent a subspace depending on the current history as
$\{v:Tv\in\operatorname{im}M\}$ with fixed linear $T$ and columns of
$M$ guarded by products of remaining regions. Initially use $T=I$.
Eliminate the last parameter by the all-target construction (3) in
Filling. If its embedding is $T'$, the new left map is $T'T$.
To add $U_j$, append the columns of $U_j$ mapped by this new left
map, with their original guards. This gives the required representation
at the preceding stage. For fixed prime, bounded stage dimensions and
fixed number of stages the compounded size is polynomial. The formula
makes no such promise with growing stage count. It allows a genuine commitment before later revelations.
