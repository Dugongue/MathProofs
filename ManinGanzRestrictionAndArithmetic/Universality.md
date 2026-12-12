# Realizing closed relations by a single periodic system

## Restriction, extension and choice

Suppose the unknowns of an infinite system are divided into visible and hidden coordinates. The existence of a solution asks whether the visible image is nonempty. Universal extension asks whether the image is everything. Uniform extension asks whether we can choose a point of every fibre with specified regularity. We give a common construction in which these distinctions survive passage from equations to homotopy classes.

Write $\mathcal B=\mathbb Z^{\mathbb N}$ and $\mathcal C=2^{\mathbb N}$ with the product topology. Use a fixed computable bijection between $\mathbb Z$ and $\mathbb N$ when coding Baire space. The basic open sets are cylinders specifying finite prefixes. An effectively closed set is given by a program enumerating cylinders covering its complement. All indices below are natural numbers. Completeness of sets of indices is under computable many-one reductions in the lightface hierarchies.

**Theorem 1 (visible coordinates).** Fix any finite number $r$ of streams, each with alphabet $\mathbb Z$ or $\{0,1\}$. There is one translation-invariant finite list of homogeneous integral quadratic equations on consecutive sites of the integer line with the following properties.

1. Mark two scalar coordinates at time zero by $p_0=1$, $E_0=e$. Reading $r$ designated coordinates at the actual times $0,1,\ldots$ maps the whole solution space bijectively onto the effectively closed set with index $e$ in the product of the stream spaces. This is a computable homeomorphism with computable inverse, uniformly in $e$.
2. The equations on the visible part alone give the entire product, with a unique past. Every finite window of the full equations is solvable with **arbitrary prescribed visible streams**, even when the whole system is inconsistent.
3. If a group of streams is forgotten, restriction is precisely the corresponding coordinate projection of the closed set. The remaining visible streams can be left free, or constrained to any fixed effectively closed set by an additional independent copy of the construction. In the latter case use the copy also on the larger side and intersect with that constraint.

The timing in (1) matters. A verifier that consumes an arbitrary amount of time for each new symbol can recognize the same set while destroying literal coordinate projection. Here the next symbol arrives on every tick, including while the preceding tests are still running.

**Theorem 2 (sphere realization).** There is one inclusion of finite four-dimensional complexes $B\subset K$ inducing an isomorphism of fundamental groups, both infinite cyclic. On their universal covers let $A$ be a fixed wedge of two 2-spheres in the smaller cover, and fix maps on $A$ of degrees $(1,e)$ to $S^2$. On relative homotopy classes of extensions, the restriction map is, up to homeomorphisms, the projection
$$
F_e\longrightarrow \mathcal C,\qquad F_e\subseteq\mathcal C\times\mathcal B
$$
for the universal effectively closed family. Each individual map on the smaller cover extends over that cover together with **any compact piece** of the larger cover. The same statement holds with Baire space as the visible space. There are continuous choices of actual representatives in these coordinates.

**Theorem 3 (one fixed restriction map, varying marking).** In the Cantor version the following index problems have exactly the indicated complexities. A section is defined on the entire smaller space.

| Question | Completeness |
| --- | --- |
| Is there any extension of the marking to the larger space? | $\Sigma^1_1$ |
| Does every map extending the marking on the smaller space extend further? | $\Pi^1_2$ |
| Is there a Borel section? | $\Sigma^1_2$ |
| Is there a continuous section? | $\Sigma^1_1$ |
| Is there a computable section in degree coordinates? | $\Sigma^0_3$ |

The three section lower bounds still hold for surjections for which the total space and each fibre are homeomorphic to Baire space. The Borel answer is unchanged for actual extending maps from actual input maps. The continuous assertion concerns the quotient spaces of classes. The statement for computability uses names consisting of degree sequences. Section 6 gives a single finite diagram whose first-order theory is many-one equivalent to full second-order arithmetic.

