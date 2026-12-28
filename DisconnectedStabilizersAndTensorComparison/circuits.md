# Recovering discrete automorphisms by normalizers and centralizers

A polynomial verifier can sometimes exclude every intermediate subgroup at once. The approaches below use the actual matrices or the permutation action. They do not assume that the number of rational components or the order of the stabilizer is available.

Use the [dense finite-field model](../FiniteFieldTensorEPAudit/circuits.md). Write $G=\prod_v\mathrm{GL}(V_v)$ over $k=\mathbb F_q$ of characteristic $p$, $H$ for a source self-comparison group with homogeneous determinant conditions, and $X$ for the prescribed comparisons. On positives $X=gH$. Write $n=\sum_v\dim V_v$ and let $N$ bound the explicit input length with dimensions included. All a priori polynomial bounds are fixed for the family. For UP results the stated guarantees are needed on positives. Negatives are rejected by an actual comparison check. For promised inputs these are promise results. An ordinary UP inclusion follows when the guarantees hold on all positives of the language.

A calculation with a unique transcript means deterministic computation after supplying uniquely verified arithmetic data. In particular a negative local answer must be computed on the unique transcript. Guessing a successful lift when one exists and taking failure of a guess to prove impossibility would invalidate the arguments.

## 1. A bounded-index test for finite permutation actions

Suppose $H\le S_m$ is given by a polynomial-time membership test. Let $B,d,r$ be fixed positive integers and let $L\ge 1$ be available. Assume

* $L\le |H|\le BL$, and $BL$ is polynomial in the input size,
* $H$ has at most $r$ orbits and has a generating set of size at most $d$.

**Theorem 1.** There is exactly one accepted description of $H$, a sorted list of all its elements. If the comparisons form either the empty set or a coset of $H$ and admit polynomial-time membership testing, they have a UP verifier. Both membership tests may also have unique transcripts for either answer.

**Proof.** Guess the sorted list of a subgroup $K\le H$ satisfying the same bounds. Check each membership and closure, and find a generating tuple by testing all tuples up to the given bound in fixed order. Keep no tuple choice in the certificate. A proper $K$ still has index at most $B$.

List the normal subgroups $U\triangleleft K$ of index at most $B!$. For example enumerate all maps of the chosen generators into $S_{B!}$, propagate by products through $K$, verify the multiplication table and take the kernels of the homomorphisms with image of order at most $B!$. Every such quotient has a faithful regular action in this degree. Each $U$ has at most $rB!$ orbits since each $K$-orbit splits into at most $[K:U]$ orbits. It has a bounded generating tuple by Schreier rewriting. Explicitly for a symmetric generator list and right coset representatives $t$ of $U$ in $K$, the elements $ts\overline{ts}^{-1}$ generate $U$, where $\overline{ts}$ represents $Uts$. Substitution in a word telescopes. Thus at most $2d B!$ elements suffice.

List all of $N_{S_m}(U)$. Try every tuple of images in $U$ for the bounded generator list of $U$ and every image in the domain for one point from each $U$-orbit. The equations $\sigma(a v)=a'\sigma(v)$ propagate through the orbits. Require consistency and bijectivity and test normalization directly. This includes every element of the normalizer and uses polynomial time. Reject if any listed permutation belongs to $H\setminus K$.

If $K<H$, the kernel of the action of $H$ on $H/K$ is a normal subgroup of $H$ contained in $K$ with index in $H$ at most $B!$. It occurs among the $U$. Its normalizer contains all of $H$, so there is a rejection. Conversely the full list for $H$ passes. For comparison require a sorted list of $|H|$ distinct elements of $X$, all checked. This is forced if $X$ is nonempty and impossible otherwise. $\square$

**Graphs.** For a graph with $m\ge1$ vertices it suffices that the number of vertex orbits be at most $r$, that the automorphism group have a generating set of size at most $d$, and that some point stabilizer have size at most $a$, for fixed $r,d,a$. Indeed $\lceil m/r\rceil\le |H|\le am$ by the largest orbit and the orbit of the indicated point, respectively. We need no marked point or supplied generators. For a transitive group with bounded point stabilizer this handles ambiguity about the point stabilizer order. This proof needs no tensor results.

