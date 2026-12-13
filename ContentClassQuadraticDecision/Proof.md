# Prescribing the ideal class of a projective solution

Companion to *Deciding infinitely many local conditions outside a quadric*. Informal proof pending independent audit. The purpose of the ideal class constraint is to recover actual integral vectors over rings with nontrivial class group.

## The result

Use the setup of the companion note. For $P=[x_0:\dots:x_n]\in\mathbb P^n(k)$ let

$$
\mathfrak c(P)=[\mathcal O_k x_0+\dots+\mathcal O_k x_n]\in\operatorname{Cl}(k).
$$

Scalar multiplication of the vector changes the ideal by a principal factor.

**Theorem.** Choose a single place $v_0$ of isotropy of $q$, and omit approximation there. Let $S_0$ be any finite set containing $v_0$ and all archimedean places. In the projective decision problem one can prescribe the image of $\mathfrak c(P)$ in $\operatorname{Cl}(\mathcal O_{k,S_0})$. In particular this includes the ordinary ideal class when $v_0$ is archimedean and $S_0$ consists of the archimedean places. At $v_0$ require only $q\ne0$ and, at a real place, an optional sign. Elsewhere allow finitely many extra local open conditions, including semialgebraic archimedean ones over $k$. A positive answer still gives Zariski density.

The unmodified algorithm detects a global squareclass. This alone does not control the ideal class of the vector, because replacing a local primitive vector by an affine lift to $q=d$ changes its valuation. We keep track of the lost information in a finite ray class quotient. The central issue is handling unit squareclasses at primes with **even** positive quadratic valuation while the global level is still unknown.

## 1. Two preliminaries

**Local prime sets.** For each of finitely many fixed first-order valued-field sentences with constants in $k$, the set of finite places satisfying it is given, outside effectively finitely many places, by a computable union of Frobenius classes in a finite Galois extension of $k$.

Here are details of the effectivity. Treat the constants as variables. Denef–Pas elimination of valued-field quantifiers applies in equicharacteristic zero and hence by compactness in sufficiently large residue characteristic. Every nonzero value of a fixed polynomial on the chosen constants is a unit almost everywhere, so its angular component is its reduction. Zero terms are known separately. The value group is the ordinary integer group at all these places. Thus we are left with a residue-field formula in reductions of the constants. Kiefe's elimination for pseudofinite fields in the language with polynomial solvability predicates makes this a Boolean combination of single-variable root tests. Compactness gives the same equivalence in sufficiently large finite fields. See [Derakhshan, §§3.2.3–3.2.4](https://arxiv.org/pdf/2007.09237). Each root test reduces to a Frobenius fixed-point condition outside finitely many primes by taking the splitting field of the squarefree part.

No effective compactness bound is required. Enumerate candidate Boolean combinations of root tests over $k$ and use the integral-basis interpretation and Ax procedure in §1 of the companion note to test equivalence outside a finite set and list the exceptions. The preceding argument guarantees termination.

