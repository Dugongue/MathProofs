# Recovering hidden flags and coupled projective actions by ordinary tensor decisions

## 1. Result

Work over $k=\mathbb F_3$. A diagram has based named spaces, linear and bilinear maps and pins, including subspaces marked by inclusions. Quotient maps, dual spaces with evaluations and induced actions can be included. Only ordinary isomorphism decisions are permitted. The input size $N$ includes the tables and the descriptions of all requested spaces. The projected group on a space consists of all linear maps there induced by actual automorphisms. Different projections can be arbitrarily coupled.

For a strict flag $0=F_0<F_1<\cdots<F_s=V$ write $U(F)$ for the full group of maps preserving it and acting identically on each successive quotient. Its width is the maximum dimension of a successive quotient. Use a bound $b\ge 6$.

**Theorem 1.** For a polynomial list of named spaces $V$, one can recognize exactly whether **each** projected group contains $U(F)$ for **some** flag of width at most $b$ on that space. No flag, subgroup or generator list needs to be given. When this holds one can recover the entire joint projected isomorphism coset as one representative and generators of the joint projected source group, or establish emptiness. The cost including queries is $3^{O(b)}\operatorname{poly}(N)$, deterministic with an ordinary three-tensor isomorphism decision oracle.

Thus logarithmic width costs polynomial time. The flags may have arbitrary length. The hypothesis only involves individual projections of the original automorphism group. In particular the statement does not require the next projection to retain a triangular action after previous maps have been individually fixed.

**Theorem 2.** Suppose instead there are already matched flags on the requested spaces, and on every quotient of dimension greater than $b$ the projected automorphism group contains the full special linear group. The same projected coset algorithm works, with no hypothesis on the group in the unitriangular kernel. This condition is testable. In particular this applies to matched subquotients of an arbitrary diagram, even when they have no invariant complements.

Both theorems determine the affine binary space of joint determinant signs. Read the signs of the representative and take the span of the generators' sign vectors with $-1$ encoded by one. To apply this to ordinary three-slot tensors use the three spaces, dualizing as necessary, and test containment of the zero vector. One may instead use just a single designated output carrying a determinant product after a sign-preserving reduction. If a supplied flag is not intrinsic, Theorem 2 concerns the flag-marked comparison. In Theorem 1 the matched flags constructed below retain every original comparison.

The two ingredients are an intrinsic flag recovered from transvection tests, and a way of learning the projective effects of a motion on other spaces without seeing even one full witness. The latter works on subquotients where the original tensor need not induce a trilinear form.

### Oracle conventions

All queries keep the original equations. Requiring a vector to have a specified image uses a pin. Requiring that image modulo a matched subspace uses a pin in a quotient. One may also match two lines setwise. A whole map on a space can be pinned column by column. Self-comparisons, including with different source and target markings, are allowed. Each query is ordinary TI by [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135). For a polynomial list of arrows one can use a fixed signature. Use disjoint ports linked by identities to the corresponding named summands of a direct sum. Pack bilinear arrows with distinct ports into one bilinear table. Specify the list of projections and linear identities or operators by evaluation against an index space fixed pointwise by a shift and a first vector. Rectangular arrows extend by zero to operators. Pins use maps from a fixed line. All auxiliary maps on quotients and on the copies are forced. Throughout, generators or elements on a projected space are matrices only on that space. Asking whether such a matrix has a lift does not supply the lift.

## 2. Finding cuts

For $G\le\mathrm{GL}(V)$ call $W\le V$ a cut if
$$
 U_W=\{1+A\mid\operatorname{im} A\subseteq W,\ A(W)=0\}\le G.
$$
This condition need not imply invariance. Cuts are closed under $G$-translates, sums and intersections. Indeed the rank-one shears $1+v f$, with $v\in W$ and $f\in W^\perp$ in the dual, generate $U_W$. For a sum of two cuts split the vector and use a common functional. For an intersection keep the vector and split the functional. A flag term is a cut whenever $U(F)\le G$.