**Blocks and labels.** The same proof works for a polynomial-size label set of a tensor system on which every self-comparison induces a permutation. The permutation group in Theorem 1 is then the image, which can have an arbitrarily large kernel upstairs. Require that a proposed label map be testable for existence of a lift, for self and cross comparisons, with one transcript for either answer. Require composition of induced maps and inverse compatibility. Then the nonempty set of cross label maps is a coset of the source image after fixing the two orderings. The two lists in the proof are lists of maps, with no free choices of lifts.

For example take supplied complete decompositions into lines on the named spaces, where every comparison carries the line sets to the target line sets and every self-comparison preserves the sets. In bases on these lines each proposed permutation leaves one scalar per line. The [section procedure](../FiniteFieldTensorEPAudit/circuits.md) tests such a translate of the diagonal units, including the determinant corrections for the changes of basis. More generally use flags with decomposed graded pieces and the line labels of those pieces. Require the flags preserved or transported as appropriate. Liftability of the resulting monomial graded maps is again a graded section test. The unipotent and diagonal freedom upstairs can be exponential.

## 2. A matrix test for centralizers and induced automorphisms

The next lemma makes no bound on the field size or group order. Let $D$ be any list of block endomorphisms of the named spaces. Define
$$
 E(D)=\prod_v\{a\in\operatorname{End}_k(V_v): a d_v=d_v a\text{ for every }d\in D\}.
$$
Call the list admissible in this note if $E(D)/\operatorname{rad}E(D)$ is commutative. Check this with linear equations for $E(D)$ and the unique radical test of [the earlier order proof, Section 3](../FiniteFieldTensorEPAudit/counting.md). A nilpotent ideal with semisimple quotient is exactly the radical. For a test returning either answer, first verify the actual radical using the general semisimple quotient test and only then test commutativity.

**Lemma 2.** For admissible $D$ and a specified corresponding list $D'$ of the same type one can count the solutions in $X$ to
$$
                               g d=d'g\quad(d\in D)
$$
with one transcript. For the homogeneous self problem with $D'=D$ one can also compute the linear span of $C_H(D)$ with one transcript.

**Proof.** Work on a single vertex. Write $I$ for the forward intertwining space and $I'$ for the reverse, obtained by linear solving. Put $E=E(D)_v$, $J=\operatorname{rad} E$. We first find one invertible reference intertwiner or prove none exists. For each field projection $\pi_i$ of $E/J$, find the first pair of basis elements $h_i\in I,b_i\in I'$ with $\pi_i(b_i h_i)\ne0$. If any search fails, bilinearity excludes an inverse pair. Otherwise take fixed linear lifts $e_i\in E$ of the primitive coordinate idempotents and put
$$
                     h=\sum_i h_i e_i,\qquad b=\sum_i e_i b_i .
$$
Then $\pi_i(bh)=\pi_i(b_i h_i)\ne0$ for every $i$, so $bh$ is invertible in $E$ by nilpotence of $J$. The maps act on equal finite dimensions, hence $h$ is invertible. Use identity as the self reference. Zero-dimensional spaces may be omitted.

Take the ascending flag of distinct terms $J^aV_v$ and its image under $h$ on the target. The action of $E$ on the grades has kernel $J$. Indeed $J$ acts by zero there, and the kernel is a nilpotent ideal by strict triangularity. Its image is therefore a commutative reduced block algebra. Taking the product over the vertices gives a graded algebra $A$. Every invertible intertwiner lies in $h E(D)^\times$ so has the required flags and graded map in $r A^\times$, with $r$ induced by $h$. Apply the [graded section lemma](../FiniteFieldTensorEPAudit/circuits.md) to the original tables augmented with the endomorphisms $D,D'$ as tensors in $V_v\otimes V_v^*$. This enforces the full intertwining equations even on strict triangular entries. The constant determinant factor for splittings $S,T$ is evaluated on $T r S^{-1}$. Multiply the count of feasible graded maps by the source homogeneous strict triangular kernel order for the augmented tables. Indeed all lifts of a feasible graded map are one coset of that kernel.

For clarity, the self calculation also gives the span. Choose identical coordinates and identical unipotent changes for the two copies in Section 3 of the cited procedure. At each level the parameter coset is a subgroup containing one, and the two averaged projections and corrections agree. The procedure ends with a single known unipotent change $b_0$ and a subgroup $L\le A^\times$ given by monomial equations, every element of which now fixes the changed tables without further correction. Thus in adapted coordinates
$$
                  C_H(D)=P\rtimes b_0^{-1} L b_0
