# Indefinite ternary quadric families are in NP ∩ coNP; the quadric dichotomy

Written proof, not independently audited.

## 0. Setting

A *homogeneous quadric family of rank r* is Q_a(ȳ) = n(a), where the Gram matrix of the integral quadratic form Q_a in r variables has entries in Z[a] and n ∈ Z[a]; parameters a ∈ Z^k in binary. Write L = L_a = (Z^r, Q_a), V = L ⊗ Q, d = d(a) = det of the Gram matrix of B(x, y) = (Q(x+y) − Q(x) − Q(y))/2 (so 2^r d ∈ Z), and Ω_ind = {a : d(a) n(a) ≠ 0, Q_a indefinite}, Ω_def the definite part. Both are decidable in polynomial time. S_U = {a : ∃ ȳ ∈ Z^r, Q_a(ȳ) = n(a)}. ZPP^FACT is zero-error randomized polynomial time with an oracle for factoring integers.

The question (from the earlier package QuadricFibresDefiniteVersusIndefinite): for rank ≥ 4 indefinite diagonal families, S_U ∩ Ω_ind ∈ NP ∩ coNP, and definite families of every rank ≥ 2 can be NP-hard; the indefinite ternary case was open, because integral points on affine quadric surfaces can fail the Hasse principle (spinor exceptions; Brauer–Manin obstruction, Colliot-Thélène–Xu).

**Theorem A (PROVED, modulo the cited local spinor-norm tables; see §5).** For ternary families, S_U ∩ Ω_ind ∈ NP ∩ coNP ∩ ZPP^FACT. In particular it is not NP-hard under polynomial-time many-one or Turing reductions unless NP = coNP.

**Theorem B (PROVED).** For every r ≥ 4 and every (not necessarily diagonal) homogeneous family of rank r, S_U ∩ Ω_ind ∈ NP ∩ coNP, and S_U ∩ Ω_ind is decidable in polynomial time given the prime factors of 2d(a)n(a) (randomized only for square roots modulo primes).

**Theorem C (quadric dichotomy).** Unbounded problem, open part where the real type is fixed:
- rank ≥ 3: indefinite ⇒ NP ∩ coNP (Theorems A, B); definite ⇒ NP-hard families exist (deterministically for rank ≥ 4; under Las Vegas reductions from the announced ExtendedRiemannHypothesis for rank 3; earlier package);
- rank 2: NP-hard families exist for all three real types: split (unconditional), compact and Pell type (announced ERH; companion package PellTypeConicFamiliesAreNPHard).
So for rank ≥ 3 the real place decides (assuming NP ≠ coNP), and for rank 2 it decides nothing.

## 1. Cited facts

