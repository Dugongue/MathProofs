# Rank 203 · Exact bipartite matching on a single cycle with chords

Let $G$ be a simple bipartite graph with $n$ vertices per side, $n\ge1$,
and red indicator $\rho:E(G)\to\{0,1\}$. The question is whether a
perfect matching uses exactly $k$ red edges. Unequal sides, empty inputs
and out-of-range targets have direct answers.

**Reduction theorem.** In deterministic polynomial time construct a
simple **cubic bipartite brace** with the red edges forming a perfect
matching and the blue edges forming **one Hamiltonian cycle**. If its
side size is $N$, there is an explicit integer $d$ such that simultaneously
for every $0\le k\le n$

$$
 \#\mathrm{PM}_k(G)=
 \#\mathrm{PM}_{N-2(nd+k)}(H).
$$

The bijection and its inverse are constructive. Here a brace satisfies
the strict Hall bound $|N(X)|\ge |X|+2$ for every nonempty set of
at most $N-2$ rows. In particular every pair of disjoint edges extends
to a perfect matching by Hall's theorem. The output is edge-minimal for
this strict bound, since every edge has an endpoint of degree three.

There is also a linear-size transfer to braces of unrestricted degree,
preserving a whole interval of coefficients in a proposed determinant
test. These are reductions. A deterministic polynomial-time solution
for the restricted cubic family would settle the decision problem.
We do not establish such a solver.

## A single permutation

List the cycle vertices as $u_0,v_0,\ldots,u_{N-1},v_{N-1}$ in order.
The red edges specify a permutation $u_i v_{\pi(i)}$. For any
positive target $r$, solutions correspond bijectively to subsets $S$
of $r$ indices with the following property. In cyclic order, between
each selected $i$ and the next selected $j$, the half-open interval
$[i,j)$ contains **exactly one** element of $\pi(S)$. Use a whole lap
for $r=1$.

Indeed, deleting the endpoints of the chosen red edges leaves paths
of even order precisely when the deleted endpoints alternate between
sides. Each even path has just one perfect matching. This is exactly
the stated interval test. The targets of the construction are positive.
Consequently it suffices to solve this permutation selection problem,
even with the strict Hall promise. Given an algorithm for the general
matching problem, one recovers an answer for these promised permutations
by drawing the cycle and the chords.

## Encoding the whole target range by cycle lengths

For any loopless digraph $D$ without repeated arcs, take one row and
one column per vertex. Put a red edge on each diagonal and a blue edge
from row $x$ to column $y$ for each arc $x\to y$. A matching is then
a permutation. Its nontrivial cycles are a packing of vertex-disjoint
directed cycles, and the number of unused vertices is the red count.

First build a base digraph. Set $h=\lceil\log_2 n\rceil$,
$b=\max(n,6)$ and $d=b+2h+1$. Identify the two source sides with
the same index set independently. For each index make two complete
binary trees of depth $h$. Direct the first toward its root and the
second away from its root. Join the first root to the second root
by a directed path of $b$ edges. Use disjoint gadgets and private
interiors for all paths.

For each input edge $ij$, join leaf $j$ of the outgoing tree of $i$
to leaf $i$ of the incoming tree of $j$ by a directed path of
$1+\rho(ij)$ edges. Leaf labels start at zero. Now subdivide **every**
arc once. Call the result $D_0$.

A packing meeting a gadget must traverse its central path. Thus at
most one traversal is possible there. The used indices carry a
permutation of themselves by the chosen input edges. Conversely such
a permutation on any subset uniquely specifies a packing, as every
tree route is unique. With $s$ indices and $q$ chosen red input edges
the packing uses $2(sd+q)$ vertices. If $s<n$ then $sd+q<nd$.
The desired sizes $2(nd+k)$ therefore force all gadgets to be used
and recover precisely the source perfect matchings. To decode, read
the used first arcs of the paths joining the gadgets.

Two structural properties will be useful. First, indegrees and
outdegrees are at most two. Every vertex having two outgoing arcs
has two distinct successors of outdegree one, and the reverse holds
as well. Second, in the bipartite blue graph of $D_0$ all components
are paths, including isolated vertices. Indeed every edge has a
subdivision endpoint of degree one in that graph.

## Completing the degrees

Let $w$ be the number of missing outgoing incidences to reach degree
two everywhere. This also counts the missing incoming incidences.
We have $w\ge12$. If $n\ge2$ the subdivisions of the central paths
alone give at least twelve missing outgoing incidences. If $n=1$
all base outdegrees are at most one and there are at least thirteen
vertices.