$$
where $P$ is the strict triangular kernel on the original augmented tables. Its generators are obtained by the triangular calculation. Compute $k[L]$ by testing which geometric coordinate characters agree on $L$, as in [Section 4 of the arithmetic proof](../FiniteFieldTensorEPAudit/circuits.md). Explicitly, over the closure their distinct restrictions are linearly independent functions, by translating a shortest dependence, and repeated characters give equal coordinates. Thus the linear span is exactly the subspace with those coordinate equalities. Each equality uses only two field factors in a common extension and becomes linear equations over $k$. Restriction of the extended span to $k$ recovers the original span by row reduction. Closing the generators of $P$ and the conjugated algebra $k[L]$ under linear span and products now gives the claimed span. $\square$

The use of the radical permits nonsemisimple modules. For example, for a unipotent operator with pairwise distinct Jordan block lengths on a vertex the commuting algebra modulo radical is a product of copies of $k$. One can see this directly on the respective cyclic modules $k[t]/t^a$. Take the constant term of each diagonal endomorphism. Composition through a different length contributes zero constant term, so these maps define a surjection onto that product. The kernel is nilpotent. In any long product, a step to a larger length incurs a positive power of $t$, as does a diagonal step in the kernel. Runs of strictly decreasing lengths have bounded length, so sufficiently long products vanish.

Admissibility is monotone when more operators are imposed. Any unital subalgebra of $E$ intersects the radical in a nilpotent ideal, and its quotient by that intersection embeds in a product of fields. This quotient is commutative reduced and hence semisimple.

### An alternative over bounded fields

Fix a field size bound and a positive constant $c$. A second admissibility rule for this entire note requires each simple algebra factor of $E(D)/\operatorname{rad}E(D)$ to have $k$-dimension at most $c$, with arbitrary number of factors. This allows noncommutative factors even on representations of unbounded dimension. To return a definite answer for this rule, obtain the radical as above and split the center of the semisimple quotient by the finite arithmetic routines. Test dimensions of the corresponding central summands. The rule is again monotone under imposing more endomorphisms. Indeed the subalgebra acts faithfully inside a product of small algebras modulo a nilpotent kernel. More precisely for the bound on **algebra** dimensions, the subalgebra first maps to subalgebras of each of the small factors, and then to their semisimple quotients. The common kernel is nilpotent since each kernel on the projected algebra is nilpotent. Each resulting simple projection is onto and has algebra dimension at most $c$. The radical is killed in each such projection and hence equals this common kernel. The semisimple quotient is thus detected by simple quotients of dimension at most $c$.

