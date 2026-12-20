# One ordinary tensor comparison from local determinant data on a hidden flag

Fix $k=\mathbb F_q$. A comparison of two trilinear forms on based spaces is a triple of invertible linear maps $f=(f_i)$ satisfying
$$
 T'(f_1x,f_2y,f_3z)=T(x,y,z).
$$
We seek one comparison with prescribed determinants in all three positions. This includes the special-linear question of [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/abs/2306.03135). We give a deterministic polynomial-time **many-one** reduction on the class below. The output is one ordinary tensor isomorphism decision instance over $k$.

The input provides flags only on the source. Even the target subspaces corresponding to their steps can be unknown. The stabilizer can be noncommutative, can have exponentially many actions on the flag and need not be given by generators. The reduction combines ordinary isomorphism tests by linear equations over several different finite groups. It does not first obtain the answers to the tests.

## Main theorem

Suppose each source mode is given an automorphism-invariant flag and a basis adapted to it. For each successive block of basis vectors, suppose an explicit list of candidate **joint** images of those vectors in the target contains their images under every ordinary comparison. Extraneous candidates are permitted.

**Prescribed simultaneous determinants reduce to a single ordinary TI comparison in deterministic time polynomial in the input and the total length of the lists.** Section 8 shows that flags and lists on **just two modes** suffice. There are no other hypotheses on the stabilizer, block dimensions, number of blocks or correlations between them. In particular the action on each graded piece and even its order can be unknown. Polynomial-time construction of such lists and flags for a family of raw inputs suffices for a polynomial-time many-one reduction there. We do not have such a construction for general tensors.

Sections 1–3 build tests for the hidden target subspaces and exact entries of each candidate on the successive quotients. Sections 6–7 give the general proof. Sections 4–5 give a smaller alternative using just determinants under a locality assumption. The key to the general proof is to test **full maps on at most three blocks at a time** before taking determinants. The local tests may allow maps without a global lift. They give exactly the right determinant triples.

## Notation and an alternative test

Use a basis adapted to each source flag and group its vectors into successive nonempty blocks. Let $I$ be the combined set of blocks in the three modes, of sizes $b_i$. Write $m=q-1$ and use a generator of $k^\times$ to write determinants additively in $R=\mathbb Z/m$. For $q=2$ simply use ordinary TI. Assume the following.

1. Every ordinary source automorphism preserves the three flags. Write $H\le R^I$ for the simultaneous image of its determinants on the successive quotients. Write $P:R^I\to R^3$ for the map summing the coordinates in each mode.
2. For each block we have a list of possible **joint images of its basis vectors** in the corresponding target space. The lists include the images under every true comparison. They may include extraneous entries. There is no need to give a matching between lists.
3. For the alternative test only, take a list $\mathcal J$ of subsets of $I$. Put
$$
 H_{\mathcal J}=\{x\in R^I:x_J\in\operatorname{pr}_J H\text{ for each }J\in\mathcal J\}.
$$
We require only $P H_{\mathcal J}=P H$. Cost is polynomial in the input and the sum, over $J$, of the products of the primal list sizes for the blocks of $J$, times $m^{|J|}$. In particular a fixed bound on $|J|$ and polynomial lists suffice. There is no bound on the sizes $b_i$ themselves.

**Theorem 1 (alternative test).** Under these assumptions there is a reduction with the stated cost. The exact condition in 3 is automatic if every character of the three totals trivial on $H$ pulls back to a sum of relations on $H$ supported on the listed subsets. In fact these conditions are equivalent. The reduction uses neither $H$ nor the relations.

For example take singleton sets if all graded actions have determinant one. This covers any source group acting unitriangularly in the supplied bases. Sets of size at most two suffice for independent groups of repeated common diagonal characters, even with arbitrary powers of those characters on their occurrences, as explained in Section 5. There is also a version with polynomially many initial individualizations. For complete flags **condition 3 is automatic using all triples and smaller sets**. More generally, Section 6 eliminates condition 3 by working with actual quotient maps instead of their determinants. Section 7 gives polynomial cost regardless of the block sizes.

## 1. Encoding ordered systems

We give the details of the ordinary isomorphism construction used below. Allow polynomially many based vector spaces of positive dimensions, with separately named linear and bilinear maps. Comparisons intertwine every map. A copy of $k$ with its multiplication forces the identity, so vectors can be marked. A dual space is forced by the evaluation pairing. All the following constructions use these conventions. The two systems have the same dimensions and types of operations.

