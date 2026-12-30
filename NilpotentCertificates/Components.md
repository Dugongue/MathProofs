# Many orbits in a single color

The [local rank theorem](LocalRank.md) also gives a test with **no bound on the total number of orbits in a color**. The decomposition used here is computed from the proposed group. Its parts need not be invariant under the full automorphism group. The point is that one of the decompositions is invariant under a minimal extension if any exists.

Use the graph and color conventions of the local rank theorem. Let $H\le K=\operatorname{Aut}(X)$ be nilpotent. A vertex of each auxiliary graph below is an $H$-orbit $O$ on the original vertices. Use the same fixed colors in all of them. Every edge joins orbits of the same color. Put $m(O)=|O|$.

## A simple bound

**Theorem 1.** Fix $k,d$. Suppose the following two conditions hold.

1. Join two distinct same-color orbits if one size divides the other, counting equality. Every connected component has at most $k$ orbits.
2. For each **individual orbit** $O$, every normal elementary abelian subgroup of $H^O$ has dimension at most $d$ over its prime field.

One can decide $H=K$ from generators of $H$ in deterministic polynomial time under these bounds. The corresponding language of graphs with nilpotent full group satisfying the conditions belongs to UP.

For an abelian group the second test just bounds the number of generators of the regular group induced on each orbit. For a nonabelian group it only tests elementary abelian subgroups normal in the image on that orbit.

## Finer graphs

The following version can separate orbits even within a single divisibility component. Construct one graph for the nonabelian case below, and one graph per prime $q\le n$ for the affine case. In each graph include all vertices, even isolated ones.

* In the first graph join same-color orbits if the ratio of the larger size to the smaller is a power of two, including $1$.
* In the graph at $q$, try each orbit $O_0$ as a base. For other orbits of that color retain only those with ratio $m(O)/m(O_0)$ an integer prime to $q$. Join $O_0$ to a retained orbit $O$ if some subset of the retained orbits containing $O$ has ratios summing to $q^j-1$ with $j\ge1$ and $q^j\le n$.

For the second rule fix the required member and compute reachable sums of the other ratios up to $n$, processing each ratio by taking the union of old sums and their shifts. This gives a polynomial construction. No enumeration of subsets is required.

**Theorem 2.** The conclusions of Theorem 1 hold if the component bound holds separately in each of these graphs. They all have edges only between comparable sizes, so this implies Theorem 1 as a special case.

## Why a whole extension survives

Suppose $H<K$ and choose $M$ minimal strictly above $H$. Write $L=\operatorname{core}_M(H)$, $G=M/L$, $U=H/L$, and $Y=\Omega/L$ on the vertex set $\Omega$. The action on $G/U$ is primitive and faithful. Apply the [classification step of the local proof](LocalRank.md#3-separate-the-core-from-its-orbits), which uses no numerical bounds for the following dichotomy.

* Either $G=V\rtimes U$ for an elementary abelian group $V$ of characteristic $q$ prime to $|U|$,
* or $U$ is a Sylow 2-subgroup of $G$.

The first case includes $H$ normal in $M$, when $U=1$. We do not need to determine which of the two cases holds.

Fix one $M$-orbit $D$ of vertices. Since $L$ is normal, its orbits within $D$ have a common size $\ell$. The $H$-orbits in $D$ are the preimages of the $U$-orbits on $D/L$ and their sizes are multiplied by $\ell$. If $U$ is a 2-group all these sizes are $\ell$ times powers of two, so the first graph keeps them together.

In the affine case the $V$-orbits in $D/L$ are blocks permuted transitively by $U$, since $G=VU$ and $D/L$ is transitive under $G$. When these blocks are singletons, there is just one $U$-orbit. Otherwise let $B$ be one block, of size $q^j>1$. Its translation group is the induced elementary abelian group of $V$ there. The setwise stabilizer $U_B$ acts by affine maps since it normalizes the translations. Averaging a point over $U_B$ gives a fixed point $b$ because $q\nmid |U|$. Thus $U_b=U_B$ as $U$ permutes the blocks.

The orbit $Ub$ meets each block exactly once. Each other $U$-orbit maps equivariantly onto $Ub$ by sending each point to this distinguished point of its block. The fibre sizes are the ratios of the orbit sizes to $|Ub|$, are prime to $q$, and sum over the other orbits to $q^j-1$. The same ratios hold after lifting to vertices. All corresponding $H$-orbits in $D$ are therefore joined to the base orbit above $Ub$ in the graph at $q$. This is one common prime for **all** the $M$-orbits, and $q\le n$ since $q$ divides $|M|$.

In either case every $M$-orbit is contained in a component of the appropriate graph, identifying a component with the union of its vertex sets in $\Omega$. Therefore $M$ preserves each of those unions separately.

## The algorithm

Check the structural bounds on $H$, using [the rank test](Rank.md) separately on the transitive images. For every graph in the finer construction add its component unions as new colors. Each is a union of at most $k$ orbits. On such a union $C$ a normal elementary abelian subgroup of $H^C$ projects into a normal elementary abelian subgroup or the identity on each constituent orbit. The joint projection is injective. Its dimension is therefore at most $kd$.

Apply the local rank theorem with parameters $k,kd$ to **each** recoloring and require equality in every one. The recoloring preserves $H$ and only restricts the full group. It need not be invariant under $K$. When $K=H$ every comparison succeeds. If $H<K$, the preceding argument gives a recoloring whose full group still contains $M>H$, and the deterministic test detects this. Theorem 1 can also be implemented using the single coarser divisibility graph. The same canonical table as in the local proof gives the asserted UP language.

## Example with unbounded global rank

For an uncolored example take disjoint connected components, one for each of arbitrarily many distinct odd primes $p$. In the component at $p$, start with the Cayley digraph of the cyclic group of order $2p$ using just the step $+1$. Replace each arc by a path with two internal vertices in ordered roles, retaining the original vertices as a third role. Attach to each of the three roles three private paths of lengths $1,2,3+j$, using $j=1,2,3$ for the three roles. Old vertices of the subdivided cycle are recovered by degree, the lengths recover the roles, and the directed cycle is then recovered. Thus each component has precisely its rotation group, with a unique extension on the paths. The components have different orders, so the full group is their direct product.

Every vertex orbit at $p$ has size $2p$, including each orbit of vertices at a fixed path position. The number of orbits at each prime is the same constant. Sizes at different primes are incomparable, and every induced orbit group is cyclic. Theorem 1 applies with $d=1$. The total number of orbits and the rank of the normal elementary abelian 2-subgroup both grow without bound. Ordinary color refinement is not needed in this example.
