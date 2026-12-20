# Borel uniformization on one space of retractions

Let $B=\mathbb N^{\mathbb N}$ with its product topology. Identify finite positive powers of $B$ with $B$ by interleaving. A selector for $F\subseteq B^2$ means a **total** function $h$ with $(x,h(x))\in F$ for every $x$.

**Theorem.** There is a fixed simply connected one-ended smooth open five-manifold $U$, one embedded two-sphere $A$, and two disjoint lists $P,Q$ of degree coordinates on $\mathcal R=\operatorname{Ret}(U,A)$ with the following property. Given a parameter $r$ and a challenge $f$, both in $\mathcal R$, an answer is any $g\in\mathcal R$ satisfying

$$
P(g)=P(r),\qquad Q(g)=Q(f).
$$

Every parameter and challenge admit answers. Every answer space has path component quotient homeomorphic to $B$, with each component weakly equivalent to $\prod_{n\ge0}\Omega^2 S^3$. Yet the set of $r$ admitting a Borel rule $f\mapsto g$ is $\boldsymbol\Sigma^1_2$-complete under Borel reductions. The reduction from trees below is continuous.

The topology on retractions is compact-open. It is Polish since uniform convergence on a countable compact exhaustion with interiors covering $U$ realizes the mapping space as a closed compatibility subspace of a countable product of Polish spaces of maps on compact metric sets, and fixing $A$ is closed.

## Making every challenge solvable

Code closed relations $F_p$ by $p\in B$. Require $p$ to be nonzero at the indices of every pair of equal-length prefixes of $(x,y)$ for $(x,y)\in F_p$, using an effective enumeration. This includes the usual characteristic codes of trees.

We construct one effectively closed $C\subseteq B^3$ with coordinates $(p,u,a)$ such that every section $C_{p,u}$ is homeomorphic to $B$. For every $p$, selection of $a$ given $u$ is equivalent to selection for $F_p$, simultaneously for Borel selectors and for selectors whose inverse images of open sets lie in $\boldsymbol\Sigma^0_\xi$ for any fixed countable $\xi\ge1$.

Use Borel codes $c\in B$ for subsets $D_c$ of $B^2$. Label the nodes of the full countably branching tree by natural numbers. Label zero takes the union of all children, one complements child zero, and higher labels name basic clopen cylinders or the empty set. Only children required by an operation are active, starting with the root. A code is valid when the active tree is well founded. These codes represent every Borel set by closure under complements and countable unions.

Write $z=\langle c,t\rangle$. There is an effectively closed test $J(z,i,w)$ on a bit $i$ and stream $w$ admitting some pair $(i,w)$ for every $z$ and forcing, for valid $c$,

$$
i=1-\mathbf 1_{D_c}(t,z).
$$

Indeed $w$ tags either an infinite active branch or a truth assignment to active nodes evaluated at $(t,z)$ with root value $1-i$. For a union marked true supply an index of a true child. For a union marked false require every child false. Check complements and leaves directly. Every violation is witnessed by finite data. An ill-founded tree admits the first witness, while well-founded recursion supplies the second and determines its truth values uniquely.

For $u=\langle x,z\rangle$, allow two tagged answers. The first supplies $y$ with $(x,y)\in F_p$. The second supplies $(i,w)$ passing $J(z,i,w)$. Include an unrestricted extra stream in either answer. These conditions define the required effectively closed relation, using discrete first coordinates for tags and interleaving for streams. Every section is nonempty by the second option. It is a nonempty closed set of streams times $B$, hence homeomorphic to $B$. Indeed recursively partition by the next coordinate in both factors, discarding empty pieces. Each node has countably infinitely many children by the free factor, and nested pieces converge to unique points by closedness. Enumerating the children produces the homeomorphism.

A selector for $F_p$ gives a first-option rule ignoring $z$ with constant padding. Conversely let $a(x,z)$ be any Borel rule. Choose a valid code $c$ for the Borel set of pairs where the rule takes the second option with bit one. Evaluate it along

$$
x\longmapsto (x,\langle c,x\rangle).
$$

The second option would make its bit equal to its own complement. Thus the first option always occurs along this continuous substitution and its $y$ selects for $F_p$. The substitution and the output projection are continuous, preserving every stated inverse-image bound. The code is fixed for the entire rule. No uniform procedure for finding that code is asserted.

## Exact complexity and geometric realization

By the Adams–Kechris theorem as stated and proved in Todorčević and Vidnyánszky, [A complexity problem for Borel graphs, Corollary 3.2](https://arxiv.org/pdf/1710.05079#page=10), trees on pairs of natural numbers whose bodies admit full Borel uniformization form a $\boldsymbol\Sigma^1_2$-complete set. Passing from a tree to its characteristic stream is continuous. Conversely the tree of nodes all of whose prefixes are allowed by $p$ depends continuously on $p$ and has body $F_p$. This gives both bounds. Already the projection $C\to B^2$ is a single continuous surjection with source and every fiber homeomorphic to Baire space, whose sections over slices $\{p\}\times B$ have this exact selection complexity.

Apply [the accompanying realization theorem, Theorem 1](../SphericalDegreeSets/Witness.md) once to $C$, recoding naturals by a fixed computable bijection with the integers. It supplies $\mathcal R$, a continuous component projection $\pi$ onto $C$ and a continuous section $s$. Take $P,Q$ to read the first two streams of $\pi$, respectively. Both have separate continuous sections. For $P$ fix one challenge and a fixed second-option answer independent of $p$. For $Q$ use the all-ones parameter and a fixed first-option answer. Lift both choices by $s$.

For fixed $r$, a rule on streams at $p=P(r)$ lifts by reading $Q(f)$ and applying $s$ to the resulting triple. Conversely precompose any geometric rule with the section of $Q$ and read the third stream of $\pi$. Both operations preserve all stated regularity bounds. The section of $P$ transfers hardness, and continuity of $P$ gives membership. On the answer space the restriction of $\pi$ still has section $s$ restricted to the corresponding slice. Its fibers remain entire path components, so the quotient topology and component types are exactly as claimed.

For example the all-ones code admits continuous rules. The empty tree admits no Borel rule after the construction despite pointwise solvability. Between them take the closed relation requiring $y(0)$ to equal the parity of the first nonzero position of $x$ whenever such a position exists. It admits a Borel selector but continuity fails at the zero stream by approaching it along both parities. All three cases use the same manifold, sphere and two lists of observations.
