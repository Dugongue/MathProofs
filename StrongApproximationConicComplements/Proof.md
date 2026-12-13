# When an even boundary repairs strong approximation on a split conic complement

Research note. Informal proof, pending independent audit and further checks of priority. The final example over the rationals is self-contained apart from the Brauer group calculation and standard Hilbert reciprocity.

## 1. A criterion

Let $k$ be a number field. Write $q(x,y,z)=xz-y^2$ and $Q=(q=0)$ in $\mathbb P^2$. Let $U$ be a smooth geometrically integral surface containing a dense open $W$ isomorphic to $\mathbb P^2\setminus Q$ with at most finitely many closed points removed. Assume the order of $f=q/L^2$ is even at every prime divisor of $U$, for a nonzero linear form $L$. Write $E$ for any prime divisor in $U\setminus W$ and $K_E$ for the algebraic closure of $k$ in $k(E)$.

At the generic point of $E$ the map to $\mathbb P^2$ is regular by properness. Take local coordinates $F$ representing this map with one coordinate equal to $1$. Write

$$
q(F)=z_E^{2r_E}h_E
$$

where $z_E$ cuts out $E$ and $h_E$ is a unit at its generic point. The integer $r_E\ge0$ and the residue of $h_E$ modulo squares of $k(E)$ are independent of choices. Define a list of divisors

$$
\mathcal E=\{E:r_E\text{ odd and }-\bar h_E\notin k(E)^{\times2}\}.
$$

Let $N$ be the subgroup of $k^\times/k^{\times2}$ represented by nonzero sums of two squares. Equivalently $\delta\in N$ if and only if $(-1,\delta)_v=1$ at every place, by the norm criterion and Hasse–Minkowski. This includes the split case $i\in k$, when $N$ is the whole group.

**Theorem.** The following are equivalent.

1. After any deletion of finitely many closed points of $U$, rational points are dense in the finite-adelic projection of the Brauer–Manin set.
2. The only class in $N$ which becomes a square in every $K_E$ for $E\in\mathcal E$ is the trivial class.

For a nonempty list it suffices to test finitely many quadratic subfields. For an empty list the criterion fails. Indeed there is a prime of odd residue characteristic split in $k(i)$ by Chebotarev, and one can choose $a\in k$ with $a^2+1$ of valuation one there by simple-root lifting and weak approximation.

## 2. The Brauer group and a global squareclass

Modulo constants, $\operatorname{Br}U$ consists exactly of the quaternion classes $(a,f)$ for $a\in k^\times/k^{\times2}$. They extend by purity because every order of $f$ on $U$ is even. Conversely restrict to $W$, filling its missing points by purity. A class on $\mathbb P^2\setminus Q$ can ramify on $\mathbb P^2$ only at $Q$. Its residue is unramified along the smooth conic by the residue complex, hence comes from a character $\chi\in H^1(k,\mathbb Q/\mathbb Z)$ since $Q\simeq\mathbb P^1$. Restrict to a transverse line. Compatibility of residues with transverse restriction and the residue sum on $\mathbb P^1$ give $2\chi=0$. Thus a class $(a,f)$ has this same residue, and subtracting it leaves a class from $\operatorname{Br}\mathbb P^2=\operatorname{Br}k$. The same calculation applies after all finite deletions.

At each place the squareclass of $f$ extends continuously across its zeros and poles on $U$. Locally write $f=g^2h$ with $h$ a unit, using regularity and evenness of its divisor. The class of $h$ is intrinsic. Outside a finite set of primes this local class at an integral point is represented by a unit. This follows by spreading out a finite collection of these trivializations.

Given an adelic point orthogonal to $\operatorname{Br}U$, take an idèle $c$ representing these local classes. For every $a\in k^\times$ one has $\prod_v(a,c_v)_v=1$. Global class field theory gives

$$
c\in k^\times J^2
$$

for the idèle group $J$. Indeed all quadratic idèle class characters vanish there, and the square subgroup of the idèle class group is closed. The latter follows by splitting off the positive real modulus, since the norm-one idèle class group is compact. Choose $d\in k^\times$ representing these local classes simultaneously and put $\delta=-d$. In particular near each prescribed local point we can perturb into $W$ and lift to the affine quadric $X_d=(q=d)$.

## 3. The local sign on the cover

For $X_d$ choose $x_0=(1,0,d)$. The two-dimensional affine quadric approximation test uses the sign

