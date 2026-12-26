# Transport of cyclic graph expressions with changing name actions

**Scope.** These are mathematical proofs. The running times use the projected graph and list comparison results in [C] as stated there. The finite-depth theorem, its sharp examples and the witness construction by composition are independent of those running-time estimates.

Ganz [G, Corollary 7.1] treats acyclic terms. The construction in [C, §13.1] uses their height ordering for transport. With cycles there need not be an ordering of the states compatible with the pointers. We instead bound how often the permitted movements between two states can change. The test concerns unfolded values, so it does not require preservation of the sharing pattern in the finite description.

## The model

Use left actions, with products applied rightmost first. Fix finite permutation groups $H,K$. In one occurrence of a state the incoming movement is $h\in H$. Choose a fresh $k\in K$ shared by that occurrence's entire graph. Write $L=H\times K$.

There are $s\ge1$ states. State $x$ carries a finite vertex-colored simple graph $F_x$. Each vertex $v$ has a static record $r_v$ in an $L$-set, a type $\tau_v$, an offset $a_v\in H$ and a pointer $i_v$ to a state. An empty record is a fixed point. Each type $\tau$ specifies a homomorphism $\phi_\tau:L\to H$. To compare $x$ to $y$, choose a color- and type-preserving isomorphism $f:F_x\to F_y$ and a single $k$. For every $w=f(v)$ require
$$
 (h,k)r_v=r_w,\qquad
 h_{vw}=a_w^{-1}\phi_{\tau_v}(h,k)a_v
$$
where $h_{vw}$ is the movement passed to the comparison of $i_v$ with $i_w$. The two choices $k,f$ can be made anew at each descendant occurrence. Empty graphs require no descendant choices.

Write $T_d(x,y)$ for all incoming movements allowing $d$ levels of comparison, with $T_0(x,y)=H$. Thus the test at depth $d+1$ requires each $h_{vw}\in T_d(i_v,i_w)$. Let $T_\infty$ require a coherent choice throughout the unfolding. The special case $K=1$, all offsets trivial and all maps the identity keeps one global name movement everywhere.

## 1. A finite-depth theorem

**Theorem 1.** Let $\ell(H)$ be the greatest number of strict subgroup inclusions in a chain in $H$. Put
$$
 D=s-1+s\ell(H)\ \le\ s-1+s\lfloor\log_2|H|\rfloor .
$$
Then $T_\infty=T_D$ on all pairs. Each nonempty entry is a coset of the source diagonal subgroup.

**Proof.** At every depth the arrows $h:x\to y$ have identities, inverses and composition. This holds at depth zero. In the induction step compose both graph maps and both local movements. For a matched triple $v,w,u$ the two child movements multiply to
$$
 (a_u^{-1}\phi_\tau(h',k')a_w)
 (a_w^{-1}\phi_\tau(h,k)a_v)
 =a_u^{-1}\phi_\tau(h'h,k'k)a_v.
$$
Inversion and identities follow by the same formula. In particular $G_d(x)=T_d(x,x)$ is a subgroup and any arrow $t:x\to y$ gives $T_d(x,y)=tG_d(x)$.

Truncation makes all tables descending. Nonempty entries define an equivalence relation on states. Its classes can split in at most $s-1$ rounds. In a strict round without splitting, some nonempty coset shrinks, so its source diagonal strictly shrinks by cardinality. Each state pays for at most $\ell(H)$ such rounds. A repeated table is fixed because the next table is a function of the present table. This proves stabilization by $D$, with the displayed upper estimate following from index at least two.

For every surviving triple $(x,y,h)$ choose one legal local witness using the stable table for the children. Iterating these choices gives coherent witnesses at all occurrences. Conversely any infinite witness truncates to every depth. $\square$

**Sharpness.** For every $s,m\ge1$ there is an example on edgeless graphs of size at most three whose last strict round is exactly $s-1+sm$. Take $H=C_2^m$ acting by independent flips on $m$ disjoint pairs, so $\ell(H)=m$, and take $K=1$. All offsets are trivial. Arrange $x_0,\ldots,x_{s-1}$ on a directed cycle. Each graph has one vertex of propagation color with constant record pointing to the next state. Use the identity homomorphism except on departure from $x_0$, where it cyclically rotates the bits by one position.

