# A sharp density threshold for one quadratic equation over subrings of the rationals

Research note. The proofs are informal and await independent checking and a wider priority search. Density always refers to relative density among rational primes.

## The theorem

For a set $D$ of rational primes put $R_D=\mathbb Z[p^{-1}:p\in D]$. Let $Q(D)$ ask whether one polynomial of total degree at most two with integer coefficients, in any finite number of unknowns, has a zero over $R_D$.

1. For every fixed computable $D$ of **upper density greater than $1/2$**, $Q(D)$ is decidable.
2. At density **exactly $1/2$**, there is a computable $D$ for which already the family
   $$
   X^2+r^2Y^2=2,\qquad r\text{ prime},\quad r\equiv9\bmod16
   \tag{1}
   $$
   is computably enumerable complete. These instances have rational points and solutions in every local ring of $R_D$. One can simultaneously arrange that $W(R_D)\to W(\mathbb Q)$ is elementary.
3. The decision procedure in part 1 is nonuniform in $D$. For **upper density greater than $3/4$**, a uniform procedure using membership in $D$ suffices. At density $3/4$ there is no such uniform procedure, even given an index for a decider of $D$ and the exact density.

The two cutoffs arise from the same phenomenon. A nontrivial obstruction for a nonsplit binary form excludes a set of primes of density at least $1/4$. Above density $1/2$ only finitely many quadratic fields can carry any obstruction, even as all integral models and right hand sides vary.

