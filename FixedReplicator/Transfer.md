# Simultaneous attraction in symmetric two-player games

We use the two-population replicator flow. A symmetric game has payoff pair
$(C,C^T)$ on identical action sets. Its populations need not start at the
same distribution. A sink is a terminal strongly connected component of
the graph of weak unilateral improvements. Its content consists of the
mixed profiles whose support rectangle lies in the component. Attraction
means uniform convergence in distance on a neighborhood, and minimality
is among nonempty compact invariant attracting sets.

## 1. A symmetric extension preserving the full dynamics on selected faces

**Theorem 1.** Given any nonempty finite list of rational bimatrix games
with strict comparisons against pure actions, one can compute a symmetric
game with the following properties.

* The matrix $C$ is nonsingular, positive integral and has pairwise
  distinct entries in every column. Every action is a unique best reply
  somewhere on the **same line segment** between two pure opponent
  actions, even if the opponent distribution is then perturbed to have
  full support.
* Each input occurs on a separate invariant product face, together with
  its player exchange, up to a common constant rescaling of time. The
  sinks are exactly the resulting two copies of each input sink.
* For every nonempty compact invariant subset of any such face, attraction and
  minimal attraction each agree in the face and in the entire game.
  Lyapunov stability agrees as well if all orbits on a relative
  neighborhood in the face converge in distance to the subset.

**Proof.** Give each game its own two disjoint blocks $L,R$ containing
its row and column actions. Call them partners. Add two actions $p,q$.
For an input $(A,B)$ put $A$ in $C_{L,R}$ and $B^T$ in $C_{R,L}$,
adding a common constant large enough to put all these entries above 3.
In each block column (a column belonging to some block), put all
unassigned entries in $(1,2)$, distinct within the column. This leaves
the diagonal variables of all block actions free.

Index all actions $i$ by distinct rational numbers $s_i$ in $[0,1]$,
placing 0 and 1 on two block actions, and taking $s_p<s_q$. Set

$$
 C_{ip}=3-s_i^2,qquad C_{iq}=3+2s_i-s_i^2.
$$

These columns are strictly ordered. Against $(1-t)p+tq$ the payoff is
$3+t^2-(t-s_i)^2$, giving the claim at $t=s_i$ and by continuity
for nearby fully mixed opponents. The determinant as a polynomial
in the free diagonal entries has leading product coefficient given by
the two-by-two principal minor on $p,q$. This minor is positive since
the first column there decreases strictly and the second increases
strictly, with all entries positive. Rational enumeration therefore
achieves nonsingularity while preserving the strict inequalities.
Clear denominators by one positive multiplier at the end.

Matched block rectangles have no outgoing edge. From any other vertex
with a block opponent one can switch to its partner, and from a vertex
with both actions in $\{p,q\}$ one can first switch to a block best
reply. Thus no further sink occurs. Within a matched rectangle the
additive constants disappear from the vector field, as required.

For a chosen matched face $F$ write $u,v$ for the two total masses
outside the designated blocks. By compactness and the strict payoff
gap, on a closed tube $u+v\le a<1$ each designated action beats every
outside action of that population by a fixed $b>0$. Thus

$$
 \dot u\le -b u(1-u),\qquad \dot v\le -b v(1-v).
$$

The tube is forward invariant, and any orbit staying there for all
negative times lies in $F$, by integration of the log odds. For a
compact invariant subset $D$ attracting in $F$, take a compact relative
neighborhood in $F$ whose only full pasts belong to $D$. It exists by
the backward criterion of Yuan and Sun, Lemma 1.5. A sufficiently small
closed neighborhood of $D$ in the tube intersects $F$ inside that
relative neighborhood. Every full past there is in $F$, hence in $D$,
so the same criterion gives attraction in the entire space. Restriction
gives the converse. Applying the equivalence to all compact invariant
subsets gives minimality.

Suppose finally that all orbits on a relative neighborhood approach
$D$ in distance. Stability in the face then implies uniform attraction
by compactness (use a finite subcover of entrance times to a stability
neighborhood). The previous argument applies, and uniform attraction
implies stability by continuity on bounded time intervals. ∎

