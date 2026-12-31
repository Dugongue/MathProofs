# Canonizing overlapping windows and compressing order queries

A large symmetry group of the first window can make a gluing problem as hard as arbitrary graph isomorphism even if **every later pointwise kernel is trivial**. We give an exact example and a positive replacement. For canonization one may pay for the largest restriction index at a single step, even when the product of those indices is exponential. A separate query bound recovers several exact groups and transporters at once from a single aggregate defect.

All structures are finite and explicitly encoded. A canonizer returns an isomorphic labeled copy identical on isomorphic inputs. A labeling realizing it need not be unique. We use $\mathsf{FUP}$ for a total function with exactly one accepting path and polynomial time on all paths. On a promise we require the guarantee on that domain. Every unambiguous subroutine below is run to acceptance or immediate branch rejection. This preserves uniqueness through deterministic adaptive computations, including minimization over an explicitly enumerated polynomial list. Guessing an index attaining a minimum would not suffice.

## 1. Why small pointwise kernels alone do not suffice

Given any simple graph $G$ without isolated vertices, make three distinguished vertex colors for its vertices, its edges and its incidences $(v,e)$ with $v\in e$. Join each incidence to just its vertex and its edge. Cover the graph by the two ordered windows

$$
W_1=V(G)\cup\{\text{incidences}\},\qquad
W_2=E(G)\cup\{\text{incidences}\}.
$$

Both induced graphs are disjoint unions of stars, and every edge is covered. Arbitrarily colored star forests have polynomial-time canonical forms by sorting leaf colors with their edge colors, then the resulting star records with their center colors. For an isolated edge use the lesser of the two orientations and record isolated vertices separately. The cover is determined by the colors. Fixing the overlap pointwise leaves trivial kernels **on both sides**, since each center has a nonempty private leaf set. The window action is trivial.

Yet the colored union recovers $G$ by reading the two ends of each edge, and every graph isomorphism extends uniquely. A canonical form of the union gives a canonical form of $G$ by ordering the old vertices as they occur in that form. Isolates can be removed first and restored in canonical order. Thus a general polynomial-time or unambiguous polynomial-time canonizer under just these gluing conditions would already canonize arbitrary graphs in the corresponding model.

## 2. A canonization theorem using restriction indices

Let a graph carry a cover of its vertices by distinct windows $W_1,\ldots,W_m$. For now assume their order is part of the structure. Retain all original colors and give each vertex its set of window indices as an additional color. Put $U_i=\bigcup_{j\le i}W_j$, $U_0=\varnothing$ and $B_i=U_{i-1}\cap W_i$.

The prefix structure on $U_i$ contains the full colors and a separate relation for the induced graph of each of the first $i$ windows. It need not record all edges induced on $U_i$. Let $H_i$ be its automorphism group, $H_0=1$, and $L_i$ the colored local automorphism group on $W_i$. Define

$$
P_i=H_{i-1}|_{B_i},\qquad Q_i=L_i|_{B_i},\qquad
z_i=[P_i:P_i\cap Q_i].
$$

The restrictions exist because of the index colors. Write $E_*$ for the set of edges contained in no window, with edge colors if present, and $w=|\operatorname{Orb}_{H_m}(E_*)|$. All permutation groups are represented by generators. We use the polynomial-time group operations and orbit-stabilizer constructions in [Graphs, Section 5](../GraphAndTensorIsomorphismRecovery/Graphs.md), based on [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0).

**Theorem 1.** Suppose the local graphs can be canonized under arbitrary additional vertex colors. The ordered structure admits canonization with overhead and number of local calls polynomial in the input length, $w$ and $\max_i z_i$. This includes recovery of the entire automorphism group and a labeling realizing the form. In particular polynomial parameter bounds yield deterministic polynomial-time canonization with deterministic primitives, and $\mathsf{FUP}$ canonization with $\mathsf{FUP}$ primitives.

**Proof.** Local canonization also supplies the local groups and maps to canonical copies. For prescribed point images individualize the corresponding points in both structures and compare canonical forms. Greedy completion gives one map, and the feasible images of each successive point under the stabilizer of its predecessors give transversals generating the group.

Suppose a canonical prefix copy is known, with a labeling $\alpha$ from $U_{i-1}$ onto it and generators for $H_{i-1}$. Every labeling realizing this same copy is $\alpha h$ for $h\in H_{i-1}$, composing right to left. The boundary point set in the canonical copy is intrinsic because the prefix includes even future index memberships. Possible assignments of its labels to $B_i$ are $\alpha|_{B_i}\,p$ for $p\in P_i$.

