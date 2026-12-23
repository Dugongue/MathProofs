# When does the shape of a problem determine its answer?

Let $X_i$ be the region in which requirement $i$ holds. The problem is to find a point common to them all. Suppose we know the shapes of the regions cut out by small groups of requirements and how these regions fit together. How much of the answer is already forced?

**In dimension $d$, groups of at most $d+1$ requirements suffice to decide existence.** Here shape means a diagram of chains including the ambient space, known up to compatible changes inducing homology isomorphisms. We do not assume convexity, connectedness or acyclicity of the regions. The input need not supply coordinates of their points. It does need to retain more than the homology groups and the maps between those groups.

There are three distinct measures of difficulty in these proofs.

| Problem | Information charged | Exact conclusion |
|---|---|---|
| Intersecting subcomplexes | Number and size of local observations | The degree $j$ threshold is $d+1-j$. At that threshold every allowed observation can be indispensable. |
| [Transport around loops](Transport.md) | Shortest list of loops certifying impossibility | Requiring $s$ loops costs at least $2(2^s-1)$ states for $s\ge 3$, with a different law at two. |
| [Choosing a response](Adaptivity.md) | Binary observations along the worst branch | For every fixed family of sufficient views, all adaptive depths in an exact interval occur, even with the same costs under repetition. |

These are information and certificate costs. They do not measure the time to derive the local data from a short description, or the length of proofs in an arbitrary axiom system.

## 1. Sharp reconstruction from local shape

Let $U$ be a finite simplicial complex of dimension at most $d$. Let $X_i$ for $i\in[n]$ be subcomplexes and write

$$
X_I=\bigcap_{i\in I} X_i,\qquad X_\varnothing=U.
$$

Use ordinary simplicial chains over the integers, including zero chains and with the zero complex for the empty space. An observation of arity $k$ gives the diagram $C_*(X_I)$ for $|I|\le k$, with all inclusion maps for reverse inclusion of indices. We identify diagrams related by a zigzag of natural chain maps inducing homology isomorphisms at every object. Thus a single compatible replacement is made across the data. The ambient object is included.

**Theorem 1.** For $0\le j\le d$, put $k=d+1-j$. The observations determine $H_m(X_S)$ for every $S\subseteq[n]$ and $m\ge j$, including all maps obtained by dropping conditions. In particular, take $j=0$. The common solution set is nonempty exactly when the group in degree zero recovered below is nonzero. Its rank is the number of connected components.

The conclusion also holds with coefficients in any field. The threshold is sharp when $n>k$. A proof of necessity, including adaptive observation costs, follows in Section 3.

### The object to build from the observations

For a desired set $S$, take all $I\subseteq S$ of size at most $k$, including the empty set. For every strictly decreasing flag form a summand
$$
B^p_q(S)=
\bigoplus_{I_0\supsetneq\cdots\supsetneq I_p}
C_q(X_{I_p}).
$$

The horizontal coboundary $\delta$ takes the alternating sum over omissions in a flag. For the last omission apply the given inclusion from the previous last object into the new last object. In detail, on a flag of length $p+2$ its value is

$$
\sum_{a=0}^{p}(-1)^a c_{I_0,\ldots,\widehat I_a,\ldots,I_{p+1}}
+(-1)^{p+1}\iota_{I_p,I_{p+1}}c_{I_0,\ldots,I_p}.
$$

Use degree $q-p$ and differential $\partial+(-1)^q\delta$. Commutativity of inclusions with boundaries and the alternating signs give a chain complex $D_k(S)$. The formula for recovery is

$$
H_m(X_S)\ \cong\ H_m(D_k(S))\qquad(m\ge d+1-k).
$$

The right side uses only the observations. In particular the solvability test asks whether there is a degree-zero cycle there that is not a boundary. This can be asked over the rationals. For $S'\subseteq S$ simply discard flags not lying in $S'$. The construction respects the stated equivalence of diagrams. Filter by flag degree and take vertical homology first. An objectwise homology isomorphism gives an isomorphism on every column at that stage and therefore on total homology, since there are finitely many columns.

### Why the formula works

For the proof only, insert $C_*(X_S)$ diagonally in column zero by the inclusions. This is an injective chain map because the empty index is present. We will bound the homology of its quotient.

At fixed $q$, separate the horizontal complex by oriented $q$-simplices $\sigma$ of $U$, choosing one orientation for each simplex. Let $T$ be the set of requirements in $S$ failing on $\sigma$, meaning $\sigma$ is not a simplex of $X_i$. The order complex $P$ of all allowed indices consists of flags and is a cone at the empty index. Write $P_T$ for the order complex on indices meeting $T$. A flag contributes $\sigma$ exactly when its last and smallest index misses $T$. Equivalently the flag is outside $P_T$. The horizontal summand is therefore the relative cochain complex of $(P,P_T)$.

