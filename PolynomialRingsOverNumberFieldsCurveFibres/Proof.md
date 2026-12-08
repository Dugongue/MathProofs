# Proofs

## 0. Notation

K is a number field and K̄ its algebraic closure. A system is a finite set of polynomials in K[z][x_1, …, x_m]. It cuts out V ⊂ A^m × A^1_z over K, with generic fibre V_η over K(z). Its *generic fibre dimension* is dim V_η.

- PR_d(K): given a system of generic fibre dimension ≤ d, decide whether it has a solution in K[z]^m.
- CURVE(K): given a curve Y over K (affine, by equations), decide whether Y(K) ≠ ∅.
- D_2(K): given f_1, …, f_k ∈ K[x, y], decide whether they have a common zero in K².
- RANK(K): given an elliptic curve E/K, compute rank E(K).
- V_d(K): given a variety over K of dimension ≤ d, decide whether it has a K-point.

The package TwoUnknownEquationsAndMordellWeilRanks proves RANK(K) ≤_T D_2(K) unconditionally and D_2(K) ≤_T RANK(K) conditionally on the announced statement EffectiveMordell.lean.

Inputs cited from earlier packages (over Q̄[z]):
- PolynomialSectionsOfHyperbolicCurveFamilies, Theorem 1: on a hyperbolic horizontal component, polynomial points have computably bounded degree. This rests on cited effective inputs: effective Mordell over function fields of characteristic 0 (Parshin, Arakelov, Szpiro, Vojta, Kim), effective Riemann existence, the height machine.
- PolynomialPointsOnTwistedTori: Lemma 1, Proposition 2 (local allowed sets are finite unions of balls, computably), Theorem A (polynomial points on a twisted torus form a computable finite union of cosets).

## 1. Theorem 1 (constants): V_d(K) ≤_T PR_d(K), and D_2(K) ≤_T PR_1(K)

*Proof.* Given a variety W ⊂ A^m over K of dimension d, view its equations as a system over K[z] that does not involve z. Then V = W × A^1, V_η = W_{K(z)}, of dimension d. If x(z) ∈ K[z]^m is a solution, then x(0) ∈ W(K). Conversely a point of W(K) is a constant solution. So W(K) ≠ ∅ iff the system is K[z]-solvable. D_2(K) is V_1(K) restricted to plane curves (plus finitely many points, if the polynomials have no common factor). ∎

The same evaluation argument gives, for every subring R ⊂ K with 0 ∈ R: an R-coefficient system without z is R[z]-solvable iff it is R-solvable. In particular H10 over Z in ν unknowns reduces to Z[z] in fibre dimension ν.

## 2. Theorem 2: PR_1(K) ≤_T CURVE(K)

Let a system of generic fibre dimension ≤ 1 be given. K[z]-solutions are exactly the K̄[z]-solutions fixed by Gal(K̄/K) acting on coefficients. Decompose V_η into K(z)-irreducible components (computable).

*(a) Components of dimension 0, and K(z)-irreducible components that are not geometrically irreducible.* The K(z)-points of a component that is not geometrically irreducible lie in the intersection of its geometric components, which is finite. Finite sets of K̄(z)-points are computed; for each, test whether it is polynomial and fixed by Galois.

*(b) Geometrically irreducible curve components Z.* Normalise. Over K̄(z) the generic fibre is a smooth curve with genus g and r places at infinity. Spreading out (Section 1 of PolynomialPointsOnTwistedTori) gives a finite Galois-stable bad set B ⊂ A^1(K̄), and K[z]-points of the component correspond to K(z)-points of the normalised generic fibre that are integral over O(A^1 ∖ B) and satisfy finitely many local "allowed set" conditions at the points of B. The proof of Proposition 2 there applies verbatim to any smooth one-dimensional generic fibre: each allowed set is a finite union of balls, computably. The ball structure is Galois-equivariant, because the conditions are defined over K. There are four types.

*(b1) Hyperbolic (2g − 2 + r > 0).* By Theorem 1 of PolynomialSectionsOfHyperbolicCurveFamilies, every K̄[z]-point has degree ≤ N, with N computable. The polynomial maps of degree ≤ N into the component are the K̄-points of an affine variety Y_N defined over K (the coefficients of the maps), and the K[z]-points are Y_N(K).

dim Y_N ≤ 1. In the non-isotrivial case, Y_N(K̄) is finite (Manin–Grauert; Parshin–Arakelov over function fields). In the isotrivial case, after a finite base change B' → A^1 the fibre becomes constant C_0, and points correspond to morphisms B' → C_0 of bounded degree. These are either constant, a family isomorphic to an open subset of C_0, hence of dimension 1, or finitely many (de Franchis).

Decompose Y_N over K. Components of dimension 0 and components that are not geometrically irreducible have finitely many K-points, which are computed. Each geometrically irreducible curve component is passed to the CURVE(K) oracle.

*(b2) Line type (g = 0, r = 1).* The place at infinity is unique, hence K(z)-rational. So the generic fibre is a genus-0 curve with a K(z)-point, i.e. A^1_{K(z)} with coordinate x. A K[z]-point is an x ∈ K(z) with poles only in B and with Laurent expansion at each b ∈ B in the allowed union of balls. Choose one ball per point of B. Only Galois-stable choices can contain a K(z)-rational x, and they are found by inspecting a finite Galois-set.

A ball {v(x) = μ, x ≡ c mod t^{μ+j}} at b that is stable under Gal(K̄/K(b)) has its truncated centre c (finitely many coefficients) fixed by that group. So the centre can be taken in K(b)((t)), and centres at conjugate points can be taken conjugate. By the Chinese remainder theorem in K(z) (partial fractions over the Galois orbits of B), there is x ∈ K(z) with exactly these truncated expansions and no other poles. Hence a Galois-stable choice is realisable iff it is consistent, which is checked directly. Decidable.

