# Unambiguous graph isomorphism from local permutation actions

This informal proof gives a sufficient condition for graph isomorphism in UP. The main step is a deterministic simultaneous transporter algorithm. A subgroup of source symmetries must cover enough of one side of each table after identifying equal rows and columns. Different tables can use different sides. Neither a bound on the global subgroup index nor a bound on composition factors is required.

## A simultaneous transporter

Use left actions, so $ab$ applies $b$ first. Let $K$ be a permutation group given by generators. For each of polynomially many indices $t$ it acts on two finite sets $R_t,S_t$, possibly by different nonfaithful actions. Supply these actions on the generators. They can be represented by adjoining disjoint copies to the original points. We are given two arrays of labels $A_t,B_t$ on $R_t\times S_t$ and a subgroup $H\le K$ preserving all $A_t$. We want all $g\in K$ with

$$
 B_t(gr,gs)=A_t(r,s) \qquad (r\in R_t,\ s\in S_t,\ \text{all }t).
$$

All sets and arrays have polynomial explicit size. A fixed initial bijection to a different target can be absorbed into $B_t$ by pullback. It need not preserve any array.

Take $H\le L\le K$. For one source array $A$, partition the rows by equality as vectors and do the same for the columns. Denote the two twin partitions by $P,Q$. Write

$$
 D=\{g\in L:gP=P,\ gQ=Q\}.
$$

The blocks may permute. We have $H\le D$. Denote by $D^P,H^P$ the induced groups on row blocks and similarly for $Q$. Set

$$
 b(A,L,H)=[L:D]\min\{[D^P:H^P],[D^Q:H^Q]\}.
$$

Fix a polynomial cutoff $m$ in the input length. A table is available at $L$ if its parameter is at most $m$. An admissible order starts at $K$ and takes available tables one by one, replacing $L$ after each step by the subgroup of $L$ preserving the chosen source array.

**Transporter theorem.** If any admissible order exists, a deterministic polynomial-time algorithm returns the full transporter as empty or as one element times a subgroup given by generators. Existence of an admissible order is itself decidable in deterministic polynomial time.

**Proof.** We use the standard polynomial-time [permutation group algorithms of Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) for orbits, stabilizers, membership, order and generator reduction. For a supplied action we can impose a prescribed permutation on its whole domain. Fix the images in order, updating a representative and the pointwise stabilizer of points already treated by ordinary orbit and stabilizer steps. This computes both a lift when one exists and generators for the kernel.

Explore the orbit of $(P,Q)$ under $L$ up to $m+1$ distinct pairs, using generator moves. Overflow proves unavailability. Otherwise the orbit gives $[L:D]$ and the usual Schreier generators for $D$. The orders of its two induced groups and the corresponding images of $H$ give the remaining indices.

Suppose that the row side attains the minimum, transposing the array if needed. Put

$$
 C=\{g\in D:g^P\in H^P\},\qquad C_0=\ker(D\longrightarrow D^P).
$$

Then $[L:C]=b(A,L,H)$ and $C=C_0 H$. This equality follows by choosing in $H$ a permutation with the same row-block action. Membership in $C$ is efficient by testing preservation of the partitions and membership of the induced permutation in $H^P$. Thus we can enumerate the cosets $gC$ in $L$ by left generator moves. Equality of $gC$ and $g'C$ is tested by membership of $g^{-1}g'$ in $C$.

Suppose the preceding tables have left the nonempty transporter $\sigma L$. For each $gC$ pull back the current target by $\sigma g$, giving $B'(r,s)=B(\sigma gr,\sigma gs)$. It suffices to find $c_0\in C_0$ with

$$
 B'(c_0r,c_0s)=A(r,s).
$$

Indeed a further right factor in $H$ preserves $A$. Since $C_0$ preserves both partitions, $B'$ must have exactly the twin partitions $P,Q$. Reject this coset if it does not. Replace each array by its table on the blocks. The columns of each reduced table are pairwise different. As the row blocks are fixed individually, each source column now has at most one possible target column, found by exact vector equality. The resulting assignment must be a permutation of $Q$. Test whether it lifts to $C_0$ and, if so, take a lift $u$.

Let $N$ be the kernel of the $C_0$ action on $Q$. It fixes both partitions block by block, hence preserves $A$. The entire solution inside $\sigma gC$ is then

