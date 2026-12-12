# Exact mean-time tensor comparison at superlinear widths over fixed fields

**Research draft.** Let $k=\mathbb F_q$ with $q$ fixed. Consider $n$ by $n$ by $m$ tensors, with independent invertible changes of bases in the three distinguished modes. Write the slices as a linear pencil $A:k^m\to M_n(k)$. Assume
$$
                         n=o(m),\qquad m=o(n^2).
$$

**Theorem.** A deterministic algorithm lists every isomorphism on every input pair. Its bit cost satisfies
$$
       \mathbb E_A\max_{A'\simeq A,\,B} T(A',B)
       \ \le\ q^{m/2+O_q(n\log(2m/n)+\sqrt{m\log m})}
       =q^{m/2+o(m)}
$$
for uniform $A$. The same mean bound applies to uniform $m$-dimensional subspaces of $n$ by $n$ matrices under left-right equivalence, in arbitrary bases. Taking annihilators gives a fixed-field subexponential bound relative to the **original width** for subspaces of dimension $n^2-m$.

We use deterministic collision lists that hit the nonzero set of any low-degree polynomial under any relative change of coordinates. A second ingredient is simultaneous recovery at every slice of bounded corank, using many auxiliary projections for the proof but only two at a time in the algorithm. This permits an exact fallback on the residual inputs. The exponent in the displayed bound is still linear in $m$.

## 1. Deterministic lists for a polynomial witness

Let $V=k^m$, $b=\lceil m/2\rceil$. We construct subsets $L_1,L_2\subset V$ of size at most
$$
                  q^{m/2+O_q(n\log(2m/n)+\sqrt{m\log m})}
$$
in the same time up to polynomial factors. For every $g\in\mathrm{GL}(V)$ and every polynomial $f$ of degree at most $n$ that is nonzero as a function on $V$, there exists $v\in L_1$ with $gv\in L_2$ and $f(v)\ne0$.

**Folded evaluations.** Fix any $b$-space $W$ on the second side. Put $h=\lceil\sqrt{m\log_q m}\rceil$, $r=\lfloor b/h\rfloor$, $u=\lceil 3\log_q m\rceil$. For large $m$, $h>u$. Use $E=\mathbb F_{q^h}$ and choose $\gamma$ of order at least $m$. Both can be obtained in $q^{O(h)}$ time by trial division for irreducible polynomials and enumeration of elements, testing just the first $m-1$ powers. For each $\alpha\in E$ use the ground linear map
$$
     T_\alpha(v)=\big(P_v(\gamma^i\alpha)\big)_{0\le i<r}
                 \in E^r,\qquad P_v(X)=\sum_{j=0}^{m-1} v_j X^j .
$$
For every $b$-space $B$ there is a choice with rank at least $D=r(h-u)$ on $B$ over $k$.

Indeed choose $D$ vectors in $B$ whose polynomials have distinct leading degrees by elimination. On these columns take the determinant of the $D$ rows indexed by $0\le i<r$, $0\le j<h-u$, with entries
$$
                       P_v(\gamma^i X)^{q^j}.
$$
In the highest possible degree term, only leading monomials can contribute, and the largest degrees must be paired with the largest powers $q^j$. Swapping an inverted pair strictly raises the degree. Thus each group of $r$ columns assigned to one $j$ is uniquely specified. Its leading coefficient determinant is a nonzero Vandermonde determinant on the $\gamma^{q^j\deg P_v}$ in that group, times nonzero scalar factors. Multiplying these determinants up to sign gives a nonzero top coefficient. The degree is at most $rm\sum_{j<h-u}q^j<q^h$. Some $\alpha$ makes this determinant nonzero, which proves independence of the original evaluation columns over $k$ by applying Frobenius to any ground relation.

**Completing the span.** Keep kernels $U=\ker T_\alpha$ with $\dim U\le m-D$. For $B=g^{-1}W$ at least one such choice satisfies
$$
                   \operatorname{codim}(U+B)\le rh-D=ru.
$$
Indeed $T_\alpha(B)$ has dimension at least $D$. Use also a family of spaces of dimension at most $e=ru+\lceil2\log_q m\rceil$ whose images cover every quotient of dimension at most $ru$ in the sense that one member maps onto it. Explicitly for each $\beta\in\mathbb F_{q^e}$ use
$$
                 J_\beta=\{(\operatorname{Tr}(t\beta^i))_{0\le i<m}:
                                   t\in\mathbb F_{q^e}\}
