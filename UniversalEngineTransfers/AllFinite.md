# Every finite restriction retracts, even when the complete space encodes an arbitrary tree

Fix any $k\ge1$ and set $n=k+2$. For every countable family of trees $T_e\subseteq\mathbb N^{<\mathbb N}$ there is one countable zero-one matrix $C$ with designated identity blocks of size $n$. The number of zero entries in any row or column is bounded by a constant depending only on $k$.

Use the sublevel $Y_t=\{(p,q):p^\top Cq\le t\}$ on all probability laws in the $\ell^1$ topology. Let $D_e$ be the disjoint-support sphere of the designated block for $e$, homeomorphic to $S^k$. The following statements hold for the same matrix throughout $0\le t<1/n$.

1. **Every finite submatrix** containing the block has a sublevel retracting onto $D_e$.
2. The complete sublevel retracts onto $D_e$ exactly when $T_e$ has an infinite branch.
3. A uniformly continuous retraction exists exactly when $T_e$ has a branch with bounded entries. In this case a Lipschitz retraction exists.
4. The space of infinite branches is a continuous retract of the space of retractions. More precisely, one can continuously extract a branch from a retraction and continuously lift a branch to a retraction recovering that branch. Extraction depends only on homotopy class.

At $t\ge1/n$ no retraction exists, even on the designated block alone, by [the contraction of the identity block](Marked.md). The construction uses only integral linear equations and applies to the circle as well as to all higher spheres. In particular the finite odd-dimensional decision result in [Spectra.md](Spectra.md) coexists with arbitrary infinite tree tests under completion.

## Encoding a choice among infinitely many children by linear equations

Consider a single tree. Use the full tree on the alphabet $\mathbb N\times\{2,3\}$. For a node $v$ write $\bar v$ for the sequence obtained by deleting the second entry of each pair. Give each node an integer variable $x_v$ and two sequences $y_{v,j},z_{v,j}$ for $j\ge0$. Impose

$$
\begin{aligned}
x_v&=y_{v,0}+z_{v,0},\\
y_{v,j}&=x_{v(j,2)}+2y_{v,j+1},\\
z_{v,j}&=x_{v(j,3)}+3z_{v,j+1}.
\end{aligned}
$$

Here $v(j,b)$ denotes the child obtained by appending $(j,b)$. Also impose $x_v=0$ if $\bar v\notin T$. To handle an empty tree without a failed finite check, **omit this zero equation at the root**, even when the empty sequence is absent. The root variable is the distinguished degree, required to equal one.

If $x_v\ne0$ then some child has nonzero value. Otherwise $y_{v,0}$ would be divisible by all powers of two and $z_{v,0}$ by all powers of three. Choose the first nonzero child in the order of increasing $j$, then increasing second label. Iterating extracts a branch of $T$. Each finite output prefix inspects only finitely many coordinates at each given solution, so this extraction is continuous for the product of the discrete integer topologies.

Conversely, given a branch $(j_0,j_1,\ldots)$, start with $x_{\varnothing}=1$. At a node at depth $d$ of value $x$ put $j=j_d$. Choose integers $u,w$ with

$$
2^j u+3^j w=x.
$$

For $j=0$ take $(u,w)=(x,0)$. Otherwise choose $w$ in a fixed centered system of residues modulo $2^j$ solving $3^j w\equiv x\pmod{2^j}$, and solve for $u$. Put $u,w$ at the two children with index $j$, give all other children zero, and set

$$
y_{v,i}=2^{j-i}u,\qquad z_{v,i}=3^{j-i}w\quad(0\le i\le j)
$$

with later terms zero. At a zero node take all descendants zero. All nonzero descendants lie over prefixes of the original branch, and extraction recovers it. This is a continuous lift at the level of integer coordinates.

If $j_d\le M$ throughout, then $|x_v|\le3^M$ by induction. Indeed for $j\ge1$,

$$
|w|\le2^{j-1},\qquad |u|\le |x|/2^j+3^j/2\le3^M.
$$

