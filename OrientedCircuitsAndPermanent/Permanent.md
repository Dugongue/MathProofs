# Permanent under simultaneous even permutations

**Theorem.** For all sufficiently large $n$, simultaneous $A_n$ symmetry on the two indices forces an expression orbit of size $2^{\Omega(n)}$ for permanent over every field of characteristic different from two. This holds already on zero-one matrices, with unrestricted operations as in the [model](README.md).

We adapt the forward graph of [Dawar and Wilsenach, Symmetric Arithmetic Circuits, §§7.2–7.3](https://theoryofcomputing.org/articles/v021a014/v021a014.pdf). An undirected adjacency matrix squares the matching count, potentially losing the difference modulo an odd prime. We choose a second, directed incidence relation with a fixed power-of-two matching count and prove indistinguishability for both relations together.

## Base

For every large $m$ take three independent uniform perfect matchings on $m+m$ vertices. Parallel edges count as separate ports. For some fixed $\delta>0$ there is a choice such that deleting any $\le\delta m$ vertices leaves a component larger than $m$. Otherwise a union of surviving components has size between $m/2$ and $m$ by accumulating small components or choosing a single one. For its left and right sets of sizes $a,b$, each matching maps the left set to a set differing from the right set in at most $\delta m$ points since discrepancies use deleted vertices. Thus $|a-b|\le\delta m$. The probability of any such failure is bounded by
$$
\sum_{a,b}\binom ma\binom mb
 \left(\frac{\sum_{j\le\delta m}\binom mj}{\binom ma}\right)^3,
$$
with the stated size constraints. This tends to zero by Stirling and continuity of binary entropy $H$ since at $\delta=0$ the exponential rate $H(b/m)-2H(a/m)+3H(\delta)$ is uniformly negative for $a/m=b/m\in[1/4,1/2]$.

Keep the original giant component. It inherits the deletion property and the three matchings. Let $v$ be its order, $E$ its edges, $F$ one matching. Orient the cycles of the other two matchings cyclically, including two-edge cycles.

## Two directed matrices

For twist bits $z_u$ use four inner vertices at each base vertex $u$, indexed by triples $s$ on incident edges with XOR $z_u$. Opposite these are one balance vertex per $u$ and two vertices $e_0,e_1$ per edge. Each side has size $4v$.

* Forward arcs go from each triple to its own balance vertex and to $e_{s_e}$ for each incident edge.
* Reverse arcs go from each balance vertex to all its triples. From $e_i$ they go to triples with $s_e=i$ at both ends for $e\in F$, and only at the head otherwise.

Compare zero twist with one flipped vertex. The adjacency permanent is the product of the two matching counts since every arc crosses sides.

In reverse, each vertex gets two cycle bits from its incoming edge and one balance, so must get one matching bit. Assign the two bits of each matching edge to opposite endpoints in either order. At each vertex choose one of two triples for its matching bit. The two cycle-bit classes now have one and two available triples, respectively, and the balance gets the remainder. The count is $2^{v/2}4^v$ independently of the twist.

In forward matchings record how many bits of each edge go to each endpoint. These numbers sum to two per edge and three per vertex. For a nonuniform record some incidence is missing. Moving the single twist along a path to that vertex preserves the record counts by interchanging the edge bits and flipping their coordinates at both endpoints along the path. Now flipping just the missing coordinate there gives a bijection to zero twist for this record.

For the uniform record assign complementary bits to the ends of each edge. At $u$ let $d_u$ be the XOR of its requested bits and $z_u$. The local count is four for zero and two for one. Translate the requested bits to zero. In the even case the three weight-two triples can each serve their unique zero coordinate, with the all-zero triple replacing at most one of them. In the odd case the three weight-one triples must derange their one positions. The balance takes the unused triple. The vector $d$ ranges over all vectors of XOR $|E|+\sum z_u$ modulo two, each $2^{|E|-v+1}$ times since endpoint flips span the even subspace by connectivity. Subtracting the two parity sums gives absolute forward difference $2^{|E|-v+1}(4-2)^v$. Multiplying by the reverse count gives
$$
 |\operatorname{per} X-\operatorname{per} Y|=2^{4v+1}
$$
over the integers. For dimension $n$ take $m=\lfloor n/16\rfloor$ and pad with isolated loop vertices.

## Local bijections

Use the ordinary bijective pebble game on directed graphs. After a pair is lifted, Duplicator offers a bijection extending the remaining pairs before Spoiler selects a point. She must preserve equality and directed incidences on pebbled points. Take $k=\lfloor\delta m/2\rfloor$. Delete the base vertex of every pebbled triple or balance and both endpoints of every pebbled edge bit. Ignore padding. Maintain edge flips whose incident XOR equals the twist difference except at one defect in the surviving giant. They translate all pebbled triples and edge bits, fixing balances and padding. Initially zero flips suffice.

Lifting enlarges the giant by uniqueness. For each possible next fiber separately (four triples, a balance singleton, an edge pair or padding), consider the giant after that fiber's deletion. It lies in the current giant. Move the defect into it along a path in the current giant by toggling path edges. This preserves all previously pebbled data. Use these hypothetical flips on that fiber only to define its bijection, translating triples by all incident flips. The defect avoids the selected fiber's base vertices. Taking the union gives one bijection before the choice. Retain the assignment for the chosen fiber. All pebbled incidences in both directions agree because the bit tests use the same flips and the underlying endpoints and directions are fixed. This proves the invariant for arbitrarily many rounds.

## Transfer to expressions

Let $s=\lfloor k/2\rfloor$. If every orbit were smaller than $\binom ns$, the [preliminary test](Groups.md) would give each expression $e$ a support $U_e$ of size below $s$ whose even pointwise stabilizer fixes it. The bisection index exceeds this threshold for small $\delta$. Use natural index supports at leaves and empty support at the output.

For any winning partial correspondence on $U_e$ and any even extension $\sigma$, the value of $e$ on $X$ equals that of $\sigma e$ on $Y$. Induct on height, the leaf case following from partial isomorphism. At a parent partition the children for each label into orbits under the even pointwise stabilizer of $U_e$. Multiplicities are constant. For a representative $f$ enumerate injections of $U_f\setminus U_e$ into the complement of $U_e$. Each extends to an even permutation fixing $U_e$ and determines a translated child, with equal fiber sizes by transitivity. The corresponding enumeration on the other side uses extensions of the parent correspondence and covers the translated orbit with the same fiber sizes.

Pair these ordered injections by successive game bijections, retaining the parent pebbles. This is a bijection of tuple sets because each prefix has a bijection of available next points. At most $2s$ pebbles are needed. For a source extension $\tau$ and target extension $\rho$, the paired child is $\rho f$ opposite $\tau f$. Pull the winning position back on the source by $\tau$ equivalently by relabeling the input, or apply induction to $\tau f$ with support $\tau U_f$ and extension $\rho\tau^{-1}$. Here the induction assertion allows **any** support of the prescribed size at internal gates and the transported natural support at leaves. Extra pebbles may be forgotten. Thus the value multisets agree after canceling the common integer repetition counts. This cancellation takes place before any field operations. The root equality contradicts the permanent difference.

The twist here measures consistency of local bit choices. The permanent itself is invariant under every odd row permutation. The argument gives no characteristic-two separation and requires simultaneous symmetry on the two indices.