$$
 \sigma gu NH.
$$

Here $NH$ is a group since $N$ is normal in $D$. It is the same group for all successful cosets. If no coset succeeds, the transporter is empty. Otherwise choose one successful representative $a_1$ from among the $a_i=\sigma g_i u_i$. The new answer is

$$
 a_1\langle N,H, a_1^{-1}a_i\ (\text{all successful }i)\rangle .
$$

Every generator on the right preserves all source arrays processed so far, and the coset contains every successful set. This proves equality. Applying the same procedure with source equal to target always gives the next source subgroup.

For $H\le L'\le L$ one has $D'=L'\cap D$, hence $[L':D']\le[L:D]$ and both quotient indices can only decrease. Thus moving an available table to the front of a successful order preserves availability at the other steps. Greedily selecting any available table and updating the source subgroup detects success. This handles the order question independently of whether a target transporter is empty. All orbit and coset searches use polynomial cutoffs, and generators are reduced after each step.

## Certifying the whole source group

Let $X$ be a vertex-colored graph, possibly directed or edge-colored, with $G=\operatorname{Aut}(X)$. The following choices are fixed as part of a verifier. From $X$ and the canonical representation of a candidate $H\le G$, a deterministic polynomial procedure can return failure or an ambient permutation group $K$ with $G\le K$, together with polynomially many explicit source tables whose common stabilizer in $K$ is $G$. In the simplest choice take the direct product of symmetric groups on the vertex colors and use all ordered pairs of colors as separate adjacency tables. More refined choices follow below. Sound containment must hold for **every** candidate on which the procedure succeeds.

Call $X$ covered if the procedure succeeds on $H=G$ and there is an admissible order for this choice. This defines a property of the source alone. Use a fixed polynomial cutoff and fixed deterministic choices.

**Unambiguity theorem.** Each of the following is a total language in UP.

* The source $X$ is covered.
* The source $X$ is covered and $X\cong Y$.

There is no extra input containing generators, an automorphism order, a table order or an isomorphism. On arbitrary sources the second verifier still accepts only genuine isomorphisms.