Use a linear pencil $M(a,x)$ with scalar coordinates $a$ and vector variables $x_i$ for the spaces $U_i$. A pencil comparison means $H M(a,x)=M'(\Phi(a,x))G$ with invertible $H,G,\Phi$, which is ordinary TI after dualizing the output. The pencil is block lower triangular
$$
 M=\begin{pmatrix}D_S&0\\ E&D_T\end{pmatrix}.
$$
Every diagonal vertex is square with block $\ell_v(a)I$ where $\ell_v$ is its tag. Arrows in $E$ go from source columns to target rows. A constant map on an arrow is multiplied by a linear form independent modulo the two endpoint tags. On one arrow those constant forms must be jointly independent modulo those tags. No variable arrow carries a constant. Use these vertices and arrows.

* Two scalar sources $s_0,s_1$ have constant identity arrows into one scalar target. For each $U_i$ make two targets of its dimension. From $s_j$ to target $(i,j)$ put the column $x_i$, for $j=0,1$.
* For each linear map $U_i\to U_l$ add a separate source of size $\dim U_i$ with constant identity to $(i,0)$ and the given constant map to $(l,1)$. For a bilinear map $B:U_h\times U_i\to U_l$ do the same with the second arrow $B(x_h,-)$.
* Give all these vertices distinct coordinate tags. Add two spare scalar coordinates $p_1,p_2$, making $r=\dim a$. Take a basis of the scalar dual consisting of the assigned tags each increased by $p_1$, followed by $p_2,p_1$. Add dummy vertices with tags all $r$ basis forms and the $r-1$ consecutive sums. The last basis pair sums to $p_1+p_2$, and the other sums also avoid every original tag line even in characteristic two. To have $2r$ dummy vertices use the sum of the first and third basis elements as the last tag. Both are modified assigned coordinates, so their sum uses two original coordinates.
* Pair the $2r$ dummy vertices as sources and targets of sizes $D,D+1$ respectively, choosing all dummy sizes distinct, larger than every preceding size and polynomially bounded. Use the two constant maps on each pair that take $e_i$ to $e_i$ and $e_{i+1}$ respectively. Tie each dummy target to $s_0$ by a constant nonzero column. There are at least four scalar coordinates, so the requisite arrow forms exist.

Here is verification. The determinant polynomial is the product of the tags with their block sizes as multiplicities. Each dummy line is fixed by the comparison on the dual of the label space, by unique factorization of formal polynomials. Preserving all basis lines and the consecutive sums forces a common scalar. Normalize $\Phi,H$ by it. The scalar part of $\Phi$ is now exactly $a$. At $x=0$ the top-right equation $H_{ST}D_T=D_S G_{ST}$ kills both blocks because every pair of tags is independent. The diagonal equations likewise force block diagonality within each side and equal diagonal actions on rows and columns.

Write $B_i(a)$ for the vector part of the new label at $(a,0)$. Each test for $x_i$ forces $B_i(a)$ times an invertible scalar into the span of its endpoint tags, entry by entry. The two spans are disjoint, so $B_i=0$. Taking each lower-left equation modulo the endpoint tags now forces all constant arrows to intertwine. The remaining equations $H_{TS}D_S=D_T G_{TS}$ kill the other off-diagonal blocks. The two shift inclusions force both dummy actions in a pair to be the same scalar. Indeed the overlapping columns say successive columns of the smaller action are shifts of the first, with the last entry zero before each shift. This leaves just its constant diagonal. The scalar ties make all dummy actions equal to the common action on the three scalar vertices. Normalize $H,G$ by this last scalar. The variable tests force the two targets of each $U_i$ to have one common action $F_i$ and $\Phi$ to take $x_i$ to $F_ix_i$. Identity arrows force the corresponding new sources, and the other arrows now give exactly the required intertwining equations. Conversely these block choices extend every system comparison. All dimensions and the number of entries are polynomial in the system description.

## 2. Linear equations with variables enabled by ordinary comparisons

Let $A$ be any explicitly given finite abelian group of polynomial order, independent of the tensor field. A variable with values in $A$ can be required to vanish unless two given ordered systems are isomorphic. One ordinary TI instance tests feasibility of polynomially many simultaneous linear equations in such variables, including prescribed constants and homomorphisms of fixed finite abelian groups.

