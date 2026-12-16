# Exact matching by counting short cycle packings

The single-permutation instance has rows $u_i$, columns $v_i$, red
edges $u_i v_{\pi(i)}$ and blue neighbours $v_i,v_{i-1}$, with indices
modulo $N$. Contract each red edge and direct blue edges from row to
column. The two arcs at $i$ go to $\pi^{-1}(i)$ and $\pi^{-1}(i-1)$.
A perfect matching with $r$ red edges is exactly a vertex-disjoint
directed cycle packing of total length $N-r$. The remaining vertices
use red edges. Count the empty packing once.

We prove a polynomial-time result for **every fixed ratio of target to
directed girth**. The argument allows arbitrary nonnegative integral
costs. We also give a short matrix algorithm for a ratio below three.

## Weighted theorem

Let $D$ be a directed multigraph with $N$ vertices, $m$ distinct arc
identities and nonnegative integral arc costs. Suppose the least cost
$g$ of a directed cycle is positive. If $D$ is acyclic the answer is
immediate. Let $t$ be a nonnegative integral budget and $k=\lfloor
t/g\rfloor$. In deterministic time

$$
 f(k)(N+m+t+2)^{O(1+k\log^2(k+2))}
$$

one can count vertex-disjoint cycle packings at every cost through $t$.
One can take $f(k)=2^{2^{O(1+k\log^3(k+2))}}$. After reading the input discard arcs costing more
than $t$. The bound is polynomial in the budget for fixed $k$ and so
allows unary costs, including all unit-cost permutation instances.
The least cycle cost is available by shortest return paths. The case
$k=0$ has only the empty packing.

A witness at any feasible cost follows by deleting arcs one at a time
whenever feasibility survives. Every remaining arc is indispensable,
so the remaining arcs form exactly the desired packing. The girth
cannot decrease. On the permutation instance, an arc deletion simply
forbids that blue choice. This includes the case $r=0$, where the
unrestricted blue cycle has two perfect matchings.

The exponent depends on $k$. In particular, short directed cycles and a
large target can occur together. This theorem does not settle the
unrestricted decision problem.

### A cut bound for a small diagram

Consider any digraph with $L$ arcs, all of whose directed cycles have
length at least $G\ge1$. If $L<G$, it is acyclic. Otherwise it has
a feedback arc set of size

$$
 O\big((L/G)\log^2(2+L/G)\big).
$$

Here a feedback arc set is a set of arcs whose deletion makes the
digraph acyclic. We include a proof to give an effective bound.

For $G<8$ take all arcs. Otherwise give each vertex its original
indegree plus outdegree as mass, with total $2L$. Recurse inside
induced subgraphs, stopping at acyclic ones. At a nonterminal node,
take a vertex on a shortest current directed cycle and use forward
distances from that vertex in the current subgraph. The first $j$ steps
on the cycle attain distance $j$ for every $j$ below its length, since
a shortcut would produce a shorter nonempty closed walk.

For integers $\lceil G/4\rceil\le i\le\lfloor G/2\rfloor$, let $A_i$
be the mass within distance $i$ and $B_i$ the other mass in this node,
including unreachable vertices. Each is at least $G/4$ by the cycle.
Let $e_i$ be the number of arcs exiting the ball. Each goes from
layer $i$ to layer $i+1$, so

$$
 e_i\le A_i-A_{i-1},\qquad e_i\le B_i-B_{i+1}.
$$

At the extreme neighbouring radii the respective denominators
$A_{i-1},B_{i+1}$ are still at least $G/4$. Using
$(x-y)/x\le\log(x/y)$ for $x\ge y>0$ and telescoping gives

$$
 \sum_i \frac{e_i}{\min(A_i,B_i)}
 \le \sum_i\left(\frac{A_i-A_{i-1}}{A_i}
                  +\frac{B_i-B_{i+1}}{B_i}\right)
 \le 2\log(8L/G).
$$

