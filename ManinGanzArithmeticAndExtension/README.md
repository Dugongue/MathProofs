# One input, three extension problems

## A synthesis of four papers on arithmetic and extension

Varying one marked sphere on a fixed universal cover can give three independently prescribed extension problems, subject only to inclusion and their natural complexity bounds. We prove this in §1 and match the first problem with retractions, orbits and integral points in §2. Section 3 gives a quantitative consequence. Even when every input has a Lipschitz extension, the least possible extension constant can eventually exceed every computable function of the input.

| Paper | Principal result used here |
| --- | --- |
| [Natural local equivalence and the exact finite descent set](Local.md) | A smooth family with the finite-ring functor of affine space and an explicit integral étale Brauer–Manin set still represents arbitrary integer equations. |
| [Integral representation schemes](Geometry.md) | A single extra relation in a fixed finitely presented Kazhdan group realizes this family as the scheme of homomorphisms fixing a marked subgroup. The relation varies in one profinite automorphism orbit. |
| [Arithmetic from a single group orbit](Dynamics.md) | Two simultaneous observations recover arithmetic in every finitely generated linear group over a number field containing a nonsemisimple element. In dimension two the paper also classifies positive existential feasibility for a single orbit relation of a commuting group containing such an element. |
| [The first rational relation on covers](Covers.md) | A tree argument gives decidability below the first relation for virtually free decks. At that relation a geodesic in any infinite finitely presented deck group carries an arbitrary analytic existence problem. |

## 1. A realization theorem

Let $G$ be any finitely presented group containing $\mathbb Z^2$. Let $Y$ be any simply connected finite simplicial complex whose first rational cohomology relation, in the sense of [Covers](Covers.md), has finite degree $D$. Let
$$
A\subseteq B\subseteq C\subseteq\mathbb N
$$
be any three sets with $A$ computably enumerable, $B$ arithmetical $\Sigma^0_2$, and $C$ effective analytic $\Sigma^1_1$. The sets need not be complete in their respective classes.

**Theorem.** There is one finite connected complex $K$ of dimension $D$ with $\pi_1 K=G$, a fixed finite bouquet of marked spheres in its universal cover, and maps from the bouquet to $Y$ varying only by the multiple $e$ of one fixed sphere class. For every $e$ the marking extends over its union with every compact subset. On the entire universal cover the following equivalences hold.

| Extension required | Exactly which $e$ work |
| --- | --- |
| A map descending to $K$ | $A$ |
| A map descending to some finite-sheeted cover of $K$ | $A$ |
| A map whose unrestricted homotopy class has finite deck orbit | $A$ |
| A uniformly continuous map | $B$ |
| An arbitrary continuous map | $C$ |

Use the lifted piecewise Euclidean length metric and any compatible metric on $Y$. We choose the markings by continuous representatives, carried on a bounded number of spheres independently of $e$. We can also use Lipschitz representatives and Lipschitz extensions in the fourth row, with the bound allowed to depend on $e$.

For example one can take **$G=\mathrm{SL}_4(\mathbb Z)$ and $Y=S^2$**, hence $D=4$. To have all three complexities complete simultaneously, partition the inputs into three computable infinite columns. On the first put a complete computably enumerable problem in $A$ and include everything in $B,C$. On the second take $A$ empty, put a complete $\Sigma^0_2$ problem in $B$ and include everything in $C$. On the third take $A,B$ empty and put a complete $\Sigma^1_1$ problem in $C$.

**Uniform version.** Even the dependence of $K$ on the three sets can be removed if the input multiple may encode the three indices. Take universal sets $U_1,U_2,U_3$ for the three indicated classes, evaluated on the corresponding index and input from a coded quadruple $(i,j,k,e)$. Apply the theorem once to $U_1$, $U_1\cup U_2$, $U_1\cup U_2\cup U_3$. These have the required complexities since the classes are nested and closed under finite unions. On the slice of any three indices naming nested sets the unions recover precisely the original three sets. One can even use a multiple affine in $e$ for each fixed triple, by coding the quadruple as $2^{\langle i,j,k\rangle}(2e+1)$ and assigning zero to none of the sets.

### Proof

Use the presentation, constant spheres, transported parameter, and local arithmetic construction of [Covers, §§4–5](Covers.md). Add two commuting generators $a,b$ for the given embedded $\mathbb Z^2$ by defining relators if necessary. Their right steps decompose the vertices into disjoint square grids. No recognition algorithm for these grids is needed.

