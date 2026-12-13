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
