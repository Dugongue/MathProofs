# Transporting dense tables using a connected family of sparse relations

This chapter separates a general reduction, a constant-degree consequence of Luks's theorem and an extension relying on a more recent degree bound. The degree charged is the **largest individual degree**, even if the union of the relations is a complete graph. The dense tables can be arbitrary. All structures are finite and explicit, and all logarithms are binary.

## 1. A Cartesian power and a path

Let $R_1,\ldots,R_s$ be named undirected simple graphs on $V$ of maximum degree at most $d$ separately, with connected union. In addition let $A$ be any table of named colors on $V^k$ for fixed $k\ge2$. Any polynomial number of tables of arity at most $k$ can be incorporated in $A$ by reading the initial coordinates and using tuples of colors. The task is to compare two such structures and recover generators of their full automorphism groups.

**Reduction.** The problem reduces to ordinary graph isomorphism and automorphism on polynomially many vertices of maximum degree at most $\max(d+2,3)+4$. The polynomial depends on $k$. All valid isomorphisms can be recovered from a representative and generators on the encoded graph.

First put an auxiliary vertex at each element of $V^k$. Record its color from $A$ and, in addition, whether all its entries coincide. For each coordinate $j$ and relation $i$ put one undirected edge relation on this power, changing only coordinate $j$ along $R_i$. Each such relation has degree at most $d$.

Every comparison of this power has the form
$$
                    (v_1,\ldots,v_k)\mapsto
                    (f_1(v_1),\ldots,f_k(v_k)).
$$
Indeed if two tuples have the same $j$th entry, connectedness lets one pass from one to the other without ever changing that entry. The target path also avoids coordinate $j$. Hence the $j$th output depends only on the $j$th input. The inverse gives bijectivity, and the marked diagonal forces $f_1=\cdots=f_k$. The resulting single map preserves every $R_i$ as well as $A$. Conversely each comparison lifts uniquely.

Replace each power vertex by a path with one position per relation of the power, including the position number and the old color in its vertex colors. Place edges of each relation only between the corresponding positions on these paths. Cross-position edges recover the paths and the position numbers force a single bijection to act in every layer. This is the path construction in [Relations, Section 1](../GraphActionsBeyondPrimitivity/Relations.md). An empty list on a singleton is trivial. For ordinary uncolored input encode the colors by adding to each vertex three leaves and one pendant path of length at least two assigned by the color. Use the same consecutive codes on both sides. Precisely the old vertices have degree at least four. The pendant lengths thus recover the colors. Extra permutations of the leaves act trivially on the original vertices. All isomorphisms extend and restriction maps the computed generators onto a generating set on $V$.

If the union has $h$ components, prescribe the image of a selected root in each component, with distinct target components. Add one named path relation linking these roots in the chosen order and give them individual colors. The connected reduction now applies with $\max(2,d)$ in place of $d$. For fixed $h$ try all vertex image tuples and merge successful cosets. Two successful maps differ by a source automorphism, so one representative, the branch stabilizers and differences of representatives give precisely the full answer. For variable $h$ one may instead guess the root images with at most $|V|^h$ accepting words.

