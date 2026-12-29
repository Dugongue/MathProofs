# Maximum orbits and graph isomorphism with both automorphism groups given

We give an equivalence for unambiguous verification, a deterministic search reduction and a restricted descent to rigid graphs. The main distinction is between being given the **full** groups and being given subgroups of unknown completeness. A largest-orbit argument guarantees a decisive comparison with both groups full, even when some other comparisons have incorrect group data.

## The problems

Write GI and GNI for graph isomorphism and nonisomorphism. In the following predicates, groups are represented by generators.

* **Full** is the total predicate $H=\operatorname{Aut}(X)$.
* **Given** asks for $X\not\cong Y$ under the promise that the two supplied groups are exactly $\operatorname{Aut}(X)$ and $\operatorname{Aut}(Y)$.
* **Marked** is the following restricted promise problem. We are given a connected simple graph $Z$ of diameter at most three, a subgroup $H\le G=\operatorname{Aut}(Z)$ of index at most two, and points $u,v$ on the only two largest $H$-orbits, one on each. Those orbits have equal size. We are promised
  $$
  H_u=H_v=G_u=G_v,\qquad
  G\ne H\ \Longrightarrow\ \text{some involution of }G\text{ interchanges }u,v.
  $$
  The question is whether $G=H$.

For a promise problem in a verifier class we require the stated acceptance behavior only on promised inputs. In particular unambiguity means one accepting word on promised yes instances and none on promised no instances. Machines and certificate lengths have polynomial bounds throughout.

**Main theorem.** For each $\mathcal C\in\{\mathsf P,\mathsf{NP},\mathsf{UP}\}$ the following four assertions are equivalent, using the promise interpretation in the last two.

1. GNI belongs to $\mathcal C$.
2. Full belongs to $\mathcal C$.
3. Given belongs to $\mathcal C$.
4. Marked belongs to $\mathcal C$.

For $\mathsf P$ this is equivalent to GI in polynomial time, including construction of full automorphism groups. For $\mathsf{NP}$ it is equivalent to $\mathrm{GI}\in\mathsf{NP}\cap\mathsf{coNP}$. For $\mathsf{UP}$ it is equivalent to $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$. The last statement concerns both sides of GI. We do not infer any converse from membership in UP alone.

The complements of Given and Marked already have unambiguous verifiers under their promises. For Given, guess an isomorphism and check it is least in its coset modulo the supplied source group. For Marked, all elements outside $H$ in $G$ form a single coset when they exist. Guess one, check its action and nonmembership in $H$, and again verify coset minimality.