Use the algebra $k^A$ with coordinatewise multiplication and all translations as named operators. Its allowed maps are exactly shifts $e_x\mapsto e_{x+t}$ of the primitive idempotents, by commutation with translations. These supply a variable $t$. For addition use the bilinear map on basis elements $(e_x,e_y)\mapsto e_{x+y}$ to a new copy. Homomorphisms use the linear maps $e_x\mapsto e_{\phi(x)}$. Equality is given by an identity arrow. To set a variable to $a$ mark $e_0$ on the source and $e_a$ on the target. This works also when the characteristic divides the group order.

For a conditional variable, attach the **same** decoration on both sides. Put one copy of the first test system at zero and of the second at every other element of $A$. For each space position use the direct sum over $A$, with the projection action of $k^A$ as a bilinear map. All operations are blockwise, with mixed blocks zero. A nonzero shift must match the two test systems, and if they match every shift extends. Zero always extends. Different variables take separate copies. By Section 1 this gives the claimed test.

In particular we can decide whether a fixed vector is in the span of available columns over $k$, or in the module generated by available columns over $R$. Take one coefficient per column, enabled by its ordinary comparison, and use the additive groups. These are versions of monotone span programs, in the terminology of Karchmer and Wigderson. Conjunction uses independent equations and disjunction uses membership of one in the span of available copies of one over a field. Tests can themselves be used as enabling comparisons. We use only a **constant number of nested constructions** of polynomial size. This avoids any assumption that unrolling a circuit of arbitrary depth has polynomial cost.

Here is one more operation we need. Suppose a matrix over $k$ is given by tests for every possible value of each entry, exactly one successful per entry. We can test its determinant against any prescribed value. In a linear computation allow multiplication of a variable $x$ by a selected entry. Split $x=\sum_{a\in k}x_a$ with $x_a$ enabled by the test for $a$, and output $\sum_a ax_a$. Thus the value is forced. Use this for a polynomial-size arithmetic branching program, that is, a directed acyclic network adding incoming values after weighting edges by field constants or individual entries. The entire network is a **single** system of equations.

For completeness, partition a square matrix into first entry $a$, row $u$, column $v$ and trailing block $B$. Write $c_j$ for the coefficients of $\det(I-tB)$ in ascending order, with zeros outside their range. The coefficient of degree $j$ for the full matrix is
$$
 c_j-a c_{j-1}-\sum_{h=0}^{j-2} (uB^h v)c_{j-2-h}.
$$
This follows from the Schur complement using the formal geometric series for $(I-tB)^{-1}$. Starting with the empty matrix, use successive trailing blocks. Multiplying a previous value by $uB^h v$ uses a column multiplication, $h$ matrix-vector products and a row multiplication, all linear in prior values with individual entry weights. The network has polynomial size and the leading coefficient gives the determinant up to the fixed sign.

## 3. Recovering the unknown target flag

Conjoin a test for ordinary comparison in the final output. Henceforth assume at least one such comparison exists. Work in one mode, numbering its blocks in flag order. Write $V_i$ for the span through block $i$, with $V_0=0$. The subspace $W_i=f(V_i)$ is independent of the comparison by assumption 1. We will use it in linear tests without computing it.

Enable each proposed block image by an ordinary comparison marking **all** the specified basis images. For $W_i$ use as available generators all individual columns of enabled blocks through $i$. This gives an exact spanning set, since these columns lie in $W_i$ and any one comparison provides a basis. An empty input list already gives rejection.

Write $e_1,\ldots,e_n$ for the target basis and $E_{>j}$ for the span of vectors after $j$. Define the leading positions
$$
 J_i=\{j:e_j\in W_i+E_{>j}\}.
$$
Membership has a positive span test by Section 2. **Nonmembership also has a positive test without lists of dual images.** Here are the details.

Suppose enabled columns span a space $W\le k^n$ of known dimension $d$. For any fixed linear map $A:k^n\to k^n$ we can test both $\operatorname{rank}(A|_W)\ge s$ and $\operatorname{rank}(A|_W)\le s$ for $0\le s\le d$. Take an extension $K$ of polynomial order greater than $n^3$. Over fixed $k$ this can be constructed by trial of monic polynomials and division by all potential factors up to half their degree. For $l\le n$ use the maps $\pi_l(t):K^n\to K^l$ with entries $t^{aj}$ for $1\le a\le l$, $1\le j\le n$ and $t\in K$.