**Approximation off one place.** For $q$ in at least four variables use [Cao, Huang and Zhang, Theorem 1.2](https://arxiv.org/pdf/2509.23320) directly on $q=d$. For a ternary $q$, the spin group is itself the norm-one quadric of the even Clifford quaternion algebra. Its defining form in four variables is isotropic at any place where $q$ is isotropic, since the quaternion algebra then splits. Apply the same theorem to the spin group, removing the inverse image of the forbidden codimension-two subset. The orbit argument of §4 of the companion note therefore works off the single place $v_0$. At that place choose any allowed lift for computing the product of signs. No approximation there is needed. For a real sign condition the chosen global $d$ retains the sign.

We prove the ordinary ideal class assertion. For the $S_0$-class variant enumerate the finitely many ordinary ideal classes above the desired one. Choose a nonzero fractional ideal $I$ representing the desired ordinary class. A projective solution has this class exactly when it has a vector representative of content ideal **equal** to $I$.

## 2. Fixed local prime data

Let $h$ be the exponent of the ordinary ideal class group and $M=2h$. For each good finite place $v$, with normalized additive valuation $\nu_v$, write $u$ for a primitive integral vector with line in $A_v$. Put $e=\nu_v(q(u))$. Compute the prime sets for the following finitely many tests by §1, using the uniform formula.

* For odd $j\bmod M$, some such $u$ has $e>0$ and $e\equiv j\bmod M$.
* For even $j\bmod M$ and a bit $\eta$, some such $u$ has $e>0$, $e\equiv j\bmod M$, and $q(u)$ is square locally if and only if $\eta=1$.

At primes of the first kind, for any particular attainable $e$ of that residue, one may prescribe the unit squareclass of $q(u)$ and still obtain the two primitive reductions differing by a nonsquare after normalization to a common value. Indeed the substitution proof in §2 of the companion note preserves the exact valuation of $q(u)$ on the primitive vector. The stronger statement transfers as a single sentence by quantifying over the original vector and all target values of the same valuation. The normalizing scalars are then units.

Choose a finite set $S$ of all archimedean places, $v_0$, the support of $I$, the primes over $2$, all exceptions above, and all bad places needed for the baseline integral avoidance argument of the companion note. The factor $M$ was chosen **before** this enlargement.

## 3. The ray quotient

Write $J$ for the idèle group. Define

$$
R=J\bigg/\left(
k^\times
\prod_{v\text{ real}}\mathbb R_{>0}
\prod_{v\text{ complex}}\mathbb C^\times
\prod_{v\in S_f}\mathcal O_v^{\times2}
\prod_{v\notin S}\mathcal O_v^\times
\right).
$$

Here $S_f$ is the finite-place part of $S$ and $\mathcal O_v^{\times2}$ denotes squares of units. This is a computable finite ray class quotient. Indeed local unit squares contain a computable principal congruence subgroup, so one can quotient an ordinary narrow ray class group by their images. Its exponent divides $M$, since the map to the ordinary ideal class group has kernel a quotient of a product of unit squareclass and real sign groups. Write $r_v$ for the class of a local uniformizer at $v\notin S$.

Use the class field of $R$, together with the fixed Galois extensions from §2, to determine which pairs of a prime test and a ray class $r_v$ occur outside $S$. At these places all involved extensions are unramified. Each type that occurs does so infinitely often by Chebotarev. These operations are effective by class field theory. To see that explicit ray class field construction is dispensable, enumerate finite abelian extensions until one finds the required class field. Test local norm containment of the defining unit groups and real components of the quotient, and equality of the degree to $|R|$. These tests are finite, using local reciprocity at ramified places and at $S$. They certify equality by Artin reciprocity. Identify the Artin map on $R$ by enumerating primes outside $S$ until their classes generate $R$ and computing their Frobenius actions.

At a finite $v\in S$ consider all local vectors $x$ with $\min_i\nu_v(x_i)=\nu_v(I)$ and allowed projective line. Compute the possible images in $R$ of the idèle supported there with component $q(x)$. This takes finitely many first-order tests, recording valuation modulo $M$ and unit squareclass relative to a fixed uniformizer. At infinity record possible signs. For any chosen images fix actual local witnesses in the existence argument, with quadratic values $c_v$.

## 4. An odd valuation outside $S$

The decision test in this case is the following finite group problem. For each allowed type in §3 with residue $j$ and ray class $r$, permit the factor $r^j$. Use arbitrary finite products of these factors with **at least one odd type**, and multiply by a choice of the local images at $S$. Test whether the identity can occur. A reachability calculation in $R$ with one extra Boolean coordinate suffices. Repeated types are allowed since each occurs infinitely.

Necessity follows by choosing a global vector of content $I$ and taking the idèle of its quadratic value. We prove sufficiency carefully.

Choose distinct actual primes for the indicated occurrences. For each choose a positive attainable exponent $e$ of its type. In the even case keep the indicated bit as well. Because the ray product is trivial, there is $d_0\in k^\times$ whose valuations outside $S$ are precisely these exponents and zero elsewhere, whose components at finite $v\in S$ differ from $c_v$ by squares of units, and whose real signs are as prescribed.

At the odd primes the stronger substitution lemma in §2 gives primitive vectors of value exactly $d_0$ and either local spinor sign in dimension two. At the even primes the prescribed bit might disagree with the local class of $d_0$. We now replace those primes while preserving the global squareclass of $d_0$.

Let $F/k$ be the compositum of the fixed Galois fields used in §3, including the class field of $R$. At a chosen odd prime $F$ is unramified but $k(\sqrt{d_0})$ is ramified. Hence this quadratic extension is linearly disjoint from $F$. For each even occurrence at $v$, choose a new prime $v'$ distinct from all previously used primes, with the same Frobenius class in $F$ and the prescribed splitting bit in $k(\sqrt{d_0})$. Chebotarev gives infinitely many choices. Choose an attainable exponent $e'$ at $v'$ for the same type. We have $r_{v'}=r_v$ and $e'\equiv e\bmod 2h$.