This concerns a single quadratic equation. General Diophantine questions for subrings of $\mathbb Q$ are studied, for example, by [Eisenträger, Miller, Park and Shlapentokh](https://arxiv.org/abs/1601.07158) and [Miller](https://arxiv.org/abs/1907.03147). The lower bound here uses a positive definite conic with no auxiliary nonvanishing conditions. The upper bound uses the idelic treatment of binary equations as in [Wei and Xu, §3](https://arxiv.org/abs/1004.2608), and spinor orbits for higher rank as in [Colliot-Thélène and Xu, §§5–6](https://arxiv.org/abs/0712.1957).

## 1. A finite collection of obstructions for all quadratic fields

Write $d$ for the upper density of $D$, and suppose $d>1/2$. Let $K/\mathbb Q$ be quadratic and write $T$ for its norm-one torus. Let

$$
A^D_T=\prod_{p\notin D}' T(\mathbb Q_p)
$$

be the restricted product for the usual compact opens of norm-one integral units. We view $T(\mathbb Q)$ by diagonal projection. For each compact open subgroup $U$ obtained as a product of local subgroups, standard at almost all primes, put

$$
C(K,U)=A^D_T/(T(\mathbb Q)U).
$$

These finite quotients have a direct class field interpretation. The map $z\mapsto z/\bar z$ of finite idèles of $K$ onto $A^D_T$ is surjective by local Hilbert 90. At unramified places a unit lift of a norm-one integral unit suffices, by dividing a lift by a rational local scalar if necessary. At split places take the lift $(t,1)$ of $(t,t^{-1})$. Global Hilbert 90 identifies the preimage of $T(\mathbb Q)$ with $K^\times$ times the kernel. Hence $C(K,U)$ is an ordinary finite ray class quotient, killing the archimedean factors and all local factors above $D$. Conjugation acts on this quotient by inversion. Class field theory gives a finite extension $L/K$ with Galois group $C(K,U)$, Galois also over $\mathbb Q$ by invariance of the kernel.

Every $p\in D$ splitting in $K$ splits completely in $L$. Ignoring finitely many ramified primes, $D$ is therefore contained in the Chebotarev set

$$
E(K,L)=\{p\text{ inert in }K\}\ \cup\ \{p\text{ split completely in }L\}.
$$

In particular
$$
d\le \tfrac12+\frac1{2[L:K]}.
\tag{2}
$$
For each fixed $K$ the orders of all the quotients are bounded. Choose $U_0$ maximizing the order. For every $U$, projection from the quotient at $U\cap U_0$ onto that at $U_0$ is bijective by maximality. Thus a single finite quotient detects membership in the closure of $T(\mathbb Q)$, and this closure is its kernel. Indeed an element in the kernel can be approximated modulo every $U$ by a rational point. When $d>3/4$, (2) already makes all these quotients trivial.

**Finiteness lemma.** For $d>1/2$ only finitely many quadratic fields $K$ have a nontrivial quotient $C(K,U)$.

**Proof.** Form a finite intersection $E$ of conditions $E(K_i,L_i)$ obtained above, initially the set of all primes. Let $F$ be the compositum of the $L_i$, initially $\mathbb Q$, and $e$ the density of $E$. Every such intersection has $e\ge d$.

If some new exceptional $K$ is outside $F$, take its nontrivial $L/K$. The condition of splitting in $K$ is independent of $E$, so the part of $E$ splitting in $K$ has density $e/2$. Intersect with $E(K,L)$. If $L\not\subset FK$, then conditional on a Frobenius element in $\mathrm{Gal}(FK/\mathbb Q)$ at most half of its lifts to $FL$ are trivial on $L$. This follows by counting the fibers of restriction, since $[FL:FK]\ge2$. The intersection loses at least $e/4$ in density.

If $L\subset FK$, identify $\mathrm{Gal}(FK/K)$ with $\mathrm{Gal}(F/\mathbb Q)$. Within this group splitting in $L$ requires membership in a proper subgroup. At most $1/4$ of all primes split completely in $L$, so the loss is at least $e/2-1/4$. In both cases the new density exceeds $1/2$ by at most half the old excess. Thus the process must stop, since $d>1/2$. At that point every exceptional quadratic field is contained in the finite field $F$. $\square$

The proof uses upper density only because the bounding Chebotarev sets and their finite intersections have natural density.

## 2. Deciding the binary norm equations

A smooth affine conic whose homogeneous quadratic part is nondegenerate becomes
$$
N_{K/\mathbb Q}(z)=a,\qquad a\in\mathbb Q^\times,
$$
under a rational invertible affine transformation, allowing also $K=\mathbb Q\times\mathbb Q$. Decide rational solvability by Hasse–Minkowski and in the affirmative find a rational point $z_0$. Every rational solution is $z=z_0 t$, $t\in T(\mathbb Q)$. For $p\notin D$, let $\Omega_p$ be the set of $t$ for which the original two coordinates are integral at $p$.

Each $\Omega_p$ is compact open. This follows by intersecting the closed affine norm equation with the compact integral box in the original coordinates. Away from an effectively known finite set, $\Omega_p$ is exactly the standard subgroup of norm-one integral units, by integral invertibility of the coordinate transformations and the unit condition on $a$. Include also all primes needed for $z_0$ and its inverse in this finite set. The product $\Omega$ is open, so it contains a rational point precisely when it meets the closure of the rational points.

In the split case this closure is the whole restricted product. In fact the same argument with $\mathbb G_m$ gives a ray class quotient over $\mathbb Q$ killing every local factor at $D$. A nontrivial abelian extension of $\mathbb Q$ where all these primes split would force $d\le1/2$.

In the field case use the finite list of exceptional $K$ from §1 as fixed data of the algorithm for $D$. For all other $K$ and in the split case it suffices to test local nonemptiness at the finitely many exceptional primes. For a field on the list use also the fixed ray class quotient defining $C(K,U_0)$. The test is that $1$ occurs in the product of the local images of $\Omega_p$ in this quotient.

Here are effectiveness details for this last test. Store the finite modulus and the projection table on its ordinary ray class group. Outside the exceptional primes and the modulus, lifts of integral norm-one units are units at all unramified primes, hence contribute the identity. Include every prime ramified in $K$. At one of the remaining finitely many places the local image of $t$ can be computed using a lift $z$ with $z/\bar z=t$. The local idèle map to the fixed finite ray quotient is given by valuations modulo a finite exponent and unit residues modulo the fixed modulus. One can compute the classes of a uniformizer and each unit residue by ray ideal arithmetic, or by weak approximation followed by passage to the prime-to-modulus ideal. Kernel factors make the answer independent of the lift. The existence of a lift yielding a specified class and satisfying the local integrality conditions is a first-order test over $\mathbb Q_p$. Coordinates in $K\otimes\mathbb Q_p$ can be given in a fixed rational basis. At split places local factors can be distinguished by specifying a sufficiently accurate rational approximation to a simple root. These local decisions use the effective theory of the $p$-adics, as reviewed in [Derakhshan, §3](https://arxiv.org/abs/2007.09237). This proves decidability for smooth binary equations. The finite list and tables are existential constants in part 1 of the theorem. No computation of them from an index for $D$ is asserted.

## 3. The other ranks

First apply an integral unimodular change of variables splitting off the radical of the quadratic part. This is effective by Smith normal form since the integral radical is saturated. If a radical variable occurs linearly, the equation reduces to a congruence on the other variables modulo the gcd of the nonzero radical coefficients. Remove prime factors in $D$ and check the resulting finite ring by enumeration. Otherwise discard the radical variables. Constant and univariate equations are immediate by rational root testing and membership in $R_D$.

For rank at least two complete the square over $\mathbb Q$ to obtain $q(x)=a$ with $q$ nondegenerate. The original integral condition at each $p\notin D$ is a translated lattice condition. At almost every prime it is simply $x\in\mathbb Z_p^n$.

If $a=0$, test the center first. For a nonzero solution the form must be rationally isotropic. In rank two the two rational lines can be tested by linear algebra over the localization after clearing denominators. In higher rank with a rational isotropic vector write $q=uv+q'(w)$ over $\mathbb Q$. The points
$$
(u,v,w)=(s,-s q'(z),s z),\qquad s\ne0,
$$
parametrize a dense open chart of the cone. At each of the finitely many bad noninverted primes test whether the translated condition meets this chart. Any local nonzero point satisfying the condition can be moved into the chart by smoothness and Zariski density of a nonempty local open on this irreducible cone. A global nonzero point is nonzero at every prime. Conversely the parameters can be chosen rationally arbitrarily close to all the local witnesses and integral elsewhere by the Chinese remainder theorem with bounded denominators. Include the primes of denominators of the parametrization in the bad set. This gives an integral solution in the original coordinates.

Suppose $a\ne0$ and rank $n\ge3$. We show that rational solvability and integrality in the original coordinates at every noninverted prime suffice. The first test is Hasse–Minkowski. For the second test, outside a computable finite set the good odd unimodular form represents the unit $a$ integrally by finite-field isotropy and smooth lifting.

Take a rational reference point $x_0$. At each finite place rotations act transitively on $q(x)=a$. Over a nonarchimedean local field the spinor norms of rotations of a nondegenerate space of dimension at least three are surjective, by restriction to a ternary subspace and surjectivity of reduced norms of local quaternion algebras. For $n\ge4$ this applies to the stabilizer of $x_0$. Hence the spin group acts transitively locally at the finite places.

For $n=3$ put $\Delta=-a\det q$ modulo squares. A local point obtained by a rotation $g$ from $x_0$ has orbit sign $(\theta(g),\Delta)_p$, the Hilbert symbol of the spinor norm and $\Delta$. Indeed the stabilizer is the rotation group of the binary plane of discriminant $\Delta$. Its spinor norms are the norms from the corresponding quadratic algebra modulo squares. Thus these signs distinguish spin orbits. Select integral local targets at noninverted primes, taking $x_0$ almost everywhere. At infinity and at inverted primes select $x_0$ initially. If $\Delta$ is nonsquare, there are infinitely many inert primes in $D$ since $d>1/2$. At one such prime either sign is possible by local spinor norm surjectivity. Arrange that the product of signs is $+1$. In the square case all signs are already $+1$.

By the quaternion reciprocity exact sequence, there exists $b\in\mathbb Q^\times$ whose symbols $(b,\Delta)_v$ are these signs. Indeed the quaternion with these local invariants splits over $\mathbb Q(\sqrt\Delta)$ and so is represented by a symbol with second slot $\Delta$. For square $\Delta$ take $b=1$. If $q$ is definite then $\Delta<0$, and the real sign chosen above forces $b>0$. The Hasse–Schilling–Maass norm theorem on the even Clifford quaternion algebra now makes $b$ a rational spinor norm. Applying the resulting rational rotation gives a reference point in every prescribed finite spin orbit.

Finally choose a good odd prime in $D$ at which $q$ is isotropic. In rank four one can also require square determinant there, since $d>1/2$, making both simple spin factors split. Strong approximation for simply connected semisimple groups off this prime and infinity gives a rational spin element carrying the reference point into all prescribed integral opens. The hypotheses hold because every simple factor is noncompact at the chosen prime. The orbit map and reference point are integral almost everywhere, so standard integral spin elements suffice there. This proves the assertion in ranks at least three. It also proves uniformity for $d>3/4$, since §1 and §2 then require no extra data.

## 4. A diagonal family at density one half

Fix a prime $r\equiv9\bmod16$, and fix $j\in\mathbb F_r$ with $j^2=-1$. Reduction of $\mathbb Z[i]$ modulo $r$ identifies it with $\mathbb F_r\times\mathbb F_r$ by $i\mapsto(j,-j)$. The bar interchanges the factors. Choose $b^2=2$ in $\mathbb F_r$. Put
$$
t=b/(1+j).
$$
Then $t^2=-j$, so $t$ has order eight. Since $v_2(r-1)=3$, it is a nonsquare. Both $-t$ and $t$ are nonsquares, while $j$ is a square.

Suppose $2\in D$, $r\notin D$. A solution to (1) gives
$$
z=X+i rY,\qquad u=z/(1+i),\qquad u\bar u=1.
$$
Here $u\in R_D[i]^\times$ because its conjugate is its inverse. Its first component modulo $r$ must be $t$ or $-t$. By unique factorization in $\mathbb Z[i]$, the entire norm-one group of these units is generated by $i$ and the ratios $\pi/\bar\pi$ with $p=\pi\bar\pi\in D$ split. Inert and ramified primes have zero exponent in a norm-one element. The first component of $\pi/\bar\pi$ has quadratic character $(p/r)$ because the product of the two components of $\pi$ equals $p$. Thus if every split prime in $D$ is a square modulo $r$, (1) is impossible.

Conversely one split prime $p=\pi\bar\pi\in D$ with $(p/r)=-1$ suffices. The first component of $\pi/\bar\pi$ is then a nonsquare. In the cyclic group $\mathbb F_r^\times$ it generates a subgroup containing the entire subgroup of order eight. Choose a power $u$ of this ratio with first component $t$. Then $z=(1+i)u$ reduces to $(b,b)$ modulo $r$, since the components multiply to $2$. Its imaginary coordinate is divisible by $r$ in $R_D$, giving (1). Thus
$$
(1)\text{ is soluble }\quad\Longleftrightarrow\quad
\exists p\in D,\quad p\equiv1\bmod4,\quad(p/r)=-1.
\tag{3}
$$

Let $A$ be the diagonal halting set. Start with $2$ and all primes $3\bmod4$ in $D$. Add split primes in a computable increasing sequence, requiring its $m$-th term to exceed $2^m$. At stage $n$ first choose a fresh prime $r_n\equiv9\bmod16$, larger than all previous chosen primes, congruent to $1$ modulo every previously added split prime. This is possible by Dirichlet's theorem. All previously added split primes are squares modulo $r_n$ by reciprocity. Never invert any $r_n$.

Run the enumeration of $A$ by finite stages, processing each $h\in A$ exactly once after $r_h$ is chosen. For this event add a split prime nonsquare at $r_h$ and congruent to $1$ modulo every other $r_i$ chosen so far. The Chinese remainder theorem and Dirichlet's theorem give all these selections by exhaustive search. Later $r_i$ will impose the same square condition on this prime as on all older split primes.

Additional split primes may be inserted as long as they are squares modulo every $r_i$ so far. We use these to arrange elementary inclusion of the Witt rings. At stage $n$ take the squareclasses of $-1,2$ and all odd primes $\le n$ already inverted. For each assignment of residue signs to this independent list with $-1$ assigned $+1$, insert a new split prime $p$ realizing the signs and satisfying $p\equiv1\bmod r_i$ for all $i\le n$. Choose $p\bmod8$ for the two initial signs, then use quadratic reciprocity, the Chinese remainder theorem and Dirichlet's theorem. None of the $r_i$ is in the list. For the patterns with $-1$ assigned $-1$ the inert primes already give infinitely many realizations by the same argument.

This supplies infinitely many realizations of every character on every finite independent list from the subgroup generated by $-1$ and the inverted primes, by linear extension of characters. The criterion in *When localizing a number ring preserves its Witt theory* gives elementary inclusion. The selection is computable, since the added split primes form an increasing unbounded sequence. Their counting function is $O(\log x)$, so $D$ has density exactly $1/2$.

For each $n$ the two directions above give
$$
n\in A \quad\Longleftrightarrow\quad X^2+r_n^2Y^2=2
\text{ has a solution in }R_D.
$$
Enumeration of rational pairs gives computable enumerability. Every instance at a prime $r$ of the indicated progression is rationally soluble by $(1,1/r)$, which works in every local ring away from $r$. At $r$ use (3) with an auxiliary split prime nonsquare at $r$, allowed as a denominator in $\mathbb Z_{(r)}$. This also gives a rational solution in that local ring.

## 5. Failure of uniformity at three quarters

Fix just one prime $r\equiv9\bmod16$. Let $D_0$ contain $2$, every inert prime in $\mathbb Q(i)$, and exactly the split primes with $(p/r)=1$. It has density $3/4$ by Dirichlet equidistribution, and (1) has no solution. Given a machine index $e$, if it halts on itself at step $s$, add one computably selected split prime larger than $s$ satisfying (3). Otherwise make no change. The resulting set is decidable uniformly in $e$, since for testing a prime $p$ it suffices to simulate $p$ steps. Its density remains $3/4$. By §4 the fixed equation (1) is soluble precisely in the halting case. This proves the nonuniformity claim.

The construction also distinguishes two uses of effectivity. An algorithm for a fixed subring may contain a finite table specific to that subring. Recovering such a table uniformly from a program for membership in the set of inverted primes can itself be undecidable.



---

# Every computably enumerable degree at the quadratic density threshold

Addendum to *A sharp density threshold for one quadratic equation over subrings of the rationals*. Informal proof pending independent verification. We retain $Q(D)$ and $R_D$ from that note.

**Theorem.** For every computably enumerable set $A$ there is a computable $D$ of primes of density $1/2$, containing $2$ and every prime congruent to $3$ modulo $4$, such that

* $A$ reduces injectively to the single family $X^2+r^2Y^2=2$ over $R_D$, with $r$ prime and $r\equiv9\bmod16$,
* $Q(D)$ reduces to $A$ by a positive truth table, meaning a computably produced finite formula in membership tests using only conjunction, disjunction and constants,
* the natural map $W(R_D)\to W(\mathbb Q)$ is elementary.

In particular the truth-table degrees and the Turing degrees of the one-equation problems at this density attain every computably enumerable degree. The Witt rings in the construction all have the same first-order theory as the Witt ring of the rationals. It has the degree of true arithmetic by the real-place argument in the supporting complexity proof. The two comparisons concern different mathematical structures.

## 1. Controlling all the residues in one norm-one group

Use the construction of §4 in the preceding note, replacing the halting set by $A$. As there, add split primes in a strictly increasing sequence growing at least exponentially, and choose each test prime $r_n$ by reciprocity so that every previously added split prime is a square there. At every stage make each newly added split prime larger than the stage number and all previously chosen test primes. Retain all the steps realizing the quadratic residue patterns for the Witt condition. Those steps only use primes square at every test prime chosen so far.

Set $K_0=\mathbb Q(i)$. For each split prime $p$ choose one of the two $p$-adic embeddings of $K_0$ effectively by choosing one root of $-1$ modulo $p$ and lifting it. This identifies the local norm-one group with $\mathbb Q_p^\times$ by projection onto the first coordinate. A global norm-one element integral at all primes outside $D$ is a product of powers of $i$ and ratios $\pi/\bar\pi$ for primes $\pi$ over split primes in $D$.

At stage $n$ add a further finite batch of split primes as follows. Take all split primes $p\le n$ still outside $D$. For all tuples of invertible residues $a_p$ modulo $p^n$, impose only the condition that $a_p$ be square modulo $p$ if $p=r_h$ and $h$ has not yet been processed as a member of $A$. For each allowed tuple add a split prime $P=\pi\bar\pi$ such that
$$
\pi\equiv(a_p,1)\bmod p^n
$$
in the two factors at every listed $p$. Also require $\pi\equiv1$ modulo all remaining test primes already chosen. These conditions are compatible. The Chinese remainder theorem and the ray class prime theorem over $\mathbb Q(i)$ give a prime generator in the required residue class. Indeed choose prime ideals in the ray class of a representative of the desired residues. A generator with precisely those residues is obtained by multiplying the representative by a generator congruent to one. Degree-one prime ideals suffice since those of higher degree have density zero among prime ideals. Thus $P$ can be taken larger than all bounds in the construction.

At each unprocessed test prime the norm $P$ is a square modulo that prime. This follows by multiplying the two components in the congruences, and future test primes give the same property by their choice. Therefore (3) in §4 of the preceding note still yields the stated injective reduction.

Write $V$ for the group of global norm-one elements integral outside $D$, and $\overline V$ for its closure in $\prod_{p\notin D}\mathbb Z_p^\times$ under the first-coordinate convention. All such primes split in $K_0$. The construction gives the exact equality
$$
\overline V=\left\{(a_p): (a_{r_h}/r_h)=1\ \text{for every }h\notin A\right\}.
\tag{4}
$$
Indeed the inclusion from left to right follows from the generator description and the character calculation in §4 of the preceding note. For the reverse inclusion a finite congruence neighborhood involves only finitely many $p$ and finitely many test primes belonging to indices in $A$. Take a sufficiently late stage after all these indices have been processed, and lift the requested residues to that stage's powers, filling in all other entries by $1$. The added ratio $\pi/\bar\pi$ itself meets the neighborhood. This proves (4) without any effective bound on the entry times of elements of $A$.

## 2. Every other torus is dense

In the notation of §1 of the preceding note, let $K\ne K_0$ be quadratic. If $C(K,U)$ were nontrivial there would exist $L/K$ nontrivial, Galois over $\mathbb Q$, with all primes of $D$ split in $K$ splitting completely in $L$. In particular every prime split in $K$ and inert in $K_0$ would have to split completely in $L$, outside finite exceptions.

In $\mathrm{Gal}(LK_0/K)$, the elements acting nontrivially on $K_0$ constitute an entire coset of an index-two subgroup. By Chebotarev all would be trivial on $L$. But this coset generates the whole group, as ratios of its elements give the subgroup. Hence $L=K$, a contradiction. The same reasoning over $\mathbb Q$ rules out a nontrivial obstruction for the split torus $\mathbb G_m$. Thus the binary tests for all these tori reduce to the local tests of §2 there.

The higher-rank argument in §3 there also goes through. For each nonsquare rational $\Delta$ there are infinitely many primes in $D$ inert in $\mathbb Q(\sqrt\Delta)$, since simultaneous inertness in this field and $K_0$ is possible, including when the fields coincide. In rank four with square determinant use any good prime of $D$, where both spin factors are split. With nonsquare determinant the spin group is simple over $\mathbb Q$ up to central subgroups, since the two geometric simple factors are exchanged by Galois. At any good odd prime it is noncompact by isotropy, which suffices for strong approximation. Hence all the nonbinary decisions are computable without querying $A$.

## 3. The remaining binary test is positive in the prescribed set

Suppose the rational change of coordinates leads to $N_{K_0/\mathbb Q}(z)=a\ne0$ with rational reference $z_0$. At every $p\notin D$, write $t$ for the first component of the norm-one parameter, so its components are $(t,t^{-1})$. The allowed set $\Omega_p$ of parameters for integrality in the original coordinates is compact open. Outside a computable finite set $S$ of noninverted primes, $\Omega_p=\mathbb Z_p^\times$. The integer valuations of $t$ on each $\Omega_p$ for $p\in S$ are effectively bounded. Indeed integrality and the affine coordinate formulas bound the denominators of both components of $z/z_0$. One may also search for a bound by $p$-adic decision and compactness.

For each tuple of possible valuations $e_p$ at $S$ choose an effective global parameter
$$
t_0=\prod_{p\in S}(\lambda_p/\bar\lambda_p)^{e_p},
$$
where $\lambda_p$ is a Gaussian prime over $p$ of valuation one in the chosen first component. This parameter has valuation zero at all other noninverted primes. Every global parameter with the given valuations and zero valuations elsewhere outside $D$ is $t_0 v$ for $v\in V$.

For each $p\in S$ check the allowed set of unit factors $v_p$ with $t_0 v_p\in\Omega_p$. Reject the branch if any is empty. If $p=r_h$ and the allowed unit factors contain no square modulo $p$, require the positive test $h\in A$. These local tests are effective by $p$-adic decision. The test primes are recognizable by their increasing computable enumeration. No other conditions are needed. Indeed by (4) the corresponding open set in the product of unit groups meets $V$ precisely under these conditions.

Conjoin the required membership tests on each branch and disjoin the finitely many branches. This is a positive truth table as claimed. All the rings in question are computable, hence all their one-equation problems are computably enumerable by enumeration of tuples. This gives both assertions on degrees.


---

# One split conic family and the image of the unit group

Research note. Informal proof pending independent verification. Compare [Miller's work on HTP-complete subrings](https://arxiv.org/abs/1907.03147) and the nonsplit case in *A sharp density threshold for one quadratic equation over subrings of the rationals*.

Let $D$ be a computable set of rational primes and $R_D=\mathbb Z[p^{-1}:p\in D]$. Consider two problems.

* $U(D)$ asks whether $c\bmod m$ is the image of a unit of $R_D$, where $m\ge1$ is supported on primes outside $D$ and $\gcd(c,m)=1$.
* $S(D)$ asks whether an integral polynomial of degree at most two in two variables with square discriminant of its homogeneous quadratic part has a zero in $R_D^2$. Include discriminant zero.

**Theorem.** $U(D)$ reduces many-one to $S(D)$, and $S(D)$ reduces by a positive truth table to $U(D)$. If $D$ has positive upper density, both problems are decidable. At density zero every computably enumerable truth-table degree occurs, even for the family
$$
2X^2+rXY=1,\qquad r\text{ prime}.
\tag{1}
$$
All these degrees occur with $2\in D$ and $W(R_D)\to W(\mathbb Q)$ elementary.

## 1. Reduction to units

An instance of $U(D)$ is precisely the split conic
$$
X(c+mY)=1.
$$
Conversely, for a quadratic polynomial with nonzero square discriminant, translating the center and clearing denominators converts the equation to $L_1L_2=N$ for affine integral linear forms whose linear parts have nonzero determinant $M$, with $N\in\mathbb Z$. The case $N=0$ is linear on either component. Otherwise distribute the prime factors of $N$ outside $D$ between two integer divisors $a,b$ with $ab=N$, taking all inverted prime powers in one factor. The possible values of $L_1,L_2$ are
$$
(a u,b u^{-1}),\qquad u\in R_D^\times
$$
for the resulting finitely many choices. Cramer's rule gives coordinates in $R_D$ exactly when the two numerators vanish modulo the part $m$ of $|M|$ supported outside $D$. Enumerate $u\bmod m$ in the finite unit group and use $U(D)$ for the admissible residues. This is a finite disjunction of positive tests. For $m=1$ there is no condition.

The case of zero discriminant follows by an integral unimodular change of variables reducing the homogeneous part to a multiple of a single square. The equation is then univariate, or a congruence in one variable modulo the noninverted part of the linear coefficient of the other. Linear equations are decidable directly. This proves the reductions.

For positive upper density $d$ of $D$, write $H_m$ for the image of the unit group modulo $m$. Every prime of $D$ lies in $H_m$ upon reduction. By equidistribution of primes the index of $H_m$ is at most $1/d$. Choose a modulus $m_0$ maximizing the index. For $l=\mathrm{lcm}(m,m_0)$ the subgroup $H_l$ is contained in the inverse image of $H_{m_0}$ and has the same index, hence equals that inverse image. Its projection gives $H_m$. The single finite table $H_{m_0}$ suffices for all decisions, nonuniformly in $D$. At upper density greater than $1/2$ every image is full.

## 2. Prescribing all unit images simultaneously

Let $A$ be any computably enumerable set. Construct increasing sequences of distinct test primes $r_n$ and inverted odd primes, interleaved so that each new prime exceeds every preceding choice and the stage number. Require also that the $j$-th inverted odd prime exceed $2^j$. Start with $2$ inverted. At stage $n$ first choose $r_n$ such that
$$
r_n\equiv1\bmod8,\qquad 2\text{ is a square but not a fourth power modulo }r_n,\qquad
r_n\equiv1\bmod p
$$
for every odd prime $p$ already inverted. Never invert a test prime.

To see existence, let $F=\mathbb Q(\zeta_8,\sqrt[4]2)$. The extension over $\mathbb Q(\zeta_8)$ is quadratic, since $\mathbb Q(\sqrt[4]2)$ is nonnormal and cannot be a subfield of an abelian extension. Its nonidentity automorphism is central in $\mathrm{Gal}(F/\mathbb Q)$, since the subgroup is normal of order two. The field $F$ is unramified outside $2$ and is disjoint from every cyclotomic field of odd conductor, since their intersection is unramified at all finite primes and hence trivial by Minkowski. Chebotarev gives primes with this automorphism on $F$ and trivial Frobenius in the cyclotomic field of conductor the product of the previously inverted odd primes. They meet all the requirements. The selection is effective by search using modular arithmetic. Quadratic reciprocity now makes every previously inverted prime square modulo $r_n$, as is $-1$.

Run an enumeration of $A$ in finite stages. At stage $n$, for every modulus $1\le m\le n$ and every $c\in(\mathbb Z/m)^\times$, insert a fresh prime $p\equiv c\bmod m$ whenever the following is true. For each $r_h\mid m$ with $h$ still absent from the enumeration, $c$ is square modulo $r_h$. Require also $p\equiv1$ modulo every already chosen test prime not dividing $m$. The Chinese remainder theorem and Dirichlet's theorem give all these choices. No future test prime can divide $m$ by the stage bound. This defines a computable $D$ of density zero. The stage rule applies to moduli supported on inverted primes too.

For a modulus supported outside $D$ we have the exact formula
$$
H_m=\{c\in(\mathbb Z/m)^\times\mid (c/r_h)=1
\text{ whenever }r_h\mid m,\ h\notin A\}.
\tag{2}
$$
Necessity holds for every generator of the unit group. For sufficiency wait until all indices belonging to $A$ whose test primes divide $m$ have appeared. At a later stage an inverted prime in the requested class is inserted. In particular $U(D)$ reduces to $A$ by conjunctions of finitely many membership tests.

For $r=r_h$, the left factor $X$ in $X(2X+rY)=1$ has to be a unit with $2X^2\equiv1\bmod r$. Conversely such a unit always suffices since $Y=(X^{-1}-2X)/r$. Both roots of $2X^2=1$ modulo $r$ are nonsquares by the choice of $r$. Hence (2) gives
$$
h\in A \quad\Longleftrightarrow\quad 2X^2+r_hXY=1
\text{ is soluble in }R_D.
$$
Each of these particular instances is soluble over every local ring of $R_D$. Away from $r_h$ use $X=1$, and at $r_h$ lift either root by an integer nonzero modulo $r_h$. This proves the degree assertion via §1.

Finally, each finite collection of quadratic residue conditions on $-1,2$ and the inverted odd primes is imposed by a residue class modulo $8$ times a product of inverted odd primes. This modulus has no test prime factors. The construction inserts infinitely many primes in that class. By extension of characters, the criterion in *When localizing a number ring preserves its Witt theory* applies. This proves the Witt assertion.

The comparison with the nonsplit case is exact for positive upper density. The split problem is decidable for each such fixed localization, whereas a single diagonal nonsplit family can already be complete at density one half.


---

# Undecidability at density one half with dense splitting in every quadratic field

Addendum to *A sharp density threshold for one quadratic equation over subrings of the rationals*. Informal proof pending independent checking. Here positive density of split inverted primes in every quadratic field is compatible with undecidability. The obstruction moves with the field. We give the construction and a separate elementary explanation for the different role of varying fields.

## 1. The assertion

There exists a computable set $D$ of rational primes containing $2$ and every prime congruent to $1$ modulo $3$, with density $1/2$, on which the family
$$
\bigl(1+2r+3rX\bigr)^2+3rY^2=1,\qquad
r\text{ prime},\quad r\equiv1\bmod8,\quad r\equiv-1\bmod3
\tag{1}
$$
is computably enumerable complete over $R_D=\mathbb Z[p^{-1}:p\in D]$. In the reduction all parameters $r$ are outside $D$. Every instance has a rational solution and solutions in each local ring of $R_D$. The inclusion $W(R_D)\to W(\mathbb Q)$ is elementary.

In particular for **every** quadratic field the split primes in $D$ have lower density at least $1/4$ among all primes, by Chebotarev applied to its compositum with $\mathbb Q(\sqrt{-3})$. For any one fixed quadratic field the corresponding binary norm equations in arbitrary affine integral models are decidable here, as shown in §4. This contrasts with the fixed Gaussian field in the earlier construction.

## 2. An exact criterion

Assume $D$ contains $2$ and all primes $1\bmod3$, with $3,r\notin D$. Let $r$ satisfy the congruences in (1), and put $K=\mathbb Q(\omega)$ with $\omega^2=-3r$. The norm equation $x^2+3ry^2=1$ is supplemented in (1) by
$$
x\equiv-1\bmod3,\qquad x\equiv1\bmod r.
\tag{2}
$$
Indeed $1+2r$ reduces to $-1$ modulo $3$ and $1$ modulo $r$, and the two moduli are coprime.

**Criterion.** A solution exists exactly when some odd prime $p\in D$ with $p\equiv-1\bmod3$ is split in $K$. Equivalently some such prime has $(r/p)=-1$, by the character of $\mathbb Q(\sqrt{-3})$.

For necessity write the norm-one element $x+y\omega$ as $(a+b\omega)/(a-b\omega)$ with coprime integers $a,b$, using Hilbert 90 or rational parametrization. Thus
$$
N=a^2+3rb^2,\qquad x=(a^2-3rb^2)/N,\qquad y=2ab/N.
$$
At $3$ the condition $x\equiv-1$ forces $3\mid a$, whence $v_3(N)=1$. At $r$ the condition $x\equiv1$ forces $r\nmid a$, whence $r\nmid N$. These follow by direct reduction, cancelling one prime factor when it divides $a$. Since $3r\equiv3\bmod8$, the valuation at $2$ of $N$ is zero or two, the latter when both $a,b$ are odd. But
$$
N/3\equiv r b^2\equiv-1\bmod3.
$$
It follows that some odd $p\equiv-1\bmod3$ divides $N$. It is distinct from $r$, and $p\nmid ab$ by coprimality. Hence $-3r$ is square modulo $p$ and $y$ has a denominator at $p$, proving necessity.

For sufficiency take such a split $p$, a prime ideal $\mathfrak p$ of $K$ over it and the ramified prime $\mathfrak q$ over $3$. By the prime ideal theorem in ideal classes choose a degree-one prime ideal $\mathfrak l$ in the inverse class of $\mathfrak p\mathfrak q$, above a prime $\ell$ different from $2,3,p,r$. Write
$$
\mathfrak p\mathfrak q\mathfrak l=(\alpha),
\qquad \alpha=(a+b\omega)/2,\qquad a^2+3rb^2=12p\ell.
$$
Here $\mathcal O_K=\mathbb Z[(1+\omega)/2]$, as $-3r\equiv1\bmod4$. The norm equality forces $3\mid a$, $3\nmid b$ and $r\nmid a$. Dividing by $3$ and reducing modulo $3$ gives $p\ell\equiv r b^2\equiv-1$, so $\ell\equiv1\bmod3$. This places the auxiliary prime in $D$ automatically.

Now $\alpha/\bar\alpha=x+y\omega$ is given by the same formulas. Cancellation at $3$ gives integrality there and $x\equiv-1$. At $r$ the denominator is a unit and $x\equiv1$. Every possible remaining denominator lies in $D$, so (2) holds in $R_D$ and yields a solution. This proves the criterion.

## 3. Choosing the primes

Start with $2$ and all primes $1\bmod3$ inverted. Fix the diagonal halting set $A$. At stage $n$ choose a new test prime $r_n$ of the indicated progression, larger than all previous test primes and previously added odd primes $p\equiv-1\bmod3$, with $r_n\equiv1\bmod p$ for each such $p$. Here and below these prime choices are computable by the Chinese remainder theorem, Dirichlet's theorem and search. Keep all $r_n$ and $3$ outside $D$.

Enumerate $A$ in finite stages and process each index $h$ when enumerated and after $r_h$ is chosen. Insert a fresh odd prime $p\equiv-1\bmod3$ nonsquare modulo $r_h$ and square modulo all other test primes chosen so far. Require successively inserted primes to increase and the $j$-th to exceed $2^j$. One may also insert one such prime per stage square modulo every current test prime to guarantee unbounded enumeration. Reciprocity gives precisely the desired values of $(r_i/p)$ because $r_i\equiv1\bmod4$. Future test primes are square modulo all these added primes by construction.

The inserted primes are a computable set of density zero. By the criterion $r_h$ gives an affirmative instance exactly for $h\in A$. Solubility is computably enumerable by enumeration of pairs. Over the rationals take $x=1,y=0$, which works in every localization away from $3$ since $X=-2/3$. At $3$ take $x=-1,y=0$. This gives $X=(-2-2r)/(3r)$ integral at $3$ for the prescribed progression. Hence each instance is locally soluble in the stated sense.

Since $3$ is never inverted, no squareclass generated by $-1$ and the inverted primes equals the class of $-3$. Every independent list of such classes stays independent on adjoining the class $-3$. Chebotarev therefore supplies every quadratic character pattern infinitely often among the primes splitting in $\mathbb Q(\sqrt{-3})$, all of which are inverted. Apply *When localizing a number ring preserves its Witt theory*.

## 4. Each quadratic field separately

Fix a quadratic field $K'$. For any nontrivial obstruction $C(K',U)$ of §1 in *A sharp density threshold for one quadratic equation over subrings of the rationals*, the associated abelian extension $L/K'$ is Galois over $\mathbb Q$. Every prime splitting in both $K'$ and $\mathbb Q(\sqrt{-3})$ must split completely in $L$, outside finite exceptions. Chebotarev forces
$$
L\subset K'(\sqrt{-3}).
$$
Thus each quotient has order at most two. The maximal quotient argument of that note gives a single finite table for binary norm equations for this fixed $K'$. The construction in §3 shows that these finite data need not be obtainable uniformly as $K'$ varies.


---

# Finite residue tests

The check compares 9,253 pairs of primes and 161 pairs of roots.
~~~javascript
"use strict";

// Finite arithmetic checks for the two binary families.
// The tests cover residue obstructions only. They cannot test undecidability.
const assert = require("node:assert/strict");

function prime(n) {
  if (n < 2) return false;
  for (let d = 2; d * d <= n; d++) if (n % d === 0) return false;
  return true;
}
function residue(a, p) {
  return (a % p + p) % p;
}
function gaussianGenerator(p) {
  for (let a = 1; a * a < p; a++) {
    const b = Math.sqrt(p - a * a);
    if (Number.isInteger(b)) return [a, b];
  }
  throw new Error("No Gaussian generator");
}
function squareTable(p) {
  const squares = new Uint8Array(p);
  for (let a = 1; a < p; a++) squares[a * a % p] = 1;
  return squares;
}

const splitPrimes = new Map();
for (let p = 5; p < 1500; p += 4)
  if (prime(p)) splitPrimes.set(p, gaussianGenerator(p));

let pairs = 0, yes = 0, no = 0, rootPairs = 0;
for (let r = 9; r < 5000; r += 8) {
  if (!prime(r)) continue;
  const squares = squareTable(r);
  let fourthPower = false;
  const roots = [];
  for (let x = 1; x < r; x++) {
    const xx = x * x % r;
    if (xx * xx % r === 2) fourthPower = true;
    if (2 * xx % r === 1) roots.push(x);
  }
  assert.equal(roots.length, 2);
  for (const x of roots) assert.equal(Boolean(squares[x]), fourthPower);
  rootPairs++;

  if (r % 16 !== 9) continue;
  for (const [p, [a, b]] of splitPrimes) {
    if (p === r) continue;
    // (a+ib)/(a-ib) = (A+iB)/p. Only the numerator matters
    // when checking for a zero imaginary or real component.
    const A = residue(a*a - b*b, r), B = 2*a*b % r;
    let x = 1, y = 1, found = false;
    // The reduction of a norm-one element has order dividing r-1.
    for (let k = 0; k < r - 1; k++) {
      if (!x || !y) { // Gaussian units allow switching components.
        found = true;
        break;
      }
      [x,y] = [residue(x*A-y*B, r), (x*B+y*A) % r];
    }
    assert.equal(found, !squares[p % r], "r=" + r + " p=" + p);
    pairs++;
    if (found) yes++;
    else no++;
  }
}
console.log({pairs, yes, no, rootPairs});
~~~


---

# When localizing a number ring preserves its Witt theory

Research note. Informal proof pending independent audit and broader priority checks. The argument uses the extension lemma in *The first-order theory of the Witt ring of a number field* and the finite tuple criterion in *Extending finite tuples of squareclasses*.

## A criterion involving only quadratic characters

Let $k$ be any number field. Let $D$ be an arbitrary set of finite places of odd residue characteristic, and invert the primes of $D$ and all dyadic primes. Concretely, put

$$
R_D=\{x\in k\mid \nu_v(x)\ge0\text{ for every odd finite }v\notin D\}.
$$

This is a localization of the ring of integers, since the ideal class group is finite. Define

$$
U_D=\{a\in k^\times/k^{\times2}:\nu_v(a)\equiv0\pmod2
\text{ for every odd finite }v\notin D\}.
$$

Give $U_D$ the restriction of the squareclass structure $\mathcal V_k=(k^\times/k^{\times2},\cdot,1,-1,Z)$ in which $Z(a,b)$ means the quaternion $(a,b)$ splits.

**Theorem.** The following are equivalent.

1. For every finite independent list $a_1,\dots,a_s\in U_D$ and every list of $s$ quadratic residue bits, infinitely many primes of $D$ realize those bits on the $a_i$. Ignore primes dividing the chosen representatives. Include the empty list, so $D$ must be infinite.
2. The inclusion $U_D\subseteq\mathcal V_k$ is elementary.
3. The natural map of Witt rings $W(R_D)\to W(k)$ is an elementary embedding.

When these hold, $U_D$ is isomorphic to $\mathcal V_k$ and $W(R_D)$ is isomorphic to $W(k)$. The isomorphisms need not be the inclusions. Here $W(R_D)$ is the classical Witt ring of nonsingular symmetric bilinear forms on finite projective modules.

In particular the Witt ring of the semilocalization of $\mathcal O_k$ at **any finite set of odd primes** embeds elementarily into the Witt ring of its fraction field and is isomorphic to it. This applies to $\mathbb Z_{(p)}$ for every odd prime $p$.

## 1. Realizing squareclasses with restricted prime support

Assume condition 1. Let $S$ consist of the archimedean places, the dyadic places and finitely many places in $D$. The quadratic characters of

$$
C_S=J_k/\left(k^\times J_k^2\prod_{v\notin S}\mathcal O_v^\times\right)
$$

are given by the finite group $k(S,2)$ of squareclasses of even valuation at every finite place outside $S$. In particular $k(S,2)\subset U_D$. By condition 1 on a basis of $k(S,2)$, every element of $C_S$ is the class of a uniformizer idèle at infinitely many primes of $D$ outside $S$. Indeed the value of each quadratic character on such a prime is exactly the residue bit of its defining class.

Take any local classes prescribed on $S$, and form the idèle $c$ with those components and $1$ elsewhere. Choose $w\in D\setminus S$ representing its class in $C_S$. The quotient has exponent two, so the product of $c$ and the uniformizer idèle at $w$ is trivial in $C_S$. It follows that some global $y$ realizes the prescribed classes and has odd valuation outside $S$ only at $w$. Thus $y\in U_D$. Moreover if the local Hilbert symbols of $c$ with a class $a\in k(S,2)$ multiply to $+1$, then $a$ is locally square at $w$.

Apply this observation to the one-element extension lemma for squareclasses. For an old tuple in $U_D$ all odd places where any pairing is nonzero are in $D$, since local unit pairs have trivial symbol. At each odd place outside $D$ the tuple has totally isotropic image. No count of such a type is needed. Condition 1 guarantees all compatible nonexceptional types already occur infinitely often **inside** $D$. Thus all new exceptional types in the extension lemma may be assigned to places of $D$. Include every odd place with some old odd valuation in $S$. The preceding paragraph gives an independent new class in $U_D$ realizing the required extensions, since the reciprocity conditions force the new auxiliary prime to split in all old square roots. All dependent extensions stay inside $U_D$ as well.

This gives back-and-forth between $U_D$ and $\mathcal V_k$ preserving exact finite data, starting with any tuple in $U_D$ matched to itself. Consequently for each finite tuple there is an isomorphism from $\mathcal V_k$ onto $U_D$ fixing that tuple. In particular condition 2 holds.

## 2. Necessity for the squareclass inclusion

Suppose condition 2 holds. A place with nontrivial local squareclass space is interpretable in $\mathcal V_k$ using quaternion supports. Recall the construction. Quaternion classes are pairs modulo isometry of their four-dimensional norm forms, and addition uses a common first entry in a quaternion presentation. They correspond to finite even sets of finite and real places. Asking whether a class is $(a,b)$ for some $b$ tests that $a$ be nonsquare throughout its support. Weak approximation then defines inclusion of supports. Two-element supports are the minimal nonempty ones, and stars of three pairwise intersecting edges having nonzero sum encode single places. See *Naming prime classes recovers arithmetic from quadratic forms* and *Extending finite tuples of squareclasses* for details.

Now take the independent list of condition 1. In $\mathcal V_k$, there are arbitrarily many distinct odd finite places at which the requested local pattern occurs, by Chebotarev. Express this assertion for each finite cardinality, also requiring that at each place there are some two classes with nontrivial Hilbert pairing there. The latter is true by local nondegeneracy and weak approximation. These are first-order statements with the given list as parameters. By elementarity they have witnesses in $U_D$, and the same witnesses satisfy the stated formulas in $\mathcal V_k$. A place admitting such a pair from $U_D$ must lie in $D$ if it is odd and finite. Hence the requested pattern occurs at infinitely many places of $D$, and deleting the finite supports of representatives has no effect. This proves condition 1.

## 3. The image of the Witt ring

The natural map is injective. If a nonsingular form on a projective module becomes Witt trivial generically, intersect a generic Lagrangian with the module. The intersection is saturated and of half rank, and is a direct summand since the ring is Dedekind or a field. It equals its own orthogonal complement by the generic equality and saturation. The original form is therefore metabolic.

Each $a\in U_D$ supplies the one-dimensional class $\langle a\rangle$ in this image. Choose a fractional $R_D$-ideal $J$ with $\nu_v(J)=-\nu_v(a)/2$ at each prime of $R_D$. The pairing $a x y$ on $J$ is unimodular, since $aJ^2=R_D$. Conversely every class in the image admits a diagonal presentation by units locally at each odd prime outside $D$, by nonsingularity and invertibility of two. Thus the signed discriminant of any even-dimensional class in the image belongs to $U_D$.

Assume condition 1. We claim the image is generated as a ring by the classes $\langle a\rangle$ with $a\in U_D$. Given $x$ in the image, subtract its dimension parity and a binary Pfister form with the remaining signed discriminant. This leaves a class $y\in I^2(k)$ with local unit presentations at all odd primes outside $D$. Its Clifford invariant has support only in $D$, the dyadic places and the real places.

We can realize this Clifford invariant by a quaternion $(a,b)$ with both $a,b\in U_D$. First apply §1 to choose $a$ locally nonsquare throughout its finite even support. Enlarge $S$ to include every odd place where $a$ has odd valuation, all of which belong to $D$. Specify local classes $b_v$ on $S$ for which $(a,b_v)$ is nonsplit precisely on the desired support. This is possible by local nondegeneracy, and the product of the signs is positive by evenness. Thus the auxiliary prime in §1 for realizing $b$ splits in $\sqrt a$. No extra quaternion ramification occurs. This proves the claim about the Clifford invariant.

Subtracting the two-fold Pfister form for $(a,b)$ now leaves a class with zero finite components and real signatures divisible by eight. For each real place choose $s\in U_D$ with negative sign there and positive signs at all other real places by §1. Four times the binary form $\langle1,-s\rangle$ has signature eight there and zero elsewhere and vanishes at all finite completions. These forms account for the entire remaining class by Hasse–Minkowski, proving the ring generation statement.

## 4. Elementarity for the full ring

An isomorphism from $\mathcal V_k$ onto $U_D$ as constructed in §1 takes any finite tuple to another with identical finite data. On that tuple it agrees with an automorphism of $\mathcal V_k$ by the orbit criterion. Such an automorphism induces a dimension-preserving automorphism of $W(k)$ by applying it to diagonal entries. This follows from the binary isometry description and cancellation.

Consequently our isomorphism onto $U_D$ induces a well-defined injective ring map of $W(k)$ into itself. On each finite list of forms it agrees with an automorphism. Its image is exactly $W(R_D)$ by §3. It is elementary because truth on each tuple of parameters is preserved by the corresponding automorphism. Thus condition 1 implies condition 3.

Conversely, in $W(k)$ the squareclass structure is interpreted by $I/I^2$ with the distinguished $2$ modulo $I^2$, and $Z$ detected by vanishing of the product modulo $I^3$. All these ideals are definable as shown in *Extending finite tuples of squareclasses*. If condition 3 holds, the interpretation restricts to an elementary substructure on the images of the even-dimensional forms from $W(R_D)$. Those images are exactly $U_D$ by the discriminant and rank-one projective module argument in §3. This proves condition 2.

## 5. Dense and sparse examples

* For cofinite $D$, condition 1 follows immediately from Chebotarev. This gives the semilocal assertion.
* There are computable $D$ of density zero giving elementary embeddings. Enumerate every independent finite list of global squareclasses and every bit pattern infinitely often. At step $n$ choose a new prime of increasing norm greater than $2^n$ realizing the pattern by Chebotarev. The resulting set is computable by the increasing norms and satisfies the stronger test with all global lists. In particular the corresponding ring of integers has only a sparse set of inverted odd primes.
* Take a finite Galois extension $F/k$ and let $D$ be the odd primes splitting completely in $F$. Then condition 1 holds exactly when every nontrivial quadratic subextension of $F/k$ ramifies at some odd finite place. Indeed any such place is outside $D$. Under this assumption the multiquadratic extension generated by any independent list from $U_D$ is linearly disjoint from $F$, since a nontrivial intersection would contain a quadratic field unramified at every odd place outside $D$. Chebotarev gives all required patterns. If the assumption fails, a defining class of an offending quadratic subextension lies in $U_D$ but is square at every prime of $D$.

For instance, over $\mathbb Q$ inverting $2$ and all odd primes split in $\mathbb Q(\sqrt5)$ gives an elementary Witt subring of $W(\mathbb Q)$. Inverting $2$ and all primes congruent to $1$ modulo $4$ fails the criterion, since the nontrivial class of $-1$ is locally square throughout that set.


---

# Extending finite tuples of squareclasses

Informal follow-up to *The first-order theory of the Witt ring of a number field* and *Naming prime classes recovers arithmetic from quadratic forms*.

The squareclass structure $\mathcal V_k=(k^\times/k^{\times2},\cdot,1,-1,Z)$ remembers whether a quaternion algebra is split through the predicate $Z$. Here $k$ is any global field of characteristic different from two. For a tuple $a$ including $-1$, define its data to be

* its global space of linear relations over $\mathbb F_2$,
* the multiset of its local isometry types at real and dyadic places,
* the multiset of its local isometry types at odd finite places where some pairing of tuple entries is nontrivial.

The local isometry type records the whole local squareclass space with its Hilbert pairing, together with the distinguished $-1$ and ordered tuple. Complex places are omitted. Each multiset is finite.

**Proposition.** For two such fields $k,k'$ and tuples $a,a'$ of equal length the following are equivalent.

1. The finite data agree.
2. There is an isomorphism of the squareclass structures taking $a$ to $a'$.
3. The two tuples satisfy exactly the same first-order formulas in the indicated language.

Whenever the data agree and the fields have their standard effective presentations, an isomorphism as in assertion 2 can be computed.

## 1. Proof for squareclasses

The extension lemma of *The first-order theory of the Witt ring of a number field* applies in both directions. The pairing constraints for an additional independent squareclass use only the old finite data. Actual real and dyadic coordinates in the extension lemma may be transported through the chosen local isometries. Every old odd exceptional type has the same number of occurrences on both sides. Every nonexceptional type compatible with global relations occurs infinitely often on both sides by Chebotarev. The reciprocity sums for the new class are the same. Therefore any one-element extension of either tuple can be matched in the other structure with the new data again equal. Alternating the two enumerations gives a back-and-forth isomorphism. For effectivity one can search for the next matching element by enumeration and exact finite-data comparison.

An isomorphism preserves all formulas. Conversely the data are first-order detectable. As shown in *Naming prime classes recovers arithmetic from quadratic forms*, quaternion classes, their supports with inclusion, and the two-element supports called edges are interpretable in the squareclass language. One can recover **all** points without discarding an anchor. Take triples of pairwise meeting distinct edges whose sum is nonzero, modulo having the same set of edges meeting all three, with equality counted as meeting. Such triples encode exactly the points of the support set, because their three edges form a star. Membership of a point in a finite even support means that some edge of its star is contained in that support.

At a point $v$, the local squareclass of $a$ is nontrivial if and only if $v$ belongs to the support of $(a,b)$ for some global $b$. This follows from the local nondegenerate pairing and weak approximation. Thus equality in the local squareclass space and its pairing are interpretable, the latter directly by support membership. The local space itself is exhausted by global elements, by weak approximation. The dimension is one at real places, two at odd finite places and at least three at dyadic places. Finite local isometry types with marked tuple are expressible by giving a finite table. The finitely many counts can be asserted exactly, excluding any unlisted real, dyadic or exceptional place by a universal clause. Global linear relations are already equations. Hence each data set has a first-order description. This proves the proposition.

The proof also permits finitely many named finite even supports. Add membership bits in them to each local type and count all odd types having a positive membership bit even if the old symbol bits vanish. In the extension lemma the finitely many marked places are included in the prescribed local data. Each unmarked nonexceptional type still has infinite supply. One can also retain arbitrary fixed integer labels at real places, matching the real places once at the start and preserving the chosen matching throughout the construction.

The resulting model is atomic. In fact, the finite formula specifying the data of an actual tuple implies every formula in its type, since this implication holds in the given structure by the orbit criterion. Every countable atomic model is prime. In the squareclass sort the algebraic closure of a finite tuple is exactly the linear span of the tuple and $-1$. For any element outside this span, take the prescribed one-element extension data and vary the auxiliary prime in the extension lemma. Chebotarev permits infinitely many choices outside any previously used finite set. Taking even valuations at the other fresh primes gives infinitely many distinct matching squareclasses, hence an infinite orbit. The span itself is definable element by element by group terms.

## 2. The full Witt ring, including fields with real places

The signature homomorphisms to $\mathbb Z$ lead to undecidability in the presence of real places. Nevertheless orbit equivalence of finite tuples under all ring automorphisms remains decidable. To treat the full automorphism group one must allow automorphisms moving one-dimensional forms to higher-dimensional representatives.

Let $W=W(k)$, let $I$ be its fundamental ideal, and put

$$
V=I/I^2,\qquad B=I^2/I^3,\qquad T=\ker(\operatorname{sign})\cap I^2.
$$

Here $\operatorname{sign}$ records every real signature, with empty list for a nonreal field. The standard identifications are the signed discriminant $V\simeq k^\times/k^{\times2}$ and Clifford invariant $B\simeq\operatorname{Br}(k)[2]$. Multiplication $V\times V\to B$ is the quaternion symbol. We record the details needed in this setting.

* On $I^2$, the kernel of the Clifford invariant is $4I=I^3$. Indeed locally at the finite places, zero Clifford invariant on $I^2$ implies zero Witt class by local classification. At real places $I^2$ has signatures in $4\mathbb Z$, and the Clifford bit is the signature divided by four modulo two. Hence a class in the kernel has signatures in $8\mathbb Z$. These can be matched by $4y$ for $y\in I$ by weak approximation on signs. All finite components of $4y$ vanish because $I^3$ vanishes over nonarchimedean completions. Hasse–Minkowski gives equality. Conversely products of three elements of $I$ have zero Clifford invariant by the same local description. Surjectivity follows from the quaternion classification and the two-fold Pfister forms.
* It follows that $T$ maps injectively to $B$, is killed by two, and satisfies $IT=0$. Indeed the products are in $I^3$ with zero signatures. Thus relations between elements of $T$ can be tested in $B$.
* The ideal $I$ is definable in the pure ring language. With no real places it is the set $x^3=0$. A real place exists exactly when $8\ne0$ in $W$. In that case quotient by the definable ideal $4x=0$ to obtain the signature image, the ring of integer tuples whose coordinates agree modulo two. This quotient and its single-coordinate maps are described in §6 of *Exact complexity of equations and first-order truth in a nonreal global Witt ring*. An element belongs to $I$ if its image in one, equivalently every, coordinate is divisible by two. Each coordinate is represented by an element of the signature quotient whose annihilator is maximal among annihilators of nonzero elements. Equality of that coordinate to a fixed integer $n$ is expressed by $e(x-n)=0$ in the quotient for the chosen representative $e$.
* The ideal $I^2$ is defined by $\exists u,v,y\in I$ with $x=uv+4y$. Indeed the Clifford invariant of any such class is realized by a single quaternion, and the kernel is $4I$. Thus $V,B$ and the multiplication pairing are interpretable. The distinguished $-1$ in $V$ is represented by $2$ in $I$. At a real coordinate the local squareclass of $x\in I$ is read from its signature modulo four, with residue two corresponding to negative sign. This identifies the real coordinates of the signature quotient with the real points interpreted using $V$, since weak approximation separates different orderings.

## 3. A test for matching arbitrary tuples of Witt classes

For a tuple $w=(w_1,\ldots,w_m)$ in $W$, record the dimension parities $\varepsilon_i\in\{0,1\}$ and let $u_i=w_i-\varepsilon_i$. Record the data in §1 for the tuple of images of $u_i$ in $V$, with the extra entry $u_0=2$ representing $-1$. Attach to each real place the integer signatures of the $w_i$.

For every vector $\lambda$ of a fixed row-reduced basis of the global relation space of these $V$-entries, the element

$$
c_\lambda=\sum_{i=0}^m \lambda_i u_i
$$

belongs to $I^2$, taking $\lambda_i$ as ordinary zeros and ones. Mark its image in $B$ by the corresponding finite even support. Use these supports as the extra membership bits in §1. These are all the additional data.

**Theorem.** Two Witt tuples over global fields of characteristic different from two are carried to one another by a ring isomorphism exactly when these data agree. This is also equivalent to having the same first-order type. In particular their orbit problem within any one field is decidable, and the Witt rings are atomic prime models of their respective theories.

**Proof.** The data are first-order detectable by §§1–2. Suppose they agree. By the construction of §1 there is a squareclass isomorphism preserving the indicated quaternion supports and matching the real places with their specified signature labels. Use the binary isometry description to extend it additively to diagonal forms. Isometries are generated by binary replacements as proved in *Naming prime classes recovers arithmetic from quadratic forms*. Hyperbolic planes are preserved, as is tensor multiplication. This gives a ring isomorphism $g$ carrying one-dimensional forms to one-dimensional forms, inducing the required maps on $V$ and $B$.

Let $t_i=u_i'-g(u_i)$ in the target ring. These elements belong to $T'$ by equality of the recorded squareclasses and signatures, and $t_0=0$. For each basis relation, $\sum\lambda_i t_i$ has trivial Clifford invariant by the marked supports. Hence it vanishes by injectivity on $T'$. As $2T'=0$, this gives an $\mathbb F_2$-linear function on the span of the target squareclasses, sending the class of $u_i'$ to $t_i$ and killing the distinguished $-1$. Extend it to a linear map $A:V'\to T'$.

For $x\in W'$ write $\bar x$ for the image of $x-\varepsilon(x)$ in $V'$. The formula

$$
\Phi(x)=x+A(\bar x)
$$

defines a ring automorphism. For addition, the only correction to linearity of the bar is the class of $2$, killed by $A$. For products, $\overline{xy}=\varepsilon(x)\bar y+\varepsilon(y)\bar x$, and $I'T'=0$. The map fixes $1$ and is its own inverse since $T'\subset I'^2$ and $2T'=0$. Thus $\Phi g$ carries the given tuples to one another. This proves the theorem. $\square$

The construction is effective on standard presentations. A computable basis for the remaining squareclass space is obtained by enumeration and finite linear dependence tests. One can take $A$ zero on this complementary basis. No decision algorithm for the entire first-order theory is used in the orbit test.

## Prior work

The distinction between arbitrary and dimension-preserving Witt isomorphisms, including corrections by torsion classes, is classical. See [Leep and Marshall, §§2–3](https://doi.org/10.4153/CMB-1988-038-7). For the correspondence with Hilbert symbols and the size of the strong automorphism group see [Czogała and Kula, *Automorphisms of Witt rings of global fields*](https://www.impan.pl/shop/en/publication/transaction/download/product/82864). Closely related problems about extending specified local correspondences and controlling the number of places where local unit lines move are treated by [Somodi, *On the Size of the Wild Set*](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/8A325DC6D89056D6CA8BA197DD8D29DB/S0008414X00017466a.pdf/on-the-size-of-the-wild-set.pdf). The criterion here concerns ordered tuples, their logical types and unrestricted global ring isomorphisms. It makes no bound on how many local unit lines an isomorphism moves.


---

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
