# Prescribing the splitting of every subgroup of a local–global genus

These four research notes give informal proofs for review. This note treats simultaneous splitting and combines the following three applications.

* [Rational points and Chow motives](points.md) characterizes possible least point degrees on curves of index one and gives a correspondence theorem for abelian twists.
* [Rational varieties and integral motives](varieties.md) detects isomorphism after field extension by unmarked integral Chow motives and determines exactly which coefficient localizations erase the distinction.
* [Four-complexes and class-two groups](topology.md) counts the entire integral homotopy or group isomorphism fibre for a prescribed collection of completions.

## 1. Results

A genus over $\mathbb Q$ means the set of rational isomorphism classes isomorphic to a fixed object at every completion. We construct a single genus indexed by any nonzero finite abelian group $A$ and control how its classes merge over extensions. The construction combines the generalized Fermat descent in *Arithmetic genera and splitting degrees* with the use of splitting fields to distinguish torsors. Here simultaneous splitting is prescribed on the **entire subgroup lattice**.

**Theorem A.** There exist smooth projective geometrically integral curves $C_a$ of genus greater than one, indexed by $a\in A$, forming the full genus of $C_0$, with the following properties.

1. For every subgroup $D\le A$ there is a number field $K_D$ of degree $|D|$ such that
$$
(C_a)_{K_D}\simeq(C_b)_{K_D}\quad\Longleftrightarrow\quad a-b\in D.
$$
These fields in a common algebraic closure satisfy $K_D K_F=K_{D+F}$ and $K_D\cap K_F=K_{D\cap F}$.
2. If a number field $K$ identifies all members indexed by $D$, then $|D|$ divides its degree. For Galois $K$ even $|D|\varphi(\exp D)$ divides its degree, and equality is attainable with exactly the indicated identifications. An abelian extension can do this precisely when $2D=0$.
3. Fix any bound $P$ before constructing the curves. Simultaneously for every number field $K$ of degree at most $P$,
$$
C_a(K)\ne\varnothing\quad\Longleftrightarrow\quad (C_a)_K\simeq(C_0)_K.
$$
The least ordinary and Galois degrees of a common field of points for any subset are therefore those in part 2 for the subgroup it generates, on taking $P$ at least the largest stated minimum. All curves have points everywhere locally.

For instance if $A=(\mathbb Z/p)^k$, every nonzero individual class splits in degree $p$, but any common splitting field has degree divisible by $p^k$. Every intermediate subspace can be selected exactly. The identification tests are also valid for the principally polarized Jacobians and for simply connected complete intersections described below.

**Theorem B.** Much more generally, for every prime $p\mid |A|$ prescribe an increasing filtration of the primary part
$$
0=F_{p,0}\subseteq F_{p,1}\subseteq\cdots\subseteq F_{p,e_p}=A_p,
\qquad pF_{p,i}\subseteq F_{p,i-1}.
$$
Allow repetitions. For $D\le A$ put
$$
r_{p,i}(D)=\dim_{\mathbb F_p} D_p/\bigl(pD_p+(D_p\cap F_{p,i})\bigr),\qquad
c(D)=\prod_p p^{\sum_{i=0}^{e_p-1} r_{p,i}(D)},\qquad
h(D)=\prod_p p^{\min\{i:D_p\subseteq F_{p,i}\}}.
$$
Use only the indicated primes and $\varphi(1)=1$. There is one construction for which, for **every** $D$, the exact least degree identifying all classes in $D$ is $c(D)$ and the exact least Galois degree is $c(D)\varphi(h(D))$. These minima divide all corresponding degrees. Both are attained with precisely $D$ as the subgroup identified with zero. An abelian extension suffices exactly when $h(D)\mid2$. The bounded point test in Theorem A still holds. No compatibility of the chosen minimizing fields under sums or intersections is claimed for arbitrary filtrations.