To replace the exponents $(e,0)$ by $(0,e')$ while changing the global value only by a square of an element that is a unit at $S_f$, use the fractional ideal

$$
\mathfrak p_{v'}^{e'/2}\mathfrak p_v^{-e/2}.
$$

It is principal. Indeed the two primes have the same ordinary ideal class and $(e'-e)/2$ is divisible by $h$. A generator is a unit at $S_f$. Multiply $d_0$ by its square, and repeat this for all even occurrences. Call the result $d$. The local unit-square conditions at $S$ persist, and the quadratic extension is unchanged. At each new even prime the value of the primitive witness has the same valuation and squareclass as $d$, so a unit scaling gives value exactly $d$. At each odd prime unit scaling again preserves both spinor choices.

At all other finite places outside $S$, $d$ is a unit. Use integral avoidance of $Z$ on the affine level. At $S$ scale the witnesses by units at finite places, preserving the specified local content. We have obtained everywhere local points satisfying the desired open conditions. For ternary $q$ correct the product of signs at one odd prime, and apply §1. For higher dimensions apply affine approximation directly.

There is one qualification if $v_0$ is finite. The approximation procedure does not control its coordinate content by closeness alone. This case is handled in §6 below. When $v_0$ is archimedean the rational vector already has content $I$ and this completes the odd case.

## 5. All valuations outside $S$ even

Enumerate the finite set $k(S,2)$ of possible global squareclasses of the quadratic value as in the companion note. Choose a representative $d$ for each, and check local feasibility of the lifts to $X_d$ at $S$, without imposing an exact content ideal. At other places feasibility follows by rescaling the baseline unit-level vectors. In the ternary case find a rational reference point on $X_d$ and use the signs of §4 of the companion note.

For a local vector $w\in X_d(k_v)$ record its contribution

$$
\left([\mathfrak p_v]^{\min_i\nu_v(w_i)},\ \epsilon_v(w)\right)
\ \in\ \operatorname{Cl}(k)\times\{1,-1\}.
$$

At infinity the class coordinate is trivial, and in higher dimensions the sign coordinate is trivial. At every finite place the exponent modulo $h$ and the sign are first-order tests with constants in $k$. The ordinary ideal class is a Frobenius datum in the Hilbert class field.

Enlarge $S$ temporarily to $T$ including all places where $d$ is not a unit or the reference point is nonintegral, and all exceptions to the finitely many Frobenius tests for these contributions. At $T$ compute all possible local contributions individually. Outside $T$ determine the possible contribution types using §1 and the Hilbert class field. Each occurs infinitely often, and the identity is possible at each of these primes by baseline avoidance. Thus all possible finite products form a computable subgroup. Multiply it by the local choices at $T$ and ask for the desired class and positive total sign.

Necessity follows by scaling a global representative to value $d$. Sufficiency follows by using distinct primes realizing the required contributions, prescribing their open conditions, and imposing baseline integral avoidance at all remaining places outside $T$. Apply §1. This gives the asserted ordinary ideal class when $v_0$ is archimedean.

## 6. The omitted finite place

If $v_0$ is finite, the preceding proof directly gives the class in $\operatorname{Cl}(\mathcal O_k[1/\mathfrak p_{v_0}])$, meaning the class group after allowing denominators at $v_0$. In the odd case the resulting vector has exactly the prescribed content at every other place. In the even case use this quotient of the class group in the product test. In the odd case one must allow all possible ordinary classes above the desired quotient class when choosing $I$ for the necessity direction.

For clarity, **the theorem at a finite omitted place is asserted only for class groups in which that place is inverted**. Prescribing the ordinary class in that case would require further control on the valuation at the omitted place. There is no such restriction when $v_0$ is archimedean.

## 7. Bilinear systems over rings of integers

Let $R=\mathcal O_{k,S_0}$, where $S_0$ contains the archimedean places. For $m=n+1\ge3$ consider the system

$$
\left(\sum_{i=1}^m x_i A_i\right)y=c,\qquad x\in R^m,\quad y\in R^N,\quad c\ne0.
$$

Suppose the pencil and its augmentation by $c$ have the same generic rank $\rho>0$. Factor the gcd over $k$ of all $\rho$-minors of both matrices out of the lists. Suppose the polynomial gcd of the remaining pencil minors is a nonsingular quadratic form $q$ up to a scalar, isotropic at some place of $S_0$. Then existence on the rank-$\rho$ locus is decidable.

Indeed the content of any solution vector divides the ideal generated by the entries of $c$. Enumerate the finitely many such integral ideals $I_0$ of $R$. Prescribe the class of $I_0$ in $\operatorname{Cl}(R)$. At each finite $v\notin S_0$ impose local solvability using a representative of coordinate minimum valuation $\nu_v(I_0)$. Multiplication of this representative by a unit can be absorbed into $y$. Use the maximal-minor valuation test over a discrete valuation ring, cancelling the common polynomial factor before imposing it. More precisely, require that at least one cancelled pencil minor be nonzero and that the minimum valuation of the cancelled pencil minors be at most that of each cancelled augmented minor. This is an open condition and agrees with local solvability wherever the original pencil has rank $\rho$. At zeros of the common factor the cancelled test is just an auxiliary local open condition. Exclude the original rank-drop locus separately as a global proper closed subset by the density assertion. Outside finitely many places the content is locally trivial and the conditions are automatic for primitive vectors of unit quadratic value avoiding the common zero set of the pencil minors divided by both gcds. That zero set has codimension at least two. Include all places of bad reduction among the finite exceptions.

By the theorem a projective solution of the required class can be found if one exists. Rescale globally to make the coordinate ideal equal to $I_0$. The local image conditions imply the global image condition because membership in a finitely generated submodule over a Dedekind domain can be tested at all maximal ideals, equivalently after their faithfully flat local completions. This proves the assertion. Lower-rank loci are outside this statement.


---

# Supporting proofs

# Deciding infinitely many local conditions outside a quadric

Research note. Informal argument, pending independent audit. This extends the ternary integer divisibility algorithm of *Deciding divisibility by an indefinite ternary quadratic form*. It uses neither a principal ideal hypothesis nor a bound on the degrees of the local tests.

## The input and the conclusion

Let $k$ be a number field, $n\ge2$, and $q$ a nonsingular quadratic form in $n+1$ variables over $k$, isotropic at some archimedean place. Write $Q=\{q=0\}\subset\mathbb P^n$ and let $Z\subset\mathbb P^n$ be a closed subset of codimension at least two. Fix equations and integral models outside finitely many places.

At each finite place $v$ prescribe an open subset $A_v$ of $(\mathbb P^n\setminus Q)(k_v)$. Use a single first-order formula in the language of valued fields with constants in $k$, allowing finitely many explicitly given exceptions with their own formulas. Formulas on projective space may be given on standard charts. The uniform formula has no distinguished local uniformizer.

Assume the following condition at all but finitely many $v$.

> If a primitive integral representative $u$ has $q(u)$ a unit and its reduction avoids $Z$, then $[u]\in A_v$.

Primitive here means that some coordinate is a local unit. This condition and openness are testable, since both are first-order local statements. The condition allows arbitrary further restrictions near $Q$ or $Z$.

**Theorem.** It is decidable, uniformly in these data, whether a rational point of $\mathbb P^n\setminus Q$ lies in $A_v$ at every finite place. One may additionally avoid any proper closed subset defined over $k$ and specify the signs of $q$ at real places. Whenever a solution exists, the set of solutions is Zariski dense.

The natural global variable is a projective point. The statement does not presume that every such point admits a representative generating the unit ideal of the ring of integers.

## 1. Effective local logic over the input field

Use an integral basis of $k$ to express the algebra $k\otimes_{\mathbb Q}\mathbb Q_p$ as $\mathbb Q_p^{\dim_{\mathbb Q}k}$ with known structure constants. Its integral subring $\mathcal O_k\otimes\mathbb Z_p$ is given by the corresponding coordinatewise integrality test. The primitive nonzero idempotents are first-order definable. For such an idempotent $e$ the factor with identity $e$ is a completion $k_v$ above $p$, with valuation ring obtained by projecting the integral subring. Constants from $k$ are represented by their coordinate tuples projected by $e$.

Thus a single first-order sentence over $\mathbb Q_p$ can count, up to any fixed threshold, the places over $p$ meeting a local condition. Finitely many named places can be handled separately, grouping all places above their rational primes. For example, a place over a given prime ideal is selected by requiring the generators of that ideal to belong to the maximal ideal of its factor.

For a uniform condition one can therefore distinguish zero, one, and at least two finite places satisfying it, and list the places when finite. Use the threshold-one test on rational primes, and also threshold two in case there is just one rational prime. This follows from effective Ax–Kochen–Ershov reduction and Ax's decision theorem for finite fields as explained in [Derakhshan, Theorems 3.3, 6.1 and §6.2](https://arxiv.org/pdf/2007.09237). For each fixed rational prime use decidability of $\mathbb Q_p$.

The same interpretation permits equal-characteristic transfer. Outside the discriminant and denominators, the algebra interpreted over $\mathbb F_p((t))$ is the product of $\kappa_v((t))$ for $v\mid p$, with the prescribed constants lying in the finite coefficient fields. Indeed the integral structure constants reduce to those of $\mathcal O_k/p\mathcal O_k$. In particular $t\mapsto at$ for $a\in\kappa_v^\times$ preserves every constant of the interpreted local formula.

## 2. Local freedom at odd valuations

At all but effectively many places $v$ the following implication holds. If some point of $A_v$ has odd valuation of its quadratic value, then for **every** prescribed $d\in k_v^\times$ of odd valuation the affine level $X_d=(q=d)$ has two points over $A_v$ whose representatives after one common primitive normalization differ modulo $v$ by a nonsquare scalar.

For clarity, this is a first-order sentence, including its universal quantifier over $d$. Prove it in the Laurent series factors in §1. Write $\sigma_a(t)=at$. When $v_t(q(u))$ is odd, varying $a$ changes the leading coefficient by $a$ to an odd power. Either unit squareclass can therefore be attained, and rescaling gives $w$ with $q(w)=d$. For a nonsquare $b$ in the coefficient field take $w'=c\sigma_{b^2}(w)$ where

$$
c^2=d/\sigma_{b^2}(d),\qquad \bar c=b^{-v_t(d)}.
$$

Such $c$ exists by Hensel's lemma. After division by $t^{\min_i v_t(w_i)}$ the ratio of the reductions is $b^{2\min_i v_t(w_i)-v_t(d)}$, a nonsquare. The two projective points meet the same formula. Transfer and the exceptional-place computation of §1 give the assertion.

For $n=2$ this also gives both local spinor signs at every such good place. Two primitive vectors of common norm of positive odd valuation with reductions differing by a nonsquare are related by two reflections whose spinor norm is a nonsquare unit. Indeed choose an intermediate integral vector of the same norm reducing to a hyperbolic partner of the first vector, then reflect in the successive differences. Their norms multiply modulo the prime to the nonsquare ratio times a nonzero square. Pairing with $-d\det q$ by the Hilbert symbol gives $-1$.

## 3. Choosing the global level

Choose $S$ containing all archimedean, dyadic, prescribed exceptional and bad places, including the exceptions in §§1–2 and all failures of the hypothesis on $A_v$. Also ensure that at every $v\notin S$ each unit level of $q$ has an integral point whose reduction avoids $Z$. This holds at all sufficiently large good places by the finite-field quadric count and the codimension bound, followed by smooth lifting. The exceptions are computable by §1.

Write $J$ for the idèle group and form the elementary abelian group

$$
C=J\big/\left(k^\times J^2\prod_{v\notin S}\mathcal O_v^\times\right).
$$

By class field theory its characters are indexed by the finite group

$$
k(S,2)=\{a\in k^\times/k^{\times2}: v(a)\text{ even for every finite }v\notin S\}.
$$

In fact a quadratic character outside the dyadic places is unramified exactly when its defining class has even valuation. This group is computable by ordinary number field algorithms. Use the exact sequence from $S$-units modulo squares to $k(S,2)$ to the $2$-torsion of the $S$-ideal class group. For each class of order dividing two, square an ideal representative and choose a generator of its principal square. These generators together with representatives for the units give all the required classes. Consequently idèle classes in $C$ can be stored by their Hilbert symbol values against a finite basis.

For $v\notin S$ let $\gamma_v$ be the class of the idèle uniformizer at $v$. This type is uniformly first-order detectable. For each $a\in k(S,2)$ the symbol $(a,\pi_v)_v$ is positive exactly when $a$ is square locally, since $v(a)$ is even and the residue characteristic is odd. No uniformizer is needed in the test.

Call $v\notin S$ available if some point of $A_v$ has odd valuation of $q$. Determine the count up to two for every type $\gamma_v$ of available place using §1. This computes all products of types of nonempty sets of distinct available places. Multiplicity at most two for each type suffices since every type squares to the identity.

At each $v\in S$ enumerate the local squareclasses attained by $q$ on $A_v$, using the specified signs and real or complex solubility at infinity. For each tuple take an idèle $c$ of those local classes with components $1$ elsewhere. The test for a solution with an odd valuation somewhere outside $S$ is

$$
[c]\prod_{v\in P}\gamma_v=1\quad\text{in }C
$$

for some such tuple and some nonempty finite set $P$ of distinct available places.

Necessity follows from the principal idèle of any global value. For sufficiency, the quotient definition supplies $d\in k^\times$ with the chosen local classes at $S$ and odd valuations outside $S$ precisely at $P$. If needed one can find such $P,d$ by enumeration after the positive test. At $S$ local scaling gives vectors of value $d$. At $P$ use §2. At every other place outside $S$, divide $d$ by the square of a local scalar to obtain a unit level, choose an integral point avoiding $Z$ modulo the prime, and undo the scaling. At almost all places no scaling is needed.

It remains to approximate on $X_d$. The inverse image $Y$ of $Z$ has codimension at least two since $X_d\to\mathbb P^n\setminus Q$ is finite étale. For $n\ge3$ [Cao, Huang and Zhang, Theorem 1.2](https://arxiv.org/pdf/2509.23320) gives arithmetic purity off one isotropic archimedean place. For $n=2$ the criterion in §4 below applies, since one place of $P$ allows either sign. All chosen conditions are open on $X_d$ and all but finitely many require just integral avoidance of $Y$. Any further proper closed subset can be avoided by shrinking one finite local open, since the map is dominant and smooth local opens are Zariski dense.

## 4. Levels of everywhere even valuation outside the exceptional set

If no outside valuation is odd, $d$ belongs to the finite list $k(S,2)$. Check each representative for the required conditions at $S$, including real signs. At $v\notin S$ the same unit-level construction as in §3 supplies local choices. The case $n\ge3$ again follows by arithmetic purity.

For $n=2$ we recall the precise affine level criterion. Find a rational reference point $x$ of $X_d$ by Hasse–Minkowski and enumeration. Let $\Delta=-d\det q$. A point $w\in X_d(k_v)$ has sign $\epsilon_v(w)=(\theta(R),\Delta)_v$ for a rotation taking $x$ to $w$. These signs are first-order conditions using reflections and norm equations. They distinguish local spin orbits because the binary stabilizer has spinor norm group equal to the norms from the quadratic étale algebra of $\Delta$. A family of local points integral and avoiding $Y$ at almost all places can be approximated at finite places with integral avoidance elsewhere if its signs multiply to $+1$. Necessity for rational points follows by reciprocity.

For sufficiency, the exact sequence of quadratic norm residues provides $a\in k^\times$ yielding the selected signs everywhere. At definite real places all signs are positive and $\Delta<0$, forcing $a$ positive there. The reduced norm theorem for the even Clifford quaternion algebra gives a rotation of spinor norm $a$. Rotate the rational reference point by it, placing it in all chosen local spin orbits. A further rational spin translate can avoid $Y$ by Zariski density on the reduced norm-one quadric. The orbit map from the spin group is smooth with one-dimensional fibers. The inverse image of $Y$ has codimension at least two. [Cao and Huang, Theorem 1.7](https://arxiv.org/pdf/1906.06967) applies to the three-dimensional simply connected simple spin group, which is noncompact at some archimedean place. Use local lifts through the orbit map, with identity at almost all places. This proves the criterion. See also [Colliot-Thélène and Xu, §§5–6](https://arxiv.org/abs/0712.1957) for the spinor formalism.

Enlarge $S$ temporarily to $T$ containing the finite places where $d$ is not a unit or $x$ is nonintegral. At $T$ compute the signs possible on local lifts of the required conditions. At each place outside $T$ sign $+1$ is available by integral avoidance, since any two integral vectors of equal unit norm in an odd unimodular lattice are related by a rotation of unit spinor norm. One uses the reflection in their sum or difference of unit norm, together with a unit reflection fixing the target or changing its sign as appropriate. The symbol of a unit with the unit $\Delta$ is trivial.

Use §1 with $d,x,\Delta$ fixed to ask if any place outside $T$ admits a lift over $A_v$ of sign $-1$. This test permits nonintegral lifts as well. One such place suffices if a change of sign is needed. Thus the product test is decidable. This completes the argument.

## A geometric application

Let a smooth $k$-variety contain $(\mathbb P^n\setminus Q)\setminus Z$ as a dense open, with explicit models and open immersion. Integral membership on a finite-type model at almost all places is a uniform valued-field formula, using a finite affine cover. On the given open it satisfies the theorem's hypothesis after spreading out the immersion. The theorem therefore decides existence of integral points **in the given dense open**, with arbitrary finitely many open local restrictions. Boundary strata require separate analysis if they are also allowed as global solutions. In particular the plane case covers pencils $H(x)=tq(x)$ with $t$ integral outside a finite set of places and $q(x)\ne0$, for any second ternary quadratic form $H$. The algorithm still works in cases where the ordinary Brauer–Manin obstruction fails to explain strong approximation.