Here is the proof of Lemma 2 for this rule. For each simple projection $\pi_i$ onto a small algebra $A_i$, compute the image of the linear map
$$
       I\longrightarrow\prod_{b\in\mathcal B'} A_i,\qquad
               h\longmapsto(\pi_i(bh))_{b\in\mathcal B'}
$$
for the fixed basis $\mathcal B'$ of $I'$. If there is an invertible intertwiner $h_0$, then $I=h_0 E$, so this image has dimension at most $\dim A_i$ since it factors through $\pi_i$ on $E$. Reject if the bound fails. Otherwise enumerate this bounded image and find a vector for which the coordinates span a subspace containing $1_{A_i}$. An inverse of $h_0$ guarantees success if an invertible map exists. The chosen vector gives $h_i,b_i$ with $\pi_i(b_i h_i)=1_{A_i}$ by linear solving. Use the same idempotent lifts as above to build the invertible reference.

Refine each radical grade into an $E$-invariant flag by repeatedly taking the cyclic span of a nonzero vector in one simple central summand of the remaining quotient. Its dimension is at most $\dim A_i\le c$. Take the corresponding image flag under the reference on the target. Every invertible intertwiner preserves these matched flags since the source flags are $E$-invariant. Use [bounded-width parabolic comparison, Lemma 3](../UnambiguousTensorComparison/structure.md) on the augmented tensors. On success the number of comparisons is the computed order of the augmented flag-preserving source group. Its generators also give the self span directly. Thus Lemma 2 holds for this second rule, with the same proof of the subsequent theorems. Fix the rule in advance for each family.

## 3. Recovering a bounded-index matrix subgroup

**Theorem 3.** In the dense tensor model suppose $L\le |H|\le BL$ with $BL$ polynomially bounded, $B$ fixed, and $H$ generated by at most a fixed $d$ elements. Suppose each normal subgroup $U\triangleleft H$ of index at most $B!$ has admissible generator list in the sense of Lemma 2. Then comparison is in UP under these hypotheses.

**Proof.** Guess $K$ as a sorted list as in Theorem 1. For each normal subgroup $U$ of $K$ of index at most $B!$ require admissibility. List its abstract automorphisms by trying images of its bounded Schreier generator list in $U$, propagating and checking bijectivity and products. For each automorphism $\alpha$ apply Lemma 2 with the generator matrices of $U$ and their images under $\alpha$. This computes the number of $g\in H$ inducing that automorphism of $U$. Require it to equal the corresponding count obtained directly in $K$. A proper $K$ loses at the core of $K$ in $H$, since every missing element of $H$ normalizes the core. All choices are forced for the full $K=H$. Finish by the full sorted comparison list, as before. $\square$

An alternative hypothesis uses all subgroups $U$ of index at most $\max(1,B-1)$ in place of the indicated normal subgroups. For $s\in H\setminus K$, take $U=K\cap s^{-1}Ks$. Its index in $K$ is the size of the $K$-orbit of $s^{-1}K$ in $H/K$, hence at most $B-1$ since $K$ is fixed. Enumerate the subgroups by point stabilizers in actions of $K$ of these degrees, covering every coset action. For each such $U$ enumerate all injections $U\to K$ by possible images of its bounded generating list, applying the same count test with those images. Conjugation by $s$ supplies a violated count if $K$ is proper. In particular for $B=2$ only the admissibility of $H$ itself is needed on positives. At this ratio an interval of possible orders can still contain two orders one dividing the other.

## 4. The center inside every candidate

Here neither $|H|$ nor its generating rank is bounded. Let $\mathcal E=\prod_v\operatorname{End}_k(V_v)$, and compute spans of tuples inside this product, preserving simultaneous coefficients across vertices. Write
$$
 D_*=E(H),\qquad A_*=k[Z(H)].
$$
The first algebra is the full commutant of $H$ inside $\mathcal E$. The second is the span of the actual central group elements.

**Theorem 4.** Suppose $D_*$ is admissible, meaning the quotient of its commutant $E(D_*)$ by the radical is commutative, or satisfies the indicated simple factor bounds if using the bounded-field alternative. Any one of the following additional assumptions suffices for UP.

1. The dimension of $D_*$ is known or uniquely certifiable.
2. The cardinality of $D_*$ is polynomial in $N$, and some tuple of at most a fixed $t$ elements of $D_*$ is admissible.
3. The center $Z(H)$ has polynomial order, and some tuple of at most a fixed $t$ central group elements is admissible.
4. There is a polynomial list procedure of the type in the proof below that always includes an admissible list contained in $D_*$. Section 5 gives examples even for centers of exponential order.

In cases 2 through 4 the tuple hypothesis already implies admissibility of $D_*$ by monotonicity. No tuple is supplied.

**Proof.** Guess an echelon basis for a unital subalgebra $D\subseteq\mathcal E$. Require its admissibility. Form the implicit subgroup $K=C_H(D)$ by Lemma 2, computing $|K|$ and $k[K]$. Require
$$
                              D=E(k[K])=E(K).
$$
The proof will use the following two inclusions, each with its corresponding type of candidate
$$
                       D_*\subseteq D,\qquad Z(H)\subseteq Z(K).       \tag{1}
$$
The first follows from $K\le H$. For the second one needs a different check. An element central in $H$ need not commute with a matrix outside the span of $H$. The following choices specify exactly which inclusion applies.

* In cases 1 and 2 use the preceding $D$ test alone and only the first inclusion. In case 1 test the dimension. In case 2 impose the polynomial size bound on $D$ and list all tuples of length at most $t$ from it.
* In case 3 and the center applications of Section 5 guess **instead** a commutative unital subalgebra $A$ by its echelon basis. Require it to be admissible and set $K=C_H(A)$. Compute $k[K]$ by Lemma 2. To compute $Z(K)$ and its span, apply the same lemma again to $A$ together with a basis of $k[K]$. This gives exactly $K\cap C_H(K)=Z(K)$. Impose $A=k[Z(K)]$. Now $A\subseteq k[H]$, hence every element of $Z(H)$ centralizes $A$ and lies in $K$. This proves the second inclusion in (1) for these candidates, and gives $A_*\subseteq A$. For the true case require an admissible list in $A_*$, ensuring admissibility of $A_*$ itself. In case 3 impose the polynomial size bound on $Z(K)$ and guess a sorted list of exactly the computed number of central elements, checking each against $H,A$ and $k[K]$. This forces the complete list. Form all tuples of length at most $t$.

Precisely, the first inclusion of (1) concerns the $D$ procedure, and the second the $A$ procedure with the span check. Neither procedure is an alternative guess within the other. Fix one procedure for the family.

In the list cases, for every admissible tuple $T$ in the prescribed list compute $|C_H(T)|$ by Lemma 2. Reject if any exceeds $|K|$. On positives one tuple belongs to $D_*$, hence has centralizer all of $H$. In case 2 this follows from the first inclusion. In case 3 the second inclusion supplies the central tuple. The general list hypothesis requires a procedure with one transcript producing polynomially many polynomial-length tuples on every candidate that passes its size checks. The size checks must pass on the true algebra. On each passing candidate it must include at least one admissible tuple contained in $D_*$, in the $A$ procedure with admissibility of $A_*$ also guaranteed. Lists on smaller candidates can contain additional tuples. Such a test forces $K=H$ by order comparison. Conversely when $K=H$ no larger centralizer exists. Case 1 forces $D=D_*$ directly. Thus exactly one candidate algebra survives on positives, either $D_*$ or $A_*$ as specified.

It remains to select one comparison even when $|H|$ is exponential. Let $T$ be the fixed echelon basis of that surviving algebra, so $H$ centralizes $T$. Guess precisely the ordered tuple $T'=gTg^{-1}$ on the target, in ordinary matrix coordinates. Use Lemma 2 to test that some comparison meets these exact equations. On positives every $g\in X$ gives the same tuple since $X=gH$. On negatives no tuple passes, regardless of any failures of the promises. Thus the result follows with no use of an order oracle or of the general Lie-type frame selection theorem. $\square$

## 5. Exponentially large centers

This section gives specific list tests for the center procedure. For the true group define
$$
             S_* = k[Z(H)_{p'}],\qquad B_* = k[Z(H)_p].
$$
The subscripts denote the prime-to-$p$ and $p$ parts of the finite abelian group. The algebra generated by $S_*$ and $B_*$ is $A_*$. Define $S,B$ by the same formulas for the candidate $Z(K)$, so $S_*\subseteq S$ and $B_*\subseteq B$. The group $Z(K)$ need never be enumerated in full.

The algebra $S$ is a product of fields. It is the linear image of $A$ under $q^j$-th powering for $q^j\ge n$, since this kills the unipotent group part and permutes all the prime-to-$p$ elements. Powering is $k$-linear on the commutative algebra. Under the commutative quotient rule, each $p$-element in $Z(K)$ is in the strict triangular kernel in the second application of Lemma 2. Indeed the graded image is in a product of field unit groups of order prime to $p$. Conversely every element of that kernel is a $p$-element. The kernel generators therefore give $B$ by span and product closure. Under the bounded-field rule the graded quotient can still contain $p$-elements. Instead take the generators of $Z(K)$ returned by the bounded-width algorithm. Raise each generator to the prime-to-$p$ part of the computed order of $Z(K)$. Since this group is abelian, powering is a homomorphism onto its entire $p$-part. Thus the resulting list generates $Z(K)_p$ and again gives $B$.

**Theorem 5.** Suppose $A_*$ is admissible and $S_*$ has at most a fixed number $c$ of field factors. Any of the following further conditions suffices for UP.

* The dimension of $B_*$ is known or uniquely certifiable.
* $|Z(H)_p|$ is polynomially bounded and $B_*$ is generated as a unital algebra by at most a fixed number of elements of $Z(H)_p$.
* $B_*$ is isomorphic as a unital algebra to $k[t]/(t^a)$, where $a$ belongs to a fixed polynomially testable subset of $\{1,\ldots,n\}$, allowed to depend on $n$, containing no distinct $a<b$ with $a=\lceil b/j\rceil$ for an integer $j\ge 2$. For example take all $a>\lceil n/2\rceil$. One can use the maximum named dimension in place of $n$ in this example.

If $B_*$ is itself admissible, the bound on the number of factors of $S_*$ can be dropped entirely.

**Proof.** Impose the stated restrictions on each candidate, except that in the second case an explicit test of the generator promise is unnecessary. List the unital $k$-subalgebras of $S$ when the bound on its factors is imposed. There are polynomially many. Every such subalgebra is reduced, hence a product of fields. Each ambient field receives exactly one factor by an embedding, and every source factor occurs. Thus partition the at most $c$ ambient factors into classes, choose for each class a degree dividing the degrees of all members, and use the corresponding subfield inclusions with all Frobenius twists. This produces all possibilities, including $S_*$. The degrees are polynomial and the field calculations have fixed transcripts by [the arithmetic procedures](../FiniteFieldTensorEPAudit/circuits.md).

In the first case $B_*=B$ follows by inclusion and dimension. In the second enumerate $Z(K)_p$ from its generators under the polynomial bound, and list all tuples up to the stated size. Include the spans generated by them, one of which is $B_*$.

For the last case, $B$ is local with residue $k$. Indeed the commuting unipotents can be simultaneously triangularized with all diagonal entries one, by taking successive common fixed spaces. The ideal spanned by the differences from identity is nilpotent with quotient $k$. To recognize a truncated polynomial algebra, test that this radical modulo its square has dimension at most one. If it has dimension one choose a lift $t$ of a basis vector. Each successive radical power modulo the next is generated by $t^i$ by expansion of products. There are no stationary nonzero powers by nilpotence. Hence $1,t,\ldots,t^{b-1}$ form a basis with $b=\dim B$ and $t^b=0$. The zero radical gives $b=1$. For $b>1$, the nilpotency index of any nonzero radical element of least $t$-degree $j$ is $\lceil b/j\rceil$, since it is $t^j$ times a unit. A generator of $B_*$ with $a>1$ belongs to this radical and has nilpotency index $a$. If $a=1$ and $b>1$ the same numerical relation holds for $j=b$. Thus the stated condition forces $a=b$, and $B_*=B$. Nilpotency indices are at most the largest named dimension.

Combine each listed prime-to-$p$ subalgebra with each listed unipotent one by concatenating their echelon bases. One list then generates $A_*$. It is admissible and centralized by $H$. If $B_*$ itself is admissible, simply omit the prime-to-$p$ lists and their size check. Apply the center procedure of Theorem 4. $\square$

**Nonabelian example.** Let $k$ be any finite field. On $V=k^3$ use the flag $0<\langle e_1\rangle<\langle e_1,e_2\rangle<V$ with identity action on its successive quotients. This group is the upper unitriangular group, with center $1+kE_{13}$. A convenient realization in the tensor model takes the vectors $e_1$, the covector $e_3^*$ and the condition $\det g=1$. Indeed these two fixed vectors force a matrix with first column $e_1$ and last row $e_3^*$, and its middle diagonal entry must be one. The center acts with Jordan lengths $2,1$ for any nonidentity element, so $B_*$ is admissible of dimension two. The group and center can both be exponential in the field bit length. This example tests the hypotheses, without claiming difficulty of this particular comparison.

## 6. The obstruction that survives

For a graph encoded by coordinatewise multiplication and an adjacency endomorphism, the stabilizer is the graph automorphism group acting by permutation matrices. A trivial candidate has $D=\mathcal E$ and $E(D)$ consists of scalars on each named space, hence is admissible. It passes the double centralizer equality for the graph on one space with permutation stabilizer, since the only scalar permutation is the identity. This works for every graph, including highly symmetric ones. Thus admissibility and self-consistency alone cannot exclude smaller candidates. The dimension, list or extension tests supply genuine information. Under the commutative quotient rule, a centerless group on a space of dimension greater than one has $A_*=kI$ on that space and the center procedure fails its admissibility hypothesis. Under the bounded-field alternative the same obstruction holds if the square of that dimension exceeds the bound on simple algebra dimensions. No unconditional UP inclusion for general graphs or general tensor systems follows from these arguments.
