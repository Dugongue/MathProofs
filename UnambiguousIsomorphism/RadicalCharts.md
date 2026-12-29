# Replacing affine constraints by relations using the radicals of invariant summands

Let a finite relational structure on $\Omega$ carry additional named nonempty affine spaces
$$
                         d+W\subseteq\mathbb F_p^\Omega .
$$
A comparison is a relational isomorphism transporting every affine space by the coordinate permutation. The spaces may use different prime fields. Suppose we are given generators of the full permutation group $H$ preserving all these data.

We give polynomial tests under which all affine spaces can be replaced by ordinary bounded-arity relations. The comparisons are preserved exactly and the full group extends uniquely. This gives a way back to ordinary graph comparison after the [normal core](NormalCore.md) and [simple layer](LinearSections.md) constructions. The tests work over the different fields simultaneously.

The radical of the dot product on $W$ can have unbounded dimension. Two useful situations are as follows.

* An intrinsic matrix gives a bilinear form of bounded rank deficiency on the radical, or on each of many separate radicals.
* For a characteristic abelian subgroup of order prime to $p$, the radical has bounded multiplicity in each simple summand type for that subgroup. There is no bound on the number of types or their degrees over $\mathbb F_p$.

We prove a more general criterion, and give examples separating these bounds from a bound on radical dimension. All structural parameters for arities and the bounds in the tests are fixed in advance, and the primes are polynomially bounded in the input size.

## 1. Orthogonal summands intrinsic to the permutation action

Work with one affine space, writing $V=\mathbb F_p^\Omega$ with its usual dot product. Use any subgroup $N\le H$ available in polynomial time and transported by comparisons. The choices $1$ and $H$ always work for this purpose. Other examples are a characteristic subgroup obtained by a fixed group rule or one of the normal prime cores. The subgroup need not act faithfully on any one of its orbits.

Form the matrix algebra
$$
               A=\operatorname{span}_{\mathbb F_p}\{g:g\in N\}
                           \ \subseteq\operatorname{End}(V),
$$
using permutation matrices. The algebra is closed under transpose. It preserves $W$, $W^\perp$ and $R=W\cap W^\perp$. Consider the primitive central idempotents $e$ of $A$. They form a unique orthogonal partition of the identity. Transpose permutes them. Group each $e$ with $e^\top$, using a singleton if equal, and denote the sums over the parts by $f$.

The $f$ are self-adjoint. Consequently
$$
 V=\bigoplus_f fV,\qquad W=\bigoplus_f W_f,\quad W_f=fW,\qquad
 R_f=W_f\cap W_f^\perp=fR.
$$
Indeed different summands are perpendicular and $fV$ is nondegenerate. If $e$ and $e^\top$ differ, then $eV$ is totally isotropic and pairs nondegenerately with $e^\top V$. It is important to use the combined $f$ for the orthogonal splitting. The affine space is the sum of $fd+W_f$ over the parts.

For completeness the algebra is obtained by closing the span of the identity under multiplication by generators, then its center by linear equations. In a finite commutative ring every idempotent can be split repeatedly into orthogonal primitive idempotents. Two resulting partitions of $1$ refine one another by pairwise products, giving uniqueness. To compute them in the center, take an $\mathbb F_p$-basis of the fixed subspace of the linear map $x\mapsto x^p$. For each basis element $v$ the elements
$$
                         1-(v-a)^{p-1}\qquad(a\in\mathbb F_p)
$$
are orthogonal idempotents summing to $1$ with $v$ acting on the respective parts by $a$. These identities follow by evaluating modulo $X^p-X$. Refine the partition by products for each successive basis element, discarding zeros. Nonzero terms are linearly independent. Finally every idempotent is in the fixed subspace, hence acts by a scalar on each remaining term. This gives precisely the primitive central idempotents. The procedure is polynomial in $|\Omega|$ and $p$ and does not assume semisimplicity.

One can more generally use any transported unital $\mathbb F_p$-subalgebra of $\operatorname{End}(V)$ computable in polynomial time, closed under transpose and preserving $W$. Such an algebra automatically preserves $W^\perp$, since the adjoint of each of its members preserves $W$. For example one may adjoin matrices of binary relations if they and their transposes preserve $W$. The splitting proof and algorithms above remain unchanged. Sections 2 and 3 apply in this generality. The orbit test in Section 4 will use the original permutation algebra.

