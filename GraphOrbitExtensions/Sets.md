# Subset families, rational actions and vertex deletion

Use left actions. Let $\widehat\Gamma_t$ denote the class of groups all of whose composition factors, including cyclic factors, embed in $S_t$. Write
$$
                    F(t,L)=2^{O(\log^2(t+2))}L^{O(1)}
$$
for $t\ge5$ and total explicit input length $L$, counting permutation degrees, written generators and the data being compared. Cosets are given by a representative and generators of the right group. A complete transporter includes emptiness as a possible answer.

**Theorem 1.** Fix $h$. Let $U$ be a permutation group with a normal nilpotent subgroup $N$ of derived length at most $h$ such that $U/N\in\widehat\Gamma_t$. The following problems have deterministic complete transporters inside $U$ in time $F(t,L)$, with constants allowed to depend on $h$.

1. Transport of a vector to another vector under a given rational linear representation of $U$, specified by generator matrices. No permutation origin of the representation is needed.
2. Transport of an explicitly listed family of subsets of a finite $U$-set to another such family. Subsets have arbitrary size. Colors and binary multiplicities are allowed.

One can retain a faithful permutation domain throughout, even for nonfaithful actions. A prescribed coset between different domains is handled by pulling the target back through its representative. The group in the theorem may have prime divisors arbitrarily large compared with $t$.

**More general reduction.** In place of nilpotence, it suffices that $N$ be solvable of derived length at most $h$ and that complete string transport for subgroups of $U$ on explicit actions be available in the stated time. Here the actions include the original faithful domain, and the group acts by the given generators on any added points. Equivalently the proof reduces these problems to ordinary string transport of this kind and the preprint result below. For the nilpotent case the string algorithm is [Coprime, Theorem 1a](../GraphOrbitLifting/Coprime.md), since the image modulo the intersection with $N$ is in $\widehat\Gamma_t$.