Consider the left action of $P_i$ on the cosets $pQ_i$ by multiplication. The orbit of $Q_i$ has size $z_i$. Equality of entries is a membership test in $Q_i$. Orbit traversal gives one representative $p$ per entry and generators of the stabilizer $P_i\cap Q_i$. In detail, record a transporter $t_v$ to each entry $v$ with identity at the start. For steps $s$ in the generators and their inverses, $t_{sv}^{-1}s t_v$ generate the stabilizer by telescoping along closed walks.

For each representative lift $p$ to some $h\in H_{i-1}$ by imposing the boundary point images. Label the prefix by $\alpha h$. In the local graph individualize the boundary points by the assigned prefix labels and distinguish all new points from those marked. Canonize the resulting colored window. Identify the marked points in that copy with their prefix labels and give the new points the next available labels in their order in the local copy. Record the expanded prefix with the temporary marks removed. This construction also gives a map to it.

Replacing $p$ by $p q$ with $q\in P_i\cap Q_i$ does not change the candidate copy. Indeed a lift of $q$ in $L_i$ carries the second marked window to the first with all temporary labels preserved. The prefix copy stays fixed. Thus the representatives give exactly the same set of candidates as all labelings realizing the previous canonical copy. That full set is invariant under isomorphism of ordered structures. Take the least candidate and any deterministically selected realizing map.

For the next group, lift intersection generators on both sides and add the independent pointwise boundary kernels. These generate $H_i$ since compatible pairs are precisely those agreeing on the boundary. Compress generators after each step. In particular

$$
|H_i|=|H_{i-1}|\frac{|(L_i)_{(B_i)}|}{z_i},
$$

where parentheses around $B_i$ in the subscript indicate pointwise stabilization. This completes the induction, starting with the empty copy.

Finally vary the uncovered edge relation through its $H_m$ orbit and take the least image under the final labeling. This considers all ways of realizing the same canonical prefix. The corresponding stabilizer and transporters follow from the same orbit procedure. Retain the window data for the ordered structure. Erasing them after reconstruction gives a labeled graph. The number of orbit entries processed is bounded by $\sum_i z_i+w$. All earlier choices of representatives or realizing maps give the same final canonical form. $\square$

The procedure discards earlier candidate copies as soon as their comparison is settled. In particular, repeating a pair of overlapping windows on disjoint sets can have $z_i=2$ at each second window and exponential total index. For example take first a pair of isolated vertices, then the pair together with a new point joined to just one of them. The boundary image drops from $S_2$ to the identity every time. Theorem 1 applies directly.


## 3. Unordered covers without an ordering oracle

Say the windows are assigned equivariantly, meaning that every isomorphism to another input carries the cover onto its cover. Let $I$ be the image of the graph automorphism group on the windows. Suppose the input procedure also produces a nonempty family of orderings

$$
\mathcal O=Q\omega
$$

given by one bijection $\omega:[m]\to\{\text{windows}\}$ and generators of a permutation group $Q$ on the windows. Require the **family**, not the selected representative, to be carried to the corresponding family by every graph isomorphism. Then $I\le Q$ because window orders have trivial point stabilizer under the action on bijections. An arbitrary initial ordering works for $Q=S_m$. An overgroup bound on a single input need not by itself supply such a family across different inputs.

Write $z_i(o)$ for the indices in order $o$. The residual edge orbit size $w$ is independent of order since the final group fixing every window is independent of order.

**Theorem 2.** Under the local assumptions of Theorem 1, an equivariant cover and ordering family suffice for canonization with overhead and number of calls polynomial in the input length and

$$
[Q:I],\qquad w,\qquad \min_{o\in\mathcal O}\max_i z_i(o).
$$

No generating set or membership test for $I$ is required. In particular it suffices that one admissible ordering be good, even if the given representative is bad. The theorem holds in both deterministic and unambiguous polynomial time for polynomial bounds and corresponding cover, family and local procedures.

**A coset traversal fact.** Given generators of $Q$ and an integer $b\ge1$, one can produce in time polynomial in the presentation length and $b$ a list of elements of $Q$ meeting every right coset of every subgroup $J\le Q$ of index at most $b$, simultaneously.

