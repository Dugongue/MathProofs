# Closed constraint games and exact codimensions of solvability

Work over an algebraically closed field $k$. Dimensions and existence statements concern geometric points. The first result gives a numerical answer before computing a single solution. The next sections supply classes of tests to which it applies. No characteristic-zero hypothesis is needed.

## 1. A formula for simultaneous solvability

Let $X$ be a nonempty irreducible projective variety. For each member $i$ of a finite set $I$, take a morphism $\phi_i:X\to\mathbf P(V_i)$ and a nonempty closed affine cone $C_i\subset W_i$ of codimension $c_i$. All vector spaces are finite dimensional. The coefficient space is

$$
 T=\prod_i\operatorname{Hom}(V_i,W_i).
$$

Ask for one $x\in X$ with $A_i v_i\in C_i$ for all $i$, where $v_i$ represents $\phi_i(x)$ and $A\in T$. The choice of representative is immaterial. Write $\rho(J)=\dim\phi_J(X)$ for the dimension observed by the joint map for $J\subseteq I$, with $\rho(\varnothing)=0$.

**Theorem 1.** The successful coefficient tuples form a closed cone of codimension exactly

$$
 \delta=\max_{J\subseteq I}\left(\sum_{i\in J}c_i-\rho(J)\right).
$$

In particular **every** tuple succeeds if and only if $\delta=0$. If so, the solution set for a general tuple has dimension $\dim X-\sum_i c_i$. For reducible $X$ take the minimum of the defects computed separately on its irreducible components to get the codimension. One component must pass every inequality for universal success.

