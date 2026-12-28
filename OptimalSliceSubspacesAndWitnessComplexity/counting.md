# Signed recovery of nonparallel affine solution sets

## 1. Results

Let $W\subseteq V=\mathbb F_q^n$ have a polynomial-time membership predicate, or a membership bit given by a signed polynomial-time sum. The field is explicit in basis coordinates and its size is in binary. The dimension is charged to the input length. A flat means a nonempty affine subspace over $\mathbb F_q$. An error is one insertion or deletion of a point. All bounds $k\ge1,t\ge0$ on numbers of flats and errors are given in unary or polynomially bounded. No list of the unknown flats is supplied.

A *signed bit* means a GapP function equal to the specified bit on all promised inputs. For everywhere valid families this gives SPP decisions and $\mathrm{FP}^{\mathrm{SPP}}$ recovery. We specify what can be recovered because knowing a cover by flats need not give an efficient exact count.

**Theorem 1 (arbitrary directions over large fields).** Suppose $q>k$ and $W$ differs by at most $t$ errors from the union of at most $k$ flats. Then signed bits recover a list of at most $k$ flats together with polynomially many insertions and deletions describing $W$ exactly. They give the nonemptiness bit and an actual witness if one exists.

Here and below the empty union is allowed. For smaller fields we give two other criteria. First, call a union of parallel flats a *bundle*. Its period space is the largest $\mathbb F_q$-linear space of translations preserving it. Use its representation by cosets of this space.

**Theorem 2 (separated directions over every field).** Put
$$
 D=100(k+1)^2,\qquad L=\lceil\log_q D\rceil.
$$
Suppose $W$ differs by at most $t$ errors from a union of nonempty bundles $B_i$, using at most $k$ flats in total in their period-space representations. Write $H_i$ for their period spaces. Suppose for every distinct pair
$$
 \dim(H_i\cap H_j)\le\min(\dim H_i,\dim H_j)-3L .
$$
The conclusion of Theorem 1 holds. In particular this allows polynomially many nonparallel directions over the binary field, arbitrary translates within each direction and different dimensions. The separation refers to linear spaces even when translates are disjoint. A single bundle imposes no separation condition.

**Theorem 3 (verifiers with explicit constraints).** Suppose containment $S\subseteq W$ of a proposed affine flat is decidable in deterministic polynomial time or by a signed bit. If $W$ has at most $k$ inclusion-maximal flats, signed bits recover all of them, decide nonemptiness and produce a witness. The containment hypothesis holds for Boolean CNF, for conjunctions of constraints forbidding explicit affine subspaces, and for explicit systems of polynomial equations of bounded total degree over finite fields.

All three results admit a common background oracle. They extend the idea of removing multiplicity from parallel cosets. The new steps are a dimension sweep, a cardinality sweep that separates entire parallel families, and a signed count for several incomparable greatest elements. None of the results requires a tensor isomorphism upper bound.

## 2. Signed primitives

