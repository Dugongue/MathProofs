# Rank 203 · Convexity after fixing parities of interval totals

Take the blue cycle in order $u_0,v_0,\ldots,u_{N-1},v_{N-1}$
and the red chords $u_i v_{\pi(i)}$. A **piece** is a consecutive
interval of source indices on which $\pi$ increases by one per
step or decreases by one per step. Use the linear order with no
wrap in a piece. Split wherever $|\pi(i+1)-\pi(i)|\ne 1$.
A permutation cannot turn from a unit increase to a unit decrease
without repeating a value, so this gives a minimum partition.

**Theorem.** Let there be $b$ pieces. Specify a bit $s$ for the
initial state of the endpoint scan and a parity for each piece
total (the number of selected red chords from that piece). The
attainable vectors of piece totals are exactly the integer vectors
of those parities in a convex polyhedron with a polynomial-size
extended linear formulation. The formulation can be constructed
in polynomial time. This describes support, without multiplicities.

Consequently one can decide feasibility with arbitrary additional
binary-encoded integer linear inequalities on the totals, and
recover a witness, in deterministic polynomial time for fixed $b$.
For rank 203 impose just $\sum_j t_j=r$. For $r=0$ take the blue
cycle matching directly. The theorem also implies a discrete
convexity statement for any $b$. A convex combination of attainable
totals for a common $s$ and common parities is attainable whenever
it is integral with those same parities.

Antipodal chords $\pi(i)=(i+(N-1)/2)\bmod N$ on odd $N\ge3$
have two pieces. Every half-cycle scan separates all $N$ chords.
Thus the algorithm
can apply even when scanning the endpoints and remembering all
open chords would require $N$ bits. The parameter is unbounded in
general, as illustrated below.

## Two signed terms per inequality

Let $x_i$ denote the selection bit at $u_i$. During a scan starting
at $s$, add $x_i$ at $u_i$ and subtract $x_{\pi^{-1}(i)}$ at $v_i$.
Require the state after every step to lie in $[0,1]$. The final
state automatically equals $s$. With integer bits this is equivalent
to cyclic alternation of the selected endpoints for some $s$.
For a positive target it makes every remaining blue path even,
so the unique blue completions give the required perfect matching.

Write $P_i=\sum_{h<i}x_h$. Set $P_0=0$ and each piece boundary
prefix equal to the sum of preceding totals $t_j$. The remaining
prefixes $z$ must be integral. Enforce $0\le P_{i+1}-P_i\le1$.
After any scan step the state is
$$
 s+P_a-\sum_{\pi(h)<c}x_h ,
$$
where $a,c$ count the source and target endpoints scanned.
The last sum takes whole pieces and at most one partial piece,
since their image intervals partition the target order. A partial
piece $[l,h)$ contributes $P_j-P_l$ or $P_h-P_j$ for some $j$.
Hence each inequality has at most two signed terms in $z$, counting
repetitions. Its right hand side is integer affine in $t$.

This observation gives a checkable extension. One may order the
chords arbitrarily for computing prefixes and choose any partition
in that order. Expand every scan state in these prefixes, substitute
boundary totals, and combine terms. If the sum of absolute values
of the remaining coefficients in each row is at most two, the same
theorem holds. The increment bounds always meet this test.

For a given order there is an efficient search for suitable
boundaries. Start with only $0,N$ fixed. If any row fails,
take any three occurrences among its surviving terms, repeating
the index of a coefficient of magnitude two as needed. At least
one of these indices must become a boundary. Replacing a prefix
by a sum of totals leaves every other prefix coefficient unchanged.
Branch on the at most three choices and stop at $b-1$ internal
boundaries. This finds a passing partition with at most $b$
blocks if one exists, in $O(3^b)$ times a polynomial in $N$.
For a prescribed set of totals one must retain the corresponding
boundaries throughout the search.

## Integer feasibility of signed pairs

First fix all totals to integers. Keep constant inequalities as
direct tests. Represent the signed values $z_i,-z_i$ by opposite
nodes $p,\bar p$, using $V(p)$ for their values. For
$V(p)+V(q)\le w$ insert edges $\bar p\to q$ and $\bar q\to p$
of weight $w$. Double a unary inequality to obtain a repeated pair.
Each edge $a\to c$ enforces $V(c)-V(a)\le w$.

Two tests suffice for integral feasibility.

1. There is no negative directed cycle.
2. For each $p$, any odd-weight walk from $p$ to $\bar p$ and
   any odd-weight walk back have total weight at least two.