For nonzero $v$ find the entire subspace
$$
 L(v)=\{f\in V^*: f(v)=0,\ 1+v f\in G\}.
$$
It is additive and the field is prime. Require fixation of $v$ and identity on $V/kv$ in a self-query. This gives exactly the indicated matrices. In a basis beginning with $v$, prescribe successive functional coordinates. Three tests suffice to try each next value. To recover a basis, for each coordinate test a first nonzero value one with all earlier values zero and complete it greedily when feasible. These pivot functionals span by elimination. This also detects membership of any specified shear and permits testing a proposed cut on elementary generators.

### A polynomial probing set

There is an explicit list $D$ of size $3^{O(b)}\operatorname{poly}(\dim V)$ whose intersection with **each** subspace of codimension at most $b$ spans that subspace. For $n=\dim V>0$, take a field $E$ of size the smallest power of three exceeding $n3^{b+1}$. A defining irreducible polynomial can even be found by enumeration and trial division within the bound. List
$$
  (\operatorname{Tr}_{E/k}(x y^i))_{0\le i<n},\qquad x,y\in E .
$$
For any at most $b+1$ independent linear forms, interpret their coefficient rows as polynomial coefficients. Some $y$ makes their values independent over $k$ because each nonzero combination has at most $n-1$ roots. Varying $x$ gives every prescribed tuple by trace duality. Apply this to the defining equations of a subspace and any further linear form not vanishing on it. One can prescribe zeros and a final one, proving the spanning assertion.

For $1\le a\le b$ with $a<n$, let
$$
 W_a=\operatorname{span}\{v\in D\setminus\{0\}:\dim L(v)\ge a\}.
$$
Keep $W_a$ if it has codimension $a$ and is a cut. Any cut of codimension $a$ is contained in this span. Hence any retained $W_a$ is the **unique** cut of that codimension and is intrinsically matched between isomorphic objects. Conversely if there exists an invariant cut $W$ of codimension $a$, it is recovered. For $v$ outside $W$, every $f\in L(v)$ kills both $W$ by invariance and $v$ by definition, so $\dim L(v)<a$. For nonzero $v$ in $W$ the dimension is at least $a$.

### When there is no shallow cut

Suppose $n>b$, none of the tests succeeded and a hidden flag as in Theorem 1 exists. Let $B$ be its last proper term, which is nonzero. The sum of its $G$-translates is an invariant cut of codimension at most $b$ and must be $V$. Let $K$ be their intersection. This is an invariant cut. We claim $G$ contains **all** maps fixing $K$ pointwise and inducing an element of $\mathrm{SL}(V/K)$.

To prove this, work on $V/K$ with the group generated by the images of the $U_{gB}$. These images are the full cut groups for the corresponding quotient subspaces. The latter subspaces have equal positive dimension, sum equal to the whole space and intersection zero. The generated group acts irreducibly. In fact any invariant subspace $T$ is comparable with each such cut $C$, because the orbit differences of any vector outside $C$ under $U_C$ fill $C$. By equality of the cut dimensions, $T$ must be contained in all or contain all, proving the assertion.

In any such irreducible group take a cut $S$ of least positive dimension among proper cuts. Some group element moves it. Since the group is generated by rank-one shears, a shear $t$ moves it. But $S\cap tS$ is a cut of dimension $\dim S-1$, forcing $\dim S=1$. Conjugates of this line span the whole space by irreducibility. A basis among them gives every elementary matrix from their cut groups, hence the full special linear group. The original generating groups fix $K$ pointwise, and $U_K$ supplies every lift difference. This proves the claim.

Recover $K$ without knowing $B$. Write $r=\dim(V/K)\ge2$. Outside $K$ one has $L(v)=(K+kv)^\perp$, of dimension $r-1$, by the claim and invariance. On nonzero vectors of $K$ the dimension is at least $r$. Among any basis of $V$, take the vectors attaining the minimum dimension. Then
$$
 K=\bigcap_{v\ {\rm attaining\ the\ minimum}} L(v)^\perp ,
