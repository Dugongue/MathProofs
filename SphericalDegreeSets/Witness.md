# Universal path components of spaces of retractions

## A fixed manifold and a fixed homotopy contribution

Give the space of continuous retractions onto an embedded sphere the compact-open topology. Give its set of path components the quotient topology. We show that the latter space can encode arbitrary closed sets of infinite sequences, with a continuous choice of an actual retraction in every component. All the components, across all the problems encoded, have the same weak homotopy type.

Write $C_e\subseteq\mathbb Z^{\mathbb N}$ for the effectively closed set given by the $e$th enumeration of forbidden finite prefixes. The coordinate spaces have the discrete topology. Use the compact-open topology also for based maps and loop spaces.

**Theorem 1.** There is a single simply connected one-ended smooth open five-manifold $U$ with $H_3(U;\mathbb Z)=\mathbb Q$, computably indexed free second homology of countably infinite rank, and primitive classes $P+eR$ represented by embedded two-spheres $A_e$ in one compact stage, as follows. Put $\mathcal R_e=\operatorname{Ret}(U,A_e)$.

1. A fixed list of degree coordinates defines a continuous surjection $p_e: \mathcal R_e\to C_e$ with a continuous section $s_e$. Its fibers are exactly the path components. Consequently the topological space of path components is homeomorphic to $C_e$.
2. There is a zigzag of weak homotopy equivalences over $C_e$ between $\mathcal R_e$ and
$$
                     C_e\times\prod_{n\ge0}\Omega^2 S^3 .
$$
The same zigzag restricted to any one fiber is a weak equivalence there. In particular, at every retraction the homotopy group in dimension $k\ge1$ is isomorphic to $\prod_{n\ge0}\pi_{k+2}(S^3)$.
3. The identification of components in the full degree coordinates with $C_e$ and its inverse are computable uniformly in $e$. The section to actual continuous maps in part 1 is a topological statement. Every compact subset containing $A_e$ admits a retraction onto $A_e$.

The empty cases are allowed. No assumption about Diophantine definitions over number fields is used. The manifold will be chosen with a particular realization of the cup products. Pointwise existence of representatives would by itself give no continuous section.

## 1. Simultaneous representatives

We use the [integral quadratic realization](OpenFiveManifolds.md) and the [unique auxiliary coordinate construction](UniqueFibres.md) of this collection. Recall the ingredients. The latter gives a computable list of homogeneous integral quadratic equations $Q_i(x)=0$ in countably many variables. On the slice
$$
                     (1+3e)h-3s=1,\qquad h,s\text{ among the }x,
$$
their integer solutions are computably homeomorphic by coordinate projection to $C_e$, uniformly in $e$. The equation $hl=s^2$ forces $h=1,s=e$ on that slice. Forbidden prefixes are excluded by unique certificates for a nonzero sum of squares, with all extra coordinates determined continuously. The homology mark is $(1+3e)e_h-3e_s$ in the basis dual to the variables.

The geometric realization has a CW model $K$ consisting of a wedge of two-spheres indexed by the variables and three-spheres $b_j$, with four-cells attached by
$$
                 d_j b_{j+1}-b_j+W(P_j).
$$
Here $W$ replaces the monomials of a quadratic by Whitehead products. The positive integers $d_j$ run through the primes, each infinitely often. Write $L_0=1$ and $L_{j+1}=d_jL_j$. The two-sphere degrees $x$ are realizable exactly when the attaching equations have integral Hopf indices $y_j$ on the three-spheres satisfying
$$
                       y_j-d_jy_{j+1}=2P_j(x).
$$
Equivalently $\sum_j 2L_jP_j(x)$ in the profinite completion comes from a diagonal integer. These facts, the homotopy equivalence $K\to U$ on the indicated generators and the compact exhaustion by stages of wedge type are proved in the geometric realization.