In particular, even with the group fixed at $\mathbb Z/p$, one may force the least degree to be $p^e$ for arbitrarily large $e$. For a fixed elementary abelian group take a filtration jumping only at $e$. A subspace of dimension $j>0$ then costs $p^{ej}$ in ordinary degree and $p^{ej}\varphi(p^e)$ in Galois degree. These are splitting degrees of isomorphism torsors, without an assertion about the gcd of all point degrees on the curve.

## 2. Finite abelian lifting

Choose a surjection $\pi:B\to A$ of finite abelian groups with $\pi(B_p[p^i])=F_{p,i}$. For each $p,i\ge1$ and each element of $F_{p,i}$ take a cyclic summand of order $p^i$ mapping its generator to that element. The filtration condition ensures this is well defined and that higher summands contribute nothing outside the prescribed lower levels. In Theorem A simply use $B=A$ and the identity, giving $F_{p,i}=A_p[p^i]$.

Among subgroups $W\le B$ with $\pi(W)\supseteq D$, the order is divisible by $c(D)$ and the exponent by $h(D)$. Indeed replace $W$ by $W\cap\pi^{-1}(D)$ to reduce to equality of images. The number of cyclic factors of $W_p$ of order strictly greater than $p^i$ is at least $r_{p,i}(D)$ by mapping generators to the displayed quotient. Sum over $i$ for the order bound. The exponent bound follows directly from the filtration.

Both bounds are attained together. Choose a basis of $D_p/pD_p$ adapted to the increasing images of $D_p\cap F_{p,i}$. Lift each basis vector at its first level $i$ to $D_p\cap F_{p,i}$ and then to $B_p[p^i]$. The lifts generate a subgroup mapping onto $D_p$ by Nakayama. The sum of the levels equals $\sum_i r_{p,i}(D)$, and none exceeds the exponent of $p$ in $h(D)$. Taking products gives the assertion. For $B=A$ the minimizing subgroup is $D$ itself, so $c(D)=|D|$ and $h(D)=\exp D$.

## 3. A diagonal stabilizer and its local kernel

Let $n=\exp B$, $R=\mathbb Z/n$, and identify the dual $T=\operatorname{Hom}(B,R)$ with a product of cyclic groups. Put $S=\operatorname{Hom}(A,R)\subset T$ by $\pi$. Evaluation identifies $T^\vee=B$, $S^\vee=A$ and restriction with $\pi$. Use $G=T^m$ for an integer $m\ge3$ with $2^{m-1}>|B|$. Let $\Delta=R^\times$ act by scalars, and put $\Gamma=G\rtimes\Delta$.

Realize $\Gamma$ over $\mathbb Q$ by adjoining $\mu_n$ and, for every cyclic coordinate of $G$ of order $d$, a $d$th root of a separate rational prime. Choose primes successively congruent to 1 modulo $n^3$ and all earlier primes and split completely in the field already constructed, by Chebotarev. Valuations over the new primes give independence of the full $n$th radicals over the cyclotomic field, and passing to the indicated powers gives the required product. The radical monomial basis permits the cyclotomic action fixing the chosen roots. Write $E$ for the resulting Galois field. The decomposition groups above the chosen primes are cyclic since all other radicals split there by construction and Hensel's lemma. At primes dividing $n$ the congruence modulo $n^3$ gives local $n$th roots by Hensel at one. Thus there and at infinity the decomposition groups are conjugate into $\Delta$. All other primes are unramified.