Pair the missing row incidences with missing column incidences so
that joining the paired endpoints would turn the blue paths into
one cycle. This is always possible. Each path has two free ends,
with two copies of an isolated vertex counted as ends. Paths with
two row ends and paths with two column ends are equally numerous.
Alternate these two kinds, then list all mixed paths oriented row
to column. Join successive paths cyclically, always pairing opposite
sides. This also works if either portion of the list is empty.
Index the resulting pairs $(x_i,y_i)$ by $0\le i<w$, row first.

Set $T=2n(d+1)$ and $L=2T+3$. Add vertices $(a,i)$ with
$0\le a<L$ and lane $i$ modulo $w$.

* For every $a<L-1$ add arcs from $(a,i)$ to both $(a+1,i)$
  and $(a+1,i+1)$. Call the second arc a shift.
* Add arcs $x_i\to(0,i)$, $(L-1,i)\to(0,i)$ and
  $(L-1,i)\to y_i$.

Every indegree and outdegree is now two. In the blue bipartite
graph the original paths have become one cycle, as each proposed
join was replaced by a three-edge path. For each $a<L-1$ the
identity and shift arcs to the next layer form one additional
blue cycle on their row and column copies.

## Merging the blue cycles

Swapping the heads of two directed arcs from different blue cycles
merges those cycles. Cutting one edge in each leaves two paths and
the new edges connect opposite paths at both ends.

For $a=0,\ldots,L-3$ in order, let $i=4(a\bmod 3)$ and swap
the heads of the shifts from $(a,i)$ and $(a+1,i+2)$. The first
arc now goes forward two layers to lane $i+3$. The second goes
horizontally to lane $i+1$. No shift is used twice. At each step
one cycle already merged through layer transition $a$ is joined
to the next cycle. Finally swap the heads of
$x_{w-1}\to(0,w-1)$ and the shift from $(0,1)$. This joins
the original cycle to the merged layer cycle.

The new horizontal arcs change lanes and no parallel arcs occur.
All arcs along a fixed lane, including the return from last to
first, remain intact. Any cycle meeting the new vertices must cross
from layer zero or one to the last layer, since the new horizontal
arcs within any one layer have no directed cycle. To see the latter,
the horizontal arcs introduced by consecutive-layer swaps go from
lane $i+2$ to $i+1$ and there is at most one per layer. The final
horizontal arc is alone in layer zero. All other internal motion
before a return increases the layer by one or two. Consequently
such a cycle has length at least $\lceil(L-2)/2\rceil>T$.
No requested packing uses a new vertex.

## Proving the brace property

We prove that the completed digraph stays strongly connected after
removing any one vertex. Call a lane intact if none of its vertices
was removed. Each intact lane forms a directed cycle.

**Communication among intact lanes.** Each ordinary shift $i\to i+1$
survives in all but at most one residue class of the internal transition
indices $1\le a\le L-3$. In fact only shifts from lanes $4r$ and
$4r+2$ are changed there, for $r=0,1,2$, each on its own schedule.
Hence each intact lane can reach the next lane if intact. To cross
a single damaged lane, use two consecutive unmodified shifts, first
into the damaged lane, then out. At most two residue classes of the
starting layer are excluded. There are several starts in the remaining
class with both transitions internal, and at most one uses the
deleted vertex. This proves mutual reachability around the ring.

**Access from the base.** If a base vertex is deleted, every remaining
base vertex either has an outgoing arc to a layer or has two distinct
successors with such arcs, at least one surviving. The reverse argument
gives access to each base vertex from an intact lane.

If a layer vertex is deleted, there is just one possible lost exit
from the whole base because different missing outgoing incidences use
distinct layer destinations, including the exceptional destination
$(1,2)$. Every retained exit reaches an intact lane. An exit landing
on the damaged lane can use the outgoing nonidentity arc, which
changes lanes at layers zero and one. A base vertex with two exits
keeps at least one. A vertex losing its only exit can follow its
base arc to a distinct vertex. That vertex either has a surviving
exit or has two distinct successors with exits, of which at least
one differs from the original vertex. A vertex starting with no
exits has two successors with exits. This also works in reverse,
since the entries to the base come from distinct last-layer
vertices, each reachable from an intact lane via a nonidentity arc
if its own lane is damaged.

