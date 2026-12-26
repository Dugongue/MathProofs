# Which diagrams of groups are restriction diagrams?

Let $\mathcal C$ be a category with countably many arrows, allowing finite categories. For every object $p$ prescribe a closed permutation group $G_p$ on a countable set, with the pointwise convergence topology. For every arrow $f\colon p\to q$ prescribe a continuous homomorphism $\phi_f\colon G_q\to G_p$, preserving identities and satisfying $\phi_{fh}=\phi_h\phi_f$. Products of arrows are written in composition order.

A **realization** assigns a countable simple graph $X_p$ to each object and an induced embedding $i_f\colon X_p\to X_q$ to each arrow. This must be a faithful functor, so distinct parallel arrows act differently. Each image is invariant under the full automorphism group of the target. We require topological isomorphisms $G_p\cong\operatorname{Aut}(X_p)$ under which
$$
g i_f=i_f\phi_f(g)\qquad(g\in G_q).
\tag{1}
$$
Automorphism groups on discrete sets carry pointwise convergence. Countable includes finite.

**Theorem 1.** Every such prescription on $\mathcal C$ has a realization if and only if

1. all arrows are monomorphisms, meaning $fh=fh'$ implies $h=h'$ for parallel arrows;
2. no object has a nonidentity automorphism in $\mathcal C$.

In the positive case all noninvertible arrows can be realized by proper induced embeddings. The graphs can be increasing unions of induced finite strongly regular graphs with symplectic parameters
$$
(4^D-1,4^D/2,4^D/4,4^D/4).
$$
For finite categories with finite groups the graphs can themselves be finite strongly regular graphs with these parameters, allowing $D$ to depend on the object.

For example every finite or countable commuting family of continuous endomorphisms of a closed permutation group on a countable set is induced by commuting proper self-embeddings of a single graph. Use the free commutative monoid on the family as a one-object category. All different products with different multiplicities of generators act by different embeddings, even if the prescribed endomorphisms satisfy extra equations. More generally this works for any countable left-cancellative monoid with trivial group of units, with the given contravariant law.

For a category with nontrivial automorphisms some prescriptions still work. The next theorem supplies a test for each individual prescription. In Section 5 we give the same criterion for realizations inside nonuniform circuit degrees, with actual joins, meet values and missing meets.