All coordinates including the two sequences are bounded by $9^M$. Conversely, if all coordinates are bounded by $L\ge1$, and the first nonzero child at a nonzero node has index $j$, then $2^j\mid y_{v,0}$ and $3^j\mid z_{v,0}$. At least one is nonzero, so $2^j\le L$. The extracted branch is bounded.

Every finite subsystem admits a solution with root one, regardless of the tree. Choose $J$ larger than every listed recurrence index and beyond all listed tail coordinates at the root. Choose $2^J u+3^J w=1$. Use the displayed root formulas through $J$ and give all nonroot nodes and their sequences zero. The only missing recurrence equalities could occur at index $J$, which is absent from the finite list. This proves finite consistency even when there is no branch.

For many trees take separate copies of the system. When targeting one root set all other copies identically zero.

## Realizing the linear systems with bounded incidence

Use a tetrahedral boundary for each variable when $k=2$, and in general the boundary of an $(n-1)$-simplex. Choose a basepoint vertex on each. For each equation add a fresh vertex joined to the basepoints of the variables it uses. The resulting incidence graph on basepoints and equation vertices is a forest. Indeed, starting at a root variable the first equation leads to its two initial tail variables. Each recurrence then leads to one new child variable and the next tail variable. The zero equations are leaves. Connect the different root basepoints along a ray, giving a single tree of uniformly bounded valence. Finite stages can use finite connected subtrees including all variables of each retained equation, together with the corresponding spheres.

For each equation attach a $(k+1)$-cell along a map with the specified coefficients on the participating spheres. Use the short paths through that equation vertex. For $k=1$ this is a word of loops with the given exponents. For $k\ge2$ it is the sum of the based inclusions with the given coefficients. A map to $S^k$ with specified degrees on these spheres extends over that cell exactly when the linear combination vanishes. One direction follows by taking degrees along the attaching map. Conversely choose based representatives with constant connecting tree, and fill the resulting degree-zero sphere maps.

Use finite simplicial models by the join and cone construction of [Spectra.md](Spectra.md). The maps use only bounded coefficients and at most three spheres on a star. Choose one finite model for each type up to relabeling. Every variable is in only boundedly many equations. Thus the number of simplices through any vertex is bounded by a constant depending only on $k$. This remains true after subdivision relative to the disjoint original spheres, since the subdivision rule uses only faces of incident simplices of bounded size.

Call the resulting countable complex $K$. Every nonface contains either a nonface pair or all $n$ vertices of a retained sphere by the relative subdivision rule of [Marked.md](Marked.md). The matrix has a row per vertex and a column per nonempty simplex, and is zero for incidence. Hence every row and column has boundedly many zeros. Each variable has an identity block, using its sphere vertices and the facets indexed by the omitted vertex. The target for tree $e$ is the root block for that tree.

## Necessity in the matrix space

Any retraction gives integer degrees on the variable block spheres. They obey every equation. Indeed exhaust by finite constructions containing the target. On each finite piece the row complex for $0\le t<1/n$ is just that piece of $K$, by the small nonface bound and uniform mass on a nonface. The comparison on marks in [Spectra.md](Spectra.md) transfers the degrees to a map on the finite complex. This argument uses only a finite piece at a time. The extraction above therefore gives an infinite branch, continuously as a function of the retraction since degree on each compact marked sphere is locally constant.

A uniformly continuous retraction has bounded degrees on all variable blocks. After identical parametrizations these restrictions have a common modulus of continuity. They form a totally bounded family of maps between compact spheres by Arzelà–Ascoli, and sufficiently close maps are homotopic. Thus only finitely many degrees occur, and the extracted branch is bounded.

For any finite submatrix containing the target, enlarge to a finite construction containing its rows and columns. Finite consistency gives a map to the target sphere of degree one on the target. The comparison on pairs and homotopy extension give an actual retraction on that finite sublevel. Its restriction proves the assertion for the given submatrix.

## Lifting a branch to the complete sublevel

We give details because an unbounded sequence of degrees can produce maps on the union of finite pieces that fail to be continuous in a completion unless the comparison is controlled.