Any $l$ independent columns remain independent under at least one such map. Indeed in their $n$ by $l$ matrix, select the independent rows greedily from last to first. The sorted row indices dominate those of every other nonzero maximal minor coordinatewise by the ranks of suffixes. In the Cauchy–Binet expansion after projection, the highest power of $t$ for any minor pairs these indices in increasing order with $1,\ldots,l$, uniquely by strict rearrangement. The selected minor has strictly highest degree, at most $n^3$, with nonzero coefficient. The zero-dimensional case is automatic.

Thus the first test asks for some $t$ such that $\pi_s(t)A$ maps $W_K$ onto $K^s$, where the subscript denotes scalar extension. For the second ask for some $t$ such that $\pi_{d-s}(t)$ maps $W_K\cap\ker A$ onto $K^{d-s}$. Test each basis vector for a preimage by an enabled linear combination, imposing $Aw=0$ also in the second case. The extension equations use ordinary $k$-coordinates. Ranks are unchanged by scalar extension. Apply the tests to successive target coordinate prefixes, padded by zeros. A leading position is exactly where prefix rank increases by one. Comparing consecutive exact ranks gives positive tests for both alternatives.

The sets $J_i$ are nested and have size $\dim W_i$, by echelon reduction. Let $D_i=J_i\setminus J_{i-1}$ in increasing order. Its size is $b_i$. Tests for both outcomes of $j\in D_i$ follow by conjunction and disjunction. We can also test that $j$ is the $a$-th element of $D_i$. For instance count the membership bits before $j$ with a layered network of states $(l,c)$ for processed length and count. Start at $(0,0)$ with one. Transfer the value along the unique enabled edge for each bit, adding incoming values. This uses Section 2 with transfers enabled by the yes and no tests, in one linear system. The final state with count $a-1$ has value one exactly in the required case if $j\in D_i$.

For a proposed target column $y$ of block $i$ reduce it modulo $W_{i-1}$ to the unique vector supported off $J_{i-1}$. Uniqueness and existence follow from the invertible pivot minor. For $j\in D_i$ its resulting coordinate equals $a$ just when
$$
 y-a e_j\in W_{i-1}+\operatorname{span}\{e_l:l\notin J_{i-1},\ l\ne j\}.
$$
This too uses only enabled columns. By disjoining over $j$ with a fixed ordinal position in $D_i$, we get exactly one true value per entry of the reduced $b_i$ by $b_i$ block matrix. Its determinant is available by Section 2. On a true tuple it is nonzero. Indeed $W_i$ projects isomorphically to the coordinates $J_i$ and reduction kills the coordinates $J_{i-1}$. These reduced coordinates identify the quotient $W_i/W_{i-1}$ with $k^{b_i}$.

In the adapted source basis and original target basis the full determinant is the product of these quotient determinants times the sign of concatenating the lists $D_i$. To see this, subtract earlier columns to perform the reductions and reorder target rows by the concatenation. The matrix is block lower triangular. Test the sign by counting inversions modulo two with the same network method, using the membership tests on pairs of positions from distinct blocks. Include the known inverse determinant of the source basis change if the requested determinant uses the original basis. This treats arbitrary block sizes and arbitrary locations of the target pivots.

## 4. Correlations between determinants

Let $L$ be the true set in $R^I$ of logarithms of quotient determinants using the above target identifications. It is a coset $c+H$, by composing one comparison with all source automorphisms. For each $J\in\mathcal J$ and $z\in R^J$ construct an ordinary comparison testing $z\in\operatorname{pr}_J L$. Disjoin over the joint lists on those blocks. For each choice use one marked TI test requiring all those column images **together**, conjoined with the tests for their quotient determinants. This gives exactly the claimed predicate. Testing each block independently here would lose information.

It remains to impose $x_J\in\operatorname{pr}_J L$ for a common variable $x\in R^I$. Introduce a coefficient $t_{J,z}\in R$ enabled by the preceding test and impose
$$
 \sum_z t_{J,z}=1,\qquad x_J=\sum_z t_{J,z}z .
$$
This is exact even for composite $m$. Every subgroup is an $R$-submodule, so affine combinations stay in the coset, and each element can be chosen alone. Add the three equations requiring $Px$ plus the three sign and basis corrections to equal the requested logarithms. For each sign use the same enabled-coefficient method on its one true value. Section 2 compiles the system to one ordinary TI test.