## 2. A projection onto the radical suffices

For each $f$ suppose we have a nonempty polynomial-size list of projections $P$ onto $R_f$ as endomorphisms of $V$. The list must be transported by comparisons. In particular the list can contain many choices permuted by automorphisms. We explain the construction for one such projection.

We have
$$
           W_f=R_f\oplus U,\qquad U=W_f\cap\ker P.
$$
The dot product is nondegenerate on $U$, since any radical vector of $U$ is perpendicular to all of $W_f$ and lies in $U\cap R_f$. Let $Q$ be the orthogonal projection onto $U$, given for example by $B(B^\top B)^{-1}B^\top$ for a matrix $B$ whose columns form a basis of $U$, using zero when $U=0$. Then
$$
               M=P+Q(1-P), \qquad b=(1-M)fd
$$
are sufficient to recover the affine summand. The image of $M$ lies in $W_f$ and it fixes $W_f$ pointwise, so $fd+W_f=b+\operatorname{im}M$. In particular $b$ is independent of the representative $d$. All operations commute with coordinate permutations.

For each $f$ record its matrix, and for each distinct resulting pair $(M,b)$ record its entries with a link to $f$. Each matrix or pair is an auxiliary vertex, typed by the named affine space and the kind of record. Use ternary labels for matrix entries, binary labels for vector entries, keeping just one copy of each distinct record per parent. There are no choices left in their images once the original points are mapped. Equivariance gives an extension of every original comparison. Conversely the summands are recovered from these data by the preceding formula and hence so is their sum. This proves exactness whenever the indicated lists exist. One may convert the final bounded-arity structure into a colored graph by separate vertices for distinct relation tuples and typed position links. Generators of the full group extend directly.

## 3. Finding the projections by bilinear forms

Let a polynomial list of matrices $B$ on $V$ be transported as a set by comparisons. For instance one can take zero, matrices of old binary relations, indicator matrices of individual $N$-orbits on ordered pairs, or bounded sums of these. The diagonal projectors onto individual point orbits are included among the orbital choices.

Fix $r\ge0$. Use the test that **some** $B$ on the list induces a form
$$
                  (x,y)\longmapsto x^\top B y\qquad(x,y\in R_f)
$$
of rank deficiency at most $r$. No symmetry assumption on $B$ is needed. If $B=0$ this just means $\dim R_f\le r$.

For every matrix on the list try all corrections
$$
             B'=B+\sum_{j=1}^h e_{s_j}e_{t_j}^{\top},
                          \qquad 0\le h\le r,
$$
where the $e_s$ now denote coordinate unit vectors. Keep the matrices inducing nonsingular forms on $R_f$. At least one works whenever the test passes. Indeed let the deficiency of a successful $B$ be $h$. Choose $s_1,\dots,s_h$ whose coordinate evaluations form a basis on the left kernel and $t_1,\dots,t_h$ similarly on the right kernel. For a vector $y$ in the right kernel after correction, testing against the old left kernel shows all $y_{t_j}=0$. Therefore $y$ is in the old right kernel too, forcing $y=0$.

For any retained $B'$ there is a unique linear projection $P$ onto $R_f$ with
$$
                   x^\top B'(y-Py)=0
                    \qquad(x\in R_f,\ y\in V).
$$
The equation determines $Py\in R_f$ by nonsingularity. This gives the required list by linear algebra and tuple enumeration. No coordinates chosen for the existence proof are privileged in the list.

### Several successive forms

One can also use a transported polynomial list of **sequences** of test matrices. A sequence may have polynomial length and is transported in order. For one sequence $B_1,\ldots,B_m$, start with $L_0=K_0=R_f$. At step $j$ let $L_j,K_j$ be the left and right kernels of $B_j$ restricted to $L_{j-1}\times K_{j-1}$. Their dimensions agree. Accept the sequence if the common final dimension is at most $r$.

To recover projections onto $L_m,K_m$ try all coordinate tuples separating each of these spaces with length equal to its dimension. Restriction to such a tuple followed by its inverse on the space gives a projection. For any pair of projections $P_L,P_K$ onto $L_j,K_j$, respectively, take
$
 U=L_{j-1}\cap\ker P_L,\qquad V'=K_{j-1}\cap\ker P_K.
