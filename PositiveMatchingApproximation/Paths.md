# Hamilton paths and cycles with nearly equal positive arc weights

A path or cycle monomial is the product of the variables of its directed arcs. Paths count in traversal order and cycles count once modulo rotation. We consider their positive weighted sums. All bounds concern nonnegative addition–multiplication circuits with arbitrary nonnegative constants. Put $0<h\le1$.

## Dense orientations and the sharp path length

**Theorem 1.** Let $G_N$ be any sequence of regular tournaments on odd $N$ tending to infinity. For either its Hamilton path or Hamilton cycle polynomial, a circuit giving factor $K\ge1$ on all inputs in $\{e^{-h},1,e^h\}^{E(G_N)}$ satisfies, for absolute constants $c,C>0$,
$$
\log K\ge cNh^2\quad\text{or}\quad\log(s+1)\ge cNh-C\log(N+1).
$$
The result holds more generally for nearly $aN$-regular oriented graphs for fixed $a>3/8$, with constants allowed to depend on $a$. Here both indegrees and outdegrees are $aN+o(N)$ uniformly. One may keep an arbitrary $e^{-O(N)}$ fraction of the paths or cycles, with the constants then depending also on the loss rate.

**Proof.** The counting theorem of [Ferber, Krivelevich and Sudakov](https://arxiv.org/abs/1212.4667) supplies at least $(aN/e)^N e^{-o(N)}$ Hamilton cycles. Regular tournaments have $a=1/2$. Cutting a cycle produces paths, and each resulting path determines its closing arc. In particular the same lower bound holds for paths. Split each vertex into outgoing and incoming points. Arc sets become matchings, missing zero or two points. Distinct paths have distinct arc sets, and likewise for cycles. Thus the largest normalized coefficient after the indicated restriction is at most $e^{O(N)}N^{-N}$. Apply the [counting criterion](Dense.md) and [partition principle](Principle.md). $\square$

In particular the cyclic tournament of order $2d+1$ has an immediate path of length $2d$ by following successive residues. This is the sharp length in [Brukhman's theorem](https://arxiv.org/abs/2612.09406). Yet even approximating the sum of weights of all these paths within a factor of two needs $\exp(\Omega(N))$ gates for every fixed $h>0$, however small. This proof uses the abundance of paths and does not zero out any arc.

For an independent elementary illustration on a different transitive host, split $N=gd$ vertices into $g\ge3$ equal cyclic layers and include every arc to the next layer. A tour chooses bijections between successive layers whose composite on the first layer is a single cycle. There are exactly $(d!)^{g-1}(d-1)!$ such choices, since the last bijection is determined after the first $g-1$ and the composite have been chosen. At fixed $g$ this count is $N^N e^{-O_g(N)}$. The same bounds hold here at Hamilton length. The argument does not extend this assertion to paths of length $2d$ in this layered host.

## Sparse orientations with prescribed minimum girth

**Theorem 2.** For each fixed $g\ge3$ there are strongly connected oriented graphs on $N=gn$ vertices for every sufficiently large $n$, with indegree and outdegree exactly three and directed girth at least $g$, on which the same size–accuracy alternative holds for both Hamilton paths and cycles. There are only $3N$ variables. The graphs can be chosen independently of $h$ and $K$.

**Proof.** Use the simple cubic bipartite graph from [the degree threshold proof](Cubic.md) on $n+n$ vertices. Denote its number of perfect matchings by $p$. In each transition between successive cyclic layers put a relabeled copy of this bipartite graph, with the left side in the departing layer. No reverse pair can occur. Every directed cycle has length divisible by $g$.

There are $p^g$ tuples of perfect matchings. Choose a uniform permutation of the destination labels of the final bipartite graph only. For any fixed tuple of abstract matchings the composite bijection on the first layer becomes uniform. The probability of a single cycle is $(n-1)!/n!=1/n$. Averaging fixes labels giving at least $p^g/n$ directed Hamilton cycles. In particular the resulting graph is strongly connected. No independence of success events among tuples is needed.

On splitting each vertex into outgoing and incoming points, the incidence graph is the disjoint union of the $g$ cubic bipartite graphs. Let $\alpha,\rho,\lambda$ be their uniform partition parameters from the degree threshold proof. Fix any partition into parts of size at most $(\alpha/g)2N$. It restricts on the first transition to parts of size at most $2\alpha n$. Among all tuples a fraction at most $e^{-\lambda n}$ have fewer than $\rho n$ crossings on this transition. Thus at most a fraction $ne^{-\lambda n}$ of the Hamilton cycles have fewer than $\rho n$ crossings overall.

For paths one must also count those without a closing arc. Exactly one transition has a missing row and column. Indeed the start layer follows the end layer, since the path makes $gn-1$ steps. All other transitions use perfect matchings. The exceptional transition has a matching missing just the outgoing end and incoming start.

For a direct bound, let $a=\log(3/e)$ and retain the constants from the cubic proof. On each transition the number of choices of a matching with fewer than $\rho n$ crossings and prescribed unmatched points is at most $e^{an/2}$. The proof is identical to the cycle-space count there. Once the unmatched points and crossing edges are fixed, differences of completions are even subgraphs. There are at most $N^2$ choices of the ordered endpoints for the whole path. Hence at most $N^2e^{aN/2}$ paths have fewer than $\rho n$ crossings overall. There are at least $p^g/n\ge e^{aN}/n$ paths by cutting Hamilton cycles. The ratio is exponentially small. Both kinds of arc sets therefore satisfy the partition principle with fixed positive constants, completing the proof. $\square$

## Many lengths at once

There is a constant $\xi_g>0$ such that the **same sparse hosts** satisfy the tradeoff for every path length from $N-1-\lfloor\xi_g N\rfloor$ through $N-1$. Constants may depend on $g$ but are uniform over these lengths.

Here are the details of the small-defect extension used in this assertion. In the principle, $b=o(N)$ was only needed to make the first term of (3) small compared with $\delta N$. The same proof works for $b\le c_0N$ with sufficiently small $c_0>0$ depending only on the partition parameters, for example $c_0=\varepsilon\delta/20$ in the notation there, with the log-distortion constant reduced accordingly.

Write the new length as $N-1-j$. From each Hamilton cycle cut a fixed opening and retain the prefix of that length. Each prefix has at most $3^{j+1}$ possible completions back to a directed tour, by the outdegree bound. Thus there are at least $e^{aN}/(n3^{j+1})$ distinct paths. Their matchings miss $2(j+1)$ points. For any prescribed set of missing points, the previous even-subgraph count applies to every transition, since its proof used only that all compared matchings have the same unmatched set. Hence the fraction with fewer than $\rho n$ crossings is at most
$$
n3^{j+1}\binom{2N}{2j+2}e^{-aN/2}.
$$
For $0\le j\le\xi_g N$ this is at most $e^{-aN/4}$ for all large $N$ if $\xi_g$ is small enough, by $\binom{m}{k}\le(em/k)^k$. Use partition parameters $\alpha/g,\rho/g,a/4$ and then decrease $\xi_g$ further so $2(j+1)\le c_0N$. This proves the length assertion without changing the chosen graph.

## Consequence for uniform approximation

For each fixed $K>1$, the [sampling upper bound](Dense.md) and these lower bounds give logarithmic size $\Theta(Nh)$ on the whole box $[e^{-h},e^h]^{E}$ for $h\ge A_K/\sqrt N$ through one, with dependence on the fixed family parameters implicit. The lower bound only needs three values per arc. The upper bound uses a nonuniform sum of path or cycle monomials. The cubic construction is existential. No assertion about circuits with cancellation follows.