The vectors satisfying just the local conditions form $c+H_{\mathcal J}$. Their totals are exactly $Pc+PH$ by assumption 3. Therefore accepting guarantees an actual simultaneous transporter, even if the chosen vector of quotient values itself does not lift. A true transporter of the desired determinants always gives acceptance. This proves the theorem. All constructions have constant nesting depth independent of the dimensions and number of flag steps. In particular the counter and determinant networks are linear systems internally, not sequences of nested tests.

## 5. Interpreting and applying the condition

Use the pairing $x,y\mapsto\exp(2\pi i\langle x,y\rangle/m)$ on $R^I$. The annihilator of the inverse image of $\operatorname{pr}_J H$ consists exactly of the relations on $H$ supported on $J$. The annihilator of an intersection of subgroups is the sum of their annihilators, by duality of finite abelian groups (or taking double annihilators of the sum). Thus $PH_{\mathcal J}=PH$ holds precisely when each pullback by $P$ of a character annihilating $PH$ is a sum of the indicated local relations. One needs this only for the totals.

Suppose, for example, the coordinates split into groups and in each group the values on $H$ are $(a_i t)_i$ for one freely varying $t\in R$, independently across groups. Each coordinate condition $a_i t=x_i$ is empty or a residue class modulo a divisor of $m$. Pairwise consistency implies joint consistency by the generalized Chinese remainder theorem. Thus all singletons and pairs suffice, without supplying the partition or exponents. In contrast the even-sum subgroup in $(\mathbb Z/2)^r$ has full projections on all proper subsets but a constrained total. The condition cannot simply be dropped from the local calculation.

The theorem also works after polynomially many alternative initial markings, provided every comparison is included in some branch and the hypotheses hold for comparisons and self-comparisons of the marked systems. Use Section 2 for the outer disjunction. For example, a fixed number of vector images drawn from polynomial lists can kill a large action on the graded pieces. The branches need not be disjoint.

Here is a version requiring no target lists as extra input. Use the given source bases. For a fixed bound $s$, enumerate the target vectors of support at most $s$ in their given coordinates, in each mode. Use singleton blocks. On the class where all comparisons take the chosen basis vectors into the corresponding target lists, the source stabilizer is upper triangular in the chosen bases and condition 3 holds for subsets of bounded size, this is a raw-input many-one reduction. The target flag can be dense even when each listed vector has small support, since echelon reduction need not preserve support bounds.

More generally the columns in a list can be arbitrarily dense. A useful source of such lists is a bounded-degree linear relaxation of the comparison equations. Use variables for the three matrices and their inverse transposes, include the inverse equations and the tensor comparison equations, and take all monomial multiples of these equations up to a fixed degree at least three. Replace each monomial by its own variable, fixing the constant to one. This polynomial-size linear system contains every true point. Project the solution space onto each block of primal columns. If all these affine dimensions are at most $C\log_q N$ for fixed $C$ and input length $N$, enumerate the resulting lists. Inconsistency already rejects. This supplies another raw sufficient class subject to the flag and character hypotheses for Theorem 1, with no sparsity assumption. Only the flag hypothesis is needed in Theorem 2, which also applies to the preceding sparse example. The theorem does not assert that an arbitrary input satisfies them.

## 6. Three-block locality after taking determinants

Let $G$ be the full group induced by the source automorphisms on the graded spaces, a subgroup of $\prod_{i\in I}\mathrm{GL}_{b_i}(k)$. Define
$$
 G_{[3]}=\{g:g_J\in\operatorname{pr}_J G\text{ whenever }1\le |J|\le3\}.
$$
Here the test is on **matrices**, before taking determinants. Write $\Delta$ for the homomorphism giving the three products of the graded determinants.

**Lemma.** $\Delta(G_{[3]})=\Delta(G)$. In fact for every prime $\ell\ne\operatorname{char} k$, a Sylow $\ell$-subgroup of $G$ is still Sylow in $G_{[3]}$.

**Proof.** Take a Sylow $\ell$-subgroup $A$ of the original source automorphism group. Its image $A_0$ in $G$ is Sylow, since under a surjection the index of the image divides the original index. Extend $A_0$ to a Sylow $\ell$-subgroup $B$ of $G_{[3]}$. For each $J$ of size at most three, $\operatorname{pr}_J B$ is an $\ell$-subgroup of $\operatorname{pr}_J G$ containing its Sylow subgroup $\operatorname{pr}_J A_0$. Thus the projections agree.

