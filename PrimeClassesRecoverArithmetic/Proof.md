# Naming prime classes recovers arithmetic from quadratic forms

Research note. Informal proof, pending independent verification and a full check of priority. The arguments for the positive decision bounds use the companion notes on Witt ring decision and complexity.

## The result

Let $k$ be a number field. Put $V=k^\times/k^{\times2}$, written multiplicatively, and let $Z(a,b)$ mean that the quaternion algebra $(a,b)$ over $k$ is split. Define

$$
\mathcal V_k=(V,\cdot,1,-1,Z).
$$

This is interdefinable with the usual squareclass structure with binary form isometry, known as the special group of $k$. For the general language see [Astier, *Some model-theoretic results in the algebraic theory of quadratic forms*](https://maths.ucd.ie/~astier/research/apal-corrected.pdf).

Let $P$ consist of the squareclasses represented by prime elements of $\mathcal O_k$. A prime element generates a nonzero prime ideal. No choice of generator modulo units is made.

**Theorem.**

1. For every fixed number field $k$, first-order truth in $\mathcal V_k$ is $\mathrm{AEXP}(\mathrm{poly})$-complete. In particular it is decidable even for fields with real embeddings.
2. For every number field $k$, the expansion $(\mathcal V_k,P)$ interprets standard arithmetic $(\mathbb N,+,\cdot)$. Its first-order theory has the Turing degree of true arithmetic.
3. For every totally imaginary number field $k$, the same change of degree occurs for the Witt ring $W(k)$ upon adding the single unary predicate selecting the one-dimensional forms $\langle\pi\rangle$ for prime elements $\pi$.

Assertions 2 and 3 still hold if the predicate is restricted to generators of prime ideals splitting completely in any fixed finite Galois extension of $k$.

Thus even a computable predicate on one-dimensional forms can make a decidable theory as hard as full arithmetic. The mechanism is a definable copy of a graph with the extension property together with **all its finite vertex subsets**.

## 1. Recovering quaternion supports

The binary isometry relation is definable by

$$
\langle a,b\rangle\simeq\langle c,d\rangle
\quad\Longleftrightarrow\quad ab=cd\text{ in }V
\quad\text{and}\quad Z(-ab,c/a).
$$

Indeed $c/a$ must be a norm from the quadratic étale algebra of $-ab$, and the second coefficient is then determined by the determinant. Conversely $Z(a,b)$ says $\langle1,-a\rangle\simeq\langle b,-ab\rangle$.

Isometry in any fixed dimension is definable by boundedly many binary replacements. To give the argument, suppose a nonsingular diagonal form represents a nonzero $c$. In dimension at least two choose a representing vector for which every nonempty initial partial sum of the diagonal values is nonzero. This is possible by Zariski density of rational points on the smooth affine level with a rational point. Each partial sum is nonzero on a nonempty open, as one sees over an algebraic closure by using only the first coordinate. Successively replace the current first coefficient and the next unused coefficient by a pair whose first entry is the next partial sum. This is a binary isometry, since that value is represented using the preceding partial sum and the next original coordinate. For the first step one may first rescale the first coefficient by the square of the first vector coordinate. After the first target entry is reached, apply cancellation and induction to the remainder. Dimension one uses squareclass equality.

Represent a quaternion class by a pair $(a,b)$. Equality of classes is isometry of the norm forms $\langle1,-a,-b,ab\rangle$, and hence definable. Here we use the usual classification of quaternion algebras by their norm forms. By Brauer–Hasse–Noether and the quaternion classification, the classes are in bijection with finite even subsets of the infinite set $\Omega$ of finite and real places. The subset is the support of the nonsplit local algebras.

Addition of classes is also definable. Given two classes, choose $a$ nonsquare at every place of their combined support by weak approximation. Both classes split over $k(\sqrt a)$ and thus have the form $(a,b),(a,c)$ by the cyclic algebra theorem. Their sum is $(a,bc)$. Existentially quantifying such a common presentation gives the graph of addition. In supports this is symmetric difference.

For a class $u$ write $D(a,u)$ when $u=(a,b)$ for some $b$. This means that $a$ is nonsquare at every point of the support of $u$, by exactly the same splitting argument. Hence support inclusion is definable as

$$
u\preceq v\quad\Longleftrightarrow\quad
\forall a\ (D(a,v)\Rightarrow D(a,u)).
$$

For the reverse implication, if the support inclusion fails, choose $a$ locally square at one point of the difference and locally nonsquare throughout the support of $v$.

## 2. Points, finite sets and local squareclasses

Minimal nonempty supports are the two-element sets, called edges. Distinct edges meet exactly when their sum is an edge. Choose three pairwise meeting distinct edges with nonzero sum. They have a common endpoint $p$, since otherwise they are a triangle. The edges meeting all three, counting equality as meeting, are precisely those of the form $\{p,v\}$. Regard these as the points $v\in\Omega\setminus\{p\}$.

Every finite subset of the points is encoded by a unique even support $u$, adding $p$ when needed. A point edge belongs to this finite set precisely when it is contained in $u$ or it meets an edge contained in $u$ outside the point family. This condition is first-order. To test that $a$ is nonsquare at a point $v$, ask whether some even support $u$ containing $v$ satisfies $D(a,u)$. This is sufficient, and it is necessary because a nonsquare global class is nonsquare at infinitely many places by Chebotarev. Consequently local equality of squareclasses at a variable point is definable by applying the square test to a quotient.

The upper bound in assertion 1 follows from the extension lemma and the threshold argument of the companion notes. In those proofs the real local classes were recorded individually, and the size bound on a representative of a Witt class is unnecessary here because each variable is already a single squareclass. A symbol is split exactly when all its local bits are zero. For hardness the interpretation of points and finite subsets in this section suffices. More explicitly, choose a finite subset with one point of each Boolean address of a given length, using further finite subsets for the address bits. Two distinct point parameters provide Boolean truth values. Quantification over subsets then realizes arbitrary Boolean function tables on these addresses. This gives the polynomial translation in §4 of *Exact complexity of equations and first-order truth in a nonreal global Witt ring*, using [Lück, Corollary 19](https://arxiv.org/pdf/1602.03050).

## 3. What a single prime predicate supplies

Assume now that $P$ is named. The odd finite places among the interpreted points are exactly those with four local squareclasses. Real places have two, and dyadic completions have at least eight. Let

$$
h=\left|\mathcal O_k^\times/\mathcal O_k^{\times2}\right|.
$$

This is a fixed, effectively known integer. At an odd finite place $v$, consider the partition of $P$ by equality in the local squareclass group. Both unit classes occur infinitely often, since principal primes with generators in any prescribed invertible residue class modulo $v$ exist by the ray class theorem. To spell this out, for a unit residue represented by $a$ choose primes in the ray class of $(a)$. Such a prime is principal with a generator congruent to $a$ modulo $v$. Distinct prime ideals give distinct global squareclasses of their generators.

The only possible remaining members of $P$ at $v$ are classes generating the prime ideal of $v$ itself. If it is nonprincipal there are none. Otherwise there are exactly $h$ global squareclasses of its generators, because a unit square in $k$ is the square of a unit. These occupy a single local class exactly when every global unit is locally square.

Call $v$ good if some local class of $P$ has precisely $h$ elements. By the preceding analysis this says exactly that $v$ is principal and all units are locally square. It is a first-order test with $h$ fixed. The unique such class consists of the prime generators of $v$ modulo squares. This identifies the generators even though the language contains no valuation predicate.

For distinct good points $v,w$ define adjacency by demanding that a generator of $v$ be nonsquare at $w$ and a generator of $w$ be nonsquare at $v$. This is independent of choices of generator and symmetric.

**Extension property.** Given finitely many good vertices $v_1,\dots,v_r$ and arbitrary adjacency bits, there are infinitely many new good vertices realizing them.

Choose generators $\pi_i$. By the ray class theorem choose infinitely many new principal primes with generators $\pi$ that are positive at all real places, locally square at every dyadic place, and have the prescribed quadratic residue bits at $v_i$. Indeed use a modulus containing the real places, sufficiently high dyadic powers, and the $v_i$, first choosing a simultaneous representative by weak approximation. At the prime $v$ of $\pi$, every global unit $u$ is locally square. Hilbert reciprocity for $(u,\pi)$ gives this since all other symbols are trivial. Thus $v$ is good. For $(\pi_i,\pi)$ only $v_i$ and $v$ can have nonzero symbol, so the two residue bits agree. Omitting the one anchor $p$ leaves infinitely many choices. This proves the property. Compare the classical construction using rational primes congruent to one modulo four in [Cameron, *The Random Graph Revisited*](https://www.math.uni-bielefeld.de/~rehmann/ECM/cdrom/3ecm/pdfs/pant3/camer.pdf).

## 4. Finite cardinalities interpret arithmetic

Restrict the finite sets of §2 to good vertices. Their cardinalities will be the natural numbers. Equicardinality is definable. For finite $X,Y$, ask for a finite set $B$ disjoint from both such that every $b\in B$ has exactly one neighbor in each of $X,Y$, and every vertex of each of $X,Y$ has exactly one neighbor in $B$. This gives a bijection. Conversely if cardinalities agree, choose a bijection fixing the intersection and use the extension property to give each matched pair a distinct auxiliary vertex with precisely the required neighbors among $X\cup Y$.

Addition is disjoint union after taking equicardinal disjoint copies. For multiplication take disjoint copies $X',Y'$ and a disjoint finite set $B$ each of whose elements has precisely one neighbor in each copy. Require that every pair in $X'\times Y'$ have exactly one common neighbor in $B$. This forces $|B|=|X'||Y'|$ and can always be realized by the extension property. The empty set and singleton give zero and one. Thus the quotient by equicardinality is a copy of standard arithmetic, including all natural numbers.

The interpretation works for every allowed initial triple of edges, so existentially choosing that triple gives a reduction without parameters. Conversely the expanded structure has a computable presentation. To test membership of the squareclass of $a$ in $P$, its principal fractional ideal must have exactly one prime of odd valuation. If that prime is $\mathfrak p$, test whether the fractional ideal with divisor $(\operatorname{div}(a)-\mathfrak p)/2$ is principal, using ideal class group algorithms. This condition is sufficient by division by the square of a generator. Thus first-order truth reduces to true arithmetic as well, proving assertion 2.

## 5. Transfer to the Witt ring

For totally imaginary $k$, the fundamental ideal $I$ of $W(k)$ is defined by $x^3=0$. The quotient $I/I^2$ is the squareclass group via signed discriminant, with the class of the ring element $2$ representing $-1$. The set $I^2$ is definable by single products of elements of $I$ as in §3 of the companion complexity note. The product of representatives in $I$ is zero precisely when their quaternion symbol splits. Thus $\mathcal V_k$ is interpretable. The prime classes are given by the images of $1-\langle\pi\rangle$ in this quotient. Conversely the named predicate on the Witt ring is computable. A candidate of odd dimension has a unique possible one-dimensional representative up to squares, determined by its signed discriminant. Check equality to that form and apply the preceding prime-class test. This proves assertion 3.

## 6. A sparse prime predicate

Fix a finite Galois extension $F/k$. Name only the classes of generators of prime ideals splitting completely in $F$. A local unit class at an odd prime $v$ now occurs either zero or infinitely many times among these generators. Indeed a single occurrence at a prime $w\ne v$ can be repeated by Chebotarev with the same Frobenius data in the compositum of $F$ and the ray class field modulo $v$. Identical ray class gives a generator with the same residue at $v$. Thus the test for exactly $h$ occurrences still identifies precisely the principal split primes at which all global units are locally square.

To establish the extension property on these vertices, let $L$ be the compositum of $F$ with the narrow ray class field for sufficiently high powers of the dyadic primes. All the previously chosen good primes $v_i$ are unramified in $L$. The extensions by $\sqrt{\pi_i}$ are independent over $L$, since every nonempty product of these generators has odd valuation at one of the $v_i$. Choose a new prime splitting completely in $L$ with any prescribed action on the square roots by Chebotarev. It has a totally positive prime generator locally square at every dyadic place. The same reciprocity calculation as in §3 shows that this prime is good and realizes the desired adjacency bits. The predicate remains computable since complete splitting in $F$ is testable.

The underlying prime ideals of this predicate have positive density at most $1/[F:k]$ by Chebotarev. Positivity follows by imposing splitting in the Hilbert class field as well. The density can thus be made arbitrarily small.


---

# Exact complexity of equations and first-order truth in a nonreal global Witt ring

Companion to *The first-order theory of the Witt ring of a number field*. Informal proof pending independent verification and a full priority check.

**Theorem.** Fix a totally imaginary number field $k$, or a global function field of odd characteristic. In the classical Witt ring $W(k)$ of quadratic forms the following classifications hold under polynomial-time many-one reductions.

| Problem | Complexity |
|---|---|
| Solvability of finite systems of ring equations | NP-complete |
| Existential first-order truth, including inequations | NP-complete |
| Arbitrary first-order truth | $\mathrm{AEXP}(\mathrm{poly})$-complete |

Here $\mathrm{AEXP}(\mathrm{poly})$ is alternating exponential time with polynomially many alternations. Use ordinary formulas over the finite ring language, with any fixed finite list of additional constants represented by forms. Equation systems may also be given by arithmetic circuits. We do not count computation of auxiliary constants of the fixed field in these bounds.

For a fixed totally imaginary number field these classifications also hold with **arbitrary input constants** given by diagonal forms with binary coordinates. For a number field with a real place the first-order theory instead has the degree of true arithmetic. See §§5–6.

The distinction between a fixed field and a fixed finite ring matters. The ring here is infinite, and freely chosen finite subsets of an infinite set can be interpreted in it. At the existential level a linear algebra compression removes this source of exponential search.

## 1. The existential upper bound

Flatten the input by naming every intermediate ring operation and requiring its defining equation. The atomic tests are now equalities or inequalities between terms of bounded operation count. Guess a truth assignment to the atoms satisfying the Boolean part. Each ring variable has a representative of dimension at most four. Guess dimensions, and use one squareclass variable per diagonal entry. There are $m=O(N)$ entries for input length $N$, including the permanent constants and $e=[-1]$.

Use the tuple data and extension lemma of the companion note. Guess the global linear relation space, the local tuples at dyadic places, and the local tuples at the fixed finite list of odd places at which the permanent tuple is exceptional. Respect all relations locally and require precisely the actual relations when restricting globally to the permanent tuple. At the fixed places use the actual old local classes. All other odd exceptional types must restrict to available nonexceptional types on the permanent tuple. Each can be described by $O(m)$ bits, using coordinates in one of the two possible local planes. For all places require the reciprocity sums for every pair of entries to vanish.

These tests suffice for realization of the abstract data. Add a basis of new classes modulo the permanent tuple, one entry at a time, using the extension lemma. At each stage restrict the final type list to the shorter tuple, discarding types whose pairings are all zero. Whenever a hitherto discarded type becomes exceptional, there is an infinite supply of its old isotropic type. The reciprocity equations at the current stage are among those already imposed. When a permanent prime is explicitly tracked even though its old tuple was isotropic, simply include it and its prescribed local values at every extension step. Finite exclusions do not affect the infinite supplies. Dependent entries are then forced by the relations.

For each atomic test compare the relevant bounded-length diagonal form with a hyperbolic form of the same dimension. Odd dimension rules out hyperbolicity. For even dimension the signed determinant must be globally square, which is a membership test in the guessed relation space. When this passes, all nonexceptional odd places automatically have the correct Hasse invariant since the local pairings there vanish, including those involving $-1$. Only the dyadic and exceptional places remain to be checked. Thus each required inequation, if it is not automatic or witnessed at a fixed place, needs at most one occurrence of an exceptional type retained as witness.

Reserve one such occurrence for each needed inequation. Every other freely chosen exceptional occurrence contributes a vector of at most $m(m+1)/2$ bits of local pairings to the reciprocity sums. From this multiset retain a subset with the same sum and at most $m(m+1)/2$ members. Indeed repeatedly remove a nonempty zero-sum subset whenever the remaining vectors are dependent over $\mathbb F_2$. Deletion does not affect equations, and reserved witnesses preserve inequations. This gives a polynomial-size certificate verifiable by binary linear algebra. No auxiliary prime needs to be printed.

NP-hardness already holds for equations. The fundamental ideal $I$ satisfies $I^3=0$ and $W(k)/I=\mathbb F_2$ by the local dimension bound and the Pfister form criterion. Consequently the only idempotents are $0,1$. Represent each Boolean variable by $x^2=x$, use $1-x$ for negation and multiplication for conjunction, and force the output to be $1$. This is a polynomial reduction from Boolean circuit satisfiability.

## 2. A finite threshold for first-order formulas

The extension lemma gives Presburger decision, but unbounded intermediate counts would obscure its complexity. For $r$ remaining squareclass quantifiers put

$$
T_0=1,\qquad T_{r+1}=4(T_r+1).
$$

Retain each count exactly when it is below $T_r$. Otherwise retain only that it is at least $T_r$ and its parity. This retains all information needed for truth with $r$ further squareclass quantifiers.

For $r=0$, each atomic test uses only the presence of a type. At one extension step a given old exceptional type has at most four possible exceptional child types, since the new local entry lies in a four-element plane. Each child has exactly one parent by restriction. Suppose two parent counts $c,c'$ are at least $4(T_r+1)$ with the same parity. Given a distribution of $c$ among the children, keep every child below $T_r$ unchanged. Replace each other count by $T_r$ or $T_r+1$ with its original parity. At least one such child exists. Their total is at most $4(T_r+1)$, and the difference from $c'$ is nonnegative and even. Add that difference to one large child. This gives a distribution of $c'$ indistinguishable at the next threshold. The argument is symmetric and preserves all reciprocity sums. If the parent count was small, use the identical distribution. Children of nonexceptional types may have arbitrary finite multiplicities and can be truncated directly. Dependent extensions have only one child per parent. This proves the threshold claim by induction.

For an alternating algorithm, move along the input formula, handling Boolean branching in the usual way and trying representative lengths $0$ through $4$ for each ring quantifier, followed by the corresponding squareclass quantifiers. A bound of four times the remaining number of ring quantifiers suffices in the threshold argument. For a truncated parent use its least representative of the given parity above the threshold. The distribution argument guarantees exactly the same possible truncated successors as for the actual count. Each extension can thus be guessed as a finite table using one existential or universal block, rejecting illegal existential choices and accepting illegal universal choices. Check the finite transition conditions deterministically.

The tuple length is linear in the input size. There are at most exponentially many odd types, obtained from tuples in two four-element planes. Each count has only linearly many bits. Atomic terms can be expanded into diagonal lists of at most exponential length with entries represented by bit vectors of linear length. Hence even direct evaluation of all Hasse tests takes exponential time. Along a branch the number of alternations is polynomial. This proves the $\mathrm{AEXP}(\mathrm{poly})$ upper bound.

## 3. Interpreting finite subsets

Let $\Omega$ be the infinite set of finite places of $k$. We exhibit in $W(k)$ a fixed first-order interpretation, with finitely many parameters chosen inside the reduction, of points of an infinite set and all its finite subsets with membership.

We recall the quadratic-form facts used here. The ideal $I$ is definable by $x^3=0$ since $I^3=0$ and the residue field is $\mathbb F_2$. The signed discriminant gives $I/I^2\simeq k^\times/k^{\times2}$. The Clifford invariant gives

$$
I^2\simeq \operatorname{Br}(k)[2]\simeq
\{A\subset\Omega:A\text{ finite and }|A|\text{ even}\}
$$

with symmetric difference as addition. Under this identification the product of two elements of $I$ is the Hilbert symbol of their discriminant classes. For a direct verification, $I$ is generated additively by binary Pfister forms, whose products are two-fold Pfister forms with quaternion Clifford invariant. The kernel of the Clifford invariant on $I^2$ vanishes by local classification and Hasse–Minkowski. Every finite even set occurs by Brauer–Hasse–Noether and the quaternion classification over global fields. Finally every three-fold Pfister form is isotropic by the dimension bound and hence hyperbolic, giving $I^3=0$. These facts show that $I^2$ is definable by the existence of a **single** product $xy$ with $x,y\in I$.

For $x\in I$ let $a$ be its discriminant class. The elements of $xI$ correspond exactly to finite even sets supported on places where $a$ is locally nonsquare. Indeed every such quaternion class splits over $k(\sqrt a)$ since local invariants are multiplied by two at each ramified place of the algebra. The cyclic algebra theorem realizes it as $(a,b)$ for some $b$. The assertion is immediate for trivial $a$.

For $u,v\in I^2$ define

$$
u\preceq v\quad\Longleftrightarrow\quad
\forall x\in I\ (v\in xI\ \Rightarrow\ u\in xI).
$$

This is precisely inclusion of supports. One implication follows from the preceding paragraph. If a place lies in the support of $u$ but not in that of $v$, weak approximation gives $a$ square at that place and nonsquare throughout the support of $v$. The binary Pfister form of $a$ separates the two elements as required.

The minimal nonzero supports, called edges here, are the two-element subsets of $\Omega$. Distinct edges share a point exactly when their sum is an edge. Choose three pairwise intersecting distinct edges whose sum is nonzero. They have a common point $p$, since three sides of a triangle sum to zero. The edges meeting all three, with equality counted as meeting, are exactly the edges containing $p$. These edges are the interpreted points, identified with $\Omega\setminus\{p\}$ via $\{p,q\}\leftrightarrow q$.

Each $u\in I^2$ now represents its support with $p$ omitted. This parametrizes all finite subsets uniquely by restoring $p$ when needed for even cardinality. Membership of a point edge $e$ in the represented set holds exactly when either $e\preceq u$ or there is an edge $f\preceq u$ outside the point family meeting $e$. If $p$ belongs to the support and the other endpoint does too, the first test applies. If $p$ does not belong but the other endpoint does, evenness supplies a partner for the second test. Conversely each test forces the other endpoint to belong to the support.

## 4. The lower bound

Reduce quantified Boolean second-order formulas, whose truth problem is $\mathrm{AEXP}(\mathrm{poly})$-complete by [Lück, Corollary 19](https://arxiv.org/pdf/1602.03050). The maximum used function arity $m$ is at most the size of the input. Quantify the three edge parameters above and finite sets $D,B_1,\ldots,B_m$. Impose that each Boolean $m$-tuple labels exactly one point of $D$, where the bits of a point are its memberships in $B_i$. This is a polynomial-size first-order condition using universal quantification over $m$ idempotents and unique existence of the point. The condition is satisfiable because the interpreted point set is infinite and all its finite subsets are available.

A Boolean function of arity $j\le m$ is represented by a finite subset of the address set, using the addresses with last $m-j$ bits zero. Ignoring other addresses permits quantification over all of $I^2$ for both existential and universal function variables. Every truth table is represented. Boolean variables are idempotents. To evaluate a function call, quantify the address with the input bits and the required padding and read its membership bit. Nested calls can be handled by naming each intermediate Boolean result and imposing its defining equivalence once in the quantifier-free source matrix. This keeps the translation polynomial. The reduction is correct for every permitted choice of the three initial parameters, so existentially choosing them introduces no extra assumption. This proves hardness in the pure ring language.

## 5. Arbitrary input forms over a fixed number field

Suppose the input also supplies diagonal forms with nonzero entries in $k$, written in a fixed integral basis with binary rational coordinates. Take their coefficient classes as permanent entries of the tuple. Their total number is bounded by the input length. Atomic expressions after flattening may now have polynomial length in diagonal coordinates, since a single multiplication of input forms takes the pairwise products of their entries. Intermediate variables still use representatives of dimension at most four.

Here is a polynomial certificate for the permanent data, including the complete space of global relations. Supply prime ideal factorizations of numerator and denominator ideals for all the entries. The sum of logarithms of their norms is polynomially bounded by the input length since the field degree and multiplication table are fixed. These certificates can be checked by ideal arithmetic in Hermite normal form. To certify that a factor is prime one may supply a quotient map to a finite field of the stated order. Check the field by primality and polynomial irreducibility, check the ring map on basis products, and check surjectivity and the kernel by lattice computations. Local squareclasses at odd primes follow from valuation parity and residue-field square tests after dividing by an appropriate power of a local uniformizer. An element of the prime ideal outside its square can be chosen among basis elements. At the fixed dyadic places use a fixed sufficiently deep unit quotient by Hensel's lemma.

Compute the kernel of the matrix of valuation parities of the permanent entries. For each basis relation of this kernel form its coefficient product $d$. The class of $d$ belongs to the fixed finite group of everywhere even valuation classes, an extension of the $2$-torsion of the ideal class group by units modulo squares. Fix a basis and representatives of this group once for the field. Guess the class of $d$ in this group and a square root of its quotient by the corresponding representative. This witness has polynomial bit length whenever it exists. A common denominator of the quotient clears the denominator of its square root by integrality, and all archimedean absolute values of that root are bounded by the square roots of those of the quotient. Passing back through the fixed embedding matrix bounds the integral-basis coordinates. The verification is exact field arithmetic. Taking the kernel of the resulting linear map gives precisely the global relations, including all relations involving $-1$.

All the permanent exceptional primes lie in the supplied supports and number at most polynomially many. Hence the verification in §1 stays polynomial. In the full first-order upper bound, one can existentially guess and verify this permanent data first, since every valid certificate gives the true data. The remaining algorithm is unchanged.

## 6. Real places and true arithmetic

Let $k$ have $r>0$ real places. The kernel of the total signature $W(k)\to\mathbb Z^r$ is defined by $4x=0$. The forward implication follows because zero signatures force even dimension, so $4x$ lies in $I^3$, vanishes at every finite and complex place, and has zero signatures. Hasse–Minkowski gives $4x=0$. The reverse follows from torsion-freeness of $\mathbb Z^r$.

The image consists of the tuples with all coordinates of the same parity. Indeed rank-one forms realize all sign vectors by weak approximation. Their differences give twice every coordinate vector, and the all-ones vector is present. Thus a definable quotient of the Witt ring is this explicit subring $R$ of $\mathbb Z^r$.

In $R$ choose a nonzero element $e$ with annihilator maximal under inclusion among annihilators of nonzero elements. This condition is first-order. It says exactly that $e$ has support of size one, since each single-coordinate support occurs. Then $R/\operatorname{Ann}(e)$ is isomorphic to $\mathbb Z$ by the corresponding coordinate projection. Every permitted parameter gives the same theory, so existential choice of $e$ interprets true arithmetic, using four squares to define the nonnegative integers. The other reduction follows from the computable presentation by diagonal forms and decidable isometry tests. This proves the claimed degree.


---

# The first-order theory of the Witt ring of a number field

Research note. Informal proof using classical arithmetic of quadratic forms, pending independent audit and a full check of priority. The Witt ring in this note is the ring of quadratic forms modulo hyperbolic forms. Witt vectors play no role.

## The dichotomy

**Theorem.** For a number field $k$, the following statements are equivalent.

1. $k$ has no real embeddings.
2. The first-order theory of the ring $W(k)$ is decidable.
3. Solvability of polynomial equations over $W(k)$ is decidable.

In the affirmative case the decision is uniform in the field and permits named constants given by quadratic forms. In the negative case even a single polynomial equation with integer coefficients gives a computably enumerable complete problem.

The positive direction comes from a more general result valid even in the presence of real places. Write $V_k=k^\times/k^{\times2}$ additively, let $e=[-1]$, and write

$$
b_v(a,b)\in\mathbb F_2
$$

for the Hilbert symbol, with bit $1$ denoting the nonsplit algebra. For each fixed tuple length, any Boolean combination of local symbol bits at a place is a predicate on global squareclasses and that place. We will decide arbitrary first-order quantification over squareclasses, even allowing Presburger conditions on the counts of the finite exceptional local patterns described below.

## 1. Why a real place changes the answer

The signature at a real embedding is a unital ring homomorphism $W(k)\to\mathbb Z$. Its composite with the canonical map $\mathbb Z\to W(k)$ is the identity. An integer polynomial equation therefore has a solution in $W(k)$ exactly when it has one in $\mathbb Z$. The Davis–Putnam–Robinson–Matiyasevich theorem gives hardness. Solvability is computably enumerable by enumerating diagonal forms and testing Witt equivalence by the local classification and Hasse–Minkowski.

For a totally imaginary number field every class in $W(k)$ has a diagonal representative of dimension at most four. Indeed a nonsingular form of dimension at least five is isotropic at every completion and hence globally. Splitting off hyperbolic planes repeatedly gives the bound. Thus ring quantifiers may be replaced by a finite disjunction over lengths $0,\ldots,4$ and quantifiers over the nonzero coefficients modulo squares. Addition concatenates diagonal coefficients, additive inversion negates them, and multiplication takes all pairwise products. Consequently ring terms have diagonal entries that are linear combinations in $V_k$ of the coefficient classes and $e$. The remaining task is to decide arbitrary alternations of squareclass quantifiers.

## 2. Finite data for a tuple

Include $a_0=e$ in every tuple $a=(a_0,a_1,\ldots,a_m)$. Named coefficient constants, if any, occupy permanent positions. Keep the following data.

* The subspace $R\subset\mathbb F_2^{m+1}$ of global linear relations among the entries.
* At each real and dyadic place, the actual tuple of local squareclasses. These are finite spaces with computable symbol tables. Complex places have trivial space.
* At an odd finite place, the isometry type of the local squareclass space with its Hilbert pairing, distinguished $e$, and ordered tuple. Only keep counts for the types where some $b_v(a_i,a_j)$ is nonzero. Call these the exceptional types.

There are finitely many types for a fixed tuple length. At odd finite places the space has dimension two over $\mathbb F_2$. In a basis consisting of a nonsquare unit and a uniformizer the matrix is

$$
\begin{pmatrix}0&1\\1&\eta\end{pmatrix},
\qquad e=(\eta,0),
$$

with $\eta=0$ if $-1$ is locally square and $1$ otherwise. In particular $b_v(x,x)=b_v(x,e)$. The exceptional counts are finite because outside the dyadic places and the support of chosen representatives, all entries are units.

The remaining types require no counts. A totally isotropic tuple has image of dimension at most one. If $e\ne0$ locally, its unique isotropic line is the unit line. If $e=0$ locally, every line is isotropic and the isometry group acts transitively on the lines. Consequently the possible nonexceptional types are precisely the linear forms

$$
\chi\colon\mathbb F_2^{m+1}/R\longrightarrow\mathbb F_2.
$$

The entries are the bits of $\chi$ times the unit generator and the pairing is of type $\eta=\chi(a_0)$, using the images of the standard basis as the formal $a_i$. Each such type occurs infinitely often. Indeed at primes outside a finite set it is the Frobenius pattern in $k(\sqrt{a_0},\ldots,\sqrt{a_m})/k$, and Kummer theory and Chebotarev give every linear form. This also shows why one may forget which particular isotropic line occurred at a prime dividing a representative.

The finite data and counts of any explicit tuple are effective. Test global relations by square testing and factor the finitely many principal ideals to find possible exceptional primes. Local squareclass spaces, including the dyadic ones, are computable by a finite valuation and residue calculation. For background on algorithms for individual quadratic forms see [*Computing with quadratic forms over number fields*](https://arxiv.org/abs/1304.0708).

## 3. The extension lemma

**Lemma.** For an actual tuple $a$, the possible data of $(a,y)$ for one more global squareclass $y$ are given by an effective Presburger relation between the old and new counts, with finitely many choices of the other data. Every extension allowed by this relation is realizable over that very tuple.

**Dependent case.** If $y$ is a linear combination of the old entries, try each combination. Its global relations and all local types are determined. An exceptional type stays exceptional, and no totally isotropic tuple becomes exceptional. The counts are transformed by a finite linear map.

**Independent case.** The new relation subspace is $R\times\{0\}$. At the real and dyadic places choose arbitrary local values for $y$. At odd places perform the following operations.

1. For each old exceptional type, distribute its count among all exceptional extensions allowed by its two-dimensional local space. This uses nonnegative integer variables with prescribed sum.
2. For each old nonexceptional type from §2, allow any finite number of each exceptional extension possible in that local space. There is no upper bound because each old type occurs infinitely often.
3. Compute the new exceptional counts by adding these contributions. Require the reciprocity equations

$$
\sum_v b_v(a_i,y)=0\quad(0\le i\le m).
\tag{1}
$$

The sums are computed from the finite choices and the counts modulo two. The equation for $a_0=e$ includes self-pairing since $b_v(y,y)=b_v(e,y)$.

Every condition is a linear equality, inequality or congruence on the counts, after the finite choices are made. Necessity is immediate. Sufficiency is the key point.

**Proof of sufficiency.** At the actual old exceptional primes choose the indicated distribution and realize each local extension by transporting it through a local isometry. At finitely many further primes realize the required new exceptional types using the infinite supplies in §2. Take a finite set $S$ containing all these places, all archimedean and dyadic places, and all primes where some chosen old coefficient is not a unit. At any added odd prime not already assigned a value, take $y_v=0$ in the local squareclass space. This introduces no exceptional pairing. We now have prescribed local classes $y_v$ at $S$ satisfying (1) over $S$.

Write $J_k$ for the idèle group and

$$
C_S=J_k\big/\left(k^\times J_k^2\prod_{v\notin S}\mathcal O_v^\times\right).
$$

This is a finite elementary abelian group by finiteness of the ideal class group and of local squareclass groups. Under Artin reciprocity it is the Galois group of the maximal elementary abelian two-extension unramified outside $S$. In particular the field $L=k(\sqrt{a_0},\ldots,\sqrt{a_m})$ is a subextension. Let $c$ be the idèle given by representatives of $y_v$ at $S$ and $1$ elsewhere. The restriction of its Artin class to $L$ is trivial by (1), since the characters for the generating square roots evaluate by the products of local Hilbert symbols.

Chebotarev gives a prime $w\notin S$ whose uniformizer idèle has the class of $c$ in $C_S$. It splits completely in $L$. Since this quotient has exponent two, the product of $c$ and that uniformizer idèle is trivial in $C_S$. The quotient definition gives a global $y\in k^\times$ realizing the prescribed classes at $S$, with odd valuation at $w$ and even valuations at all other places outside $S$. It is independent of the old squareclasses since they are all units at $w$.

At $w$ every old entry is square, including $-1$, so no new pairing occurs there. At all other places outside $S$ every entry is a unit modulo squares and all pairings vanish. Thus the exceptional counts are exactly those prescribed, and the nonexceptional types for the extended tuple automatically have the infinite supplies required by §2. This proves the lemma. $\square$

## 4. Quantifier elimination into Presburger arithmetic

An equality of two Witt terms asks whether their difference is hyperbolic. For its diagonal representative test the dimension, determinant and Hasse invariant against those of a hyperbolic form of the same dimension at every finite place, and signature at every real place. For complex places dimension and parity suffice. The local determinant test is a linear relation among the local squareclasses. The Hasse invariant is a sum of the recorded pairing bits. At each odd exceptional type a failing test forces its count to be zero. At a nonexceptional type a failing test makes the assertion false because the type occurs infinitely often. By Hasse–Minkowski these tests decide precisely the atomic equality.

More generally, an assertion for a bounded tuple of squareclasses that is a Presburger condition on the recorded counts, with arbitrary tests on the finite data, remains of this form under negation, conjunction and existential quantification over a squareclass. For the last operation, enumerate the finitely many possible new discrete data and existentially quantify the new counts and the transition variables in §3, conjoining the extension relation with the assertion for the longer tuple. The lemma guarantees exactness even under further alternations. Presburger arithmetic is decidable, so the reduction terminates.

For totally imaginary $k$, the bounded representative argument in §1 now gives the entire first-order ring theory. The proof also decides arbitrary first-order squareclass quantification in problems comparing fixed-length diagonal forms over **any** number field, including those with real places. Unbounded signature is where the full ring theory changes.

## 5. Related arithmetic structures

The same proof works for a global function field of odd characteristic, using effective arithmetic in the input function field. There are no real or dyadic places. The local squareclass spaces have the odd-place description in §2, the local dimension bound is four, and quadratic forms satisfy Hasse–Minkowski. Chebotarev gives infinitely many places in every specified Frobenius class when degrees are allowed to vary, including for extensions with larger constants. In forming $C_S$ one may include an extra place in $S$ if necessary. The divisor class group modulo two is finite by finiteness of the degree-zero class group and the degree map. This yields decidability of the first-order Witt ring theory in this case as well.

The method distinguishes squareclass and Hilbert symbol data from valuation parity predicates on named primes of variable support. The latter distinguish the unit line from other isotropic lines, so the extension lemma makes no assertion for such an expansion.