## 2. Independent control of all sink pairs

**Theorem 2.** Given indices of $m\ge1$ computably enumerable sets
$W_1,\ldots,W_m$ and an integer $n\ge0$, one can uniformly construct
a game as in Theorem 1 with exactly $2m$ sinks. They occur in labeled
exchange pairs. For either sink in pair $i$, each of the following
statements is equivalent to $n\in W_i$.

1. Its content attracts.
2. Its content is a minimal attractor.
3. Its content is Lyapunov stable.

Each content is contractible. Every negative answer has an orbit
outside the content converging to it in negative time. All games can
additionally be required to have no pure Nash equilibrium.

**Proof.** For each index run the enumeration until $n$ appears.
Apply the computable reduction in Ganz, Theorem 8.13, to this
empty-input machine. The resulting machine halts from every configuration
exactly for membership. Apply Yuan and Sun, Theorems 1.3 and 9.1, to
the resulting machines. Their strict games each have one sink, all
vertices except the star corner. Every orbit except that corner approaches
the content, hence pointwise convergence holds on a neighborhood.
Their positive case gives minimal attraction. In the negative case
the exterior orbit with past approaching the content witnesses instability
by following it forward from arbitrarily close points to a fixed exterior
point. Theorem 1 now gives all equivalences, and the witness survives
inside the invariant face. The two product faces defined by zero mass
on one or the other star have a common nonstar vertex. Straight-line
contraction to that vertex preserves their union. Finally strict
comparisons would make any pure Nash equilibrium a singleton sink,
and all the listed sinks have more than one vertex. ∎

## 3. The finite difference hierarchy in a single count

For fixed $m$, consider sets of integers given by a nested difference

$$
 W_1\setminus(W_2\setminus(\cdots\setminus W_m)),
 \qquad W_1\supseteq\cdots\supseteq W_m
$$

of computably enumerable sets, with the expression interpreted as
$W_1$ when $m=1$. These are the $m$-c.e. sets. Indeed a computable
binary approximation starting at zero with at most $m$ changes gives
the nested sets recording at least $i$ changes, and conversely one
can track the parity of the longest verified initial segment.

**Theorem 3.** For each $m$, testing whether the number of attracting
sink contents is $2$ modulo $4$ is many-one hard for the $m$-c.e.
sets even under all restrictions of Theorem 2 with exactly $2m$ sinks.
The same holds for minimal attraction or stability. On an explicit
computably indexed family (input the index), the test is $m$-c.e.
complete. Allowing the number of sinks to vary, the test is hard for
every set having a computable binary approximation with a computable
input-dependent bound on the number of changes.

**Proof.** For the nested lists above, Theorem 2 gives twice the length
of the membership prefix as the count. The prefix length is odd exactly
on the nested difference. To realize completeness on indices, use a
universal enumeration of tuples of $m$ enumerators and inputs, replacing
each set by the intersection of it and its predecessors. This preserves
nested tuples and makes every tuple nested. The resulting family has
the required upper bound by the prefix approximation. For an
input-dependent bound $b(n)$, first prepend zero to the approximation,
then use $b(n)+1$ enumerators for the successive changes at that input.
Their membership indicators form the required prefix. ∎

The index upper bound makes no recognition assumption about arbitrary
payoff tables. In particular these lower bounds do not classify the
unrestricted counting problem.

## References

* D. Ganz, [Polynomial equations at the top of the analytical hierarchy](https://hexagonmath.org/pdf/2612.00734v1#page=92), Theorem 8.13.
* R. Yuan and Z. Sun, [Undecidability of attraction in bimatrix replicator dynamics](https://hexagonmath.org/pdf/2612.05984v1), Theorems 1.3 and 9.1 and Lemma 1.5.

**Fixed size corollary.** For each fixed $m$, [F2](README.md) in place of the original machine compiler makes the size in Theorems 2 and 3 constant across all inputs and enumerators. The two probe actions and the number of paired blocks are already fixed.
