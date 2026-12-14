# Doubly exponential order of a single torsion element in a flag complex

**Theorem.** For every integer $M\ge1$ there is a flag complex on $O(\log(2M))$ vertices homotopy equivalent to the mapping cone of a degree-$2^M$ map $S^d\to S^d$, for some $d\ge2$. Its graph can be constructed in time polynomial in the binary length of $M$.

Thus the minimum vertex count for a flag complex having an integral homology element of order $2^M$ is $\Theta(\log(2M))$ when the dimension may vary. The upper construction has just one nonzero reduced integral homology group, cyclic of the indicated order. This gives a flag example in the growing-dimension setting, complementary to [Newman's fixed-dimension work](https://arxiv.org/abs/1707.09271) and his [construction for general simplicial complexes](https://arxiv.org/abs/1804.06787).

## 1. Relations in a flag complex

Use $k\ge3$ bits and form the join of $k$ discrete triples, the $i$th triple consisting of $0_i,1_i,*_i$. This is a flag complex homotopy equivalent to a wedge of $2^k$ spheres of dimension $d=k-1$. Its top homology basis consists of the tensors $e_s$ of the differences $[s_i]-[*_i]$, indexed by Boolean strings. These statements follow by successively joining with a discrete set, which here gives two suspensions wedged together, and using augmented chains of the join.

A pattern specifies the values of some bits, leaving the rest free. Add one vertex coning off the following induced subcomplex. At free bits take the full triple. At fixed bits take the specified value and $*_i$, except at up to two selected fixed bits where one takes both Boolean values. Different new vertices have no edges to each other. The resulting complex is flag since each link so attached is induced.

There is one attaching column for each string matching the pattern. Depending on whether zero, one or two bits were selected, it is

$$
e_s,\qquad e_s-e_{s^i},\qquad
e_s-e_{s^i}-e_{s^j}+e_{s^{ij}},
$$

where superscripts flip bits. Indeed the subjoin is a wedge up to homotopy of one $d$-sphere per matching string. Orienting each selected factor by the difference between the specified bit and the other bit gives exactly the displayed tensors.

These attachments yield, up to homotopy, the mapping cone of the resulting matrix on wedges of $d$-spheres. One can replace the base and domains by wedges, arrange common basepoints by homotopy, and collapse the tree of cone segments to the basepoint. Hurewicz classifies maps from $S^d$ to the target by degree vectors because $d\ge2$. Thus integral unimodular basis changes come from homotopy equivalences, and identity blocks may be removed by Smith reduction.

## 2. Two paths through the cube

Choose $n=\lceil\log_2(M+1)\rceil$. For the moment use symbols indexed by $(s,q)$ where $s$ has $n$ bits numbered from zero at the low end and $q$ is one more bit. Define a partial successor $F$ as follows.

* If $q=0$, select position $j=0$.
* If $q=1$, find the lowest one in $s$ and select the position immediately above it. If no such position exists, there is no successor.

When defined, $F$ flips both $s_j$ and $q$. The conditions selecting the position partition the domain into $n$ patterns and are independent of the bit being flipped in $s$.

Write $g_i=i\mathbin{\mathrm{xor}}\lfloor i/2\rfloor$, for $0\le i<2^n$. These strings are distinct because the operation is triangular with unit diagonal over $\mathbb F_2$. One path, in increasing order of $i$, is

$$
u_i=(g_i,i\bmod2).
$$

Indeed the transition from $g_i$ to $g_{i+1}$ flips the bit indexed by the number of trailing ones of $i$, as follows immediately by applying the defining xor to the two consecutive integers. For odd $i$ with $a$ trailing ones and $a<n$, the lowest one of $g_i$ is at $a-1$. At $i=2^n-1$ the Gray word has just its highest bit set and the path stops. The other path runs in decreasing order of $i$ through $v_i=(g_i,1-(i\bmod2))$. Reversing a step works because its selected position is independent of the bit flipped in $s$ and the reversed path uses precisely the same $q$ for this step. It stops at $v_0$.

Use a doubling relation $e_w-2e_{F(w)}$ at every nonterminal word $w$ except $u_M$. Set both terminal symbols to zero except when one is $u_M$. Give $u_M$ no relation of its own. Finally set $e_{u_0}=0$ as an additional relation. Eliminating along the paths kills the whole reverse path and any suffix past $u_M$, leaving

$$
2^M e_{u_M}=0.
$$

All eliminations use unit pivots. There are as many columns as generators. It remains to realize the doubling relations with only $O(n)$ vertices.

## 3. A constant number of stages

Extend $(s,q)$ by two branch bits, one scratch bit $z$ and eight phase bits. There are $k=n+12$ bits in total. The canonical words have branch $00$, $z=0$ and just phase bit zero set. A doubling source at a canonical word gets the two-flip column on its branch bits. Its four terms have signs $+,-,-,+$ on branches $00,10,01,11$. The terminal and extra zero relations use unit columns. Excluding one prescribed word from a pattern costs at most $n+1$ patterns, by splitting at the first differing bit. Only the one pattern containing $u_M$ has to be split. Thus these columns use $O(n)$ patterns.

All noncanonical strings get one unit column or one single-flip identification each. We describe them by a program. A unit column stops the program with value zero, and a single flip identifies the current and next generators. At the entry phase with only phase bit zero set, stop on branch $11$ or on branch $00$ with $z=1$. On either $10$ or $01$, advance to the following seven assignment stages in order.

1. Set $z$ to the selected $s_j$, or to zero if no position is selected.
2. Set the selected $s_j$ to $1-z$, doing nothing if no position is selected.
3. Set $z$ to $q$.
4. Set $q$ to $1-z$.
5. Clear the first branch bit.
6. Clear the second branch bit.
7. Clear $z$, then return to the entry phase.

At a single active phase, flip the assignment target if incorrect. When correct or idle, turn on the next phase bit in cyclic order. With two consecutive phase bits set, turn off the earlier one in cyclic order. Every other phase pattern gets a unit column. All tests use a constant number of patterns except for the first two assignments. These use $O(n)$ patterns each by the selection rule, splitting on the selected bit and $z$. In stage 2 the selected position stays the same after the flip, so a second data flip cannot occur. Invalid phases cost at most $2^8$ patterns.

Consequently every noncanonical word reaches a unit or a canonical word in finite time, even starting midway through a stage. Both $10$ and $01$ copies of a doubling source reach the canonical successor, while $11$ is zero. Eliminate all noncanonical generators by unit pivots in order of increasing distance to termination. The surviving two-flip columns become exactly the doubling relations in Section 2. This proves the claimed homotopy type. The graph has $3k$ original vertices and one additional vertex per pattern, hence $O(n)$ in total. The patterns and their adjacency lists can be written directly from $M$ without traversing the paths.

## 4. Sharp growth and a toric consequence

For any simplicial complex on $m$ vertices, the order of the torsion subgroup in each homological degree is at most $m^{2^m/2}$ for $m\ge2$. Indeed it is the torsion order of the cokernel of the incoming boundary. This is the product of the nonzero Smith entries, which divides every nonzero minor of full rank. Apply Hadamard's inequality to at most $2^m$ columns of norm at most $\sqrt m$. This proves the matching logarithmic vertex lower bound. In particular the largest order of one torsion element for flag complexes on at most $m$ vertices is $2^{2^{\Theta(m)}}$.

Let $T(r)$ be the maximum order of a torsion element in the reduced integral homology of a squarefree divisor complex of a homogeneous toric ring of codimension at most $r$. Then

$$
\boxed{T(r)=2^{2^{\Theta(2^r)}}.}
$$

For the upper bound use the parity argument of [Polynomial space in a single toric Betti number](ToricSyzygies.md), Section 1. The complex is homotopy equivalent to a nerve on at most $2^r$ vertices, apart from trivial fibers. For the lower bound use the complement graph of the flag example, whose independence complex is the example itself. Section 2 of that paper realizes the Alexander dual of its suspension as the nerve of a toric fiber in codimension $\lceil\log_2 m\rceil+5$. Integral combinatorial Alexander duality and universal coefficients preserve the cyclic torsion in a shifted degree. Taking $M=2^n-1$ with $n$ a sufficiently small constant times $2^r$, rounded down, gives $m\le2^{r-5}$ and the required lower bound.