- (E) Eichler, Kneser: for an indefinite lattice of rank ≥ 3, class = spinor genus. (Strong approximation for Spin.)
- (W) Witt: O^+(V_v) acts transitively on {x ∈ V_v : Q(x) = n} for n ≠ 0, dim V ≥ 2 (likewise over Q).
- (SN) Spinor norms θ: O^+(V) → F^×/F^{×2}. Over Q_p, θ(O^+(V_p)) = Q_p^× if dim V_p ≥ 3; over R, θ(O^+(V_R)) = R^× if V_R is indefinite (θ(τ_u τ_w) = Q(u)Q(w) takes both signs). For a binary space W, θ(O^+(W)) = N(F(√(−disc W))^×), the norms. If x0 ∈ V with Q(x0) = n ≠ 0 and dim V = 3, then disc(x0^⊥) = d/n mod squares, so θ(O^+(x0^⊥)) = N(E^×) with E = Q(√(−dn)). Over Q, θ(O^+(V)) = {c ∈ Q^× : c ∈ θ(O^+(V_v)) for all v} (Hasse principle for spinor norms, dim ≥ 3), which is all of Q^× when V is indefinite of dim ≥ 3.
- (HE) Hilbert existence (O'Meara 71:19): given D ∈ Q^× not a square and signs ε_v ∈ {±1} (v all places), almost all +1, with Π ε_v = +1 and each ε_v a value of (·, D)_v, there is c ∈ Q^× with (c, D)_v = ε_v for all v.
- (D) Dietmann 2003: a quadratic equation with nonsingular quadratic part in ≥ 3 variables that has an integer solution has one of height polynomial in the height of the equation.
- (C) Cassels: an isotropic integral quadratic form has a nontrivial zero of height polynomial in its height. Applied to Q(x) − n t² this gives a rational x0 with Q(x0) = n of polynomial height whenever one exists (if the zero has t = 0, use an isotropic vector v of Q and w with B(v,w) ≠ 0: Q(w + s v) = n is linear in s).
- (J) The Jordan splitting of a Z_p-lattice of fixed rank can be computed in time polynomial in log p and the input size.
- (SP) Schulze-Pillot (1980, Satz 2, 3, 4), with Kneser (1956) and Earnest–Hsia (1975, 1977) for θ(O^+(L_p)): for a ternary Z_p-lattice L_p and n ∈ Q(L_p), the relative spinor norm group θ(L_p, n) contains N_p(E) and θ(O^+(L_p)); the conditions "θ(O^+(L_p)) ⊆ N_p(E)" and "θ(L_p, n) = N_p(E)" are given explicitly in terms of the Jordan splitting of L_p and ord_p(n) (for odd p, Satz 3: Jordan exponents and Legendre symbols of the unit parts; for p = 2, Satz 4: a finite case list with a threshold on ord_2(n)). Here θ(L_p, n) = θ({σ ∈ O^+(V_p) : t ∈ σ L_p}) for a vector t ∈ L_p with Q(t) = n.

## 2. The global criterion (indefinite ternary)

Let L be an indefinite ternary integral lattice, n ≠ 0, and assume n is represented by L_p for all p (local solvability). Fix x0 ∈ V with Q(x0) = n (it exists by Hasse–Minkowski). For each place v let

 X_v = {σ ∈ O^+(V_v) : x0 ∈ σ L_v}  (L_∞ := V_R, so X_∞ = O^+(V_R)),

ψ_v = (·, −dn)_v: Q_v^× → {±1} (trivial if −dn is a square in Q_v), and A_v = ψ_v(θ(X_v)) ⊆ {±1}. X_p ≠ ∅ iff n ∈ Q(L_p).

**Lemma 2.1.** (a) θ(X_v) is a union of cosets of N_v(E) (if E_v is a field) and A_v ≠ ∅. (b) A_∞ = {±1} if −dn < 0 and {1} if −dn > 0. (c) If p ∤ 2dn and x0 ∈ L_p then A_p = {1}. (d) If p ∤ 2dn (any x0) then A_p is a singleton.

*Proof.* (a) X_v is stable under left multiplication by the stabilizer O^+(V_v)_{x0} = O^+(x0^⊥ ⊗ Q_v), whose spinor norms are N_v(E) by (SN). (b) X_∞ = O^+(V_R), with θ = R^× (indefinite), and ψ_∞ is the sign character iff E is imaginary. (c), (d): L_p is unimodular (p odd), n is a unit, and E_p/Q_p is unramified. Every y ∈ L_p with Q(y) = n is primitive, and O^+(L_p) is transitive on such y (Witt's theorem for unimodular Z_p-lattices, p odd; a reflection in a unit vector of y^⊥ ∩ L_p corrects the determinant). Choose any y ∈ L_p, Q(y) = n, and g ∈ O^+(V_p) with g y = x0. If σ ∈ X_p then σ^{−1}x0 ∈ L_p has norm n, so σ^{−1}x0 = τ y = τ g^{−1} x0 for some τ ∈ O^+(L_p), whence σ^{−1} ∈ τ g^{−1}·O^+(V_p)_{x0}; conversely all such σ lie in X_p. So θ(X_p) = θ(g)·θ(O^+(L_p))·N_p(E) = θ(g)·N_p(E), since θ(O^+(L_p)) = Z_p^× Q_p^{×2} ⊆ N_p(E) (unramified). So A_p = {ψ_p(θ(g))}, and = {1} if x0 ∈ L_p (take y = x0, g = 1). ∎

**Theorem 2.2 (criterion; PROVED).** L represents n iff there are ε_v ∈ A_v (all places) with Π_v ε_v = +1. Equivalently: n fails to be represented iff every A_v is a singleton {ε_v} and Π_v ε_v = −1. By Lemma 2.1 only v = ∞ and primes p | 2dn·den(x0) can contribute −1, so the product is finite.

*Proof.* By (E), L represents n iff some lattice in spn(L) does. The spinor genus is {ρ τ L : ρ ∈ O^+(V), τ ∈ O'_A(V)}, where O'_A is the group of adelic rotations, almost all in O^+(L_p), with θ(τ_p) = 1 for all p. Since ρτL ≅ τL, L represents n iff some τL (τ ∈ O'_A) does, i.e. there is x ∈ V with Q(x) = n and x ∈ τ_p L_p for all p. By (W), x = ρ' x0 with ρ' ∈ O^+(V). So L represents n iff there are ρ' ∈ O^+(V) and τ ∈ O'_A with σ_p := ρ'^{−1}τ_p ∈ X_p for all p.
(⇒) Then θ(σ_p) = θ(ρ') =: c ∈ Q^× for every p, and c ∈ θ(X_∞) trivially. So ε_v := ψ_v(c) ∈ A_v and Π ε_v = 1 by Hilbert reciprocity.
(⇐) Given ε_v ∈ A_v with Π ε_v = 1, almost all ε_v = 1 (Lemma 2.1(c)); by (HE) choose c ∈ Q^× with ψ_v(c) = ε_v for all v. By Lemma 2.1(a), c ∈ θ(X_v) for all v (when E_v is split, ψ_v is trivial and θ(X_v) contains the coset structure of θ(O^+(x0^⊥ ⊗ Q_v)) = Q_v^×, so θ(X_v) = Q_v^×). Pick σ_p ∈ X_p with θ(σ_p) = c, taking σ_p ∈ O^+(L_p) for the almost all p with x0 ∈ L_p, p ∤ 2dn and c ∈ Z_p^× (possible: θ(O^+(L_p)) ∋ c and such σ_p lie in X_p). By (SN), choose ρ' ∈ O^+(V) with θ(ρ') = c (V is indefinite of dimension 3). Then τ_p := ρ' σ_p has θ(τ_p) = c² = 1, and τ_p ∈ O^+(L_p) for almost all p (ρ' ∈ O^+(L_p) for almost all p). So τ ∈ O'_A and σ_p = ρ'^{−1}τ_p ∈ X_p. ∎

*Remarks.* (1) This is Kneser's mechanism, as in Schulze-Pillot's Satz 2: n is a *spinor exception* for gen(L) iff all A_p (p finite) are singletons, i.e. θ(X(L_p, t)) = N_p(E) for local base points t, which is (SP)'s condition; the criterion adds which half of the spinor genera represents n. (2) For indefinite L, Lemma 2.1(b) shows exceptions need −dn > 0 (E real). (3) The criterion is the explicit form, for this case, of the integral Brauer–Manin obstruction of Colliot-Thélène–Xu: ψ_p(θ(·)) evaluated along local points is the local invariant of the quaternion algebra (n − B(x0, y), −dn) (Lemma 2.3).

**Lemma 2.3 (computing a singleton value).** Let p be a prime, y ∈ L_p with Q(y) = n and φ(y) := n − B(x0, y) ≠ 0, and z0 ∈ x0^⊥ (in V) with Q(z0) ≠ 0. Every σ ∈ O^+(V_p) with σ y = x0 lies in X_p, and ψ_p(θ(σ)) = ψ_p(2φ(y) Q(z0)). If A_p is a singleton, its element is ψ_p(2φ(y)Q(z0)). Moreover y can be chosen with v_p(φ(y)) ≤ v_p(2n): of y and −y (both in L_p, both of norm n) one works, because φ(y) + φ(−y) = 2n.

*Proof.* σ y = x0 with y ∈ L_p gives x0 ∈ σL_p, so σ ∈ X_p. Q(x0 − y) = 2φ(y) ≠ 0 and the reflection τ_{x0−y} maps y to x0. The rotations mapping y to x0 are exactly τ_{x0−y} τ_z O^+(V_p)_y for any fixed anisotropic z ∈ y^⊥, so their spinor norms form the coset Q(x0 − y)·Q(z)·N_p(E) (the stabilizer O^+(y^⊥) has spinor norms N_p(E)). By Witt cancellation y^⊥ ≅ x0^⊥, and the nonzero values of this binary space form one coset Q(z0)·N_p(E). If −dn is a square in Q_p, ψ_p is trivial and there is nothing to prove; if E_p is a field, x0^⊥ is anisotropic so Q(z0) ≠ 0 for any z0 ≠ 0. ∎

## 3. Proof of Theorem A

*NP.* Fact (D): a witness ȳ of polynomial height exists when a ∈ S_U.

*Algorithm with a factoring oracle (also the coNP certificate).* Given a ∈ Ω_ind:
1. Compute d, n; factor 2dn. For each p | 2dn decide n ∈ Q(L_p): compute a Jordan splitting (J) and run the p-adic recursion of the earlier package (valuation descent with a terminal Legendre / mod-8 test, Hensel lifting), blockwise for the 2 × 2 blocks at p = 2. For p ∤ 2dn, n ∈ Q(L_p) always (unimodular ternary, unit n). If some p fails: a ∉ S_U.
2. If −dn is a square or −dn < 0: a ∈ S_U (Theorem 2.2 with A_∞ = {±1}, or all ψ_v trivial).
3. For each p | 2dn, decide from (SP) whether A_p is a singleton, i.e. whether θ(O^+(L_p)) ⊆ N_p(E) and θ(L_p, n) = N_p(E). (A_p = θ(g)θ(X(L_p,t))ψ-image for a local base point t, so A_p is a singleton iff θ(X(L_p, t)) ⊆ N_p(E).) If some A_p has two elements: a ∈ S_U.
4. Otherwise (spinor exceptional case) find x0 ∈ Q³ with Q(x0) = n of polynomial height (fact (C); computed by Simon's algorithm for indefinite quadratic forms given the factorisation of the determinant, or supplied in the certificate), a rational z0 ⊥ x0, z0 ≠ 0, and factor den(x0). For each p | 2dn·den(x0), take a point y1 ∈ L_p of norm n known modulo p^{N}, N = v_p(2n) + v_p(den x0) + 4 (from step 1's lifting; for p ∤ 2dn a point mod p lifts by Hensel), choose y ∈ {y1, −y1} with v_p(φ(y)) ≤ v_p(2n) (Lemma 2.3), and evaluate ε_p = (2φ(y)Q(z0), −dn)_p; the precision suffices to read off the valuation and the unit part mod 8. Then a ∈ S_U iff Π_p ε_p = +1 (ε_∞ = 1 here since −dn > 0).
Every step is polynomial with the oracle, randomized only for square roots mod p in step 1 (zero-error). The data used (primes with primality certificates, local points to finite precision, x0, z0, the Jordan splittings) form a polynomial-size certificate that can be checked in polynomial time, for either answer. Hence S_U ∩ Ω_ind ∈ NP ∩ coNP ∩ ZPP^FACT. If it were NP-hard, NP ⊆ NP ∩ coNP. ∎

## 4. Proof of Theorem B (rank ≥ 4)

Same set-up with r ≥ 4. The stabilizer of x0 is O^+(x0^⊥) with dim x0^⊥ ≥ 3, so θ(X_v) = Q_v^× for every finite v by (SN), and the argument of Theorem 2.2 (with θ(O^+(V)) = Q^×) gives: L represents n iff n ∈ Q(L_p) for all p. This is the Eichler–Kneser local–global principle, here for arbitrary Gram matrices. For p ∤ 2dn local representability is automatic (unimodular of rank ≥ 3 is isotropic, hence splits a hyperbolic plane, which represents every element). For p | 2dn use the Jordan splitting and the p-adic recursion of step 1. Membership in NP: (D). A coNP certificate: one prime p | 2dn at which the recursion fails. ∎

## 5. Self-check and weakest step

- *Which half.* Theorem 2.2 decides not only whether n is a spinor exception but also whether spn(L) is in the representing half, via one global point x0 and finitely many local symbols; this is the step that used to be the obstacle.
- *Places that can contribute.* Primes p ∤ 2dn with x0 ∉ L_p do contribute (A_p a singleton, possibly {−1}); they are the primes of den(x0) and are handled in step 4. This is why a factoring oracle (or the factorisation in the certificate) is needed beyond 2dn.
- *Signature.* Only Ω_ind is treated; for definite L, θ(O^+(V)) consists of positive numbers and the spinor genus can contain many classes, which is where hardness lives.
- *Inhomogeneous ternary families* Q(ȳ) + L(ȳ) + c: completing the square turns them into representations by a lattice coset; the coset version of spinor-exception theory exists in the literature but was not checked here. Theorem A is stated for homogeneous families.
- **Weakest step:** step 3, the polynomial-time evaluation of the conditions of (SP) from a Jordan splitting, especially Schulze-Pillot's p = 2 case list, which we cite and did not re-derive. Theorem B does not depend on it.

## 6. The seed conjecture, as tested

Seed: "on fixed-shape quadratic families and tori, the complexity is NP ∩ coNP when integral strong approximation off ∞ holds with a computable integral Brauer–Manin set, and NP-hard when strong approximation fails at the real place".
- Confirmed for quadrics of rank ≥ 3 (Theorem C): indefinite (Spin(R) non-compact, so strong approximation holds; the residual integral Brauer–Manin group is trivial in rank ≥ 4 and ≤ Z/2, generated by one quadratic character, in rank 3, and it is computable) gives NP ∩ coNP; definite gives NP-hard families.
- Refuted as an "iff" for tori: the split torus (bv + 2)w = a and the Pell-type torus x² − b y² = a have non-compact real points and are NP-hard. Tori never have strong approximation; what grows with the parameters is the class group of the order (Z/3^{k−1} in all three constructions), not an archimedean defect.
- Pattern supported by every case now settled (a heuristic, not a theorem): the unbounded problem is easy when the integral obstruction group is bounded independently of the parameters and locally computable, and hard when the parameters can enlarge it into a subset-sum arena (class groups of orders for tori; genus class numbers for definite forms).

## References

M. Eichler, Quadratische Formen und orthogonale Gruppen (1952). M. Kneser, Klassenzahlen indefiniter quadratischer Formen in drei oder mehr Veränderlichen, Arch. Math. 7 (1956); Darstellungsmasse indefiniter quadratischer Formen, Math. Z. 77 (1961). O. T. O'Meara, Introduction to Quadratic Forms (1963). R. Schulze-Pillot, Darstellung durch Spinorgeschlechter ternärer quadratischer Formen, J. Number Theory 12 (1980). A. G. Earnest, J. S. Hsia, Spinor norms of local integral rotations II, Pacific J. Math. 61 (1975); 115 (1984) corrigendum. A. G. Earnest, Exceptional sets for spinor regular ternaries, arXiv 2203.02620 (restates Schulze-Pillot's criteria). J.-L. Colliot-Thélène, F. Xu, Brauer–Manin obstruction for integral points of homogeneous spaces and representation by integral quadratic forms, Compositio Math. 145 (2009). M. Borovoi, On representations of integers by indefinite ternary quadratic forms, J. Number Theory 90 (2001). R. Dietmann, Small solutions of quadratic Diophantine equations, Proc. LMS 86 (2003). J. W. S. Cassels, Bounds for the least solutions of homogeneous quadratic equations (1955). D. Simon, Solving quadratic equations using reduced unimodular quadratic forms, Math. Comp. 74 (2005). K. Manders, L. Adleman (1978). Announced ExtendedRiemannHypothesis: L. Alpöge, announced December 2026, full proof not yet public.
