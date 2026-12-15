# Exact bipartite matching via assignments to Ferrers graphs

Given a bipartite graph with red and blue edges and an integer $t$, we want a perfect matching with exactly $t$ red edges. We give a deterministic counting and search algorithm under a sparsity promise, a reduction of general instances to highly extendable graphs, and a counterexample to affine-slice nonvanishing on a brace. The unrestricted deterministic polynomial-time question of ProofAtlas 203 stays open here.

## 1. Keep the block used by each vertex

Suppose the graph has $n$ vertices on each side. Partition its edges into $h$ nonempty blocks. The vertex sets of different blocks may overlap. Within each block $b$ impose the following two conditions.

* The row neighborhoods are nested under inclusion. Such a graph is called a Ferrers graph. Different blocks may have different row orders.
* The red indicator satisfies $\rho(i,j)=u_b(i)+v_b(j)$ on the edges of the block. Monochromatic blocks qualify. Test this condition by setting one potential to zero in each connected component, propagating across edges and checking consistency.

A **profile** of a perfect matching records the block of the matched edge at each vertex. A monochromatic complete bipartite graph in one block has just one profile for its $n!$ perfect matchings. The promise concerns only profiles realized at the requested red count.

**Theorem 1.** Given the partition and a positive upper bound $B$ on the number of such profiles, one can list them all, count the perfect matchings at the target and return a witness if one exists, deterministically in time polynomial in $n$ and $B$. The profiles need not be supplied. An incorrect bound still gives only genuine profiles, but the list may be incomplete.

Handle empty graphs and targets outside $0,\ldots,n$ directly. Number rows and columns from $0$ to $n-1$ and blocks from $0$ to $h-1$.

**One profile.** In each block retain the rows and columns naming it. Their numbers must agree. Process retained rows in increasing neighborhood order, breaking ties by row index. If row number $k$ in this order, starting at one, has $d_k$ retained neighbors, there are exactly $d_k-k+1$ choices whenever earlier rows have been matched. All previously chosen columns belong to its neighborhood. A nonpositive factor means failure. Otherwise multiply these factors across all rows and blocks for the exact multiplicity and take any available choices for a witness. Test the red count on this witness. Additivity makes the count constant since each retained vertex contributes its potential exactly once.

**A signed sum per profile.** Give rows of each whole block distinct ranks $r_b(i)$ starting at one in increasing neighborhood order. Set

$$
w_{ij}=Q^{r_b(i)j},\qquad Q=n!+1.
$$

In any feasible profile there is a unique matching maximizing the exponent of $Q$ in its weight product. Indeed, in each block the earliest remaining row must take its smallest available neighboring column. If it took a larger one, the later row using the smaller column could take the larger one by nesting. Swapping would increase the exponent by the product of the positive differences in ranks and column indices. Repeating gives uniqueness. The signed sum of weight products within any realized profile is therefore nonzero. A single largest power dominates at most $n!-1$ smaller powers.

**Separation by small moduli.** Put $H=\max(2,h)$. Encode the profile with digits $a_0,\ldots,a_{2n-1}$ in row order followed by column order as $A=\sum_s a_sH^s$. An edge in block $b$ contributes $e_{ij}=b(H^i+H^{n+j})$. These contributions sum to $A$ on a matching. Put $L=2n\lceil\log_2 H\rceil$. Distinct codes differ in absolute value by less than $2^L$.

At least one modulus in the range

$$
1\le m\le M=L\binom{B}{2}+2
$$

separates all realized target profiles. Let $D$ be the product of their positive pairwise differences, with empty product one. Then $1\le D\le 2^{M-2}$. If every modulus caused a collision, their least common multiple would divide $D$. Yet $\mathrm{lcm}(1,\ldots,M)\ge 2^{M-1}$. Indeed, every $M\binom{M-1}{k}$ divides this least common multiple. For each prime power $q$ the corresponding summand in the factorial formula for its prime's valuation is

$$
\lfloor M/q\rfloor-\lfloor k/q\rfloor-\lfloor (M-1-k)/q\rfloor,
$$

either zero or one, and zero for $q>M$. The maximum of the $M$ integers $M\binom{M-1}{k}$ is at least their average $2^{M-1}$.

**Reading the profiles.** For each such $m$ form the matrix with zero entries off the graph and entries

$$
w_{ij}x^{\rho(i,j)}y^{e_{ij}\bmod m}
$$

on edges. Take the coefficient of $x^t$ in its determinant and reduce powers of $y$ modulo $y^m-1$. Each residue coefficient is exactly the signed weight sum over matchings with that residue and red count. Repeat for each vertex and block after discarding edges incident to that vertex outside that block.

For each nonzero original residue coefficient, try to read a single block at each vertex by looking for a unique nonzero restricted coefficient at that residue. If successful, validate the resulting profile by the first procedure, retaining only genuine target profiles. Deduplicate across moduli. For a separating modulus, every realized profile gives a nonzero coefficient and exactly its own digit at every vertex. Even for a modulus with collisions, validation excludes false profiles. Summing the multiplicities gives the claimed count.