**Other surviving vertices.** On the damaged lane each vertex before
the last layer has an outgoing arc changing lanes. Each vertex after
the first has an incoming arc from a different lane or the base.
The first vertex receives an arc from the base or, in the exceptional
case, from lane one. The last has an arc to the base. Thus all
survivors communicate. With no deletion the same argument is immediate.

Now a nonempty set of at most $N-2$ base-or-layer indices must have at
least two distinct outgoing neighbors outside the set, since deleting
a unique exit vertex would destroy strong connectivity. The diagonal
red edges add all the indices of the set itself to the bipartite
neighborhood. This proves the strict Hall bound.

Both $w$ and $L$ are $O(n^2)$, giving $N=O(n^4)$. The simple cubic
output has $3N$ edges. The prescribed targets are positive because
$N>T$. This finishes the count-preserving reduction.

## A local invariant, exact counting, and a Boolean export

Use one decision bit $x_i$ for chord $i$. Traverse the $2N$ endpoint
positions in order, keeping a bit $y_p$ before position $p$ and
requiring periodicity. Increase by $x_i$ at $u_i$ and decrease by
$x_{\pi^{-1}(i)}$ at $v_i$. The states stay in $\{0,1\}$ exactly
when the selected endpoints alternate cyclically. For $r>0$ the
state sequence is unique, since before any selected positive step
the state must be zero. Impose $\sum x_i=r$.

This gives a deterministic algorithm on a further restricted class.
Cut the cycle at any position and scan from there. Let $w_*$ be the
maximum number of chords having exactly one endpoint already scanned.
Remember their decision bits, the initial and current state, and the
number of selected chords opened so far. At each first endpoint
branch on the chord bit and increase the count if selected. At the
second endpoint use and forget the bit. Apply the indicated state
change at both endpoints, discarding invalid states. Sum multiplicities
on merging records, accepting equal initial and final states at
count $r$. Each accepted selection follows exactly one history.
Precomputing the sets of open chords gives
$O(N(r+1)(w_*+1)2^{w_*})$ arithmetic operations using ordinary array
indexing and bit updates. Counts use $O(N)$ bits. This is polynomial
for logarithmic width. There is no such bound on the general reduction.

The same state equations are cardinality constraints on three literals.
The second code block exports exactly $3N$ variables to the Boolean
adapter. In particular it avoids the enumeration of candidate subsets.
With the counting-preserving three-color route there are six labeled
colorings per matching. This finite transfer gives no polynomial
bound for solving the resulting coloring instances.

## A separate linear-size reduction preserving the determinant test