If $T$ is empty the horizontal cohomology consists of one diagonal copy in degree zero. It is precisely what we removed. Otherwise the order map $I\mapsto I\cap T$ retracts the poset defining $P_T$ onto the nonempty subsets of $T$ of size at most $k$. It is pointwise below the identity for ordinary inclusion, so induces a homotopy equivalence by the usual prism homotopy for comparable order maps. Its image realizes the barycentric subdivision of the $(k-1)$-skeleton of a simplex on $T$.

The reduced cohomology of this skeleton is concentrated in degree $k-1$, and vanishes entirely if $|T|\le k$. Indeed below degree $k-1$ the augmented cochains agree with those of the full simplex through the next coboundary. Since $P$ is contractible, the only possible relative cohomology is in degree $p=k$.

After removing the diagonal, horizontal cohomology thus occupies just one column. Its total degrees are at most $d-k$. Taking horizontal cohomology first in the finite double complex gives the same upper bound on the quotient homology. The long exact sequence proves the formula, naturally in $S$.

The proof gives a refinement. If every simplex failing more than $k$ tests in $S$ has dimension at most $b$, the error has degrees at most $b-k$. Large cells that already satisfy nearly all requirements do not increase this bound.

### A direct solvability certificate

Set $k=d+1$ and take rational coefficients. There is a common solution if and only if the following fillings exist on the observed part of the diagram.

* At each observed index $I$, choose a signed zero-chain $c_I$ of total weight one in $X_I$.
* For each flag $I_0\supsetneq\cdots\supsetneq I_p$ choose a $p$-chain in $X_{I_p}$ whose boundary is the alternating sum of the chains on the flags obtained by deleting one index, with the last term transported by inclusion.

For $p=1$ this asks for a chain joining the two zero-chains in the more relaxed region. For $p=2$ it fills the resulting triangular circuit. In degree $d+1$ the chosen chain must be zero, so its prescribed boundary must vanish exactly.

A common vertex supplies all zero-chains and all higher chains may be zero. Conversely write $c_p$ for the entire family of $p$-chains. The equations are $\partial c_p=\delta c_{p-1}$. Put $a_0=1$ and $a_p=(-1)^p a_{p-1}$. Then the sum of $a_p c_p$ is a degree-zero cycle in $D_k([n])$. Its component at the empty index has augmentation one, which is impossible for a boundary since that component of a boundary is an ordinary chain boundary. Theorem 1 now forces a common solution.

There is also an explicit certificate of impossibility. Let $L:D_k([n])_0\to D_k([n])_{-1}$ be the differential, and let $u$ read total weight at the empty index. Infeasibility is equivalent to the existence of a rational linear functional $w$ with

$$
u=wL.
$$

Indeed a common vertex gives a cycle on which $u=1$. If there is no solution, degree-zero homology vanishes, so $u$ kills the kernel of $L$. It then factors through the image of $L$, and extending from that subspace gives $w$. This uses only the observed boundary and inclusion maps. The fillings can be signed. They certify existence without necessarily selecting a point of the unknown full intersection.

### Arbitrary collections of observations

There is also a sufficient test for a collection $\mathcal A$ of observed subsets with no size symmetry. Include the empty index. For each nonempty $T\subseteq[n]$ form the order complex on the members of $\mathcal A$ meeting $T$. If all these complexes are nonempty and have vanishing reduced cohomology through degree $d-j-1$, the observed diagram recovers $H_m(X_{[n]})$ for $m\ge j$. Indeed the same relative cochain argument leaves possible errors only at $p\ge d-j+1$. The test uses the arrangement of the observations alone. For $d=j$ only nonemptiness is required.

## 2. What information is doing the work?

**A simple sufficient condition.** If the ambient space and every intersection of up to $d+1$ tests are nonempty and have zero reduced integral homology, every larger intersection is also nonempty and has zero reduced integral homology. Augmentation to the constant chains of a point gives a natural equivalence on the observed diagram. Apply Theorem 1 to compare with the constant family of points.

**The individual shapes and all their homology arrows can still miss the answer.** In a filled triangle take the boundary as the first test and the three closed triangles from its center to its edges as the others. Subdivide at the center. The three smaller triangles meet at the center, which fails the first test. Now keep the boundary and replace the three small triangles by copies of one boundary vertex. The full intersection becomes that vertex.

Every proper intersection except the boundary alone is nonempty and contractible in both examples. All maps of proper intersections agree up to homotopy after identifying the individual spaces, since the boundary is connected and the only noncontractible object is that boundary. Even the diagram in the ordinary homotopy category is the same. In the first family the three boundary edges form a circuit around the center. In the second they have collapsed to one point. A compatible chain comparison of the whole proper diagram would detect this difference by Theorem 1.

In every dimension $d\ge 2$ the same example uses the boundary of a $d$-simplex and the cones from its center to the facets. Replacing the cones by a single boundary vertex again preserves the proper diagram in the homotopy category and changes feasibility.

## 3. How much of this information is necessary?