$$
with trace to $k$. For each nonzero functional on a fixed such quotient the pulled-back coefficients form a nonzero polynomial of degree less than $m$. By trace nondegeneracy the functional kills the whole displayed space only at a root. Fewer than $m q^{ru}$ values are excluded. This is the trace construction of [the fixed-field forms algorithm, §6](../FixedFormsWidthsAndMeasurements/FixedForms.md). We thus obtain a family of $q^{O(h)}$ spaces $U'=U+J_\beta$ of dimension at most $m-b+O(h)$, with $U'+g^{-1}W=V$ for some member for each $g$.

**Sparse translations.** Let $H$ be the set of standard-coordinate vectors of weight at most $n$. Use $L_1=\bigcup_{U'}(U'+H)$ and $L_2=W+H$. For a successful sum $U'+g^{-1}W=V$, start a basis with their intersection. In $U'$ lift a basis of $V/g^{-1}W$ chosen from the images under $g^{-1}$ of standard vectors. In $g^{-1}W$ lift a basis of $V/U'$ chosen from standard vectors. These lifts complete the basis. Every vector supported on at most $n$ of the new basis vectors belongs to $L_1\cap g^{-1}L_2$. In these coordinates reduce $f$ using $x^q=x$. Its total degree remains at most $n$, and the reduced polynomial is nonzero. Restrict to the support of any nonzero monomial by setting all other variables to zero. That monomial survives and the restriction is nonzero somewhere over $k$ by iterated univariate interpolation. This proves the hitting property. The sizes and enumeration costs follow from $|H|\le q^{O_q(n\log(2m/n))}$ by the binomial bound, and $ru=O_q(h)$.

## 2. Matching at a slice

Write $V_0=M_n(k)$ and $N=n^2$, with the nondegenerate trace pairing $\langle U,V\rangle=\operatorname{tr}(UV)$. A transporter satisfies
$$
                   P A(x)=B(gx)Q
$$
for invertible $P,Q,g$ and every label $x$. This corresponds to the two ambient changes $Q,P^{-\mathsf T}$ and the label change $g$.

Suppose the pencil is injective. For an actual nonzero label $x$ with slice $M=A(x)$ of corank at most eight, try every invertible $D$ with $\operatorname{rank}(D-M)\le8$. Such a completion exists by filling in a complementary block. Enumerate the differences by factoring through $k^8$, with duplicate removal. For each $D$ put
$$
     S=D^{-1}A(k^m),\quad J=D^{-1}M,\quad H=S\cap S^\perp.
$$
Discard the completion if $\dim H>h_0=\lceil20\sqrt m\rceil$. Otherwise for every rank-one matrix $C$ try every $X\in S$ with $X-C\in S^\perp$, by linear algebra. The possible $X$ for each $C$ form an empty set or a coset of $H$. Take every ordered pair of such outputs generating the entire unital matrix algebra.

For each generating pair use the word basis and multiplication matrices of [the pointed record method, §1](../TensorSearchAndDeterminants/AverageRecovery.md). In detail, retain independent words from the queue starting at the identity and right multiplying in pair order. In this basis record both right multiplication matrices, the coordinates of $J$, and the reduced row echelon basis of $S$. Keep the basis and the completion as auxiliary data. Each point costs $q^{O(n+\sqrt m)}$ times a polynomial including all pairs.

Matching records determine an algebra automorphism taking $S$ to the target space and $J$ to the target element, since the word-basis map intertwines right multiplication by both generators and preserves the identity. This is conjugation by some $Q$, found by applying the images of the matrix units $E_{i1}$ to a nonzero vector in the image of the transformed $E_{11}$. The matrix-unit identities give a basis and prove conjugacy. The conjugating matrix is unique up to scalar for this match. If the target completion is $D'$, set $P=D'QD^{-1}$ and recover the unique label map $g$ by injectivity. Every such match gives a transporter, including its simultaneous nonzero scalar multiples on $P,Q$.

