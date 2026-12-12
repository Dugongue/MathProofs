# One smooth projective correspondence, true arithmetic and infinite towers

## 1. The geometric questions

Let $S$ be a smooth projective surface, $E$ an elliptic curve, $V=S\times E$, and consider smooth projective surjections over $S$
$$
 V\xleftarrow{\,a\,}W\xrightarrow{\,b\,}V .
$$
A vertex is a regular section of $V\to S$. Put an arrow $u\to v$ when the pair $(u,v)$ lifts through $(a,b)$ to a regular section of $W\to S$. A path of length $j$ is witnessed by a section over $S$ of
$$
 W^{[j]}=W\times_{b,V,a}W\times_{b,V,a}\cdots\times_{b,V,a} W
 \qquad (j\text{ factors}).
$$
Truncation forgets the last factor. An infinite path amounts to compatible sections of this tower. There is no prescribed starting vertex.

**Theorem.** There are fixed $S,E,V$ over $\mathbb Q$, a point $P\in E(\mathbb Q)$ of infinite order and a smooth projective family of such correspondences $W_t$ over $t\in E$ satisfying the following. Write $W_n=W_{[n]P}$ for integer indices. The assertions about algebraic sections hold over every characteristic-zero field, and over $\mathbb C$ equally for holomorphic sections.

1. The joint map $(a,b)$ onto $V\times_S V$ is smooth and projective with geometrically integral fibres, also in families. Every finite path variety is smooth projective and geometrically integral. The structure and truncation maps are smooth projective surjections with geometrically integral fibres.
2. For **each fixed** $n\ge0$ the positive existential theory of the arrow relation on sections is computably enumerable complete. Its first-order theory is many-one equivalent to true first-order arithmetic. Its monadic second-order theory, allowing quantification over arbitrary subsets of sections, is many-one equivalent to full second-order arithmetic. The language has just the arrow and equality. The graph on integer slopes can be chosen uniformly **decidable**.
3. For **every** $n\ge0$ and $j\ge1$ there is a section of $W_n^{[j]}\to S$ over $\mathbb Q$. Nevertheless the set of $n$ admitting compatible sections at all levels is $\Sigma^1_1$-complete. On some positive instances no such tower has a hyperarithmetic sequence of integer slopes.
4. The same complete set is obtained by asking for compatible morphisms $s_j:S\to W_n^{[j]}$ each admitting some left inverse, with no inverse prescribed. It suffices to require that $s_1$ admit a left inverse, or even that $r s_1$ be dominant for some $r:W_n\to S$.
5. There are compatible rational maps giving sections on dense opens for every input, and compatible global smooth sections over $\mathbb C$. Outside a fixed finite set of primes, **every** reduction to a nonzero finite commutative ring admits an infinite tower of compatible regular sections on every input.

Here $\Sigma^1_1$ denotes the effective analytic class of sets of integers. The complexity in part 3 concerns one infinite compatibility condition on a tower of finite-dimensional varieties. Each finite level admits a section.

