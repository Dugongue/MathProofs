# Unit cosets and rank-two completion: proofs

Status: informal, not independently audited.

## 0. Setting

R is a commutative ring with 1 ≠ 0. COMPL_2(R): given a partial matrix with integer entries, are there row vectors u_i ∈ R² and column vectors w_j ∈ R² with u_i·w_j equal to every specified entry? POLY(R): solvability in R of finite systems of polynomial equations with integer coefficients. J(R) is the Jacobson radical; recall that 1 + J(R) ⊆ R^×.

**Hypothesis (UC).** There is an integer q ≥ 2 with q ∈ J(R) such that π := 2q is a nonzerodivisor of R.

Examples: ℤ_(p) for every prime p (q = p); semilocal localisations ℤ_S = ℤ localised at the complement of p_1ℤ ∪ … ∪ p_kℤ (q = p_1⋯p_k); every local ring with residue characteristic p > 0 in which p is a nonzerodivisor (q = p), for instance O_{K,𝔭}, ℤ_p, O_K ⊗ ℤ_(p); every ring R with ℤ_(p) ⊆ R ⊆ ℚ_p-type extensions satisfying the same. Non-examples: fields (J = 0), ℤ, ℤ[1/p], O_K, every finitely generated ℤ-algebra that is a domain (Remark 3.2), F_q[t]_(t) (no nonzero integer lies in the maximal ideal).

## 1. Gadgets (valid over every commutative ring)

We use the anchored gadgets of RankTwoCompletionAndTheUnitsOfTheRing, §1 (proved there over an arbitrary commutative ring): after normalising a pinned I_2 anchor, any coordinate of any vector can be pinned to an integer by one specified entry, and fixed integer vectors are available on both sides. For a *label* x there is a row R_x = (x, 1) and columns U_x = (x^{−1}, 0), V_x = (0, x^{−1}), rows P_x = (x^{−1}, 0), Q_x = (0, x^{−1}); the gadget is solvable iff x ∈ R^×, and then everything in it is determined. *Copies*: a coordinate of a fresh row is forced to equal the label x by a specified entry 1 against U_x (first coordinate) or V_x (second); columns use P_x, Q_x. The other coordinate of the fresh vector is not restricted. *Product gate* xy = z (labels): a fresh row forced to (x, z), a fresh column forced to (y, −1), entry 0.

We add four gates.

**(G1) Pin.** x = m for an integer m that is a unit of R: pin the first coordinate of R_x to m.

**(G2) Affine relation between two labels.** αx + βy = γ (α, β, γ ∈ ℤ): a fresh row whose coordinates are forced to (x, y) (copies), the pinned column (α, β), entry γ.

**(G3) Halving gate.** x + y = 2z (labels x, y, z): fresh labels u, v, product gates uz = x and vz = y, a fresh row forced to (u, v), the pinned column (1, 1), entry 2.
*Correctness.* If the gate system holds then x + y = z(u + v) = 2z. Conversely, if x, y, z are units with x + y = 2z, then u = xz^{−1}, v = yz^{−1} are units and satisfy all the equations.

**(G4) Guard.** x ∈ 1 + πR: a fresh row whose first coordinate is forced to x and whose second coordinate s is free, the pinned column (1, −π), entry 1. This says x − πs = 1. Since π is a nonzerodivisor, s = (x − 1)/π is uniquely determined by x.

Every gate uses fresh rows and columns, so no position receives two requirements, and all specified entries are integers from the fixed set {0, ±1, 2, −2, ±π, 1 − π, 1 + π}.

## 2. The main theorem

**Encoding.** For a ∈ R put ⌈a⌉ := 1 + πa. Because π ∈ J(R), ⌈a⌉ ∈ R^×, and also 1 + qb ∈ R^× for every b. Because π is a nonzerodivisor, a ↦ ⌈a⌉ is injective.