Conversely every transporter sends a successful occurrence at $x$ to one at $gx$, using $D'=PDQ^{-1}$ and conjugating the probes and their outputs by $Q$. The record is unchanged. All choices are tried on both sides. Thus a successful point works against every presentation and every target. We now show that even the failure of a single specified point with eligible corank has very small probability.

## 3. Many probes in the proof, two in the algorithm

**Lemma.** For any fixed nonzero $J\in V_0$, let $S$ be a uniform $m$-space through $J$. The probability of exceeding the hull cap or finding no generating pair in §2 is at most $q^{-40m}$ for all sufficiently large $n$ in the stated regime.

We use the Gaussian subspace bounds
$$
             q^{b(a-b)}\le {a\brack b}_q\le 4q^{b(a-b)}
$$
from the product formula. Write $h=\dim H$, $L=N-2h$, $b=m-h$, $z=\dim((kJ+H)/H)\in\{0,1\}$. For a candidate totally isotropic $H$ orthogonal to $J$, the quotient $H^\perp/H$ is nondegenerate of dimension $L$. The image $S'=S/H$ for the true hull is a nondegenerate $b$-space containing the image $J'$ of $J$. To give upper bounds count all $b$-spaces through $J'$ and impose nondegeneracy only when using orthogonal projection.

Here are the costs of summing over possible hulls. For $z=1$, there are at most $4q^{h(N-h)-h(h-1)/2}$ choices of $H$, by choosing an orthogonal independent sequence and dividing by the number of bases, ignoring self-pairings. For $z=0$ there are at most $4q^{(h-1)(N-h)-(h-1)(h-2)/2}$ choices, by starting with $J$ and extending it in the same way, even ignoring orthogonality to $J$ in the upper bound. Multiply by at most $4q^{(b-z)(L-b)}$ choices of $S'$ and divide by at least $q^{(m-1)(N-m)}$ choices of $S$. The resulting weights are bounded respectively by
$$
               16q^{h-h(h-1)/2},\qquad
               16q^{-m+h-(h-1)(h-2)/2}.
$$
Thus $h>h_0$ costs at most $q^{-100m}$, and the sum of the weights at smaller $h$ is bounded. We may bound the fraction of failures with each true hull using as denominator **all** $b$-spaces through $J'$, then multiply by its weight.

Fix a remaining $H$ and put $k_0=\lceil256m/n\rceil$. Choose $2k_0$ rank-one probes $C_i\in H^\perp$ independent modulo $H+kJ$. They exist since matrices with a common fixed nonzero first factor form an $n$-space of matrices of rank at most one, and at most $2h+1$ dimensions are lost by the orthogonality and quotient. Both $h$ and $k_0$ are $o(n)$. Choose the probes before counting $S'$. Write $c_i$ for their quotient images, $B$ for the image of $kJ$, and put $C'=\langle c_i\rangle$.

For true hull $H$ write $c_i=x_i+y_i$ by projection onto $S'$ and its orthogonal complement. Each lift of $x_i$ in $H^\perp$ is an allowed output of §2. Except at very small cost, the list of $x_i$ modulo $B$ and the list of $y_i$ each lose fewer than $e=\lceil k_0/4\rceil$ dimensions from independence. Indeed a loss of $e$ in the first implies that $(S')^\perp$ contains an $e$-space in $C'+B$, since the corresponding combinations of $x_i$ can be subtracted as elements of $B$. For a loss in the second, $S'$ contains an $e$-space of $C'$. Counting these spaces and then the corresponding $S'$ gives at most
$$
                 q^{O(k_0^2)}
                 \left(q^{-e(b-z)}+q^{-e(L-b)}\right)
                 \le q^{-60m}
$$
as a fraction of the denominator. Here $m/n\to\infty$, $b\sim m$, and $L-b\sim N$. In the second case the imposed space is disjoint from $B$.

Otherwise delete fewer than $2e$ indices to ensure both independences. Of the original consecutive disjoint pairs at least $\lfloor k_0/2\rfloor$ remain intact. Retain that many intact pairs, with $r=2\lfloor k_0/2\rfloor$ indices. There are at most $2^{2k_0}$ ways to specify the retained set. Lift each retained $x_i$ by one fixed section. If §2 fails, none of the resulting pairs generates the full algebra.