In the spirit of [Ganz, Theorem 8.3](https://hexagonmath.org/pdf/2612.00734v1), infinite integral solutions keep track of branches of trees. Our transition is the existence of a regular lift through a smooth projective morphism. The graph encoding recovers both arithmetics by formulas in this single relation.

## 2. A family for every computably enumerable ternary relation

Take $S=C\times D$, $f:C\to E$ and $P$ as in [the surface paper](Rigidity.md). Each section of $V$ is given by a morphism $S\to E$ of the form
$$
 c+[m]f,\qquad c\in E(k),\quad m\in\mathbb Z ,
$$
suppressing projection to $C$. The integer $m$ is its slope. All slopes occur with infinitely many translations over every field in question.

**Realization lemma.** Given a computably enumerable relation $R\subseteq\mathbb N\times\mathbb Z^2$, we can arrange that at $t=[n]P$ a pair of sections of slopes $i,j$ lifts if and only if $R(n,i,j)$, **for every choice of their translations**. For a parameter outside the nonnegative multiples of $P$ there are no arrows.

Use the [Davis–Putnam–Robinson–Matiyasevich theorem](https://www-math.mit.edu/~poonen/papers/diophantine.pdf), representing signed variables by differences and nonnegativity by four squares. Introduce addition and multiplication variables. Homogenize the relations to integral quadratics $Q$ using a new slope $d$ that will equal one. Use an additional slope $h$ for the parameter index and enforce $h\ge0$ in the system. The quadratics use only variable coordinates, including $d$, and do not use the base coordinate $f$.

In the surface construction let $p_0$ denote the coordinate $f$, and $p_i,p_j$ the two free elliptic coordinates of $V\times_S V$, with subscripts here labelling slots. For a variable or auxiliary slot $z$ write $p_z$ for its elliptic coordinate. Include the two line tests
$$
 p_d^*\xi_P\otimes p_0^*\xi_{-P},
 \qquad
 p_h^*\xi_P\otimes p_0^*\xi_{-t},
 \qquad \xi_v=\mathcal O_E([v]-[0]).
$$
By injectivity of $f^*$ on $\operatorname{Pic}^0(E)$ these force $d=1$ and $[h]P=t$, independently of translations.

For each quadratic use the line $T(Q)$ obtained by replacing $x^2$ by $(p_x^*L)^2$ and $xy$ for distinct slots by
$$
 (p_x+p_y)^*L\otimes (p_x^*L)^{-1}\otimes(p_y^*L)^{-1},
 \qquad L=\mathcal O_E([0]).
$$
The degree before pullback by $f$ is $2Q$ on the given slopes. For each row take a separate slot $w$ and use the two tests $T(w^2)$ and $T(Q)\otimes T(w x_0)$, where $x_0$ is the base slope one. The first forces slope zero. A constant $p_w=c_w$ contributes $\xi_{-c_w}$ in the second, before pullback by $f$. Thus the second forces $Q=0$ and the remaining degree-zero class can always be cancelled over the given field. If all variable translations vanish and the equations hold we can take every $c_w=0$.

Apply the simultaneous line test of the surface paper, leaving the two free slots as part of the target. This gives the required $W_t$. The joint map is smooth with geometrically integral fibres by that construction. Both one-sided projections have the same properties. Truncation for $j\ge2$ is a base change of $a$. Composition and induction give part 1. For complex varieties GAGA gives the same relation on holomorphic sections.

## 3. A decidable directed graph with two disjoint parts

Use computable disjoint integer codes for the vertices below, leaving all unused integers isolated. We construct $R(n,i,j)$ as the edge predicate of a directed graph $G_n$. Both parts are acyclic.

**Arithmetic.** There is a vertex for each natural number. For each true addition or multiplication triple make a new operation vertex and three new port vertices. Join the operation to its three ports and each port to the number in that position, using directed edges in the indicated order. Also give the number one a marker, a single new vertex pointing to it. There are seven types, the marker, two operations, three port positions, and numbers. Assign them distinct levels $1,2,3,4,5,6,7$ in that order. For every original vertex of level $i$ add a private directed chain of length eight with that vertex at position $i$ (positions start at zero). Add one shortcut from position $i-1$ to $i+1$.

The seven types are positive existentially definable. Ask for a path of length $i$ ending at the vertex, a path of length $8-i$ starting there, and a directed triangle in which it is the middle vertex, meaning $u\to v\to w$ and $u\to w$. The only triangles are the private shortcuts since the original incidence graph is bipartite and each private chain meets it at one vertex. All edges increase levels strictly in this part, so the lengths identify the level exactly. The other part of $G_n$ has no triangle. These tests also work after replacing each vertex by any nonempty collection of copies with all arrow incidences inherited from the original.

**Trees.** Take a uniformly decidable sequence $T_e$ of rooted trees on finite sequences of naturals with a $\Sigma^1_1$-complete ill-foundedness set and including a tree with an infinite path but no hyperarithmetic path. For the first requirement use the [computable tree normal form, Chapter IV](https://math.berkeley.edu/~antonio/CSTpart2_DRAFT.pdf#page=87) for a complete analytic set. For the second include a [Kleene tree](https://bpb-us-e1.wpmucdn.com/blogs.gwu.edu/dist/d/5847/files/2024/06/HJKJan212008.pdf#page=2) at a separate index. Adding a root never affects existence of a branch.

For $n=(e+1)^2$ use $T_e$. For every other $n$ use a single infinite ray. In either case adjoin disjoint finite chains of every positive finite length. Direct tree edges from a node to each immediate child, including no edges to later descendants. All tests here are computable, including recognition of valid codes. The resulting second part has paths of all finite lengths. An infinite path in it exists precisely for
$$
 B=\{n:n\text{ is not a positive square}\}
 \ \cup\ \{(e+1)^2:T_e\text{ has an infinite branch}\}.
$$
Indeed one can restore the finite prefix of the first node of any infinite tree path. This transformation is computable from the path.

Apply §2 to this $R$. The actual section graph is obtained by replacing each vertex of $G_n$ by infinitely many copies, one per translation. Every numerical path lifts, even with all translations prescribed in advance. In particular there is no need to change the lift already chosen for an earlier edge when extending a path.

It follows that infinite compatibility holds exactly on $B$. This set is effective analytic by its displayed description and is complete by the square substitution. All finite path sections can be realized over $\mathbb Q$ by taking translations zero. On the Kleene instance the sequence of slopes of any infinite tower computes a branch, proving the last clause of part 3.

## 4. The theory of a single pair of maps

The arithmetic part of §3 gives positive existential formulas $A(x,y,z)$ and $M(x,y,z)$ for addition and multiplication on number codes. Require number type for each variable and ask for the operation and three ports of the correct types with the indicated arrows. Two number vertices represent the same number precisely when
$$
 \exists u,v\quad A(x,u,v)\ \wedge\ A(y,u,v).
$$
The marker defines one by an incoming arrow from a vertex of marker type. Zero is defined by $A(x,x,x)$. Thus even Diophantine sentences with numerals reduce to positive existential sentences. The converse computably enumerable upper bound follows by enumeration on the computable graph with countably many copies per vertex, since finite witnesses involve only finitely many copies.

In first-order logic use the displayed equivalence as equality and relativize number quantifiers to number vertices. For monadic second-order logic relativize set quantifiers to subsets of number vertices saturated under that equivalence. Every subset of the natural numbers occurs this way. These translations give both lower bounds with no named sections or geometric operations in the language.

For the upper bounds one detail matters over uncountable fields. Replacing infinitely many copies of each vertex by countably infinitely many has no effect on either theory. With $r$ quantifiers left to play, pair the already named elements with identical equality pattern, original vertex and membership in all named sets. In each vertex separately, partition the remaining copies by set membership pattern. Require corresponding counts to agree after truncation at $2^r$. This holds initially. For a point choice use a matching element, decreasing the relevant unnamed count if necessary. For a set choice respect the named elements and split each remaining class to match the two new counts truncated at $2^{r-1}$. If the original counts were equal and small, copy the split exactly. If both were at least $2^r$, at most one part can be smaller than $2^{r-1}$, and matching that part exactly leaves enough for the other. When both parts are large leave at least $2^{r-1}$ in each. The argument works in either direction. Atomic formulas agree by construction, taking set equality as an abbreviation via membership. Induction proves the claim.

The countable version has computable vertex domain and computable arrows, so formulas translate effectively into the corresponding arithmetic by coding vertices as natural numbers. Set variables there range over arbitrary sets of numbers. This proves part 2. One fixed pair of smooth projective maps suffices, for instance at $n=0$.

## 5. Forgetting the prescribed retractions

Write $\rho_j:W_n^{[j]}\to S$ for the structure morphism. If $s_j$ are compatible, the endomorphism $\rho_j s_j=\alpha$ of $S$ is independent of $j$. By [the surface argument, §5](Rigidity.md), every morphism $r:W_n\to S$ factors through $\rho_1$, since the first level has precisely the same construction with all variable coordinates forgotten. Thus if $r s_1$ is dominant, $\alpha$ is dominant and hence an automorphism. Replace each $s_j$ by $s_j\alpha^{-1}$ to obtain compatible sections. Conversely sections have left inverses at every level. This proves part 4.

Over $\mathbb C$ one can even replace the condition on $s_1$ by injectivity on fundamental groups, or by surjectivity of pullback on first cohomology over a fixed field. The surface paper proves that either hypothesis forces $\rho_1 s_1$ to be an automorphism. Conversely an actual section satisfies both tests.

## 6. Why the auxiliary tests always pass

For rational sections take both free maps and all other elliptic variables constant zero and take a canonical quotient in every row. The graph avoids the centres on a dense open of $S$ because each centre requires a fixed value of the nonconstant map $g:D\to E'$. This one rational edge can be repeated indefinitely.

For smooth sections make the same zero choices. All gate lines are then trivial since the homogenizing slot $d$ is also set to zero. The two equality lines pull back from degree-zero lines on a curve and are therefore smoothly trivial. Use both components nonzero in each row, avoiding every centre everywhere. This supplies a smooth loop giving the entire tower. A loop need not be an algebraic edge, since the slope graph is acyclic.

Finally spread out the fixed curves, elliptic schemes, morphisms, points, rigidified lines and disjoint relative centres over a localization of $\mathbb Z$ inverting finitely many primes, including two. By smoothness, properness and finite presentation we can retain all geometric integrality and disjointness conditions for these fixed data. Form all finite towers afterwards by fibre products.

Every edge witnessed by an integer solution with zero translations gives a section over this same localization at the corresponding parameter. Indeed the line trivializations before pullback by $f$ extend over the elliptic scheme. Normalize them along the origin. A divisor of such a rational trivialization is vertical and therefore a sum of whole fibres, by regularity and geometric integrality of the fibres. Pullback to the origin forces every coefficient to vanish. Choose the quotients $(1,1)$ in the trivialized lines and the zero auxiliary coordinates, avoiding the centres integrally. This applies to every edge of any branch with the same localization, and the prescribed common endpoint maps agree over the base.

For a nonzero finite algebra $A$ over the localization, $P$ has finite order in $E(A)$. Every residue class modulo that order contains a positive nonsquare, since gaps between consecutive squares tend to infinity. Choose such an $m$ congruent to $n$. There is an infinite branch at $m$, and $[m]P=[n]P$ over $A$. Reducing the entire tower for $m$ proves part 5 for $n$.

The distinction between the two compatibility requirements is sharp. For $n\notin B$ and a fixed good prime $p$, the towers modulo $p^r$ cannot also be chosen compatible as $r$ varies. For each fixed path length the graphs would define a compatible family in the graph locus of a Hilbert scheme with polynomial fixed by the special fibre. An affine neighborhood of the special point in that locus then gives a point over $\mathbb Z_p$ by completeness. The identities of sections and truncations hold there by separatedness and reduction to all orders. Passing to $\mathbb Q_p$ contradicts part 3. For the graph construction see [Brion, §2](https://www-fourier.univ-grenoble-alpes.fr/~mbrion/autend_final.pdf).