Split the three flags $A$-equivariantly by averaging linear sections over $A$, permissible since its order is invertible in $k$. For $b\in B$, act block diagonally by its tuple in those splittings. On any triple of summands, one in each mode, this map agrees with the restrictions of an actual element of $A$ by the preceding projection equality. It therefore preserves the restriction of the original tensor there. Multilinearity proves preservation everywhere, so $B\subseteq G$. This proves the Sylow assertion, and it gives the determinant assertion since $|k^\times|$ is prime to the characteristic. In particular no equivariant splitting for the entire source group is needed.

For complete flags all graded groups are one-dimensional, so this proves condition 3 of Theorem 1 for all triples and smaller sets. More generally, this direct application to determinant coordinates works whenever each individual graded image has determinant kernel of order coprime to $q-1$. Indeed fix $\ell\mid q-1$. In the $\ell$-part of $H_{\mathcal J}$ each local tuple lifts to the corresponding projection of $A_0$, by the Sylow image property applied to local determinants. Each block lift in the projection of $A_0$ is unique by injectivity of its determinant. Thus all local lifts agree on common blocks and give an element of $G_{[3]}$. Apply the lemma prime by prime. For general blocks we instead use the following construction.

## 7. Realizing relations among quotient maps

**Theorem 2 (main theorem).** Under just assumptions 1 and 2, prescribed simultaneous determinants reduce to a single ordinary TI comparison in polynomial time.

### 7.1 From ordinary tests to equivalent labels

