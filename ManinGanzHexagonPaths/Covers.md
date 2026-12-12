# Exact homotopy classes of extensions to the two-sphere

## A universal cover in dimension four

For a CW pair $(X,A)$ and $f:A\to S^2$, write $\mathcal E(X,f)$ for the extensions modulo homotopy fixed on $A$, with the quotient topology from the compact-open topology. We will distinguish existence of a map, its degrees and its entire relative homotopy class.

**Theorem A.** There is a fixed finite four-dimensional complex $K$ with $\pi_1 K=\mathbb Z$. In its universal cover $X$ fix two 2-spheres wedged at a vertex as $A$. For the based marking $f_e$ of degrees $(1,e)$, $e\in\mathbb N$, there is a homeomorphism
$$
\mathcal E(X,f_e)\ \cong\ [T_e]
$$
for the universal family of primitive recursive trees in [One free integer at each step](Infinite.md), §1. The identification is computable in both directions in the degree coordinates constructed below. There is a continuous choice of actual representatives. Every $f_e$ extends over every compact subset containing $A$, including when the left side is empty.

Consequently extension is $\Sigma^1_1$-complete. So is having uncountably many relative classes, even in a family with a prescribed computable extension. In the full family the existence of a class with computable degree sequence is $\Sigma^0_3$-complete, and existence with hyperarithmetical degree sequence is $\Pi^1_1$-complete. Dimension four is minimal for undecidability of existence in this fixed-pair problem. Theorem D in §5 gives the parity and dimension dichotomy for all sphere targets of dimension at least two.

**Theorem B.** The same homeomorphism holds on the universal cover of a fixed compact smooth six-manifold with boundary, or of its interior. On the universal cover of its closed double we obtain a retract on relative classes, hence the same existence test and compact extendability. All three fundamental groups downstairs are $\mathbb Z$.