$$
where the annihilators are now in $V$. Indeed their images span the quotient of dimension at least two. This formula is independent of the starting basis on the promised family.

### Exact recognition including rejected inputs

Try the small-codimension cuts in increasing codimension. If none passes, use the formula above as a proposal for $K$. Require $r\ge2$, require the observed minimum to equal $r-1$, and test $U_K$ and all elementary matrices on a complement extended by the identity on $K$. These tests even force invariance. The verified subgroup is transitive on vectors outside $K$. Thus every such vector has the same $\dim L(v)$, which must be $r-1$ by the observed minimum and the bound on $K$. A translate of $K$ meeting the outside would give dimension at least $r$ there since it is a cut. When $K=0$ invariance is automatic.

For either cut use $W$ to denote the retained subspace. Recurse on the group on $W$ projected from the subgroup inducing the identity on $V/W$. These are ordinary queries with the indicated earlier markings. Stop on a space of dimension at most $b$, including zero. If the hidden flag exists, every invariant $W$ is comparable with each of its terms by the same orbit-difference argument. Intersect the flag with $W$ and remove repetitions. The kernel contains the full unitriangular group for this restricted flag on $W$, since any such map extends by the identity on a complement chosen in a basis adapted simultaneously to the flag and $W$.

Conversely success in the recursion gives an actual hidden flag. Every motion on $W$ available in the quotient kernel can be extended by the identity on a chosen complement within the projected group, using $U_W$ to clear the off-diagonal block. Adjoin one quotient step if the codimension is at most $b$. Otherwise refine the quotient by a complete flag, whose unitriangular group was verified by the elementary tests. The cut group supplies the entire off-diagonal block. This proves exact recognition.

For comparison retain only the **unrefined** cuts discovered by the procedure. Every cut chosen on the smaller space is intrinsic to its kernel action, which is normalized by the original automorphism group because the preceding spaces are invariant. The recognition formulas are unchanged by isomorphisms of these actions. Consequently the entire retained chain is invariant and transported by every comparison. Each factor larger than $b$ has a full special linear projection already in the relevant kernel. Construct these flags separately on every requested space. They now satisfy Theorem 2.

## 3. Learning diagonal couplings on the large factors

We prove Theorem 2. First check ordinary comparison, retaining all marked flags. Classify their factors as large when their dimension exceeds $b$, and small otherwise. Test each required special linear projection by elementary matrices. Let $H$ be the group of actual automorphisms. Nothing here assumes that arbitrary tuples of projected maps extend.

### Which factors can move independently?

The commutator subgroup $H'$ projects on every large factor of dimension $d$ onto $\mathrm{SL}_d(k)$. Indeed $\mathrm{GL}_d/\mathrm{SL}_d$ is abelian and $\mathrm{SL}_d$ is perfect by the elementary commutator rule with three distinct indices. We recall why its quotient by its center is simple. A noncentral normal subgroup of $\mathrm{SL}_d$ in the sense of one not contained in the center contains a nonidentity commutator $C$ with an elementary transvection, since only scalars commute with all matrix units. The rank of $C-1$ is at most two. Choose a nonzero fixed vector $v$. If the image of $C-1$ lies in $kv$, then $C$ is a transvection. Otherwise choose $f$ killing $v$ with $f C^{-1}\ne f$. The commutator with $1+v f$ is a nonidentity transvection. Transvections are conjugate in the special linear group by adjusting a conjugating determinant on a spare direction. They generate the group by elimination.

Project $H'$ to the product of all large projective special linear groups. Its image is a product of diagonal simple groups, with unknown identifications in each diagonal class. Indeed induct on the factors. The kernel above the previous product inside the last factor is normal there, so either the whole factor or trivial. In the latter case the last simple group is a quotient of the preceding product. Its commuting normal images force it to come from just one factor. The dimensions in any one class agree since the orders of $\mathrm{PSL}_d(3)$ increase strictly with $d$ by the general linear order formula.