Before reduction of the determinant its bidegree is at most $(n,n(m-1))$. Consecutive integer evaluation grids and exact interpolation suffice. All individual weights have polynomial bit length, and so do the determinant values on those grids by the permutation expansion. The codes have at most $L$ bits. Exact linear algebra takes polynomial bit time, for instance by fraction-free elimination with intermediate minors of polynomial bit length. This proves the theorem.

## 2. An embedding preserving every low count

**Theorem 2.** Suppose $G$ has at least one perfect matching, regardless of its red count, $n\ge r\ge 2$ and $s\ge1$. There is a graph on $N=n+rs$ vertices per side satisfying

$$
|N(S)|\ge \min(N,|S|+r)
$$

for each nonempty row set $S$, where $N(S)$ denotes its column neighborhood. For each $t\le s$ the number of exact matchings is multiplied by $(r!)^s$. Restriction to the original vertices recovers a corresponding matching of $G$.

**Proof.** Layer zero is $G$. Append $s$ layers each consisting of a blue complete bipartite graph of size $r$ per side. From the rows of every layer to the columns of the next, cyclically, add every edge in red. Each layer has equally many rows and columns. Hence the number of matching edges going to the next layer equals the number arriving from the preceding layer, a common integer around the cycle. If positive, at least $s+1$ red edges occur. For all requested counts only internal matchings are possible, proving the multiplicity.

If every layer has a row in $S$, all columns are neighbors. Otherwise the internal perfect matchings already give at least $|S|$ columns. There is a represented layer immediately followed by one with no selected row. Its outgoing edges add a whole fresh layer of at least $r$ columns. This proves the inequality.

The graph is connected, and any matching of at most $r$ edges extends to a perfect matching. Deleting its endpoints leaves Hall's condition by the inequality. In particular for $r=2$ this is a bipartite brace in the usual 2-extendable sense. The graph has no nontrivial tight cut either. If a cut is crossed exactly once by every perfect matching, its shore has a surplus of one vertex of one part, say rows. No column of this shore can have a neighbor outside it, since every edge extends. The same expansion bound holds on the column side by the identical argument in reverse cyclic order. Thus the shore has no columns or contains at least $N-1$ columns, so one shore is a singleton.

For a general instance one first checks ordinary perfect matching by augmenting paths. One may pad with isolated blue matched pairs to attain at least $r$ rows. Use $s=n$ for the original positive size $n$. For every fixed $0<\epsilon<1$, taking $r=2n^a$ with a positive integer $a>(1-\epsilon)/\epsilon$ gives $r\ge N^{1-\epsilon}$ for all sufficiently large inputs, with polynomial size. Thus even this degree of extendability would suffice for the unrestricted decision problem if a polynomial-time algorithm on that class were found.

**The sparsity limitation is real.** Start with $m$ disjoint six-cycles, each having one red edge in each of its two alternating matchings. Use $t=s=m$ and $r=2$. This brace on $5m$ vertices per side has at least $2^m$ target profiles for every partition allowed by Theorem 1. Indeed, choose the alternating matchings independently and fix the other layers. If two choices gave the same profile, on a cycle where they differ both incident cycle edges at every vertex would have the same block. The entire cycle would lie in one block. Restricted to its three rows and columns that block would be an induced six-cycle, impossible for nested neighborhoods.

**Counting even when the profile bound fails globally.** For each edge, minimize and maximize the red count of a perfect matching containing it. Discard the edge if no such matching exists or the resulting interval misses $t$. Every target matching survives. These interval tests alone do not certify existence at $t$.

The extrema are computable in polynomial time. Fix the edge and delete both endpoints. Starting with an empty matching in the remainder, augment along alternating paths between unmatched vertices until perfect or until no augmentation exists. In the latter case a larger matching is impossible, since its symmetric difference with the current one would contain an augmenting path. To minimize the red count, direct unused edges from rows to columns with cost $\rho$ and matched edges backwards with cost $-\rho$. Flip along any negative directed cycle. Each flip saves at least one and there are at most $n$ flips. Detect negative cycles by computing the minimum cost of walks between each pair of vertices at each length up to the vertex count, extending by one edge at a time. A shortest negative closed walk is a simple cycle. In the absence of such a cycle no better matching exists, since the difference with a better matching would decompose into cycles of negative total cost. Negating costs handles maximization. Add back the contribution of the fixed edge.

For every connected component of the remaining graph, form its polynomial whose coefficient at $x^j$ counts its perfect matchings at red count $j$. An unbalanced component gives zero. For balanced components Theorem 1 suffices provided a polynomial profile bound is supplied for each component and each local count. Take the coefficient at $x^t$ in the product, using ordinary convolution. A successful count split and local witnesses also give a global witness. This extension can handle exponentially many global profiles. In the six-cycle example every interlayer edge fails the interval test, so the remaining components all have bounded size.

## 3. A brace where the affine determinant misses all 192 witnesses