We use [Fenner, Fortnow and Kurtz's GapP framework](https://doi.org/10.1016/S0022-0000%2805%2980024-8). A signed sum uses polynomial-length strings, unique padding and polynomial-time signs in $\{-1,0,1\}$. Exponential sums and polynomial products preserve the format by guessing the outer index or concatenating independent strings. A polynomial-time computation using signed bits adaptively has signed output bits. Guess its unique padded answer transcript and multiply the proposed output bit by $F$ for each yes and $1-F$ for each no, with $F$ evaluated at that prefix's query. A first wrong answer forces a zero factor. Only queries along the true transcript need to obey the promises, and all transcripts are clocked. This works with polynomially many rounds of calls to one fixed signed procedure. We use only a fixed nesting depth of such procedures.

For any signed sum $g$ with $0\le g\le k$ on the promise, there is a signed bit for $g>0$. Indeed let $A,B$ count its positive and negative summands. For $j\le k$, the coefficient of $z^j$ in
$$
 (1+z)^A(1+z)^{-B}
$$
is a signed sum. Choose $a$ distinct positive strings in increasing order, then $j-a$ negative strings with repetition in nondecreasing order and sign $(-1)^{j-a}$. The negative part represents the product of the $B$ formal series $(1+z)^{-1}$, including the empty product. Thus the coefficient is $\binom gj$ on the promise. Alternating these coefficients with signs $(-1)^{j-1}$ for $1\le j\le k$ gives $[g>0]$. This argument also handles $g=0$.

Consequently, when at most $k$ canonical objects have a signed count for every prefix of their fixed-length encodings, their list can be recovered by a polynomial-time prefix search using signed queries. At most $k$ prefixes survive at each level. In particular this recovers polynomially many exceptional points from a signed membership bit. We use row-reduced direction bases and offsets reduced at the pivot columns for unique flat codes.

## 3. Deterministic samples on a flat

Let
$$
 T=100(k+t+1)^3,\qquad \varepsilon=1/T,\qquad \delta=1/(k+1).
$$
For each flat $S$ we can form a deterministic polynomial-size multiset of points in $S$ such that for every affine subflat $R$ the fraction of the sample in $R$ differs from $|R|/|S|$ by at most $\varepsilon$. This is an elementary version of the polynomial-evaluation method for [small sample spaces of Alon, Goldreich, Håstad and Peralta](https://johanhastad.se/almostindep.pdf).

Identify $S$ with $\mathbb F_q^d$. For $d=0$ use its only point. If $q>dT$, use the curve $(y,y^2,\ldots,y^d)$ for $dT$ distinct field elements $y$. A proper subflat lies in an affine hyperplane that meets this sample at most $d$ times by the univariate root bound. Its true density is at most $1/q$. Both fractions lie in $[0,\varepsilon]$.

For $q\le dT$, take the smallest extension field $K$ of size at least $dT$ in degree over $\mathbb F_q$. Its size is at most $qdT$, so an irreducible polynomial can be found within polynomial time by enumerating monic polynomials and trial division up to half the required degree. Use any fixed nonzero $\mathbb F_q$-linear map $\pi:K\to\mathbb F_q$. Sample over all pairs $y,z\in K$ the vectors
$$
 \big(\pi(z),\pi(zy),\ldots,\pi(zy^{d-1})\big).
$$
For a codimension-$c$ subflat, use $c$ independent equations defining it. For fixed $y$ the left sides are linear forms in $z$. For every nonzero linear combination of the equations the corresponding form is nonzero except at at most $d-1$ values of $y$, by the root bound and surjectivity of $\pi$. If the forms have rank $r_y$, the number of vanishing nonzero combinations is $q^{c-r_y}-1$. At this $y$ the conditional probability of the equations is either $q^{-r_y}$ or zero, with zero possible only for $r_y<c$. Its distance from $q^{-c}$ is at most $q^{-c}(q^{c-r_y}-1)$. Averaging gives error at most $(d-1)/|K|\le\varepsilon$.

Thus any single affine subflat of codimension $a$ contributes sample fraction at most $q^{-a}+\varepsilon$, and any $t$ errors on a flat of size at least $T$ change the sampled fraction by at most $2t/T$. We will bound a union by adding upper bounds on its pieces. No claim that the sample fools arbitrary unions is required.

## 4. Sweeping dimension

**Proof of Theorem 1.** Let $W_0$ denote a promised uncorrupted union. For every candidate $S$ with $|S|\ge T$ accept when the fraction of the sample in $W$ is at least $1-\delta/2$. If $S$ is contained in one of the original flats, its acceptance fraction is at least $1-2t/T$. Otherwise every intersection with an original flat is empty or proper in $S$. Its acceptance fraction is at most
$$
 k/q+(k+2t)/T\le 1-\delta+(k+2t)/T<1-\delta/2 .
$$
Hence the test is exact for containment in a single original flat.

Work downwards from dimension $n$ through all dimensions of size at least $T$. At each dimension enumerate by signed prefix search all passing candidates not contained in a previously listed flat. The number of these candidates is at most $k$. Indeed, larger maximal original flats have already been listed, so every new passing candidate must itself be a maximal original flat. This proves the induction. Each signed query takes the current explicit list as input and counts candidates for a given prefix. The whole sweep is one adaptive transcript of polynomial length.

If $U$ is the listed union, $|W\triangle U|\le kT+t$. List these points and label the changes by membership in $W$. To find a witness use an insertion if present, or search distinct points of any listed flat up to one more than the number of deletions or exhaustion. In this construction each listed flat has size at least $T>t$ and loses at most $t$ points. If there is no listed flat the explicit insertion list suffices. $\square$

**Proof of Theorem 3.** Use the exact containment predicate instead of the sampled test. Descend all the way to singletons and exclude candidates contained in already listed larger flats. Every contained flat lies inside a maximal one by finiteness. Thus each remaining candidate is maximal, and the same signed prefix search works at every dimension. Every point is a singleton flat, so the final list covers $W$.

A violated Boolean clause fixes its literals to false, giving an affine system or the empty set. To decide containment, test by linear algebra for intersections with any forbidden affine set. For polynomial systems substitute coordinates on the proposed flat and reduce modulo $z_i^q-z_i$ for every free variable. The expansion has polynomial size at bounded degree. The unique reduced representative with individual degrees below $q$ vanishes everywhere exactly when all its coefficients are zero, by successive univariate interpolation. $\square$

The number of maximal flats is a genuine additional restriction in small fields. In $\mathbb F_2^{2m+1}$ take the two flats
$$
 \{(x,0,0):x\in\mathbb F_2^m\},\qquad
 \{(0,y,1):y\in\mathbb F_2^m\}.
$$
Every pair with one point in each flat is a maximal affine line in the union. A larger flat through that pair would have a nonzero direction with last coordinate zero, simultaneously in both direction spaces. Their intersection is zero. This gives $2^{2m}$ maximal lines, whereas Theorem 2 applies for sufficiently large $m$.

## 5. Sweeping bundle sizes

We now prove Theorem 2. We first record basic operations on explicit unions of at most $k$ parallel flats. A given flat $x+A$ is covered by a union of cosets of $H$ exactly when the number of distinct cosets in the union meeting it equals
$$
 [A:A\cap H].
$$
Indeed every nonempty intersection has $|A\cap H|$ points. This gives polynomial-time inclusion tests for two bundles, even of different directions.

An explicit union with direction $H$ can have additional translations preserving it. To check that its displayed direction is the full linear period space, let $x_1,\ldots,x_s$ be the distinct coset representatives. Any preserving translation lies in $(x_j-x_1)+H$ for some $j$. A vector belongs to the full linear period space exactly when all its scalar multiples preserve the union. This space is linear by closure of period translations under addition. For each $j>1$ test whether every multiple of $x_j-x_1$ preserves the union. For $q\le k$ this is direct enumeration. For $q>k$ a successful test is impossible since it would require at least $q$ distinct cosets. Reject if any test succeeds. This gives a unique canonical code by sorting reduced representatives and using the row-reduced basis for the full period space.

In any strict inclusion of nonempty bundles $U\subsetneq U'$ with directions $A,H$, a single $A$-coset of $U$ meets at most $k$ cosets of $H$. It follows that $[A:A\cap H]\le k$. Hence $U$ consists of at most $k^2$ cosets of $A\cap H$ and $U'$ has at least one more. Sizes grow by a factor at least $1+1/k^2$ per strict step. Every $k^2$ steps at least double size, so all chains have at most $1+k^2\lceil\log_2 |V|\rceil$ members.

### The test in one size range

Set $\lambda_0=kT$. Process thresholds $\lambda=2^a\lambda_0$ for nonnegative integers $a$ in descending order, starting at the largest one at most $|V|$. If there are none, proceed directly to the residual set. At each stage all original bundles of size at least $2\lambda$ have been recovered. Write $P$ for their union, and call the others remaining bundles. The initial claim is vacuous.

Consider a canonical candidate bundle $U$ of size at least $\lambda$ and at most $k$ constituent flats of a single direction $A$. Their dimension $d$ satisfies
$$
 q^d\ge \lambda/k\ge T .
$$
For each constituent $S$, test whether the fraction of its sample in $W\setminus P$ is at least $1-\delta/2$. Require every constituent to pass.

We claim that the passing candidates are exactly the candidates contained in one remaining bundle. Furthermore, this containing bundle is unique.

First, if $U\subseteq B_i$ for a remaining bundle, any constituent $S$ meets the individual flats of $B_i$ in at most $k$ cosets of $A\cap H_i$ covering it. Thus $[A:A\cap H_i]\le k$. For any earlier bundle $B_j$ we control the codimension of $A\cap H_j$ using the following size bound.
$$
 q^{\dim H_i}\le |B_i|<2\lambda\le 2kq^d,\qquad
 \dim H_i<d+L.
$$
The common intersection $A\cap H_i\cap H_j$ has dimension at most $\dim H_i-3L<d-2L$. Since $A\cap H_i$ has codimension at most $\log_q k<L$ in $A$, we get $\dim(A\cap H_j)<d-L$. Therefore all earlier flats together remove sample fraction at most $k(q^{-L}+1/T)$. With the errors added, the lost fraction is at most
$$
 k/D+(k+2t)/T<\delta/2 .
$$
So $U$ passes.

Conversely, say that a remaining direction $H_i$ is close to $A$ if $\dim(A\cap H_i)>d-L$. There is at most one close direction. Indeed two would give a common intersection in $A$ of dimension greater than $d-2L$, whereas each remaining direction has dimension less than $d+L$ and the separation inequality gives intersection dimension less than $d-2L$. Directions that are not close together contribute at most $k(q^{-L}+1/T)$ on each constituent.

If there is a close direction $H_i$ but a constituent $S$ is not contained in $B_i$, the fraction of $S$ covered by $B_i$ is at most $1-\delta$. To see this write $b=[A:A\cap H_i]$. At most $\min(k,b-1)$ of the $b$ pieces occur. For $b\le k+1$ at least $1/b\ge\delta$ is missing and for $b>k+1$ at most $k/b<1-\delta$ occurs. On the sample the contribution of this bundle increases by at most its number of flats divided by $T$. Accounting for all sampled flats and errors gives the upper bound
$$
 1-\delta+k/D+(k+2t)/T<1-\delta/2 .
$$
The same bound holds with no close direction. Since $A$ is shared by all constituents, passing forces all of them into the same close bundle. Any containing bundle has $[A:A\cap H_i]\le k$ and hence is close. This proves uniqueness.

### Extracting the current bundles

The poset of passing candidates is a disjoint union of parts, one for each original bundle in $[\lambda,2\lambda)$. Every candidate lies below exactly one such bundle and each such bundle is itself a candidate. A comparison between distinct parts would contradict uniqueness. In each part the greatest element is the original bundle.

For a fixed polynomial-time bit $f$ of a code, form the signed sum over nonempty strict chains of passing candidates
$$
 \sum_{U_1\subsetneq\cdots\subsetneq U_j}(-1)^{j-1} f(U_1).
$$
It is GapP by the chain bound and Section 2, with the recovered list supplied explicitly. In each part, append its greatest element to chains missing it or remove it from chains ending in it with at least two members. The sign reverses and the first member stays the same. Only the singleton greatest element remains. The sum is exactly the sum of $f(B_i)$ over original bundles in the current range. Taking $f$ to test a code prefix gives counts between zero and $k$. Section 2 recovers all the current bundles in one polynomial-length adaptive procedure. This proves the induction on thresholds. In particular any ambiguity of the original presentation cannot affect the recovered large bundles, as every promised presentation yields the same tests and poset at each stage.

The union $U_*$ of all recovered bundles misses at most $k\lambda_0+t$ points of $W$, and at most $t$ of its own points are absent from $W$. Recover the symmetric difference by signed sparse listing. As in Section 4 one can now decide nonemptiness and extract a witness. This completes Theorem 2. $\square$

## 6. Counts, slices and the boundary with SAT

Each recovered list gives a GapP expression for $|W|$. Use inclusion-exclusion over the flat list, computing intersection cardinalities by linear algebra and adjusting for the corrections. Each integer of polynomial bit length contributes its value by allowing that many guessed indices. Signed recovery of the input list can be substituted into this sum by the transcript argument. The stronger conclusion that the **bits** of $|W|$ are signed follows when, for example, no point is in more than a fixed constant number of the recovered flats. In that case inclusion-exclusion stops after a fixed number of levels. The same conclusion holds if pairwise intersections of distinct listed flats have polynomial size, by listing their points once and correcting the sum of the flat sizes for repeated coverage.

The count distinction is substantive even when $q>k$. Let a graph have $n$ vertices and $k$ edges. For each edge $ij$ take the flat $x_i=x_j=0$ in $\mathbb F_q^n$. They are the maximal flats of their union for $q>k$, by the argument in Section 4. The number of points outside the union equals
$$
 \sum_{I\text{ independent}}(q-1)^{n-|I|},
$$
because the zero coordinates must form an independent set. Take $q=2^r$ for the least power of two $r\ge n+2$, so $q>k$ and $q-1>2^n$. The base-$(q-1)$ digits of this count give the number of independent sets of each size without carries. Thus exact counting for even this explicit large-field family recovers independent-set counts. The sets only test equality with zero. Even a complete field presentation for this example is available deterministically in polynomial time. Start from $\mathbb F_2$ with an element $a=1$ of absolute trace one. At each doubling adjoin $u$ with $u^2+u=a$. No root lies in the previous field since $x^2+x$ has trace zero. The relative trace of $u$ is one, so $au$ has absolute trace one for the next step. The tower basis and its multiplication table expand by ordinary quadratic extension arithmetic, using polynomial time in the final degree.

### A hard single bit even over the binary field

**Theorem 4.** On explicit unions of binary coordinate flats satisfying Theorem 2, with no errors, one specified bit of the cardinality is PP-hard under deterministic polynomial-time many-one reductions. All exact cardinality bits on this family admit a uniform signed-bit algorithm if and only if $\mathrm{PP}=\mathrm{SPP}$. Even for the special instances constructed from 3-CNF below, bit $n$ of the cardinality is one exactly for unsatisfiable formulas, where $n$ is the number of formula variables and the least significant bit has index zero.

**Proof.** Let $F$ be a CNF on $n\ge 1$ variables with nonempty clauses of width at most three. Remove tautologies and repeated literals and assume at least one clause remains. Make sixteen copies of each clause, retaining a separate index for every copy. Write $k$ for the resulting number of clauses and $F_i$ for the coordinate flat of assignments falsifying clause $i$. Use $L$ from Theorem 2 and $r=3L$. In a space with the original $n$ coordinates and $k$ additional private blocks of $r$ coordinates, take the explicit union
$$
 W=\bigcup_{i=1}^k \{(x,z_1,\ldots,z_k):x\in F_i,\ z_j=0\ \text{for }j\ne i\}.
$$
Each constituent has its own $r$-dimensional direction block absent in every other constituent, so the separation condition holds. Membership is deterministic even given only the original formula. With all blocks zero the contribution is the set of nonsatisfying assignments. With a nonzero block the index is unique. Consequently
$$
 |W|=2^n-\#\mathrm{SAT}(F)+(2^r-1)\sum_i |F_i|.
$$
The last term is divisible by $2^{n+1}$, because a width-$w$ clause contributes $16\cdot2^{n-w}$ across its copies and $w\le3$. Thus bit $n$ has the stated property. In particular the cardinality determines the number of satisfying assignments by a fixed subtraction. This argument uses only coordinate flats, and every constructed union is nonempty.

For PP let $A$ be the number of accepting $m$-bit strings of a polynomial-time verifier with strict majority threshold, $m\ge1$. We may assume $A>0$. To ensure this, replace a verifier on $s$ bits with $a_0$ accepting strings by one on $s+2$ bits with $2a_0+2^s$ accepting strings, using two copies of the predicate, one entirely accepting block and one entirely rejecting block. This preserves strict majority.

Now use $m+2$ input bits for a new verifier. For two designated values of the two added bits accept exactly the rejecting old strings. For a third value accept only the all-zero old string. Reject for the last value. This gives
$$
 a=2(2^m-A)+1
$$
accepting inputs. Encode the circuit by a CNF with a variable per gate, clauses imposing the gate truth tables for fan-in at most two, and a unit clause demanding a true output. For each local invalid assignment forbid that assignment by one clause, of width at most three. Each input has a unique consistent extension to gate values, so the resulting formula on $n\ge m+2$ variables has exactly $a$ solutions. Padding by a separate output gate ensures a unit clause remains.

Bit $m$ of $|W|$ is bit $m$ of $-a$ modulo $2^{m+1}$. Since $1\le a<2^{m+1}$, this bit is one for $1\le a\le 2^m$ and zero otherwise. Thus the specified bit is one precisely when $A>2^{m-1}$, proving PP-hardness.

If the bit algorithm is signed, composition gives $\mathrm{PP}\subseteq\mathrm{SPP}$, hence equality since a zero-or-one gap is positive precisely at one. Conversely a comparison of the number of accepted witnesses with a binary threshold belongs to PP by the sign of the difference of two path counts. For explicit unions the witnesses are the points themselves. Under $\mathrm{PP}=\mathrm{SPP}$ binary search therefore computes all cardinality bits with signed queries, which collapse to signed bits by Section 2. $\square$

Thus on the same family there is a signed decision for all affine restrictions and a PP-hard bit of the total count. The extra bits of a count cannot be inferred just from the presence of a signed test for nonemptiness. The exact transfer from a binary witness predicate to coordinate covers of a sparse tensor also carries the hard bit whenever the correspondence is bijective.

### Restrictions

For Theorem 3, intersection with any additional affine flat preserves the bound on the number of maximal flats. Indeed any maximal flat in the intersection extends inside $W$ to an original maximal flat, and intersecting that extension with the additional flat recovers the chosen maximal flat. For Theorem 1, affine restrictions preserve the original list-size and error bounds directly. For Theorem 2 we make no such claim about separation under restrictions. Nevertheless, once its list is recovered, intersecting with any explicit additional flat and correcting for the edits decides nonemptiness by signed bits. If no insertion survives, check whether any restricted flat has more points than the number of deletions lying on it. A surviving witness follows by the same bounded enumeration. This applies in particular to coordinate cuts of binary witnesses. Whenever a rank threshold or a coordinate-cover construction represents existence for each such cut and maps a witness efficiently to a cover, these decision and search bits transfer to the corresponding section. No assumption on exact counts is required for this transfer.

The general SAT problem is outside the proved hypotheses. Even the binary CNF on the two flats in Section 4 is simple to specify by implications from its last bit, yet its number of maximal flats grows exponentially. More generally, the CNF setting of Theorem 3 includes every formula with at most one satisfying assignment. A deterministic polynomial-time nonemptiness procedure on that promise would give a randomized polynomial-time SAT algorithm by [Valiant and Vazirani's isolation reduction](https://ics.uci.edu/~vazirani/ValVaz.pdf). Signed cancellation does not yield that deterministic procedure. These results leave P versus NP open.