We refine its choice of $P_j$. Work first in the free abelian group on **formal symbols** $E_i$ for the equations. Assign distinct primes $q_i$ to the symbols, reserving at least one other prime. Prescribe $T_{q_i}=E_i$, and $T_p=0$ otherwise. Choose each finite linear combination $B_j$ of symbols so that $S_j=\sum_{k<j}L_kB_k$ agrees with $T_p$ modulo $p^{v_p(L_j)}$ for every prime $p$. Indeed at a step with $p=d_j$ and $a=v_p(L_j)$, take
$$
              (L_j/p^a)B_j\equiv (T_p-S_j)/p^a\pmod p .
$$
Only finitely many symbols occur and the left coefficient is a unit modulo $p$. At all other primes the old precision is retained. Choose the assignment of primes with computable inverse on a decidable range.

Now substitute $Q_i$ for $E_i$ to obtain $P_j$. Enlarge each finite stage to include all variables needed at that step as in the geometric construction. The profinite sum on each input has components $2Q_i(x)$ at $q_i$ and zero elsewhere. Its being diagonal forces it to be zero by the reserved prime. Conversely, for a solution of every $Q_i$ one has
$$
                          P_j(x)=0\quad\text{for every }j.
$$
Thus the same Hopf indices $y_j=0$ work simultaneously on the entire solution space. This is the point of choosing the digits before substituting the quadratic forms.

Fix based degree maps on the two-spheres for each integer and use constant maps on the three-spheres. Choose cellular attaching representatives with finite support. For each four-cell the resulting boundary map depends on finitely many coordinates and is nullhomotopic for every solution. Choose a single filling for each realized tuple of those finitely many coordinates. The resulting maps on $K$ vary continuously in the compact-open topology, since a compact subset of a CW complex lies in a finite subcomplex and on each such subcomplex the maps are locally constant in the solution parameter. Precompose with one homotopy inverse $U\to K$.

Identify $A_e$ with an oriented $S^2$. The restriction of each resulting map to $A_e$ has degree one. It is locally constant as a map-valued function of the solution, since the image of $A_e$ in $K$ is compact. For each restriction choose a homotopy to the identity. The homotopies therefore vary continuously. Use a fixed retraction of $U\times[0,1]$ onto $U\times\{0\}\cup A_e\times[0,1]$, available by the closed smooth embedding. This gives simultaneous extensions of the homotopies and hence the continuous section $s_e$. Joint continuity here follows also by the compact-open exponential law since $U$ is locally compact Hausdorff. Individual degree readings are continuous because uniformly close maps on compact spheres are homotopic. The compact-stage assertion follows from the wedge models and primitivity, by homotopy extension on a stage containing the compact subset.

## 2. The contribution of the relative three-sphere maps

Fix $A=A_e$ and let $V=U/A$ pointed at the collapsed sphere. Set
$$
                G=\{g:U\to S^3:g|_A=1\}.
$$
Use maps into the unit quaternions. We claim $G$ is path connected and that restriction to a list of based two-spheres representing a complementary homology basis induces a weak equivalence
$$
                          G\longrightarrow\prod_{n\ge0}\Omega^2 S^3.
$$
The basepoints can be chosen at a fixed point of $A$, using paths to the representative spheres.

Indeed $V$ has the homotopy type of the homotopy cofiber of the map from $S^2$ to $K$ representing the primitive mark. This follows by cofibration and the model equivalence, since the Hurewicz isomorphism in degree two determines this map. Make an integral basis change on the two-sphere wedge placing the mark first, using a homotopy equivalence induced by sphere sums. The cofiber then deletes that sphere, projecting the Whitehead terms to the remaining wedge. Upon suspension all Whitehead products disappear. Thus for $k\ge1$, $\Sigma^k V$ splits up to homotopy as the wedge of the complementary $(k+2)$-spheres and the cofiber of the map of wedges of $(k+3)$-spheres given on generators by $d_j b_{j+1}-b_j$. The splitting can be chosen to preserve the complementary inclusions, by changing the attaching maps by homotopies.