There are at least $G/8$ radii. Choose one with ratio at most
$16\log(8L/G)/G$, delete the exiting arcs and recurse on both sides.
No remaining cycle can cross the split. Charge the cut to the smaller
mass side. Each charged vertex lies thereafter in a subproblem of at
most half the previous mass and of mass at least $G/4$ at the time of
the split. Thus its mass is charged at most
$1+\log_2(8L/G)$ times. This proves the bound. For a convenient
integer cap when $\lfloor L/G\rfloor\le k$ use

$$
 b=64(k+1)(1+\lceil\log_2(8(k+1))\rceil)^2 .
$$

### Removing injectivity

Enumerate $1\le q\le k$ ordered rooted cycles of fixed positive lengths
$\ell_1,\ldots,\ell_q$ summing to at most $N$. This means enumerating
the length vectors only. Use the resulting $h=\sum_i\ell_i$ positions,
ordered first by cycle number and then by offset from the root. A map
of positions into $D$ chooses a host vertex at each position and an
arc for every consecutive pair, including the wraparound. It has the
sum of the chosen arc costs. An injective map on vertices is a desired
ordered rooted packing. Sum its count divided by
$q!\prod_i\ell_i$ over all length vectors and add the empty packing
at zero. Indeed, choosing an ordering and roots gives a packing exactly
that many representations across the vectors.

For each partition $P$ of the positions, identify positions in a block
and retain every arc occurrence separately, obtaining the quotient
diagram $Q_P$. Write $H(P)$ for the cost polynomial through degree $t$
counting all maps of this diagram, with collisions between different
blocks allowed. The injective polynomial is

$$
 \sum_P H(P)\prod_{B\in P}(-1)^{|B|-1}(|B|-1)! .
$$

For a fixed assignment each fibre of equal images contributes the sum
of signs of all permutations of that fibre, grouped by their cycle
partitions. This is one for a singleton and zero for a larger fibre.

The crucial bound applies to **each contributing quotient**, even
when the host has many short cycles. Choose any map counted in $H(P)$
and replace a diagram arc mapped to cost $c$ by a private path of
length $(N+1)c+1$. The new graph has $L\le(N+1)t+N$ arcs. Every cycle
projects to a nonempty closed host walk, so its length is at least
$G=(N+1)g$. Hence $\lfloor L/G\rfloor\le k$. A cut arc on a subdivided
path can be replaced by cutting the original occurrence. The diagram
therefore has a feedback arc set of size at most $b$, even though the
map used to show this is unknown. No subdivision is performed by the
algorithm.

### A unique finite word for each retained partition

We explain how to **sum** the displayed expression without enumerating
all partitions. Use the lexicographically first minimum feedback arc
set $S$ in the diagram, ordering arcs by their tail positions in the
original rooted cycles. Let $s=|S|\le b$. Each original cycle contains
a cut. Number the cuts in increasing order. After each cut $i$ start
a strand with its head occurrence and end it with the tail occurrence
of the next cut $\sigma(i)$ along the same original cycle. Consecutive
cuts give a one-position strand. Each strand visits each block at most
once because the uncut arcs form a DAG.

For fixed $s$ guess the permutation $\sigma$ and an assignment of its
cycles bijectively to the $q$ cycle numbers. Encode each diagram vertex
by the nonempty subset of strand indices visiting it. Mark each visit
that is a root of an original cycle. List the vertices in topological
order of uncut arcs. Among the available sources at each step choose
the one with smallest visiting strand index. Distinct available
vertices have disjoint index sets, since visits of a strand are totally
ordered. This rule fixes the word uniquely.

Conversely every strand must appear. Read its visits in word order.
Consecutive visits give the uncut arcs, and the last visit of $i$
connects to the first visit of $\sigma(i)$ by cut $\sigma(i)$. Each
original cycle must have one marked root. These instructions recover
the original positions and their partition, after checking the cycle
lengths. In particular parallel arcs retain their identities.

### Checking the encoding with bounded memory

The following direct automaton construction gives an explicit bound
on the dependence on $s$. Guessing the ordered sizes of the cut sets
on the $q$ cycles suffices. Indeed, each cycle has a consecutive range
of cut labels $a,\ldots,c$ with $\sigma$ the cyclic successor on this
range. Its root must occur on strand $c$, since the cut following that
strand is the first cut in rooted order. Check each strand appears,
and that each cycle has exactly one root on the indicated strand.