Mark also a free integer sphere with readout $q(o)=1$ at the identity. Use a selector in $\{0,1,2\}$ with equal values across each edge. Thus all vertices use the same one of the following alternatives. The selector and implications are ordinary finite disjunctions of systems of integer equations, as in [Covers, §4](Covers.md). Leave unused tracks free.

**First alternative.** At every vertex require $P(e,x)=0$, for a fixed integer polynomial representing $A$ by existential integer witnesses. A single solution on the whole cover implies $e\in A$ by reading one vertex. Conversely a witness can be copied identically everywhere with $q=1$. The sphere representatives, constant connecting paths and private fillings can all be chosen on the quotient. In particular the map descends all the way to $K$.

**Second alternative.** Write $e\in B$ as the existence of $m\ge0$ for which a fixed deterministic machine on unary input $(e,m)$ never halts. Such a machine searches for a counterexample to the universal clause in a $\Sigma^0_2$ definition. Give $m$ one nonnegative track constant across all edges. On each grid enforce the following translated rules with horizontal direction $a$ and future direction $b$.

* A horizontal coordinate label is constant vertically, with permitted horizontal transitions $LL,LO,OR,RR$. A time label is constant horizontally, with permitted future transitions $PP,PI,IF,FF$. Wherever $q=1$ require the label pair $(O,I)$.
* On the initial row $I$ put two nonnegative counters. They are zero on $L$ and equal $e,m$ at $O$. On entering or continuing in $R$ each counter becomes its predecessor minus one, truncated at zero. Write two tape bits according as the counters are positive. Thus the two unary strings start at the origin and have the prescribed lengths. Use a separate origin symbol and start the unique head there.

* From each $I$ or $F$ row to the next impose the finite radius-one space-time rules of the machine, with a halting head forbidden. A cell records its symbol and either no head or the head state. The triple consisting of the cell and its two neighbors determines the next record under a single machine step. Only triples reached from single-head rows matter. Pre-initial rows need no machine rules.

At the identity both distinguished labels occur. The allowed transitions force exactly one marked column and one initial row on this grid. Induction on time forces the machine history, hence nonhalting. Conversely if $m$ witnesses membership, choose one center per grid, taking the identity in its grid, and repeat the same history on all of them. Take $q=1$ at centers and zero elsewhere. All tracks have finite ranges for fixed $e,m$. There are only finitely many local tuples, so the auxiliary arithmetic witnesses, sphere representatives and cell maps can all be chosen from finite lists. This yields a uniformly continuous map. More explicitly, choose piecewise linear representatives on the marked spheres and for each local block use relative simplicial approximation, retaining the chosen boundary values. Finitely many shapes and maps give one Lipschitz bound in the lifted length metric. The same argument applies to the first alternative.

There is no homotopy class with finite deck orbit in this second alternative. Such a class would be fixed by some positive power of $a$. On translated spheres all its readouts would then be invariant by that power, because $Y$ is simply connected. This contradicts uniqueness of the marked column through the identity grid.

**Third alternative.** Use the geodesic and periodic system of [Covers, §4](Covers.md) for $C$. Take a uniformly effectively closed family with nonemptiness set $C$, leaving its first visible stream arbitrary. Such a family is given by the infinite paths through a recursive family of trees on finite integer sequences. If the periodic system uses a universal index $i(e)$, introduce its value at each vertex using a fixed Diophantine graph for this total computable function. Use this value for the machine pin. This substitution also works on every finite window.

By [Covers, §§4–6](Covers.md) this alternative is feasible exactly on $C$, and feasible on each compact piece for every input. In every global solution the clock takes all integer values on a line. Represent that track by a free sphere with the integer readout of §4 there. This excludes a finite orbit of the class, which would give only finitely many readouts on translates of any one sphere.

It also excludes uniform continuity. Indeed the restrictions of a uniformly continuous map to translates of one fixed parametrized sphere are equicontinuous since deck transformations are isometries. Arzelà–Ascoli gives compact closure in the uniform topology. Homotopy class is locally constant there, by interpolating close maps in a Euclidean neighborhood retract of $Y$. Thus only finitely many homotopy classes can occur. The integer readout is a function of the unbased class by simple connectivity. This contradicts the clock.