By [the elementary generation estimate, §3](../TensorSearchAndDeterminants/AverageRecovery.md), the number of possible lists of these lifted matrices is at most
$$
                       q^{Nr-(r/2)(n-O_q(\log n))}.
$$
This counts all nongenerating pairs in the ambient space with no independence or projection constraints. For each fixed list, $S'$ contains $B$ and the $r$ independent projected outputs modulo $B$, and lies in the orthogonal complement of the $r$ independent residuals. Hence its number of choices is at most $4q^{(b-z-r)(L-r-b)}$. Relative to the denominator this costs at most $4q^{-r(L-z-r)}$. Combining the counts gives at most
$$
              4\cdot 2^{2k_0} q^{r(2h+z+r)-(r/2)(n-O_q(\log n))}
                      \le q^{-60m}.
$$
Indeed $rn\sim256m$ and $h+r=o(n)$. Summing the hull weights proves the lemma. $\square$

**Simultaneous consequence.** At each fixed label condition on its nonzero slice and injectivity. Choose one eligible completion as a function only of that slice, whenever it has corank at most eight. The normalized image is uniform through the prescribed $J$, since in a basis starting at the label the other slices are independent uniform before conditioning on injectivity. Failure of every completion at some eligible point therefore costs at most $q^{-39m}$ on injective pencils by the union bound. This event is invariant under all presentations because the algorithm tries every completion.

## 4. Exact comparison and mean cost

Check injectivity on both sides and return the empty list if the kernel dimensions differ. For injective pencils build the sets of §1, discarding zero vectors and repetitions. Require the following two checks on the **source list only**.

1. Some listed source vector has slice of corank at most eight.
2. Every such listed vector gives at least one record in §2.

If both checks succeed, compare sorted record lists with the target, trying every eligible listed vector on each side. There is no completeness requirement on the target list. List all maps from matches as in §2, verifying them and removing duplicates. To see exactness choose a nonzero minor of size $n-8$ at the vector in the first check. Its determinant as a function of the label is a polynomial of degree at most $n$. For each transporter with label map $g$, §1 gives a matched source vector where this minor is nonzero. That vector has a record by the second check. The target contains the transported occurrence, so this transporter is found. This argument applies to arbitrary inputs passing the checks.

For the cost of processing matches, each source record and actual transporter force one target label. That label has at most $q^{O(n+\sqrt m)}$ records. Thus the entire first stage fits the displayed time bound up to a factor $1+|\mathrm{Aut}(A)|$ on injective pencils. Sorting and verification take only polynomial overhead per entry. The expected automorphism count on injective pencils is bounded for fixed $q$, as follows.

A uniform injective pencil has uniform image, and each left-right automorphism determines the label map uniquely. For any fixed ambient pair in which at least one matrix is nonscalar, the corresponding tensor product action $L$ on $V_0$ has geometric eigenvalue defect $b\ge n$ by triangularizing one factor. If $b<N/2$, the largest eigenvalue in the sense of eigenspace dimension is rational. Let $D$ be the difference from this scalar and $r=\dim D S$ on an invariant $m$-space $S$. The intersection with $\ker D$ has dimension $m-r$, and the intersection with $\operatorname{im}D$ has dimension at least $r$. The Gaussian bounds charge at least
$$
             \max\{(m-r)(b-r),\ r(N-m-b+r)\}
$$
in the exponent up to constant factors, by choosing the intersection subspace and counting spaces containing it. For $r\le\min(m,b)/2$ the first term is at least $mb/4$ and otherwise the second is at least $mb/8$ for large $n$. For $b\ge N/2$, write a random basis matrix $C$ for $S$ by conditioning independent uniform columns on independence. Preservation gives $LC=CJ$ for one of $q^{m^2}$ matrices $J$. Each costs at least $bm$ equations by triangularizing $J$. In either case summing over at most $q^{2N}$ ambient pairs is negligible since $mn\gg N$ and $m=o(N)$. This also explains how the invariant-subspace estimate of [the all-width argument, §5](../FixedFormsWidthsAndMeasurements/AllWidths.md) applies here to tensor products.