To check the source rule, read the word backwards, storing the family
of source letters of the suffix so far. Upon prepending a letter $B$,
discard all current sources meeting $B$ and add $B$. The discarded
sources now have an incoming arc from $B$. Previously unavailable
vertices cannot become available. Check that $B$ has the least
visiting index of this new family. Its members are pairwise disjoint,
so the family requires $O(s\log(s+1))$ bits. Reversing the transitions
gives a forward nondeterministic check with the same number of states.

The remaining task is to **exclude** a smaller cut set, or an equally
large lexicographically earlier one. Use a nondeterministic forward
scan for the existence of such a set $T$.

1. Guess at each visit whether its outgoing arc is in $T$, counting
   up to $s$. At equal size the first tail occurrence where $S,T$
   disagree must belong to $T$ for it to win. Store the first
   disagreement separately on each strand, splitting the root strand
   just before the root. This requires only three possibilities per
   part. A visit's outgoing arc belongs to $S$ exactly when the
   visit is last on its strand. Delay this comparison until its next
   visit, or until the end of input. Then read the summaries in rooted
   cycle order.
2. Guess one integer label from $0$ to $s$ per letter. On every
   surviving arc require nondecreasing labels, strictly increasing
   for arcs of $S$ that survive. This certifies acyclicity, since
   every cycle would use an arc of $S$. Conversely, in an acyclic
   remainder label a vertex by the maximum number of surviving
   $S$-arcs along a path ending there. It suffices to store the first
   and latest labels per started strand, testing the arcs of $S$ at
   the end. All visits of a letter have the same label.

Each nondeterministic scan has $2^{O(s\log(s+1))}$ states. Use the
subset construction to make each deterministic, complement the check
for a better cut, and intersect with the positive checks. The resulting
automaton has at most $2^{2^{O(s\log(s+1))}}$ states and can be built
within that time bound with adjusted constants. Each word has just
one run, so the guesses in these checks introduce no multiplicity.

### Dynamic program

Sum over the possible $s,\sigma$ and cycle assignments. Scan up to $h$
letters, retaining the automaton state, $q$ visit counters bounded by
the requested lengths, accumulated cost at most $t$, and the first and
most recent host vertex of every started strand. At a letter $B$ choose
one host vertex for all its visits and multiply by
$(-1)^{|B|-1}(|B|-1)!$. For every continuing strand choose its arc
from the previous image to this one and charge its cost. Update the
visit counters. At termination require acceptance and the prescribed
lengths, then add the cut arcs from stored last to stored first images,
choosing their identities and charging their costs as well. Drop any
transition exceeding the budget. The total visit count increases
strictly, so this is an acyclic sum.

Each valid partition has exactly one encoding and the transitions
count all its maps, including collisions needed for cancellation.
The counters, length vectors, stored images and simultaneous arc
choices cost $(N+m+t+2)^{O(1+k+b)}$. All other discrete choices depend
only on $k$. Every letter contributes at least one of at most $N$
visits. Even before cancellation the number of summands and absolute
weights are bounded by $(F(k)(N+m+2))^{O(N)}$ for a computable $F$.
All denominators $q!\prod_i\ell_i$ divide $(N!)^2$, since
$\prod_i\ell_i$ divides $\prod_i\ell_i!$ and the latter divides $N!$.
Thus exact integer or rational arithmetic fits the claimed bound.

The same sum works for local factors depending on the host image and
the incoming and outgoing arc identities at all visits of a letter.
Guess both identities per visit, check agreement across consecutive
visits and across cuts, and charge each arc once at its tail. This
needs at most two stored identities per strand. Factors computable in
the same time with polynomial bit sizes can be used directly for
integer weights. For rational weights one also needs a common
denominator of controlled bit size. Which factors to use depends on
the counting problem.

## A matrix algorithm through cost less than three girths

For unit costs let $A$ be the adjacency matrix of the contracted
digraph, and let $Z$ be the packing polynomial. Write