Related constructions include [induced subgraphs with specified groups](https://www.sciencedirect.com/science/article/pii/S0012365X98004087), [Doyen and Kantor on invariant subsystems](https://alco.centre-mersenne.org/articles/10.5802/alco.240/), and *Restriction diagrams of automorphism groups in symplectic parameters* for diagrams over posets with finite principal downsets and finite groups. Parallel arrows and self-embeddings make the role of composition important here.

## 1. The test

Make a category $\mathcal E$ with the same objects, with arrows $(f,a)$ for $f\colon p\to q$ in $\mathcal C$ and $a\in G_p$. Set
$$
(f,a)(h,b)=(fh,\phi_h(a)b).
$$
The homomorphism and composition laws give associativity. View $f$ as $(f,1)$ and $a\in G_p$ as $(1_p,a)$. A congruence is an equivalence relation on each set of parallel arrows, compatible with both compositions.

**Theorem 2.** A prescribed diagram has a realization precisely when $\mathcal E$ admits a congruence whose quotient $\mathcal D$ satisfies the following tests.

* The maps from $\mathcal C$ and from each $G_p$ are injective on each respective set of parallel arrows.
* Every arrow of $\mathcal D$ is a monomorphism.
* Every invertible endomorphism of $p$ in $\mathcal D$ belongs to the given $G_p$.

For finite data these are finite tests. The same conclusions on strongly regular graphs as in Theorem 1 hold. Noninvertible arrows of the quotient act by proper embeddings.

Necessity follows by representing $(f,a)$ by $i_f a$ and identifying equal maps. Composition uses (1), injectivity of the embeddings gives cancellation, and every invertible endomorphism acts as an automorphism, hence is already represented by $G_p$.

For Theorem 1, necessity follows by prescribing trivial groups. For sufficiency take the equality congruence. In $\mathcal E$ one cancels the first coordinates by assumption and then the second coordinates by the group law. An invertible arrow has invertible first coordinate by projection, so all invertible endomorphisms come from the groups. A noninvertible first coordinate cannot become invertible. Thus it remains to prove sufficiency in Theorem 2.

## 2. A countable set for each object

Fix a passing quotient $\mathcal D$. For $u\colon p\to q$ in it and $g\in G_q$ there is a unique $\alpha_u(g)\in G_p$ with
$$
g u=u\alpha_u(g).
$$
Indeed a representative $(f,a)$ gives $\alpha_u(g)=a^{-1}\phi_f(g)a$, and cancellation proves uniqueness. This also proves continuity. For each $p$, use a nonempty countable set $L_p$ on which $G_p$ acts as a closed permutation group. Use a finite faithful set for finite groups.

For fixed target $q$ and each source $p$, let $c$ run through the classes of arrows $p\to q$ under right composition by $G_p$. There are only countably many such classes, as each contains an original arrow. Keep classes for different sources distinct. Pick a representative $s_c$ of each, choosing the identity for its own class. Put
$$
Y_q=\coprod_p\coprod_{c\colon p\to q}
\big(\{c\}\times(\{*\}\sqcup L_p)\big).
$$
Call $(c,*)$ an anchor of type $p$. Extend the actions to fix $*$.

An arrow $u\colon q\to t$ carries $c$ to the class $uc$ of $u s_c$. Distinct classes stay distinct by left cancellation. There is a unique $\gamma(u,c)\in G_p$ with
$$
u s_c=s_{uc}\gamma(u,c).
$$
Define
$$
T(u)(c,x)=(uc,\gamma(u,c)x).
$$
Uniqueness proves functoriality, and all maps are injective. Looking at the entire identity class of the source distinguishes any two parallel arrows since the class and the permutation on its copy of $L_q$ recover $u$. Moreover $T(u)$ can be onto only if the identity class of its target is hit, giving a right inverse for $u$, which by cancellation makes it invertible.

Each $g\in G_q$ preserves all classes and acts on the class $c$ by $\alpha_{s_c}(g)$. This gives a continuous permutation action, whose restriction to the identity class is the original faithful closed action. The action on $Y_q$ is a topological embedding with closed image. Indeed any pointwise limit in the permutation group preserves each class setwise, since it preserves membership of every point in its class and is onto. Restriction to the identity class then gives convergence in $G_q$ and continuity determines the limit on every class.

## 3. Encoding just the required actions

Make a countable relational signature. Include unary predicates for the types of anchors and the binary relation
$$
H((c,*),y)\quad\Longleftrightarrow\quad y\in T(s_c)(Y_p)
$$
when $c$ has source $p$, false for all other first arguments. For each object $p$ and each orbit $O$ of $G_p$ on ordered nonempty finite tuples in $Y_p$, give a separate relation symbol. When $Y_p$ is finite use only tuples of length at most $|Y_p|$. In every $Y_q$ interpret this relation by
$$
R_{p,O}((c,*),\mathbf y)
\quad\Longleftrightarrow\quad
c\text{ has source }p\text{ and }\mathbf y\in T(s_c)(O),
$$
again false on nonanchors. The maps on tuples act coordinatewise. The choices of representatives in these relation definitions are immaterial since $G_p$ preserves each orbit. In particular
$$
T(u)T(s_c)(O)=T(s_{uc})T(\gamma(u,c))(O)=T(s_{uc})(O).
$$
The same holds for the entire set $Y_p$. By injectivity and preservation of anchor types and nonanchors, every $T(u)$ preserves and reflects all relations. In the finite data case only finitely many relation symbols and tuples are used.

In $Y_q$ the identity anchor is the only anchor of type $q$ with $H$ holding from it to every point. Surjectivity would force any other such representative to be invertible, hence in $G_q$ by the third quotient test and in the identity class. Thus an automorphism fixes the identity anchor. The relations there require every tuple to stay in its $G_q$ orbit. On an infinite set this gives the closed action of Section 2 by agreement on arbitrary finite sets. On a finite set apply the condition to a full enumeration. Conversely the action of $G_q$ preserves everything by the functorial construction. We have the full group exactly, with the required topology.

## 4. From relations to graphs

We include a graph encoding because it must respect composition and invariant images as well as individual automorphism groups.

Use a primary vertex for each element, a primary vertex for each true tuple with its relation name, and one primary vertex for each position in each such tuple. Join each position to its tuple and to its element. This bipartite graph has no triangles. Assign distinct positive integer colors to the element type, the tuple types indexed by relation symbol and the position types indexed by symbol and position.

At each primary vertex attach two triangles sharing just that vertex. At one other corner in the first triangle attach a pendant path of length one and at one other corner in the second triangle a pendant path of length two. At the primary vertex itself attach a pendant path of length its color. Use fresh vertices each time. Primary vertices are precisely those lying on two triangles. The two triangles and their corners are individually determined at each such vertex, and the color is recovered from the path leaving the primary vertex outside the triangles and other primary vertices. All paths are rigid with their attaching points fixed. Thus every graph automorphism comes uniquely from a relation automorphism, with equality of pointwise convergence topologies since each added vertex depends on a finite tuple.

Induced embeddings extend by taking the indicated vertices to the corresponding vertices, preserving identities and composition. Image invariance under target automorphisms follows from invariance on elements, because every true tuple on image elements is an image tuple. Distinct maps remain distinct and proper embeddings remain proper.

Finally apply *First-order recovery and finite spectra in strongly regular graphs*, Theorem 1, to this one graph signature with fixed parameters. Its coordinate maps send each basis element according to the given induced embedding. They preserve composition and are induced embeddings since the word tests restrict to the original tests on the image. All automorphisms arise by this coordinate action with the same topology, so all images remain invariant. Finite stages on an exhaustion by finite vertex sets give the asserted strongly regular graphs. In the finite data case both encodings use finite sets. Restrict the resulting functor on $\mathcal D$ along $\mathcal C\to\mathcal D$. Faithfulness follows by the first quotient test and (1) follows from the multiplication rule. This proves Theorems 1 and 2. $\square$

## 5. Simultaneously inside three degree orders

Use the degrees and intervals of *Preserving both the values and the absence of meets in circuit degrees*. We specify the conventions. Languages are arbitrary. Use nonuniform polynomial-size oracle circuits with binary Boolean gates, their bounded-round NC¹ version with logarithmic depth and a constant bound on oracle gates per path, or TC⁰ with constant depth, unbounded AND, OR and majority. Negation and constants are allowed, oracle inputs are ordered, and wires count towards size. Mutual reducibility defines the degrees, with tagged union as join. Fix a base language $B$, draw $R$ by independent fair bits, and restrict $R$ to lengths in $S$ to form $R_S$, zero elsewhere.

**Theorem 3.** Almost surely for all intervals
$$
[B\oplus R_S,B\oplus R_T],\qquad S\subseteq T,\quad T\setminus S\text{ infinite},
$$
the test in Theorem 2 is also exact for realizations by countable ordered subsets of the interval with its lower endpoint included and closed under all nonempty finite joins and all nonempty finite meets that exist in the ambient order. Arrows are order embeddings preserving the endpoint and the indicated operations, including absence of meets. Images must be invariant and the full order automorphism groups must give (1) as before. One realization by languages works in the three models simultaneously. The groups here act on the indicated substructures. Extension to the entire degree order is not asserted.

**Proof.** Necessity again follows by identifying equal maps. For sufficiency we construct a functor from simple graphs to countable join-semilattices when the graphs are countable.

From a graph $X$ form a poset $P(X)$ with its vertices as maximal elements. Place a separate increasing chain of type $\omega$ below the two endpoints of each edge, imposing no further comparisons except those required by transitivity. Use the semilattice $L(X)$ of downsets generated by finitely many points of this poset, including the empty downset as bottom. Union is join. A nonempty finite family has a meet precisely when its intersection is finitely generated, with that intersection as the value. Indeed the principal downset of each point in the intersection is a lower bound, forcing the value.

The nonzero join-irreducibles are exactly principal downsets by finite generation. Among these, the maximal ones recover the vertices of $X$. Two different vertices are adjacent precisely when their principal downsets lack a meet. In that case the intersection is the entire corresponding chain with no last point. Every automorphism of the order thus gives a graph automorphism. Its action on $P(X)$ is forced since the chains are rigid and determined by their endpoint pairs. Every graph automorphism extends uniquely, and each member of $L(X)$ depends on finitely many vertices. Hence the groups agree topologically.

For an induced embedding extend the vertex map to the chain map preserving indices. Send a finitely generated downset to the downset generated in the target by the images of its generators. This is independent of generators, is functorial, preserves unions, and its trace on the embedded poset is the original downset. On a chain for an edge outside the induced image it includes the entire chain precisely when the edge has an endpoint in the image included by the given downset. Otherwise it includes nothing there. Since there can be at most one such endpoint on that edge, this description commutes with nonempty finite intersections. In detail, if the original intersection is finitely generated its image is exactly the intersection in the target. Conversely if the latter intersection is finitely generated, all its points outside the embedded poset are dominated by points of that intersection inside the embedded poset, namely included endpoints. Replace each outside generator by such an endpoint and take the trace. This proves finite generation in the source too. Thus absences are preserved. The construction also preserves invariant images and distinguishes maps by the principal vertex downsets.

Take one disjoint union of the graphs for all objects, using separate copies. Its semilattice contains all the object semilattices by these embeddings. Theorem 1 of *Preserving both the values and the absence of meets in circuit degrees* places any such countable poset inside the stated intervals simultaneously, preserving bottom, all nonempty finite joins and meets and every absence of a nonempty finite meet. Apply it once to this semilattice and transport each arrow between its corresponding embedded objects. These arrows are maps between copies, which allows parallel arrows to remain distinct. All required properties follow. $\square$