**Proof.** Guess one canonical table of a permutation group on the ordered vertices. For each $i$, take the subgroup fixing all earlier vertices. In slot $(i,j)$ place the lexicographically least permutation of this subgroup taking $i$ to $j$, with one reserved symbol for an empty slot. These representatives generate the group by peeling off successive images. Conversely, from any generators this table can be reconstructed deterministically by point stabilizers and greedy orbit minimization in a permutation coset, as in [Arvind and Kurur, Graph Isomorphism is in SPP](https://eccc.weizmann.ac.il/report/2002/037/). Use fixed-length encodings and reject invalid patterns. Generate $H$ from the entries, test the entries on $X$, and recompute the table to require the exact encoding.

Run the procedure and source-only algorithm above. Require successful completion and equality of the returned group with $H$. Since $G\le K$ and the tables define $G$, success forces $H=G$. The true table passes exactly on covered inputs. This proves the first claim. For the second also guess an isomorphism $f$ from $X$ to $Y$ and require it to be the lexicographically least element of $fH$. Once the group table passes, this is the entire set of isomorphisms. The least element can again be verified by ordinary point stabilizers. This gives exactly one accepting witness in the stated language.

## Independent local indices

Suppose the vertices are covered by polynomially many individually $G$-invariant sets $U_i$, possibly overlapping. Suppose we have upper groups $E_i\ge G^{U_i}$ on these sets, where superscripts indicate restrictions. They may be produced from the candidate, provided that the upper bound is sound on every successful candidate. Write $H_i=H^{U_i}$. If at the true candidate

$$
 [E_i:H_i]\le p \qquad (\text{every }i)
$$

for a fixed polynomial $p$, the source is covered with cutoff $p^2$.

Indeed take disjoint copies of the $U_i$ and start with $K=\prod_i E_i$. Copy $H$ diagonally. For every pair of sets record equality of original vertices, vertex colors and adjacency labels in a rectangular table, including each set paired with itself. Preserving equality in both directions identifies the common stabilizer faithfully with $G$. In this representation the recovered group is compared to the diagonal copy of $H$.

For a table on $U_i\times U_j$, the subgroup of $L$ acting on each side through $H_i,H_j$ has index at most $p^2$ by the map on coset sets. It preserves both twin partitions because each local action individually comes from some element of $H$. Its induced row-block action lies in that of $H$. Hence it lies in $C$ for the row choice in the proof, and the asserted bound follows. There is no multiplication of the indices over all tables.

The same argument works for a fixed arity $d\ge2$. For a relation on $d$ named vertex sorts take a union of the first $d-1$ sorts as one piece and the last sort as another, requiring the bound on those two pieces. Use ordered $(d-1)$-tuples as rows, with the induced action, and the last coordinate as columns. The upper groups must preserve the named sorts. Every tuple row action factors through the first piece action, so its index also satisfies the bound. Add equality links on copies of individual vertices as before. For one relation on the whole vertex set one can first separate the sort patterns. This argument requires a joint projection on the first $d-1$ sorts.

## Upper groups from tuple colors

Here is a way to obtain upper groups with no generators supplied in the input. Fix an invariant piece $U$ and a polynomially computable coloring of $U^k$, constant on $G^U$-orbits, with $k$ fixed. Compute the $H^U$-orbits and check equality with the color classes. If they agree, the $k$-closure of $H^U$ is exactly the group preserving the coloring and therefore contains $G^U$. This implication only needs the candidate to be a subgroup of $G$. In particular a successful false candidate cannot discard a genuine automorphism.

Several closure algorithms can be used after testing their hypotheses on $H^U$.

* For $k=2$ and rank three use [Skresanov's algorithm](https://doi.org/10.1016/j.jalgebra.2023.04.034).
* For fixed $k\ge3$ and solvable groups use [On computing the closures of solvable permutation groups](https://arxiv.org/abs/2304.02817).
* For fixed $k\ge4$ and fixed $d\ge25$ use [Ponomarenko and Vasil'ev, Theorem 1.1](https://arxiv.org/abs/2612.38479) under the polynomially testable sufficient composition-factor condition preceding that theorem. The list allows prime cyclic, sporadic, exceptional Lie type, classical of natural dimension less than $d-2$, and alternating of degree less than $d$. This application depends on the stated preprint theorem. The verifier must check the sufficient condition before invoking the algorithm.

Different pieces may use different algorithms. On the entire graph $G$ is already $k$-closed for $k\ge2$, since its invariant relations of arity at most two define it and repeated coordinates encode lower arities. A projection to a piece need not be closed. The local index allowance deals with this difference.

For instance the total language of isomorphic pairs of simple graphs whose source is nonempty, noncomplete and has a rank-three automorphism group is in UP. Here require at least one edge and one nonedge on distinct vertices and color ordered pairs by diagonal, edge and nonedge. For rank three this is the orbit partition, and checking that a candidate has these orbits allows the rank-three closure theorem to recover the full group.

## Two examples of the local bound

Take $t$ differently colored sets of size $s$ with a perfect matching between successive sets, aligned under fixed identifications, and a special singleton adjacent to the same one vertex in every set. With no other edges the global group is diagonal $S_{s-1}$. Starting with $S_s$ on each set gives local index $s$, while the global index is $(s!)^t/(s-1)!$.

For an example combining closure and local assembly, let each of $t$ differently colored sets carry the graph on two-element subsets of an $s$-element set in which distinct vertices are adjacent when they meet. Take $s\ge5$ and join consecutive copies by the identity matching. Inside one set the maximum cliques are the stars. Indeed a pairwise intersecting family of pairs with no common point lies in a triangle, and each star has $s-1>3$ members. Stars and their intersections recover the $s$ original points and the action on pairs. Thus the group on each set is $S_s$ in its rank-three action, and the matchings force a diagonal copy globally. Using the local rank-three closure test gives $E_i=H_i$ at the true candidate. In contrast the whole group has at least $t^2$ orbits on ordered pairs, has $A_s$ as a composition factor and has index $(s!)^{t-1}$ in the product of the local groups. Neither a single rank-three test on the full domain, nor a fixed bound on alternating sections, nor enumeration by that global index gives this local bound. These examples separate the hypotheses of the methods. They make no claim of computational hardness.

This argument does not give an admissible order or suitable local upper groups for every graph. Unrestricted graph isomorphism in UP remains open here.