For $s\ge2$, give $x_0$ two extra vertices of another common color. Their records are the two distinct points in the first pair. Both have the same type with trivial homomorphism. Their respective children are $x_1,x_{2\bmod s}$. Thus a first-bit flip must swap the extras, and this swap is allowed precisely when their children compare under the identity at the preceding depth. The two children have identical unary prefixes until the nearer one reaches $x_0$, at distance $s-2$. They first differ at depth $s-1$ by the size of that graph. Hence the extra vertices impose no diagonal restriction until depth $s$ at $x_0$, and from then on require exactly that the current first bit vanish. A straight match always passes their child tests by identity.

Starting at $x_1$, the first visit to $x_0$ occurs after $s-1$ edges. Its first effective test is therefore at depth $2s-1$. Each additional $s$ levels tests one more rotated bit. The last independent condition appears at depth $2s-1+(m-1)s$. For $s=1$ simply put one point of the first pair as the propagation vertex's record on the rotating loop. It tests one new bit per level until depth $m$. $\square$

## 2. Compressed comparison and random access to witnesses

Assume both groups are given by generators on disjoint explicit domains, all orbits of size at most $b$. Supply homomorphisms by images of those generators, and static records by their full pair transporters, including same-side pairs, as in [C, Definition 2.1]. These are promised to describe actual actions. Let $N$ be total input length and $p$ the maximum of [C, equation (9)] over nonempty state graphs, or zero if none. One can also use the simpler upper bound $1+\max_x\operatorname{tw}(F_x)$ for nonempty graphs. Set
$$
 Q^*(z)=2^{(\log(3+z))^{O(1)}}N^{O(1)}.
$$

**Theorem 2.** The complete table, with one representative and generators for each nonempty coset, is computable deterministically in $Q^*(b+p)$. The number of admissible incoming movements is the order of the diagonal group in a nonempty entry. After this preprocessing, witnesses for any specified valid movement and any path of length $q$ can be read in $(q+1)N^{O(1)}$ time using polynomial-sized stored data.

**Proof.** At the next round a vertex pair of the same type requires, in addition to static comparison, membership in
$$
 \phi_\tau^{-1}\!\left(a_w T_d(i_v,i_w)a_v^{-1}\right).
$$
For a nonempty entry the translated set is a coset of a conjugate subgroup. Intersect its product with $L$ (in the order $L$ then translated set) with the graph subgroup of $\phi_\tau$ in $L\times H$ and project to $L$. The graph subgroup is generated by paired generators and their images. All product factors act on separate copies with orbits bounded by $b$, so [C, §3.1] handles these intersections and the static intersection.

These are valid abstract records. In detail, any table of arrows with the three laws in Theorem 1 can be realized by taking a base state $o$ per class and an arrow $u_i:o\to i$. Represent $i$ by $u_iG_d(o)$ in the tagged left coset set for that class. The transporter from $i$ to $j$ is exactly $u_jG_d(o)u_i^{-1}$. Act on the offset record $a_v u_{i_v}G_d(o)$ through $\phi_\tau$, keeping the type and static record. This realizes precisely the preceding tests without enumerating the coset set.

Apply [C, Lemma 12.1] under $L$ and project the resulting coset to $H$. This existentially removes one shared local choice. Empty graphs can be compared directly. Each of polynomially many rounds uses polynomially many calls, since $\log |H|$ is polynomial in the degree of the given action. Compress generators after each operation by standard permutation-group stabilizer chains. Each round uses only the original graphs and a polynomial-sized table, giving the asserted bound.

For the access claim, store one lift $(t,k,f)$ for a representative of each nonempty entry and lifts of generators of each diagonal group. At stability these triples compose and invert by Theorem 1. To find a lift for a specified $h$, first lift $h$ through the projected group coset to a pair $(h,k)$ using a stabilizer chain on the first domain. To recover $f$, individualize corresponding vertices greedily, retaining a choice whenever the projected comparison under $L$ still contains this pair. Fresh matched colors enforce all prior choices. The uncolored graph is unchanged and a completion always exists. This adds only polynomially many calls.