For each class take the inverse image of the single corresponding diagonal subgroup in $H'$, then its commutator subgroup. This acts identically on all large factors outside the class, where the previous projections were central. On each factor of the class it projects onto $\mathrm{SL}_d$ by the normal subgroup argument and perfectness. Thus an elementary motion in one class is available fixing the other classes, without needing to find a lift.

For two factors $i,j$ in one class write $\phi$ for their projective identification. Every $h\in H$ normalizes $H'$, so conjugation by $h_i$ on the first projective group corresponds by $\phi$ to conjugation by $h_j$ on the second. An element of $\mathrm{GL}_d(3)$ acting trivially on the projective special linear group by conjugation is scalar. Indeed it centralizes each elementary transvection even before passage to the center, since exactly one of $T,-T$ has order three for a transvection $T$. In particular, any lift fixing $i$ pointwise is scalar on $j$. It follows that a query prescribing a nonidentity elementary transvection at $i$ and the identity at $j$ succeeds precisely for distinct classes. This detects the partition.

### Recovering the effect of an elementary motion

Fix a representative factor $i$ in each class and another member $j$. For any elementary transvection $T$ at $i$, its effect at $j$ is fixed projectively, since two such lifts differ by an element fixing $i$. In fact it is the projective transvection $\phi([T])$, using a lift in $H'$.

Here is an elementary verification that the image is a transvection. A projective element of order three has a unique order-three lift in $\mathrm{SL}_d(3)$ because the center has order at most two. The lift is unipotent. A transvection has conjugacy class size below $3^{2d}$ by counting rank-one presentations. For any other nonidentity order-three lift the dimension of the algebra of commuting matrices is at most $(d-2)^2+4$. Indeed for Jordan lengths $a_i$ this dimension equals $\sum_{i,j}\min(a_i,a_j)$ by counting homomorphisms between cyclic nilpotent modules. It is the sum of squares of the column lengths of the partition. They sum to $d$, with each at most $d-2$ since the nilpotent part has rank at least two. Concentrating them up to that cap gives the bound. Projective centralization of the lift implies actual centralization by uniqueness. Since $|\mathrm{SL}_d(3)|>3^{d^2}/4$ by the product formula, the conjugacy class has size greater than $3^{4d-8}/4>3^{2d}$ in our range. The product bound follows by $\prod_{i=1}^d(1-3^{-i})\ge1-\sum_{i=1}^d3^{-i}>1/2$. Projective isomorphisms preserve class sizes, proving the assertion.

Write the unique transvection at $j$ as $1+v f$. To recover $\ker f$ test whether a specified line at $j$ is preserved while prescribing $T$ at $i$. This happens exactly on lines in $\ker f$. Test basis vectors to find one $e$ off the kernel, normalize the functional by $f(e)=1$ and try every $a\in k$ with $u-ae$ in the kernel for each other basis vector $u$. Apply the same tests to dual lines to recover $kv$. Finally try the two nonzero multipliers of the resulting rank-one operator at $j$ in an exact paired pin with $T$ at $i$. A lift in the derived group with the prescribed $T$ at $i$ has either $T_j$ or $-T_j$ at $j$, where $T_j$ is the unique transvection lifting the required projective element. Taking the fourth power retains $T$ and gives $T_j$ in either case. Hence exactly one candidate succeeds by projective uniqueness. All these tests can be applied independently on the target.

### From paired transvections to a matrix up to scalar

For a comparison with **specified** map $D$ at the representative $i$, conjugation carries each learned effect at $j$ to the target effect for $D T D^{-1}$. This is still a transvection and can be pinned directly. For the elementary generators the equations on the unknown map $Y$ at $j$ are
$$
            Y T_j=T'_j Y .