For constant $d$ this gives polynomial cost by [Luks](https://doi.org/10.1016/0022-0000%2882%2990009-5). If one uses the $d^{O(\log d)}N^{O(1)}$ degree theorem stated by Ye, Chu and Lin in *Graph Isomorphism at Bounded Maximum Degree is FPT*, Theorem 1, the same holds for $d\le2^{C\sqrt{\log(n+2)}}$ for fixed $C$, where $n=|V|$. Here and throughout the latter range relies on that external manuscript. We require only its result on ordinary graphs, with no assumption about transporting arbitrary strings under general groups. Degree bounds can be rounded down to effective integer thresholds. For instance one may use $2^{C\lfloor\sqrt{\lceil\log_2(n+2)\rceil}\rfloor}$ for integer $C$.

## 2. Computing closures from a bound on components

For a group $H$ given by generators let $U_d(H)$ be the union of the orbits on unordered pairs of distinct vertices which as graphs have maximum degree at most $d$. If $H\le G$, then $U_d(G)\subseteq U_d(H)$, since all pieces of any such orbit retain the degree bound. Let $h_d(G)$ count the components of $U_d(G)$, including isolated vertices. Each individual small orbit gives a separate named relation, ordered deterministically on the source.

**Closure theorem.** If $h_d(H)$ is bounded by a fixed constant, the group $H^{(k)}$ preserving every $H$-orbit on ordered $k$-tuples can be computed in polynomial time in the indicated degree ranges. Use the tuple orbit names as $A$ in Section 1. Every permutation preserving these names already fixes each unordered pair orbit setwise by looking at a padded pair and allowing reversal. Hence the extra sparse relations remove no desired permutation. The result depends only on the orbit partition.

Suppose now $G$ is the full group of a graph with arbitrary vertex and pair colors, so $G^{(k)}=G$. If $h_d(G)$ is bounded, the hypothesis of the closure theorem holds for **every** subgroup of $G$, even one with many vertex orbits. This yields the following results.

* In [Orbits, Theorem 3](Orbits.md), the two-sided path estimate holds already at $k=2$ for this domain. There is no restriction on alternating sections. Computing the closure of the join requires no extra guessed permutations. A verifier for arbitrary inputs can use the join itself whenever the component cutoff fails.
* If one has an integer $T$ with
$$
            r_{2+s}(G)\le T < r_{2+s}(G)+r_s(G)
$$
for fixed positive $s$, full recovery is unambiguous. Here $r_j$ is the number of orbits on ordered $j$-tuples. Guess a canonical table of $H\le G$, check $r_{2+s}(H)\le T$, compute its 2-closure and require $H=H^{(2)}$. The tuple inequality of [Orbits, Section 5](Orbits.md) implies $r_2(H)=r_2(G)$, since a positive difference would force a difference of at least $r_s(H)\ge r_s(G)$ in arity $2+s$. Hence $H=G$.
* For [Rank, Theorem 1](Rank.md), one can take $d=\lceil2/\alpha\rceil$ without the recent degree theorem. Indeed the within-orbit graphs used in Section 2 there are contained in $U_d(G)$, since transitivity on the orbit gives equal subdegrees in the reverse direction. Thus $h_d(G)\le r\lceil2/\alpha\rceil$. Also $r_2(G)\ge\alpha n$. Since $r_{2a}(G)\ge r_2(G)^a$ by projection on successive pairs, for fixed $a$ it suffices to have an excess strictly below $(\alpha n)^a$ in the single estimate of arity $2+2a$.

The extra estimate in the last two statements is a hypothesis. Neither the order of the group nor an estimate of the number of its tuple orbits is assumed computable in general. With the estimate on the base, unambiguous recovery also persists under arbitrary further relations of bounded arity on the linear-rank domain, by computing the subgroup inside the recovered group as in Rank, Section 5.

## 3. A canonical union for nilpotent actions

There is an advice-free case with no vertex orbit count bound. Suppose the full group $G$ is nilpotent, $U_d(G)$ has boundedly many components and its **total** maximum degree is at most $D$ in a polynomial range of Section 1. Here $d\le D$ and both thresholds are fixed rules depending only on $n$. Then full group recovery is unambiguous and comparison on two promised inputs is in promise UP intersect coUP.

Guess a canonical subgroup table $J\le G$. Require the same component and total degree conditions of $U_d(J)$, and compute the full automorphism group preserving the **single uncolored relation** $U_d(J)$ together with the input table by Section 1. Require containment in $J$. This group includes $N_G(J)$, since a normalizing permutation maps pair orbits to pair orbits preserving their degrees. In a finite nilpotent group a proper subgroup is properly contained in its normalizer, by taking the first term of the upper central series not contained in that subgroup. Thus $J=G$. Conversely the true group passes. Any isomorphism conjugates the full groups, so the recovered unions are transported by every comparison. Applying Section 1 to these unions computes the whole comparison coset or emptiness.

Here the edges are uncolored within the union exactly because normalizing a group can permute its orbits. The closure theorem, in contrast, requires preserving each orbit individually. Giving each small orbit its own name in the normalizer argument would not justify the required containment.