For any abelian group $D$ write
$$
  \delta_D\colon \prod_{j\ge0}D\longrightarrow\prod_{j\ge0}D,\qquad
               (u_j)\longmapsto(u_j-d_j u_{j+1}).
$$
For finite $D$ this is bijective. Given right sides $v_j$, the formula
$$
         u_j=\sum_{i\ge j}(L_i/L_j)v_i
$$
has only finitely many nonzero terms for each $j$, as the products eventually contain the exponent of $D$. The same eventual vanishing forces a zero kernel. For $D=\mathbb Z$, the kernel is zero by divisibility.

In the cofiber sequence, mapping into $S^3$ gives zero on the cofiber if $\delta_{\pi_{k+3}(S^3)}$ has zero kernel and $\delta_{\pi_{k+4}(S^3)}$ is onto. The sign of the displayed attaching map merely negates these operators. Both requirements hold for $k\ge1$ by Serre finiteness above degree three. Thus the restriction on $\pi_k G=[\Sigma^k V,S^3]_\ast$ is an isomorphism. For $k=0$ use the unsuspended attaching sequence directly. The two-spheres contribute nothing on mapping into $S^3$, so injectivity at the source wedge uses just $\delta_{\mathbb Z}$. On its suspension the three-sphere summands of the original wedge suffice for surjectivity by $\delta_{\pi_4(S^3)}$. Exactness gives $[V,S^3]_\ast=0$. All mapping groups here are based and the passage from wedges uses products, including for infinitely many spheres. This proves the claim.

## 3. Lifting families of retractions

