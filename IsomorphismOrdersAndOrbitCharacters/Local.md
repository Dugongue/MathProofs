# Local bijections, coupling of subtrees and recovery of exact group orders

These arguments concern finite permutation groups and simple undirected graphs. The local problem is motivated by [Chen and Li](https://arxiv.org/abs/2612.35979), and the use of inherited structure by [Hajiaghayi and JafariRaviz](https://arxiv.org/abs/2611.01399). We specify our own hypotheses below. No time bound for either preprint's algorithm is used.

Write $\mathsf{FUP}_t$ for a total function computed in time $O(t(N))$ on inputs of bit length $N$, with exactly one accepting path, all paths time bounded. Use $\mathsf{FUP}$ for polynomial time. A characteristic function is in $\mathsf{FUP}$ exactly when the language is in $\mathsf{UP}\cap\mathsf{coUP}$. For the reverse implication guess the bit and run the corresponding verifier. A deterministic procedure of cost $T$ making $q$ adaptive calls of length at most $\ell$ to a fixed such function costs $O(T+q\,t(\ell))$ unambiguously for nondecreasing $t$. Simulate each call and reject immediately on its rejecting paths. Each surviving prefix fixes the next call and has a unique surviving continuation through it. Include answer handling in the time budget. For a restricted domain all queries along surviving prefixes must meet the restriction.

We use deterministic polynomial-time permutation group algorithms for strong generators, order, membership and pointwise stabilizers, as in [Furst, Hopcroft and Luks](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0) and [Babai, Luks and Seress](https://ix.cs.uoregon.edu/~luks/fast.pdf). In particular a prescribed list of point images can be imposed on a coset by orbit search one point at a time, retaining a coset of the successive pointwise stabilizer. This gives lifts of restriction permutations and the lexicographically first member of a nonempty coset on ordered sets. The latter choice is independent of the generating presentation. It need not be invariant under arbitrary relabeling.

## 1. Common extensions

Compose maps right to left. On ordered covers $W_1,\ldots,W_m$ of $\Omega$ and $W_1',\ldots,W_m'$ of $\Omega'$ with $|\Omega|=|\Omega'|$, a constraint is $\tau_i H_i$, where $\tau_i$ maps $W_i$ bijectively to $W_i'$ and $H_i\le S_{W_i}$ is given by generators. A common extension is a bijection whose restrictions satisfy all constraints. The homogeneous group $G$ uses the source windows on both sides and replaces all $\tau_i$ by identities. A nonempty solution set is $\sigma G$ for any one solution $\sigma$, by taking quotients of solutions.

Write $U_i=\bigcup_{j\le i}W_j$, $B_i=U_{i-1}\cap W_i$ for $i>1$, and similarly on the target. Let $G_i$ be the homogeneous group on the first $i$ windows. Require that both $G_{i-1}$ and $H_i$ preserve $B_i$ setwise and that every prefix solution and every new local map carry $B_i$ onto $B_i'$. A sufficient input condition is that **each side** of every pair of windows preserves the intersection and maps it onto the corresponding target intersection. This follows by taking unions of intersections.

Checking only the later window fails. On identical source and target take $W_1=\{1,2\}$, $W_2=\{2,3\}$, $H_1=S_2$, $H_2=1$ and identity representatives. The first group moves the overlap $\{2\}$. Its restriction to that overlap is undefined as a permutation action.

### Theorem 1.2. Lifting through boundary cosets

Suppose the stated boundary conditions hold. Boundary coset intersection takes $P,Q\le S_B$ and $\mu\in S_B$ and returns emptiness or a member of $\mu P\cap Q$ and generators of $P\cap Q$. With a uniform $\mathsf{FUP}_t$ solution on the occurring instances, the common extension problem with a least representative, strong generators and order on success takes unambiguous time

$$
O\left(\operatorname{poly}(L)+\sum_{i=2}^m t(\operatorname{poly}(|B_i|+1))\right),
$$

where $L$ is the input length. Use polynomial-size generator lists and short output presentations for the boundary problem. With ordered input, points numbered from $1$ to $|\Omega|$ on either side and local presentations of length polynomial in $|\Omega|+1$, the deterministic work can be taken as $m\,\operatorname{poly}(|\Omega|+1)$ by processing the windows sequentially under the boundary promise. The same construction computes $G$ even on failure if the homogeneous boundary calls are supported, by running once more on the homogeneous system.

**Proof.** Write $P_i,Q_i$ for the restriction images of $G_{i-1},H_i$, and $D_i,E_i$ for their respective kernels, the **pointwise** boundary stabilizers. Starting from $\tau_1H_1$, let $\sigma G_{i-1}$ be the prefix coset. Set $\mu=(\tau_i|_{B_i})^{-1}(\sigma|_{B_i})$. Agreement of $\sigma g$ and $\tau_i h$ is equivalent to

$$
\mu(g|_{B_i})=h|_{B_i}.
$$

Lift a returned member $\gamma$ by imposing $\mu^{-1}\gamma$ on $g$ and $\gamma$ on $h$. Agreement gives a bijection on the union because the two boundary images exhaust the target overlap. Empty intersection precludes every extension. Homogeneously we have an exact sequence

$$
1\longrightarrow D_i\times E_i\longrightarrow G_i
\longrightarrow P_i\cap Q_i\longrightarrow 1.
$$

Indeed any common permutation lifts on both sides and the kernel consists of independent pointwise stabilizers. Thus lift generators of the intersection and add kernel generators, compressing the list after each step. Finally minimize the coset representative. The composition argument gives the claimed cost. Taking orders yields

$$
|G|=|H_1|\prod_{i=2}^m\frac{|E_i|}{[P_i:P_i\cap Q_i]}.
$$

Dropping the denominators gives a deterministic polynomial-time upper bound whose exact relative error factor is their product. For bounded boundary size $b$, enumerating $S_{B_i}$ and testing membership gives deterministic time $b!\operatorname{poly}(L)$.

**Unrestricted windows.** On the whole domain replace a local coset by an extension of $\tau_i$ times $H_i\times S_{\Omega\setminus W_i}$. Intersect these full cosets successively. Indeed $\alpha P\cap\beta Q=\beta((\beta^{-1}\alpha)P\cap Q)$. Conversely two full windows already express boundary intersection. Thus unrestricted common extension and general boundary coset intersection are equivalent under deterministic polynomial-time oracle reductions. Even the two-sided promise allows those full windows. The unrestricted argument pays for full degree and gives no small-boundary estimate.

### Arbitrary overlaps and an orbit bound

For arbitrary windows of equal source and target domain sizes, define

$$
F_i=(G_{i-1})_{\{B_i\}},\qquad
J_i=(H_i)_{\{B_i\}},\qquad
x_i=[G_{i-1}:F_i],\quad y_i=[H_i:J_i],
$$

using **setwise** stabilizers. Now take $P_i,Q_i$ to be the restriction images of $F_i,J_i$ and $E_i$ the pointwise stabilizer in $H_i$. Put $z_i=[P_i:P_i\cap Q_i]$. With no promise on the windows,

$$
|G|=\frac{|H_1|\prod_{i>1}|E_i|}{\prod_{i>1} x_i z_i}.
$$

Moreover the full extension problem is solvable **deterministically** in time polynomial in $L$ and $\max_{i>1}\{x_i,z_i\}$, taking the empty maximum as one. The parameter $y_i$ may be exponentially large even when $x_i=z_i=1$, as happens for a first window of half the domain followed by the whole domain with both local groups symmetric. The exact overcount factor of the displayed numerator bounds every $x_i$ and $z_i$. The same deterministic conclusion holds when each step has polynomial parameters even if their product is exponential.

To prove the identity, any homogeneous extension preserves both constituent domains and therefore their intersection. Replace the prefix group by $F_i$ and the local group by $J_i$. The same kernel calculation applies, with $|F_i|=|G_{i-1}|/x_i$. For extension cosets first impose $\sigma g(B_i)=B_i'$ by orbit search on subsets under the prefix group. There are $x_i$ orbit entries. If the image is impossible, no extension exists. Otherwise update $\sigma$ to the resulting representative and use $F_i$ for the prefix. Do not enumerate the orbit of the new window's boundary under $H_i$.

Instead, let $\iota:B_i\to W_i$ denote inclusion, and put $\lambda=\tau_i^{-1}\sigma|_{B_i}$, an injection into $W_i$. Consider injections $B_i\to W_i$ modulo postcomposition by $H_i$. Equality of two classes is a prescribed point-image test in $H_i$, which also gives a witness. The group $P_i$ acts on these classes on the right by precomposition. The stabilizer of $[\iota]$ is $P_i\cap Q_i$, so orbit search from $[\iota]$ visits exactly $z_i$ entries. A solution is equivalent to reaching $[\lambda]$. Indeed, if $\lambda=h\iota p$ with $h\in H_i$ and $p\in P_i$, lift $p^{-1}$ to the prefix group $F_i$ and glue that corrected prefix map to $\tau_i h$. Conversely any agreeing pair gives this equation by moving the prefix restriction to the other side. Every common restriction generator found by orbit search lifts in $H_i$ by prescribed point images, and $E_i$ is computed directly by pointwise stabilization. In each of these orbit searches store a transporter $t_v$ to each orbit entry $v$ under a right action, taking the initial one to be the identity. The elements $t_v s t_{v s}^{-1}$ for generator steps $s$ including inverses generate the initial stabilizer, by telescoping along any closed walk. Left actions can be converted by inversion. Compress generator lists after each computation. This proves the deterministic bound and gives the groups also in the homogeneous case.

## 2. Recovering common extensions from approximate orders

For a positive integer invariant $a(X)$ measured at size $N$, call an integer score $s$ admissible if, for fixed $C>0$, $0<\varepsilon<1$ and some arbitrary real sequence $b_N$,

$$
|s(X)-\log_2 a(X)-b_N|\le C N^{1-\varepsilon}.
$$

Only differences at equal sizes are needed. A multiplicative upper estimate within $2^{O(N^{1-\varepsilon})}$ gives such scores by taking the integer part of the logarithm. Exact orders give them as well.

**Theorem.** Each of the following suffices for all the others.

1. Boundary coset intersection decision belongs to $\mathsf{UP}\cap\mathsf{coUP}$.
2. Unrestricted common extension with the outputs above belongs to $\mathsf{FUP}$.
3. Exact $|A\cap M|$ belongs to $\mathsf{FUP}$ for generated permutation groups $A$ of even degree $N$, with $M$ the full group preserving a fixed perfect matching on the $N$ points.
4. An admissible score for these same intersection orders belongs to $\mathsf{FUP}$.

**Proof.** From decision one can impose point images separately on each coset by the elementary operations above and ask if the narrowed cosets still intersect, shifting one representative to the identity. This finds a least solution by greedy choice. To generate $P\cap Q$, for each prefix of the ordered points fix that prefix and find a representative for every feasible image of the next point in the homogeneous intersection. The union of these transversals generates by successively undoing the images. This gives (1) to (2). For (2) to (3) take two homogeneous full windows. The matching group is generated by endpoint flips and permutations of pairs. The implication from (3) to (4) follows immediately.

For (4) to (1), take $P,Q$ of degree $d\ge1$ and $\mu\in S_d$. Use a block with two distinguished sides of size $d$ and group $R=P\times Q$. A permutation $f$ describes the matching $x\leftrightarrow f(x)$ from the first side to the second. The action sends $f$ to $qfp^{-1}$. Hence $1$ and $\mu$ are in the same orbit exactly when $\mu P\cap Q$ is nonempty.

Add four auxiliary points per block, fixed individually by $R$. They support two different perfect matchings $T_0,T_1$. For $2k$ blocks on $N=2k(2d+4)$ points take the group $R^{2k}\rtimes S_{2k}$ and compare the two matchings given by the block lists

$$
(1,T_0)^k\,(\mu,T_0)^k,\qquad
(1,T_0)^k\,(\mu,T_1)^k,
$$

where powers mean repetitions. In each query relabel so that the matching is the fixed one. The two input groups are thus conjugate. The kernel on blocks inside either intersection with $M$ has the same order, the product of the individual matching stabilizer orders, since $R$ fixes the auxiliary points. A block permutation lifts exactly when it respects the orbit types, since the local maps may be chosen independently. The second list always has two orbit types. The first has one exactly on yes instances. The ratio of the two orders is therefore $1$ on no instances and $\binom{2k}{k}\ge 2^k$ on yes instances. The inequality follows from the product of the $k$ factors $(k+j)/j$ for $1\le j\le k$.

Take $k$ polynomial in $d$ with $2C N^{1-\varepsilon}<k/2$. For example a sufficiently large integer constant times $d^r$ works for any integer $r>(1-\varepsilon)/\varepsilon$. The score difference exceeds $k/2$ exactly on yes instances. All group presentations use polynomially many explicit permutations. This completes the equivalence.

In fact, in condition (4) the unknown offset may depend on the entire permutation conjugacy class of $A$. Even a single **comparison bit** suffices. Suppose a total unambiguous function correctly identifies the larger intersection order for conjugate input groups whenever the orders differ by a factor greater than $2^{C N^{1-\varepsilon}}$, with arbitrary answers otherwise. Take $k=4l$ and append a disjoint second system of $2l$ four-point blocks, with the direct product action of an additional $S_{2l}$ permuting these blocks. In the first query give $l$ blocks each matching $T_0,T_1$, and in the second give all $2l$ blocks matching $T_0$. Relabel each whole matching as before. The first-to-second order ratio acquires a factor $\binom{2l}{l}^{-1}$. It is now at most $2^{-l}$ on no instances and at least $2^{k-2l}=2^{2l}$ on yes instances. Taking $l$ a sufficiently large polynomial in $d$ ensures $l>C N^{1-\varepsilon}$ for the enlarged degree $N=2k(2d+4)+8l$. Both queries are in the reliable comparison range as a pair. Conversely exact orders give such a comparison.

In particular these conditions imply the two-sided unambiguous bound for graph isomorphism. On the unordered pairs of a vertex set intersect the induced symmetric group with the coset of bijections taking one edge set onto the other. Different edge counts reject immediately, and the coset is given by a single such bijection and generators of the product of the symmetric groups on edges and nonedges.


## 3. Exact defects for rooted decomposition trees

Let $\Gamma=\operatorname{Aut}(G)$ act on a rooted tree with leaf set $V(G)$ compatibly with its action on the leaves. This is the only invariance property needed. For a node $u$ let $V_u$ be its leaves and $A_u$ the **restriction** of the node stabilizer to $V_u$. Let $I_u$ and $K_u$ be the image and kernel of the induced action of $A_u$ on its children. For internal $u$ take a group $L_u$ on the children containing $I_u$, and put $U=\prod_u |L_u|$ over internal nodes.

### Theorem 1.3. Factorization and its range

With products over internal nodes,

$$
\frac{U}{|\Gamma|}
=\underbrace{\prod_u [L_u:I_u]}_{\Delta_{\rm loc}}
\underbrace{\prod_u \left[\prod_{v\text{ child of }u} A_v:K_u\right]}_{\Delta_{\rm coup}}.
$$

Indeed the disjoint child leaf sets give an injection $K_u\hookrightarrow\prod_v A_v$. Multiply $|A_u|=|I_u||K_u|$ over the tree, using trivial leaf groups and $A_{\rm root}=\Gamma$. This proves the identity. The second product detects restrictions on simultaneous actions, including any reduction of individual projections imposed by fixing the siblings. It equals one precisely when all the child actions are independently available at every node. Computing the upper bound requires access to the tree and the groups $L_u$. The identity alone supplies neither.

### Deterministic recovery when the ambient group is supplied

Suppose a generated group $W$ containing $\Gamma$ is available with $|W|\le U$. Then an exact generating set and order for $\Gamma$ take deterministic time polynomial in the presentation length, $n$ and $\Delta_{\rm loc}\Delta_{\rm coup}$. Indeed the orbit of the graph under $W$ has size $[W : \Gamma]\le U/|\Gamma|$. The same orbit search as in Section 1 gives the stabilizer. A prescribed target graph can be tested in the orbit too. For an isomorphism decision this requires a guarantee that isomorphic targets are reachable, for example after a prescribed initial relabeling of the target.

One concrete case takes each $L_u$ to be the full symmetric group. Then take $W$ to be the automorphism group of the rooted tree on its leaves. Its order is at most $U$ by counting child bijections recursively. To generate it, classify rooted subtrees bottom-up by the sorted list of their child types, using the empty list for a leaf. Match equal-type subtrees recursively to find an isomorphism and use it and its inverse to swap any two equal-type siblings. Such swaps and all generators within child subtrees generate by first undoing the permutation of children. If the trees are assigned isomorphism-equivariantly across graphs, first compare the two trees and use one tree isomorphism for the target relabeling. Every graph isomorphism then lies in the allowed coset. This gives a deterministic polynomial-time criterion when the trees are produced in polynomial time and the defect product is polynomially bounded.

### Uncolored double covers

Every connected asymmetric graph $X$ of minimum degree at least three, on $m$ vertices, has a connected uncolored double cover with exactly the two deck symmetries. Thus for every such $d$-regular base the cover is $d$-regular and realizes $\Delta_{\rm loc}=1$ and $\Delta_{\rm coup}=2^{m-1}$ on $2m$ vertices, the maximum coupling for a depth-two tree of $m$ pairs with trivial root action and surjective pair actions. The maximum follows since the global group must have order at least two. For regular bases the usual parity condition $dm$ even is necessary.

**Proof.** We first find an edge $e$ in no cut of size one or two. Delete all bridges and take a leaf component $B$ in the tree obtained by contracting the remaining components, or the whole graph if bridgeless. It is nonsingleton by the degree hypothesis, bridgeless since nonbridges lie on cycles, and all vertices except possibly one distinguished vertex $z$ have internal degree at least three. Choose any $z$ if there is no exception.

If $B$ has no two-edge cut, any internal edge works. Otherwise take an inclusion-minimal nonempty shore $S$ avoiding $z$ with $|\delta_B(S)|=2$. It has an internal edge $e$ by the degree bound. No two-edge cut $\delta_B(T)$ can separate the ends of $e$. If $B\setminus S$ is all on one side, the other side is a smaller nonempty shore in $S$. Otherwise $B\setminus S$ is connected (each component would require at least two edges leaving it), so one cut edge lies outside $S$ and exactly one lies inside. Hence

$$
|\delta_B(S\cap T)|+|\delta_B(S\setminus T)|=2+2=4.
$$

Both terms are at least two by bridgelessness, again contradicting minimality. Restricting a small cut of $X$ to $B$ proves the desired property in $X$.

Write $e=ab$. Make two copies of $Y=X-e$, and add $a_1b_2$ and $a_2b_1$. The resulting connected double cover has a unique balanced two-edge cut consisting of nonbridges. Indeed the displayed edges form one. Each original bridge remains a bridge in each copy, since the side away from $e$ has no other exit. Any equal-size bipartition different from the sheets splits both copies. If its cut consists only of nonbridges, each copy contributes at least two internal cut edges. A single internal cut edge would be a bridge of $Y$, hence a bridge of $X$ since $e$ lies in no two-edge cut. This proves uniqueness.

Every automorphism therefore preserves or switches the two sheets. A sheet-preserving map preserves the set of endpoints of the two added edges in each sheet, so it extends there to an automorphism of $X$ by restoring $ab$. It is trivial by asymmetry. The sheet exchange is an automorphism. Hence its orbits give intrinsic pairs, and the tree on these pairs has trivial root action and full two-point actions. Taking those exact local groups gives the asserted defects.

**Explicit infinite cubic family.** Begin with the cycle on $0,\ldots,11$ in cyclic order and add the chords

$$
\{0,7\},\quad \{1,11\},\quad \{2,10\},\quad \{3,5\},\quad \{4,9\},\quad \{6,8\}.
$$

Its triangles are exactly $\{0,1,11\}$, $\{3,4,5\}$, $\{6,7,8\}$, as the chords are disjoint and only three span a two-edge arc. The remaining vertices induce the path $2,10,9$. Its center fixes the first triangle setwise through its neighbor there, and only the endpoint $2$ touches that triangle. This fixes the path pointwise. The other triangle touching $2$ is the second, so all triangles are fixed setwise. In each triangle its three external neighbors are distinguished by their individual path vertices or their respective triangles. Thus every vertex is fixed. Replacing each vertex by a triangle with the three incident edges attached to distinct vertices preserves cubicity, connectivity and asymmetry. Indeed the inserted triangles are exactly the triangles, and contraction forces any automorphism to fix each triangle and then each port to a neighboring triangle. Iteration supplies infinitely many bases.

### Nearly factorial coupling with all local actions exact

For $m\ge7$ take the tree $X$ whose unique branch vertex has arms of lengths $1,2,m-4$. It is asymmetric. Replace each vertex by a clique of size $s\ge3$ and each tree edge by the matching of equal labels in $[s]$. The cliques are recovered as the components of the edges lying on triangles, since no matching edge lies on a triangle. Hence the quotient tree is fixed pointwise. The matchings force every clique permutation to be the same, and every simultaneous permutation is allowed. With the trivial root group and all local groups $S_s$ the defects are

$$
\Delta_{\rm loc}=1,\qquad \Delta_{\rm coup}=(s!)^{m-1}.
$$

In fact $\log\Delta_{\rm coup}=(1-o(1))n\log n$ for $n=ms$ along $m=\lceil\log s\rceil$, by $\log(s!)=s\log s-O(s)$. This is optimal in leading order even for arbitrary trees. If the child counts are $d_u$, orderings of the children give $\prod d_u!$ distinct leaf orders (the order is recoverable at each node). Thus $U\le\prod d_u!\le n!$.

### What multiplicativity forces

Write $a(H)=|\operatorname{Aut}(H)|$. If $H$ is connected then $a(H^{\sqcup k})=k!a(H)^k$, by component permutation. Suppose a positive bound satisfies

$$
\log U(H^{\sqcup k})=\log(k!)+k\log U(H)+o_H(k)
$$

for every connected $H$. Any uniform $|\log(U(G)/a(G))|=o(|V(G)|)$ forces $U(H)=a(H)$ for every connected $H$, by division by $k$ and passage to the limit. The same proof works on any unbounded subsequence where both estimates hold. There is no integrality requirement.

Exactness on arbitrary graphs follows if the bound also combines distinct connected types by the true product rule with multiplicity factorials. Without that extra rule take $U=a$ on powers of a single connected type and $U=2a$ on mixtures. This has bounded relative error and satisfies the power rule. Also, invariance of the decomposition tree does not imply the power rule. The tree with all vertices directly under its root and local group $S_n$ gives $n!$ on every graph, violating that rule already for two disjoint edges.


## 4. Graph amplification at equal sizes

### Theorem 1.4. Two queries and exact recovery

The following conditions are equivalent.

1. $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$.
2. A least isomorphism or failure, strong generators of the automorphism group and its exact order can be computed in $\mathsf{FUP}$.
3. There is an admissible $\mathsf{FUP}$ score for graph automorphism order even when accuracy is required **only on connected graphs of diameter two**.

In (3) one may further restrict accuracy to the graphs below whose complements have at most two connected component types, all components having the same size.

**Proof of (3) to (1).** Assume equal input orders $n\ge4$, treating small or unequal orders directly. Form $F_i(G)$ for $i=1,2$ by taking $G$, an additional path on $n+1$ vertices and a new apex adjacent to every vertex of $G$ and just the $i$-th path vertex counting from one end. The apex is the unique vertex of degree $n+1$. Deleting it identifies the path as the only component of size $n+1$. The selected path vertex kills path reversal and distinguishes the two choices. Consequently

$$
a(F_i(G))=a(G),\qquad F_i(G)\cong F_j(H)\ \Longleftrightarrow\ i=j\ \text{and}\ G\cong H.
$$

Compare the **complements** of the following unions.

$$
F_1(G)^{\sqcup k}\sqcup F_1(H)^{\sqcup k},
\qquad
F_1(G)^{\sqcup k}\sqcup F_2(H)^{\sqcup k}.
$$

Each complement has diameter two. Vertices in different components of the original union become adjacent, vertices in the same component share a neighbor elsewhere, and there is at least one missing edge. Complementation preserves the automorphism group. The second order is $(k!)^2a(G)^ka(H)^k$. The first equals it in the nonisomorphic case and exceeds it by the factor $\binom{2k}{k}$ in the isomorphic case. At the common size $N=2k(2n+2)$ choose $k$ with $2CN^{1-\varepsilon}<k/2$. Again the score difference exceeds $k/2$ exactly in the isomorphic case.

**Proof of (1) to (2).** Prescribed point images can be tested by assigning corresponding distinct colors to those vertices on the two sides, with one common color on all others. Remove colors by attaching $(i+1)(n+1)$ new leaves to each vertex of color $i$, numbering colors from zero. The original vertices have degree at least $n+1$ and disjoint degree ranges for different colors. Every color-preserving isomorphism extends and every uncolored isomorphism restricts correctly. Greedy point choices recover a least isomorphism. As in Section 2, transversals on successive point stabilizers recover a strong generating set and the product of orbit sizes gives the order. Only polynomially many adaptive tests are used. Exact order supplies (3), concluding the proof.

**Time accounting.** For fixed rational $\varepsilon$ one may take $k=\lceil D n^{(1-\varepsilon)/\varepsilon}\rceil$ with a large integer $D$ depending on $C,\varepsilon$. Indeed $N\le 5kn$ and it suffices that $D^\varepsilon>4C5^{1-\varepsilon}$. Integer powering and root rounding suffice. The same size bound applies whenever this choice can be made efficiently to constant factors. For an arbitrary existential real exponent one can instead take a smaller positive rational exponent for the class implications.

With score time $t$ measured by **vertices**, decision costs $O(t(D'n^{1/\varepsilon})+\operatorname{poly}(n))$. With $t$ measured by **input bits** and dense adjacency matrices the argument is $D'n^{2/\varepsilon}$ for $n$ vertices, or $O(L^{1/\varepsilon})$ for original dense bit length $L$. Here $D'$ absorbs fixed constants. Comparisons and subtraction of binary scores cost linear time in the answer lengths. The further reductions to exact orders and search allow polynomially many calls of polynomial size. Both polynomial time and $2^{o((\log L)^2)}$ time are preserved. For the latter, $\log(\operatorname{poly}(L))=O(\log L)$ suffices, with no regularity assumption on the exponent beyond the given asymptotic bound.

More generally, if a deterministic procedure lists at most $B(n)$ leaves per graph in time $B(n)\operatorname{poly}(n)$ and equality of the minima of their prescribed canonical strings characterizes isomorphism, a uniform total $\mathsf{FUP}_t$ evaluator on leaves of length at most $\ell(n)$ yields decision time

$$
O\big(B(n)(\operatorname{poly}(n)+t(\ell(n)))\big).
$$

Evaluate all leaves in a fixed order, keeping a running minimum. This uses uniqueness of the accepting computation for every call. Guessing a minimizing leaf would not provide that guarantee. The reduction and the asserted criterion for the minima are hypotheses. None of the equivalences supplies an unconditional polynomial-time unambiguous procedure for general graph isomorphism.


### A further restriction to dense regular graphs

Fix any constant $\eta>0$. In condition (3) above it even suffices to require accuracy on **regular graphs of diameter two and degree at least $N-1-N^\eta$ whose every vertex orbit has size at least $N^{1-\eta}$**, still with at most two equal-sized component types in the complement. The unknown offset may depend on the common degree as well as size. This strengthening uses a larger polynomial size bound.

Reject unequal edge counts first and assume $n\ge5$. Use the same apex construction, now with path positions $2$ and $3$. These have distinct orbits under reversal of the path on $n+1\ge6$ vertices. Both are interior positions, so changing the tag preserves the degree multiset. Write $J$ for a resulting connected graph. All graphs used in the comparison have the same order $h=2n+2$ and the same edge count $e$.

Choose the least odd $r\ge n+3$. A branch $D$ is obtained from $K_{r+2}$ by deleting the edges of a path on three vertices and a perfect matching on the remaining $r-1$ vertices. The path center $z$ has degree $r-1$ and all other vertices have degree $r$. The branch is connected since its minimum degree exceeds half its order, and every surviving edge lies on a triangle since its ends have a common neighbor by the same degree bound.

For each $v$ in $J$ attach $b_v=r-\deg_J(v)\ge2$ separate copies of $D$ by one edge each from $v$ to their respective centers $z$. The resulting $R(J)$ is connected and $r$-regular. The original vertices are precisely those incident with at least two bridges, even if $J$ had bridges. Thus isomorphism of the new graphs is equivalent to isomorphism of the old graphs. With $b=\sum b_v=rh-2e$, we have

$$
|V(R(J))|=h+(r+2)b,\qquad
a(R(J))=a(J)\,a(D)^b\prod_v b_v!.
$$

Indeed every base automorphism extends by matching the branches at corresponding vertices, and the kernel permutes branches at each vertex and acts independently inside each branch. The center is intrinsic. In particular the tag change preserves the whole order for a fixed input, and the new size $M=h+(r+2)b$ is common to both inputs.

Repeat the two comparisons using $R(J)$ for every component. The same ratio proof applies. For $N=2kM$ the complements are regular of degree $N-1-r$. Choose $k$ a sufficiently large fixed polynomial in $n$ to ensure both $2C N^{1-\varepsilon}<k/2$ and $2M\le N^\eta$, possible since $M=O(n^3)$. Then $r\le N^\eta$. Every vertex has at least $k=N/(2M)\ge N^{1-\eta}$ images by permuting its component copies. Both queries have identical degrees, so a degree-dependent offset also cancels. This proves the stronger equivalence.


### One comparison bit in place of scores

For any fixed $\eta>0$, $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$ is also equivalent to having a total unambiguous polynomial-time comparison bit for automorphism orders on the dense regular class just described, allowing **four** complement component types. The two graphs compared have equal order $N$ and degree. The bit need only identify the larger order when the ratio of larger to smaller exceeds $2^{C N^{1-\varepsilon}}$ for some fixed $C>0$, $0<\varepsilon<1$. It may be arbitrary otherwise.

Exact orders give the bit. Conversely use $n\ge9$ and four path positions $2,3,4,5$. Their reversal orbits are disjoint and all are interior. Keep positions $2,3$ for the preceding regular construction with $k=4l$. Before taking complements, add $l$ regularized copies of $G$ with position $4$ and $l$ with position $5$ to the first union. Add $2l$ regularized copies of $G$ with position $4$ to the second. These are new component types independent of the original two positions. As all their individual automorphism orders agree, the first-to-second order ratio is multiplied by $\binom{2l}{l}^{-1}$. As in Section 2 it is at most $2^{-l}$ on no instances and at least $2^{2l}$ on yes instances. Now $N=10lM$. Choose $l$ a sufficiently large polynomial in $n$ to ensure $l>C N^{1-\varepsilon}$ and $10M\le N^\eta$. Every vertex orbit has size at least $l$ by repeated components, and all the other restrictions follow as before. One invocation of the comparison bit therefore decides isomorphism.
