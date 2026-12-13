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
