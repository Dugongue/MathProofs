# First-order complexity of Milnor K-rings without a full set of roots of unity

*Written proof pending independent review and a priority check.*

## 1. Result

Fix a number field $k$ and an integer $n>1$. Use the unital ring language for the entire Milnor ring $A(k,n)=K^M_*(k)/n$, forgetting the grading. The ring need not be commutative. Finite lists of fixed ring constants are allowed.

**Theorem.** Suppose $4\nmid n$ or $k$ contains a square root of $-1$.

* If $n$ is odd or $k$ has no real place, equation systems and existential truth are NP-complete. Full first-order truth is $\mathrm{AEXP}(\mathrm{poly})$-complete, alternating exponential time with polynomially many alternations.
* For even $n$ and a real place, first-order truth has the Turing degree of true arithmetic.

Complexity reductions are polynomial-time many-one. Formulas are given explicitly. Equation systems can use arithmetic circuits. These are fixed-structure bounds. In particular **every odd modulus is covered over every number field**. This argument leaves open here the general case of higher powers of two without a square root of $-1$.

Different places can see different exponents of the local symbol. When only some roots are present a spare prime in a reciprocity construction can introduce a new detectable local type. We retain one extra cyclotomic map to prevent that.

## 2. Localizing degree two

First take $n=m=p^r$, with $p$ odd or $i\in k$ or $m=2$ and $k$ totally imaginary. Put $R=\mathbf Z/m$. Degrees above two vanish by norm residue and cohomological dimension, first modulo $p$ and then by repeated divisibility. For background see [Positselski](https://arxiv.org/abs/1008.0095).

Write $b\le r$ for the largest exponent up to $r$ with $\mu_{p^b}\subset k$. For each finite place write $j_v$ for its local analogue. With $V=k^\times/k^{\times m}$ and $B=K_2^M(k)/m$ we have
$$
 A=R\oplus V\oplus B,\qquad
 B\simeq \ker\left(\bigoplus_v B_v\longrightarrow \mathbf Z/p^b\right),
 \qquad B_v=K_2^M(k_v)/m\simeq\mathbf Z/p^{j_v}.
$$
A group at exponent zero is trivial. The arrow sums reductions using compatible local generators agreeing on $\mu_{p^b}$. Products in $V$ are the local symbols in these groups, and $B(V+B)=(V+B)B=0$.

Indeed Merkurjev–Suslin identifies degree two with $H^2(k,\mu_m^{\otimes 2})$. The Tate dual of the coefficient module is $M=\mathbf Z/m(-1)$ with inverse cyclotomic action. Local duality gives the order $p^{j_v}$. Reduction to exponent $p^{j_v}$ is surjective by definition with target of that same order. At this exponent use the usual Hilbert symbol. By Poitou–Tate duality, the cokernel of localization is the dual of $M^{G_k}$ via the sum of local evaluations, and its kernel is dual to the everywhere locally trivial part of $H^1(k,M)$. See [Česnavičius](https://arxiv.org/abs/1410.2621). The latter part vanishes. A locally trivial cocycle on passing to $k(\mu_m)$ becomes a locally trivial character, zero by Chebotarev. The inflated class on the cyclotomic group restricts trivially on every cyclic subgroup, again by Chebotarev at unramified places. The cyclotomic group is itself cyclic under our hypotheses. Archimedean modified contributions vanish in the cases under consideration. The invariant groups are the subgroups of orders $p^b$ and $p^{j_v}$ respectively in the coefficient line, giving the stated reductions.

## 3. Local records

Write $V=T\oplus F$, where $T$ is the image of roots of unity, cyclic of order $p^b$, and $F$ is countably free over $R$. Split the map to the free group of principal fractional ideals and use the unit theorem. Keep a generator $\xi$ of $T$ when $b>0$, and a list $a_1,\ldots,a_s$ giving part of a free basis modulo $T$. Include enough entries to express all fixed degree-one constants. Every additional element is a linear combination of the existing generators and one new free generator $z$. In finitely many complementary coordinates extract the largest common power of $p$, leaving a primitive vector, extendible to a basis. Use coefficient zero and a fresh generator if all coordinates vanish.

Store local data individually at primes over $p$. Elsewhere with $j=j_v>0$ use the models
$$
 V_v=(\mathbf Z/p^j)\oplus R,\qquad B_v=\mathbf Z/p^j.
$$
The first coordinate records units, the second valuation. For residue cardinality $q_v$ normalize the unit coordinate by the exponent of the residue raised to $(q_v-1)/p^j$ in a chosen primitive $p^j$-th root, compatible with the fixed root of order $p^b$ when present. In the tame Hilbert pairing a uniformizer paired with a unit gives the unit coordinate, and paired with itself gives the coordinate of $-1$. Units pair trivially together. Places with $j=0$ may be ignored.

For $0<b<r$ also record at every finite place the map
$$
 \lambda_v:V_v\longrightarrow \Gamma=\operatorname{Gal}(k(\mu_{p^{b+r}})/k)
$$
given by local reciprocity. Here $b\ge2$ if $p=2$. The cyclotomic image is the full group congruent to one modulo $p^b$ at this level, cyclic of order $p^r$. Its image contains an element of exact congruence depth $b$, which generates by the binomial theorem. Thus $\lambda_v$ factors through power classes. Away from $p$ it sends a uniformizer to the action of $q_v$ and units to the identity. At $b=0$ or $b=r$ omit this map.

Away from $p$, keep types up to isomorphism preserving the local pairing (allow isomorphisms of its cyclic target commuting with reduction to the common level), the cyclotomic map where used, the ordered entries including $\xi$ if present, and all degree-two entries, including fixed constants. Call a type ordinary if it has a model from the following list.

* For $0<b<r$ use any permitted cyclotomic Frobenius at level $p^{b+r}$. This determines $j=\min(r,v_p(q_v-1))$ and the coordinate of $\xi$ chosen as a primitive $p^b$-th root, namely $(q_v-1)/p^b$ modulo $p^j$. For $b=0$ use the cyclotomic image at level $m$ to get $j$, retaining only $j>0$. For $b=r$ take $j=r$ and allow any unit coordinate for the generator of the global torsion summand as in the appended note, respecting the expression for $-1$ in the diagonal correction.
* Place all free basis entries in the unit subgroup with arbitrary unit coordinates and all degree-two entries at zero.

Every actual tuple has finitely many exceptional occurrences. Every ordinary type occurs infinitely often. For $b=r$ this follows by Kummer theory on the whole basis as in the appendix. For $b<r$ put $L=k(\mu_{p^{r+b}})$. The free entries are independent modulo $p$th powers over $L$. Indeed, if a nontrivial product modulo $p$ acquired a $p$th root, this would define a degree $p$ subextension of $L/k$ by irreducibility of the binomial. For $b=0$ this is impossible since normality would give $\mu_p$ in that degree $p$ extension. For $b>0$ the only degree $p$ subextension is obtained by extracting a $p$th root of $\xi$, so Kummer theory puts the product in the torsion line, again impossible.

Consequently the free entries generate a free $R$-summand of $L^\times/L^{\times m}$, by independence modulo $p$ and freeness over $R$. Thus adjoining their $m$th roots over $L$ has group $R^s$. Lift the specified cyclotomic Frobenius arbitrarily to this extension. It fixes $\mu_{p^j}$ and its actions on the $p^j$-th roots of the free entries can be adjusted independently to prescribe all the unit coordinates. Chebotarev realizes the lift infinitely often, choosing primes above the base primes to identify the local roots. Changing a compatible local root changes the target coordinate by a unit acting trivially at the common level, as permitted in the definition of type. This proves the supply assertion.

## 4. Exact extension rule

Store only counts of exceptional types. For a new degree-two variable refine every exceptional count by distributing it among its possible children and allow any finite number of exceptional children of ordinary types. Choose values at individually tracked places. Require the sum of reductions in Section 2 to vanish. This is exact by that section and the infinite supplies. Ordinary types always restrict to ordinary types.

Use the same rule for a new free degree-one generator $z$ with the following constraints.
$$
 \sum_v [a_i,z]_v=0 \pmod {p^b},\qquad
 \sum_v [\xi,z]_v=0 \pmod {p^b}\quad(b>0).
$$
The brackets denote local symbols reduced to the common level. For $0<b<r$ impose also $\prod_v\lambda_v(z)=1$. These requirements are necessary by reciprocity. Ordinary children contribute zero to all these tests.

To prove sufficiency, transport the local choices to all actual exceptional primes and choose distinct ordinary primes for the finitely many specified exceptional children. Put these primes in a finite set $S$ with the primes over $p$, the infinite places and all primes where an old representative fails to be a unit. Use the zero class at any extra unassigned places. Write $d$ for the idèle supported at $S$ with the prescribed local entries. Consider the finite class field quotient
$$
 C=J_k/(k^\times J_k^m\prod_{v\notin S}\mathcal O_v^\times)
$$
and its field $U$. We choose a prime $w$ outside $S$ with Frobenius $[d]^{-1}$ in $C$, subject to these additional requirements.

* For $b=0$ choose $w$ with $j_w=0$. This is possible since $U/k$ has $p$-power degree and $k(\mu_p)/k$ is nontrivial of degree prime to $p$.
* For $b=r$ require complete splitting in the Kummer field of all old entries including $\xi$. This field lies in $U$, and the displayed tests ensure trivial restriction there.
* For $0<b<r$ require complete splitting in $D=L(\sqrt[m]{a_1},\ldots,\sqrt[m]{a_s})$. This includes splitting the $m$th root of $\xi$. To verify compatibility, the commutator subgroup of $\operatorname{Gal}(D/k)$ is $p^bR^s$ inside $\operatorname{Gal}(D/L)=R^s$. Indeed the quotient $\Gamma$ is cyclic, and its generator acts on this abelian kernel by multiplication by its cyclotomic value. Commutators with a lift therefore generate precisely this subgroup, and the resulting quotient is abelian. Hence the maximal abelian subextension is $L(\sqrt[p^b]{a_1},\ldots,\sqrt[p^b]{a_s})$. It lies in $U$ by its exponent and ramification, and $d$ acts trivially there by the cyclotomic test and the common-level symbol tests. Thus the two required actions agree on $D\cap U$.

Chebotarev on the compositum gives $w$ in each case. By definition of $C$ there is a global $z$ with the prescribed classes at $S$, valuation one modulo $m$ at $w$, and valuation zero modulo $m$ everywhere else outside $S$. Valuation at $w$ kills the old span and splits off the new coordinate, also modulo $T$. At $w$ either the place is ignored or all old entries vanish locally, the pairing is alternating, and the cyclotomic map if used is trivial. In the latter case the primitive local vector of $z$ is isometric to a unit generator by a determinant-one basis change over $R$. Thus $w$ contributes no exceptional type. All remaining outside primes have unit entries. This proves exactness over every actual old tuple.

## 5. Upper bounds

Each ring quantifier uses a scalar choice, a free extension with coefficients and a degree-two extension. Quantification over redundant representations is harmless for either quantifier. Atomic equalities test scalars, global degree-one coefficients and the degree-two expression at every recorded place using the pairing. Ordinary types automatically pass the degree-two test. All finite local models are fixed independently of input length.

For an existential formula name intermediate operations by variables and guess the truth values of atomic comparisons consistently with the Boolean formula. With $s$ new free entries and $t$ new degree-two entries, guess their final local tables. At the fixed exceptional primes of the initial tuple and the primes over $p$ use its actual old data. Other exceptional rows must restrict to ordinary old types. Check the extension congruences for each column in order, as well as each atomic comparison. These checks suffice. Restrict the final table to successive prefixes, omitting ordinary rows, and apply the extension rule each time. An ordinary row becoming exceptional can always be drawn from the required infinite supply. Isomorphic rows are interchangeable.

Retain one freely chosen witness row for each inequality that needs one. The remaining freely chosen rows contribute to all congruences in an abelian group of exponent dividing $m$ with $O((s+t+1)^2)$ cyclic factors of bounded order, including the cyclotomic factors. Select a generating sublist for the subgroup of their contributions by adding a row whenever the subgroup grows. Each addition at least doubles its order, so polynomially many suffice. Express the old sum using these generators with multiplicities from zero to $m-1$. Repetitions are permitted by the infinite supplies. This replacement preserves all congruences, all equations and the reserved witnesses. Thus a polynomial certificate exists. Each row has polynomial length and local isomorphisms are tests on fixed finite modules. This proves membership in NP.

For unrestricted truth let $c$ be a fixed upper bound on the number of possible children of any one type in a single extension. Such a bound is given by the maximum size of the local modules. Set
$$
 T_0=1,\qquad T_{u+1}=c(T_u+m).
$$
With $u$ remaining extensions keep counts below $T_u$ exactly and larger counts only by residue modulo $m$ and the fact of reaching threshold. At zero extensions only presence matters. For a parent at or above $T_{u+1}$, replace each large child count by its least representative at or above $T_u$ of the same residue, leaving small children untouched. At least one large child exists and the resulting sum is at most $T_{u+1}$. To reach any equivalent parent count add the required nonnegative multiple of $m$ to a large child. All congruences persist. Children from ordinary supplies can be truncated directly. This gives identical truncated successors in both directions, proving the assertion inductively.

There are exponentially many types on linearly many entries and each count uses linearly many bits. Choose the least representative of each truncated parent and guess a distribution in a single block of the appropriate quantifier polarity. Illegal choices lose for the choosing player. Congruences, types and term evaluations take at most exponential deterministic time. Formula traversal makes only polynomially many alternations. This proves the claimed upper bound.

## 6. Lower bounds

In a prime-power factor the ideal $V+B$ is nilpotent and the quotient $R$ is local. Thus the only idempotents are zero and one. Boolean circuit satisfiability reduces to equations using idempotent inputs, multiplication and $1-x$.

For the first-order lower bound interpret the quotient by $pA$, namely $A(k,p)$. This is a fixed first-order quotient since $pA$ is definable. In this quotient $I=V+B$ is defined by $x^3=0$. Let $\Omega$ consist of the finite places with $\mu_p\subset k_v$. It is infinite by Chebotarev. Here $B$ consists of all finite-support vectors on $\Omega$ over $\mathbf F_p$, with the single zero-sum constraint if $\mu_p\subset k$ and no constraint otherwise.

For $x\in I$ with degree-one part $a$, the set $xI$ consists of exactly those vectors in $B$ supported where $a$ is locally nonzero. Necessity is immediate. Locally prescribe the desired pairings by nondegeneracy at the finite support, taking the second argument zero at other places in $S$ including those over $p$ and those supporting a representative of $a$. The idèle argument in Section 4 with just $a$ gives a global second argument. In the full roots case the auxiliary prime splits in $k(\sqrt[p]{a})$ by the zero-sum test. Otherwise it is outside $\Omega$. This use needs no independence of $a$. Weak approximation gives an $a$ locally nonzero on any specified finite support. In particular $B$ is definable as the set of single products of elements in $I$.

For $u,v\in B$ define $u\preceq v$ by requiring $v\in xI$ to imply $u\in xI$ for every $x\in I$. This is exactly inclusion of supports. A place in the first support outside the second can be separated by choosing $a$ locally zero there and locally nonzero throughout the second support by weak approximation. Work up to equal supports. Without a zero-sum constraint, the minimal nonempty supports give points and arbitrary supports give all finite sets with membership.

With a zero-sum constraint minimal nonempty supports are precisely pairs, called edges. Two distinct edges meet if representatives of them can be added to give a third edge. Indeed one can cancel the common coordinate, and disjoint supports cannot cancel. Choose four distinct pairwise meeting edges. They have a common point $o$ since a triangle admits no fourth such edge. Edges meeting or equaling all four are precisely those containing $o$. They represent the points of $\Omega\setminus\{o\}$. For $u\in B$ use its support minus $o$ as the represented set. Every finite set occurs by assigning ones on it and balancing the sum at $o$. A point edge belongs to this set exactly when it is contained in the support or meets a non-point edge contained in the support. Indeed a nonzero zero-sum vector has at least two coordinates in its support. Use extensional equality on these interpreted sets.

We thus interpret points and all their finite subsets with membership. Reduce quantified Boolean second-order truth, complete by [Lück, Corollary 19](https://arxiv.org/pdf/1602.03050). For maximum arity $d$ existentially choose finite sets $D,C_1,\ldots,C_d$ such that every Boolean $d$-tuple occurs as the membership pattern in the $C_i$ of exactly one point in $D$. This has polynomial length by universally quantifying $d$ idempotents and requiring unique existence of a point up to interpreted equality. Such sets exist. Functions are finite sets of addresses with trailing input bits padded by zero. Reading a function value uses membership on the unique appropriate address. Every truth table occurs, so both quantifier polarities are preserved. Name intermediate Boolean results in the source matrix using existential variables constrained by their defining equivalences, avoiding duplication at nested calls. All interpretations have fixed overhead per atomic test and the address formulas have polynomial length. The four parameters when needed can be existentially chosen since every valid choice works.

## 7. Reassembly

For general $n$ use the Chinese remainder product of the prime-power rings. Each factor is a definable quotient by the corresponding prime power times the ring. The upper bounds operate on the fixed number of coordinates in parallel, with equality the conjunction of coordinate equalities. For existential hardness the same circuit equations work in every factor, and solvability implies a satisfying assignment by projecting to any factor. Full truth hardness follows from any interpreted factor.

For even $n$ with a real place the factor modulo two interprets arithmetic by Section 6 of the appended proof. Conversely the whole ring has an arithmetical presentation by finite expressions in symbols with computably enumerable equality using the defining relations. Translating formulas to arithmetic on these codes gives the reverse Turing reduction.




---

# First-order theories of Milnor K-rings modulo an integer

**Research note.** Written proof pending independent review. No claim of priority is made.

## 1. Statement and strategy

Let $k$ be a number field and $n\ge2$ with $\mu_n\subset k$ of order $n$. Write
$$
 A(k,n)=\bigoplus_{j\ge0} K_j^M(k)/n
$$
with its ordinary addition and multiplication. The language below is the unital ring language, with no grading predicates. Noncommutativity is allowed.

**Theorem.** The first-order theory of $A(k,n)$ is decidable if and only if $k$ is totally imaginary. In the decidable case the procedure is uniform and also permits constants specified by finite sums of symbols. In particular this answers the mod-two question for every number field. The hypothesis on roots of unity is retained throughout.

The positive argument uses the local Hilbert pairing. The key point for composite $n$ is to keep a free direct summand containing the parameters, and count local types that cannot be modeled by units. Merely recording where some pairing is nonzero would lose information. For example, over $\mathbb Z/p^2$ the multiples by $p$ of two independent local basis vectors pair trivially but need not fit in a cyclic summand.

## 2. Quantifiers on power classes

Set $R=\mathbb Z/n$ and $V=k^\times/k^{\times n}$, written additively. This is free of countably infinite rank over $R$. Indeed the principal fractional ideals are a free abelian subgroup of the fractional ideals, the map onto them splits, and the unit group is a finite cyclic group times a free abelian group. The finite cyclic factor contributes one free $R$-coordinate by the roots of unity hypothesis. Include a generator of this coordinate in every working basis, so the class $e$ of $-1$ is always recorded.

For given constants a finite free direct summand containing them and this coordinate can be computed. Restrict the principal ideals to support on the union of their prime supports. The resulting lattice is the kernel of the map from the free group on these primes to the class group. It is a direct summand in the group of principal ideals because the quotient embeds into the free group on the other primes. Use ideal class and unit algorithms to lift a basis and express the constants there.

Maintain an ordered basis $a_1,\ldots,a_m$ of a finite free direct summand and the expressions of all variables in it. One additional quantified element can be written
$$
 y=\sum_i c_i a_i+c z,\qquad c_i,c\in R ,
$$
where adjoining $z$ still gives a basis of a free direct summand. To see this, take a free complement and use finitely many of its coordinates. Over each prime-power factor of $R$ extract the largest common prime power from these coordinates, leaving a primitive vector. For zero coordinates throughout a factor take scalar zero and any primitive vector. Combine by the Chinese remainder theorem. Each primitive vector extends to a basis by an invertible coordinate operation locally, hence also over $R$. A free complement exists since a finite direct summand lies in a finite free coordinate block and the complementary projective module has the same rank on every prime-power factor. Conversely every such choice gives an element. Thus existential quantification uses only finite coefficient choices and extension by one free generator.

## 3. Local data

Choose a primitive $n$th root of unity to identify the local norm residue symbol with an additive pairing $[x,y]_v$ valued in $R$. Use the convention that a uniformizer in the first slot acts by arithmetic Frobenius on unramified extensions. The pairing is skew-symmetric and $[x,x]_v=[x,e]_v$. Store the full local tuple at archimedean places and primes over $n$. These are effective finite data by Hensel lifting and ordinary real signs. Symbols at a prime over $n$ can be computed by approximating both arguments globally, making the first argument a local power at the other primes over $n$, then using reciprocity and the tame formula.

At any other place the local module is $R^2$ in the basis of a unit generator and a uniformizer. Normalize the unit generator by its pairing with the uniformizer in the first slot being one. Units pair trivially with units. Thus the matrix and distinguished element are
$$
 \begin{pmatrix}0&-1\\1&\eta\end{pmatrix},
 \qquad e=(\eta,0),\qquad 2\eta=0.
$$
Record types up to $R$-linear isometry of this marked space carrying the ordered tuple to the ordered tuple. There are finitely many types, effectively enumerable by finite tables.

Call a type ordinary if isometric to a model with all entries $(\chi(a_i),0)$ and $\eta=\chi(e)$ for some $R$-linear $\chi:R^m\to R$. Use the matrix just displayed. All other types are exceptional. Store **only the counts of exceptional types**. These counts are finite since away from the prime divisors of representatives all entries are units. They are computable on explicit parameters.

Every ordinary type occurs infinitely often for every actual basis. Indeed the Kummer extension $L=k(\sqrt[n]{a_1},\ldots,\sqrt[n]{a_m})$ has group $\operatorname{Hom}(R^m,\mu_n)$ by freeness and Kummer theory. At each good unramified place where these entries are units their normalized unit coordinates are exactly the values of the Frobenius character. Chebotarev supplies every such character infinitely often. The marked value on $e$ is then the required $\eta$. In particular the definition does not invoke a test for a specially chosen unit line in a local presentation.

## 4. Extending a basis

**Lemma.** Over an actual basis the possible data after adjoining one free generator are given by an effective Presburger relation on the counts together with finite choices.

Distribute the count of each exceptional type among its possible one-entry extensions in its own marked local space. Such an extension stays exceptional because ordinary types restrict to ordinary types. From each ordinary type allow any finite number of each possible exceptional extension. Add these contributions to obtain the new exceptional counts. Make all choices at the individually stored places. Impose
$$
 \sum_v [a_i,z]_v=0\quad (1\le i\le m).
$$
All sums are finite because ordinary types contribute zero. Since $e$ is included in the span, the self-pairing equation follows as well. These are linear congruences on counts and finite data. Necessity follows from reciprocity.

For sufficiency realize the distributions at the actual exceptional primes, transporting the last entry through a local isometry. Choose distinct additional primes for the prescribed exceptional extensions from the infinite supplies of ordinary types. Include all assigned places, archimedean places, primes over $n$ and all places where an old representative is not a unit in a finite set $S$. At unassigned added primes take the zero local class. This makes the indicated sums vanish over $S$.

Let $J_k$ be the idèle group. In the finite quotient
$$
 C=J_k/(k^\times J_k^n\prod_{v\notin S}\mathcal O_v^\times)
$$
take the class of the idèle with the prescribed entries at $S$ and one elsewhere. By class field theory the field of this quotient contains $L$, since $L$ is abelian of exponent dividing $n$ and unramified off $S$. The class restricts trivially to $L$ by the symbol sums. By Chebotarev choose an outside prime $w$ whose uniformizer class is the **inverse** of that idèle class. In particular $w$ splits completely in $L$.

The definition of the quotient supplies $z\in k^\times$ with the prescribed classes at $S$, valuation one modulo $n$ at $w$, and valuations zero modulo $n$ elsewhere outside $S$. The valuation at $w$ gives a retraction onto its new coordinate that kills the old span. Together with the old retraction, adjusted by subtracting its value on $z$ times that valuation, this proves the direct summand assertion. At $w$ every old entry is a local power, including $-1$. Thus the marked pairing is alternating there. The class of $z$ is primitive in $R^2$ by its valuation, and a determinant-one change of basis takes it to the unit generator. The type is therefore ordinary. At every remaining prime outside $S$ all entries are units modulo powers. This proves exact realizability and the lemma.

Consequently every formula built from finite data tests and Presburger conditions on exceptional counts, using Boolean operations and arbitrary quantification over $V$, is decidable on given constants. At an existential quantifier use Section 2 and quantify the new counts and distribution variables using the lemma. Negation needs no change of data because the description is exact on every actual basis. Presburger decidability completes this procedure.

## 5. Passing to the ring when there are no real places

We use the standard norm-residue theorem for global fields and cohomological dimension two for totally imaginary number fields. For background see [Positselski, §0](https://arxiv.org/abs/1008.0095) and [the survey on central simple algebras](https://arxiv.org/abs/1006.3304). In detail, for each prime $\ell$ dividing $n$ the mod-$\ell$ groups vanish above degree two, hence so do the mod-$n$ groups by iterated divisibility. In degree two the Merkurjev–Suslin theorem identifies $K_2^M(k)/n$ with $\operatorname{Br}(k)[n]$ after choosing the root of unity. Brauer–Hasse–Noether tests equality by the local invariants, equivalently the Hilbert symbols with compatible convention.

Every element of degree two can be represented by one symbol. Indeed given its finite list of nonzero local invariants, choose $x\in k^\times$ by weak approximation with valuation one at those places. By local nondegeneracy one can choose local $y_v$ realizing all of the required pairings against $x$. Include primes over $n$ and the support of $x$ in $S$, using trivial $y_v$ where no value is required. The sum of pairings is zero. The idèle argument of Section 4, now just with the extension $k(\sqrt[n]{x})$, gives a global $y$ with those pairings and no others. At its auxiliary prime $x$ is a local power. The zero element also has a single-symbol representation.

Thus quantification over the ring can be replaced by quantification over a scalar in $R$, one element of $V$ and a pair of elements of $V$ for degree two. No uniqueness of representatives is required. Ring terms expand using bilinearity and the vanishing of higher products. Equality in degree zero is finite, in degree one it is coefficient equality in the free basis, and in degree two it says a sum of pairings vanishes at every place. The latter is a finite table test at the individually recorded places and requires zero count for each failing exceptional type. Ordinary types always pass. This completes the positive direction.

## 6. A real place interprets arithmetic without named parameters

The hypothesis on roots of unity now forces $n=2$. The ring is commutative of characteristic two. For each real embedding send a degree-one symbol $\{x\}$ to $t$ if $x$ is negative and to zero otherwise, in $\mathbb F_2[t]$. These are ring maps by the Steinberg relation, since $x$ and $1-x$ cannot both be negative. The joint image in the product over the real embeddings consists of all polynomial tuples with the same constant term. Indeed weak approximation supplies degree-one generators supported on individual coordinates.

The kernel is the ideal generated by symbols of totally positive elements. To see this, modulo that ideal the degree-one space is precisely the space of sign vectors. Distinct coordinate generators have product zero, since weak approximation gives an $x$ negative at the first embedding, greater than one at the second, and strictly between zero and one at the others. Apply the Steinberg relation to $x,1-x$. The remaining pure powers and the unit are independent in the displayed image.

Every element of that kernel has fourth power zero. For a totally positive $x$, Hasse–Minkowski applied to the sum of four squares representing $x$ gives $x=A+B$ with $A,B$ sums of two squares. Indeed the augmented five-dimensional form is locally isotropic everywhere, and a real place precludes a nonzero rational isotropic vector with last coordinate zero. For a nonzero sum $A$ of two squares, $\{-1,A\}=0$ by the Steinberg relation after division by a nonzero square. If neither summand vanishes, multiply $\{A/x,B/x\}=0$ by $\{-1\}$ to obtain $\{-1,x,x\}=0$. If a summand vanishes the same conclusion is immediate. Since $\{x,x\}=\{-1,x\}$, the cube of $\{x\}$ vanishes. Frobenius additivity now gives the fourth-power assertion on the ideal. Conversely the product of polynomial rings is reduced. Hence the joint kernel is definable by $z^4=0$.

In the definable quotient choose any nonzero element with annihilator maximal among annihilators of nonzero elements. This is a first-order condition by inclusion. Such elements are exactly those supported on a single coordinate, since a coordinate multiple of $t$ exists on each axis. The quotient by its annihilator is $\mathbb F_2[t]$. All these choices give the same theory.

For completeness, this polynomial ring interprets arithmetic. Choose any irreducible $p$. The nonzero elements all of whose irreducible divisors equal $p$ are precisely $p^a$ for $a\ge0$, because the only unit is one. Multiplication represents addition. The test $p^a-1\mid p^b-1$ represents divisibility of exponents by Euclidean division, including $a=0$ with the convention $0\mid b$ only for $b=0$. Least common multiples are definable from divisibility. Since $\operatorname{lcm}(a,a+1)=a^2+a$, squares are definable, and the identity $(a+b)^2=a^2+b^2+2ab$ defines multiplication. Both choices of parameters can be quantified since every allowed choice works. Undecidability of true arithmetic proves the negative direction.