$$
\epsilon_v(w)=(\theta(R),\delta)_v
$$

where $R$ is a rotation taking $x_0$ to $w$, and $\theta$ is the spinor norm. Indeed $-d\det(q)=-d/4$ represents $\delta$. The sign is independent of the rotation by the spinor norm computation for the binary stabilizer. The two lifts of each projective point differ by negation, and

$$
\epsilon_v(-w)/\epsilon_v(w)=(-1,\delta)_v.
\tag{2}
$$

To check this at $x_0$, reflect in $x_0$ and in $(0,1,0)$. The product has spinor norm $-d=\delta$, and $(\delta,\delta)_v=(-1,\delta)_v$. Conjugation gives the general case.

At a finite place of odd residue characteristic with $d$ a unit, let $u$ be a primitive integral representative of the line of $w$, with $q(u)$ of valuation $2m$. Then

$$
\epsilon_v(w)=
\begin{cases}
1 & \delta\text{ locally square},\\
(-1)^m & \delta\text{ locally nonsquare}.
\end{cases}
\tag{3}
$$

In fact, if $m=0$ the integral unit-norm vectors are related by rotations of unit spinor norm, using reflections in their sum or difference. For $m>0$, one of $u_x,u_z$ must be a unit, since otherwise $u_y$ is also divisible by the uniformizer. Interchanging $x,z$ and negating $y$ is a rotation of unit spinor norm. Arrange $v(w_x)=-m$. The product of reflections first in $x_0$ and then in $x_0+w$ has spinor norm

$$
d(2d+w_z+d w_x).
$$

If the two terms of smallest possible valuation cancel, use a different integral reference vector $(a,0,d/a)$, $a$ a unit, with $\bar u_z a+d\bar u_x/a\ne0$. Such a choice exists for residue cardinality greater than three. The reference change has unit spinor norm modulo squares and the displayed expression with $a w_z+d w_x/a$ then has valuation $-m$. This proves (3) for all sufficiently large residue fields, which suffices. For residue cardinality three one may instead choose an integral vector of norm $d$ pairing nontrivially with $\bar u$ by using a hyperbolic partner of $\bar u$ and adding a multiple of $\bar u$ to obtain the desired norm, then lifting smoothly. The same reflection calculation proves (3) there as well.