$
The pairing by $B_j$ between $U$ and $V'$ is perfect, since these are complements to its kernels in the previous spaces. There is a unique map $D$ into $V'$ satisfying
$
                    x^\top B_j(y-Dy)=0
                        \qquad(x\in U,\ y\in V).
$
It fixes $V'$ and kills $K_j$. Hence $P_K+D$ projects onto $K_{j-1}$. The transpose construction gives the projection onto $L_{j-1}$. Move backwards with this deterministic rule, retaining all initial pairs at step $m$. The number of choices does not multiply from step to step. At step zero take the right projection. This proves the same conclusion under the sequence test, including cases in which no single matrix in a sequence has small deficiency on the initial radical.

## 4. Finding the projections on entire point orbits

An alternative criterion works on the individual primitive central idempotents $e$ grouped into $f$. For a union $S$ of $N$-orbits on points, let $D_S$ project diagonally onto the coordinates in $S$. This commutes with $A$. For each $e$ in the part, require a union of at most $r$ such orbits on which
$$
               D_S\colon eR\longrightarrow D_S eV \tag{1}
$$
is an isomorphism. Allow $S$ empty.

Try all such unions. For each choice compose $D_S e$ with the inverse of (1) to get a projection onto $eR$ killing every other central summand. Sum the projections for the at most two constituent $e$ of $f$, retaining all successful combinations. These are projections onto $R_f$ as required. The algorithm lists at most polynomially many projections per $f$. In particular it need never list the simultaneous choices over all $f$.

**Multiplicity criterion.** Suppose for a fixed $e$ that every nonzero $eD_O V$ for an $N$-orbit $O$ is a simple $A$-module of the same dimension $d_e$. If $\dim(eR)\le r d_e$, then (1) holds for some allowed $S$.

Indeed if the current kernel in $eR$ is nonzero, project it to an orbit on which the projection is nonzero. This projection is onto by simplicity. Adding the orbit therefore preserves surjectivity onto the direct sum already selected and the new component, and decreases kernel dimension by $d_e$. Starting with the empty choice yields the claim in at most $r$ steps.

In particular suppose $N$ is abelian with $p\nmid |N|$. On a point orbit $O$, the permutation module is a quotient of the regular module $\mathbb F_p[N]$ by applying elements of the algebra to the basis vector of one point. The regular algebra here is a product of fields. For example, split $N$ into cyclic factors. A cyclic factor contributes $X^m-1$ for an order $m$ prime to $p$, and this polynomial is separable, so adjoining such a root algebra splits every previous field into a product of fields. The image $A$ remains a product of fields. Thus $eA$ is a field and each nonzero $eD_O V$ is one-dimensional over it. Condition (1) therefore follows from
$$
                     \dim_{eA}(eR)\le r.
$$
This conclusion needs no bound on $[eA : \mathbb F_p]$ and no choice of splitting field. The condition can be checked by dividing two ordinary dimensions over $\mathbb F_p$. For a nonabelian group one may simply test (1) itself.

## 5. A combined test

For each named affine space, use a fixed polynomial-size list of choices of $N$ (or the more general algebras of Section 1 with just Section 3) available by transported rules. For each choice consider every $f$. Require **one algebra per space** for which every $f$ succeeds by at least one of the tests of Sections 3 and 4, allowing different tests on different parts. This is a polynomial-time condition for fixed $r$ and prime fields of polynomial size. For each successful choice keep the construction of Section 2 with all successful lists combined on each $f$. When using several named rules one may fix their order and just keep the first successful rule. The choices and successes must be transported by comparisons, as holds for the specified tests. An empty domain can be handled directly.

**Theorem.** On the class passing this test there is a deterministic polynomial-time replacement of all the affine spaces by ordinary relations, preserving and reflecting every comparison with unique extension. The added relations have arity at most three. The proof is Section 2 with the lists just constructed. No simultaneous alignment of bases over different fields is required.

### Examples

First use two distinct colors for two copies of $m$ letters, with a perfect matching identifying corresponding letters. The automorphism group is the diagonal symmetric group. Over $\mathbb F_5$, suppose $5\nmid m$, let $U$ be the subspace of vectors with sum zero on one copy, and impose the linear space
$$
                      W=\{(u,2u):u\in U\}.