**Probability of completion.** If the first check fails there is no eligible slice anywhere, by §1 applied to each minor and $g=I$. In particular all $m$ original independent coordinate slices have corank at least nine. Each such event costs at most $4q^{-81}$ by counting killed nine-spaces. The second check failing costs at most $q^{-39m}$ by §3. These bounds apply even if an adversary chooses the presentation, since the containing exceptional events concern all directions. Thus among injective sources the probability of needing the last stage in any presentation is at most $q^{-38m}$ for large $n$.

**Last stage.** For noninjectivity or a failed check use [exact completion, §§5–6](../ExactAverageTensorSearch/ExactAverage.md). Here are details with the changed dimensions. Choose twelve independent source labels minimizing the dimension of their simultaneous endomorphism space
$$
                E=\{(P,Q):P A_i=A_i Q\ \text{for all twelve slices}\}.
$$
This minimum is invariant and $\mathbb E|E|^2=O_q(1)$ by comparison with the original twelve coordinate slices. Indeed for two candidate pairs let $j$ be the maximum defect of their four matrices. For positive $j$ there are at most $(j+1)^4q^{4+8nj}$ choices by factoring differences from scalar matrices for defects below $n/2$ and trivial counting otherwise. Each of the twelve independent slices pays at least $nj$ equations by triangularizing the opposite matrix of a pair attaining this defect. The sum converges uniformly. Scalar matrices give bounded contribution.

Try all independent target label images of this tuple. Compute the intertwiner space of ambient pairs between the two tuples. If its dimension differs from $\dim E$ skip it since any invertible solution would identify the two spaces by composition. Enumerate solutions in the retained spaces and check invertibility. For each solve for the label map by linear equations. At equal pencil kernel dimension $l$ there are at most $q^{ml}$ choices, since differences land in the target kernel. Verify each triple. This is exact and costs at most a polynomial times $q^{12m}|E|q^{ml}$, including tuple selection.

For $l=0$ Cauchy–Schwarz and the last-stage probability give expected contribution at most a polynomial times $O_q(1)q^{12m-19m}$. For $l\ge1$ use the bound $4q^{l(m-l)-Nl}$ for the probability of killing some $l$-space. Cauchy–Schwarz gives at most a polynomial times
$$
                 O_q(1)\sum_{l=1}^m q^{12m+ml+(l(m-l)-Nl)/2},
$$
negligible since $m=o(N)$. The controlling quantities are invariant, so the bound holds with the maximum over presentations and targets inside the expectation. This proves the theorem. $\square$

For uniform matrix spaces condition on pencil injectivity, which discards probability at most $q^{m-N}$. Taking annihilators in the coordinate pairing converts the two ambient maps to inverse transposes and preserves uniformity. This proves both matrix-space consequences. Small dimensions below the required cutoffs can use exhaustive search.

## 5. Decision and search close to full width

**Theorem.** Put $N=n^2$. Consider widths $c=N-m$ with $0\le m=o(N)$, including bounded $m$. There is a deterministic total algorithm deciding isomorphism and returning a witness whenever one exists. For a uniform tensor source, maximizing over all presentations and targets before taking the mean, it costs at most
$$
                       q^{3m}\operatorname{poly}_q(n).
$$
When $n=o(m)$ this improves to the mean bound of the first theorem with parameter $m$. In particular these are $q^{o(c)}$ bounds for fixed fields, and the first is polynomial for $m=O(\log n)$. For $c>N$ the mean decision and witness bound is polynomial in $n,c$. The near-full result uses duality and is restricted to these widths. It leaves the fixed-field subexponential problem at widths around $N/2$ open.

**Three slices.** For three independent uniform $n$ by $n$ matrices the expected size of the endomorphism space
$$
               \{(P,Q): PA_i=A_i Q,\quad i=1,2,3\}
$$
is $O_q(1)$. To prove this let $a,b$ denote the respective geometric eigenvalue defects of $P,Q$. Write $D$ for the dimension of the solution space of $PM=MQ$. Over a splitting field let $p_{\lambda,j},q_{\lambda,j}$ count the Jordan blocks of the indicated eigenvalue and size at least $j$ for the two matrices. Then
$$
     D=\sum_{\lambda,j}p_{\lambda,j}q_{\lambda,j},
     \qquad z_P=\sum_{\lambda,j}p_{\lambda,j}^2,\qquad
     z_Q=\sum_{\lambda,j}q_{\lambda,j}^2