Use $c=1/n$, $\alpha=(1/2-c)/2>0$ and $d=Cq$. For each retained set $A$ of $n$ vertices set $u_i=c+\alpha(p_i-\bar p_A)$ where $\bar p_A$ is its mean row mass. Outside the retained sets use $u_i=1/2$. Let $w_i=[u_i-d_i]_+$. As in [Uniform.md](Uniform.md), all positive coordinates form a face, because $u_i\le1/2$ for every row and $\sum_{i\in A}u_i=1$. Every nonface pair has total conditional cost at least one and the same holds for each retained set.

If some outside row has $d_i<c$, then $\|w\|_1\ge1/2-c$. Otherwise the outside rows contribute nonpositively to the deficit $c-p^\top Cq$. On each retained set put $V=\sum_{i\in A}(p_i-\bar p_A)^2$. Subtracting the minimum row mass when estimating the sum against $u-d$ gives

$$
\sum_{i\in A}p_i(c-d_i)\le 2\sqrt V\sum_{i\in A}w_i-\alpha V
\le \alpha^{-1}\left(\sum_{i\in A}w_i\right)^2.
$$

Hence $H=w/\|w\|_1$ is defined on $Y_t$. The bounded face size and the coordinatewise Lipschitz estimates show it is Lipschitz there, just as in [Uniform.md](Uniform.md). Moreover $H$ takes a neighborhood of each point into a finite subcomplex. Indeed $w_i>0$ requires more than half the column mass to lie on columns incident with $i$. Choose finitely many columns holding more than half the mass. This remains true nearby, and every positive row must occur in one of those finite faces.

Given a branch, use its lifted integer solution to map the spheres in $K$ with the required degrees to $D_e$, send the tree to the basepoint, and choose fillings for each equation as above. Choose once for each local integer tuple a Lipschitz model on that finite piece. Such models exist by piecewise linear approximation relative to the prescribed piecewise linear maps on the incident spheres. On every finite subcomplex this map $f$ is continuous and depends only on finitely many integer coordinates. Consequently $fH$ is continuous even for an unbounded degree sequence. Every compact subset of $Y_t$ maps by $H$ into a finite subcomplex, so the dependence on the branch is continuous in the compact-open topology.

On each variable block sphere $H$ takes values in its own sphere of row laws. It includes every positive row in its support and hence is homotopic there to the row projection by linear interpolation. The target restriction of $fH$ is a fixed degree-one map independent of the branch. Correct it to the identity on a small ambient neighborhood of the target as in [Cost.md](Cost.md), using the formula with $n$ marked coordinates. This uses only the target sphere values of $f$ if the neighborhood is small enough, since columns of the target facets contain only target vertices. The correction is fixed independently of the branch and leaves all other blocks unchanged. This yields the claimed continuous lift to actual retractions.

For a bounded branch only finitely many local degree tuples occur. Their finitely many Lipschitz templates give a common bound on individual simplices. The normalized coordinatewise minimum argument of [Uniform.md](Uniform.md) gives a global Lipschitz bound on $|K|$ in the probability-coordinate metric. Composing with $H$ and using the same correction yields a Lipschitz retraction.

## Consequence for a fixed effective matrix

Take the list of all enumerators of forbidden finite prefixes of sequences of natural numbers. Use $T_e$ consisting of sequences having no forbidden prefix for enumerator $e$. The complement of each tree can be listed uniformly. Add a zero equation once when a disabled node is discovered, without repeating it. The templates, the subdivision and the growing incidence matrix can all be listed effectively, preserving earlier entries. This gives one effective matrix in each fixed sphere dimension.

The unrestricted retraction question on the designated blocks then expresses exactly existence of a sequence avoiding the listed prefixes. The uniformly continuous question expresses existence of such a bounded sequence. For a fixed bound this is equivalent, by compactness of the finite-alphabet product, to avoiding every finite initial list within that bound. The latter predicate therefore has the form $\exists M\,\forall j\,R(e,M,j)$ with decidable $R$. Conversely all predicates of that form occur by using trees that allow only constant sequences of value $M$ and exclude a value once a counterexample appears.