For scalar equations compare [Monin on consistency varieties of linear series](https://arxiv.org/abs/1902.05119). The projection dimensions below also govern [positivity of multidegrees, Castillo, Cid-Ruiz, Li, Montaño and Zhang](https://arxiv.org/abs/2005.07808). We give the reduction for arbitrary cones, including cones with components of unequal dimension.

**Proof.** Incidence in $T\times X$ is closed by homogeneity and projects properly to $T$. On charts normalizing one component of each $v_i$ to one, evaluation at the representatives is a split projection in the coefficient coordinates. Thus incidence has dimension $\dim T+\dim X-\sum c_i$. With only the tests in $J$, work over $\phi_J(X)$ instead of $X$. This gives the lower bound $\delta$ on the success codimension.

We need integers $0\le b_i\le c_i$ with $\sum b_i=\sum c_i-\delta$ such that $b_i$ hyperplanes in each $\mathbf P(V_i)$ can be chosen to cut $X$ jointly in dimension $\dim X-\sum b_i$, with nonempty intersection. Here are details.

Take the coordinate ratios of each $\phi_i$ in a chart meeting the generic point, as a finite set $E_i$ in the algebraic matroid of $k(X)/k$. The rank of $\bigcup_{i\in J} E_i$ is $\rho(J)$ by the function field description of the image. Use $c_i$ copies of the list $E_i$. Adjoin the same $\delta$ fresh independent transcendentals to every list in a field extension. Every subcollection of lists has union of rank at least its size by the definition of $\delta$.

These lists admit independent representatives. Induct on the list count. A nonempty proper subcollection having rank exactly its size can be solved first. Contract its independent representatives, which span its union, and apply induction to the remaining lists using the rank inequalities for unions with that subcollection. If none is tight, select any nonloop from one list and contract it, decreasing all other ranks by at most one. The single-list and empty cases are immediate. Removing the fresh representatives leaves at least $\sum c_i-\delta$ independent coordinate ratios. Keep exactly that many, with $b_i$ in group $i$.

The corresponding functions on a common open set give a dominant map to affine space. A general value therefore cuts that open set in the expected dimension. For the hyperplanes giving this value there is a point of intersection with local fibre dimension $\dim X-\sum b_i$ in the common chart. To check the whole intersection for general hyperplanes, use the incidence over $X$ with ordered hyperplanes, one independent choice per slot. It is irreducible as a product of projective bundles over $X$ and has dimension equal to the hyperplane parameter dimension plus $\dim X-\sum b_i$. The local fibre dimension just exhibited forces dominance by the fibre dimension inequality. Hence the general fibre is nonempty of exactly the desired dimension. This avoids any separability assumption.

Choose such hyperplanes and write their linear equations as maps $V_i\to k^{b_i}$. Embed $k^{b_i}$ in $W_i$ with image meeting $C_i$ only at zero. A general subspace works since $b_i\le c_i$, by the projective dimension count, including the cases $b_i=0$ and $C_i=\{0\}$. The composites give a tuple with precisely the hyperplane intersection as its solution set. Replace each $C_i$ by an irreducible component of largest dimension. These are cones containing zero, so this tuple still has the same fibre. The resulting incidence is irreducible by the local product description and has the dimension computed above. Its generic fibre over its image has dimension at most $\dim X-\sum b_i$. Thus the image has codimension at most $\sum(c_i-b_i)=\delta$, giving equality. When $\delta=0$, the full incidence dimension and the dominant component just used give the asserted generic fibre dimension. $\square$

### Composition and scope

The successful set in $T$ is itself a cone containing zero. It can be fed as a single test to a parent problem. At each node of a finite tree use fixed projective data and allow the linear maps into its child coefficient spaces to range independently when computing its codimension. The formula evaluates the root codimension recursively from the leaf codimensions and the node projection dimensions. At a given input only the root coefficients are chosen externally. A witness assigns a parameter to each node, whose evaluations supply the coefficients for the next nodes. This follows by induction, since different child problems have separate witnesses. One cannot ignore ties among coefficients or reuse one witness as two independent ones.

For $X=\prod_j X_j$ irreducible with $\phi_i$ a Segre embedding of the coordinates indexed by $S_i$ after fixed projective embeddings, $\rho(J)=\sum_{j\in\cup_{i\in J}S_i}\dim X_j$. The test becomes an ordinary capacitated matching calculation. Scalar multilinear tests on projective spaces include the known product-state satisfiability criterion for qudits with weighted systems of distinct representatives. See [*An Unholy Trinity*, ITCS 2026](https://drops.dagstuhl.de/storage/00lipics/lipics-vol362-itcs2026/html/LIPIcs.ITCS.2026.7/LIPIcs.ITCS.2026.7.html). Other leaves can impose membership in a tensor border-rank cone, a fixed orbit closure stable under scaling, or the set of successful strategies below. Only their codimensions enter the numerical criterion. Computing those codimensions can itself be hard.

## 2. Exact cost of a kernel that can adapt to a challenge

Let $m\ge n>r\ge0$ and $\ell\ge1$. Given $\ell$ matrices $M_j$ of size $m\times n$, an adversary supplies $[z]\in\mathbf P^{\ell-1}$. After seeing it, choose an $(n-r)$-plane killed by $\sum z_j M_j$. Let $C$ denote the cone of tuples for which this is always possible.

**Theorem 2.** The codimension of $C$ is

$$
 c=(\ell m-r)(n-r).
$$

This equals the cost of requiring a single such plane before seeing $z$. For $m>n$ the unique component of largest dimension is the common-kernel locus. For $m=n$ and $\ell\ge3$ the largest components are the common-kernel locus and its transpose, possibly coincident.

The underlying variety concerns linear spaces of matrices of bounded rank. Compare [Chan and Ilten on Fano schemes of determinants](https://arxiv.org/abs/1312.2577), [De Terán and Dopico on matrix pencils](https://gauss.uc3m.es/fdopico/papers/SIMAX2008-kronorbits.pdf), and [Makam and Wigderson on singular tuples](https://www.math.ias.edu/~avi/PUBLICATIONS/MaWi2019.pdf). We include the dimension argument to make the application independent of any full classification of components.

**Proof.** The condition is that every combination has rank at most $r$. It is closed by taking the coefficients of the $(r+1)$-minors in $z$. Stacking the matrices and imposing rank at most $r$ gives a closed irreducible subset of codimension $c$ by the ordinary determinantal formula. That formula follows by factoring through $k^r$ and counting on the rank-$r$ open set, where the change of basis group has dimension $r^2$.

Stratify by the maximum combination rank $s\le r$. To bound the dimension of each irreducible component of a stratum, take a fixed change of basis among the $\ell$ matrices so that the first matrix $A$ has rank $s$ on a dense open in the component. Indeed choose a combination attaining rank $s$ at one point. This change preserves the stratum and the common-kernel condition. The first matrix costs $(m-s)(n-s)$ dimensions.

By row and column operations normalize its nonzero block to $I_s$ at the upper left, with all other entries zero. For each further matrix write

$$
 B=\begin{pmatrix}D&E\\ F&G\end{pmatrix}
$$

in the corresponding blocks. The Schur complement in $A+tB$ gives

$$
 G=0,\qquad FD^jE=0\quad(j\ge0)
$$

by expanding over $k[[t]]$. Thus $U=\sum_{j\ge0}D^j\operatorname{im}E$ is $D$-invariant and is killed by $F$. Fix $u=\dim U$. Allowing any witness $U\in\operatorname{Gr}(u,s)$ costs no net dimension for invariance, since the Grassmannian dimension $u(s-u)$ cancels the same number of conditions on $D$. Conditions on $G,E,F$ then have total codimension

$$
 (m-s)(n-s)+(s-u)(n-s)+(m-s)u=m(n-s)+u(m-n).
$$

This is a lower bound on the cost of $B$ after forgetting $U$. Applying it independently to all further matrices, even ignoring their mutual conditions, gives at least

$$
 (m-s)(n-s)+(\ell-1)m(n-s)=(\ell m-s)(n-s).
$$

This decreases strictly up to $s=r$, proving the formula. If $m>n$, equality requires $s=r$ and all $u=0$, forcing the common kernel of dimension $n-r$. The same conclusion for $\ell=1$ is immediate.

Suppose $m=n$, $\ell\ge3$. For any fixed list of witness dimensions, the enlarged choices with $A$ fixed and the independent $U_i,D_i,E_i,F_i$ as above form an irreducible vector bundle over a product of Grassmannians. If two different indices satisfy $u_i>0$ and $u_j<s$, the further necessary condition

$$
 F_j E_i + F_i E_j=0
$$

from the pencil with $B_i+B_j$ cuts this parameter space properly. Indeed choose $U_i$ containing a vector outside $U_j$, let $E_i$ hit that vector and $F_j$ detect it, and set $F_i=E_j=0$. The other blocks may be zero. This strict dimension loss for every fixed $A$ rules out equality. Thus all $u_i=0$ or all $u_i=s$ for equality, giving the common right or common left kernel. Both determinantal loci have the required dimension. $\square$

**Consequence for networks.** At test $i$ of Theorem 1 let $A_i v_i$ be the entire tuple of matrices. One parameter $x$ must work against all challenges, with kernel planes allowed to depend on them. Using the costs above gives the exact codimension of success in the coefficients and a necessary and sufficient test for universal success. The answers to both numerical questions are unchanged if every plane must be fixed in advance. This equality need not hold instance by instance. For example $2\times2$ matrices with first rows $(1,0),(0,1)$ and second rows zero always admit a kernel line after seeing the combination and have no common kernel line.

As a concrete calculation take $X=\mathbf P^4\times\mathbf P^5$, two tests seeing respectively the first factor and the full Segre pair, and $m=3,n=2,r=1,\ell=2$ for both. Each costs five. The first-factor shortage is one and the joint shortage is one, so the solvable locus has codimension one. Replacing $\mathbf P^4$ by $\mathbf P^5$ makes every tuple solvable, even with both kernel lines fixed before the challenges.

## 3. Arbitrarily many rounds with a finite challenge list

Fix a finite game

$$
 \exists x_0\ \forall a_1\ \exists x_1\ \cdots\
 \forall a_h\ \exists x_h,\qquad (x_0,a_1,x_1,\ldots,a_h,x_h)\in R .
$$

All move spaces are nonempty projective varieties, the challenge spaces $A_i$ irreducible, the response spaces $X_j$ arbitrary, and $R$ closed. A response may depend on the observed history. Strategies are set functions. This convention does not require a morphism selecting a point in every fibre.

**Theorem 3.** At stage $i$ it suffices to offer a general ordered list of

$$
 1+\sum_{j<i}\dim X_j
$$

challenges. One list per stage is shared by every history. For a family parametrized by a variety $P$ with a closed terminal relation relative to $P$, adding $\dim P$ to each size permits lists working simultaneously for all parameters. Testing **every** list of the indicated sizes is equivalent to testing general lists. For reducible challenge spaces use one such list per irreducible component. Without further hypotheses the one-stage bound is sharp.

**Proof.** Backward elimination preserves closed sets. Existential projection is proper and a universal test is an intersection of closed slices. For a closed relation $D\subset B\times A$ with $A$ irreducible, write $U=\{b:D_b=A\}$. For $b\notin U$ the choices of $q$ tests all passing have dimension at most $q(\dim A-1)$, or are empty. Their incidence over $B\setminus U$ therefore cannot dominate $A^q$ when $q>\dim B$. Outside the closure of this bad image the $q$ tests recover $U$ exactly.

Replace the challenges from left to right. Earlier challenges now have only finitely many histories. For each such history apply the slice argument to the current challenge after eliminating the full suffix. Take $B=P\times\prod_{j<i}X_j$ and intersect the finitely many dense opens of lists. Thus these lists preserve all earlier decisions, even for all parameters at once. The successively general choices form a dense subset of the list product, by induction on projections of nonempty open sets. Failure to preserve the answer for some parameter is constructible by Chevalley's theorem applied to the finite-list success set minus the full success set, followed by projection. Its complement is therefore constructible and dense and contains a dense open. Full success implies success for every list by restriction. For sharpness take $X_0=\mathbf P^d$ and challenge by hyperplanes containing the chosen point, with $X_1$ a point. Any $d$ hyperplanes meet for $d\ge1$, while all hyperplanes have empty intersection. $\square$

For given lists, introduce a response variable at each node of the finite tree, sharing it over all continuations. Impose the closed terminal relation at every leaf. This gives a single projective feasibility problem. Repeated list values cause no difficulty since a strategy can always use the first occurrence of each repeated challenge. For a single instance one can work over the function field of the list space and test geometric nonemptiness there by elimination. It suffices to use general challenges, not general responses. Compare [Basu and Patel on cohomological quantifier elimination](https://arxiv.org/abs/1812.07483). The present test uses closed terminal conditions and gives no polynomial complexity estimate.

## 4. Responses with arbitrary information restrictions

Challenges $a_j$ vary freely in nonempty projective varieties $A_j$. Each output $x_i$ in a nonempty projective variety $X_i$ must be a function only of $(a_j)_{j\in S_i}$ for a specified subset $S_i$. Empty subsets give fixed decisions. The terminal test is any closed relation on the tuple of challenges and outputs, possibly relative to a parameter. This permits overlapping information, for instance three responses using the pairs $12,23,31$.

**Theorem 4.** A simultaneous strategy exists precisely when every finite rectangular grid of challenge values admits consistent responses. For a fixed family over a Noetherian base with projective move spaces over that base and flat challenge spaces of finite presentation, success on geometric fibres defines a closed subset of the base. One finite grid size suffices uniformly in the family, testing all grids of that size. In particular for an integral presentation over $\operatorname{Spec}\mathbf Z$ satisfying these hypotheses, success over $\overline{\mathbf Q}$ implies success over every $\overline{\mathbf F}_p$. Failure over $\overline{\mathbf Q}$ implies failure at all but finitely many primes. These are geometric solutions.

**Proof.** Over a fixed algebraically closed field put one variable for each output and exact tuple of values it sees. Each complete challenge gives a closed constraint on finitely many variables. A finite set of constraints uses only a finite rectangular grid. Suppose all finite sets can be satisfied. Well order the variables and choose values preserving finite satisfiability with the previously fixed values imposed as unary constraints. At a successor step each finite subsystem gives a nonempty closed subset of the next variable's space by proper projection. These subsets have the finite intersection property. The descending chain condition on closed subsets gives a common point over the given algebraically closed field. At limits finite satisfiability is preserved because each finite set of commitments was made earlier. This produces the functions, using choice.

For each size $q$ take $q$ ordered values per challenge space, allowing repetitions. Use separate output variables for tuples of observed **indices** and impose the relation on all full index tuples. Solubility with this convention is equivalent to solubility on the underlying grid by restricting to one fixed index per distinct challenge value in each coordinate. Success is closed in the list space by proper projection. Its open complement projects to an open set in the base because the list space is flat and locally of finite presentation over it, hence open. A point of this image witnesses failure for some list over the algebraic closure of its residue field by finite type. The complements of these images form a descending chain of closed sets by repeating entries. It stabilizes over a Noetherian base. The first paragraph identifies its intersection with the desired locus. The assertions over the integers follow from the closed sets of $\operatorname{Spec}\mathbf Z$. $\square$

This supplies no general computable stopping rule. Agreement of two successive tests alone does not certify stabilization.

### An explicit test for independent private observations

Suppose each agent $i$ sees only its own challenge $a_i$ and gives one response $x_i$. Permit also a shared initial choice $y$ in a projective variety. Assume each $A_i$ irreducible. Embed pairs $(a_i,x_i)$ into $\mathbf P(H_i)$ so that, for each $y$, the terminal equations are multilinear forms on the $H_i$ evaluated on these pairs. Such embeddings always exist for a closed projective relation. Take multihomogeneous equations, raise their degrees to common positive block degrees by multiplying by every monomial of the missing degrees, then use Segre–Veronese maps on the pairs. A nonzero projective coordinate in each block ensures the multiples introduce no extra zeros.

**Theorem 5.** Put $h_i=\dim H_i$. It suffices to test one general rectangular grid with $1+\lfloor h_i^2/4\rfloor$ values in coordinate $i$. The lists can be chosen independently of the terminal multilinear forms and shared choice. Equivalently one can seek $y$ and subspaces $L_i\subseteq H_i$ such that

1. the pairs mapping into $\mathbf P(L_i)$ project onto the entire challenge space $A_i$ for each $i$,
2. every terminal form at $y$ vanishes on $\bigotimes_i L_i$.

**Proof.** For each possible positive dimension of $L_i$, consider the closed incidence of $(L_i,a_i)$ for which a response exists. Closedness follows by projecting away $x_i$. The Grassmannian has dimension at most $\lfloor h_i^2/4\rfloor$, so the slice argument of Theorem 3 supplies one list recognizing surjectivity simultaneously for all $L_i$ of all dimensions. Take the spans of the pair vectors from a successful grid assignment. They pass the first condition by construction of the lists. They pass the second by multilinearity since every combination of the spanning vectors was tested. Conversely select any allowed response over each challenge from the first condition. The second guarantees compatibility of all these choices. $\square$

For example, with observations in $\mathbf P^{a_i-1}$, responses in $\mathbf P^{b_i-1}$ and forms linear in every observation and response, take $H_i=k^{a_i}\otimes k^{b_i}$. To check the first condition write a basis of $L_i^\perp$ as bilinear forms. Evaluating on an observation gives a matrix with $b_i$ columns. Its minors of size $b_i$ must vanish identically in the observation. This is a finite coefficient test even when the requested response functions are arbitrary. The second condition is ordinary restriction of tensors.

## 5. Interface with geometric realizations

All finite response products, subspace incidence conditions and solution spaces above are projective for fixed external parameters. Each finite collection with its projections and closed relations is therefore input to the simultaneous finite diagram construction by common invariant subspaces. Over the complex numbers the stable-bundle realization on a prescribed polarized smooth connected projective surface applies to that whole finite diagram. The shared decisions must use the same variable in all incidences. Replacing them by separate copies without equality changes the problem. The numerical conclusions concern existence and dimensions of underlying spaces. A sampled assignment need not itself extend to a strategy, and an arbitrary strategy need not vary algebraically.