[Čadek, Krčál, Matoušek, Vokřínek and Wagner](https://arxiv.org/abs/1302.2370) established the finite extension undecidability threshold for even spheres. [David Ganz, §15](https://hexagonmath.org/pdf/2612.00539v1) already obtains analytic completeness with compact extendability on an infinite cyclic cover of a closed smooth five-manifold, with the branch space a retract of the relative classes. His formulation allows a nontrivial kernel for the homomorphism onto $\mathbb Z$. Our focus is on a simply connected cover, exactness of the space of relative classes in dimension four, and the ranks at which finite classes disappear. The smooth conclusion uses a higher dimension.

## 1. Removing all ambiguity in the fillings

Start with a tree of edges with finitely many 2-spheres based at each vertex. Take a locally finite system of homogeneous quadratic equations $Q_i(x)=0$ over the integers in the sphere degrees. Group the equations into finite blocks supported on finite subtrees, locally finite also as subtrees. A finite set of original spheres at one vertex may be marked by specified based maps. The following construction works on a single vertex as well.

For each equation add two **unmarked** spheres with degrees $z_i^+,z_i^-$ in the same block. Replace the equation by
$$
2Q_i(x)+(z_i^+)^2=0,\qquad -2Q_i(x)+(z_i^-)^2=0. \tag{1}
$$
Addition forces both new degrees to be zero. Conversely each solution gives exactly one choice of the new degrees. Each new sphere occurs in just one cell.

Attach one 4-cell per equation. Use the Hopf map $\eta:S^3\to S^2$ for a square and the Whitehead product of the inclusions for twice a mixed term, transporting along the tree. Indeed $[\iota,\iota]=2\eta$ with suitable signs, and postcomposing $\eta$ by a degree $a$ map gives $a^2\eta$. The latter also follows by bilinearity and cancellation of 2 in $\pi_3 S^2$. Make sums by explicit pinching, giving each new Hopf summand its own ball. The $2Q_i$ part can be built entirely from Whitehead products, including self-products. Thus precisely the indicated degree assignments extend. The weak topology glues any simultaneous choices of fillings.

Here is the part that gives injectivity. By homotopy extension normalize any two maps with the same degrees on the 2-skeleton. First contract the map on the tree relative to the marked vertex, then use fixed based representatives on each sphere, constant on the new ones. Keep the given marking throughout. Over the resulting skeleton map each 4-cell has two possible components of fillings. In fact restriction from based maps on $D^4$ to based maps on its boundary is a fibration with contractible total space, using a basepoint on the boundary. On the null component the fundamental group of the base acts simply transitively on the components of each fibre. This group is $\pi_4 S^2=\mathbb Z/2$.

Run a loop of maps on a new sphere, based at its constant map, adjoint to $\eta$. In each cell where its Hopf summand occurs, this changes the filling component by
$$
\eta\circ\Sigma\eta\ \in\ \pi_4 S^2,
$$
the generator by suspension and the Hopf fibration (see [Hatcher, Chapter 4](https://math.uchicago.edu/~farb/algtop2023/Hatcher.pdf)). This calculation is at the constant dummy map. The other summands are fixed, and pinching adds a fixed map in the triple loop space, a homotopy equivalence onto the corresponding component. No cross term uses a new sphere.

Toggle the loop on the private sphere of each cell precisely when its filling components differ. All blocks can do this simultaneously. Lift the skeleton homotopy over the cells and join the resulting fillings to the desired ones relative to the boundary. Local finiteness gives a continuous homotopy on the entire complex. This proves uniqueness relative to the marking.

Degree readout is continuous since uniformly close maps on a sphere are homotopic. Conversely choose the fixed sphere representatives and a filling for each admissible finite tuple on each attaching support. On any compact set this choice depends on only finitely many discrete degrees. It is therefore a continuous section into the space of actual maps. For piecewise linear models one can find fillings by enumerating subdivisions and simplicial nullhomotopies, using a collar for the exact boundary. The topology on classes is exactly the subspace topology on the integer solutions.

**Finite consequence.** Every finite integral polynomial system admits a finite simply connected four-complex with a degree-one marking whose relative classes correspond bijectively to its integer solutions. Use an arithmetic circuit with unique intermediate values, homogenizing constants by the marked degree and linear terms by multiplication by it. In particular a Boolean circuit with the output required to be one gives precisely one class per satisfying input by imposing $x^2=x$ on the inputs and implementing AND and NOT by $xy$ and $1-x$. Using fan-in two, this gives a parsimonious #P-hardness construction with finite answer and polynomial size in the attaching-map encoding. It asserts no general bound on the number of Diophantine witnesses.

## 2. A two-sided periodic system with one marked time

Use the padded family of [One free integer at each step](Infinite.md), §3. Its tree has a copy of $T_e$ under the first digit 0 and arbitrarily long finite side chains. Its anchored runs are computably homeomorphic to $[T_e]$. Use the version with a parameter register $E$ propagated unchanged. There is no numerical parameter in the transition equations themselves. Each is of the form
$$
c+\ell(X)+m(Y)+B(X,Y)=0,
$$
with $\ell,m$ linear and $B$ bilinear. The initial state has $X_E=e$ and other entries $b_j+c_j e$ for fixed integers $b_j,c_j$.

Put copies of the vector $X_n$ and three scalars $h_n,a_n,p_n$ at every $n\in\mathbb Z$. Impose the following translation-invariant equations, squaring each displayed linear difference to make it homogeneous quadratic.
$$
\begin{aligned}
h_{n+1}-h_n&=0,&p_{n+1}-a_{n+1}+a_n&=0,\\
p_n(h_n-p_n)&=0,&a_n(a_{n+1}-a_n)&=0,\\
(h_n-a_n)X_{n,j}&=0,&
p_n(X_{n,j}-b_jh_n-c_jX_{n,E})&=0 .
\end{aligned}
$$
The last equation is for $j\ne E$ and the penultimate one for every $j$. Replace each transition equation by
$$
c a_n^2+a_n(\ell(X_n)+m(X_{n+1}))+B(X_n,X_{n+1})=0.
$$

Mark just $p_0=1$ and $X_{0,E}=e$. Then $h$ is identically one. The jump $a_0-a_{-1}=1$ forces $a_{-1}=0$ and $a_0=1$. Any nonzero value of $a$ persists forever to the right. Thus $a_n=[n\ge0]$ and $p_n=[n=0]$. All negative vectors vanish. Even at the transition from $-1$ to 0 the transition polynomials vanish automatically, since the bilinear term has a zero first argument. Starting at 0 the equations are exactly the anchored computation. This is a bijection in both directions with finite coordinate use.

On the integer line realize these blocks by §1, using identical choices at every translate. Quotient by the shift. The result is a finite complex with one circular 1-skeleton, 2-spheres and 4-cells. The cover just built is simply connected since its 1-skeleton is a tree. Equivalently one can construct the finite complex first by projecting the attaching maps and then lift its cells. If simplicial models are wanted, choose simplicial representatives after subdivision and attach mapping cylinders and cones. This preserves dimension and the marked homotopy type.

Every compact set lies in a finite interval of blocks. Use an arbitrarily long finite run from the root on the nonnegative part, allowing for the last edge, and the same zero past. This gives actual maps on all required cells. Sections 1–2 prove the claimed homeomorphism. The index classifications now follow from §6 of the companion paper. For the always solvable restriction, adjoin a disjoint computable branch by a first-digit tag and apply that construction to the other tag.

For minimality, let $(X,A)$ be any **fixed** CW pair of dimension at most three with the indicated marking subcomplex. Extendability is precisely membership of $(1,e)$ in
$$
\operatorname{im}\big(H^2(X;\mathbb Z)\longrightarrow H^2(A;\mathbb Z)\big)\ \le\ \mathbb Z^2 .
$$
Indeed represent a lifting class by a map to $\mathbb CP^\infty$ and move it into its 3-skeleton $S^2$ by cellular approximation. Match the exact marking by homotopy extension. The subgroup has a finite basis, so membership for this fixed pair is decidable. This argument gives no uniform procedure for finding the basis from an arbitrary infinite presentation.

## 3. How late can finite extensions fail?

Exhaust $X$ by intervals $[-s,s]$ containing their original spheres and all whole equation blocks indexed by $-s\le n<s$, including the new spheres for just these blocks. At each level keep the relative classes of extensions on the interval. Join them by restriction and adjoin a common root above level zero.

**Theorem C.** For the negative instances these trees of finite relative classes have well-founded ranks cofinal in the computable ordinals. Equivalently no fixed computable ordinal suffices to prune all negative instances by repeatedly deleting the nodes without surviving children, taking intersections at limits.

By §1 these trees have recursive presentations by finite degree tuples. Restriction discards coordinates. A branch supplies exactly the global degrees and hence a global map. For a negative instance the Kleene–Brouwer order on the recursive tree of compatible tuples is a computable well-order bounding its rank.

Conversely take finite descending sequences in any computable well-order. Their tree has root rank the order type. One can make the tree test primitive recursive by recording at each step the exact halting times of the membership and comparison computations and checking by bounded simulation. This preserves the tree up to isomorphism. Embed it below the 0 tag in the padded tree. For each node run the prescribed computation through verification of that node, stopping in the accepting verdict state **before** the next child is guessed, with the deterministic input there set to zero. This finite state prefix depends only on the node and extends the corresponding prefix for its parent. Distinct children give incompatible longer prefixes. Use the final time for $s$, completing the interval by the canonical past and the zero new degrees. This sends strict descent to proper descent in the tree of finite relative classes, sufficient for the rank lower bound by induction. The padded tree is still well founded. This proves Theorem C.

## 4. A closed smooth six-manifold

Use the whole finite quotient $K$ from §2. Each attaching class consists of Whitehead products of original based 2-spheres, with paths around the circle allowed, plus a Hopf map into one private sphere. The following handle construction is useful because ambient general position alone does not separate arbitrary 3-spheres in dimension five.

Start with the boundary connected sum $V$ of $S^1\times D^5$ and one $S^2\times D^4$ per unmarked or marked degree in the original quotient. It has the homotopy type of the 2-skeleton. Its boundary $N$ is a spin five-manifold, a connected sum of $S^1\times S^4$ and copies of $S^2\times S^3$. The inclusion induces isomorphisms on $\pi_1,\pi_2$ by the dual handles of index at least four.

**Attaching links.** In $N$ we can realize the finite list of sums by disjoint embedded 3-spheres with framings. First allocate a separate 5-ball for each product, repeating products with the required orientations. Inside it take the boundary $S^2\times S^2$ of a small tubular neighborhood of a standard 2-sphere with trivial normal bundle. The two factor spheres meet once in a standard four-dimensional crossing patch. Both are nullhomotopic in the ball.

Tube each factor, away from the crossing, to a separate embedded representative of its required based class in $\pi_2 N$. Such representatives can be taken simultaneously disjoint and away from the balls by general position in dimension five. Connecting arcs can be chosen disjoint from each other and all other cores, in prescribed relative path classes. In particular, after choosing a path to the crossing, each tube independently realizes the required translate around the circle. The two new spheres still meet in just the standard patch.

Each oriented rank-three normal bundle of a core is trivial. Its $w_2$ vanishes by the spin condition and $w_2(TS^2)=0$, and $w_2$ classifies these bundles over $S^2$. Choose trivializations matching the two normal directions within the product patch and its transverse direction there. A frame on a disk extends since one may adjust a global frame to agree on the contractible disk. Thicken in the first two directions on each sphere, using the original product neighborhood at the crossing and sufficiently small neighborhoods away from it. This embeds the ordinary plumbing of two trivial 2-disk bundles, diffeomorphic after rounding to $S^2\times S^2$ minus an open ball. Its boundary is an embedded $S^3$ representing the Whitehead product up to orientation, by the cell structure of the product. The unused transverse direction allows the prescribed local model along both cores.

Do this for all Whitehead terms, keeping their representatives, paths and plumbings away from the private summands. Each private $S^2\times S^3$ boundary summand can accommodate an embedded graph $q\mapsto(\eta(q),q)$. Put the connected-sum ball away from that graph. Its class in $V$ is exactly the Hopf summand because the $S^3$ factor bounds in $S^2\times D^4$. This uses the fact that each private sphere occurs just once.

Join the resulting 3-spheres for each sum by thin tubes along disjoint arcs with the chosen base paths. The arcs miss the other 3-spheres by general position. Pinching the tubes shows that the based classes add with the chosen transports. A zero attaching class can use a small standard sphere. The oriented normal 2-plane bundles over $S^3$ are trivial, so all attaching spheres admit framings.

Attach 4-handles to $V$ along this link to get $W$. Take a general-position embedded wedge representing the two based marked inclusions in the interior of $V$. The handle homotopy type is $K$, with the marked wedge carried to its specified classes. Indeed retract $V$ to a bouquet, use the computed attaching classes to identify the mapping cones, then adjust the equivalence on the marked wedge by homotopy extension. On universal covers this is a homotopy equivalence under the marked wedge. Here we use the relative Whitehead theorem for CW pairs (triangulate with the tame wedge as subcomplex). In particular one can take the inverse and homotopies relative to the wedge. Precomposition in both directions is continuous on compact-open mapping spaces and induces mutually inverse homeomorphisms on the quotient spaces. Compact extendability transfers by taking compact images under the equivalence. Pushing a boundary collar inward away from the marking gives the same conclusions for the interior.

Now double $W$ along its boundary. The boundary is connected and surjects on $\pi_1 W$ by the dual handles, all of index at least two. Van Kampen gives $\pi_1(DW)=\pi_1 W=\mathbb Z$. Inclusion of one half and folding onto that half lift to a section and retraction on universal covers. Precomposition gives continuous maps on relative classes whose composite on the classes of the first half is the identity. Restriction gives necessity, and composition with the lifted fold gives sufficiency, also on compact subsets. This proves Theorem B.

## 5. The dimension and parity dichotomy

The same construction gives a general threshold for marked degrees. Fix $k\ge 2$ and a dimension bound $d\ge k$. The marking is a finite wedge of $k$-spheres, with degrees as input and target $S^k$. Each pair is fixed, possibly infinite, and has dimension at most $d$.

**Theorem D.**

* If $k$ is odd or $d<2k$, the set of extendible markings on every such pair is a finite union of cosets of a single subgroup of the degree lattice. In particular it is decidable for each fixed pair.
* If $k$ is even and $d\ge2k$, a single universal cover of a finite $2k$-complex with fundamental group $\mathbb Z$ has a $\Sigma^1_1$-complete test with two spheres, degrees $(1,e)$, and extendability on every compact subset. The same existence result holds for the universal cover of a closed smooth $(2k+2)$-manifold with fundamental group $\mathbb Z$.

This is a worst-case statement over fixed pairs. The first part does not require a covering action, or give a uniform algorithm to extract the cosets from an infinite description.

**Proof of the first part.** Write $P=K(\mathbb Z,k)$, with bottom sphere and a finite-type CW model. On the $d$-skeleton of $S^k\times P$ there is a map to $S^k$ that is the identity on $S^k\times *$ and has positive degree $m$ on the other bottom sphere. Here are details of the finite obstruction argument, following [Manin, Lemma 3.3](https://arxiv.org/pdf/2007.10632#page=7).

Start on the $k$-skeleton with degrees $(1,1)$, using a model of $P$ built from $S^k$ by cells in dimensions at least $k+2$. There is no $(k+1)$-cell. At each next step through dimension $d$, the obstruction to extending from the $j$-skeleton up to modification on $j$-cells is in
$$
H^{j+1}(S^k\times P,S^k\times *;\pi_j S^k),\qquad k<j<d .
$$
The coefficient group is finite by [Serre's finiteness theorem](https://pi.math.cornell.edu/~hatcher/SSAT/SSch1.pdf#page=32) in exactly the range needed here. Equivalently one can lift through successive Postnikov stages, keeping the map on the first sphere fixed. The relative group splits naturally into the reduced cohomology of $P$ in degrees $j+1$ and $j+1-k$ with these coefficients, by the cellular product with a sphere. Both degrees are positive. Multiplication by some positive integer on $P$ kills both components of this particular obstruction by Manin's lemma, taking successive multiples if needed. Precompose by the identity times a cellular approximation of this multiplication. This preserves the first sphere, multiplies the second degree and permits extension to the next skeleton. Induction gives the map.

Let $L$ be the image of $H^k(X;\mathbb Z)$ on the marked wedge. Every extendible vector belongs to $L$. Pair any extending map with a map $X\to P$ representing a chosen cohomology class and apply cellular approximation and the constructed map. This adds $m$ times the restriction vector to the original degrees. Homotopy extension matches any prescribed representatives on the wedge. Thus the extendible subset of $L$ is invariant under translation by $mL$, proving the claim since $L/mL$ is finite.

**Proof of the second part.** Use the periodic quadratic equations in §2 before adding the private spheres. Replace each variable sphere by $S^k$, each 4-cell by a $2k$-cell and each term $b x_i x_j$ by $b$ times the Whitehead product of the two inclusions, allowing repeated indices. On mapping to $S^k$ the obstruction is precisely $Q(x)[\iota_k,\iota_k]$. The Whitehead square has Hopf invariant $\pm2$ for even $k$, hence infinite order. This enforces the equations exactly. The earlier compact and global existence proofs apply unchanged. The branch space is again a retract on classes by local choice of fillings. Only for $k=2$ have we proved the full homeomorphism by the added spheres.

For the smooth version start with $S^1\times D^{2k+1}$ and summands $S^k\times D^{k+2}$. In the $(2k+1)$-dimensional boundary use the same local $S^k\times S^k$ template around a standard $S^k$ in a ball. The boundary is stably parallelizable since the initial handlebody can be built as a boundary connected sum of standard tubular neighborhoods in Euclidean space, joined by tubes. Each core has stably trivial normal bundle of rank $k+1$, hence trivial over $S^k$ by the stable range. Two $k$-spheres can be separated there by general position and connecting arcs miss $(2k-1)$-spheres. The plumbing gives an embedded attaching $(2k-1)$-sphere with trivial oriented normal 2-plane bundle. Attach $2k$-handles and double as in §4. There are no private Hopf summands needed. This proves the theorem.