Each test uses only translated finite blocks as in the cited construction. Auxiliary systems in a disjunction can be assigned arbitrary unused variables and witnesses for the chosen true alternative. The constant spheres and the parameter propagate irrespective of the selector. The quotient complex is finite and none of the added pieces changes the prescribed fundamental group. Any map descending to a finite cover has a finite deck orbit even before taking classes. Combining the three cases and the inclusions $A\subseteq B\subseteq C$ proves all the equivalences. $\square$

### Why these are the general upper bounds

A finite-sheeted witness can be enumerated by finite permutation actions of the presentation, finite simplicial approximations and homotopies on the finite marking. We assume the bouquet projects injectively, as in this construction. For a map descending to a finite cover one can take a normal finite-index subgroup by passing to the core.

For uniform continuity one subdivision depth of the lifted triangulation suffices for simplicial approximation **on the entire cover**. Indeed the lifted mesh tends uniformly to zero, so the image of every closed vertex star lies in an open star of the target by the Lebesgue number lemma. Select the corresponding target vertices. The map on the marking is then homotopic to the prescribed map. Conversely a simplicial map at a fixed depth has a uniform Lipschitz bound by the finite shapes. A homotopy on the finite marking can be extended while retaining uniform continuity. Work on a finite closed star neighborhood in a further subdivision, fixing its frontier, disjoint from the marking. Homotopy extension there gives a map unchanged outside a compact set. Uniform continuity follows by compactness of a larger closed neighborhood and the original uniform bound away from the modified set.

Guess the depth, finite vertex data on the marking and a finite homotopy certificate there. For fixed guesses existence of a whole simplicial labeling is a closed finite-alphabet constraint problem with effectively enumerable constraints. Index lifts by words, enforcing equality whenever a proof of word equality appears. Inconsistency has a finite certificate by compactness, discoverable by finite search. Thus the upper bound is $\Sigma^0_2$. For general continuous maps the code by successive approximations gives the $\Sigma^1_1$ upper bound of [Covers, §7](Covers.md). The examples attain the three bounds on a single problem.

### Passage to closed manifolds

The realization also holds on the universal cover of a fixed closed smooth $(2D-2)$-manifold with group $G$, with the marked bouquet embedded. Use [Covers, §8](Covers.md) for the same arithmetic blocks. The maps from the quotient complex into the double and back can be chosen under the bouquet, inducing inverse identifications of fundamental groups. Precomposition on lifts commutes with the group actions, so finite orbit and descent transfer both ways. Choose Lipschitz maps on the compact models by relative approximation in compatible triangulations. Their lifts preserve Lipschitz and uniformly continuous extension. Compact sets have compact images in either direction. In particular the $S^2$ example works on a closed six-manifold.

## 2. Matching the finite-cover problem with the other three papers

Now fix $G=\Lambda=\mathrm{SL}_4(\mathbb Z)$. The elementary matrices in positions $(1,2)$ and $(1,3)$ give the required copy of $\mathbb Z^2$. Use the very same $P$ defining $A$ in the first alternative. The following objects are fixed before $e$ is given.

* The source complex or closed manifold and target of §1.
* A perfect finitely presented Kazhdan group $\Delta$ containing $\Lambda$ and two elements $r,s\in\Delta$.
* A smooth family $\mathcal X$ with parameter $e$ from [Local, equation (1)](Local.md).
* A positive existential formula $\Phi(e)$ with rational affine equations and the orbit relation of the diagonal action of $\Lambda$ on two copies of $\mathbb Q^4$.

**Corollary.** Extension descending to a finite cover, membership in $A$, truth of $\Phi(e)$, existence of an integral point on $\mathcal X_e$, and existence of a retraction $\Delta\to\Lambda$ killing $rs^{-e}$ are all equivalent. In fact the scheme of homomorphisms killing this word and restricting to the standard frame **is** $\mathcal X_e$. The words lie in one orbit of continuous automorphisms of $\widehat\Delta$ fixing $\widehat\Lambda$ pointwise.

**Proof.** Use $\Delta=D_4(\mathcal O(\mathcal X))$, $r=x_{12}(t)$ and $s=x_{12}(1)$ with parameter coordinate $t$ as in [Geometry, §6](Geometry.md). Its proof works for any $A$ by replacing the chosen polynomial. The fixed frame excludes the trivial and dual pieces on every nonempty component of a test ring, and forces the projective conjugator to be the identity by the uniqueness of the frame. The remaining datum is exactly a point satisfying $t=e$. The statement on completions follows from the natural local isomorphism over $t$ and translation of $t$ on the completed polynomial ring.