$$
A feasible comparison supplies an invertible solution. The learned transvections generate a group surjecting on the projective special linear group and thus containing the special linear group by simplicity and perfectness as above. Its commuting ring consists of the scalars. Therefore these linear equations have a one-dimensional solution space, giving at most two candidates for $Y$. The proof needs only the elementary basis shear list on $i$. The projective conjugacy argument applies because the comparison conjugates the two actual automorphism groups and their commutator subgroups.

## 4. Recovering the full projected coset

We give the search and generation details to avoid any assumption of a witness oracle.

First consider the maps on representative large factors alone. Their joint projection contains the product of their special linear groups by the independence just proved. For any feasible comparison, precomposition can therefore put each representative map in the form
$$
                 \operatorname{diag}(1,\ldots,1,\epsilon),\qquad \epsilon\in\{1,-1\},
$$
relative to the chosen bases. Pin these choices successively, keeping a feasible one. Later representatives can still be normalized without changing the earlier ones. This gives a feasible tuple for the cross-comparison. For the source group include the independent elementary generators on representatives. To span its joint sign subgroup, set all earlier representatives to identity, try a negative last diagonal entry on the next one and greedily complete all later representatives whenever feasible. This is binary pivot elimination on the sign subgroup. These tuples together with the elementary generators generate the entire joint projected group on the representatives.

Lift each such tuple separately by keeping its exact representative pins, including for the cross-comparison. Use the linear equations of Section 3 to get the two candidates on each other large factor. Try candidates by pinning whole maps one factor at a time. For each small factor pin successive basis vector images by trying all at most $3^b$ vectors. In every step keep a feasible extension. These procedures apply to every feasible prefix under the given representative pins.

For the kernel fixing all representative factors pointwise, use the same procedure starting with identities. Obtain generators on the remaining graded factors by a stabilizer chain. At each stage fix earlier data to their identity images, test each possible next image and complete one representative for every success. For a linked large factor the datum is its entire map with at most two choices. For a small one the datum is one basis vector. Feasible branches for one datum are cosets of the next stabilizer. Reading these transversals together over all stages generates the projected kernel. Combining with the lifted generators of the quotient gives the full graded projection.

Finally lift each feasible graded tuple to actual maps on the requested spaces. Choose adapted bases. For a vector in level $j$ its image modulo level $j-1$ has been prescribed. Refine that image one coordinate at a time in descending order of the preceding adapted basis, by matching the vector modulo the next smaller span. This instruction needs care inside a large level because a partial coordinate span need not be invariant. With **all graded maps fixed**, however, every intermediate subspace between consecutive levels has a fixed image. Insert the intermediate subspaces from the adapted basis and their images dictated by the prescribed graded maps. Thus each partial quotient pin is legitimate, with only three next choices. Complete all vectors this way.

To obtain generators for the kernel of the graded projection, start with all graded identities. Fix earlier vectors and earlier quotient images at their identity values. At each coordinate take one completed lift for every feasible next value. Again these are stabilizer transversals since the intermediate flag is preserved under the graded kernel. The final stabilizer is trivial on the requested spaces. This proves the full projected coset claim even when the kernel on the rest of the diagram is enormous.

There are polynomially many stages with at most $3^b$ alternatives per stage, and only one greedy completion per successful alternative is needed. The number of separate lifting levels above is constant. All pin lists, vector dimensions and systems of intertwining equations have polynomial size. The trace list in Section 2 and the small-factor image tests give the asserted total cost. This proves both theorems. $\square$

## 5. Limits

The hypothesis of Theorem 1 permits projections ranging from the smallest full triangular radical to the entire general linear group. For example a diagonal action of $\mathrm{SL}_d(3)$ on one natural vertex and its dual has the property individually but fixing one vertex destroys the other projection. The paired probes handle exactly this type of loss. Theorem 2 also allows arbitrary extensions between the large graded pieces.