We use [polynomial-time permutation group algorithms](https://ecommons.cornell.edu/entities/publication/f360d936-ad6c-47ab-8ceb-105c662e23d0). In a coset $aH$ one can minimize the next point image by an orbit computation and continue in the remaining point stabilizer. A canonical group code records at each level of the pointwise stabilizer chain in the fixed vertex order the least permutation taking the next vertex to each possible image, in order. These entries generate by successive removal of images. Recomputing the code from the generated group checks its uniqueness. See also [Arvind and Kurur](https://eccc.weizmann.ac.il/report/2002/037/) for coset minimization in unambiguous graph queries. Use unique lengths, field order and padding throughout.

Vertex colors and ordered pins are harmless. Encode colors by attaching three pendant paths of distinct lengths $1,2,3+i$ to each original vertex of color $i\ge0$, with polynomially bounded color indices. The old vertices are exactly those of degree at least three, and every color-preserving isomorphism extends uniquely. Thus full groups extend by explicitly known generator actions. Additional ordered pins are extra colors combined with the existing colors. All uncolored assertions below can use this encoding.

## A single change of markers

Marked reduces to Given by comparing the two rooted versions of $Z$. Both supplied stabilizers are $H_u$. Since the two points are in different $H$-orbits, equality $G=H$ is equivalent to nonisomorphism under the promise.

Conversely take an instance of Given with graphs of equal order $n\ge1$ and full groups $A,B$. Unequal sizes and empty graphs are decided directly. Work with disjoint copies. Take $t>\max\{2,n\}$ and add two cliques $U,V$ of size $t$ linked by a perfect matching. Join every point of $U$ to every vertex of $X$ and every point of $V$ to every vertex of $Y$. No other edges are added. This graph $Z$ has diameter at most three.

The clique vertices have degree $t+n$, strictly exceeding the old degrees. Among them the two cliques are the only cliques of size $t$, since any clique crossing the matching has at most two vertices. An automorphism either retains both or swaps them. The retaining subgroup is exactly

$$
 H=A\times B\times S_t
$$

with the last factor acting simultaneously on matching indices. It has precisely two largest orbits $U,V$. Take matched endpoints $u,v$. Their stabilizers in the full group both equal the subgroup of $H$ fixing their common index. A swap exists precisely when $X\cong Y$, and in that case use an isomorphism and its inverse, interchanging corresponding clique vertices, to obtain an involution. Thus all promises hold and the answer is preserved. The case of one graph with two marked vertices retains the difficulty of Given.

## The maximum-orbit test

Given $X,H$, first verify $H\le G=\operatorname{Aut}(X)$ by testing generators. Starting with no pins, let $H_i$ and $G_i$ fix the first $i$ pins pointwise. Only $H_i$ is supplied by the construction. Pick the next pin $x$ in a largest $H_i$-orbit on the unpinned points, resolving ties by the input order. Put $s=|H_i x|$.

For every $y$ outside $H_i x$ on another unpinned $H_i$-orbit of size $s$, ask Given on the following pair.

* The source is $X$ with the first $i$ pins and then $x$. Supply $(H_i)_x$.
* The target is $X$ with the first $i$ pins and then $y$. Supply $(H_i)_y$.

Continue until every point is pinned. The list of at most $n^2$ questions depends only on the input. One may also take only the first $y$ in each such orbit.

**Lemma.** If $H=G$, every question is a promised yes instance. If $H<G$, at least one question is a promised no instance.

**Proof.** The first assertion is immediate. For the second take the last $i$ with $H_i<G_i$. The next stabilizers agree, since the final ones are trivial. Thus $(H_i)_x=(G_i)_x$. Orbit-stabilizer gives $G_i x$ strictly larger than $H_i x$. For $y\in G_i x\setminus H_i x$ we have

$$
 |(H_i)_y|\le |(G_i)_y|=|(G_i)_x|=|(H_i)_x|.
$$

Consequently $|H_i y|\ge s$. Maximality forces equality and then $(H_i)_y=(G_i)_y$. Thus both supplied groups are full and the rooted graphs are isomorphic. This holds for every point of that $H_i$-orbit. The lemma follows.

The maximum matters. Without it a real image $y$ could have a larger candidate orbit, leaving the supplied stabilizer at $y$ too small.

Taking the conjunction of all answers reduces Full to Given. This need not be a smart reduction in the sense of [Allender, Grochow, van Melkebeek, Moore and Morgan](https://pages.cs.wisc.edu/~dieter/Papers/gi-mktp-note.pdf). On a false candidate some questions can be outside the promise. The promised no instance still forces rejection, independently of every other answer. On a true candidate **all** questions are promised yes instances, so concatenating a unique accepting word for each preserves unambiguity. Ordinary NP verification works for the same reason. GNI directly solves Given by ignoring the supplied groups.

## Returning to unrestricted comparisons

Take the same two-clique construction for $X,Y$ without knowing $A,B$. A graph automorphism group of the whole graph decides the comparison by the orbit of one marked point. If Full is in NP, guess this whole group and its Full certificate, testing the orbit for nonisomorphism. If Full is in UP, guess only its canonical code and the unique certificate. The orbit test can then be used for either answer. This proves the nondeterministic equivalences.

For deterministic polynomial time the group itself must be found. Suppose Given has a deterministic polynomial-time algorithm with arbitrary output outside its promise. On promised pairs it also finds an isomorphism when one exists. Indeed try further source and target pins one at a time, updating both supplied groups by point stabilizers. All such groups remain full when the starting groups were full. For any attempted search check the final map directly, treating failure as no map.

Start the search for $\operatorname{Aut}(X)$ with $H=1$. Form the maximum-orbit questions for $H$ and attempt to find a rooted isomorphism for each. If a verified map is found, adjoin it to $H$ and restart. It fixes the earlier pins and takes $x$ outside its $H_i$-orbit, so the subgroup grows strictly. If no map is found, the lemma forces $H=G$. This procedure is unaffected by arbitrary answers on unpromised pairs, since only verified maps can enlarge the group and a genuine missing group forces a successful promised search. At most $\log_2(n!)$ enlargements occur. This yields full groups, hence GI and GNI, in polynomial time. A polynomial algorithm for Full suffices too, since it answers Marked and thereby Given. This completes the proof of the main theorem.

The deterministic search also shows that a bounded-error polynomial algorithm for Given would give a one-sided randomized polynomial algorithm for GI. Run the construction on the two-clique graph, accepting only upon an actual orbit crossing. Amplify the decision subroutine so the sum of error bounds over the polynomial number of queries is below $1/3$, using fresh random bits on adaptive queries. Conditional on the previous history, the bound is needed only for questions within the promise. With no error on those questions the growth proof applies, and even on errors the verified subgroup cannot produce a false crossing.

## A descent to rigid comparisons

A graph is rigid if its automorphism group is trivial. Suppose now that we can verify **rigidity** in UP. This is a hypothesis about one graph. It is equivalent to Given restricted to two rigid graphs being in promise-UP. In one direction take the disjoint union of the two graphs with a new root on each side adjacent to all old vertices of its side, the two roots a common new color. If both inputs are rigid, this union is rigid precisely for nonisomorphic inputs. In the other direction apply the maximum-orbit lemma to $H=1$. All decisive promised pairs then have trivial groups. The same equivalence holds in P and NP.

We next describe a total restriction of Full that follows from this single hypothesis. Fix an integer $d\ge0$ and a polynomial $p\ge1$. For a given permutation group $A$ on an ordered domain, define the following family of extra colorings, called frames here.

* If $A$ has a base of size at most $d$, take all ordered tuples of minimum base length as extra pins. A base is a tuple with trivial pointwise stabilizer. This ends the construction.
* Otherwise mark one point in **every** nonsingleton orbit of $A$ with a common fresh color for this stage. Continue with the stabilizer of that marking, retaining all earlier marks. Use every possible such choice.

The marked points become individually fixed since the group at that step preserves each of its own orbits. At least one point becomes newly fixed in every nonterminal step, so the depth is at most the domain size. The frames have trivial stabilizer in $A$. They are transported bijectively by every conjugacy from $A$ to another permutation group. A frame retains its sequence of marks and terminal pins, with colors added as extra labels.

Write $f_d(A)$ for the number of $A$-orbits on these frames. Whether $f_d(A)\le p(n)$ is deterministically testable in polynomial time, and when the bound holds we obtain one frame per orbit. To see this, enumerate terminal base tuples by trying the at most $n^d$ tuples of a specified length and determining the first successful length. At a terminal node take one representative per stabilizer orbit on these tuples. At a marking node process the group's nonsingleton orbits in any fixed order. Having chosen points in the preceding orbits, take one representative per orbit of their point stabilizer in the next set, and continue recursively. The marking is unordered within that stage, but every chosen point lies in its own specified group orbit, so this traversal gives exactly one representative per orbit of markings. Each representative is continued modulo its stabilizer. The result has one leaf per frame orbit. There are no dead ends. Traversal stopped after $p(n)+1$ leaves costs polynomial time, since each node has polynomial work and the depths including partial markings are polynomial.

For a pair in Given with frame counts bounded by $p(n)$ choose one source frame deterministically and use **every** target frame representative. A genuine isomorphism transports the source frame to a frame and can then be postcomposed by a target automorphism to reach its representative. Conversely forgetting colors takes each successful comparison to an original isomorphism. Both framed graphs are rigid, since the groups were exact. This gives a conjunction of polynomially many rigid nonisomorphism tests for Given. If the frame counts differ, or the frame shapes are incompatible, one may also use the corresponding deterministic rejection of isomorphism.

Now let the coverage condition on $H$ require $f_d\le p(n)$ for $H$ itself and for every supplied stabilizer on either side in the maximum-orbit test for $H$. Use the original domain before encoding colors. This is a polynomial-time condition on $H$ alone.

**Frame theorem.** For each $\mathcal C\in\{\mathsf P,\mathsf{NP},\mathsf{UP}\}$, rigidity in $\mathcal C$ is equivalent to the following total predicate being in $\mathcal C$

$$
 H=\operatorname{Aut}(X) \quad\text{and}\quad H\text{ satisfies coverage}.
$$

Indeed check coverage and use the frame construction for every question of the maximum-orbit test. For the true group the required rigid negative answers are all on promised instances. For a wrong group that passes coverage, a decisive comparison has full groups and is isomorphic, so at least one of the rigid negative tests fails. The reverse implication takes $H=1$, which has one frame as do its point stabilizers.

Under the UP hypothesis this gives a total language in UP of isomorphic pairs with covered source, by guessing its canonical group and the least isomorphism. It also gives a total language in UP of nonisomorphic pairs with both groups covered, using the two verified groups and their frames. For the NP hypothesis the analogous nonisomorphism predicate is in NP.

For the deterministic analogue, assume rigidity is in P. On graphs for which **every pointwise stabilizer** in the full group, including the group itself, has frame count at most $p(n)$, the group construction above runs in polynomial time with just rigid comparisons. Skip a question if either frame bound fails. A decisive promised question cannot be skipped, since its two supplied groups are actual pointwise stabilizers. To obtain maps use the search on framed rigid graphs, where further pinning preserves rigidity. This also gives comparison on two such inputs using the verified groups and frames.

Groups with a base of size at most $d$ qualify with $p(n)=(n+1)^d$ since this base also works for every subgroup. A different example uses a direct product of independent transitive actions on disjoint sets, each either the full symmetric action or a regular action of any finite group. For $d=0$ every pointwise stabilizer has one frame orbit. Each stage marks one point of each still moving factor, all choices are equivalent, and point stabilizers retain the same form. The number of factors and minimum base size can be unbounded. For larger fixed $d$ the same argument works until the terminal base step, which costs at most $(n+1)^d$ representatives.

The frame bound is substantive. For $d=0$ a group of order two simultaneously interchanging the two vertices of each of $m$ pairs has $2^{m-1}$ frame orbits. A single pin would suffice for this example when $d=1$, but taking many independent groups of this kind can defeat any fixed terminal base bound. The maximum-orbit equivalences above are unrestricted. This particular descent from those equivalences to rigidity uses the additional frame bound and does not settle GI in UP.