### Theorem 2.1
If R satisfies (UC), then POLY(R) ≤_p COMPL_2(R) ≤_p POLY(R). The reduction uses a pinned I_2 and specified entries in a fixed finite set of integers depending only on q.

*Proof.* COMPL_2(R) ≤ POLY(R) is trivial. For the other direction compile a polynomial system into gates a = 0, a = 1, c = a + b, c = ab (standard, linear size). Give each variable a a label X_a with a guard (G4); its guard variable s_a is the decoded value. Translate:

- a = 0: X_a = 1 (G1). a = 1: X_a = 1 + π (G1; 1 + π is a unit since π ∈ J(R)).
- c = a + b: a fresh label Z with the halving gate X_a + X_b = 2Z (G3), and X_c − 2Z = −1 (G2).
- c = ab: labels S, P, T′, Q, where S is produced from X_a, X_b by the addition gadget just described (so S stands for a + b); the product gate P = X_aX_b; the affine relation T′ − πX_c = 1 − π (G2); the halving gate S + T′ = 2Q (G3); and P − 2Q = −1 (G2).

*Completeness.* Given a solution of the polynomial system in R, set X_a = ⌈a⌉ for every variable, Z = 1 + q(a + b) in an addition gate, and in a multiplication gate S = ⌈a + b⌉, P = ⌈a⌉⌈b⌉, T′ = 1 + π²ab, Q = 1 + q(a + b) + qπab. All of these are of the form 1 + (element of qR), hence units, so every label gadget is solvable. Check the gates: ⌈a⌉ + ⌈b⌉ = 2 + 2q(a + b) = 2Z; 2Z − 1 = ⌈a + b⌉ = X_c; T′ − π⌈ab⌉ = 1 + π²ab − π − π²ab = 1 − π; S + T′ = 2 + π(a + b) + π²ab = 2Q; and 2Q − 1 = 1 + π(a + b) + π²ab = (1 + πa)(1 + πb) = P. The guards hold with s_a = a. Filling the blanks with the pairings gives a width-2 completion.

*Soundness.* Take a width-2 completion and normalise the anchor. All labels are units and all gates hold. By the guards, X_a = 1 + πs_a for every variable a. Addition: X_c = 2Z − 1 = X_a + X_b − 1, so π s_c = π(s_a + s_b) and s_c = s_a + s_b because π is a nonzerodivisor. Multiplication: S = X_a + X_b − 1 = 1 + π(s_a + s_b) as just shown; T′ = 1 − π + πX_c = 1 + π²s_c; and P = 2Q − 1 = S + T′ − 1, i.e.

  (1 + πs_a)(1 + πs_b) = 1 + π(s_a + s_b) + π²s_c,

so π²(s_as_b − s_c) = 0 and s_c = s_as_b. Pins: X_a = 1 gives s_a = 0, X_a = 1 + π gives s_a = 1. So (s_a) solves the polynomial system. ∎

**Remark 2.2 (what is used).** The unit-gate problem of the units package (gates x = 1, xy = z, x + y = z on R^×) is *not* enough here and is not used: over ℤ_(2) a sum of two units is never a unit, so no addition gate is ever satisfiable and that problem is decidable (it is a system of equations in the abelian group ℤ_(2)^× = {±1} × ⊕_{p odd} ℤ). What the proof uses is (i) multiplication of units, (ii) affine relations with integer coefficients between two units, (iii) the halving relation x + y = 2z, a homogeneous three-term relation with integer coefficients, and (iv) one free non-unit coordinate per guard, which imposes the congruence x ≡ 1 (mod π). Over ℤ_(2) these suffice because 1 + 4ℤ_(2) ⊆ ℤ_(2)^× and (x + y)/2 ∈ 1 + 2ℤ_(2) whenever x, y ∈ 1 + 4ℤ_(2).

## 3. Corollaries