$$
The group remains the same. The dot product vanishes on $W$, whose dimension is $m-1$. With $N=1$ there is only one central summand. Yet the matrix projecting to the first color gives a nonsingular form on $W$, since the dot product on $U$ is nondegenerate. Section 3 works with $r=0$.

For an example involving unbounded extension degrees, take an odd prime $l>p$ and choose a prime $q$ dividing
$$
                   1+p+\cdots+p^{l-1}.
$$
That integer is prime to $p-1$, since it is congruent to $l$ modulo $p-1$. Thus $p$ has order exactly $l$ modulo $q$. On one regular orbit of the cyclic group $N$ of order $q$, label ordered pairs by their differences. The full group consists of translations. Over $\mathbb F_p$ choose a primitive central idempotent $e$ for one nontrivial $q$th root of unity in the cyclic group algebra, and impose $W=eV$. More explicitly, the roots in the corresponding irreducible polynomial are the $l$ conjugates under the $p$-power map, since the first return to the root is at $l$. Transpose sends the cycle generator to its inverse. It swaps the summand with a different one, because the subgroup generated by $p$ modulo $q$ has odd order and omits $-1$. Thus $W$ is totally isotropic and its dimension over $\mathbb F_p$ is $l$. Its dimension over $eA$ is one. The test in Section 4 succeeds with $r=1$ even as $l$ grows. These families illustrate the parameters, without making a difficulty claim for the examples.

## 6. Returning to ordinary graphs between quotient steps

Fix a constant number of rounds. In each, specify a finite list of primes and a bound on lower exponent-$p$ central lengths. Start with an ordinary graph and generators for its full group. In each round apply [Section 4 of the linear section construction](LinearSections.md), namely successive nonabelian socle steps, one simultaneous removal of the normal prime cores on the list, and further nonabelian socle steps. Check the length bounds as required there. This gives a relational structure with subspaces and an explicit action of its full group. Apply Section 5 here, requiring success, and return to an ordinary colored graph. The full permutation group extends uniquely through this last conversion.

Thus at each successful round a group $H$ is replaced by
$$
              R\left(K\big/\prod_p O_p(K)\right),\qquad K=R(H),
$$
where $R(G)$ denotes repeated quotienting by the derived subgroup of the socle until the socle is abelian. The resulting quotient itself may still be nontrivial. Here the product uses the specified list. Each comparison of the final graphs lifts to a comparison of the originals. Each original comparison gives a comparison of the final graphs. Discrepancies in stage counts can be marked by common rules or used as immediate nonisomorphisms. Each round costs polynomial time, hence the composite does too for the fixed number of rounds. There is no assumption of a bound on the number of nonabelian socle steps within a round.

To spell out a consequence, require a final trivial group as well. This gives a reduction with given full groups to comparison of rigid graphs on the class passing the tests. One can also use any further exact reduction to rigid graphs at the last step, for example the [tuple anchor construction](TupleAnchors.md) when its hypotheses hold.

For $\mathcal C$ equal to $\mathsf P,\mathsf{NP}$ or $\mathsf{UP}$, suppose that testing rigidity of a graph belongs to $\mathcal C$. Then verifying
$$
 \begin{gathered}
 H=\operatorname{Aut}(X)\quad\text{and all the above reductions succeed}\\
 \text{on }(X,H)\text{ and on both sides of every tied maximum-orbit test}
 \end{gathered}
$$
belongs to $\mathcal C$. Use deterministic implementations of the reductions, including any auxiliary choices, with polynomial cutoffs and rejection on failure. On correct group inputs these rules check the claimed condition. For the [maximum-orbit argument](MaximumOrbits.md), impose the tests on the proposed data and verify nonisomorphism of every resulting rigid pair. Under a correct proposal all these pairs are promised and nonisomorphic. Under an incorrect subgroup proposal there is a decisive isomorphic pair with both supplied groups full. Either a required reduction fails or the corresponding rigid pair is isomorphic, forcing rejection. The promise test for nonisomorphism of two rigid graphs follows by testing rigidity of the rooted union as in the cited argument.

Under the $\mathsf{UP}$ hypothesis this gives positive comparison in $\mathsf{UP}$ with the stated conditions on the source. Guess the canonical point-stabilizer table of its full group, the unique verification word, and the least isomorphism in the resulting coset. This is a conditional statement with explicit success tests. Neither general success of the radical tests nor a polynomial bound for unboundedly many alternations has been shown here.