In the orbit formula write $v_1,v_2$ for the first two standard basis vectors. The single simultaneous atom
$$
(v_1,xv_1)\ \sim_\Lambda\ (v_1+t v_2,\ xv_1+z v_2)
$$
says exactly $t\in\mathbb Z$ and $z=tx$. The first output is integral, the second follows by linearity, and an elementary transvection supplies the converse. This is the integral instance of the mechanism of [Dynamics, §4](Dynamics.md). Use $x=z=0$ to require integrality, then use one atom per multiplication in $P$ and affine equations for sums. This yields one fixed formula with free input $e$. The integral image calculation and §1 finish the proof. $\square$

Thus for **every** input, even when no finite-cover extension exists, the associated retraction scheme admits all of the following.

* A continuous retraction on profinite completions of the quotient by the word, and extension of every finite-group homomorphism of the marked subgroup.
* A natural identification of its functor on finite rings with the functor of affine space of one fixed dimension.
* Points over every proper overring of $\mathbb Z$ in $\mathbb Q$ and integral adelic points passing étale Brauer–Manin over every profinite tuple of the original unknowns $x$.

In the last assertion we have an exact description of the surviving finite components, given by $Q=w=0$. By [Local, §§5–8](Local.md), one double cover with algebraic Brauer tests upstairs recovers precisely this set. Ordinary Brauer–Manin together with all abelian finite descent and any fixed finite collection of further lifting tests leaves a strictly larger set.

The identifications through $P$ are equivalences of **existence** problems. The stronger scheme identification concerns the marked representations. No homeomorphism of all the different witness spaces is asserted. The synthesis is unconditional given the cited mathematical inputs, including the earlier manuscripts in this project. Only the separate higher-rank decidability implication in [Dynamics, §6](Dynamics.md) uses the announced effective Subspace assertion. These are research drafts and their priority and proofs remain open to independent review.

## 3. A quantitative consequence when every input works

**Theorem.** There is a fixed closed smooth six-manifold with fundamental group $\mathrm{SL}_4(\mathbb Z)$ and a fixed embedded bouquet of 2-spheres in its universal cover with the following property. For every $e\ge0$ a specified marking to the round $S^2$ has a Lipschitz extension. The markings can be chosen with Lipschitz constants $O(e+1)$. Yet the infimum of the Lipschitz constants of extensions eventually exceeds **every total computable function** of $e$.

**Proof.** Use just the second alternative of §1. Take the nonhalting test for a pair $e,m$ to mean that every binary program of length at most $e$ which halts on empty input does so in at most $m$ steps. A fixed machine can search for a violation by dovetailing and halt upon finding one. There is always a suitable finite $m$ since the program list is finite. No numerical estimate for $m$ is needed.

The least suitable $m$, denoted $M(e)$, eventually exceeds every total computable function $f(e)$ with natural values. Fix an ordinary programming language with a universal interpreter and self-delimiting integer literals. For each $e$ one can specify a program with the fixed code for $f$, the binary literal $e$ and a loop taking more than $f(e)$ steps after finding that value. Its length is $O_f(1)+O(\log(e+2))$, hence at most $e$ for all sufficiently large $e$. This proves the assertion directly.

Represent the track $m$ by a free 2-sphere at each vertex. For $Y=S^2$ the surjection $\pi_2(S^2)\to\mathbb Z$ is degree up to sign. Thus at the identity every extension has absolute degree at least $M(e)$ on this one auxiliary sphere. After passage to the manifold this is a fixed Lipschitz parametrized sphere $\sigma$ obtained by composition with the map into the double. The marking can use the degree $e$ map multiplying longitude by $e$ and preserving colatitude for $e>0$, and the constant map for zero. With the other marked maps fixed and the bouquet embedded with separated tangent directions, the asserted linear upper bound for the marking follows. One may equally use based piecewise linear degree maps on the suspension of a polygonal circle. For each accepted $m$ the finite list construction gives an extension of finite Lipschitz constant.

For any $L$-Lipschitz extension $F$, the area bound for degree on the unit sphere gives
$$
M(e)\ \le\ |\deg(F\circ\sigma)|\ \le\ L^2\operatorname{Lip}(\sigma)^2 .
$$
This follows by integrating the absolute Jacobian, or by the area formula. The same inequality holds for the infimum. Applying the domination assertion to any integer constant greater than $\operatorname{Lip}(\sigma)^2$ times the square of a proposed computable bound gives the conclusion. $\square$

Here existence by itself has the constant answer yes. The obstruction is entirely in the size of the extension.