The test in Theorem 1.2 of [Yuefeng Du, *Bipartite Exact Matching in P*, version 3](https://arxiv.org/pdf/2604.01571v3) uses

$$
P_t(\lambda)=[x^t]\det\bigl(\mathbf 1_{ij\in E} x^{\rho(i,j)}(\lambda+i)^j\bigr).
$$

Here absent entries are zero and labels start at zero. The [withdrawal notice](https://arxiv.org/abs/2604.01571) dates from December 7, 2026. We disprove the stated nonvanishing implication for braces directly. No assumption concerning decomposition along tight cuts is involved.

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

Apply Theorem 2 with $s=r=2$, labeling the extra layers consecutively after the first twelve positions. The result is a brace on 16 vertices per side. It has $48(2!)^2=192$ target matchings. All stay within layers, so their signs multiply and their weighted determinant coefficient is the old zero polynomial times the two internal determinants. The construction works at arbitrarily large layer widths by padding after the original triples with blue pairs when necessary.

The counterexample rules out this particular universal substitution. It leaves open deterministic polynomial-time exact matching for arbitrary inputs. For related work under complexity assumptions see [*Deterministic Exact Matching in Subexponential Time*](https://arxiv.org/abs/2612.04427).

## 4. Reproducing the example

This Python 3.11 program checks every nonempty row subset and enumerates all target permutations in the full graph. It evaluates the signed sum at 121 points, sufficient since its degree is at most $0+\cdots+15=120$. It verifies noncancellation within each of eight profiles for the displayed monochromatic rectangle partition and finds separating modulus 13. This small check sums directly over permutations in place of computing the determinants in Theorem 1. For each rectangle it uses global row indices as increasing ranks. The uniqueness argument works for these ranks because neighborhoods in each rectangle are equal.

Run with assertions enabled. Optionally pass the directory of the Universal Engine modules as the sole argument. The graph module checks the count using four choices per triple (the high bit selects the positive red count) and two per added layer. The jets module checks sufficiency of the 121 simple evaluations for the degree bound. The arithmetic itself uses only the standard library.

~~~python
from itertools import product
from math import factorial, prod
import sys

n = 16
E = [{} for _ in range(n)]
blocks = []
def add(A, B, red=0):
    t = len(blocks)
    blocks.append((set(A), set(B), red))
    for i, j in product(A, B):
        assert j not in E[i]
        E[i][j] = (t, red)

for k, d in enumerate((1, 1, 2, 2)):
    a, b, c = 3*k, 3*k+1, 3*k+2
    add([b], [b], 1)
    add([b], [c])
    add([a, c], [a, b])
    add([a, c], [c], d-1)
G, H, J = range(12), range(12, 14), range(14, 16)
add(H, H)
add(J, J)
add(G, H, 1)
add(H, J, 1)
add(J, G, 1)

adj = [sum(1 << j for j in row) for row in E]
neigh = [0]*(1 << n)
for s in range(1, 1 << n):
    b = s & -s
    neigh[s] = neigh[s ^ b] | adj[b.bit_length()-1]
    assert neigh[s].bit_count() >= min(n, s.bit_count()+2)

def match(p=(), used=0, red=0):
    i = len(p)
    if i == n:
        if red == 2:
            yield p
        return
    for j, (_, r) in E[i].items():
        if not used >> j & 1 and red+r <= 2:
            yield from match(p+(j,), used | (1 << j), red+r)

def sign(p):
    return (-1)**sum(a > b for i, a in enumerate(p) for b in p[i+1:])

F = list(match())
assert len(F) == 192
for z in range(121):
    assert sum(sign(p)*prod((z+i)**j for i,j in enumerate(p))
               for p in F) == 0

def code(p):
    v = [0]*(2*n)
    for i,j in enumerate(p):
        v[i] = v[n+j] = E[i][j][0]
    return sum(t*len(blocks)**i for i,t in enumerate(v))

sums = {}
for p in F:
    key = code(p)
    power = sum(i*j for i,j in enumerate(p))
    sums[key] = sums.get(key, 0) + sign(p)*(factorial(n)+1)**power
assert len(sums) == 8 and all(sums.values())
m = next(m for m in range(1, 10000) if len({a % m for a in sums}) == 8)
print(len(F), len(sums), m)

if len(sys.argv) == 2:
    sys.path.insert(0, sys.argv[1])
    import graphs, jets
    opt = list(product(range(4), repeat=4))
    allowed = [list(a) for a in opt if
               sum(d*(v//2) for d,v in zip((1,1,2,2), a)) == 2]
    p = dict(kind="graphs", domains=[4]*4+[2]*2,
             constraints=[dict(scope=list(range(4)), allowed=allowed)])
    r = graphs.solve(p)
    assert graphs.verify(p,r) and r["certificate"]["count"] == len(F)
    p = dict(kind="jets", degree=120, batches=[dict(depths=[1]*121, cost=121)])
    r = jets.solve(p)
    assert jets.verify(p,r) and r["answer"]
    print("Engine checks passed")
~~~