Realize $S^2$ as the unit imaginary quaternions. Use the conjugation action of $S^3$, as in the [Auckly–Kapitanski comparison of sphere maps](https://arxiv.org/pdf/hep-th/0411010#page=42). For any fixed retraction $f$ we prove directly that
$$
                   G\longrightarrow p_e^{-1}(p_e(f)),\qquad
                     g\longmapsto g f g^{-1}
$$
is a weak homotopy equivalence. The expression is pointwise. The image stays in the fiber by path connectedness.

The rotations taking $a\in S^2$ to $b\in S^2$ in this action form a principal circle bundle over the pairs $(a,b)$. Right multiplication by $\cos\theta+a\sin\theta$ gives the circle action and local Hopf sections give local trivializations. Its first Chern class is up to sign the difference of the two orientation generators, by restriction to a slice and to the diagonal, which has the identity section.

For another retraction $f'$ in this fiber all integral degree coordinates coincide by uniqueness in the quadratic construction. Thus $f^*\omega=f'^*\omega$ by universal coefficients and simple connectivity. The pullback circle bundle for $(f,f')$ has zero Chern class. A section equal to the identity on $A$ exists because $H^2(U,A;\mathbb Z)\to H^2(U;\mathbb Z)$ is injective, as $H^1(A;\mathbb Z)=0$. This gives a lift in $G$. In particular the fiber is path connected. Conversely a path cannot change any degree coordinate.

For a based $k$-sphere of retractions at $f$, $k\ge1$, lift relative to $A\times S^k\cup U\times\{\ast\}$, prescribing the identity. The sole obstruction to this circle-bundle section lies in
$$
 H^2(U\times S^k,A\times S^k\cup U\times\{\ast\};\mathbb Z)
                    \simeq H^{2-k}(U,A;\mathbb Z)=0 .
$$
The vanishing holds since $A,U$ are connected and $H^1(U;\mathbb Z)=0$. This gives surjectivity on homotopy groups. For injectivity lift a nullhomotopy on the $(k+1)$-disk with the given lifts on the boundary and identity on $A$ throughout. The obstruction group is now $H^{1-k}(U,A;\mathbb Z)=0$. The section obstruction statements use the ordinary relative obstruction theory for a circle fiber, whose higher homotopy groups vanish. This proves the fiber claim.

The promised zigzag is therefore
$$
 \mathcal R_e\ \longleftarrow\ C_e\times G\
        \longrightarrow\ C_e\times\prod_{n\ge0}\Omega^2 S^3 .
$$
The left map acts on $s_e(c)$ and the right map restricts to the complementary spheres. Both are weak equivalences since paths and connected parameter spheres project to single points in $C_e$. The continuous section of $p_e$ makes its induced bijection on the path-component quotient a homeomorphism. This proves Theorem 1. $\square$

## 4. One retraction space for an entire hierarchy of games

The preceding theorem lets us distinguish two kinds of observation on actual maps. A **degree stream** is the integer sequence read by restricting to a fixed computably indexed list of basis spheres. Equality of two streams compares the two degrees at every index. It is one specified infinitary operation.

**Theorem 2.** One may fix $U$, **one** embedded sphere $A$, a scalar degree $m$ and three degree streams $X,Y,Z$ on $\mathcal R=\operatorname{Ret}(U,A)$ with the following properties.

* Every effectively closed binary relation on $\mathbb Z^{\mathbb N}$ is represented by the pair $(X,Y)$ at a suitable prescribed value of $m$. The representing path component is unique for each pair in that relation. A second fixed value of $m$ implements the interleaving of two streams, again uniquely on components.
* For each $n\ge1$, truth of quantified conjunctions with $n$ alternating nonempty blocks of retraction variables, ending existentially, is complete for lightface $\Sigma^1_n$ if the first block is existential and $\Pi^1_n$ if it is universal. The only atoms needed are $m(f)=b$ for integer constants $b$ and equality between any two of the three designated streams of variables. Complements give the dual result for disjunctions of negated atoms ending universally.
* With only finitely many individual degree observations in each formula, even allowing arbitrary effective selections of those indices in the input and decidable matrices on the observed integers, every fixed finite prefix pattern has an upper bound arithmetical in a single complete analytic oracle. In particular it cannot be complete at the second projective level under computable many-one reductions.

**Construction.** Put $\mathcal B=\mathbb Z^{\mathbb N}$ and let $F_b$ for $b\ge1$ enumerate the effectively closed subsets of $\mathcal B^2$ by forbidden finite prefixes. Let $J(x,y)$ interleave $x,y$ in even and odd positions. The following is a single effectively closed subset of $\mathbb Z\times\mathcal B^3$, identified with $\mathcal B$ by rearranging coordinates.

$$
 \{(0,x,y,J(x,y)):x,y\in\mathcal B\}
 \ \cup\ 
 \{(b,x,y,0):b\ge1,\ (x,y)\in F_b\}.
$$

Indeed the tag is discrete, invalid tags can be excluded, and failures of the other conditions have enumerable finite evidence. Choose the one index for this set in Theorem 1 and retain its corresponding marked sphere. Read the four coordinates as $m,X,Y,Z$. In particular the stream $X$ ranges over the entire Baire space without imposing any restriction on a move. This last fact is essential for universal quantifiers. Interleaving is available on demand by a tag-zero witness with the two desired streams as its first two stream coordinates.

**Upper bound.** Quantification over maps can be replaced by quantification over these tuples, since every tuple lifts and all atoms are constant on path components. The tuple domain is arithmetically specified and stream equality is arithmetical. Restrict existential moves by conjunction and universal moves by implication. This proves the stated upper bounds.

**Lower bound.** We recall the normal form used here. A lightface projective predicate with $n$ alternating function blocks ending existentially can be written with one stream per block and an effectively closed final condition, uniformly in its integer input. Indeed the arithmetical matrix can be placed in number prenex form. Code witnesses for its existential number quantifiers as functions of the preceding universal number choices. Their tables can be added to the last existential stream. Failure of the resulting universal number tests is witnessed by a finite number tuple and a finite computation reading finitely many entries. This gives enumerable forbidden cylinders, equivalently enumerable forbidden prefixes. Natural-valued functions are identified with integer sequences by a computable bijection of their value sets.

Use one unrestricted retraction variable per block and read its $X$ stream. In the last existential block interleave all the move streams into one stream by finitely many tag-zero witnesses, using only stream equalities for the connections. Use one last witness of positive tag $b$ for the closed condition on this combined stream, ignoring its second argument in the definition of $F_b$. Its $X$ stream must equal the combined stream. One may instead require the second argument to be the zero stream within $F_b$, making the final auxiliary component unique as well. The index $b$ is computable from the predicate and its integer input. Every move stream is available. The extra coordinates of earlier moves cannot change the truth value because all later domains are independent and the payoff sees only the designated streams of those moves. Backward induction therefore gives the original truth predicate. This proves completeness, even with only one variable in each block before the last.

**Finite observations.** Each finite tuple of degree values on a single map is realizable precisely when an effectively closed set has a member, using the computable inverse in Theorem 1 on its domain. More explicitly, the desired finite outputs of a partial computable functional on a closed domain are an effectively open condition relative to that domain. One can guess finite termination witnesses and ask for a branch in the restricted tree. Thus a complete analytic oracle $H$ decides attainability uniformly. Moves now reduce to finite integer tuples, restricted by this oracle, giving the claimed arithmetical bound. Every such predicate is both $\Sigma^1_2$ and $\Pi^1_2$. One can existentially guess the entire characteristic function of $H$ and branch witnesses for all its positive answers, check all negative answers universally over possible branches, and use the guessed function in the arithmetical computation. This applies to the complement too. By the diagonal argument for a universal $\Sigma^1_2$ predicate, this intersection cannot contain a complete predicate for either side. $\square$

The contrast already occurs with two moves. The assertion that every stream is the first coordinate of some point in a specified effectively closed binary relation is a $\Pi^1_2$-complete test. On this one sphere it is just
$$
      \forall f\in\mathcal R\ \exists g\in\mathcal R\quad
                        m(g)=b\ \land\ X(g)=X(f).
$$
The second stream of $g$ carries the answer to the challenge. No claim of a continuous winning strategy follows from this truth test.

## 5. Composition and preservation of solutions

Suppose a finite or computably presented countable diagram has a stream at every vertex and an effectively closed binary relation, uniformly indexed, at every edge. Give the space of compatible assignments its subspace topology in the product of the vertex spaces. Unary closed restrictions can be imposed as binary relations on a repeated vertex.

Realize a vertex stream $x$ by a tag-zero component $(0,x,x,J(x,x))$, imposing $X=Y$ there. Realize each edge by its positive tag and the two endpoint streams. There is a unique assignment of components over each compatible stream assignment. The forward and inverse transformations are computable homeomorphisms by their coordinate formulas and Theorem 1. They commute with forgetting vertices and edges along subdiagram inclusions. The space of actual assignments of retractions subject to the same constraints also maps onto the compatible stream space with a continuous section, by applying the fixed section to each coordinate. Its fibers are exactly its path components, since paths can be chosen coordinatewise in a product and the conditions depend only on components.

Consequently concatenating two constraints while **retaining** the intermediate stream implements their fiber product over that stream, preserving the space of all intermediate witnesses. Forgetting the middle stream implements ordinary relational composition. The resulting visible relation need only be analytic. In fact every lightface analytic binary relation arises by forgetting one middle stream between two effectively closed constraints. Write the relation as $\exists z\,F(x,y,z)$ with $F$ effectively closed, let the middle stream encode $(y,z)$ by interleaving, and let the second constraint read back its even coordinates. This also explains why requiring the visible composite itself to have a single closed tag would be too strong.

These constructions leave the geometric objects and observations fixed. Their complexity comes from which degree streams have to agree, which can be discarded, and who chooses them.