*(b3) Torus split over K̄(z) (g = 0, r = 2, both places defined over K̄(z)).* Over K(z) the generic fibre is a one-dimensional torus T_η: either G_m, or the norm-one torus of K'(z)/K(z) for a quadratic extension K'/K of constants. Over K̄(z), the integral points are units c ∏_{b ∈ B}(z − b)^{e_b}, c ∈ K̄^*, e ∈ Z^B.

Galois-fixed points have e Galois-equivariant (e_{σb} = e_b, up to the sign introduced by the twist) and c in T_0(K), where T_0 is G_m or R^1_{K'/K}G_m over K. The local ball conditions translate, as in Section 3 of PolynomialPointsOnTwistedTori, into three kinds of condition:
- linear conditions on e (valuations, and log-coefficients over Q̄, solved by Hermite normal form);
- multiplicative conditions c ∏γ_b^{e_b} = κ_0, which determine c from e;
- "no condition on c" when every ball has radius 0.

In the first case one must decide whether c(e) = κ_0 ∏γ^{−e} lies in T_0(K). That is a system of multiplicative relations among finitely many algebraic numbers in a Galois closure F: σ(c(e)) = c(e)^{±1} for σ ∈ Gal(F/K). It is solved by computing relation lattices (Masser; Ge), giving a computable coset of e. In the last case T_0(K) ∋ 1 is non-empty. Decidable.

*(b4) Twisted torus over K̄(z) (g = 0, r = 2, places conjugate over K̄(z)).* The integral points over K̄ form Γ = {±1} × Z^r with a computable basis (Lemma 1 there). The allowed points form a computable finite union of cosets (Theorem A). Gal(K̄/K) acts on Γ through a finite quotient, computable from the action on the basis. The K-rational points are the fixed subgroup Γ^{Gal}, a computable subgroup. Intersections of cosets with a subgroup of a finitely generated abelian group are computable (Smith normal form). Decidable.

The only use of an oracle is in (b1). ∎

**Remark.** The same proof with K̄ in place of K recovers the project's decidability of PR_1 over Q̄[z]. There, (b1) needs no oracle, because Y_N(Q̄) ≠ ∅ is decided by elimination.

## 3. Corollaries

**Corollary 3.** PR_1(K) ≡_T CURVE(K) ≡_T D_2(K), uniformly in K, unconditionally (modulo the cited function-field inputs used in (b1)).

*Proof.* Theorem 1 gives D_2(K) ≤_T PR_1(K), and Theorem 2 gives PR_1(K) ≤_T CURVE(K). Finally CURVE(K) ≤_T D_2(K): a curve over K is birational over K to a plane curve. Outside finite, computable exceptional sets on both sides the K-points correspond, and the finitely many exceptional algebraic points are tested for rationality. ∎

**Corollary 4.** RANK(K) ≤_T PR_1(K) unconditionally. PR_1(K) ≡_T RANK(K) conditionally on the announced statement EffectiveMordell.lean (Plane and PlaneGenus), via TwoUnknownEquationsAndMordellWeilRanks. So, conditionally, H10 over K[z] for systems with curve fibres is decidable **exactly when** Mordell–Weil ranks over K are computable. In particular it is decidable if, for every elliptic curve over K, some p-primary part of Sha is finite (Result 6 of that package).

**Corollary 5 (fibre dimension 2 and the arithmetic wall).** V_2(K) ≤_T PR_2(K). So a decision procedure for H10 over K[z] in fibre dimension 2 would decide rational points on all surfaces over K. This includes cubic surfaces, K3 surfaces and elliptic surfaces of log Kodaira dimension ≤ 1. No announced statement reaches these: the announced Bombieri–Lang and Vojta statements concern general type, and round 1 found the decidable strata to stop at log-special surfaces. Compare Q̄[z], where fibre dimension 2 is open for geometric reasons: Pell tori.

**Corollary 6 (integral coefficients).** For a ring of S-integers R of K, H10 over R in d unknowns reduces to R[z] in generic fibre dimension d (Theorem 1). Hence the least undecidable fibre dimension over Z[z] is at most ν(Z) ≤ 11 (Sun), unconditionally. Integral constant points on curves give D_2(Z) ≤_T PR_1(Z[z]), and D_2(Z) is decidable conditionally on the announced statement. The full PR_1(Z[z]) needs integrality of Pell powers ε^n in Z[z]: a p-adic condition at the finitely many primes in the denominators of ε. We did not work it out. OPEN.

## 4. Self-check

- The evaluation argument in Theorem 1 needs the system to be z-free. For systems involving z, the reduction runs the other way (Theorem 2). No circularity.
- Theorem 2, (b1): the K-rationality of a polynomial point is the same as rationality of the corresponding point of Y_N, because the coefficient coordinates are defined over K.
- (b2): the CRT step produces an element of K(z) with prescribed truncated Laurent expansions at a Galois-stable finite set of points, provided the data are Galois-equivariant. This is standard (K(z)-partial fractions over the minimal polynomials of the points of B).
- (b3): the case of a twist by a constant quadratic extension is where constants matter. Over K̄ it is a split torus, but over K the constant parts form the K-points of a one-dimensional torus T_0, which are always non-empty, and the multiplicative conditions are handled by relation lattices.
- Weakest step: (b1), which inherits the cited effective function-field inputs of PolynomialSectionsOfHyperbolicCurveFamilies, and the claim dim Y_N ≤ 1 (finiteness of non-constant maps by de Franchis, finiteness of sections in the non-isotrivial case by Manin–Grauert).