$$
 W=\sum_{a\ge1}z^a A^a,\quad M_{ij}=W_{ij}^2,\qquad
 C=\sum_{a=g}^{2g-1}\frac{\operatorname{tr}(A^a)}{a}z^a .
$$

The square in $M$ is ordinary power series multiplication in each
entry. We claim

$$
 Z\equiv 2-\det(I-zA)+C^2-\operatorname{tr}\log(I+M)
             \pmod {z^{3g}}.
$$

Every nonempty closed walk of length less than $2g$ is a simple cycle,
since an internal repeat would split it into two nonempty closed
walks. Thus $C^2$ counts ordered pairs of cycles in the required
range, allowing intersections and equality. Any two such cycles of
combined length less than $3g$ traverse their common vertices in the
same cyclic order. Otherwise some triple $x,y,w$ has reversed order.
The three paths from $x$ to $y$, $y$ to $w$, $w$ to $x$ on the first
cycle pair with the three reverse paths on the second cycle to produce
three nonempty closed walks. Their total length would be at least $3g$.

Consequently $\operatorname{tr}(M^j)/j$ counts ordered pairs with
$j$ chosen common vertices. Indeed the trace chooses a starting
marked vertex and two positive-length walks to each next mark. The
two resulting closed walks must each have length less than $2g$, so
are simple, and no mark repeats. There are exactly $j$ choices of the
starting mark. Inclusion-exclusion over nonempty sets of marks gives
the trace-log as the count of intersecting pairs, including equal
cycles. The determinant expansion counts single cycles negatively
and disjoint unordered pairs positively. No larger packing is possible
in this range. Subtracting the determinant from two and adding the
ordered disjoint pairs proves the formula.

Through degree $t<3g$ this takes $O(N^3(t+1)^2)$ arithmetic operations.
Compute the determinant coefficients by its logarithmic derivative
$-\sum_{a\ge1}\operatorname{tr}(A^a)z^{a-1}$, and use the trace of
$(I+M)^{-1}M'$ for the trace-log derivative. Both identities follow
by formal power series differentiation and cyclicity of trace.
The intermediate integer coefficients have polynomial bit size, as
products involve walks of total length at most $t$ and at most
exponentially many choices of cuts into shorter walks.

### Weighted form

The same method handles nonnegative integral costs with positive
minimum cycle cost. Use $A(z)_{ij}=\sum_{e:i\to j}z^{c_e}$ and

$$
 D(z)=\det(I-A(z)),\qquad W=(I-A(z))^{-1}-I,\qquad M_{ij}=W_{ij}^2 .
$$

The constant matrix $A(0)$ is nilpotent since zero arcs are acyclic.
Thus $D(0)=1$ and $W$ counts nonempty walks. Each fixed cost permits
only bounded lengths because the gaps between positive arcs have
at most $N-1$ zero arcs. The mark argument uses only nonemptiness of
each segment and the cost lower bound on closed walks, so it applies
unchanged. Modulo $z^{2g}$ the series $1-D$ counts single cycles.
Both series start at degree $g$, so squaring this substitution is
valid modulo $z^{3g}$. Hence

$$
 Z\equiv 2-D+(1-D)^2-\operatorname{tr}\log(I+M)
             \pmod {z^{3g}} .
$$

