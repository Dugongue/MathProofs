# Quadratic denominators with a radical

Addendum to *Deciding infinitely many local conditions outside a quadric*, *Prescribing the ideal class of a projective solution*, and *Simultaneous local tests on products of quadric complements*. Informal proof pending independent verification.

**Claim.** In the first two notes one can replace nondegeneracy of the quadratic form by rank at least three, provided its nonsingular quotient is isotropic at the omitted place. This also applies to the bilinear systems consequence with the corresponding rank requirement on the polynomial gcd. In the simultaneous result one can replace each nonsingular form in at least four variables by a form of rank at least four under the same common-place hypothesis. A rank-three form with a radical counts as a ternary factor for the extension requiring spanning parity vectors.

## 1. Geometry and approximation

Take a fixed linear change over the number field, writing the form on coordinates $(y,z)$ as $q_0(y)$ with $q_0$ nonsingular of rank $r$. Enlarge the exceptional set to include every prime where this change or its inverse is nonintegral. At these finitely many places impose all original conditions, including any content condition, in the original coordinates.

For $d\ne0$ the affine level is

$$
X_d=\{q_0(y)=d\}\times\mathbb A^{\dim z}.
$$

Its projection to the complement of the projective quadric is still finite étale of degree two. On a chart this is adjoining a square root of a unit. Hence the preimage of a closed exceptional set of codimension at least two has codimension at least two. At almost all finite places the point count on a unit level is the nonsingular affine level count multiplied by $|\kappa_v|^{\dim z}$. The earlier finite-field avoidance argument therefore applies without change.