### Lemma 3.1 (ℤ is Diophantine in ℤ_(p), every prime p)
Fix an integer c that is not a square in ℚ but is a square in ℤ_p with a root that is simple modulo p (when p is odd) or with c ≡ 1 (mod 8) (when p = 2). For instance c = 1 + p for p ∉ {2, 3}, c = 7 for p = 3, c = 17 for p = 2. Then for d ∈ ℤ_(p): d ≠ 0 ⟺ ∃ e, w ∈ ℤ_(p) with de = w² − c.

*Proof.* (⇐) If d = 0 then w² = c in ℚ, impossible. (⇒) c has a square root ω ∈ ℤ_p by Hensel's lemma (for p = 2 because c ≡ 1 (mod 8)). Write d = up^k with u ∈ ℤ_(p)^×. Choose an integer w ≡ ω (mod p^k); then p^k divides w² − c in ℤ, and e := (w² − c)/d ∈ ℤ_(p). ∎

With this nonvanishing formula the argument of Lemma 3.1 of RankTwoCompletionAndTheUnitsOfTheRing goes through verbatim for every p (that lemma treated p ≥ 5 with c = p + 1): by Bhargava–Burungale (arXiv 2611.16130) ℤ = {t ∈ ℚ : ∃ y ∈ ℚ^n F(t, y) = 0}; write y = a/d with a ∈ ℤ_(p)^n, d ∈ ℤ_(p) ∖ {0} and clear denominators. So POLY(ℤ) ≤ POLY(ℤ_(p)) and POLY(ℤ_(p)) is undecidable and c.e.-complete.

The same argument works for a semilocal ℤ_S with one integer c that is a non-square in ℚ, ≡ 1 (mod 8) if 2 ∈ S, and ≡ 1 (mod p) for every odd p ∈ S, for example c ≡ 1 (mod 8∏_{p ∈ S} p) not a square (infinitely many choices); Hensel at each p ∈ S and the Chinese remainder theorem give the integer w.

### Corollary 3.2 (every ℤ_(p))
For every prime p, rank-2 completion over ℤ_(p) is undecidable and c.e.-complete; rank 1 is decidable (Lemma 3.2 of the units package). Hence

  r*(ℤ_(p)) = 2 for every prime p, r*(ℤ_S) = 2 for every finite nonempty set S of primes, r*(ℤ) = 3.

This closes the cells p ∈ {2, 3, 5, 7} left open by Theorem 2 of RankTwoCompletionAndTheUnitsOfTheRing (which needed a residue field with at least 8 elements).

### Corollary 3.3 (one fixed pattern)
For every prime p there is one fixed partial integer matrix over ℤ_(p) with all entries fixed except two, which are 1 + 2pe and 1 + 2pn (or with p replaced by 2 when p = 2: entries 1 + 4e, 1 + 4n), such that it has a width-2 completion over ℤ_(p) iff n ∈ W_e.

*Proof.* By Lemma 3.1 and the universal Diophantine system (DPRM in straight-line form) there is a fixed polynomial system over ℤ_(p) in which the parameters e, n occur only in two gates a_E = e, a_N = n, solvable iff n ∈ W_e (parameters in ℕ). Pin X_{a_E} = ⌈e⌉ = 1 + πe and X_{a_N} = 1 + πn (G1; these are units for every integer). ∎

(Remark 2.2 of the units package needed 0 ≤ n < p − 1 for its single varying entry; the encoding ⌈n⌉ removes the restriction.)

### Corollary 3.4 (decidable instances)
COMPL_2(ℤ_p) is decidable: by Theorem 2.1 it is equivalent to POLY(ℤ_p) with integer coefficients, which is decidable by the Ax–Kochen–Ershov theory of ℤ_p (cited by name). So under (UC) the rank-2 cell is decided exactly by the ring's existential theory: for complete or henselian rings it may be decidable; for ℤ_(p), ℤ_S it is not.