We describe a way to turn tests for the edges of a finite undirected graph into a collection of systems $A_x$, one per vertex, whose isomorphism relation is precisely connectedness of the enabled edges. It uses a parity construction in the spirit of [Cai, Fürer and Immerman](https://people.cs.umass.edu/~immerman/pub/opt.pdf). Each edge is equipped with an ordinary comparison that may or may not succeed. Give it a conditional bit shift as in Section 2, with the same decoration in all systems. At each vertex sum its incident bits, starting from zero. In $A_x$ mark the index $\delta_{vx}$ in the final bit algebra at vertex $v$. The starting and final marks can be on the same algebra for an isolated vertex. Between $A_x$ and $A_y$ the shift vector must have boundary $\mathbf e_x+\mathbf e_y$ over $\mathbb F_2$. This is possible precisely within a component, by summing over a component for necessity and taking a path for sufficiency. Each system has polynomial size in the graph and the total size of its tests. In particular the construction does not require evaluating the tests.

For any polynomial slot set we can use an algebra with one primitive idempotent per slot. It allows an arbitrary permutation. If the slots are a Cartesian product, link them to the factor sets by the linear arrows sending a basis vector to the basis vector of each projection. This forces the product permutation. To require slots to carry equivalent labels, attach the systems constructed above via the projection action and blockwise operations of Section 2. The graph used for the labels will be bipartite between slots on the two sides. It is important that the resulting matching tests **connectedness**, not adjacency. We verify below where they coincide.

### 7.2 Two lists of matrices per block

Continue to conjoin the ordinary test, and assume a comparison exists. Use the quotient coordinates of Section 3. Write $C_J$ for the set of true tuples of graded maps on $J$ and $G_J=\operatorname{pr}_J G$. Then $C_J$ is a left coset of $G_J$. For singleton $i$ write $C_i,G_i$.

For clarity, a matrix specified by tests has exactly one successful value test per entry. The reduction need never find that value. Every reduced candidate matrix, including those of unavailable candidates, has this description by Section 3. Equality **and inequality** of two such matrices have positive tests. For inequality disjoin over a differing entry and its two different values. Invertibility and singularity have positive tests by the determinant network. Products of a bounded number of matrices use networks with selected entry weights. Inverses on invertible inputs use the cofactor formula, testing all possible nonzero denominator values. One may assign the identity as a default inverse on singular inputs. These operations use a fixed number of nested constructions independent of the dimensions.

For $|J|\le3$, membership of a specified tuple in $C_J$ has a positive test. Disjoin over the products of the corresponding candidate lists. Require an ordinary comparison taking the named columns to those proposed images simultaneously, and test that every reduced matrix agrees with the specified one. The same method permits disjunction over **all true** matrices in $C_i$ by running through its available candidates. There is no requirement that one comparison witness the answers to different tests.

At each block form a target list $M_t$ consisting of the distinct invertible reduced candidates, and a source list $M_s$ of the distinct quotients $u^{-1}v$ for $u,v\in M_t$. Thus
$$
                    C_i\subseteq M_t,\qquad G_i=C_i^{-1}C_i\subseteq M_s .
$$
Both lists may have extra matrices. Implement them using a fixed number of slots from the raw lists and all ordered pairs of raw indices. Keep only first occurrences of eligible matrices. Both retention and discard have positive tests, using the entry tests above and invertibility. Discarded slots remain present as dummy slots. In particular for a specified matrix $a$ even the test $a\notin M_s$ or $a\notin M_t$ is positive, by requiring a discard or an inequality at each slot. This uses the **raw** lists, not negation of ordinary isomorphism.

### 7.3 Recognizing incomplete orbits

On the disjoint union of two copies of the full matrix group, called source and target, consider the relation generated by edges
$$
                   (s,x)\longleftrightarrow(t,cx),\quad c\in C_i .
$$
This is for the proof only. We never enumerate that group. The component of $(s,x)$ consists of $G_i x$ on the source and $C_i x$ on the target. The component of $(t,y)$ consists of $C_i^{-1}y$ on the source and $C_i C_i^{-1}y$ on the target. These descriptions follow by writing $C_i=c_0G_i$.

Call a retained slot deficient if its component is not fully represented in $M_s\amalg M_t$. There is a **positive** test for deficiency. Use the displayed descriptions, disjoining over one or two available candidates for elements of $C_i$ and testing absence of the resulting matrix from the appropriate raw list as in Section 7.2. Declare discarded slots deficient as well. Thus every retained component is either wholly present or all its present slots are deficient. The component of the source identity is wholly present. This last fact guarantees a place to read the answer.

Use the same slot indices $M_s\amalg M_t$ including dummies on both sides of the new comparison. The labels $s,t$ describe two kinds of slots, not two sides of the new comparison. Give the following tests for edges from a slot on the left to one on the right.

* A forward edge goes from a retained $(s,x)$ to a retained $(t,y)$ with $yx^{-1}\in C_i$.
* A reverse edge goes from a retained $(t,y)$ to a retained $(s,x)$ with $yx^{-1}\in C_i$.
* A stationary edge goes from any deficient slot to its identical index.

Use the connectedness labels of Section 7.1 on this graph. For a wholly present component, starting at its source-kind slots on the left, the graph consists of a complete bipartite graph to the target-kind slots on the right. There is no stationary edge and no connection to any deficient slot. Thus in particular a permitted permutation must send each source identity on the left to a target slot containing an element of $C_i$.

### 7.4 Testing correlations and determinants

For each $J$ of at most three blocks take the product of their slot sets with its forced product permutation. Use the graph whose edges require an individual edge in each position, with one further condition if **all** the edges are forward. In that case require
$$
                         (y_i x_i^{-1})_{i\in J}\in C_J .
$$
This is a positive test. Formally disjoin over the three choices of edge type in each position, so there is no need to negate feasibility. Impose the corresponding connectedness labels.

For the left tuple of source identities the connected component cannot use any deficient or stationary slot, and all its edges are forward from left to right. On this part of the graph the relation is complete bipartite on each component. Indeed if a left tuple $x$ and another $x'$ have a common neighbor, then $x'x^{-1}\in G_J$, so $C_J x'=C_J x$. Restricting to represented vertices does not change this equality of neighborhoods. Thus the images of the identities under the individual slot permutations give a tuple $g$ with $g_J\in C_J$ for every $J$ in question.

For each block include also the regular shift set $k^\times$, with shift $d_i$ in multiplicative notation. On the product of slots with this set use the preceding individual edge tests, requiring on a forward edge
$$
                          z'=\det(yx^{-1})\,z
$$
for the two multiplicative indices. On the component of the left source identity the extra condition is equality of colors $z/\det x=z'/\det y$. It preserves the complete bipartite property there. Consequently $d_i=\det g_i$. Form the requested products, including the basis and pivot corrections of Section 3. For instance disjoin over the at most eight mode sign patterns, requiring also their sign tests.

Conversely suppose $g_J\in C_J$ for every $J$ tested. On wholly present components at $i$, send $(s,x)$ to $(t,g_i x)$ and $(t,y)$ to $(s,g_i^{-1}y)$. These are inverse bijections between the two kinds of slots there. Fix all deficient slots, including dummies. Every individual and product edge test is now met, with multiplicative shift $\det g_i$. The decorations extend independently. This proves that the admissible tuples before imposing determinant values are exactly $f_0G_{[3]}$, for any one true graded comparison $f_0$. Section 6 gives exactly the required determinant set. The resulting ordinary comparison is therefore equivalent to the requested simultaneous test.

All products here involve at most three polynomial lists or one list and a fixed multiplicative group. No iteration of the conditional construction depends on the number of blocks, their dimensions or the group orders. Each graph uses only polynomial size and a fixed number of such construction levels suffices. This proves the claimed many-one bound.

## 8. Two modes suffice

**Corollary.** In the main theorem it is enough to supply flags, adapted bases and lists on any two source modes, with no information on the third mode.

Write $T$ as a bilinear map $U\times V\to W^*$ with the data on $U,V$. First suppose its image spans $W^*$. A comparison on this output acts by inverse transpose, whose determinant must be inverted. The proof of Sections 1–3 and 6–7 applies verbatim with a bilinear output. In Section 6, dualize the splitting on $W^*$ to test the form on triples of summands. A basis change on the output list is accounted for exactly as in Section 3.

Order pairs of input blocks lexicographically. In $W^*$ use the increasing spans of the products of basis vectors in all pairs up to the current one. These spans are invariant because maps preserving the input flags take each product to a combination of products at weakly earlier pairs. Skip steps without a dimension increase. At each increase choose actual products from the new pair extending the basis so far. For their simultaneous images take all pairs of entries from the two input lists and evaluate the corresponding products in the target tensor. Every comparison supplies an entry, and the cost is polynomial. This gives all the missing data.

If the products span a proper subspace instead, compare on that subspace and its target counterpart. Unequal dimensions already reject. With equal dimensions, arbitrary linear isomorphisms of the image spaces extend to invertible maps of the ambient output spaces with any prescribed nonzero determinant by scaling one complementary vector. Hence ignore the output determinant on the restricted problem, by disjoining over its possible values. The zero map is immediate by checking that the target also vanishes. No concision hypothesis in the input modes was used.

### A check using only the raw tensors

For the degree-bounded linear relaxation in Section 5, compute it also for the source paired with itself. In each of two modes generate the unital matrix algebra spanned under sums and products by the projected self maps. A flag invariant under this algebra is invariant under every actual automorphism. One can simply test the coordinate flag by linear equations, or use a composition series computed by the finite-algebra procedure described in [the representation argument, Section 4](Rigid.md). For an adapted basis compute the affine dimensions of the cross-comparison relaxation on the resulting column blocks. If they are all at most $C\log_q N$ for fixed $C$, explicit enumeration and the corollary give a single ordinary TI test in polynomial time. Inconsistency of the cross relaxation already rejects. This is a checkable sufficient condition and requires no knowledge of the actual stabilizer.

### A source flag need not identify its target in advance

Here is a raw example illustrating the information in the complete-flag theorem. Let $X$ be a simple graph of minimum degree two, and use coordinates for vertices, edges and incident pairs in the form
$$
                       \sum_{v\in e} x_v y_e z_{v,e}.
$$
The minimum nonzero contraction rank on the edge mode is two. Its minimizers are exactly the coordinate lines, since the rank is the number of vertices incident to the support and two different edges use at least three vertices. Therefore the edge action is monomial. The annihilators of the vertex kernels of these contractions recover the two-dimensional coordinate planes of edge endpoints in the dual vertex space. Their nonzero pairwise intersections are precisely the vertex lines by the minimum degree assumption. This forces a monomial vertex action preserving incidence. The incidence-pair action is then monomial by the independence of the distinct monomials $x_v y_e$. Thus if $X$ has trivial automorphism group, all source automorphisms are diagonal in the given bases. Against another graph tensor of the same kind use all nonzero one-sparse vectors as lists. The complete-flag theorem applies. Knowing the target flag of a fixed coordinate ordering in the vertex mode on a yes pair would already identify the unique graph isomorphism by successive coordinate differences. The construction does not have to find it.

The unrestricted tensor problem remains open. In particular a small abstract stabilizer does not supply short lists of target images.