We use the following form of affine quadric approximation. For finitely many local open conditions on $X_d$, with integral avoidance of finitely many closed points at every other finite place, an adelic choice with sign product $+1$ suffices for a global solution, provided one may omit the archimedean places from the approximation. Indeed the signs are those of a single squareclass $a_0$ under $a\mapsto((a,\delta)_v)_v$ by the exact sequence of quadratic norm residues. Since $q$ is split, rotations of every spinor norm exist over $k$ by reflections in vectors of norms $1,a_0$. Rotate $x_0$ accordingly. Each chosen local point now lifts through the orbit map from $\mathrm{Spin}(q)\simeq\mathrm{SL}_2$, since the spinor norm of the stabilizer is the binary norm group modulo squares. The inverse image of a finite set has codimension two. The rational base point can first be translated off this set by a rational spin element by Zariski density. Apply [Cao and Huang, Theorem 1.4](https://arxiv.org/pdf/1906.06967) to the open spin group, using identity lifts at almost all finite places and local lifts at the rest. Strong approximation off one archimedean place implies the needed result off all archimedean places. For the spinor formalism see [Colliot-Thélène and Xu, §§5–6](https://arxiv.org/abs/0712.1957).

## 4. When an extra prime changes the sign

Shrink the boundary curves to pairwise disjoint smooth opens where the displayed expression for $q(F)$ holds, with $h_E$ a unit. This removes finitely many closed points. In the sufficiency direction we may choose to avoid these points. In the necessity direction we test the asserted approximation property on this very deletion.

Outside a finite set of places, integral points reducing to $W$ have sign $+1$ on $X_d$. For points generically in $W$ reducing onto a boundary curve $E$, (3) gives a negative sign only if

* $\delta$ is nonsquare at that place,
* $r_E$ and the contact order with $E$ are odd, and
* $\bar h_E/d$ is square at the reduction point.

The last condition is necessary to lift to $X_d$. If $\delta$ becomes square in $K_E$, every good residue point of $E$ makes $\delta$ square. If $-\bar h_E$ is square in $k(E)$, shrink away the finite exceptional set of a square root so that $\bar h_E/d$ square forces $\delta$ square. Thus under failure of condition 2 for a class $\delta\ne1$, negative signs are impossible at all sufficiently good places for that class.

Conversely suppose $E\in\mathcal E$ and $\delta$ is nonsquare in $K=K_E$. There are infinitely many good places $v$ of $k$ where $\delta$ remains nonsquare and $E$ has a residue point at which $\bar h_E/d$ is square. To see this, view $E$ on its smooth open as a geometrically integral curve over $K$. Consider the double cover given by adjoining $\sqrt{\bar h_E/d}$. If it is geometrically connected, choose Frobenius in a common finite Galois extension fixing $K$ pointwise and acting nontrivially on $\sqrt\delta$. At each of infinitely many such primes given by Chebotarev, a degree-one prime of $K$ is available, and Lang–Weil supplies a residue point of the cover over the same residue field, after excluding finite exceptions.

If the cover splits geometrically, then $\bar h_E/d=b$ modulo squares in $k(E)$ for a constant $b\in K^\times$. Indeed a nonsplit quadratic extension of $k(E)$ that becomes split over the algebraic closure of $K$ must come from a quadratic constant extension. The classes of $b$ and $\delta$ are different over $K$, since their product represents $-\bar h_E$. Hence there exists a Frobenius element fixing $K(\sqrt b)$ and acting nontrivially on $\sqrt\delta$. Use Chebotarev in a common normal closure and Lang–Weil on the open curve, shrinking off zeros and poles of the chosen square factor.

At such a prime lift the residue point with $z_E$ equal to a uniformizer by smoothness. Its generic point belongs to $W$. Hensel's lemma makes $q(F)/d$ a square and (3) gives the negative sign. Positive signs are always available at sufficiently large places by integral lifts from $W$ of value $d$, avoiding its finitely many excluded points.

## 5. Proof of the criterion

Suppose condition 2 holds. Take an adelic point in the Brauer–Manin set and choose $d$ by §2. Lift the desired local approximations at a finite set containing all bad places. Elsewhere use integral points of $X_d$ projecting into $W$ with integral avoidance of the excluded points. At all sufficiently large primes these exist by the count of points on a smooth affine quadric, with only finitely many forbidden geometric points. The projection $X_d\to\mathbb P^2\setminus Q$ is finite étale.

If $\delta$ is square there is no sign obstruction. If it is outside $N$, at some place the two lifts give opposite signs by (2). If $\delta\in N$ is nontrivial, condition 2 gives a divisor as in §4 and we can use one more prime to adjust the product. Apply affine quadric approximation and project. This works after every finite deletion.

Conversely suppose condition 2 fails for a nontrivial $\delta\in N$. Take $d=-\delta$ using a fixed representative. Use the deletion in §4. We may also translate $x_0$ by a rational spin element so that its line belongs to $W$. Its signs remain $+1$. Take a finite set $S$ of finite primes containing the bad places from §4, all primes over $2$, all those where $d$ is not a unit, and all where the chosen reference point fails to be integral in the open model. At one more good prime $p$ inert in $k(\sqrt\delta)$ choose instead a local point of negative sign on $X_d$, with projection in $W$. Such a point exists by taking $(\pi^{-1},0,d\pi)$ and perturbing off the finite excluded set. Use the reference point at all other places. This adelic tuple projects to a Brauer-orthogonal point since the value of $q$ has class $d$ everywhere.

At places in $S\cup\{p\}$ prescribe sufficiently small projective neighborhoods retaining the local squareclass and sign. Both lifts have the same sign by (2), so the latter condition is open on the projective image. Outside these places require integrality. For any rational approximation in $W$, the ratio of its global $q$-class to $d$ has even valuations outside $S\cup\{p\}$ and is locally square within. The classes of everywhere even valuation form a finite group, by finiteness of the unit group modulo squares and the class group. Impose finitely many further neighborhoods of the reference point to rule out each nontrivial class using one inert prime for it. These restrictions preserve the required local signs and integral conditions. Any rational approximation must then lift over $k$ to $X_d$. It lies in $W$ since one prescribed neighborhood is contained there.

Such a lift would have just one negative finite sign by §4. At every real place $\delta$ is positive since it is a nonzero sum of squares, so all infinite signs are positive. This contradicts Hilbert reciprocity. The criterion follows.

## 6. Two concrete surfaces

**A failure on the conic complement.** Over $\mathbb Q$ take $U=\mathbb P^2\setminus(xz=y^2)$, $d=-2$, and $\delta=2$. At every place except $3$ take the line of $(1,0,-2)$, and at $3$ take the line of $(1/3,0,-6)$. Both vectors have value $-2$, so the tuple is Brauer-orthogonal by §2. Require approximation at $2,3$ and integrality on the conic complement elsewhere.

The value on a primitive global vector would be a signed product of powers of $2$ and $3$. The local squareclasses force the exponent of $2$ odd, that of $3$ even, and the sign negative because $-1$ is nonsquare at $3$. Thus the line lifts to $X_{-2}$. At $3$ the rotation $\mathrm{diag}(1/3,1,3)$ has spinor norm $3$ modulo squares, giving sign $-1$ since $2$ is nonsquare there. At $2$ the sign is $+1$. The signs persist in small neighborhoods because $(-1,2)_v=1$ everywhere. All remaining signs are positive, a contradiction. This is an obstruction to approximation on $U$ itself.

**Repair by adding only a divisor of order two.** Blow up a rational point of $Q$, then blow up the intersection of the first exceptional divisor with the strict transform of $Q$. Delete the final strict transforms of $Q$ and of the first exceptional divisor. The new exceptional divisor has order two. In local parameters $s,t$ near the first crossing the pulled-back quadratic form in a projective chart is a unit times $st$. After setting $t=su$ the leading coefficient on the new exceptional divisor is a nonzero constant times $u$. Its negative is nonsquare in $k(u)$, and the field of constants is $k$. Condition 2 holds. Thus this surface satisfies arithmetic purity of strong approximation with Brauer–Manin obstruction, even though the quadratic squareclass cover stays étale.


---

# The even-boundary criterion for arbitrary conics

Addendum to *When an even boundary repairs strong approximation on a split conic complement*. Informal proof, pending independent verification. The quaternion calculation below removes the assumption that the conic has a rational point.

Let $k$ be a number field, $q$ a nondegenerate ternary form isotropic at some archimedean place, $M$ a Gram matrix for $q$, and $B=C_0(q)$ its even Clifford quaternion algebra. Use the surface $U$, open $W$, boundary divisors $E$, residue constants $K_E$, local expression $q(F)=z_E^{2r_E}h_E$, and assumption of everywhere even order of $q/L^2$ from the preceding note, now with $Q=(q=0)$ arbitrary.

Put

$$
\mathcal E_q=\{E:r_E\text{ odd and }-\det(M)\bar h_E\notin k(E)^{\times2}\}.
$$

**Criterion.** Arithmetic purity of strong approximation off infinity with Brauer–Manin obstruction holds for $U$ if and only if there is no nontrivial $\delta\in k^\times/k^{\times2}$ satisfying both

$$
[B]=[(-1,\delta)]\ \text{in }\operatorname{Br}k,\qquad
\delta\in K_E^{\times2}\quad\text{for every }E\in\mathcal E_q.
\tag{1}
$$

Here $(-1,\delta)$ denotes a quaternion algebra. For $q=xz-y^2$ its required splitting recovers exactly the sum-of-two-squares condition.

## The modifications to the proof

The residue calculation for the Brauer group still holds. The identity $H^1(Q,\mathbb Q/\mathbb Z)=H^1(k,\mathbb Q/\mathbb Z)$ uses only geometric simple connectedness of a smooth conic. A transverse line gives a degree-two cycle on $Q$, and its two geometric intersection points need not be individually rational. Thus Brauer orthogonality gives a global squareclass $d$ matching the prescribed local classes as before. Put $\delta=-d\det(M)$ modulo squares.

The affine surface $X_d=(q=d)$ has points over all completions, by perturbation into $W$ at each place. Hasse–Minkowski supplies a rational point. Use it as the reference $x_0$ defining $\epsilon_v(w)=(\theta(R),\delta)_v$, where $R$ carries $x_0$ to $w$. The approximation criterion for the affine level with a finite closed subset removed holds by [Cao and Huang, Theorem 1.7](https://arxiv.org/pdf/1906.06967) and the spinor argument in §3 of *Strong approximation after adding a divisor of odd multiplicity to a quadric complement*. In particular one need only arrange that the local signs have product $+1$.

Diagonalize the form as $\langle d,a,b\rangle$ using $x_0$ as first vector. The product of reflections in the first two basis vectors sends $x_0$ to $-x_0$ and has spinor norm $da$. Moreover

$$
\delta=-ab\pmod {k^{\times2}},\qquad
B=(-da,-db)\simeq(-da,\delta).
$$

Writing $\sigma_v(B)=+1$ for a split local algebra and $-1$ otherwise, we obtain

$$
\epsilon_v(-w)/\epsilon_v(w)=(da,\delta)_v
=(-1,\delta)_v\,\sigma_v(B).
\tag{2}
$$

Consequently the signs of the two lifts agree everywhere exactly when $[B]=[(-1,\delta)]$, by Brauer–Hasse–Noether. If at some place they differ, the product of signs can be adjusted without changing the local projective point.

At all good finite places where $d$ is a unit and $x_0$ is integral, the local sign formula from the preceding note remains valid. To see this without coordinates, take an integral primitive representative $u$ of a line lifting to $X_d$ with $v(q(u))=2m$. If $m=0$, a rotation between integral unit-norm vectors has a representative with unit spinor norm by the sum-or-difference reflection argument. If $m>0$, take an integral vector $y$ of norm $d$ pairing nontrivially modulo the prime with $\bar u$. In the hyperbolic plane through $\bar u$, add a multiple of $\bar u$ to its partner to get the desired norm and then lift by smoothness. The lift $w$ of the line of $u$ has minimum coordinate valuation $-m$, so $q(y+w)$ has valuation $-m$. Reflections first in $y$ and then in $y+w$ carry $y$ to $w$ with spinor norm of valuation $-m$. The sign is therefore $(-1)^m$ if $\delta$ is nonsquare locally and $+1$ otherwise.

The local test on $E$ is again that $\bar h_E/d$ become square while $\delta$ stays nonsquare. Their product represents $-\det(M)\bar h_E$. Thus the Chebotarev and Lang–Weil argument of §4 of the preceding note applies with precisely the list $\mathcal E_q$. If (1) is impossible for nontrivial $\delta$, either the sign is trivial, (2) allows changing it, or a divisor in $\mathcal E_q$ supplies the correcting prime. This proves sufficiency.

For necessity one must check that an obstructing class in (1) actually gives a rational point of the level $d=-\delta/\det(M)$. The reduced norm on trace-zero elements of $B$ is isometric to $\det(M)q$. Indeed in a diagonal basis for $q=\langle a,b,c\rangle$ the former form is $\langle bc,ca,ab\rangle$, which becomes $abc\,q$ after scaling the coordinates by $a,b,c$. If $B\simeq(-1,\delta)$ its second pure generator has norm $-\delta$. This gives the required rational point. Equality of the Brauer classes in (1) implies the isomorphism since both algebras have degree two.

At indefinite real places $B$ splits, so (1) forces $\delta>0$ there. At definite places all rotations have positive spinor norm. Hence all archimedean signs are positive. At a good finite prime inert in $k(\sqrt\delta)$, choose an integral hyperbolic plane with basis $e,f$ normalized by $q(se+tf)=st$. Such a plane exists by lifting a nonzero isotropic vector from the finite residue field and adjusting a partner. The local vector $\pi^{-1}e+d\pi f$ has sign $-1$ by the preceding calculation. The one-negative-sign construction and finite squareclass exclusions of §5 of the preceding note now apply verbatim. In particular the rational reference point can be moved off a finite forbidden set by a rational spin element, since the spin group is the reduced norm-one quadric of $B$ and has Zariski-dense rational points. This proves necessity.

## Bare conic complements

For $U=\mathbb P^2\setminus Q$ there are no boundary divisors in the list. The criterion says that arithmetic purity with Brauer–Manin obstruction holds exactly when $B$ stays nonsplit after adjoining $i=\sqrt{-1}$.

Indeed if $i\notin k$, the relative Brauer group of $k(i)/k$ consists of the classes $[(-1,\delta)]$ by the cyclic algebra theorem. If $i\in k$ these classes are all trivial. In either case a nonzero Brauer class of this form requires a nonsquare $\delta$. If $B$ already splits, nontrivial classes $\delta$ with $(-1,\delta)$ split exist by the sum-of-two-squares construction.

For example over $\mathbb Q$ take $q=\langle1,-2,-5\rangle$. Its Clifford algebra is $(2,5)$, nonsplit at $5$ because $2$ is a nonsquare unit there and $5$ has odd valuation. Since $-1$ is square in $\mathbb Q_5$, this ramification persists over $\mathbb Q(i)$. The bare complement of this conic therefore satisfies arithmetic purity with Brauer–Manin obstruction. The conic is smooth and has real points.


---

# Strong approximation after adding a divisor of odd multiplicity to a quadric complement

Research note. Informal proof using established approximation and reciprocity theorems. Independent verification and a full priority review remain outstanding.

## Theorem

Let $k$ be a number field and $q$ a nondegenerate quadratic form in $n+1$ variables, $n\ge2$, isotropic at some archimedean place. Write $Q=(q=0)\subset\mathbb P^n_k$. Let $U$ be a smooth geometrically integral variety containing as a dense open subset

$$
W=(\mathbb P^n_k\setminus Q)\setminus Z,\qquad \operatorname{codim} Z\ge2.
$$

Choose a nonzero linear form $L$ and regard $f=q/L^2$ as a rational function on $U$. Let $E_1,\ldots,E_r$ be the prime divisors of $U$ where $f$ has odd order. Suppose $r>0$. Put $K_i$ equal to the relative algebraic closure of $k$ in $k(E_i)$. Define

$$
D=\ker\left(k^\times/k^{\times2}\ \longrightarrow\
\prod_{i=1}^r K_i^\times/K_i^{\times2}\right).
$$

Then $U$ satisfies arithmetic purity of strong approximation off the archimedean places with Brauer–Manin obstruction. More precisely, after deleting any closed subset of codimension at least two, rational points are dense in the finite-adelic projection of the adelic points orthogonal to the classes

$$
(a,f),\qquad a\in D.
\tag{1}
$$

The test is independent of $L$. The group $D$ is finite since any nontrivial class in it gives a quadratic subfield of $K_1$. At each prime divisor the residue of $(a,f)$ is the class of $a$ raised to the order of $f$, so purity for the Brauer group extends (1) over $U$. We need no computation of the whole Brauer group.

The requirement of odd order is substantial. It supplies a finite place where a sign in the approximation problem for an affine quadric surface can be adjusted.

## 1. Reduction to a finite squareclass problem

Further deletions of codimension at least two preserve all the hypotheses, enlarging $Z$ if needed. We prove the assertion for $U$ itself.

Fix an adelic point orthogonal to (1) and a basic finite-adelic neighborhood. Choose a finite set $S$ containing all archimedean places, all prescribed places and all places over $2$, large enough to spread out the varieties, functions and maps below. At finite places outside $S$ we must produce integral points of a fixed model of $U$. We may enlarge $S$ at will by prescribing appropriate open integral neighborhoods at the added places.

Outside $S$, take $q$ integral unimodular and all the classes (1) unramified on the model, so evaluation at its integral points is zero. Inside $S$ perturb the given points into $W$ and off $L=0$ while preserving all evaluations and required neighborhoods. This uses smoothness, local density of dense opens, and local constancy for finitely many Brauer classes. For each $v\in S$ take a vector $x_v$ representing the perturbed point and put $c_v=q(x_v)$. Consider the idèle $c$ with these components on $S$ and $1$ elsewhere.

Let $J$ be the idèle group of $k$. The finite elementary abelian group

$$
C=J\big/\left(k^\times J^2\prod_{v\notin S}\mathcal O_v^\times\right)
$$

is finite by finiteness of the ideal class group and the local squareclass groups at $S$. Its characters correspond by global class field theory to quadratic characters unramified outside $S$, including the trivial character. Write $[\pi_v]$ for the class of an idèle uniformizer at $v\notin S$.

Call a prime $v\notin S$ available when Frobenius fixes a geometric component of some $E_i$. Enlarge $S$ initially to exclude ramification in the normal closures of the $K_i$ and the finite exceptions in §2. The subgroup $H$ generated by $[\pi_v]$ at available primes has annihilator precisely the characters of $C$ whose quadratic classes belong to $D$. Indeed, in a common finite Galois extension containing the normal closures and the character field, fixing such a component means belonging to a conjugate of the subgroup fixing $K_i$. By Chebotarev, triviality on all available Frobenius elements is equivalent to triviality on each such subgroup. This is exactly splitting over every $K_i$.

For any character in this annihilator, its value on $c$ is $\prod_{v\in S}(a,c_v)_v=1$ by the assumed Brauer orthogonality. Thus $[c]\in H$. There exists a **nonempty** finite set $P$ of distinct available primes such that

$$
[c]\prod_{v\in P}[\pi_v]=1.
$$

Indeed repeated factors cancel. If the product is empty, append a prime splitting completely in the class field for $C$ and the normal closures of all $K_i$.

Unwinding the quotient gives $d\in k^\times$ of local squareclass $c_v$ at $v\in S$, of odd valuation at $P$, and of even valuation everywhere else. In particular the affine quadric

$$
X_d=\{x\in\mathbb A^{n+1}:q(x)=d\}
$$

has local points mapping into the required neighborhoods at $S$, using the projection $x\mapsto[x]$. We next supply the remaining local points.

## 2. Local points at the auxiliary primes

The birational map $U\dashrightarrow\mathbb P^n$ extends near the generic point of each $E_i$ by properness of $\mathbb P^n$ and regularity in codimension one. Restrict to a smooth open of $E_i$ over which the map lands in a fixed projective coordinate chart. Write $F$ for the vector of regular coordinate functions with one coordinate $1$. On a neighborhood of a further nonempty open we have

$$
q(F)=h z^e
$$

where $z=0$ locally defines $E_i$, $h$ is a unit, and $e>0$ is odd. This follows because replacing $L$ by a chart coordinate changes the rational function by a square. Shrink so that off $E_i$ this neighborhood lies in $W$, and $z$ is a smooth coordinate. These choices can be made over $k$, using an open containing the generic point of the integral divisor.

After excluding finitely many primes, at every available prime $v$ some such open has a residue-field point on its divisor. The geometric components are permuted as the embeddings of $K_i$ and spread out with geometrically integral fibers after finite exclusions. On a Frobenius-fixed component the assertion follows from Lang–Weil, uniformly for this finite list of varieties. Here $\dim E_i=n-1\ge1$.

Fix $v\in P$ and such a residue point. Let $\pi$ be a local uniformizer. By smooth lifting we may give $z$ the value $\pi u$ for any unit $u$ while retaining the residue point. The resulting local point is integral on $U$ and generically in $W$. Since $e$ is odd, we can choose the unit residue so that $q(F)$ has the squareclass of $d$. Rescale $F$ to obtain $w\in X_d(k_v)$.

We can also choose $u'=ub^2$ with $b$ a unit of nonsquare residue. With the same residue point we obtain another vector $F'$ and $q(F')/q(F)$ is a unit of residue $\bar b^{2e}$. Its inverse has a square root with residue $\bar b^{-e}$. Rescaling $F'$ by this square root and the previous scalar gives $w'$ of value $d$. After a common local scaling, $w,w'$ are primitive and their reductions differ by a nonsquare. Both project to integral points of $U$. All these local requirements persist on small open sets.

At a finite $v\notin S\cup P$, write $d=\pi^{2m}d_0$ with $d_0$ a unit. Use a primitive integral vector of value $d_0$ whose reduction avoids $Z$, and multiply it by $\pi^m$. This is possible uniformly away from a finite set included in $S$ at the outset. A nonzero level of a smooth quadratic form over the residue field has order $|\kappa_v|^n$ points by the standard quadric count, and at most $O(|\kappa_v|^{n-2})$ are excluded, since each forbidden projective point has at most two lifts. Smooth lifting gives the local vector. All but finitely many of these conditions are precisely integral avoidance on $X_d$ of the inverse image of $Z$.

## 3. Affine quadric approximation

The map $X_d\to\mathbb P^n\setminus Q$ is finite étale of degree two. Thus $Y$, the inverse image of $Z$, has codimension at least two. The preceding local choices on $X_d\setminus Y$ give an adelic open at finite places. They include only finitely many special conditions in addition to integral avoidance. We may impose conditions at extra finite places dividing $d$ individually.

For $n\ge3$, [Cao, Huang and Zhang, Theorem 1.2](https://arxiv.org/pdf/2509.23320) gives arithmetic purity of strong approximation on $X_d$ off a single isotropic archimedean place. This suffices. For $n=2$ we give the spinor argument explicitly.

Write $M$ for the Gram matrix and $\Delta=-d\det M$. By Hasse–Minkowski $X_d$ has a rational point $x$, using the projective equation $q(w)=d t^2$ and Zariski density to take $t\ne0$. For each local point $w$, define its sign to be $(\theta(R),\Delta)_v$, with $R\in\mathrm{SO}(q)(k_v)$ carrying $x$ to $w$ and $\theta$ the spinor norm. The binary orthogonal complement of $x$ is a multiple of the norm form of the quadratic étale algebra of discriminant $\Delta$. Hence spinor norms of the stabilizer are exactly its norms modulo squares. This proves that the sign is well defined and its fibers are the local spin orbits. See [Colliot-Thélène and Xu, §§5–6](https://arxiv.org/abs/0712.1957). Almost all signs are $+1$, since integral vectors of the same unit norm in an odd unimodular lattice are related by a rotation of unit spinor norm. Indeed one of the sum and difference has unit norm, and the corresponding reflection is completed to a rotation by a unit reflection fixing the target or changing its sign as appropriate.

At any $v\in P$ the two choices in §2 have opposite signs. To see this, let $u,u'$ be their common primitive normalizations with $\bar u'=\lambda\bar u$, $\lambda$ nonsquare. Choose $z_0$ of the same norm with isotropic reduction pairing nontrivially with $\bar u$, by choosing a hyperbolic partner and lifting smoothly. The two reflections in $u-z_0$ and $z_0-u'$ in succession carry $u$ to $u'$. Their spinor norm has residue $\lambda$ times a nonzero square. Its symbol with $\Delta$ is $-1$ since $v(\Delta)$ is odd.

Select local signs with product $+1$ by changing one choice at $P$. There is $a_0\in k^\times$ with $(a_0,\Delta)_v$ equal to these signs everywhere. Indeed the Brauer–Hasse–Noether class with these local signs splits over $k(\sqrt{\Delta})$ and is therefore a cyclic algebra of the indicated form. At every definite real place, $\Delta<0$ and the selected sign is positive since all real rotations there have positive spinor norm. Thus $a_0$ is positive at these places. By the reduced norm theorem it is represented by the reduced norm of the even Clifford quaternion algebra of $q$, ramified at precisely the definite places among the real ones. Conjugation gives a rational rotation of spinor norm $a_0$ modulo squares. Apply it to $x$ to obtain a point $x_0$ in all selected local spin orbits.

If $x_0$ lies in $Y$, first translate it by a rational spin element moving it out of $Y$. Such elements exist by Zariski density of rational points of the spin group, which here is the reduced norm-one affine quadric of a quaternion algebra and has a rational point. This preserves all local spin orbits.

The orbit map $\mathrm{Spin}(q)\to X_d$ based at $x_0$ is smooth and geometrically surjective, so the inverse image of $Y$ has codimension at least two. Apply [Cao and Huang, Theorem 1.7](https://arxiv.org/pdf/1906.06967) to the three-dimensional simply connected simple group $\mathrm{Spin}(q)$, noncompact at an archimedean place. Pull back the local opens through the orbit map. At almost every finite place the identity is already integral in the open group variety, since the map spreads out and $x_0\notin Y$. At the remaining finitely many places use individual lifts of the selected local points. Arithmetic purity now yields a rational vector in the required adelic open. Projecting to $W\subset U$ proves the theorem.

## 4. Conic pencils with an integral parameter

Let $n=2$ and blow up any nonempty reduced finite subscheme of the smooth conic $Q$. Delete the strict transform of $Q$. Every exceptional divisor has multiplicity one for $q$ in a local projective chart. The theorem applies, and the $K_i$ are exactly the residue fields of the centers. In particular a center of odd degree makes $D$ trivial.

Suppose $H$ is a second ternary quadratic form meeting $Q$ transversely in four geometric points. Then

$$
U=\{([x],t)\in\mathbb P^2\times\mathbb A^1:H(x)=t q(x)\}
$$

is the indicated open blow-up, by the graph description of the pencil. Thus strong approximation off infinity with the finite obstruction (1) holds on this family of conics, including after deletion of finitely many points. In the generic pencil the three singular geometric fibers come from the three partitions of the four points into pairs. Approximating in the restricted product enforces integrality of $t$ outside prescribed places. In particular if the four centers form a single orbit with full symmetric Galois group, the degree-four residue field has no quadratic subfield, so ordinary strong approximation holds.

The proof uses Chebotarev for auxiliary primes independent of the eventual parameter $t$. It requires no prime-values conjecture for the discriminant polynomial of the pencil.