Consider the polynomial from [Du, version 3, Definitions 2.1 and
2.2](https://arxiv.org/html/2604.01571v3),

$$
 P_{G,k}(\lambda)=[z^k]\det
   \left(\mathbf 1_{ij\in E}z^{\rho(i,j)}(\lambda+i)^j\right)_{0\le i,j<n},
$$

taking absent entries to be zero. The [withdrawal notice in version
4](https://arxiv.org/abs/2604.01571) reports a flaw. We use just the
polynomial definition. In particular no nonvanishing assertion from
that paper is assumed.

**Claim.** Nonvanishing for all nonempty exact fibers of braces implies
the same for **every** input graph. More generally, it suffices to
test graphs with $|N(X)|\ge\min(N,|X|+a)$ for all nonempty row sets
and any fixed integer $a\ge2$. One obtains an exact coefficient
identity rather than a product of independently feasible counts on
opposite sides of a cut.

If there is no ordinary perfect matching, the nonvanishing implication
is vacuous. Otherwise use the original graph as layer zero. Assume
$n\ge a$ by padding with forced blue diagonal pairs at the end if
needed. Add $n$ more layers, each of side size $a$, with only blue
diagonal edges internally. Between each row layer and the next column
layer cyclically put **all** red edges. Call the result $J$, with
$N=n+an$ rows, preserving the original indices and using matching
indices for the new diagonal pairs.

For any nonempty row set, the internal perfect matchings already
supply its own cardinality in neighbors. If it meets every layer,
all columns are reached. Otherwise some occupied layer is followed
by an empty one, contributing at least $a$ extra neighbors. This
proves the required expansion. A perfect matching sends the same
number of edges across each successive boundary. Indeed incoming and
outgoing counts at a layer both equal the layer size less the number
of internal pairs. Any positive flow thus costs at least $n+1$ red
edges. For every $0\le k\le n$,

$$
 P_{J,k}(\lambda)
   =P_{G,k}(\lambda)\prod_{j=n}^{N-1}(\lambda+j)^j .
$$

The additional diagonal pairs are forced in this range, so the
bijection preserves signs as well. Padding at the beginning of the
argument multiplies by the analogous nonzero factor. This proves the
claim. The construction adds $O(an)$ vertices per side and
$O(a^2n)$ edges. One may even set $a=n$ to achieve square-root scale
expansion with polynomial growth.

### A cancellation even with expansion linear in the side size

The nonvanishing premise actually fails. Here is the earlier
four-block obstruction, followed by a version of the transfer
adapted to this one coefficient.

Take four disjoint blocks on consecutive triples of row and column labels, starting respectively at $a=0,3,6,9$. Assign parameters $d=1,1,2,2$ in this order. Within each triple write the local indices as $0,1,2$. The middle row may use column 1 in red or column 2 in blue. The two outer rows may use all columns, in blue except that column 2 is red when $d=2$.

Put $u=\lambda+a+1$. Extract $(\lambda+i)^a$ from each row with global label $i$ in the triple. Expanding along the middle row, the remaining determinant is

$$
x^d u\big((u+1)^2-(u-1)^2\big)
-u^2\big((u+1)-(u-1)\big)
=-2u^2(1-2x^d).
$$

For the unsigned count there are two choices of outer matching per middle choice, giving $2(1+x^d)$. Thus at $t=2$ there are $2^4(1+2)=48$ matchings. But the signed coefficient is zero since

$$
[x^2]\,(1-2x)^2(1-2x^2)^2=4-4=0.
$$

Pad this instance to any side size $a\ge12$ with forced blue pairs.
Use just two additional layers of width $a$ with blue diagonals,
and complete red transitions cyclically among the three layers.
A matching crossing between layers uses at least three red edges.
Thus the count at two remains 48, with identically zero weighted
coefficient. The same expansion argument gives
$|N(X)|\ge\min(3a,|X|+a)$ for every nonempty row set.
Even this linear surplus cannot validate the proposed deterministic
test. The example concerns the separate transfer with unrestricted
degrees. It makes no analogous claim about a particular labeling
of the cubic construction.

## Executable constructor and checks

Run the Python blocks in order. The first constructs the directed
graph and the decoding map from bridge starts to source edges.
Its regression test checks degrees and the single blue cycle, tests
all vertex deletions on the one-index inputs, and compares all exact
counts in the base for every absent, blue or red assignment through
two indices. The delay proof excludes all auxiliary cycles from the
target range.

~~~python
def build(n, edges):
    """edges maps (row,column) to 0 or 1. Return directed blue edges."""
    assert n >= 1
    assert all(0 <= i < n and 0 <= j < n and c in (0,1)
               for (i,j),c in edges.items())
    h = (n-1).bit_length()
    b = max(n,6)
    d = b + 2*h + 1
    g = []
    def new():
        g.append([])
        return len(g)-1
    def arc(x,y):
        z = new()
        g[x].append(z)
        g[z].append(y)
    def path(x,y,m):
        for _ in range(m-1):
            z = new()
            arc(x,z)
            x = z
        arc(x,y)
    def tree(back):
        a = [new()]
        for _ in range(h):
            c = [new() for _ in range(2*len(a))]
            for i,x in enumerate(c):
                if back:
                    arc(x,a[i//2])
                else:
                    arc(a[i//2],x)
            a = c
        return a
    I,O = [],[]
    for i in range(n):
        x = len(g)
        I.append(tree(True))
        y = len(g)
        O.append(tree(False))
        path(x,y,b)
    links = {}
    for (i,j),r in edges.items():
        x = O[i][j]
        path(x,I[j][i],1+r)
        links[x,g[x][-1]] = (i,j)
    size = len(g)

    # Pair free left and right incidences into a single cycle.
    adj = [[] for _ in range(2*size)]
    for x,row in enumerate(g):
        for y in row:
            adj[x].append(size+y)
            adj[size+y].append(x)
    unvisited = set(range(len(adj)))
    chains = [[],[],[]]
    for x in range(len(adj)):
        if x not in unvisited:
            continue
        todo = [x]
        ends = []
        while todo:
            y = todo.pop()
            if y in unvisited:
                unvisited.remove(y)
                todo.extend(adj[y])
                ends.extend([y]*(2-len(adj[y])))
        a,c = sorted(ends)
        chains[(a>=size)+(c>=size)].append((a,c))
    LL,LR,RR = chains
    assert len(LL) == len(RR)
    ordered = [q for p in zip(LL,RR) for q in p] + LR
    wire = [sorted((a[1],c[0])) for a,c in zip(ordered,ordered[1:]+ordered[:1])]
    w = len(wire)
    assert w >= 12
    L = 4*n*(d+1)+3
    A = [[new() for _ in range(w)] for _ in range(L)]
    for a,c in zip(A,A[1:]):
        for i,x in enumerate(a):
            g[x] = [c[i],c[(i+1)%w]]
    for i,(x,y) in enumerate(wire):
        g[x].append(A[0][i])
        g[A[-1][i]] = [A[0][i],y-size]
    def swap(x,y):
        g[x][-1],g[y][-1] = g[y][-1],g[x][-1]
    for a in range(L-2):
        i = 4*(a%3)
        swap(A[a][i],A[a+1][i+2])
    # Attach the base cycle using wire w-1 and shift 1.
    swap(wire[-1][0],A[0][1])
    return g,d,size,links


def check(g,all_deletions=False):
    N = len(g)
    rev = [[] for _ in g]
    for x,row in enumerate(g):
        assert len(set(row)) == len(row) == 2 and x not in row
        for y in row:
            rev[y].append(x)
    assert all(len(row)==2 for row in rev)
    x,y = 0,g[0][0]
    seen = set()
    while x not in seen:
        seen.add(x)
        x = sum(rev[y])-x
        y = sum(g[x])-y
    assert x==0 and len(seen)==N
    if all_deletions:
        for j in range(N):
            for a in (g,rev):
                todo = [int(j==0)]
                seen = {j}
                while todo:
                    x = todo.pop()
                    if x not in seen:
                        seen.add(x)
                        todo.extend(a[x])
                assert len(seen)==N


def test():
    from itertools import permutations, product
    from collections import Counter
    for n in (1,2):
        for labels in product([-1,0,1],repeat=n*n):
            edges = {divmod(i,n):v for i,v in enumerate(labels) if v>=0}
            g,d,size,links = build(n,edges)
            check(g,n==1)
            expected = Counter()
            for p in permutations(range(n)):
                if all((i,j) in edges for i,j in enumerate(p)):
                    expected[2*(n*d+sum(edges[i,j] for i,j in enumerate(p)))] += 1
            # Cycle packs within the base via the diagonal-augmented matrix.
            rows = [[x]+[y for y in g[x] if y<size] for x in range(size)]
            got = Counter()
            def visit(left,avail,used):
                if not left:
                    if 2*n*d <= used <= 2*n*(d+1):
                        got[used] += 1
                    return
                x = min(left,key=lambda i:sum(y in avail for y in rows[i]))
                for y in rows[x]:
                    if y in avail:
                        visit(left-{x},avail-{y},used+(x!=y))
            visit(set(range(size)),set(range(size)),0)
            assert got == expected
    for n in (3,4,5):
        check(build(n,{(x,y):(x+y)%2 for x in range(n) for y in range(n)})[0])

test()
~~~

The second block is independent of the constructor. With the finite
Universal Engine reductions on the import path call `check_routes()`
to test all three positive targets on the indicated three-chord example.

~~~python
def selection(pi,r):
    n = len(pi)
    assert sorted(pi)==list(range(n)) and 1<=r<=n
    inv = [None]*n
    for i,j in enumerate(pi):
        inv[j] = i
    def y(p):
        return n+1+(p%(2*n))
    rows = [["card",list(range(1,n+1)),"=",r]]
    for i in range(n):
        rows.append(["card",[y(2*i),i+1,-y(2*i+1)],"=",1])
        rows.append(["card",[y(2*i+2),inv[i]+1,-y(2*i+1)],"=",1])
    return dict(kind="boolean",n=3*n,constraints=rows)


def check_routes():
    import routes
    for r,yes in [(1,True),(2,False),(3,True)]:
        p = selection([1,2,0],r)
        z = routes.solve(p)
        assert z["answer"] is yes and routes.verify(p,z)
        if yes:
            layer = routes.compile_problem(p,"3color_count")
            colors = layer.encode(z["witness"])
            assert list(layer.decode(colors))==z["witness"]
~~~