For $r\ge4$ use [Cao, Huang and Zhang, Theorem 1.2](https://arxiv.org/pdf/2509.23320) for the first factor. For $r=3$ use the spin orbit argument for $q_0$ and replace the orbit map by its product with the identity of the affine factor. This new map is smooth, so the inverse image of the excluded set still has codimension at least two. The spin group is an affine norm-one quadric in four variables and hence satisfies the same purity theorem at the omitted isotropic place.

In both cases use [Cao, Liang and Xu, Proposition 4.7](https://arxiv.org/pdf/1701.07259) to take the product with affine space. Each affine line has strong approximation off the chosen single place by additive strong approximation. There is no nonempty closed subset of codimension two on a line. Thus the product result applies repeatedly, also when taking products of multiple levels. All uses here have adelic points by the preceding local tests.

## 2. The two normalizations

At rank three the content of a full vector is governed by the minimum valuation of **all** coordinates. Its spinor sign instead depends on the first block $y$. These minima need not coincide.

For the substitution argument in a Laurent series field, write $w=(y,z)$, $q_0(y)=d$ and $f=\nu(d)$. Apply $t\mapsto b^2t$ for a nonsquare residue element $b$, followed by the common scalar $c$ restoring the level, with $\bar c=b^{-f}$. Both minima are unchanged, since the substitution preserves all valuations and $c$ is a unit. With $a=\min_j\nu(y_j)$, the reductions of the **first blocks** after division by $t^a$ differ by $b^{2a-f}$. Thus when $f$ is odd their ratio is nonsquare. The first blocks then have common primitive norm of valuation $f-2a$, positive and odd. The two-reflection calculation gives opposite spinor signs. Both full vectors still meet the same projective formula and have exactly the same coordinate content. For $f$ even the denominators of the first blocks after unit-level rescaling have equal valuation, so their signs coincide by the unramified sign calculation.

All the properties just used, including equality of each minimum and the existence of a common scaling to make the first blocks primitive, are first-order. They therefore transfer after effective finite exclusions. This gives the simultaneous sign changes and the fixed-valuation substitution used for the ray class argument.

At almost all finite places where a unit level is imposed, the first block of an integral vector is automatically primitive. The baseline positive-sign assertion relative to an integral reference vector for $q_0=d$ follows from the original proof. At the finitely many other places compute admissible signs on the first block, and content contributions on the full vector. No other change to the decision tests is needed.


---

# Simultaneous local tests on products of quadric complements

Research note. Informal proof pending independent review. The local tests here may couple all coordinates, including at primes dividing several quadratic values. Pairwise quadratic reciprocity leaves a finite-dimensional alternating-form test for these interactions.

## 1. A squareclass problem

Let $k$ be a number field, let $m\ge1$, and put $V=\mathbb F_2^m$. At each place $v$ prescribe a subset

$$
B_v\subset(k_v^\times/k_v^{\times2})^m.
$$

Outside finitely many places the inverse image of $B_v$ in $(k_v^\times)^m$ must be given by a single first-order valued-field formula with constants in $k$, without a distinguished uniformizer. At the remaining places give the sets explicitly or by locally decidable formulas. Suppose that at almost every finite place all tuples of **unit** squareclasses belong to $B_v$.

**Theorem 1.** It is decidable whether there are $d_1,\ldots,d_m\in k^\times$ whose local classes belong to $B_v$ for every place. When the answer is positive, a solution exists with boundedly many primes of odd valuation outside an effectively determined finite set. The bound concerns the count of primes, with no assertion on their sizes.

### Prime data

We use two facts about the logic of local fields, explained in §§1–2 of *Deciding infinitely many local conditions outside a quadric* and §1 of *Prescribing the ideal class of a projective solution*.

* The truth set of a fixed local sentence with constants in $k$ is given by a computable union of Frobenius classes in a finite Galois extension, outside a computable finite set. Denef–Pas elimination reduces it to a residue-field formula with the reduced constants. Kiefe elimination then gives a Boolean combination of polynomial root tests, which are Frobenius conditions. One can enumerate proposed root tests and check agreement almost everywhere using Ax's theorem on finite fields and effective Ax–Kochen–Ershov reduction. To treat named constants over $k$, interpret the factors of $k\otimes\mathbb Q_p$ by primitive idempotents in an integral basis. See [Derakhshan, §§3.2 and 6.2](https://arxiv.org/pdf/2007.09237).
* At almost all finite places the following symmetry holds. Choose a uniformizer $\pi$ for describing the squareclasses. Record a tuple by its valuation parity $p\in V$ and the nonsquare bits $s\in V$ of its unit parts, with $0$ for square and $1$ for nonsquare. If $(p,s)$ is accepted, then so is $(p,s+p)$. In $\kappa_v((t))$ the automorphism $t\mapsto at$ for a nonsquare constant $a$ preserves all named constants and gives exactly this change for uniformizer $t$. The implication is a sentence, quantifying over a common uniformizer. Changing the uniformizer merely shifts the vector by $p$ or zero. Transfer and the effective exception test give the assertion over $k_v$.

At good places we can therefore label allowed nonunit types by a nonzero $p\in V$ and $s\in V/\langle p\rangle$. The test for a given type is first-order, for instance by quantifying a uniformizer. Compute its Frobenius data for every type.

Choose a finite set $S$ containing infinity, the dyadic places, all exceptional and ramified places above, and enough primes to make the $S$-ideal class group trivial. The last enlargement is effective by ideal class group computation. Let

$$
T=\prod_{v\in S}k_v^\times/k_v^{\times2},\qquad
H(\alpha,\beta)=\sum_{v\in S}[\alpha_v,\beta_v]_v,
$$

where brackets denote the Hilbert symbol as a bit. Let $E$ be the finite group of $S$-units modulo squares of $S$-units. We write $[\cdot]_S$ for a tuple of local squareclasses at $S$.

For each prime $v\notin S$ choose $a_v\in k^\times$ generating its prime ideal in the $S$-integer ring. Thus $\nu_w(a_v)=\mathbf1_{w=v}$ outside $S$. The possible values $\alpha=[a_v]_S$ form a coset of the image of $E$ in $T$. These possible values are Frobenius conditions with no new exceptional primes outside $S$. Indeed in the finite idèle quotient

$$
C=J_k/\left(k^\times J_k^2\prod_{v\notin S}\mathcal O_v^\times\right)
$$

the class of a uniformizer at $v$ must equal the image of $\alpha$. Conversely such equality gives a principal element with the desired parities and $S$-classes. Divide by a square to achieve the exact outside valuations, using triviality of the $S$-ideal class group. The characters of $C$ are exactly the quadratic characters unramified outside $S$, represented by $E$ since the $S$-class group is trivial. This makes the test effective by local Hilbert symbols and adjoining the square roots of a basis of $E$.

An available label is a triple $(p,s,\alpha)$ for which the allowed local type and the specified generator class can occur together. Compute these labels by taking a common Galois field $F$ for the Frobenius data and the square roots of $E$. Every label occurs infinitely often by Chebotarev. All primes outside $S$ are unramified in $F$.

### Pairwise interactions

Every global tuple, modulo global squares, has the form

$$
d_i=b_i\prod_{j=1}^N a_{v_j}^{p_{ji}},\qquad b_i\in E,
\tag{1}
$$

for distinct primes $v_j\notin S$ and nonzero vectors $p_j=(p_{ji})_{i=1}^m$. Indeed the outside valuations left after removing these prime factors are even and the $S$-ideal class group is trivial. We choose representatives of the $b_i$ among $S$-units.

Choose a label $(p_j,s_j,\alpha_j)$ for each prime and a representative of $s_j$ in $V$. At $S$ the required test is just that the local components of $[b_i]_S\prod_j\alpha_j^{p_{ji}}$ form allowed tuples. Define

$$
z_j=s_j+\left(H(\alpha_j,[b_i]_S)\right)_{i=1}^m\in V.
$$

At $v_j$ use $a_{v_j}$ as the uniformizer. For $j\ne l$ write $L_{jl}$ for the nonsquare bit of $a_{v_l}$ at $v_j$. Reciprocity applied to $a_{v_j}$ and $b_i$ gives the term $H(\alpha_j,[b_i]_S)$, since the only potentially nontrivial symbol outside $S$ is at $v_j$. Reciprocity for two prime generators gives

$$
L_{jl}+L_{lj}=H(\alpha_j,\alpha_l).
\tag{2}
$$

Hence the remaining local conditions are exactly

$$
z_j+\sum_{l\ne j}L_{jl}p_l\in\langle p_j\rangle.
\tag{3}
$$

Every prescribed system of bits satisfying (2) can actually be realized for the chosen labels. Inductively choose the next prime $v_j$ in its Frobenius class in $F$, prescribing $L_{jl}$ for $l<j$ by its action on $\sqrt{a_{v_l}}$. Those quadratic extensions are independent over $F$, since any nonempty product of previous generators has odd valuation at one of the previous primes unramified in $F$. Chebotarev permits all the choices simultaneously, avoiding the previously used primes. Then choose $a_{v_j}$ with class $\alpha_j$. Equation (2) forces the reverse bits. This proves the claim.

### A bounded list of primes suffices

Order occurrences by label. Choose a particular solution $L^0$ of (2) by setting $L^0_{jl}=0$ for $j<l$ and $L^0_{jl}=H(\alpha_j,\alpha_l)$ for $j>l$. Set

$$
t_j=z_j+\sum_{l<j}H(\alpha_j,\alpha_l)p_l,\qquad
P=\operatorname{span}\{p_j\}\subset V.
$$

**Lemma.** Equations (2)–(3) are soluble precisely when

$$
z_j\in P\quad\text{for all }j,\qquad
\sum_j p_j\wedge t_j=0\quad\text{in }\bigwedge^2P.
\tag{4}
$$

**Proof.** The general solution of (2) differs from $L^0$ by a symmetric array off the diagonal. The freedom in (3) supplies arbitrary diagonal entries. Thus we ask for a symmetric matrix $A$ over $\mathbb F_2$ satisfying $A B=T_0$, where $B$ has rows $p_j$ and $T_0$ has rows $t_j$ in a basis of $P$. First these rows must lie in $P$, equivalent to the first condition. The matrix $B$ has full column rank. A symmetric extension exists exactly when $B^t T_0$ is symmetric. Necessity is immediate. For sufficiency prescribe the values of the symmetric bilinear form on the columns of $B$ against all standard vectors by $T_0$, extend the columns to a basis, and choose the remaining symmetric block arbitrarily. Symmetry of $B^t T_0$ is precisely the wedge condition, including in characteristic two. $\square$

Condition (4), the test at $S$, and the span $P$ depend only on which labels occur and the parity of their multiplicities. Indeed within one label the cross term in the wedge expansion contains $p\wedge p=0$. Between distinct labels the coefficient is their multiplicity product modulo two, since equal labels were grouped. Likewise the $S$-test uses only parities. Replace every positive multiplicity by one if odd and two if even. All tests are unchanged.

It now suffices to enumerate $b_i\in E$ and zero, one or two copies of each available label, allowing the empty list. Apply the finite tests at $S$ and (4). The realization argument supplies (1) for an accepted choice. At the other places all classes are units, hence allowed. This proves Theorem 1.

## 2. Simultaneous projective local conditions

For $1\le i\le m$ let $q_i$ be a nondegenerate form in $n_i+1$ variables, $n_i\ge3$. Suppose all are isotropic at the same place $v_0$. Put

$$
W=\prod_i(\mathbb P^{n_i}\setminus\{q_i=0\}).
$$

Let $A_v\subset W(k_v)$ be open, with the same uniform definability as in Theorem 1 outside a finite set. At individual exceptional places use first-order valued-field formulas over $k$ or semialgebraic archimedean conditions. Take $A_{v_0}=W(k_{v_0})$. Suppose that outside a finite set all tuples of primitive integral representatives with unit quadratic values and reductions avoiding a fixed closed $Z\subset W$ of codimension at least two are allowed.

**Theorem 2.** Existence of a point of $W(k)$ belonging to $A_v$ for every $v$ is decidable. Whenever a point exists, such points are Zariski dense. The sets $A_v$ may impose joint conditions of arbitrary logical complexity subject to the hypotheses.

**Proof.** Let $B_v$ be the tuples of quadratic squareclasses attained on $A_v$. This is uniformly definable by existential quantification. At all sufficiently large good places every tuple of unit squareclasses is attained. Indeed lift from a product of smooth nonzero affine levels over the residue field. The product has order $|\kappa_v|^{\sum_i n_i}$ points uniformly in the unit levels, whereas the inverse image of $Z$ removes $O(|\kappa_v|^{\sum_i n_i-2})$ points by the finite maps to the projective complements and uniform degree bounds. The exceptional primes can be listed as in Theorem 1.

Use Theorem 1 to obtain global levels $d_i$. A necessary test has thereby been passed. It is also sufficient. On

$$
X=\prod_i\{q_i=d_i\}
$$

the pullback of $Z$ has codimension at least two by the finite étale map to $W$. At the finitely many exceptional places and the primes where some $d_i$ is not a unit, take local lifts over the prescribed opens and perturb off the pullback of $Z$. At remaining places take integral points avoiding that pullback modulo the prime as above. Each factor has arithmetic purity of strong approximation off $v_0$ by [Cao, Huang and Zhang, Theorem 1.2](https://arxiv.org/pdf/2509.23320). Their product does too by [Cao, Liang and Xu, Proposition 4.7](https://arxiv.org/pdf/1701.07259). Thus a global lift can be found by strong approximation. Shrinking one local open off any further proper closed subset proves density. $\square$

In particular over $\mathbb Q$ the result applies to primitive integral vectors in disjoint blocks of at least four coordinates, with an indefinite nonsingular quadratic form in each block. At almost all primes one may require any finite family of valuation comparisons between products of the quadratic forms and multihomogeneous integer polynomials, provided the comparisons hold for unit quadratic values off the prescribed codimension-two set. This includes divisibility of multihomogeneous forms by products of arbitrary powers of the $q_i$. For example the three products $q_1q_2$, $q_2q_3$ and $q_3q_1$ can be required to divide three independently chosen forms involving all three blocks.

## 3. A ternary extension under an independence condition

Suppose some factors are ternary, and retain all hypotheses of Theorem 2 except the corresponding lower dimension bound. Let $I$ index the ternary factors. There is a decision procedure for solutions whose parity vectors $p_j$ outside the computed set $S$ project to a spanning set of $\mathbb F_2^I$.

Indeed impose this span condition in the finite test of Theorem 1. At a selected prime, simultaneously apply the Laurent-series substitution $t\mapsto b^2t$ with $b$ nonsquare to all the chosen local lifts, rescaling each lift to restore its original quadratic value. In each block the normalized reductions differ by $b^{2n-f}$ with $n$ the minimum coordinate valuation of the lift and $f$ the valuation of the prescribed level. The minimum valuation is preserved. This simultaneous implication is first-order and transfers outside a computable exceptional set, included in $S$ before running the test. At a ternary block with odd $f$ the spinor sign flips by the two-reflection calculation in §2 of *Deciding infinitely many local conditions outside a quadric*. With even $f$ it stays fixed. To see the latter, rescale the level locally to a unit. For a nonsquare unramified discriminant the sign relative to a unit integral reference depends only on the parity of the denominator valuation, by the hyperbolic-partner reflection calculation in *The even-boundary criterion for arbitrary conics*. For a split discriminant the sign is trivial.

Thus one can flip exactly the sign vector $p_j|_I$ at each chosen prime. The span hypothesis allows all reciprocity products to be made positive simultaneously. Lift the selected local spin orbits through their rational spin base points as in the companion notes. On the product of spin groups and the higher-dimensional affine levels, arithmetic purity follows by the same two cited results, since each spin group is a norm-one quadric in four variables. This proves the assertion. For dependent parity vectors the simultaneous sign adjustment is not established here.


## Local sign calculation for the even case

At all good finite places where $d$ is a unit and $x_0$ is integral, the following computation applies, with $x_0$ the reference point and $\delta=-d\det(q)$. To see this without coordinates, take an integral primitive representative $u$ of a line lifting to $X_d$ with $v(q(u))=2m$. If $m=0$, a rotation between integral unit-norm vectors has a representative with unit spinor norm by the sum-or-difference reflection argument. If $m>0$, take an integral vector $y$ of norm $d$ pairing nontrivially modulo the prime with $\bar u$. In the hyperbolic plane through $\bar u$, add a multiple of $\bar u$ to its partner to get the desired norm and then lift by smoothness. The lift $w$ of the line of $u$ has minimum coordinate valuation $-m$, so $q(y+w)$ has valuation $-m$. Reflections first in $y$ and then in $y+w$ carry $y$ to $w$ with spinor norm of valuation $-m$. The sign is therefore $(-1)^m$ if $\delta$ is nonsquare locally and $+1$ otherwise.



# Supporting proofs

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