The background includes [Čadek et al. on finite extension](https://arxiv.org/abs/1302.2370), [Manin on the structure of extensions](https://arxiv.org/abs/2007.10632), [Ganz, §15 on infinite cyclic covers](https://hexagonmath.org/pdf/2612.00539v1) and [Ganz, Theorem 8.3 on sequences](https://hexagonmath.org/pdf/2612.00734v1). For related high-complexity universality questions in automata see [Finkel](https://arxiv.org/abs/0901.0373). The full Borel uniformization problem for general trees has a classical completeness theorem, reviewed in [Todorčević and Vidnyánszky, Corollary 3.2](https://arxiv.org/abs/1710.05079). We give the reduction needed here, including its effective and surjective features.

## 1. Processing every input at its given time

At nonnegative site $n$ write $v_n$ for the tuple of symbols. A fixed computation keeps a nonnegative integer $H_n$ coding the first $n$ tuples. Use
$$
g(x)=2x^2+x,\qquad P(a,b)=(a+b)(a+b+1)+2b .
$$
The first function is injective on signed integers since $g(x)-g(y)=(x-y)(2x+2y+1)$. The second is twice Cantor pairing on nonnegative integers. Both have computable inverses on their images. Starting with $H_0=0$, fold the $g$-images of the tuple into $H_n$ by $r$ successive applications of $P$ to obtain $H_{n+1}$. Keep the time $n$ separately by incrementing. The length disambiguates leading zeros. This fixed polynomial update runs on every transition, independent of the finite control.

At successive checkpoints take a snapshot
$$
s=P(e,P(n,H_n)).
$$
Decode it and perform the first $n$ steps of the program enumerating forbidden cylinders. Reject if a cylinder seen by then, requiring at most $n$ symbols per stream, contains the prefix in the snapshot. Clear the scratch space and start the next checkpoint. The test on genuine snapshots is a total computable function. Since each successful round takes at least one step and finitely many steps, the sampled times tend to infinity. Every violation is eventually detected. There is no assumption on the rate of the enumeration or on how long a round takes.

We explain how to implement these instructions by integral polynomial transitions without changing any fibre. Encode a nonnegative counter $a$ by $L(a)=(4^a-1)/3$. Increment sends $w$ to $4w+1$. The two branches for a zero test with decrement are $w=0$ and $w=4w'+1$. They are disjoint over the integers and exactly one is available on a valid encoding. A deterministic register machine with these instructions can execute every total computable test used here. For example, two stacks storing the two sides of a tape can be coded in a fixed base with nonzero symbol digits, using repeated addition and subtraction with scratch counters for push and pop. The finite control handles the head and remainder.

To import the raw snapshot $s$, guess one signed integer $w$, keep it and scan a copy to zero by the indicated decrements. Subtract one from a raw copy of $s$ at each decrement and require that it be zero at termination. There can be no infinite false scan since $|4z+1|>|z|$ for every integer $z$. A successful scan has precisely $s$ decrements and unwinding shows $w=L(s)$. Thus every infinite history imports the right value, with unique intermediate data. All subsequent counters are valid by induction. A rejected test has no outgoing transition.

First insert a delay before the first checkpoint. Guess a signed integer and scan it to zero as above, now accepting only if its **original** value was zero. For an infinite run the delay is unique. On a finite window a guess $L(j)$ delays the final check by at least $j$ steps. Input accumulation continues throughout. This proves the finite-window assertion while leaving the infinite histories unchanged.

All the operations just given can be expressed by finitely many polynomial equations on two consecutive sites. Include one-hot controls, enforce bit tests by $b(b-1)=0$, and multiply each instruction's equations by its current control bit. For a conditional, the next control chooses one of the two mutually exclusive branches and the chosen check is mandatory. Registers outside a given instruction must be explicitly held or cleared. Guess values are ordinary registers, allowed to be free precisely at the specified update. At the initial state all scratch, time and history coordinates are zero and the control is fixed. The parameter register $E$ propagates unchanged. No extra arbitrary values are permitted. This description gives an effective finite construction using the one universal enumeration program.

## 2. Making the system homogeneous and periodic

We give the details because the exact negative half of the history and the ability to forget coordinates are essential in applications.

At each site use scalars $h,a,p,E$. Write $+$ as a subscript for the next site. Impose
$$
h_+=h,\quad p_+=a_+-a,\quad p(h-p)=0,\quad a(a_+-a)=0,\quad
(h-a)E=0,\quad a(E_+-E)=0.
$$
Square each linear difference when converting to homogeneous quadratics. With $p_0=1$ these equations give $h=1$, $a_n=[n\ge0]$, $p_n=[n=0]$. Indeed the unit jump at zero starts at zero, and any nonzero value of $a$ persists to the right. The register $E$ therefore has zero past and value $e$ starting at zero. Impose $(h-a)v=0$ on each visible coordinate and $v(h-v)=0$ for binary symbols. These equations alone describe the visible part with its two marks. Use the same zero-past test on every machine coordinate. Initial values $b+cE$ for these coordinates are imposed by $p(X-bh-cE)=0$.

For each polynomial transition $F(X,X_+)=0$ of §1, including any control tests, compile the expression $a F$ by an arithmetic circuit. Use its own intermediate coordinates on the **left** site of that edge. Constants are multiples of $h$, addition is a linear equation and multiplication is $zh=xy$. Require the last value zero. This gives homogeneous quadratics and unique intermediate values since $h=1$. Do **not** impose zero past on the circuit intermediates. In particular, on the edge from $-1$ to 0 some may depend on time-zero values. They are still uniquely determined and the final test vanishes identically there.

This proves Theorem 1. To compute an infinite solution from its streams, simulate the deterministic successful process for the requested finite time, computing the unique imports by finite exponentiation. The reverse map reads literal coordinates. Every finite piece lies in a bounded interval, which the initial delay can cover. Several copies with the same marks can share the visible registers. Each copy has its own delay and scratch space. Any needed computable modification of an index can also be made by changing the universal test to run a fixed program on $e$.

**A useful formulation.** Let $R$ be a closed subset of a finite product of Baire or Cantor spaces, presented by a stream enumerating basic open sets in its complement. One extra visible stream can carry this presentation. The joint condition that the other streams avoid every listed cylinder is effectively closed, treating the empty cylinder and a no-operation code separately. Thus a single fixed system with that stream left visible handles arbitrary closed sets, with no effectiveness assumption on the parameter. In particular graphs of continuous functions on closed domains are available. For arbitrary analytic relations use one more Baire stream and forget it, by the closed projection characterization of analytic sets. The latter operation may lose uniqueness. All uniqueness assertions before that operation refer to the full closed relation.



## 3. Making projections into inclusions of covers

We include the topological construction to specify its behavior under restriction. Put a bouquet of 2-spheres at each vertex of a line, one sphere per register, with degree $x_i$ as coordinate. For every local homogeneous quadratic $Q$ add two fresh unmarked spheres and attach one 4-cell for each of
$$
2Q+z^2=0,\qquad -2Q+w^2=0 .
$$
The two additional degrees must both vanish, and then $Q=0$. For $2b x_i x_j$ use $b$ times the Whitehead product of the two inclusions, transporting along the line and allowing $i=j$. For each private square use the Hopf map $\eta:S^3\to S^2$ into that new sphere. Form each sum by pinching with separate balls for the summands. The obstruction in $\pi_3 S^2$ is the displayed polynomial times $\eta$, by bilinearity, $[\iota,\iota]=2\eta$ with suitable orientation, and the degree-square action on the Hopf generator. Thus the solutions are precisely the possible degrees.

We recall why there is exactly one relative class per solution. Normalize the map on the line to the constant map relative to vertex zero, then normalize each sphere to a fixed based representative using homotopy extension, leaving the marking fixed. The new spheres become constant. Based fillings of a given attaching map have two possible components. Indeed restriction of based maps on $D^4$ to its boundary is a fibration with contractible total space, taking the basepoint on the boundary. Loops in the null component of the base act simply transitively on components of the fibre, by $\pi_4 S^2=\mathbb Z/2$. On the private sphere run a loop at the constant map adjoint to $\eta$. Its Hopf summand changes the filling by $\eta\circ\Sigma\eta$, the generator by suspension and the Hopf fibration (see [Hatcher, Chapter 4](https://math.uchicago.edu/~farb/algtop2023/Hatcher.pdf)). The other summands are fixed, so pinching just translates in the triple loop space. This sphere affects no other cell. Toggle the required loops simultaneously and join the resulting fillings relative to their boundaries. Local finiteness gives a continuous homotopy. This also works relative to an entire smaller system once the smaller maps agree, using only private spheres of the added equations.

Degree readout is continuous for the compact-open topology, as nearby maps on a sphere are homotopic. Conversely use fixed representatives on spheres and fixed fillings for each admissible tuple of degrees on the finite support of each cell. Each compact piece depends on finitely many discrete degrees. This continuous section gives the asserted homeomorphism with the quotient topology on classes. Choices can be made consistently for all subsystems that retain the private spheres and cells of their own equations.

Use identical attaching maps at every translate. The finite quotient has just a circular 1-skeleton, and the cover is simply connected. Apply this first to the visible equations and then to the full system. The inclusion of smaller in larger quotient is an isomorphism on fundamental groups, and their universal covers share their line and their marking. If desired give the smaller complex dimension four by keeping the marker equations there, as in §2. For a fixed map on it and a compact set upstairs, include all additional cells needed in a sufficiently large finite interval. The delay in §1 provides compatible degrees. The actual smaller map can be kept by homotopy extension on the union with the chosen finite subcomplex, or by the vanishing of the individual attaching obstructions. This proves Theorem 2.

**Sections for actual maps.** A class section gives a choice of actual maps on the canonical input representatives using the continuous choices above. Any section on actual input maps induces one on classes by first using the canonical representatives and finally reading degrees. For Borel sections one can also pass from classes to actual maps with exact restriction. Keep the smaller map unchanged. Extend along the remaining spheres with the designated degrees based at the vertex images, choosing rotations of $S^2$ taking the standard basepoint to the image via finitely many local charts in a fixed priority order. For each new cell choose a nullhomotopy of its boundary map by a Borel rule. In the separable space of null maps $S^3\to S^2$ fix a dense sequence and one filling per member. Choose the first uniformly within distance less than one in the unit sphere metric, join by shortest geodesics on a collar and use its filling. All tests and choices are Borel, and a countable exhaustion by cells suffices for Borel measurability into the compact-open space. A continuous rule on classes need not be lifted by this argument to one on arbitrary representatives.

## 4. Existence, surjectivity and two kinds of effective choice

We work directly with $F_e\subseteq\mathcal C\times\mathcal B$. Theorems 1–2 then give the same tests on the fixed pair. We include the normal form arguments to clarify what is being quantified.

A predicate $\exists y\in\mathcal B\, R(i,x,y)$ with $R$ arithmetic is the projection of an effectively closed condition in $(x,y,z)$, uniformly in $i$. Put the number quantifiers in prenex form and supply functions in $z$ choosing each existential number from the earlier universal numbers. Check all resulting finite computations by dovetailing. A false check enumerates a forbidden cylinder. Equivalently for bounded-time tree tests, through stage $n$ check violations visible within the first $n$ symbols. A total base predicate on oracles has any actual failure detected in finite time. Pair finitely many Baire streams into one. Universal real quantification can use Cantor space, by quantifying over characteristic functions of sets of integers and treating invalid function-graph codes as automatic successes.

It follows that nonemptiness is $\Sigma^1_1$-complete and surjectivity is $\Pi^1_2$-complete, from the normal forms with one existential real, and with one universal followed by one existential real. The upper bounds use the closed predicate directly.

For continuous sections on $\mathcal C$, every output coordinate is given by a finite table on inputs of some finite prefix length, by compactness. A real codes this sequence of tables. Failure is witnessed by a forbidden cylinder compatible with finitely many tables, a finite check. Thus the upper bound is $\Sigma^1_1$. For a computable section one can compute the tables: run the oracle procedure on finite prefixes seeking a finite cover of the input space by cylinders certifying its answer on the requested coordinate. Conversely computable tables suffice. Existence of an index computing all the tables, and passing every finite check, is $\Sigma^0_3$.

For matching lower bounds let $T$ be any recursive tree of natural-number strings. Make a closed relation with two disjoint output tags. Under the first tag allow any branch of $T$ at every input. Under the other tag require the output to record the first 1 position plus one, or zero if there is no 1, with all remaining digits zero. This second graph is effectively closed because the value lives in a discrete coordinate and its asserted correctness is closed. It is total but discontinuous at $0^\infty$. A continuous section cannot choose the second tag there, since that would force it to do so on a neighborhood. Hence a continuous section exists exactly when $T$ has a branch. A computable section exists exactly when $T$ has a computable branch, by evaluation at the computable zero input. Ill-foundedness is $\Sigma^1_1$-complete by the same normal form. Existence of a computable branch is $\Sigma^0_3$-hard already for trees coding $\exists a\,\forall b\,\exists c\,R(i,a,b,c)$ with primitive recursive $R$. Let the first digit choose $a$ and successive digits give the least successful $c$ for each $b$. Any successful $a$ yields a computable branch. This proves both lower bounds on total projections.

For the strengthened fibre assertion, append one completely free Baire coordinate to the output. Projection and insertion of the zero stream preserve the section questions. For any nonempty closed subset $D$ of a product of our stream spaces, $D\times\mathcal B$ is homeomorphic to Baire space. Use the tree of extendible prefixes of $D$, with one additional arbitrary natural digit at each step. Every node now has countably infinitely many children. Number them bijectively at each node. This argument is topological and need not compute the pruned tree. It applies to the total space and each nonempty fibre.

## 5. Borel choice even with all fibres nonempty

We prove the $\Sigma^1_2$ claim directly. A Borel function to Baire space can be coded by countably many well-founded Borel codes for the sets giving each coordinate value. Well-foundedness is $\Pi^1_1$. A violation of the partition or of membership in $F_e$ can be witnessed by a real input together with truth assignments evaluating the codes there. With valid codes these assignments always exist and are unique. Thus the existence of a valid Borel section code is $\Sigma^1_2$.

For the lower bound write any $\Sigma^1_2$ condition as
$$
\exists r\in\mathcal B\quad T_{i,r}\text{ is well founded}.
$$
Here $T_{i,r}$ is a rooted tree whose membership tests are computable in $i,r$ and continuous in $r$ by the bounded tests of §4 applied to the complementary inner predicate. We construct uniformly a closed relation with a full projection in every case.

Use $x\in\mathcal C$ itself as a possible code of a Borel subset of Cantor space. To be specific, let its bits at every finite node prescribe one of two kinds of operation. A leaf tests a fixed basic clopen set indexed by the last entry of that node. An internal node takes the complement of the union of the selected children, whose selection bits are also in $x$. Give each basic test infinitely many possible child indices, and take a fixed test at a root leaf. Ignore descendants of leaves. This gives a rooted tree $S_x$, continuously in $x$ coordinate by coordinate. Every Borel set has a well-founded code of this form, since complemented countable union generates the Borel operations and a double complement permits any choice of leaf at the top.

The output begins with a bit $b$ and a tag, followed by data of one of the following kinds.

* **Evaluation.** Give a truth assignment on $S_x$ evaluating the set coded by $x$ at the point $x$ itself. At leaves require the correct test, at a true internal node require all selected children false, and at a false internal node supply the index of a selected true child. Require $b$ to be the opposite of the root truth value.
* **Rank comparison.** Give $r$ and a map $T_{i,r}\to S_x$ sending root to root and children to children. Siblings may coincide. The bit $b$ is free.

Every failure has finite evidence. In particular the witnesses at false nodes prevent an open existential test there. The two tags form an effectively closed relation. Well-founded $S_x$ admits evaluation, and ill-founded $S_x$ admits the comparison for any $r$ by using one branch. Hence the projection is always full.

If every $T_{i,r}$ has a branch, then at well-founded codes only evaluation is possible. For a Borel section take a well-founded code $x$ for the Borel set of inputs at which its first bit is 1. At that input the evaluation rule contradicts the definition of the set. Thus no Borel section exists.

If $T_{i,r_0}$ is well founded, let $\delta$ be its root rank, using rank zero for leaves. For any fixed countable ordinal $\beta$, the test that a node of $S_x$ survives $\beta$ rounds of pruning is Borel. At zero test presence, at a successor test for a surviving child, and at limits intersect the earlier tests. Where the root survives $\delta$, choose the rank comparison with $r_0$. Recursively send each child of rank $\beta$ to the least child of the current image surviving $\beta$ rounds. This is possible by the rank recursion and is Borel for the fixed countable domain. Off this set $S_x$ has rank below $\delta$. Evaluate bottom up by the same countable recursion on the Borel layers of nodes removed at each stage, choosing the least required witness at false nodes. Set unused coordinates to zero. This supplies a Borel section. The ordinal and $r_0$ are used only in proving existence of the section. The closed relation was obtained effectively from $i$ alone.

Adding the free coordinate of §4 proves the promised topological restrictions. This completes Theorem 3.



## 6. Two idempotents on one space of homotopy classes

**Theorem 4.** Given any effectively closed reflexive directed graph $R\subseteq\mathcal B^2$, there is a finite four-complex with infinite cyclic fundamental group and two self-maps fixing a common marked sphere. On the space $M$ of relative classes of maps from the universal cover to $S^2$ with the identity on that sphere, the induced maps $P,Q$ satisfy
$$
P^2=P,\quad Q^2=Q,\quad PQ=Q,\quad QP=P .
$$
Their common image $V$ is homeomorphic to $\mathcal B$. Under that identification
$$
R(x,y)\quad\Longleftrightarrow\quad
\exists z\in M\ (Pz=x\ \land\ Qz=y).
$$
The maps may be taken as lifts of the finite self-maps. In one such fixed example the first-order theory of $(M,P,Q)$ is computably many-one equivalent to true second-order arithmetic with full set semantics.

**Construction.** Use a fixed program for $R$ in §1, so $E$ can be omitted. The only marking needed is $p_0=1$. Make two visible copies $x,y$ with common marker equations. Denote the subcomplex for the marker and a single stream by $D$. We need the diagonal to admit a retraction at the level of complexes, including the added cells.

Add a scalar $b$ with $b_+=b$ and $b(h-b)=0$, using the squared linear equation convention. When $b=1$ run the verifier. When $b=0$ require $x=y$ by $(h-b)(x-y)=0$ at each site and set all additional machine registers to zero by $(h-b)Z=0$. To make this compatible with collapsing spheres, gate every original verifier equation $F=0$ by starting each monomial with the factor $b$, multiplying successively by each factor of that monomial using private intermediate coordinates as in §2. This includes initial conditions, the time gate and zero-past tests, with the visible and marker equations kept separate. Start constant terms with a multiple of $b$. Use the squared linear convention on the final linear test. All new intermediates vanish in the off case. In particular after sending $b$ and the machine and intermediate spheres to the basepoint, and identifying the two visible copies, every added polynomial becomes **formally zero**, prior to imposing any equations on the remaining degrees.

Apply §3. Both inclusions $i_x,i_y:D\to K$ have one common left inverse $s:K\to D$. On the line and marker spheres it is the identity, and it identifies the two visible streams, retaining their associated visible cells and private spheres by the identical identification. On the rest of the sphere generators it is the collapse just specified, also killing the new private spheres. To extend over the remaining 4-cells it is important that formal cancellation is sufficient in the **source bouquet**. Each term of $2F$ used a Whitehead product, including the repeated-index terms. After identification these cancel by bilinearity and symmetry in degree two, with paths transported along the line. Private Hopf summands map trivially. Thus each boundary is null before any new choice of degrees. Choose fillings for one period and translate. These choices define the retraction on the covers and on the quotients.

Take $P=s^*i_x^*$ and $Q=s^*i_y^*$, using pullback on classes. Both are induced by self-maps and the identities follow from $s i_x=s i_y=1$. The common image is a copy of the one-stream classes, with inverse given by restriction. The on case contributes exactly the edges of $R$, and the off case adds only the diagonal. This proves the graph assertion.

**A fixed graph.** We give details so that the signature needs no constants or predicates in addition to the two maps. Use disjoint clopen first-digit tags for the following vertex types. A valid number vertex stores a natural number and a zero tail. A valid set vertex stores a binary stream. Three further types store true triples for addition, true triples for multiplication, and pairs $(n,X)$ with $n\in X$. A triple has a separate port vertex for each argument, and the pair has two. A port stores the full tuple and its position. Use separate types for the different ports. All validity conditions are effectively closed. In particular a variable natural coordinate still selects just one bit of a set in any given neighborhood where that coordinate is fixed.

Put arrows from tuples to their own ports and from ports to their arguments. To recognize the types introduce finitely many marker vertices, each a fixed tagged point with all remaining digits zero. Arrange them in a directed chain with one marker per type. For each marker add its own companion with arrows in both directions just between that pair. Give each marker a one-way arrow to a private sink and a one-way arrow to every valid vertex of its type. Add the diagonal everywhere, leaving all unused vertices with only their loops. This finite union is effectively closed by the coordinate descriptions. Markers are exactly vertices having both a distinct mutual neighbor and a non-mutual outgoing neighbor. Their chain order defines each individually. The sinks are excluded from the type interpretation by requiring an incoming or outgoing non-loop arrow involving another **non-marker** vertex. This condition holds for all genuine typed vertices, including every set vertex if we also include the tuple type for $n\notin X$ with its two port types. Include that type. Companions have no neighbor other than their marker and themselves. Thus markers and all types are parameter-free definable. Port incidences recover the full two-sorted structure $(\mathbb N,\mathcal P(\mathbb N),+,\cdot,\in)$. The use of two unary functions to recover directed incidence is classical, see [Durand and Olive on unary functions](https://webusers.imj-prg.fr/~arnaud.durand/papers/duol06.pdf). Here the functions are topologically induced retractions.

Interpreting this structure using $P,Q$ gives the lower reduction. Conversely $M$ is the set of integer sequences satisfying a recursive list of local tests, with equality of classes precisely equality of sequences by §3. Both operators read a visible stream and return its representative on the diagonal, meaning the common copy with $b=0$ and both streams equal. This is effective since the added degrees are zero. Quantifying over these sequences and testing the operators translates the theory back into second-order arithmetic. Both translations are computable. This proves the theorem.

## 7. Transfer to other settings

### Closed choice and analytic relations

Take the variant in §2 with a visible stream enumerating the complement of an arbitrary closed set $D\subseteq\mathcal B$. The task of extending a promised extendible input, returning the full degree sequence of one extension, is **strongly Weihrauch equivalent to closed choice on Baire space**. This means one call in either direction, with computable pre- and postprocessing and no need for the postprocessor to see the original input separately. Indeed the set of all full degree sequences agreeing with the input is closed with its complement uniformly enumerable relative to the input. Conversely feed a name of $D$ on the designated track and extract the solution stream from the returned degrees. This works also for singleton closed choice when exactly one extension class is promised, by uniqueness of the computation. See [Brattka, de Brecht and Pauly](https://arxiv.org/abs/1002.2800) for the general closed choice framework.

For example take two countable graphs on $\mathbb N$ with their adjacency matrices as binary streams. Two more streams specifying a proposed isomorphism and its inverse satisfy closed conditions: both compositions must be the identity and each adjacency entry must be preserved. A failure is witnessed by finitely many entries. Thus one fixed extension problem, with graph inputs, has relative classes in exact correspondence with graph isomorphisms when the two input tracks are fixed. Here and throughout, with the smaller map fixed exactly, the proof of §3 for added cells gives the relative classification. In particular the extension problem can carry a whole automorphism group as a space, with its pointwise convergence topology. Inversion on permutations is continuous in that topology since each inverse entry is found by search.

### A general transfer criterion

It is enough for a structure on a countable discrete domain to support the following finite diagrams using constants. There must be an injective computable representation of integers with computable inverse on the image, and diagrams for the represented domain, addition and multiplication whose auxiliary values exist uniquely on valid inputs and are computable there. Require that no invalid tuple satisfy the diagrams. Then Theorems 1 and 3 for restriction of solution spaces and the graph interpretation in Theorem 4 hold for periodic constraint diagrams over the structure. For the graph interpretation use the two projections to visible tracks followed by diagonal insertion in the off case. This last assertion is about definable maps on solutions, without a topological complex.

Indeed give every circuit node a wire, enforce the domain condition and compute the local equations by arithmetic gates. Put the intermediate variables for each edge at its left endpoint. Projections, shared inputs and products commute with this construction. A subdiagram keeps the variable tests and all gates it already uses. The resulting homeomorphisms follow coordinate by coordinate and preserve computable sections. For finite tests take the whole finite support of each diagram used and choose the initial delay longer than that support requires. Existence-only interpretations with an arbitrary witness above each valid tuple need not preserve sections or class counts.

Two applications describe quite different sources of this property.

* [A root-system dichotomy for arithmetic in group cores](Reductive.md), Theorem A, supplies it for $ab^{-1}a$ with finitely many pins on every split connected reductive group scheme over $\mathbb Z$ with a simple root component of rank at least two. Evaluate the scheme isomorphisms over the integers. In this setting arbitrary group multiplication need not be available.
* Even a pair of synchronized rational shears suffices. Put $J(a,b)=(a+b,b)$. In affine rational arithmetic require that $((-n,1),(-z,x))$ reach $((0,1),(0,x))$ under one signed orbit of $J\oplus J$. Its time must be $n\in\mathbb Z$ and the second pair gives $z=nx$. Setting $x=z=0$ tests the integer domain. Linear constraints supply the remaining gates. For the general Jordan-block argument see [Arithmetic in affine matrix orbits](Orbits.md), Theorem 3.

The tests here permit a wire to feed several constraints. They say nothing about the complexity of following a single prescribed orbit from a particular starting vector.