Take a disjoint union $X$ of orbits $G/H$ with the affine action $(g,u)x=g+ux$. Include each $H_j=\ker(G\to T)$ for projection to coordinate $j$, allowing repetitions, and one orbit for $L=\operatorname{diag}S$. Define
$$
M=\mu_n^X/\mu_n
$$
with diagonal denominator. Write the roots additively as $R(1)$ with cyclotomic action. For $a\in A$ choose $\beta\in B$ lifting it. The cocycle upstairs is zero on all coordinate orbits and the constant $\beta(g_1)$ on $G/L$ at $(g,u)$. This is a cocycle by the multiplication law. Changing the lift adds a coboundary by using the function $x\mapsto-(\beta'-\beta)(x_1)$ on $G/L$. Write $c_a$ for the resulting class in $H^1(\mathbb Q,M)$.

**Local vanishing.** Its restriction to $\Delta$ is zero. For one generator $(g,u)$ constants on the orbit $G/H$ in the ideal generated by $u-1$ and all $\ell(g)$ for $\ell\in G^\vee$ killing $H$ are coboundary values there. Apply $(g,u)-1$ to constants and to $-\ell(x)$. The coordinate orbit constants are identical. For each $j$ the sum of the ideals for $H_j$ and $L$ contains $\beta(g_1)$ by writing it as $\beta(g_j)+\beta(g_1-g_j)$. The Chinese remainder criterion for ideals of $R$ gives a common diagonal constant to subtract so that every remaining value lies in its ideal. This proves vanishing on cyclic groups and hence everywhere locally.

**Exhaustion.** A locally trivial class factors through $\Gamma$ since over $E$ it is a homomorphism zero on all local groups, hence zero by Chebotarev. It vanishes on every cyclic subgroup by the same theorem. The obstruction to lifting its restriction on $G$ to $H^1(G,R^X)$ lies in $H^2(G,R)$. On every $H_j$ the diagonal inclusion splits by evaluation at its fixed coset, so the associated central extension splits there. Each pair of cyclic coordinate generators lies in some common $H_j$, so arbitrary lifts commute. Each separately has a lift of the right order. Together they split the extension.

By Shapiro, the restriction is thus described by characters of the stabilizers modulo the restrictions of a single character of $G$. On overlaps these characters agree by cyclic triviality, evaluating at fixed cosets. The coordinate characters glue by their values on each cyclic generator. After subtracting this unique common character, only the character on $L$ remains. It is precisely an element of $A$ and every possibility was constructed above.

There is no extra locally trivial class in the inflation term $H^1(\Delta,M^G)$. Indeed $M^G$ consists of orbit constants modulo a common constant. A lifted invariant changes under translations by a diagonal character vanishing on all stabilizers, hence zero since the coordinate kernels generate $G$. This invariant module is a sum of copies of $R(1)$ and its inclusion splits over $\Delta$ by evaluation at the zero cosets. A locally trivial inflated class therefore gives components trivial on cyclic subgroups of $\Delta$ by Chebotarev, and also on the cyclotomic decomposition groups at primes dividing $n$ and infinity by the local description of $E$. Each component inflated to $\mathbb Q$ is a locally trivial $n$th-power class, which vanishes by prime valuations and real sign. Inflation here is injective. This proves
$$
\ker\left(H^1(\mathbb Q,M)\longrightarrow\prod_v H^1(\mathbb Q_v,M)\right)\simeq A.
$$

## 4. The simultaneous lower bounds

Let $K$ be a number field, $H$ its absolute Galois image in $\Gamma$, and $J=G\cap H$. Then
$$
[\Gamma:H]=[G:J]\,[\Delta : \operatorname{pr}_\Delta H]
$$
divides the field degree. Suppose that all $c_a$ for $a\in D$ die over $K$. Inflation for $H$ is injective, so they die on $J$. For each $a$ this forces a character $\lambda_a:J\to R$ vanishing on every $J\cap H_j$ and agreeing on $J\cap L$ with $a$ under the diagonal identification. Indeed if the restriction is a coboundary modulo the diagonal, the difference upstairs is a diagonal cocycle, a character on $J$. Evaluate it at the fixed zero cosets for each intersection.

Write $Q=G/J$. Let $p^u$ be the exponent of $Q_p$. The subgroup $p^uG_p$ lies in $J$ and is generated by its individual coordinate summands, so $\lambda_a$ vanishes on it. Hence $a_p$ annihilates $S_p\cap p^u T_p$. Its annihilator in $A_p$ is the image of $B_p[p^u]$ by finite duality (take annihilators of intersections, or extend characters on finite subgroups into $\mathbb Q/\mathbb Z$). Thus $h(D)\mid\exp Q$.

For the order bound, if $|Q_p|\ge|B_p|$ the required $p$-part already divides $|Q_p|$. Otherwise every $\lambda_a$ is zero on $J_p$. In fact a nonzero such restriction factors through each individual coordinate projection of $J_p$, and extends there to a character $\alpha_j$ of $T_p$ by divisibility of $\mathbb Q/\mathbb Z$ and the exponent bound. All $\alpha_j$ are nonzero. The $m-1$ characters
$$
\alpha_j(g_j)-\alpha_1(g_1),\qquad 2\le j\le m,
$$
annihilate $J_p$. Their subset sums are distinct by the individual coordinates. This contradicts $|Q_p|<|B_p|<2^{m-1}$. Consequently $D_p$ annihilates $J_p\cap L_p$. Pulling the characters of $Q_p$ back along the diagonal map $T_p\to Q_p$ gives a subgroup of $B_p$ of size at most $|Q_p|$ whose image contains $D_p$, by extension of characters from the image of $S_p$. Section 2 now gives $c(D)\mid |Q|$.

If $K$ is Galois then $H$ is normal. Commuting its elements with translations shows each projected unit acts trivially on $Q$. Its projection therefore lies in the kernel of reduction to the units modulo $\exp Q$. Reduction to the units modulo any divisor of $n$ is surjective. This gives the further factor $\varphi(h(D))$ in the index formula. If $K$ is abelian, the commutators with $-1$ give $2G\subseteq J$, forcing $h(D)\mid2$.

## 5. Sharpness and the field lattice

Choose $W\le B$ as in Section 2 mapping exactly onto $D$ with order $c(D)$ and exponent $h(D)$. Put
$$
J_W=\{g\in G:g_1\in W^\perp\},\qquad H_W=J_W\rtimes\Delta.
$$
The field fixed by $H_W$ has degree $c(D)$. For $a\in D$ take its lift in $W$ so the cocycle is identically zero there. Conversely $J_W$ is generated by individual coordinate summands, forcing $\lambda_a=0$ there. Hence any killed class annihilates $S\cap W^\perp$, whose annihilator is exactly $\pi(W)=D$.

Replace $\Delta$ by the units congruent to one modulo $h(D)$. The smaller semidirect subgroup is normal, being the kernel of the quotient to $(T/W^\perp)\rtimes(\mathbb Z/h(D))^\times$. The new field has degree $c(D)\varphi(h(D))$ with the same kernel. It is abelian for $h(D)\mid2$. In the identity case $W=D$, intersections of the $H_D$ correspond to sums of subgroups, and subgroups generated by two $H_D,H_F$ correspond to $D\cap F$, by annihilator duality. Galois correspondence proves the field identities in Theorem A.

## 6. Curves and bounded-degree points

Here are details ensuring that the arithmetic test is realized on curves. Choose distinct finite branch values $b_x$ indexed equivariantly by $X$, with trivial geometric projective stabilizer, as justified below. On each orbit use conjugates of a primitive element of $E^{H\rtimes\Delta}$. In projective space with coordinates permuted by Galois, impose
$$
(z_x^n)_x\in\operatorname{span}(1,b).
$$
The vector space descends by linear descent. These are $s-2$ independent relations on the powers, where $s=|X|$. They give a smooth complete intersection since at most one coordinate vanishes and no relation has singleton support. Over the geometric line of powers, Kummer independence of the ratios $(t-b_x)/(t-b_{x_0})$ for $x\ne x_0$ follows by valuations. Thus the curve is geometrically integral with deck group $M$, order $n^{s-1}$, and inertia of order $n$ at each marked value. Use enough copies of $H_1$ to have $s\ge6$.

By [Hidalgo, Kontogeorgis, Leyton-Álvarez and Paramantzoglou, Theorem 3](https://arxiv.org/abs/1409.3063), the generalized Fermat group of type $(n,s-1)$ is unique here. The trivial stabilizer of the branch set therefore makes $M$ the whole geometric automorphism group. Galois descent identifies the full genus with the kernel of Section 3. Indeed any local isomorphism gives a geometric isomorphism by specialization over the algebraic closure. Twisting by $c_a$ gives $C_a$, with pairwise isomorphism class of the torsor given by the difference of the labels up to sign. In particular all degree calculations apply. In the fiber at infinity the untwisted all-ones point trivializes the deck torsor. Twisting makes this fiber have a $K$-point exactly when $c_a$ dies over $K$.

We can arrange that no other fiber contributes points over number fields of degree at most $P$. Start with only the coordinate orbits, repeating the first until their size in total is $s_0$ with $n^{s_0-2}>4P$. Denote this intermediate curve by $D_0$. Its geometric gonality exceeds $2P$. A nonconstant function invariant under all deck generators factors through the base. Otherwise a generator moving the function fixes the $n^{s_0-2}$ points over its branch value. After a change of target coordinate avoiding poles there, the difference from the translate is nonzero, vanishes there and has pole degree at most twice the function degree. By Frey's gonality criterion (*Curves with infinitely many points of fixed degree*, 1994), only finitely many points have degree at most $P$. Let $U$ be their finite base values, including all conjugates.

Add $l$ new copies of $H_1$ with $n^l>P$ and the orbit of $L$. For each $t\in U$ choose an old entry $b(t)\ne t$. Pick one entry $b'_j$ per new coordinate orbit so that the $l$ ratios
$$
(t-b'_j)/(t-b(t))
$$
are Kummer independent over $E(t)$ for every $t$. Indeed assign a distinct prime split completely in a common normal closure for each pair $(t,j)$, avoiding denominators, zeros of the chosen denominators and small primes. At a chosen place require the $j$th numerator to have valuation one and all the other new numerators valuation zero. These open conditions can be imposed by weak approximation in the entry fields since their completions here are $\mathbb Q_p$. The resulting valuation matrices are identities.

These local conditions leave a Zariski dense parameter set by restriction of scalars and weak approximation. Over the algebraic closure the conjugate entries are independent variables. Any permutation preserving all cross ratios identically must fix every moving variable, by examining quadruples avoiding that variable whose images would otherwise involve it. A cross ratio with one moving and three fixed entries then pins the three individually by its zero, pole and preimage of one. Thus the required distinctness, primitivity and trivial stabilizer can all be imposed.

All twists still map to $D_0$ since their cocycles are zero on those coordinates. Over $E$ the chosen cocycles vanish, so a point over $K$ above a finite $t$ gives all the indicated roots in $K E(t)$ by coordinate ratios. If $[K : \mathbb Q]\le P$, its image gives $t\in U$, and the necessary extension degree $n^l$ over $E(t)$ contradicts the bound. This proves the point test, including the common-field minima since fields of smaller degree are also tested. The construction is existential.

## 7. Geometric and integral transfers

The same $X$ and $M$ give the following realizations with **the same restriction kernels** over number fields. Degree claims concern isomorphism after base change, or coefficient extension for pairings.

* For the principally polarized Jacobian the geometric automorphism group is $M\times\{\pm1\}$ by strong Torelli. The gonality argument of Section 6 applied to the full curve gives nonhyperellipticity. The product is Galois compatible and the sign group has zero local kernel by Chebotarev.
* The [rational variety construction](varieties.md) gives smooth rational models whose integral Chow motives distinguish the same labels after base change.
* The [four-complex and group construction](topology.md) applies with its arithmetic module replaced by Section 3. Its input uses only the diagonal quotient on at least seven elements, the generic labels and exhaustion by the kernel at finite places. Enlarge the number of coordinate orbits if necessary. Finite places suffice in Section 3 because complex conjugation is cyclic, hence already detected by Chebotarev. Thus on the entire integral homotopy fibre and the entire group fibre considered there the rational cup and commutator pairings have exactly the splitting degrees above.

Write $s=|X|$ and $w_x=\prod_{y\ne x}(b_x-b_y)^{-1}$. For $2\le c\le s-4$ use the intersection in $\mathbb P^{s-1}$ given by
$$
\sum_x w_x b_x^j z_x^n=0,\qquad 0\le j<c.
$$
It has the expected dimension by the finite power map. Vandermonde rank forces at least $c+1$ nonzero coordinates at each point and gives full Jacobian rank. Successive Lefschetz gives geometric simple connectivity and Picard group generated by the hyperplane class. Adjunction gives canonical bundle $\mathcal O(cn-s)$. Both $|T|$ and $|T|^m/|S|$ are multiples of $n$ since $S\subseteq T$, $m\ge3$ and $\exp T=n$. Thus for large $s$ the range includes Fano, Calabi–Yau and ample canonical cases. At equality intermediate structure-sheaf cohomology vanishes by the Koszul resolution.

Every automorphism is linear by the ample generator and its complete linear system. The degree-$n$ equations span the degree-$n$ ideal by the complete intersection resolution. Their singular members form a union of coefficient hyperplanes, with general member in each singular at a unique coordinate vertex. Hence the automorphism is monomial and induces a projectivity permuting the dual points $[1:b_x : \cdots:b_x^{c-1}]$. Every ordered cross ratio of four labels is preserved. Indeed projecting away from $c-2$ other points leaves the original parameter up to projectivity, since polynomials of degree below $c$ vanishing at those entries have a common factor leaving all linear polynomials. Trivial branch stabilizer forces the permutation to be trivial. Any $c+1$ of the dual points are a projective frame, so the parameter action is trivial and the diagonal entries have equal $n$th powers. Thus the full automorphism module is again $M$. The same cocycles act at each level. The terminal curve occurs at $c=s-2$ by Lagrange interpolation, since the two kernel vectors are then $1,b$.

## 8. Index one and all minimum point profiles

The [interpolation argument](points.md) permits a different choice of curves for the same module. One may simultaneously require **index one on every curve** and the bounded point test, hence retain the common-field minima in both the ordinary and Galois cases. More generally, with Theorem B's filtration, the possible profiles of least point degrees in our construction include exactly all positive integer functions satisfying
$$
f(a)\le c(\langle a-b\rangle)f(b)\qquad(a,b\in A).
$$
Necessity holds for any curves with these pairwise isomorphism degrees by compositing fields.

Use Sections 3–4 of the interpolation note with our set $X$ and replace its bound $B$ by $P$. At a mark of label $b$ the prescribed values should trivialize the fiber on the twist with that label. Explicitly choose a lift $\beta_b\in B$. On a cyclic coordinate of $T$ of order $d$ the character $\beta_b$ has value $(n/d)j$ on the generator. Thus the $j$th power of the corresponding chosen $d$th root in the first copy of $T$ has the required Kummer cocycle. Multiply these powers over the coordinates to get $\rho_b$. Use the rational value $\rho_b^n$ on the orbit $G/L$ and one on the other orbits, twisting the equations at label $a$ by replacing the powers on $G/L$ by $\rho_a^n z_x^n$. This realizes the same difference test up to a common sign. All other interpolation and intrinsic recovery arguments use only the permutation action and $n$. Two coprime auxiliary degrees for each label give index one. In particular with a single rational mark of label zero besides the auxiliary marks, only that mark contributes in the bounded range, giving the test in Theorem A.

For general $f$ take $P\ge\max f$ and one mark at each $b$ with residue field of degree $f(b)$ linearly disjoint from $E$, as in the interpolation note. Over each such field the finite Galois image remains $\Gamma$, so the same degree divisibility proof in Section 4 applies to every further extension (with relative degrees). Thus any point of bounded degree on $C_a$ over this mark costs at least $f(b)c(\langle a-b\rangle)$. The mark at $a$ attains $f(a)$. This proves the criterion.

In particular, one fixed group of order two suffices for index-one curves with local points everywhere and arbitrarily large minimum point degree even when the other curve in the two-element genus has a rational point. Take $F_{2,i}=0$ until level $e$, and the bounded point test with $P\ge 2^e$. The two curves have isomorphic Chow motives with coefficients in $\mathbb Z[1/2]$ by Section 5 of the interpolation note.

## 9. Independent idempotents from rational varieties

Here is an additional consequence in the direction of *Finite abelian Galois sets after stack localization*. Work over $\mathbb Q$ and use rational coefficients on the Grothendieck rings. Inside the ring of varieties there are countably many idempotents $e_i$ in the kernel of localization to all completions with the following properties.

* Every finite pattern of zeros and ones occurs. Precisely, for disjoint finite sets $I,J$ the product $\prod_{i\in I}e_i\prod_{j\in J}(1-e_j)$ is nonzero, even after passage to the ring of stacks and in the dimension completion after inverting $\mathbb L$.
* In the stack ring each $e_i$ is a polynomial with zero constant term in a normalized difference of two locally isomorphic smooth projective **rational** varieties of one fixed dimension. They vanish under rational Chow realization where defined on the original classes.
* Thus the algebra generated with the unit is the algebra of locally constant rational-valued functions on $\{0,1\}^{\mathbb N}$, and within it the local kernel consists exactly of functions vanishing at the zero sequence.

Use Theorem A with $A=\mathbb Z/2$, fixed $m$ and fixed orbit counts. Take disjoint prime lists for successive examples so that the multiquadratic fields $E_i$ are jointly linearly disjoint by valuations. Apply [the rational blowup construction](varieties.md) with identical multiplicities each time. Let $Z_i$ denote the formal difference of the lists of all finite étale centers, including the final centers, for the nonzero and zero labels. They split over $E_i$ because both $M$ and the twisting cocycles do. Translation to choose a different rational fiber of the same class does not change its Galois set. The center lists agree locally as Galois sets since the cocycle is a local coboundary. Their rational permutation representations agree by Chebotarev, giving equal rational Artin motives (rational correspondences between finite étale schemes are the equivariant matrices). But their fixed counts under the full elementary abelian group differ by the distinct adjusted multiplicities, as in Section 3 of that construction. The blowup identity gives
$$
[Y_{i,1}]-[Y_{i,0}]=(\mathbb L+\cdots+\mathbb L^{d-1})Z_i
$$
in dimension $d$ for the varieties. The factor is invertible in the stack ring by [Ekedahl's localization theorem](https://arxiv.org/abs/0903.3143).

In the rational Burnside ring choose a polynomial with rational coefficients taking zero to zero and every distinct nonzero subgroup fixed count of $Z_i$ to one. Apply it to $Z_i$ and take the resulting finite étale class $e_i$. This is idempotent already before localization, since subgroup fixed counts are multiplicative and jointly injective on the Burnside ring by triangularity on transitive sets. Its local and rational motive images vanish.

To see survival of every finite pattern, take in the finite product Galois group the subgroup equal to the full factor for indices in $I$ and trivial for indices in $J$. Lift it to a closed pro-2 subgroup of the absolute Galois group by taking a Sylow pro-2 subgroup of its inverse image. Apply the split cohomology realization of Section 3 of the blowup note at 2, restricted to this subgroup. The additive invariant given by rank from invariants to coinvariants measures precisely the required fixed counts on the permutation classes, hence gives one on the pattern product. For stacks the realization extends with values in formal Laurent series in $t^{-1}$ over the rationalized split representation ring, since $\mathbb L$ maps to $t^2$ and $t^{2j}-1$ is invertible there. It also extends continuously to the dimension completion. Indeed a variety of dimension $u$ has realization of degree at most $2u$ by smooth projective compactification with resolution and induction on the boundary and singular strata. Thus terms of virtual dimension tending to minus infinity have degree tending to minus infinity. The same nonzero constant survives. The finite pattern products are pairwise orthogonal for each finite list, so they are linearly independent. This proves the algebra description and the assertion about the local kernel.