An observer chooses subsets one at a time. The reply is the equivalence class of the entire diagram on the indices chosen so far, including the ambient space and every arrow between observed indices. The observer can adapt to earlier replies. A request for one index does not automatically include its proper subsets. This convention matters because literal subcomplexes with shared vertex names would reveal the intersection directly from singleton tests.

**Theorem 2.** Suppose $n>k=d+1-j$. With queries of size at most $k$, determining $H_j(X_{[n]})$ in the worst case requires all

$$
\sum_{t=1}^{k}\binom nt
$$

nonempty indices. This holds for feasibility alone when $j=0$. With any nonnegative prices on the individual queries the exact worst-case cost is their sum. The same lower bound on that sum multiplied by $1-2\varepsilon$ is sharp for worst-case expected cost of randomized feasibility decisions with error at most $\varepsilon\le 1/2$ on every input.

### One adversary for all missing indices

First let $j<d$. Let $Z$ be a sphere $S^j$ for $j>0$ and one point for $j=0$. Take a constant family with every test equal to a copy of $Z$ in a contractible $d$-ball. We will vary the problem separately for every nonempty omitted index $T$, of size $t\le k$.

Put $\ell=k-t$. For $\ell>0$ let

$$
B=\partial\Delta^\ell * \Delta^{t-1}.
$$

This is a $(k-1)$-ball, since joining with a simplex is iterated coning. For $\ell=0$ take just $\Delta^{t-1}$. Work in a copy of $Z\times B$ in a $d$-ball. Such a copy exists since $j+k-1=d$. For $j>0$ use a polyhedral shell around a $j$-sphere in dimension $j+1$ times a cube of dimension $d-j-1$. Products and all the subspaces below admit a common finite subdivision, for instance by triangulating the product cells compatibly.

Each label of $T$ deletes a different vertex of $\Delta^{t-1}$, meaning that its test is the product of $Z$ with the induced subcomplex avoiding that vertex. For $\ell>0$ each outside label deletes one boundary vertex of $\partial\Delta^\ell$, using all $\ell+1$ choices. There are enough outside labels since $n>k$. For $\ell=0$ each outside test is $Z\times B$.

The full intersection is empty. Yet every nonempty observed index $I\ne T$ of size at most $k$ gives $Z$ times a nonempty contractible factor.

* If $I$ omits at least one member of $T$, a simplex vertex remains and is a cone point.
* If $I$ strictly contains $T$, it contains between one and $\ell$ outside labels. The remaining boundary vertices span a nonempty simplex.

The projections to $Z$ commute with every inclusion. Use ordered simplicial product triangulations so that these are simplicial projections. Equivalently take singular chains of all the spaces with their continuous projections, using the natural homology isomorphisms from ordered simplicial chains into singular chains. At the empty index collapse the ambient ball to a point and use the constant arrow $Z\to *$. The same comparison works for the constant family. Consequently the diagrams on **all** allowed indices except $T$ are equivalent, while their answers differ.

For $j=d$, $k=1$. Use a common ambient $S^d$, take every test equal to it, and replace just the omitted singleton test by the empty set. This works also in dimension zero.

On the constant family's transcript every $T$ must therefore be requested. This proves the deterministic claims and rules out smaller arity. For randomized feasibility, couple the constant instance and the alternative for $T$ with the same randomness. Their answers must differ with probability at least $1-2\varepsilon$. Until $T$ is queried their transcripts agree. Thus the probability of requesting each $T$ on the constant instance is at least $1-2\varepsilon$. Sum the prices with these probabilities. Equality is attained by buying the full diagram with probability $1-2\varepsilon$ and otherwise guessing a fair bit.

### If observations arrive in packages

Continue to assume $n>k$. Suppose instead that buying $B\subseteq[n]$ reveals all indices contained in $B$, even when $|B|>k$, with all comparisons among indices revealed so far. For any finite menu of packages with nonnegative prices, the exact deterministic worst-case cost is the minimum price of packages covering every $k$-subset by containment. If no cover exists, universal recovery is impossible.

Indeed a cover supplies every index needed in Theorem 1. Conversely, take any uncovered $k$-subset $T$. In the preceding construction $\ell=0$. Every index of **any size** missing a member of $T$ has the same comparison with the constant instance. Thus the packages bought on the constant transcript must cover every $T$. The singleton construction proves the case $j=d$ as well. For example, if every package of size $b$ is allowed at unit cost, $k\le b\le n$, the difficulty is exactly the covering design number $C(n,b,k)$.

## 4. Relation to earlier methods

The flag construction is a finite homotopy limit model. For the general method see [Dan Petersen, *Cohomology of generalized configuration spaces*, Sections 4.10–4.14](https://arxiv.org/abs/1807.07293). For a different observation model in which component counts and acyclicity control Helly numbers, see [Colin de Verdière, Ginot and Goaoc, *Helly numbers of acyclic families*](https://arxiv.org/abs/1101.6006). Here the dimension bound controls the coherent data needed, even when individual intersections have unrestricted homology within that dimension.