To compute this through degree $t<3g$, invert the constant matrix
$I-A(0)$ in topological order and compute higher coefficients by
convolution. Use $D'/D=-\operatorname{tr}((I+W)A')$. Although $M(0)$
may be nonzero, it is strictly upper triangular in the same order.
Thus the trace-log has constant zero, and its derivative is again
$\operatorname{tr}((I+M)^{-1}M')$. These recurrences take
$O(m+N^3(t+1)^2)$ arithmetic operations once admissible arcs are read.
All walk and marked-walk sums use at most $O(N(t+1))$ steps per walk,
giving polynomial bit sizes.

### Replay

The code below computes the prefix through a requested unit budget.
It checks every simple single-permutation instance on three through
seven indices against independent row-by-row matching enumeration,
including the boundary where the formula must decline. It also checks
a directed graph with two disjoint cycles and a pair sharing a vertex.

~~~python
from itertools import permutations


def packing_prefix(adjacency, t):
    """Return counts from volume 0 to t when t < 3 times directed girth."""
    n = len(adjacency)
    if not isinstance(t, int) or t < 0:
        raise ValueError("invalid budget")
    if any(len(row) != n or any(type(x) is not int or x < 0 for x in row)
           for row in adjacency):
        raise ValueError("expected nonnegative integer adjacency")

    def zeros():
        return [[0] * n for _ in range(n)]

    def trace(X):
        return sum(X[i][i] for i in range(n))

    def multiply(X, Y):
        columns = list(zip(*Y))
        return [[sum(a*b for a, b in zip(row, col)) for col in columns]
                for row in X]

    def exact(value, divisor):
        q, r = divmod(value, divisor)
        if r:
            raise ArithmeticError("nonintegral coefficient")
        return q

    identity = [[int(i == j) for j in range(n)] for i in range(n)]
    powers = [identity]
    traces = [0]
    for j in range(1, t+1):
        powers.append(multiply(powers[-1], adjacency))
        traces.append(trace(powers[-1]))
    girth = next((j for j in range(1, t+1) if traces[j]), t+1)
    if t >= 3*girth:
        raise ValueError("budget requires the general algorithm")

    determinant = [1]
    cycles = [0] * (t+1)
    M = [zeros() for _ in range(t+1)]
    inverse = [identity]
    counts = [1]
    for j in range(1, t+1):
        determinant.append(exact(-sum(traces[a]*determinant[j-a]
                                     for a in range(1, j+1)), j))
        if j < 2*girth:
            cycles[j] = exact(traces[j], j)
        for x in range(n):
            for y in range(n):
                M[j][x][y] = sum(powers[a][x][y]*powers[j-a][x][y]
                                 for a in range(1, j))
        derivative = 0
        entry = zeros()
        for a in range(1, j+1):
            product = multiply(inverse[j-a], M[a])
            derivative += a*trace(product)
            for x in range(n):
                for y in range(n):
                    entry[x][y] -= product[x][y]
        inverse.append(entry)
        pairs = sum(cycles[a]*cycles[j-a] for a in range(1, j))
        counts.append(-determinant[j] + pairs - exact(derivative, j))
    return counts


def blue_arcs(pi):
    n = len(pi)
    if sorted(pi) != list(range(n)) or n < 3:
        raise ValueError("invalid permutation")
    inverse = [0] * n
    for i, j in enumerate(pi):
        if j in (i, (i-1) % n):
            raise ValueError("red and blue edges overlap")
        inverse[j] = i
    A = [[0] * n for _ in range(n)]
    for i in range(n):
        A[i][inverse[i]] = A[i][inverse[i-1]] = 1
    return A


def check_packing_prefix():
    A = [[0] * 5 for _ in range(5)]
    for i, j in ((0, 1), (1, 2), (3, 4)):
        A[i][j] = A[j][i] = 1
    assert packing_prefix(A, 5) == [1, 0, 3, 0, 2, 0]
    try:
        packing_prefix(A, 6)
    except ValueError:
        pass
    else:
        raise AssertionError("missing budget check")

    cases = 0
    for n in range(3, 8):
        for pi in permutations(range(n)):
            if any(j in (i, (i-1) % n) for i, j in enumerate(pi)):
                continue
            cases += 1
            A = blue_arcs(pi)
            expected = [0] * (n+1)

            def visit(i, free, volume):
                if i == n:
                    expected[volume] += 1
                    return
                for j in (pi[i], i, (i-1) % n):
                    if j in free:
                        visit(i+1, free-{j}, volume + int(j != pi[i]))

            visit(0, set(range(n)), 0)
            g = next(j for j in range(1, n+1) if expected[j])
            t = min(n, 3*g-1)
            assert packing_prefix(A, t) == expected[:t+1]
    return cases


if __name__ == "__main__":
    print(check_packing_prefix())
~~~