Indeed, integral values force the difference between opposite nodes
to be even. Each odd upper bound along a walk can be decreased by
one, proving necessity.

For sufficiency, take integer shortest-path potentials $d$ from a
new source joined to every node by a zero edge. Then
$V(p)=(d(p)-d(\bar p))/2$ gives feasible half-integral values,
by averaging each edge inequality with its opposite.
Only tight edges between two nonintegral nodes constrain rounding.
Other edges have enough slack for rounding to nearest integers,
as one nonintegral endpoint gives at least half a unit of slack,
and two give at least a unit if the edge is slack.

On nonintegral nodes, for every tight edge $a\to c$ require
rounding $c$ up to imply rounding $a$ up. Opposite nodes must
round in opposite directions. These are Boolean implications
closed under contraposition. No strongly connected component
can contain opposite nodes. Otherwise there are tight walks
both ways between them, whose weights are odd by half-integrality
and sum to zero. This violates test 2. In a topological order
of the component graph of implications round a node up exactly
when its component is later than that of its opposite. An implication
and its contrapositive then ensure that truth propagates. This
constructs an integral solution in polynomial time.

## Projecting to the totals

Now leave $t$ variable, fixing its parities. Each edge weight
$w(t)$ has known parity on the intended lattice. Express test 1 by
real potentials with differences bounded above by edge weights.
For test 2 use a graph with vertices $(p,e)$ for $e=0,1$. Each
edge $a\to c$ lifts to both
$$
 (a,e)\to(c,(e+w(t))\bmod 2)
$$
with the original affine weight, where the second coordinate is
computed modulo two using the fixed parities. Thus walks from
$(p,0)$ to $(\bar p,1)$ project exactly to odd-weight walks.

For each signed node $p$, introduce a separate real potential
$H_p$ on this graph with all edge differences bounded by their
weights. Put
$$
 D_p=H_p(\bar p,1)-H_p(p,0),\qquad
 D_p+D_{\bar p}\ge 2 .
$$
Such potentials imply test 2 by summation. Conversely the lifted
graph has no negative cycle under test 1. Each $D_p$ can attain
the shortest distance to its target by shortest-path potentials,
or be arbitrarily large for an unreachable target. For the latter
statement, assign distances on reachable nodes and shift any
feasible potential on unreachable nodes upward sufficiently.
No edge leaves the reachable set. The potentials are independent,
so test 2 suffices to realize all displayed bounds.