$$
where $z$ denotes centralizer dimension. Indeed equal-eigenvalue block pairs contribute the smaller size, unequal ones zero, by following a cyclic generator. Rank is unchanged by extension.

For $\max(a,b)\le n/5$ we have $D\le(n-a)(n-b)+ab$ by pairing the largest entries and bounding the remaining dot product by the product of sums. There are at most $q^{2+2n(a+b)}$ choices at these defects using the rational dominant eigenvalues. Multiplying by $q^{-3(N-D)}$ gives at most $q^{2-n(a+b)+6ab}\le q^{2-2n(a+b)/5}$. Summing is bounded.

Otherwise $D\le N-n\max(a,b)\le4N/5$. Group the sum by rational similarity classes. As in [the class count for large subspaces, §5](../FixedFormsWidthsAndMeasurements/AllWidths.md), there are $q^{O(n)}$ classes and sizes are at most $q^{N-z_P+n}$. These bounds follow by counting lists of invariant factors and using the determinant on the centralizer algebra to find at least $q^{z_P-n}$ units. The latter estimate follows by reducing the degree-$n$ determinant in free coordinates using $x^q=x$, then inducting on variables by taking leading coefficients. As the determinant is nonzero at the identity, at least a fraction $q^{-n}$ of assignments give nonzero value. Since $z_P+z_Q\ge 2D$, the total exponent including the triple probability is at most
$$
               2N-z_P-z_Q-3(N-D)+O(n)
                         \le -N/5+O(n).
$$
This proves the three-slice estimate.

Consequently for a uniform $r$-space of matrices, $3\le r\le N$, exact listing of all left-right equivalences in arbitrary bases has mean cost $q^{3r}\operatorname{poly}_q(n)$. Use the last-stage procedure in §4 with three labels instead of twelve and no pencil kernel. The first three matrices of a uniform basis are independent uniform draws conditioned on linear independence, which costs a bounded factor. Minimizing over source triples ensures the same bound in every presentation. For $r=0,1,2$ decision and one witness cost only polynomial time. Try all target label bases, a bounded number, and solve fixed-tuple equivalence by [Brooksbank and Luks, Testing isomorphism of modules](https://ix.cs.uoregon.edu/~luks/ModIso.pdf). Concretely use the direct sum of the domain and range with one generator projecting onto the domain, and one generator per matrix mapping the domain to the range and killing the range. An isomorphism of these modules is exactly an invertible pair intertwining each specified matrix.

**Kernels at the original width.** Condition on the pencil rank. The image is a uniform subspace of that dimension and the annihilator is uniform in the dual dimension $r$. Two tensors are isomorphic precisely when the ranks agree and their image spaces are left-right equivalent. Any image equivalence lifts by matching kernel bases and lifts of image bases. Use the procedure above on the annihilators, converting back by inverse transposes. The original kernel dimensions need not vanish.

For $c=N-m$ and kernel dimension $l$, we have $r=m+l$ and the probability of such a kernel is at most $4q^{-l(m+l)}$ by counting killed subspaces. Thus the mean cost is bounded by a polynomial times
$$
                     4q^{3m}\sum_{l\ge0}q^{3l-l(m+l)}
                         =O_q(q^{3m}).
$$
When $n=o(m)$ use the first theorem on the annihilators for $0\le l\le m$. Its estimates are uniform for $m\le r\le2m$ in this regime. The extra factor $q^{l/2}$ in the leading term is absorbed by the same kernel tail. For $l>m$ the displayed three-slice sum restricted to that tail is negligible. If $c>N$, the probability of annihilator dimension $r$ is at most $4q^{-r(c-N+r)}$ by applying the kernel bound to the transpose pencil. The same summation gives polynomial mean time.

For tensors the distinction between returning one witness and listing all witnesses is necessary. For example at $c=N-m$ the probability of a one-dimensional kernel is $\Theta_q(q^{-m-1})$ by choosing the kernel line and an injection of the quotient. Even over the identity image equivalence there are at least $q^{c-1}$ label automorphisms obtained by adding arbitrary maps of the quotient into that line. Their expected output size alone precludes the corresponding near-full subexponential mean for explicit listing of all tensor maps. $\square$