Indeed, take a generator list with inverse partners, treating even repeated permutations as distinct port labels. For any such $J$ form the undirected Schreier graph on $J\backslash Q$ with the step $Jg\mapsto Jgs$ for each label $s$. The label of the return edge is given by a fixed involution of the list, independently of the coset. This connected regular graph may have loops and parallel edges. By [Reingold, *Undirected Connectivity in Log-Space*, Theorem 5.4](https://omereingold.wordpress.com/wp-content/uploads/2014/10/sl.pdf), polynomial-length traversal sequences for precisely such consistent port labels are constructible in logarithmic space. Use the sequence for each possible size $1,\ldots,b$, starting afresh at the identity, and list the successive products of labels. These products can be formed without knowing any of the subgroups. The sequence for the actual index visits every coset. The trivial generated group needs only the identity.

**Proof of Theorem 2.** First take a known upper bound $b$ for $[Q:I]$. Apply the traversal fact and try the orders $q\omega$ from its list. Orders in the same $I$-orbit give isomorphic ordered covers, so all the cardinalities in Theorem 1 are equal on that orbit. All $I$-orbits are met. Cap each individual orbit search of Theorem 1 at $h$ distinct entries, discarding an order only when an orbit exceeds the cap. Start with $h=1$ and double until some order succeeds. Take the least graph output over all successes at that first successful cap.

Success of an order depends only on its indices and $w$, because the cap counts distinct entries rather than elapsed time. Thus the first successful cap and the set of outputs at that cap are invariant across isomorphic inputs. The cap is at most twice the maximum of $w$ and the minimum displayed in the theorem. Every output is an isomorphic graph and the number and cost of calls meet the bound.

Even the index bound need not be supplied. Double $b$ from one, using $h=b$ at the same time. Once any order succeeds, use that order to compute $[Q:I]$ up to the cap $b$ as follows. A proposed window permutation is testable for membership in $I$ by comparing the ordered source with its reordering. Match the corresponding local graphs with index colors aligned, then glue their transporters in source order. At a step, with prefix and local representatives $\sigma,\tau$, the condition on $B_i$ is

$$
(\tau|_{B_i})^{-1}(\sigma|_{B_i})p=q,\qquad p\in P_i,\ q\in Q_i.
$$

The same orbit of $Q_i$ under $P_i$ used above decides this condition and gives a lift. At the end match the uncovered edge sets using the residual orbit. These searches have the successful **source** sizes regardless of the proposed target order. Full details of the membership and lifting step are in [Graphs, Theorem E](../GraphAndTensorIsomorphismRecovery/Graphs.md).

Use these membership tests to enumerate $Ig$ by right multiplication until exhaustion or more than $b$ entries. If the index exceeds $b$, keep doubling. Otherwise the traversal was exhaustive. The first accepted value of $b$ is now exactly the first power of two bounding all three parameters, independently of how many orders were missed at earlier trials. Again take the least output over successes. If desired, recover $I$ by the Schreier generators, lift its generators and adjoin the kernel from Theorem 1. $\square$

**Defect criterion.** For any $A_i$ containing the restrictions of the true window-fixing kernel, put

$$
U(o)=|Q|\prod_i |(A_i)_{(B_i)}|.
$$

This bounds the true order by restricting the kernel to the successive unions. The kernel of each projection to the preceding union injects into the indicated pointwise stabilizer. If $A_i\ge L_i$ for all $i$, Theorem 1 gives the exact factorization

$$
\frac{U(o)}{|\operatorname{Aut}(G)|}
=[Q:I]\,w\prod_i z_i(o)
 \prod_i[(A_i)_{(B_i)}:(L_i)_{(B_i)}].
$$

In particular polynomial defect for **one** admissible ordering suffices for canonization under the local hypotheses, including when the search space of orders is factorial. For mere numerical bounds the $A_i$ need not contain all of $L_i$ and the quotient bound may be any certified upper value. Such estimates alone still give the query reductions below.


## 4. Query compression by defect and by distinct isomorphism types

We count **preliminary** oracle decisions, made after any unambiguous preprocessing and before guessing the final tables. These are distinct from a query allowed to depend on the guessed tables. Query bounds below are per input. Worst-case class notation takes the maximum over inputs of each length.

For each input graph $X$ let $a_X=|\operatorname{Aut}(X)|$. Assume an explicit rational $U_X\ge a_X$ of polynomial bit length, given or obtained by a uniform $\mathsf{FUP}$ procedure. Define

$$
t_X=\left\lfloor\log_2(U_X/a_X)\right\rfloor,\qquad
t_X(H)=\left\lfloor\log_2(U_X/|H|)\right\rfloor
\quad(H\le\operatorname{Aut}(X)).
$$

Represent $H$ by its canonical subgroup table. For each initial segment fixed pointwise, record the lexicographically first group element taking the next point to each possible image, with a blank for impossibility. Check every entry preserves the graph. Recompute the table of the generated group by successively imposing point images and check equality to the guessed table. The entries generate by successively undoing the point images. All checks are deterministic polynomial time, and fixed encodings leave one table per subgroup. Costs are computable by integer shifts and comparisons. Every proper subgroup has cost at least $t_X+1$ by Lagrange's theorem.

**Theorem 3.** Suppose $D_X\ge U_X/a_X$ is available, and put $T_X=\lfloor\log_2 D_X\rfloor$.

* The full table is recoverable unambiguously after at most $\lceil\log_2(T_X+1)\rceil$ preliminary queries.
* The least isomorphism $X\to Y$ or a failure symbol is recoverable after at most $\lceil\log_2(T_X+2)\rceil$ preliminary queries. Only the source estimate is needed. Without the requirement of a failure symbol, when $T_X=0$ this gives a UP test with no queries.
* For a nonempty list $X_1,\ldots,X_m$, let $c$ be its number of distinct isomorphism types. For each true type $A$ choose $i(A)$ minimizing $(U_{X_i},i)$ within that type. Put
  $$
  C_*=\sum_{A}(1+t_{X_{i(A)}}).
  $$
  One can recover the entire partition, **all** full tables and all pairwise least isomorphisms or failure symbols after at most $\lceil\log_2 B\rceil$ preliminary queries for any available polynomial integer upper bound $B\ge C_*$. For example take $B=\sum_i(1+T_{X_i})$, or $B=c_0(1+\max_i T_{X_i})$ given any $c_0\ge c$.

All preliminary questions are to one threshold language in NP. It has polynomially bounded scores with a unique best witness on positives. The bounds use no advice.

**Proof.** For the first statement ask if there exists a table of cost at most $j$. Binary search for the least successful threshold in $0,\ldots,T_X$ and then guess a table at that cost. Exactly one passes. For the second statement additionally require an actual isomorphism $g:X\to Y$ which is least in $gH$. The minimum can be tested by greedy point images. If a solution exists, the full group gives exactly one such $g$ and any proper subgroup costs more. Otherwise use a single failure candidate of cost $T_X+1$, also allowed as a fallback on positives.

For the list guess a partition, encoded in one prescribed order. For each block choose its representative by the same minimum rule on $(U_{X_i},i)$. Guess a table for a subgroup $H$ at that representative and a map to every other member, requiring each map to be a genuine isomorphism least in its right translate by $H$. Charge the block $1+t_{X_i}(H)$ and sum the charges. A valid partition refines the true one. For each true type the block containing its designated representative retains that representative, contributing at least the corresponding true charge. Each additional block costs at least one. Thus the unique minimum is $C_*$, with the true partition, full tables and normalized maps. Given it, conjugate groups to all members and minimize compositions of transporters in their full cosets. Binary search over $1,\ldots,B$ suffices.

For all three searches one may restrict the threshold predicate to certificates of allowed bounded cost, explicitly encoding the upper score range in unary. On any positive threshold the unique best certificate is retained. Subtracting cost from the range bound gives the usual unique-maximum convention. $\square$

### No prior defect bound

For a positive integer optimum $C$ (use $1+t_X$ for a single table), put $j=\lfloor\log_2 C\rfloor$ and $h=\lfloor\log_2(j+1)\rfloor$. The number of preliminary questions can be bounded by

$$
j+2h+1.
$$

First ask whether $j+1<2,4,8,\ldots$ until the first yes, costing $h+1$. Then binary search for $j+1$ in $[2^h,2^{h+1}-1]$ in $h$ steps, and for $C$ in $[2^j,2^{j+1}-1]$ in $j$ steps. All comparisons reduce to a cost threshold. Clip a threshold to a trivial polynomial upper bound on $C$ before writing it. For a list the singleton partition and trivial subgroups give such a bound. This gives leading coefficient one in the large-$C$ logarithm. For very small values one can instead first test $C=1$ then $C\le2$, using the same search on $C-2$ if necessary.

### Crossover with subgroup scores and a final query

The defect cost may be replaced on a fixed graph by $\lambda_n-\rho(H)$ from [Recovery, Theorem 1](../GraphAndTensorIsomorphismRecovery/Recovery.md). Here $\rho$ strictly increases under inclusion and $\lambda_n$ is the longest strict subgroup chain length in $S_n$, less than $3n/2$. Choose the smaller of the two **known ranges** for each graph in advance. In the partition proof use any fixed priority for representatives, since the priority minimum stays in its own refined block. This gives a list bound using $1+\min(T_X,\lambda_n)$ per input, or at most $c_0(1+\max_i\lambda_{n_i})$ without any supplied estimates. In particular a single arbitrary graph needs at most $\log_2 n+O(1)$ preliminary decisions even without a useful defect bound.

When one question may follow the guess, guess the certificate and ask if any valid certificate has smaller cost. Accept only on a negative answer. For the graph list, one can even use a single final **GI** query without the estimates. The entire task is in deterministic polynomial time with GI queries by individualization, so [Recovery, Theorem 3](../GraphAndTensorIsomorphismRecovery/Recovery.md) applies. These facts preclude interpreting the preliminary binary search counts as lower bounds in the unrestricted oracle model.

For a class of graphs a strict factor-two upper bound recovers the full table without queries and hence gives a UP isomorphism test. Both decisions follow on a disjoint-union closed class by [Graphs, Theorem C](../GraphAndTensorIsomorphismRecovery/Graphs.md). In particular this avoids assuming closure under complementation. For the unrestricted problem a uniform polynomial-time unambiguous bound within $2^{\operatorname{polylog}(n)}$ would already imply zero-query exact recovery by amplification. [Babai's quasipolynomial-time theorem](https://arxiv.org/abs/1512.03547) supplies a time bound for a different computation and does not imply such a polynomial-time estimator.


## 5. Structural closure with explicit hypotheses

The following rules produce actual labeled copies and can be used with Theorems 1 and 2. A decomposition must be assigned compatibly with isomorphisms **between inputs**. Invariance under the automorphisms of each input separately is weaker. We distinguish base algorithms from promises about abstract groups.

### Available labelings and bounded composition width

Suppose an equivariant auxiliary structure can be canonized with its labeling coset. After transporting to its canonical coordinates suppose its automorphism group is $L$, given by generators. The original input may now be encoded by a string of colors on tuples of bounded arity. If $L$ has bounded composition width, [Babai and Luks, Theorem 3.5](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf) gives canonical placement in polynomial time. Composition width bounds the permutation degrees needed by the nonabelian composition factors. The action on tuples is a quotient action, so the same bound applies. Include the singletons if a faithful action on positions is needed.

A polynomial-index subgroup $K\le L$ of bounded composition width also suffices when it is effectively selected on the **canonical** auxiliary copy. Enumerate cosets $K g$ by orbit search. For each, canonize the transported string after $g$ under $K$, then minimize. The set of candidates is unchanged on the $L$-orbit. For an affine action on $\mathbb F_p^a$ with a specified invariant direction subspace of codimension $s$, take the kernel on the cosets of the subspace. Its index is at most $p^{s(s+1)}\le(p^a)^{s+1}$. Thus bounded $s$ works when the kernel has bounded composition width and the action and choice of subspace are available as above. The codimension condition alone does not bound the kernel.

In particular an equivariantly constructed **connected graph of bounded degree on the same vertex set** suffices as the auxiliary structure, with no bound on the degree of the original graph. Canonize the auxiliary graph by the bounded-valence theorem of [Babai and Luks](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf). Individualizations give the maps and group. In canonical coordinates fix the first vertex at index at most $n$. Its stabilizer has bounded composition width. Indeed the successive kernels fixing the balls around the root pointwise act on the neighbor sets of the last fixed layer, and the next kernel is exactly the kernel of that product action. Each factor embeds in a product of symmetric groups of bounded degree. Connectivity exhausts the graph. This applies also if the auxiliary graph is obtained by symmetrizing an invariant connected relation of bounded in-degree and out-degree.

The fact that $\operatorname{Aut}(G)$ itself has bounded composition width does not give the required coset of maps to common coordinates. Even the trivial group qualifies on every rigid input. Likewise a general family of Hermitian matrices with small **common** eigenspaces need not have a simultaneous eigenspace decomposition. In fact this condition can be vacuous on instances encoding arbitrary graphs. Duplicate the vertex set into two colored layers, keep the graph only in the first layer and put a matching of corresponding vertices between the layers. The first-layer projection and the matching adjacency matrix both lie in the colored coherent algebra. They have no common nonzero eigenvector, since an eigenvector of the projection is supported on one layer and the matching exchanges the layers. Include these two matrices in a Hermitian generating family, possible by taking Hermitian real and imaginary parts of a basis of the adjoint-closed algebra. The encoding still recovers arbitrary GI. This does not concern a bound on the multiplicities of one specified Hermitian matrix with a genuine spectral decomposition.

### Perturbations and enriched tree decompositions

Assume a base class admits canonization with arbitrary extra vertex colors and admits membership testing in the same model. A uniformly enumerable, isomorphism-equivariant nonempty family of polynomially many valid repairs suffices in place of membership testing. Here are two useful closure rules.

* **Bounded changes.** For a fixed number of apex deletions and edge toggles, enumerate all proposed repairs, all orders of the deleted vertices and all orders of the distinct surviving toggle endpoints. Test the repaired graphs for membership before invoking the canonizer. Mark the ordered endpoints individually and encode the incidences to ordered apices in the vertex colors. Record all original data on the deleted vertices and changed pairs, including original edge colors when present. Apply the base canonizer, undo the toggles on the marked positions, restore the apices in order and take the least resulting labeled copy. Toggling away an edge leaves no edge on which to store its mark, which is why ordered endpoints are useful. For colored edges take a fixed, explicitly enumerable palette of possible repair colors of polynomial size. The candidate family is invariant and the number of candidates is polynomial.
* **Bounded adhesion.** Use an equivariant rooted tree decomposition of polynomial size, with adhesions of size at most a fixed $a$. Compute a canonical branch copy for each ordering of its parent adhesion, marking those vertices individually. At a node retain the induced graph of the bag, the ordered parent marks and the following additional relations. For each child assign its full branch code to each ordering of its adhesion, using the code for that ordering. At a given ordered tuple store the sorted multiset of all contributions on it, with empty tuples allowed. Require canonization of **this enriched structure**, including its ordered tuple data, by the local procedure. If artificial clique edges are used in the torso, distinguish them from original edges. In the canonical bag copy read each underlying adhesion in increasing order of its labels, use the multiset on that tuple and expand the corresponding child copies in sorted order onto fresh labels, identifying only their marked boundary points. Ties between identical codes produce identical output. Tree-decomposition connectivity makes different child interiors disjoint and excludes edges from one interior to a different one. Every edge is represented, so the expansion is isomorphic to the input branch. The construction depends only on the ordered boundary isomorphism type, proving the induction.

An unrooted tree may be rooted at its center, subdividing a central edge with its adhesion bag. The dynamic program uses at most $a!$ states per bag, passing ordinary labeled branch copies with ordered boundary as codes. It need not expand recursive descriptions of all alternative orders inside each code. Thus the total data and work are polynomial under the stated size and local time bounds. Plain bag canonization need not handle arbitrary binary or higher-arity adhesion relations.

### Modular substitution and nesting

For an equivariant tree of modular substitutions, canonize children first. Color each quotient position by its child's canonical copy and canonize the resulting quotient with these colors. Substitute the canonical children in that order, using the uniform cross-block relations specified by the quotient. Induction gives a canonical copy in polynomial time for any polynomial-size such tree. Constant complete or empty quotients need only sorting. The same argument works for colored structures whenever the cross-block data are uniform as asserted.

These rules can be combined at arbitrary depth when the input procedure supplies an equivariant polynomial-size acyclic family of the required states, with polynomial total encoding length and polynomial-time local work given earlier states. Evaluate each state once, in dependency order. In particular, the bounded-adhesion table and modular substitution tree above each supply such states on their own. This condition counts **distinct calls with distinct markings**. An unrestricted recursion which recanonizes a whole child under new colorings at every ancestor has no polynomial bound just from a bound on the depth. Contracting a module to a quotient position likewise does not make it a one-vertex intersection in a tree decomposition of the original graph.

All the closure rules preserve total unambiguity for unambiguous local routines and determinism for deterministic ones. None requires that a mere complete invariant can be converted to a canonizer without further assumptions.


## 6. Two short power constructions

Here are direct realizations of the numerical step in graph amplification. Write $G$ for any graph on $n\ge1$ vertices and $m\ge7$. All constructions are polynomial in $m,n$.

**A graph on $m(2n+1)$ vertices.** Index sites by $\mathbb Z/m$. Make a clique of vertices $a_r$, one per site. At site $r$ put a copy $V_r$ of $G$ and an independent set $U_r$ matched bijectively to $V_r$. Every point of $V_r$ sees the three clique vertices of indices $r-1,r,r+1$, and every point of $U_r$ sees the two of indices $r-2,r+2$. These and the indicated internal edges are all edges.

This graph is 3-connected. After deleting at most two vertices, each remaining point in a $V_r$ sees the surviving clique. A point in $U_r$ losing both clique neighbors retains its matched neighbor. Clique vertices have degree $m-1+5n$, exceeding every other degree, which is at most $n+3$. The numbers of clique neighbors distinguish the two types of outside points. Among distinct clique vertices, consecutive pairs have exactly $2n$ common neighbors of type $V$, while every other pair has at most $n$. Thus their cycle is intrinsic. Every cycle symmetry extends by moving the sites, and once the clique is fixed pointwise the independent choices are the automorphisms of the copies of $G$. The matching determines the remaining maps. The exact order is $2m\,a(G)^m$.

To see modular primeness, any vertex distinguishing two members of a module must belong to the module. A module disjoint from the clique must have identical clique neighborhoods throughout, hence consists only of points of type $V$ or only of points of type $U$. For any two such points the matching partner of the first lies outside and distinguishes them. This also covers $m=8$, when two sites can share a type-$U$ neighborhood. Two distinct clique points are distinguished by some triple of consecutive sites, so a nonsingleton module meeting the clique must contain an outside point as well. It then contains all but at most three clique points, since any omitted clique point must see that outside point. For any omitted $a_j$ choose a clique member $a_r$ of the module with $r$ outside $j-1,j,j+1$. This is possible since $m-3\ge4$. A point of $V_r$ sees $a_r$ but misses some other clique member of the module, hence enters the module. Now $a_j$ distinguishes it from $a_r$, a contradiction. With the entire clique present, every outside point is forced into the module.

**Regular and modular-prime on $O(m n^3)$ vertices.** Form a cycle of $m$ apices and join each apex to every vertex of a separate copy of $G$. Call the graph $B$. Its apices have degree $n+2$, greater than all other degrees. Thus $a(B)=2m\,a(G)^m$. Complete its degree to the least odd $r\ge\max(9,n+4)$ by the construction of [Graphs, Section 2](../GraphAndTensorIsomorphismRecovery/Graphs.md). In detail, for each $v$ attach $b_v=r-\deg_B(v)$ branches by single bridges. Each branch is $K_{r+2}$ with the edges of a two-edge path and a perfect matching on the other $r-1$ vertices deleted. Attach by the center of the deleted path. Its internal order is
$$
p_r=2^{(r+1)/2}((r-1)/2)!
$$
from the matched pairs and the two interchangeable path endpoints. Only old vertices are incident with at least two bridges. Hence the resulting connected $r$-regular graph $R$ has order of automorphism group $a(B)\prod_v b_v!\,p_r^{b_v}$.

Take $R\square K_3$. The triangle fibers and intervening matchings ensure 3-connectivity and modular primeness as in [Graphs, Section 2](../GraphAndTensorIsomorphismRecovery/Graphs.md). To recover the fibers, call an edge heavy if it lies in at least two triangles. An edge inside a branch of $R$ has at least $r-4$ common neighbors there by the branch minimum degree. Bridge edges lie in no triangles. In the product, triangles lie entirely within one copy of $R$ or within one triangle fiber. Thus a branch point is incident with at least $r-1$ heavy edges, whereas an old point has at most $n+2$ such edges. Among branch points the nonheavy edges now identify the triangle fibers. The old neighbors of a fiber over an attachment center form exactly one old triangle fiber. Every old fiber is recovered this way.

Consequently automorphisms induce automorphisms of $R$, with a single common permutation of the three labels forced by the matchings and connectivity. All such choices work. The size is $3(|B|+(r+2)\sum_v b_v)=O(m n^3)$, the degree is $r+2$, and the exact automorphism order is

$$
12m\left(\prod_{v\in B}b_v!\,p_r^{b_v}\right)a(G)^m .
$$

For either construction write $C(G,m)$ for the displayed computable multiplier and $N\le m P(n)$ for the size bound. If the upper estimate is within $2^{N^{1-\varepsilon}}$, choose polynomial $m$ large enough that $N^{1-\varepsilon}<m$. Dividing by the multiplier and taking the $m$th root then gives a strict factor-two upper estimate. Even the root is unnecessary. Guess the canonical table for a subgroup $H\le\operatorname{Aut}(G)$ and test
$$
C(G,m)(2|H|)^m>U.
$$
The full subgroup passes and every proper subgroup fails. All integers have polynomial bit length. This proves the one-call recovery of the full table, including for simultaneous 3-connectivity, modular primeness and regularity.

## 7. Exact implications for GI and the role of an oracle separation

Here is a precise list of equivalent **uniform** assertions. Graphs in the numerical conditions are nonempty, with the empty graph handled separately.

1. $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$.
2. Graph nonisomorphism has a UP verifier.
3. $X\mapsto\lfloor\log_2 a_X\rfloor$ belongs to total $\mathsf{FUP}$.
4. Testing $\lfloor\log_2 a_X\rfloor\le s$ belongs to UP.
5. Testing whether a proposed canonical subgroup table is the full table belongs to UP.
6. For some constant $0<\varepsilon\le1$, a uniform $\mathsf{FUP}$ upper estimate with ratio at most $2^{N^{1-\varepsilon}}$ is available just on simultaneously regular, 3-connected, modular-prime graphs of order $N$.
7. Under the same restriction, a uniform polynomial-size unambiguous decomposition with computable local upper estimates has total order defect at most $2^{N^{1-\varepsilon}}$ for some such $\varepsilon$. The decomposition model here permits a single bag.
8. Both GI and graph nonisomorphism admit leaf-coupled total-path differences for their characteristic functions, with the coupling described below.

For (2) to (1) use [Recovery, Theorem 3](../GraphAndTensorIsomorphismRecovery/Recovery.md). A deterministic GI computation has an unambiguous simulation with a single final GI query accepting only on a negative answer. Replace that answer by the assumed unique nonisomorphism certificate. The converse is immediate. Condition (1) gives the full table by individualization and therefore gives (3), which gives (4). For (4) to (5) first verify a subgroup table for $H$ and use the threshold at $\lfloor\log_2 |H|\rfloor$. A proper subgroup fails by a factor of at least two. Guessing the full table and using (5) gives it in total $\mathsf{FUP}$ and hence gives (7) with one exact bag. Condition (7) gives (6) by multiplying the estimates. Condition (6) gives (1) by [Graphs, Theorem B](../GraphAndTensorIsomorphismRecovery/Graphs.md), even with the stronger density, orbit and connectivity requirements there. Thus either of the larger classes obtained by retaining just regularity or just modular primeness together with 3-connectivity gives an equivalent version. All computations, including selection of the decomposition and its estimates, must work uniformly on the specified family.

For (8) use total path count minus one. A polynomial-time injection of all minus leaves into plus leaves with polynomial-time image test makes the difference count precisely the unmatched plus leaves. If this difference is the characteristic function, guessing a uniquely encoded unmatched leaf gives UP. Conversely split just the accepting leaves of a UP machine in two, mapping the original leaf to the first copy at a split and to itself otherwise. This gives the claimed coupling. A certificate for maximality of a **specified subgroup table**, with precisely one accepting path on full tables, is another phrasing of (5). Arbitrary tournament existence does not provide that predicate.

### The two conventions on two scores

A verifier with a unique score-zero fallback, at most one score-one word, and acceptance when the **lower** score wins describes exactly $\mathsf{coUP}$, also relative to every oracle. The high word certifies the complement, and conversely a complement verifier can play that role. If a subgroup formulation uses a fallback for two isomorphic connected components, it must specify the subgroup fixing both components setwise. Order alone need not identify that subgroup. For two disjoint edges, independent endpoint flips give a subgroup of order four, and a rotation of order four is another example of a subgroup of that order, using a cyclic order in which the two edges are diameters.

For completeness there is a recursive oracle $A$ with $\mathsf{coUP}^A\not\subseteq\mathsf{NP}^A$. Place at most one string at each positive length. Let the language contain precisely the unary strings $1^n$ of positive length with no oracle string at length $n$. Its complement has a UP test, guessing a marked string on unary inputs and accepting all other inputs deterministically. Enumerate polynomially clocked nondeterministic oracle machines. At each stage choose a fresh length $n$ beyond every frozen length, with $2^n$ larger than the current clock at $n$. Run the machine on $1^n$ with all unfixed bits absent. If it rejects leave length $n$ empty. If it accepts, preserve one accepting path by marking a string at length $n$ not queried on that path. Freeze all answers through the maximum of $n$ and the clock. This diagonalizes against each machine, and the increasing frozen lengths give a recursive oracle.

In the **one-sided** convention with no valid words on negatives and a unique highest valid word on positives, every such language is in NP by guessing any valid word. The separation just proved concerns the lower-score acceptance convention. It does not show that a proof about the particular graph problem must be nonrelativizing. Likewise the amplification equivalence is a sufficient error range and its converse via exact answers. It gives no impossibility theorem for weaker estimates. In particular exact order itself satisfies the component power product formula.