For a query $h=tg$, sift $g$ using a stabilizer chain of the source diagonal, tracking lifts of transversal elements by the same products in the local group and graph permutations. These can be stored as explicit permutations by running the chain on the lifted generators with the incoming domain first, stopping when this domain is fixed. The remaining kernel is unnecessary. Multiply the obtained lift by the representative lift on the left. This gives a legal map and the next movement along the requested branch. Fixing the transversals makes the choices consistent across queries. $\square$

## 3. Rational subspaces as recursive records

**Theorem 3.** Replace a pointer by a rational matrix whose columns are indexed by the states, allowing arbitrary row counts, dependent rows and signed entries. The same depth bound and full incoming-coset computation hold for the following semantics.

At depth $d$ use the tagged coset representation above, writing $e_i$ for the point representing state $i$ in the union $X_d$ of its classes' full coset sets. Each row $c$ denotes the vector
$$
 \sum_i c_i\,\mathbf e_{e_i}\in\mathbb Q^{X_d}
$$
in the standard coordinate basis. Thus coincident coordinates add. The vertex value is the span of its rows, translated by $a_v$. Under $(h,k)$ compare these values by the permutation $\phi_\tau(h,k)$ of coordinates. Keep the static and graph requirements. Infinite equivalence means agreement at every finite depth under the same incoming movement. This is a subspace semantics, with no prescribed matching of individual rows.

**Proof.** The coordinate model is intrinsic. Equivalently $X_d$ consists of classes of pairs $(g,i)$ under
$$
 (g,i)\sim(g',j)\quad\Longleftrightarrow\quad (g')^{-1}g\in T_d(i,j).
$$
The action is left multiplication and $e_i=[1,i]$. The next table has the three arrow laws because comparison is equality under an action followed by existential local projection. Descent starts with the universal table. When $T_d\subseteq T_{d-1}$ the map $[g,i]_d\mapsto[g,i]_{d-1}$ is well defined and equivariant. Its linear extension adds coefficients over fibers, sending each fine row span onto the corresponding coarse span. Thus every successful comparison remains successful one level lower. Theorem 1's chain argument now applies. The original pointer is recovered by a single unit row.

To implement the test, aggregate columns at equal coordinates using identity memberships. Take a full-row-rank basis $B$ and form the orthogonal projection
$$
 P=B^\mathsf T(BB^\mathsf T)^{-1}B
$$
with zero projection for the zero space. This uniquely determines the space by its image, commutes with coordinate permutations by conjugation and extends by zeros to all unused coordinates. Only the at most $s$ represented coordinates need be processed. Exact rational bit lengths are polynomial by clearing denominators and bounding minors, taking basis rows from the aggregated matrix.

Represent each nonzero entry by its exact rational color and ordered pair of offset coordinates. The transporter of a pair is obtained by intersecting the two coordinate transporter cosets as in Theorem 2. Transport of the unordered list of entries is exactly transport of the projection, since the ambient map permutes all coordinate pairs bijectively. Apply [C, Theorem 3.1] to these lists, including same-side comparisons, then [C, Lemma 12.1] to the graphs. This gives the stated time without materializing any full coordinate orbit. $\square$

## References

- [G] David Ganz, [Deterministic Graph Canonization in $n^{O(\log h)}$ Time for Graphs Excluding a Topological $K_h$](https://hexagonmath.org/pdf/2612.06960v1), Corollary 7.1.
- [C] [Graph isomorphism parameterized by rank-width, treewidth and leafage](https://hexagonmath.org/pdf/2612.07401v1), contributed by Radu Curticapean without a claim of authorship, Definition 2.1, §3.1, Theorem 3.1, equation (9), Lemmas 12.1 and 13.1.
- For general background on refinement, see [Fast Coalgebraic Bisimilarity Minimization](https://julesjacobs.com/papers/boa/). The complexity estimates here concern compressed permutation-coset data.