The external algorithmic input is nonmodular vector transport from [Ye, Chu and Zhang, Appendix B](https://xuda-ye-math.github.io/Graph-Isomorphism-Exclude/Paper/main.pdf), hereafter YCZ. For a permutation group in $\widehat\Gamma_t$ with a genuine representation over a prime field of characteristic $\ell$ not dividing the group order, the cited proposition gives complete vector transport in $F(t,L+\ell)$. We use it as a preprint result. Our proof extends its use to the larger groups above by retaining the entire group action when resolving scalar ambiguities. Section 4 uses the incidence moments of that same appendix.

## 1. Rational height and the case of small composition factors

Let $\rho$ be a finite group representation over $\mathbb Q$ of dimension $D$. The bit sizes of all group matrices are polynomially bounded in $D$ and the generator input size. Here and below bit size of a rational number counts numerator and denominator in reduced form.

To see this, find a basis $B_1,\ldots,B_s$ of the span of the group matrices consisting of words in the supplied generators. Start at the identity and close the span by multiplying basis words by a generator, retaining independent words. The length needed is at most $D^2$, because growth is strict until the span is stable and inverses are positive powers. The entries of these products have polynomial bit size, for example by using one common denominator for the generators. The trace pairing on this span is nondegenerate. Indeed average a positive definite real inner product over the group. The associated adjoint takes a group matrix to its inverse and preserves the rational span. For $B\ne0$ the trace of $BB^*$ is positive.

Every group matrix has integral trace of absolute value at most $D$, since its eigenvalues are roots of unity and its trace is rational. For any group element $g$, recover the coordinates of $\rho(g)$ by the invertible linear system with coefficient matrix $(\operatorname{tr}(B_iB_j))_{ij}$ and right side $(\operatorname{tr}(B_i\rho(g)))_i$. All coefficients and right sides are integers bounded by $D$ in absolute value. Cramer's rule bounds all the required bit sizes. This also permits generator changes by straight-line programs without a growth assumption on the lengths of the expanded words.

When the acting permutation group belongs to $\widehat\Gamma_t$, rational vector transport follows. Use distinct primes exceeding the faithful permutation degree, avoiding the denominators of the generators and the vectors. They are nonmodular. Modular reduction gives representations since the group relations hold over the localization at each such prime. Require vector transport successively modulo these primes, restricting to each surviving coset. The product of the primes need only exceed a bound for the absolute numerators of all coordinates of $\rho(g)x-y$. The preceding proof gives such a bound with polynomial bit length. Only polynomially many primes of polynomial size are needed, by the usual prime counting bound and the polynomial bit length of the denominator product. They can be found by a sieve. Each test uses the YCZ proposition. A rational solution survives, and any survivor is a rational solution by divisibility. Keep a representative and generators at every step.

## 2. Working within subgroups

Use standard polynomial-time algorithms for permutation group presentations, membership words, kernels, Sylow subgroups, normal closure and generator compression, as in [Kantor and Luks](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf#page=3). The class $\widehat\Gamma_t$ is closed under extensions and subquotients. For the subgroup assertion, any simple quotient of a subgroup of $S_t$ embeds in $S_t$. Take a minimal subgroup still surjecting onto it. A stabilizer of a moved point has proper image of index at most $t$, so the action on cosets of that image is faithful. Intersect a composition series with the subgroup to conclude.

For each current subgroup $B\le U$, use the subgroup $P(B)$ generated by all its Sylow subgroups at primes greater than $t$. Compute it by taking the normal closure of one such Sylow subgroup per prime. The primes in question are at most the permutation degree. We have $P(B)\le B\cap N$, since the quotient by $B\cap N$ has no such primes. The quotient $(B\cap N)/P(B)$ is solvable and has only primes at most $t$, hence $B/P(B)\in\widehat\Gamma_t$. Also $P(B')\le P(B)$ whenever $B'\le B$. Thus these calculations do not require finding the unspecified subgroup $N$ or computing arbitrary group intersections.

If a current representation of $B$ kills $P=P(B)$, the rational algorithm of Section 1 can be used by finding a supplement $C$ with $CP=B$ and $C\in\widehat\Gamma_t$. Here is a construction, including the possibility that $P$ and $B/P$ have common prime divisors.

Choose a series $P=P_0\ge P_1\ge\cdots\ge P_s=1$ normal in $B$ with elementary abelian factors. The derived series refined by prime powers in the abelian quotients suffices. Start at $T_0=B$. Maintain $T_i\ge P_i$, $T_iP=B$ and $T_i/P_i\in\widehat\Gamma_t$. If $P_i/P_{i+1}$ has characteristic at most $t$, use $T_{i+1}=T_i$. Otherwise, for its characteristic $p$, the index $[T_i:P_i]$ is prime to $p$. In $T_i/P_{i+1}$ take a complement to $P_i/P_{i+1}$ by Schur–Zassenhaus and let $T_{i+1}$ be its preimage. This satisfies all three invariants.

For the constructive step use the calculation of [Coprime, Section 1](../GraphOrbitLifting/Coprime.md). With additive notation for $E=P_i/P_{i+1}$ solve the linear equations for $z:T_i\to E$ satisfying
$$
                  z(gh)=z(g)+g\cdot z(h),\qquad z(u)=uP_{i+1}\quad(u\in P_i),
$$
where the action is conjugation. Impose the relators of a presentation and the restrictions on generators of $P_i$. A splitting provides a solution by writing the translation component first. Conversely the kernel of a solution gives the required preimage. It is generated by $P_{i+1}$ and the generators of $T_i$ corrected on the left by inverse lifts of their $z$ values. Coordinates in the layer are obtained by building a basis by membership tests modulo $P_{i+1}$ and extracting exponents one at a time. The prime $p$ is at most the permutation degree. The number of strict steps is at most $\log_2|B|$.

Now $C=T_s$ suffices. Apply Section 1 inside $C$. If successful, adjoin $P$ to the returned right group, since $P$ acts trivially. This is the full answer inside $B$.

## 3. Peeling an abelian action by characters

Work at a current subgroup $B$ with rational representation $\rho$. Induct on a bound $j$ for the derived length of $\rho(P(B))$. At the outset $j=h$. Use Section 2 when the image is trivial. Otherwise put $A=P(B)^{(j-1)}$ where the superscript here means the indicated derived term, with term zero the group itself. The image of $A$ is abelian, possibly trivial. The group $A$ is normal in $B$. We suppress $\rho$ from the notation. Each recursive comparison below uses a representation killing $A$, on $B$ or a subgroup. Its new bound is $j-1$ by monotonicity of $P$ and of the derived series. If $A$ already acts trivially just lower the bound.

### 3.1. Character spaces

Over the complex numbers, the commuting finite-order matrices of $A$ can be diagonalized simultaneously. Denote the distinct characters that occur by $\chi$ and the components of a rational vector $x$ by $x_\chi$. An element $g\in B$ carries the $\chi$-space to the $g\chi$-space, where $(g\chi)(a)=\chi(g^{-1}ag)$. Character orders are preserved.

If $\chi$ has order $r$, some group element on this space has a primitive $r$th root as an eigenvalue. The characteristic polynomial over $\mathbb Q$ therefore has degree at least $\varphi(r)$, so
$$
                         r\le2D^2 .
$$
Indeed $\varphi(r)^2/r$ is a product of factors $p^{a-2}(p-1)^2$ for $p^a$ exactly dividing $r$, each at least one except for $2^1$, which contributes $1/2$.

All calculations needed for $\chi$ can be made in the cyclotomic field $K_r=\mathbb Q(\zeta_r)$ using one fixed primitive root per order. There is no need to form the field containing roots for all orders together. For each $1\le r\le2D^2$ intersect generator eigenspaces successively, taking each of the $r$ possible eigenvalues at a step and keeping only nonzero spaces. Keep final characters of exact order $r$, detected by the orders of the generator values. The partial spaces are independent, so at most $D$ occur at each step. Determine $x_\chi$ by projecting onto its simultaneous eigenspace along the sum of the images of $a-\chi(a)I$ for generators $a$ of $A$. Over a splitting field this sum consists of the other simultaneous eigenspaces, so the same direct decomposition is valid over $K_r$.

These are polynomial bit operations. Cyclotomic polynomials can be obtained from $X^r-1$ by successive exact divisions. Their coefficient bit sizes are polynomial in $r$ by the root bound. Use the power basis and expand linear systems over $K_r$ to rational ones. Rebuild partial eigenspaces from the original equations to avoid iterative basis changes. All degrees, equation counts and input heights are polynomial. The multiplication tables have polynomial bit sizes by polynomial reduction. Powers through exponent $r$ have polynomial bit sizes as well, for example by iterating the rational matrix of multiplication by the given field element. The permutation of spaces induced by any needed generator is computed by applying its matrix and testing the defining equations.

### 3.2. Lines first

For a rational vector $x$ form
$$
                       T(x)=\sum_\chi x_\chi\otimes x_{\chi^{-1}} .
$$
This tensor is rational. Within each order Galois conjugation permutes the summands, and the sums by order can be computed in the separate fields above. Equivalently it is the average over $A$ of $ax\otimes ax$. It is equivariant for $B$.

For comparison of $x$ and $y$, restrict $B$ to the $A$-fixed space of the tensor square and recursively compare $T(x)$ and $T(y)$ there. The fixed space is found by rational linear equations and the action on it kills $A$. Let the answer inside $B$ be $g_0B_1$, or stop on failure. Pull the target back to $y_1=g_0^{-1}y$.

Equality $T(y_1)=T(x)$ gives the needed line information. For rational inputs $x_{\chi^{-1}}$ is the complex conjugate of $x_\chi$. In particular the tensor in the $(\chi,\chi^{-1})$ summand is nonzero if and only if $x_\chi$ is nonzero. The same holds for $y_1$. Comparing these distinct summands shows equal supports and proportional nonzero components. The same argument for $g\in B_1$ shows that the lines of $x$ on this support are permuted. Write $I$ for the support. In $K_r$ for $\chi$ of order $r$ define
$$
                  (y_1)_\chi=v_\chi x_\chi,\qquad
                  g x_\chi=u(g,\chi)x_{g\chi}.
$$
The nonzero scalars are obtained by a coordinate division. They satisfy
$$
                       u(gh,\chi)=u(h,\chi)u(g,h\chi).           \tag{1}
$$

### 3.3. Removing arbitrary scalars

For each order $r$ take a formal $K_r$-basis $e_\chi$ indexed by the support characters of that order. On these spaces use the action
$$
                           g e_\chi=u(g,\chi)^r e_{g\chi}
                           \qquad(g\in B_1).
$$
It is a representation by (1). It kills $A$, since $A$ acts by its character on each space and the character order is $r$. Here $A\le B_1$ since it fixed the previous tensor. Restrict scalars to $\mathbb Q$ and take the direct sum over the orders. The total rational dimension is at most $D^2$ by $\varphi(r)\le D$.

Recursively compare the vectors with coefficients $1$ and $v_\chi^r$, respectively, in this action. Every genuine map survives. On success let the answer be $g_1B_2$ in $B_1$, and put $y_2=g_1^{-1}y_1$. We now have
$$
           (y_2)_\chi=\zeta_r^{b_\chi}x_\chi,\qquad
           g x_\chi=\zeta_r^{a(g,\chi)}x_{g\chi}
                         \quad(g\in B_2).
$$
Indeed the first formula follows by dividing $v_{g_1\chi}$ by $u(g_1,\chi)$, whose $r$th powers agree. The second follows because the constant coefficient vector is fixed in the last representation. These exponents are obtained by checking the at most $2D^2$ powers in the specified field.

### 3.4. One string test for the remaining scalars

On a set of at most $2D^3$ additional points use
$$
        g(\chi,z)=(g\chi,z+a(g,\chi)),
          \qquad z\in\mathbb Z/r\mathbb Z,\quad r=\operatorname{ord}(\chi).
$$
This is an action by (1). Transport the marked set of all $(\chi,0)$ onto that of all $(\chi,b_\chi)$ for $\chi\in I$. Use the original faithful domain alongside it. This asks exactly for $gx=y_2$ inside $B_2$. The group acting is the actual $B_2$ with its generators extended to the new points. In particular there is no independent choice of a scalar at each character. This preserves all constraints between scalars, even for elements of $A$ acting on several character spaces. Multiply the returned coset on the left by $g_0g_1$. This gives the entire answer inside $B$.

At each stage all filters are on explicit polynomial-size domains. The two recursive calls use representations of dimension at most $D^2$ with polynomial bit sizes. Their answers are compressed as permutation generators on the original domain. Recover matrices of those permutations from their membership words in the group of the parent stage. The height argument in Section 1 applies throughout, including to these evaluations. Since the representation recursion has depth at most the fixed $h$, the number of calls is bounded in terms of $h$ and all input sizes are polynomial in the original length. This proves part 1 of Theorem 1.

## 4. From rational vectors to subset families

Let $U$ act on a finite set $I$. First handle sets of distinct subsets. For $A\subseteq I$ let $a_A=(1,\mathbf1_A)$ in $\mathbb Q^{\{*\}\sqcup I}$ with $*$ fixed. Define
$$
            M_s(\mathcal A)=\sum_{A\in\mathcal A}a_A^{\otimes s}.
$$
For $s\ge |I|$ positive, the tensor determines the family. Indeed the number of sets containing each $S\subseteq I$ is read at the tuple enumerating $S$ and padded by $*$ to length $s$. These counts determine all exact multiplicities by descending inclusion. We never construct a tensor with arbitrarily many explicit slots.

Use the moment doubling of [YCZ, Appendix B](https://xuda-ye-math.github.io/Graph-Isomorphism-Exclude/Paper/main.pdf) over $\mathbb Q$. Start by transporting $M_2$ by part 1, an explicit representation on pairs. After transporting $M_{2s}$, with $s$ a power of two, write the surviving coset as $gB$, pulling the target back by $g$. The span
$$
                   W_s=\langle a_A^{\otimes s}:A\in\mathcal A\rangle
$$
is $B$-stable and equals the span for the pulled-back target. In fact the matrix flattening of $M_{2s}$ is a sum of outer products of these real columns with themselves. Its image equals the span since its kernel is the orthogonal complement, by summing squares.

A basis and all coordinates we need can be computed directly from Gram matrices. For any two subsets $A,C$, including pulled-back target sets and images of source sets under a generator of $B$, the scalar product is
$$
              \langle a_A^{\otimes s},a_C^{\otimes s}\rangle
                               =(1+|A\cap C|)^s .
$$
Select independent source columns by the Gram rank test, and solve against their Gram matrix to express columns and generator images. The dimension is at most the number of listed sets. Powers are taken only up to $O(1+|I|)$ and the entries have polynomial bit size. This direct calculation at every stage avoids repeated loss of precision or growth of coordinate heights.

In $W_s^{\otimes4}$ form the sums of fourth powers of the two lists of columns in these coordinates. Transport them by part 1 inside $B$. This is exactly the next comparison of $M_{4s}$ since the fourth tensor power of the inclusion is injective. Update the representative and continue until the tested exponent is at least $|I|$. True maps pass all stages and the final test suffices. The number of stages is logarithmic, with every input polynomial in the original length.

For colored multisets merge identical rows of the same color, remove zero totals, and append disjoint blocks of fixed positions for the common color code and the binary code of the resulting multiplicity. These subsets are distinct and the transporter is unchanged. Copies of a fixed set of positions can also encode ordered tuples by placing one marked letter in each successive position. This proves part 2. $\square$

## 5. Vertex deletion and rigid comparison

Fix $h,k$ and let $t=t(n)\ge5$ be a polynomial-time computable integer with $\log^2(t+2)=O(\log(n+2))$. Consider graphs with an invariantly specified set of vertices $R$, called the retained set. Isomorphisms must carry retained sets onto one another. Named vertex and arc colors are allowed.

**Theorem 2.** Suppose the full automorphism groups of the induced graphs on the retained sets and their complete comparison coset are available. Require the groups on the retained sets to satisfy the hypothesis of Theorem 1. Suppose that after individualizing the retained set and at most $k$ additional vertices, ordinary color refinement is discrete. Then the full groups and comparison coset of the original graphs are deterministically computable in polynomial time from the given data.

In particular the number of deleted vertices, the sizes of their neighborhoods and the sizes of the orbits of those neighborhoods under the retained group may all be unbounded. If all deleted vertices have distinct neighborhoods in the retained set, the refinement requirement holds with $k=0$. The proof uses no bounded-size splitting of nonsingleton classes.

**Proof.** For two inputs choose a source tuple of at most $k$ additional vertices outside $R$ attaining discreteness, by enumeration. Try each possible target tuple of distinct vertices outside the target retained set. For a self-comparison do the same. In a trial start with the allowed coset on the retained vertices and the specified extra images. Give these seed vertices singleton names. Filter by their original colors and match all other initial classes by their original colors and sizes.

As in [YCZ, Section 4](https://xuda-ye-math.github.io/Graph-Isomorphism-Exclude/Paper/main.pdf#page=16), retain all genuine maps in a coset on current class names. In a refinement round a new class is described by its old name and its counts of neighbors by old class and both arc colors. Include the new class size. Class names can be used as positions in a binary row, with one marked position for the old name and one bit position per old name, arc-color pair and bit of a count. Use common fixed positions for the size. Distinct new classes give distinct rows. Apply Theorem 1 to the family of these rows, regarded as subsets of their bit positions. Keep the old seed action and append the induced action on new names by row lookup. The correspondence of new names is uniquely determined by the current map. Consequently all surviving groups are realized as subgroups of the initial group. The nilpotent subgroup can be intersected with each such subgroup in the structural argument, so its derived length and the quotient bound persist.

If the two refinement schedules differ, reject the trial. At discreteness each name designates one vertex. Impose the actual colors and adjacency data by string transport. The resulting coset is exact, as every genuine comparison survived and all required relations have now been checked. The union of the answers over the target tuples is the complete comparison coset, since each true comparison supplies one such image tuple. In a nonempty union keep one representative $f_0$ and generate the right group by the individual right groups and the differences $f_0^{-1}f_i$ for the other representatives $f_i$. These elements lie in the desired right group and suffice by taking the union. All stages have polynomial written size and there are polynomially many stages and trials. $\square$

**Corollary 3.** If the retained data in Theorem 2 are recoverable unambiguously on the specified class, full group recovery and both comparison answers on that class are unambiguous polynomial time. In particular this applies when the induced graphs on the retained sets are vertex-primitive and satisfy Theorem 1. Use [primitive action recovery](../GraphPrimitiveActions/README.md) on those graphs. The composition makes no additional guesses. This gives promise $\mathsf{UP}\cap\mathsf{coUP}$, including on rigid input graphs meeting these conditions. Rigidity of the original graphs alone does not imply the hypotheses.

Here is a version in which even the location of one deleted vertex is absent. On rigid simple graphs of order $n\ge4$, there is at most one vertex whose deletion leaves a regular graph. Indeed if deleting $v,w$ gives regular degrees $d_v,d_w$, then for all other $x$
$$
                d_v-d_w=\mathbf1_{x\sim w}-\mathbf1_{x\sim v}.
$$
Equal degrees would make the transposition of $v,w$ an automorphism. For unequal degrees one of $v,w$ is adjacent to all remaining vertices and the other to none of them. Deleting the former leaves an isolated vertex and hence an edgeless graph. Deleting the latter leaves a star with at least two leaves, which is not regular. Thus one may locate the deletion deterministically whenever it exists. If the remaining graph is primitive with the group condition of Theorem 1, apply Corollary 3 with the deleted vertex as the extra seed. In this one-vertex case only ordinary string transport of its neighborhood is necessary.

**Example with unbounded deletion and large retained groups.** Take cycles of distinct sufficiently large prime lengths, and on their $m$ points take the complement of their disjoint union as retained graph. Its group is the product of the dihedral groups on the cycles. The product of rotations is abelian and the quotient is elementary abelian of exponent two. The group and comparisons are computable directly by tracing the cycles in the complement.

On the points of each original cycle choose a second undirected Hamilton cycle sharing no nonidentity symmetry with the first. For a prime length $p$ there are $(p-1)!/2$ choices before this restriction. A cycle invariant under any nonidentity rotation of the first is invariant under all rotations, giving at most $(p-1)/2$ possibilities by taking a constant step up to sign. For a fixed reflection of the first cycle an invariant cycle must have that reflection as a reflection with one fixed point. The half-cycle starting there chooses one point from each swapped pair and orders those points. Thus there are at most $2^a a!$ possibilities for that reflection, $a=(p-1)/2$. The total excluded count is at most $(p-1)/2+p\,2^a a!$, smaller than $(p-1)!/2$ for all sufficiently large $p$, since $(2a)!/(2^a a!)$ is the product of the odd integers through $2a-1$.

Introduce $m$ more vertices forming a clique, one vertex for each edge of the second cycles, joined to the two endpoints of its edge in the retained graph. The two parts are distinguished by degrees $m-1$ and $m+1$. They already form a stable two-class partition under ordinary color refinement. The graph is rigid since an automorphism acts separately on each original cycle and preserves both cycle structures there, and the clique vertices then have distinct fixed neighborhoods. Theorem 2 applies with $k=0$. The retained group need not have polynomial order. For example take an increasing number of distinct primes in $[z,2z]$ as $z$ grows, possible by the prime number theorem. Even the product of their orders exceeds every fixed power of $m$ eventually.

