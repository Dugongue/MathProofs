# Asymmetric graphs with a single Weisfeiler–Leman fibre

**Theorem.** For each integer $k\ge 2$ there are arbitrarily large finite simple asymmetric graphs on which all constant $k$-tuples have the same stable $k$-WL colour. Different choices of the edge labels in the construction give $k$-WL indistinguishable graphs. For $k=3$ an explicit example has 960 vertices.

This answers the second question of [David Roberson, MathOverflow 336798 (2019)](https://mathoverflow.net/questions/336798/asymmetric-graphs-stable-under-3-dimensional-weisfeiler-leman). The [Left to Solve entry](https://lefttosolve.com/p/mo-336798) records both questions. Its formal target and reduction R1 concern the stronger first question, stability of the entire initial triple partition. That question remains open here. In particular, the 960-vertex example fails that stronger condition.

The idea is to separate local consistency of binary equations from global uniqueness, as in constructions of [hard asymmetric graphs for graph isomorphism](https://www.jgaa.info/index.php/jgaa/article/download/paper492/2466/2273). We place the same system of linear functionals around each vertex of a circulant. This lets local comparisons move between any two positions. A choice of right-hand side breaks the remaining global rotations and reflections.

## A local comparison

Let $B$ be an undirected circulant on $\mathbb Z/n$, with nonzero symmetric step set $S$ (so $0\notin S$ and $S=-S$). Write $V=\mathbb F_2^d$. Choose vectors $c_s\in V$ such that every set of at most $k$ distinct indices gives linearly independent vectors. Assign one bit $b_{ij}=b_{ji}$ to each edge of $B$. Define $G_b$ on the blocks $X_i=\{i\}\times V$. Two vertices $(i,x),(j,y)$ are adjacent exactly when $ij$ is a base edge and
$$
 c_{j-i}\cdot x+c_{i-j}\cdot y=b_{ij}.
$$

Use the refinement that records the joint multiset of the $k$ replacement colours for a common replacement vertex. Compare $G_b$ and $G_{b'}$, allowing $b'=b$. On any set $I$ of occupied blocks compare tuples by the map
$$
 (i,x)\longmapsto(i+t,x+u_i),\qquad
 c_{j-i}\cdot u_i+c_{i-j}\cdot u_j=b_{ij}+b'_{i+t,j+t}
 \quad(ij\in E(B[I])).
$$
Such tuples have the same initial colour. For a tuple of length $k$, extend this correspondence to a bijection on all vertices as follows. For each unoccupied $h$, independently choose $u_h$ to meet the equations from $h$ to its neighbours in $I$. At most $k$ independent forms are prescribed, so this is possible. No equations between new blocks are needed. For each replacement vertex, all $k$ pairs of resulting tuples still admit the displayed comparison. Induction on refinement rounds proves equality of colours. In particular all constant tuples agree, since a single occupied block imposes no equations.

Starting from the empty tuple and taking $t=0$, choose such a bijection at each prefix and use it to pair the next entries. This gives a bijection of all $k$-tuples preserving colours, hence indistinguishability.

## The global obstruction

Suppose the blocks are intrinsically recognizable and the $c_s$ span $V$. Every automorphism induces an automorphism $h$ of $B$, by existence of edges between blocks. For each neighbour $j$ of $i$, the two neighbourhoods in $X_j$ of vertices of $X_i$ distinguish precisely the two values of $c_{j-i}\cdot x$. Consequently the map $f_i$ on vector coordinates of block $i$ satisfies
$$
 c_{h(j)-h(i)}\cdot f_i(x)=c_{j-i}\cdot x+\epsilon_{ij}
$$
for a constant bit. Subtracting the value at zero shows $f_i(x)=A_i x+v_i$ with $A_i$ invertible linear, since the target forms span. On writing $w_{h(i)}=v_i$ the edge equations imply
$$
 (Lw)_{ab}=c_{b-a}\cdot w_a+c_{a-b}\cdot w_b
 = b_{ab}+b_{h^{-1}(a),h^{-1}(b)}.
$$
Thus it suffices that $L$ have trivial kernel and that $b+hb$ lie outside its image for each possible nonidentity $h$. Indeed when $h$ is the identity the spanning condition forces every $A_i$ to be the identity as well.

## Arbitrary dimension of refinement

Take $d=9k$, $r=3d$, and $n$ any power of two greater than $8r$. Use steps $\pm1,\ldots,\pm r$. We can choose the forms so that in addition to local independence, $c_s+c_{-s}$ for $1\le s\le d$ form a basis. In fact, sample all $6d$ vectors independently and uniformly. The probability of the basis condition is $\prod_{j=1}^d(1-2^{-j})>1/4$, by bounding the product from $j=2$ below by one minus the sum of the omitted fractions. The probability of a nonempty vanishing subsum of length at most $k$ is at most
$$
 2^{-d}\sum_{j=1}^k\binom{6d}{j}\le(54e/512)^k<1/4.
$$
The binomial estimate follows by weighting each term with $(k/(6d))^{j-k}$ and applying $1+x\le e^x$.

Two vertices in the same block have a common neighbour, since disagreement on every step would make their difference orthogonal to the basis of pair sums, hence zero. For different blocks they have a common neighbour exactly at cyclic distances at most $2r$. Indeed, the two centres then have an intermediate common base neighbour distinct from both (for distance one choose a neighbour on the outside), and the two equations there are independent. Thus the closed distance-two neighbourhoods coincide exactly within blocks, being unions over distinct cyclic intervals of length $4r+1$. Moreover an automorphism of $B$ preserves cyclic distance one, since among pairs of different centres the closed base neighbourhoods overlap most for consecutive centres. Hence only dihedral permutations are possible.

The kernel of $L$ is shift invariant. For the cyclic shift $T$ we have $(T-1)^n=0$ over $\mathbb F_2$. Any nonzero kernel would therefore contain a nonzero constant vector sequence, by taking the last nonzero iterate of $T-1$. This contradicts the basis condition.

Finally, sample $b$ uniformly on the $nr$ edges. A nonidentity dihedral permutation fixes at most $2r$ edges. No nonzero rotation fixes an edge of length below $n/2$, and for a reflection $i\mapsto a-i$ each fixed edge $\{i,i+s\}$ satisfies $2i=a-s$ modulo $n$. The rank of $1+h$ on edge labels is the number of edges minus the number of orbits, at least $(nr-2r)/2$. Thus the probability of any forbidden coincidence is bounded by
$$
 2n\,2^{nd-(nr-2r)/2}=2n\,2^{-d(n/2-3)}<1.
$$
This proves the theorem for arbitrarily large orders.

## A 960-vertex witness

Take $B=K_{15}$, $d=6$, and set $b$ equal to one only on $\{0,1\}$. In order of steps $1$ to $14$ use the six-bit vectors
$$
 41,49,28,58,63,55,16,25,27,17,61,21,59,62.
$$
Two vertices from distinct blocks have $13\cdot16=208$ common neighbours by pairwise independence. In a single block the count is divisible by 32, so the blocks are intrinsic. This difference on nonadjacent pairs also separates the initial triples $(u,u,v)$ after one refinement, ruling out full stability.

The code $C=\{(c_s\cdot x)_s:x\in V\}$ has exactly one word of weight 13, with zero in coordinate 1. The linear parts $A_i$ above imply that the permutation of steps at any block preserves $C$, so it preserves step 1. Thus $h(i+1)=h(i)+1$, leaving only rotations. The following self-contained certificate checks the local independence, the code assertion, rank 90 for $L$ and rank 91 after adjoining each nonzero rotation difference. Integers represent binary rows, with the lowest bit first.

~~~python
from itertools import combinations

c = [0,41,49,28,58,63,55,16,25,27,17,61,21,59,62]
assert len(set(c)) == 15
assert all((a ^ b) not in c for a,b in combinations(c[1:],2))
C = [tuple((x & a).bit_count() % 2 for a in c[1:]) for x in range(64)]
assert len(set(C)) == 64
assert [w for w in C if sum(w) == 13] == [(0,) + (1,)*13]

def rank(rows):
    pivots = {}
    for row in rows:
        while row:
            p = row.bit_length()
            if p not in pivots:
                pivots[p] = row
                break
            row ^= pivots[p]
    return len(pivots)

edges = list(combinations(range(15),2))
L = [(c[j-i] << (6*i)) ^ (c[15+i-j] << (6*j)) for i,j in edges]
assert rank(L) == 90
for t in range(1,15):
    support = {(0,1), tuple(sorted((t,(t+1)%15)))}
    assert rank((row << 1) | int(e in support)
                for row,e in zip(L,edges)) == 91
~~~
