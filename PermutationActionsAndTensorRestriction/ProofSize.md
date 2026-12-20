# Sparse proofs for conjugacy with growing multiplicity gaps

## 1. Results

Consider the literal conjugacy equations from [Galesi, Grochow, Pitassi and She, Open Question 7.3](https://arxiv.org/pdf/2305.19320#page=32),
$$
             XA=BX,\qquad XY=YX=I_n .
$$
Use ordinary Polynomial Calculus over a field $F$. Each input line is a single entry equation with its right side subtracted. The rules take a scalar linear combination of at most two earlier lines or multiply one earlier line by a single variable. The last line is $1$. Size counts all nonzero monomial occurrences after expansion and collection within each line, including the used inputs. No degree bound is imposed.

**Theorem 1.** Let $A,B$ be displayed diagonal matrices over $F$. For each label of unequal multiplicities let $r_i<s_i$ be the two multiplicities in increasing order. Suppose there is at least one such label and each $r_i\ge1$. Write $R=\min_i r_i$. Call a label visible if $s_i-r_i$ is nonzero in $F$. Every refutation has size at least
$$
       \Omega\left(\min\left\{R^3,\min_{i\ \mathrm{visible}}r_i s_i\log(2s_i)\right\}\right),
$$
where an empty inner minimum is infinite. When no gap is visible the bound is cubic in $R$ even for arbitrarily growing gaps.
In particular, if each $r_i\ge c n$ for fixed $c>0$ and at least one gap is nonzero in $F$, the minimum size is
$$
                        \Theta_c(n^2\log(2n)).
$$
The gaps may grow proportionally to $n$ or oscillate. This applies, for example, to complementary coordinate projections of ranks $m$ and $2m$ in dimension $3m$ when $m$ is nonzero in the field.

**Theorem 2.** Take $P$ of shape $r\times s$ and $Q$ of shape $s\times r$ with independent entries, $1\le r<s$. For
$$
                   PQ=I_r,\qquad QP=I_s
$$
the minimum size is at least $\Omega(\min\{rs\log(2s),r^3\})$ over every field, and at least $\Omega(r^3)$ if $s-r$ vanishes in $F$. If $s-r$ is nonzero in $F$ and $s\log(2s)\le C r^2$ for a fixed $C$, the answer is $\Theta_C(rs\log(2s))$. In the latter range the degree-two trace proof is optimal up to constants even against proofs of unrestricted degree.

The lower bounds apply to a stronger calculation in which matchings can be normalized after each operation. A proof might use large powers and arrange cancellations at high degrees. We control its effects on single edges using only the pairs of edges seen in its supports. The main step removes the few vertices that occur in too many pairs, while controlling pairs exposed by the removal. This avoids relying on the gap being small compared with the multiplicities.

## 2. The matching calculation

Take a finite nonempty collection of disjoint complete bipartite boards with sizes $r_i\times s_i$, $1\le r_i<s_i$. Write $x_e$ for a variable at a cell, viewed as an edge. A monomial with two distinct incident edges is zero. Otherwise erase powers to obtain a matching, including the empty matching for the constant. These rules are associative, since multiplication is union with zero on conflicts. The input lines are the vertex equations
$$
                        \sum_{e\ni v}x_e-1.
$$
Use the same two rules as above with immediate normalization, measuring size in matching terms. We prove the lower bound of Theorem 1 for this calculation.

Both original systems map to it. For a rectangular inverse pair, send $P_{ab}$ and $Q_{ba}$ to the same edge. Off-diagonal inverse products vanish, and diagonal entries give the vertex equations. For conjugacy, set forward and reverse entries between different labels to zero. At equal-count labels use mutually inverse fixed bijections. Every remaining label gives its own inverse board, transposing the indexing convention if necessary. The intertwining equations vanish. The substitutions send each variable to an edge, zero or one, so proofs map line by line with no increase in size. Zero lines and copies may be retained at zero additional cost by omitting them or reusing the original line.

## 3. Removing vertices with many pairs

Let $R=\min_i r_i$ and $S$ be the size of a matching calculation ending in $1$. Bounded $R$ needs only the trivial lower bound $S\ge1$, with an adjustment of absolute constants. Also, if $S\ge 2^{-20}R^3$, we already have the stated lower bound. Assume henceforth that $R$ is sufficiently large and
$$
                              S<2^{-20}R^3.
$$

For every matching term of exactly two edges, charge one occurrence to each of its four vertices. Mark every vertex with charge at least $R^2/1024$. Fewer than $R/256$ vertices are marked, since total charge is at most $4S$.

Pin each marked vertex to a distinct unmarked partner on the other side of its own board. Choose uniformly among injections from the marked vertices on one side to the unmarked vertices on the other, independently in the two directions and on different boards. Set pinned edges to one and all other edges incident to their endpoints to zero. This restriction respects normalized multiplication. The remaining boards have sizes $u_i\times v_i$ obtained by subtracting the same number from both sides, with $u_i\ge r_i-R/256$ and $v_i\ge s_i-R/256$. The restricted calculation still ends in $1$, with vertex inputs on the remaining boards or zero.

Each specified edge has probability at most $2/R$ of being pinned. A matching term of size at least three can give a two-edge term only if at least one of its first three edges in any fixed ordering is pinned. Consequently the expected number of newly exposed two-edge terms is at most $6S/R<R^2/1024$, even counting terms before cancellation. Fix a choice attaining at most $R^2/1024$ such terms. At each surviving vertex the total two-edge charge is now at most $R^2/512$. This counts both inherited and exposed pairs. No assumption about the maximum matching size was used.

In this restricted calculation put
$$
 D_e=\{f: \ x_ex_f\text{ occurs as an exact two-edge term in some line}\}.
$$
These are sets of disjoint partners, possibly on other boards. Call $e$ bad if $|D_e|\ge R/8$. Each vertex is incident to at most $R/64$ bad edges, by the charge bound. We call the other edges good. All of these sets are defined using the entire restricted calculation.

## 4. Controlling the single-edge coefficients

For each line $L$ denote its constant by $c(L)$ and its single-edge coefficient at row $a$, column $b$ of board $i$ by $l_{iab}(L)$. We propagate row and column coefficients $\alpha_{ia},\beta_{ib}$ satisfying
$$
 l_{iab}(L)=\alpha_{ia}+\beta_{ib}\quad\text{on every good edge},\qquad
 c(L)=-\sum_{i,a}\alpha_{ia}-\sum_{i,b}\beta_{ib}.
 \tag{1}
$$
A vertex input uses the corresponding unit vector. Linear combinations propagate these vectors linearly, and the proposed vector after **any multiplication** is zero. For each board count $h_i(L)$, the number of nonzero $\beta_{ib}$ on that board.

We prove (1) up to and including the first line with $h_i\ge v_i/4$ on some **visible** board. Only multiplication needs proof. Suppose $L$ is multiplied by $x_e$ before this stopping rule has been triggered. Every single edge $f$ disjoint from $e$ in $L$ must belong to $D_e$. Indeed the output coefficient of the pair $\{e,f\}$ is the sum of the old coefficients of $\{f\}$ and $\{e,f\}$. If that pair does not occur in either line, the singleton coefficient was zero.

The output has zero constant and its only possible singleton is $e$. For bad $e$ this suffices. For good $e$, temporarily remove its two endpoints, remove all bad edges and also all edges in $D_e$. On each remaining board the graph is connected and spans all remaining vertices. To see this, at most $R/64+R/8$ edges per vertex are missing after endpoint deletion. Both remaining side sizes exceed $R/2$. Each vertex has more than half of the opposite side as neighbors, so any two vertices on the same side have a common neighbor.

On this graph every $\alpha_{ia}+\beta_{ib}$ vanishes by the preceding singleton observation and (1). By connectedness the remaining column coefficients are constant on each board and the remaining row coefficients are their negatives. On visible boards $h_i(L)<v_i/4$ and at most one column was removed, so these constants vanish. On every other board the remaining coefficients sum to zero because both the pinning and the temporary endpoint deletion preserve the difference $s_i-r_i$, which vanishes in $F$. Thus the total contribution outside the two endpoints of $e$ is zero. Formula (1) now says that $c(L)+l_e(L)=0$. This is precisely the output coefficient at $e$. The zero vector after multiplication is therefore valid.

If the stopping line never occurred, apply (1) to $1$. The graph of good edges alone is connected on each board by the same bound. The small column supports on visible boards and zero discrepancies in $F$ elsewhere again give a zero sum of coefficients. This contradicts the constant term. Hence the stopping line exists, which is already impossible when there are no visible boards.

## 5. Counting the cost of binary addition

Fix a board $i$ triggering the stop and write $u=u_i$, $v=v_i$, $h=h_i$. On every line of the prefix including that line, $h\le v/2$, since a binary combination can at most add the parent support sizes. For any row with zero $\alpha$ there are at least $h$ nonzero sums $\alpha+\beta$ before excluding bad cells. A row with nonzero $\alpha$ has at least $v-h\ge h$ such sums. For the first kind of row, the total loss over those rows is at most $h R/64$, counting bad cells in the $h$ supported columns. For each row of the second kind at least $v/2-R/64\ge v/4\ge h/2$ good nonzero sums remain. Thus every line has at least $uh/4$ nonzero singletons.

From each nonzero column coefficient at the stopping line trace a path backwards through a parent with that coefficient nonzero until reaching an input. The paths never cross a multiplication output. Within distance $d$ of the stopping line at most $2^{d+1}$ nodes can be reached backwards, and each input has at most one supported column. Taking $d=\lfloor\log_2 v\rfloor-5$ shows that at least $v/8$ paths have length greater than $d$. Each line is visited by at most its own $h$ paths. Hence the sum of $h$ over the prefix is $\Omega(v\log(2v))$, even with arbitrary reuse. The singleton count gives
$$
                         S=\Omega(uv\log(2v)).
$$
This proves the lower bounds, since pinning changed neither side by more than a fixed small fraction.

## 6. Upper bounds and scope

For rectangular inverses, add the two lists of diagonal equations separately in balanced binary trees. Both products have identical traces, so subtraction gives the visible nonzero scalar, which can be rescaled to one. Each level costs $O(rs)$ and there are $O(\log(2s))$ levels.

For diagonal conjugacy choose a discrepant label with gap nonzero in $F$. Between different labels $XA-BX$ gives individual vanishing variables after scalar rescaling. In each desired diagonal inverse equation, cancel the products using these crossing variables by multiplying the corresponding vanishing variables by their companions and adding in a balanced tree. This costs $O(n\log(2n))$ per selected diagonal equation. The remaining terms are exactly the two rectangular diagonal systems, so their trace comparison finishes in total size $O(n^2\log(2n))$.

Both upper bounds use degree at most two. The statements concern the indicated coordinates and expanded binary proofs. They leave general changes of basis, gaps vanishing in the field and the unrestricted very unbalanced rectangular regime outside the sharp comparison. $\square$

## 7. A subcubic criterion for simultaneous conjugacy

For a fixed number of labels and bounded block sizes, a trace test completely determines whether one can stay below cubic size in the following regime. It also shows why a discrepancy in numbers of individual indecomposable blocks need not suffice for the quadratic-logarithmic upper bound.

Fix a finite list of matrix tuples $T_i=(T_{i,h})_h$, each tuple acting on its own $F$-space $V_i$ of dimension at most $D$. All tuples have the same index set for $h$. Take the source tuple $A$ and target tuple $B$ to be displayed direct sums with $a_i$ and $b_i$ copies of $T_i$ respectively, both of total dimension $n$. Suppose every $a_i,b_i\ge cn$ for fixed $c>0$. Consider the literal equations
$$
                 XA_h=B_h X\quad\text{for all }h,\qquad XY=YX=I_n.
$$
Write $M_{ji}$ for the space of maps $U:V_i\to V_j$ with $UT_{i,h}=T_{j,h}U$ for all $h$.

**Theorem 3.** Test whether there exist matrices $H_i$ on $V_i$ satisfying
$$
 H_j U=U H_i\quad (U\in M_{ji},\ \text{all }j,i),\qquad
                   \sum_i (a_i-b_i)\operatorname{tr}(H_i)\ne0 .
 \tag{2}
$$
If the test succeeds the minimum sparse size is $\Theta_{c,D}(n^2\log(2n))$. If it fails, every refutation has size $\Omega_{c,D}(n^3)$. This latter implication does not assert that the equations are refutable. The test uses only linear algebra, since bases suffice in all intertwiner spaces.

For example, the matrices $H_i$ may be evaluations of a common noncommutative polynomial on the tuples. Thus a difference of traces of any such polynomial suffices for the first conclusion. For a single matrix over a splitting field with displayed Jordan blocks, the test succeeds exactly when the total algebraic multiplicity of some eigenvalue differs in $F$. Indeed the intertwining condition with an individual Jordan block forces its $H_i$ to commute with that block and hence to be upper triangular with constant diagonal. For two blocks at the same eigenvalue use the intertwiner taking the last basis vector to the first and killing the others, in the convention with ones on the superdiagonal. Their two diagonal values must agree. Conversely take the identity on a selected eigenvalue and zero elsewhere, since there are no intertwiners between distinct eigenvalues.

In particular take $2m$ blocks of size two and $m$ blocks of size one versus $m$ blocks of size two and $3m$ blocks of size one, all nilpotent. The ranks differ, yet the second conclusion applies over every field. Even in characteristic zero the cubic lower bound holds in these displayed Jordan coordinates.

**Proof in the first case.** Form $H_A,H_B$ by taking the corresponding direct sums of $H_i$. On any source-target pair of block copies the equations on $X$ impose exactly membership in $M_{ji}$. By (2) the entries of $H_BX-XH_A$ on this pair follow by linear combinations of at most $D^2$ independent local scalar equations. Thus the trace of $(H_BX-XH_A)Y$ is derivable with size $O_D(n^2\log(2n))$, multiplying each local consequence once by an entry of $Y$ and using balanced summation. Subtract the same quadratic polynomial obtained by taking
$$
             \operatorname{tr}(H_B(XY-I))-\operatorname{tr}(H_A(YX-I)).
$$
These latter sums use only $O_D(n)$ inverse entries, each with $O(n)$ terms. This gives a nonzero constant by (2). For the lower bound, send block pairs of the same type to identity matrices times matching variables on the corresponding board, in both directions. Send all other pairs to zero. Equal-count boards can simply be matched by fixed bijections. The hypotheses of §§2–5 apply on the remaining boards, which are nonempty in number by (2).

**Proof in the second case.** We now work with ordinary expanded monomials, without matching normalization. A cell is a pair of block copies, one on each side. It contains all entries of the corresponding $X$ block and the reverse $Y$ block. Its endpoints are the two block copies. Call the proof size $S$ and suppose $S<\epsilon n^3$, where $\epsilon>0$ will be sufficiently small in terms of $c$. It suffices to treat large $n$.

First prune vertices as in §3, this time charging each monomial of **total degree three** to all its distinct endpoints, at most six. Put $\eta=c^2/4096$. Mark vertices of charge at least $\eta n^2$. Choose $\epsilon$ so small that $6\epsilon/\eta<c/8$ and $8\epsilon/c<\eta$. There are fewer than $cn/8$ marked vertices. Pin these in their respective types to uniformly injected unmarked partners of the same type on the other side. Use identity maps in both directions for pinned pairs and zero all other blocks incident to a pinned endpoint. The restricted system is the same on the remaining copies, with at least $7cn/8$ per type on each side. The differences $a_i-b_i$ are unchanged.

A variable becomes a nonzero constant with probability at most $2/(cn)$. Thus a term of degree greater than three can become cubic with probability at most $8/(cn)$ by considering just four of its factors with repetitions. Some choice of the pinning exposes fewer than $\eta n^2$ new cubic terms. For this choice every surviving vertex has cubic charge at most $2\eta n^2$.

Next substitute in each remaining $X$ block a generic linear combination of a basis of the corresponding $M_{ji}$, with independent indeterminates in each cell. Keep $Y$ unchanged. This substitution is homogeneous and cellwise. Each degree-three term after substitution has the same set of cells as some degree-three term before substitution. We count sets of partner cells, so expansion within a cell is harmless.

For a cell $e$, let $D_e$ consist of the other cells $f$ such that a cubic term in the substituted proof uses one variable in $e$ and two in $f$. Call $e$ bad when $|D_e|\ge cn/8$. At any vertex the sum of $|D_e|$ over its incident cells is at most its pre-substitution cubic charge, because each pre-substitution cubic gives at most one ordered pair of the indicated kind. Thus each vertex has at most $cn/256$ incident bad cells.

We maintain the following invariant on each substituted line. Its linear terms in good cells are zero. There are matrices $A_s'$ for source copies $s$ and $B_t'$ for target copies $t$ such that its constant is
$$
                       -\sum_s\operatorname{tr} A_s'-\sum_t\operatorname{tr} B_t'
$$
and on each good cell $(t,s)$ the quadratic terms supported entirely in that cell sum to
$$
                \operatorname{tr}\big((B_t' U+U A_s')V\big),
 \tag{3}
$$
where $U$ is the generic substituted forward block and $V$ the independent reverse block there. There are no conditions on quadratic terms using two cells. For an inverse entry within a diagonal block the appropriate matrix unit gives (3), and for an off-diagonal block the quadratic terms use two different cells. Intertwining inputs vanish. Linear combinations preserve the invariant.

Multiplication by a scalar after pinning is immediate. A remaining multiplication uses a linear form in one cell $e$. The zero multiplier is harmless. For bad $e$, the output satisfies the invariant with zero matrices. Suppose $e$ is good and the multiplier nonzero. Every quadratic part of the parent supported in a single cell $f$ outside $D_e\cup\{e\}$ must vanish. Otherwise multiplication would produce a nonzero cubic part of cell degrees one in $e$ and two in $f$. No other part of the parent could cancel it, by the grading by cells and the absence of zero divisors in the polynomial ring.

On good cells outside this exclusion, (3) and the independence of all entries of $V$ imply
$$
                       B_t' U+U A_s'=0\qquad (U\in M_{ji}).
$$
Within each type the remaining bipartite graph of such cells is connected since fewer than half the opposite copies are missing at any vertex. Taking $U=I$ shows that all its $A_s'$ are a common matrix $H_i$ and all its $B_t'$ are $-H_i$. Between any two types at least one such cell also remains. Hence these matrices satisfy the intertwining part of (2). Since the test fails and the count differences were preserved, the parent constant is zero. The parent linear part in $e$ is zero as well. Consequently the multiplication output satisfies the invariant with all matrices zero.

Finally apply the same connectivity argument to the last line $1$ with no cell exclusions except the bad cells. All its quadratic parts vanish, forcing its constant to be zero. This contradiction proves the cubic lower bound. $\square$