In contrast a trivial projection in dimension greater than $b$ cannot contain the radical of a flag of width at most $b$. Its unique comparison to a different presentation may still be unknown. The recognition failure is a failure of this sufficient condition, never a certificate of nonisomorphism. In particular the unrestricted reduction remains open.

## 6. A sufficient condition using only the three-part of a projected index

**Theorem 3.** Suppose every requested space $V$ has projected group $G$ satisfying
$$
             \nu_3([\mathrm{GL}(V):G])\le k_0 .
$$
The full conclusion on cosets and generators of Theorem 1 holds in deterministic time and ordinary decisions of total cost $3^{O(k_0+1)}\operatorname{poly}(N)$. The indices need not be supplied. The parameter is a promised upper bound. There is no assumption of a full triangular radical.

The square-root improvement and exact recognition of this numerical hypothesis appear in [Theorem A](counting.md). The present direct proof is useful even if the projections on several large spaces are diagonally linked. For example the individual indices can all equal two while the index in a product has a very large three-part.

### Large irreducible projections

Write $k_0=k_*$ for the index bound in this proof and set $b=2k_*+6$. A Sylow three-subgroup of a group of dimension $n$ as in the theorem is, in a suitable unknown basis, a subgroup of the upper unitriangular group of index at most $3^{k_*}$. This follows from the order formula and Sylow conjugacy in $\mathrm{GL}_n$. Denote it by $T$ with ambient flag $F$. Every elementary abelian subgroup of the full upper unitriangular group meets $T$ in codimension at most $k_*$.

We first prove that if $G$ acts irreducibly and $n>b$, it contains $\mathrm{SL}(V)$. For $x$ the first basis vector the previous observation gives $s=\dim L(x)\ge n-1-k_*>n/2$. Let $\mathscr X=Gx$ and $R(y)=L(y)^\perp$ for each $y\in\mathscr X$. These spaces have dimension $n-s$ and contain their respective vectors. The orbit spans $V$.

If $x\notin R(y)$ for two orbit vectors, then
$$
 L(x)\cap y^\perp\subseteq L(y),\qquad R(y)\subseteq R(x)+ky .
$$
Indeed conjugate $1+x f$ for $f\in L(x)$ killing $y$ by a shear $1+y h$ with $h(x)=1$, then multiply by $(1+x f)^{-1}$. This gives $1+y f$. If $y\in R(x)$, the inclusion and equal dimensions give $R(y)=R(x)$, impossible. Thus the neighbor relation $x\notin R(y)$ is symmetric. For neighbors, $R(x)\cap R(y)$ has codimension one in both spaces.

For a fixed orbit vector $x$ this intersection is the same for every neighbor $y$. First take a neighbor $z$ outside $R(x)+ky$. By replacing $z$ by $z+x$ if needed, arrange it outside $R(y)$ too. This replacement is realized by a shear centered at $x$ fixing $R(x)$ pointwise, so preserves $R(z)\cap R(x)$. Now
$$
 R(z)\subseteq (R(x)+kz)\cap(R(y)+kz)
             =(R(x)\cap R(y))+kz .
$$
Dimensions imply equality and the desired intersection statement. For a neighbor inside $R(x)+ky$, compare both it and $y$ with an orbit vector outside this space, which exists since the orbit spans and $s\ge2$.

The neighbor graph is connected. If it had several components, the span of each component would lie in $R(y)$ for a vector $y$ in another component. But it contains $x$ and all its neighbors in that component, whose images span $V/R(x)$ since the remaining orbit vectors lie in $R(x)$. Thus its dimension is at least $s>n-s$, impossible. The common intersection just proved is therefore the same along every edge and is $G$-invariant. By irreducibility it is zero. Thus every $R(x)$ is the line $kx$, and choosing a basis among orbit vectors gives all elementary matrices. This proves the assertion.

### Intrinsic short quotients

For any $1\le t\le b+1$ define
$$
 M_t=\operatorname{span}\{v\ne0:\dim L(v)\ge t\}.
