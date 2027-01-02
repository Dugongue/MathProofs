# Intrinsic recovery of every linear triple list

Let $V=k^m$ over a field $k$. Let $P$ consist of all coordinate axes in projective space and one point on each edge of a linear triple system. Each edge point has exactly the three indicated nonzero coordinates, with arbitrary weights. Linearity means that no two edges share a pair. Write

$$
W(P)=\operatorname{span}\{v\otimes v:[v]\in P\},
\qquad
C(P)=\{[v]:v\otimes v\in W(P)\}.
$$

The square span is unchanged on replacing $P$ by its completion $C(P)$.

**Theorem.** Every projective linear equivalence $C(P)\to C(P')$ carries $P$ bijectively onto $P'$. Conversely every projective linear equivalence of the lists identifies their completions. The result holds in every characteristic, without a degree bound or any restriction on the number, sizes or intersections of Steiner subsystems.

The theorem recovers the list as a whole. For instance in a system with a single triple, one can exchange its point and an axis on its support. The proof associates a matching of coordinates to each equivalence even when the axes move.

## 1. Two proper subsystems leave two points

By [the completion lemma](Graphs.md#1-the-completed-set), a completed point has a Steiner subsystem as support, and there is at most one point per support. In fact off-diagonal pair products must vanish on missing pairs and be proportional to the three prescribed nonzero products on each triple. Thus the support contains the unique third vertex for every pair in it, and each such pair has a fixed ratio of coordinates. Intersections of Steiner subsystems are again subsystems when nonempty.

Let $S$ be a Steiner subsystem of size $r>3$. **Two proper subsystems of $S$ leave at least two vertices of $S$ uncovered**, allowing empty subsystems. Indeed a nonempty proper subsystem $U$ has size at most $(r-1)/2$. Complete a fixed outside vertex against all vertices of $U$ to obtain $|U|$ distinct further vertices outside $U$. Hence covering all but at most one point with two proper subsystems requires disjoint sets of size $(r-1)/2$ each. Fix a vertex in the first and complete it against the second. Each third vertex lies outside both sets, by closure of each under pair completion. This gives $(r-1)/2>1$ distinct vertices in the one remaining place, a contradiction.

## 2. A filtration of the dual space

For a covector $f$ define

$$
F_P(f)=(f\otimes\mathrm{id})W(P)
      =\operatorname{span}\{v:[v]\in P,\ f(v)\ne0\}.
$$

Let $d_i$ be the number of edges through vertex $i$. For the coordinate covector $e_i^*$ one has $\dim F_P(e_i^*)=1+d_i$. After discarding coordinate $i$, the edge vectors through $i$ have disjoint two-element supports.

For any nonzero $f$, put $I=\operatorname{supp}(f)$. For every $i\in I$,

$$
\dim F_P(f)\ \ge\ 1+d_i.
$$

Indeed the space contains all axes in $I$. Among the edges through $i$, at most $|I|-1$ meet $I$ again. Every remaining edge contributes a vector with nonzero evaluation and the projections of these vectors outside $I$ have disjoint two-element supports. This proves the bound.

We need two consequences of equality at $i$.

* Each $j\in I$ other than $i$ lies on a distinct edge through $i$ with third vertex outside $I$. Otherwise fewer than $|I|-1$ edges through $i$ meet $I$ again and the bound is strict.
* For every $j\in I$ other than $i$, **no edge through $j$ meets $I$ only at $j$**. Indeed the projection of $F_P(f)$ outside $I$ is spanned by the disjoint pairs from the remaining edges through $i$. An edge through $j$ meeting $I$ only there would have nonzero evaluation and give a vector supported on a pair outside $I$. Such a vector in this projected span must occupy one of the spanning pairs exactly. The two distinct edges would share that pair.

In particular, for each integer $t\ge0$ we have the intrinsic identity

$$
\operatorname{span}\{ f\colon \dim F_P(f)\le t+1\}
   =\operatorname{span}\{e_i^*:d_i\le t\}.
$$

## 3. Matching coordinates

Let $A$ represent a projective linear equivalence of completions and let $B=A^{-1}$. Use unprimed coordinates for the source and primed ones for the target. Transport of the square span gives

$$
F_{P'}(f')=A F_P(f'A).
$$

Thus if $A_{ji}\ne0$, applying the bound to the pulled-back coordinate $(e'_j)^*A$ gives $d_i\le d'_j$. If also $B_{ij}\ne0$, the inverse bound yields equality. In particular such a pair gives equality in the bound of §2 at $i$ for the pulled-back coordinate.

In fact the pairs with $A_{ji}B_{ij}\ne0$ form a perfect matching. For fixed $j$ at least one exists by $(AB)_{jj}=1$. Put $f=(e'_j)^*A$ and $I=\operatorname{supp}(f)$. Suppose two such indices $i,h$ exist. By equality at $i$, there is an edge $i,h,b$ with $b$ outside $I$. The coordinate $b$ vanishes throughout $F_P(f)$, since it occurs in none of the disjoint pairs spanning the projection outside $I$ by linearity at $i$. Yet $Be'_j$ belongs to $F_P(f)$ by transport. Its support contains $i,h$, hence also $b$ by the completion lemma. This contradiction proves uniqueness for each $j$. Each $i$ occurs by $(BA)_{ii}=1$, proving the matching.

Relabel the target by this matching. We now have $d'_j=d_j$ and $A_{jj}\ne0$ for every $j$. For $S_i=\operatorname{supp}(Ae_i)$ the key inclusion for each source edge $\{i,a,b\}$ is

$$
S_i\ \subseteq\ S_a\cup S_b\cup\{i\}.
$$

Indeed a vertex $j\in S_i$ different from $i$ gives a row $f=(e'_j)^*A$ with both $i,j$ in its support and equality in the bound at $j$. The second equality consequence of §2 says that the edge through $i$ must also meet this row support at $a$ or $b$. This proves the inclusion for every ordering of an edge.

## 4. Recovery and graph isomorphism

Take an axis image of largest support $S_i$. If $|S_i|>3$, vertex $i$ is on a source edge. For example $i\in S_i$ by the matching, so its target degree is positive by closure of $S_i$, and degrees match. Choose such an edge $\{i,a,b\}$. The intersections of $S_i$ with $S_a$ and $S_b$ are proper by maximality and uniqueness of a completed point on its support, since the three axis images are distinct. By §3 they cover all but at most one vertex of $S_i$, contradicting §1. All axis images therefore have size at most three.

Now the image of the point of any edge $\{i,a,b\}$ has support $T$ contained in $S_i\cup S_a\cup S_b$, hence in $S_a\cup S_b\cup\{i\}$. If $|T|>3$, the intersections with $S_a$ and $S_b$ are proper and again contradict §1. Each image thus has support one or three and is the listed point on that support. Applying the same argument to the inverse proves equality of the lists. The converse follows by taking square spans.

**Corollary.** The comparison of quadratic completions for linear triple lists is GI-complete under polynomial-time many-one reductions in either field convention of [Graphs](Graphs.md). This includes arbitrary weights for fixed or unary-encoded primes, and diagonally normalizable weights for binary-encoded primes. In particular it covers all linear unit triples for binary-encoded primes.

For the upper bound use the original lists throughout [the four-point construction](Graphs.md#5-reducing-the-four-point-data-to-gi). The relations of each listed triple with its three axes span the dependency space because they eliminate all nonaxis points. Consequently a bijection preserving the four-point circuits with compatible scalars induces an invertible linear map, and the theorem proves that this comparison captures every projective equivalence of completions. In the normalized case the circuit coefficients can be chosen to be signs, so the graph needs only sign fibers even for large primes. The witness recovery in that construction applies unchanged. The [hardness family](Graphs.md#6-hardness-with-bijective-witnesses-even-for-tripartite-triples) already has linear triple supports and unit entries. Neither direction requires enumerating the completion.