### Remark 3.5 (why this never reaches a finitely generated ring)
If R is a finitely generated ℤ-algebra, R is a Jacobson ring, so J(R) equals the nilradical. A nonzerodivisor cannot be nilpotent (in a nonzero ring), so (UC) fails for every finitely generated ring. Every proved instance of the unit mechanism (fields with at least 8 elements, local rings with residue field ≥ 8, domains retracting onto a field, and Theorem 2.1) has a unit group that is not finitely generated.

## 4. The barrier for finitely generated unit groups

Call the *label fragment* of rank-2 completion over R the class of instances built only from label gadgets, copies, product gates, (G1)–(G4) and, more generally, any relation αx + βy = γz with α, β, γ ∈ ℤ between labels (each obtained as in (G3) with entry γ against the pinned column (α, β)), together with guards x ∈ 1 + mR for integers m. Its satisfiability is the problem LU(R): systems of equations x = m, xy = z, αx + βy = γz, x ∈ 1 + mR over R^×.

### Proposition 4.1
Let R be a finitely generated domain of characteristic 0 (for example ℤ[1/p], O_K, O_{K,S}). Then LU(R) is decidable. So the label fragment, which contains every gadget used in every known proof of the unit mechanism and the gadgets of Theorem 2.1, is decidable over every such R.

*Proof.* R^× is a finitely generated abelian group (Roquette; cited by name), say R^× ≅ T × ℤ^r with T finite, and since R is fixed we may hard-code generators. A relation αx + βy = γz with x, y, z units and γ ≠ 0 becomes (α/γ)X + (β/γ)Y = 1 with X = x/z, Y = y/z ∈ R^× (if α or β is 0 it fixes X or Y up to finitely many values, or is unsolvable); for fixed coefficients the equation aX + bY = 1 has finitely many solutions in R^× (Lang's theorem on unit equations in finitely generated fields of characteristic 0, cited by name). The coefficients vary with the instance, so the decision procedure needs these finite solution sets effectively, uniformly in (a, b): for R contained in a number field this is the effective two-variable S-unit theorem (Baker; Győry; cited by name, not opened). If γ = 0 the relation is x/y = −β/α, a multiplicative condition. A guard x ∈ 1 + mR is a condition on the image of x in the finite group (R/mR)^×, hence on the exponent vector of x modulo a computable lattice. After replacing each three-term relation by the finite disjunction of its solutions (each a multiplicative equation x = X_0z, y = Y_0z), the instance becomes a system of linear equations and congruences over ℤ in the exponent vectors, with finitely many disjunctive choices: decidable. ∎

For an arbitrary finitely generated domain of characteristic 0 the same holds once effective finiteness for aX + bY = 1 is available; for the rings appearing in the open cells (ℤ[1/p], real quadratic O_K, O_{K,S}) it is.

**What Proposition 4.1 says about the open cells.** For R = ℤ[1/p] or real quadratic O_K, every undecidability proof of rank-2 completion must use *free (non-unit) coordinates* in an essential way beyond congruence guards. The unit mechanism, in the only form in which it has been proved (Theorem 2.1 here, Theorems 1 and 2 of the units package, Theorem 3.1 of ThreeMechanismsPhaseDiagram), gives nothing there. The prediction "infinite units ⇒ universal" for finitely generated rings has no supporting construction.

**Relation to the unit-gate problem.** Proposition 4.1 contains the decidability of the narrower unit-gate problem over finitely generated domains, which was also observed independently in the same round (see ProductReadoutLawAndTheDecidableSide, where the LU law below is adopted). Theorem 2.1 shows that the unit-gate problem is not the right invariant: over ℤ_(2) it is decidable while rank-2 completion is undecidable. The right object is LU(R) (linear unit relations with integer coefficients and congruence guards). Conjecturally: one-term rank-2 completion over a domain R is decidable iff LU(R) is. This agrees with every settled cell (ℤ, imaginary quadratic O_K, fields, local and semilocal rings with (UC), domains retracting onto a field with ≥ 8 elements, finite fields), and it predicts ℤ[1/p] and real quadratic O_K decidable, against the Borel criterion.