$$
It is invariant, and has codimension at most $t+k_*$ when $n>t+k_*$. Indeed $F_{n-t-k_*}$ is contained in it by the elementary abelian subgroup with a given center $v$ there and functionals killing that flag term. The following observation computes $M_t$ exactly within our budget.

Use the trace list of Section 2 for codimension $t+2k_*+1$, taking all vectors if this bound is at least $n$. The list spans the indicated flag term with high vectors. For a high vector $v$ outside that term, let $j$ be its last nonzero coordinate. The shears with one nonzero column $j$ above the diagonal meet $T$ in codimension at most $k_*$ within their column group. They carry $v$ to an affine subspace $v+W$, with $W\le F_{j-1}$ of dimension at least $j-1-k_*$. This coset consists of high vectors and has codimension at most $t+2k_*$. The same trace list spans this coset affinely. To verify that assertion impose its defining independent linear equations with their prescribed right sides and optionally any extra independent linear form with arbitrary value. Therefore $v$ is in the span of high vectors tested. This proves exactness independently of the unknown basis.

If $n\le b+k_*+1$, stop. Otherwise try these $M_t$ in order, using the first proper one. Its quotient has dimension at most $b+1+k_*$. If there exists a proper invariant subspace of codimension $d\le b$, then $M_{d+1}$ is contained in it, since outside vectors have $\dim L(v)\le d-1$. Hence failure to find a proper $M_t$ forces every maximal proper invariant subspace $K$ to have codimension $r>b$.

### Detecting the large quotient

Take such a $K$ for the proof alone. The action on $V/K$ is irreducible and its index has three-valuation at most $k_*$. Indeed the parabolic preserving $K$ contains a Sylow three-subgroup of the ambient general linear group, and passing to either diagonal block gives an index dividing the index in the parabolic. Thus the large irreducible assertion gives $\mathrm{SL}(V/K)$ in the projection.

The subgroup fixing $K$ pointwise still projects onto at least $\mathrm{SL}(V/K)$. To see this let $D\le A\times B$ be the joint diagonal image on $K,V/K$, with $A,B$ its respective projections. The index $[A\times B:D]$ equals the index in $B$ of the projection of the kernel on $K$, by counting fibers. Its three-valuation is at most $k_*$ by factoring the index in the parabolic. The kernel image is normal in $B$. If it failed to contain $\mathrm{SL}_r$, its intersection with $\mathrm{SL}_r$ would be central by Section 3, forcing three-valuation at least $r(r-1)/2$, impossible.

Now $G\cap U_K$ is a linear subspace of $\operatorname{Hom}(V/K,K)$ of codimension at most $k_*$, stable by right multiplication by $\mathrm{SL}_r$. It is stable by the whole matrix algebra since the linear span of this group contains matrix units by taking differences of shears with the identity and multiplying. The span is an algebra since the group is closed under products. The subspace therefore consists of maps with image in a fixed subspace of $K$, as one sees by isolating and moving columns. Its codimension is a multiple of $r>k_*$, so it is the full space. Thus $U_K\le G$ and the subgroup fixing $K$ pointwise contains every lift inducing a special linear map on $V/K$.

Consequently the minimum-dimension basis test of Section 2 recovers $K$ intrinsically. Use that quotient as a large factor. In the case of a proper $M_t$ use it instead, with the quotient classed as small. In both cases continue on the retained subspace with the **full restricted action** of $G$, imposing no pointwise kernel condition. Its projected index again has three-valuation at most $k_*$ by the same parabolic argument. All subspaces are intrinsic and can be marked without changing the true projected group. This gives the flags for Theorem 2, with its small threshold enlarged to $b+k_*+1$. That theorem proves the claim. One can verify all final large-factor special linear tests before using them. Off the index promise the intermediate subspaces need not be intrinsic, so a failed search must not be taken as an ordinary negative comparison. $\square$