Together with direct tests and the piece length bounds on $t_j$,
these real linear conditions give the claimed polyhedron after
projection. There are $O(N^2)$ auxiliary real variables and
inequalities. Each weight has a polynomial-length encoding.
Enumerate the two initial states and $2^b$ parity vectors $\eta$.
Substitute $t=2m+\eta$ and impose the requested linear constraints.
Only $b$ integer variables $m$ remain. The fixed-dimension mixed
integer programming theorem of [H. W. Lenstra Jr., §5 (1983)](https://doi.org/10.1287/moor.8.4.538)
gives the stated polynomial bound for fixed $b$. Binary search
within the piece lengths recovers the totals, followed by the
rounding construction above. Alternatively, enumerating all totals
gives an elementary $(N+1)^b$ times polynomial algorithm.

For a family with many pieces, let $N=2m$ with $m\ge3$,
and map $2i\mapsto 2i+2$, $2i+1\mapsto 2i+5$ modulo $N$.
The even and odd targets each form a permutation of their own
parity class. No chord coincides with a blue edge. Adjacent
differences are $3$ or $-1$ modulo $N$, so at least $m$ splits
occur. The strict Hall promise even holds. For any nonempty source
set of size at most $N-2$ with at least two cyclic runs, the blue
neighbors alone suffice. For a single run ending at $j$ the blue
neighbors omit $j+1$. If $j$ is odd and the run has length at
least two, or $j$ is even and the length is at least four, the
preimage of $j+1$ lies in the run, respectively $j-1$ or $j-3$.
In the remaining short runs $\pi(j)$ itself lies outside the blue
neighbors.

Even the boundary search in source order needs linearly many
boundaries here. For an odd $c$ with $5\le c\le N-5$, after
$c$ complete source-target pairs the scan has contributions
$+x_{c-4}+x_{c-2}+x_{c-1}$ locally. Indeed these and only
these source indices below $c$ map to targets at least $c$.
All negative terms from sources at least $c$ come from wraparound
at indices at least $N-4$. In the prefix expansion the four
indices $c-4,c-3,c-2,c$ therefore have nonzero coefficients.
At least two must become boundaries. Taking $c=5,11,17,\ldots$
gives disjoint requirements. This lower bound concerns a fixed
order. A way to keep the number of integer variables bounded for
general rank 203 instances remains open here.

## Reproducible check

The following compares the fixed-total graph test with direct
enumeration for every permutation through order six, every vector
of totals and both starts. It also tests the boundary search on
a size-eight example with eight original pieces. It permits permutations that would
duplicate blue edges, since the scan statement needs no simplicity
promise. For test 2 it suffices to check opposite shortest distances
summing to zero with one odd. Any violating odd walks would sum to
zero by test 1 and both would then be shortest.

~~~python
from itertools import permutations, product

def pieces(pi):
    cuts = [0] + [i for i in range(1, len(pi))
                  if abs(pi[i] - pi[i-1]) != 1] + [len(pi)]
    return list(zip(cuts, cuts[1:]))

def compress(pi, limit):
    n = len(pi)
    rows, f = [], [0]*(n+1)
    for i in range(n):
        for j,s in [(i,1),(pi.index(i),-1)]:
            f[j+1] += s
            f[j] -= s
            rows.append([k for k in range(1,n) for _ in range(abs(f[k]))])

    def search(cuts):
        for row in rows:
            terms = [k for k in row if k not in cuts]
            if len(terms) <= 2:
                continue
            if len(cuts) < limit-1:
                for k in sorted(set(terms[:3])):
                    answer = search(cuts | {k})
                    if answer is not None:
                        return answer
            return None
        ends = sorted(cuts | {0,n})
        return list(zip(ends, ends[1:]))

    assert limit >= 1
    return search(set())

def signed_test(pi, blocks, totals, start):
    # A literal 2*i represents +P_i, its mate 2*i+1 represents -P_i.
    n = len(pi)
    edges, form = [], [0] * (n+1)
    known = {0: 0}
    for (a,b), t in zip(blocks, totals):
        known[b] = known[a] + t

    def add(j, s):
        form[j+1] += s
        form[j] -= s

    def constrain(offset):
        c = offset + sum(form[i] * v for i,v in known.items())
        lits = [2*i + int(a < 0) for i,a in enumerate(form)
                if i not in known for _ in range(abs(a))]
        assert len(lits) <= 2
        if not lits:
            return 0 <= c <= 1
        for sign,w in [(0,1-c), (1,c)]:
            u,v = lits[0] ^ sign, lits[-1] ^ sign
            for x,y in [(u,v),(v,u)]:
                edges.append((x ^ 1, y, w * (3-len(lits))))
        return True

    for i in range(n):
        add(i,1)
        if not constrain(0):
            return False
        add(i,-1)
    for i in range(n):
        add(i,1)
        if not constrain(start):
            return False
        add(pi.index(i),-1)
        if not constrain(start):
            return False

    # Floyd-Warshall on just the used vertices.
    nodes = sorted({u for x,y,_ in edges for u in [x,y]})
    inf = float("inf")
    d = {u:{v: (0 if u==v else inf) for v in nodes} for u in nodes}
    for u,v,w in edges:
        d[u][v] = min(w, d[u][v])
    for k in nodes:
        for u in nodes:
            for v in nodes:
                d[u][v] = min(d[u][v], d[u][k] + d[k][v])
    if any(d[u][u] < 0 for u in nodes):
        return False
    return all(
        d[u][u^1] + d[u^1][u] != 0 or d[u][u^1] % 2 == 0 for u in nodes)

def compare(pi, blocks):
    n = len(pi)
    good = set()
    for x in product(range(2), repeat=n):
        totals = tuple(sum(x[a:b]) for a,b in blocks)
        for start in [0,1]:
            state = start
            for i in range(n):
                state += x[i]
                if state > 1:
                    break
                state -= x[pi.index(i)]
                if state < 0:
                    break
            else:
                good.add((totals,start))
    for totals in product(*(range(b-a+1) for a,b in blocks)):
        for start in [0,1]:
            answer = signed_test(pi, blocks, totals, start)
            assert answer == ((totals,start) in good)

for n in range(1,7):
    for pi in permutations(range(n)):
        compare(pi, pieces(pi))

example = (3,5,7,1,6,0,2,4)
assert len(pieces(example)) == 8 and compress(example, 3) is None
compare(example, compress(example, 4))
~~~
