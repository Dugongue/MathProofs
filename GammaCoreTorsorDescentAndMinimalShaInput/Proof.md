# The (Γ) core of QS(4): torsor descent semi-decides NO unconditionally, and full decidability needs only a Sha[2^∞] exponent bound — strictly weaker than Mordell–Weil generators

Status: written proof, not independently audited. Informal mathematics.

> **Correction (2026-12-08).** Two claims here are wrong as computability statements. (1) "Full decidability of (Γ) needs a uniform effective Sha[2^∞] exponent bound": only the "if" direction holds. Closing (Γ) is equivalent to computing Mordell–Weil ranks over Q, which also follows from the rank part of BSD with no Sha input. (2) "The bound B is strictly weaker than effective Mordell–Weil (generators)": for each curve, B, the rank and a set of generators are Turing-equivalent. The comparison is valid only for the size of height bounds (complexity), not for computability. See GenusOneLayerTuringEquivalencesAndHypothesisLadder (`afb184d`) and ManinLawsAndAbcCorrectionsLedger.

## 0. The question and what this note isolates

Package **QuadraticSystemsInFourUnknownsThreeHardCores** (Dugongue/MathProofs, 3fac23e) reduces QS(4) to three cores; the first is:

- **(Γ)** Given two quadratic forms in X_0,…,X_3 cutting a smooth genus-one curve E_0 ⊂ P^3, D ≥ 1, p ∈ Z^4: is there a primitive w ∈ Z^4 with [w] ∈ E_0(Q) and p ∈ Z·w + D·Z^4?

The companion package **GammaCoreCongruenceFilterIsEffective** (173c0da) proves that the congruence part of (Γ) is an unconditional clopen filter U = ∏_{ℓ|D} U_ℓ ⊆ ∏_{ℓ|D} E_0(Q_ℓ), and that (Γ) reduces to **effective Mordell–Weil for J = Jac(E_0)**: given a rational point P_0 and generators of J(Q), post-processing is an unconditional finite coset check. The remaining Sha dependence is relocated entirely into "produce (P_0; generators)."

**This note asks a sharper question: does (Γ) actually need generators?** We show it does not. The answer NO is unconditionally **semi-decided by descent on the torsor E_0 refined by the level-D structure** (equivalently, a Brauer–Manin obstruction computable from Selmer data alone, no generators). And full decidability needs only a bounded, discrete input — a bound on the exponent of Sha(J)[2^∞] — from which the rank and the entire mod-D image of E_0(Q) are **outputs**, never the generators themselves. We pin this input and prove it is strictly weaker than effective Mordell–Weil.

Three theorems:

> **Theorem W3-A (congruence filter is a Selmer / Kummer condition).** There is an explicit integer M, a power of 2 times a computable integer, with the following property. Membership of a point P ∈ E_0(Q) in U factors through the image of P under the M-Kummer (descent) map into the finite local product ∏_{ℓ|D} E_0(Q_ℓ)/[M]E_0(Q_ℓ). Hence U pulls back to a condition on the class of P in the M-descent of the torsor E_0 — a finite object computable with no Mordell–Weil input.

> **Theorem W3-B (NO is semi-decided unconditionally).** There is a sound effective procedure, using only (i) everywhere-local-solubility, (ii) local solubility of the finitely many U-refined M-coverings of E_0, and (iii) the Cassels–Tate pairing on the finite Selmer group Sel^{(M)}(J/Q) — equivalently the Brauer–Manin pairing on E_0(A_Q) restricted to U — that halts and outputs **NO** on a recursively enumerable set of instances, with every NO it outputs correct, and **invokes no Mordell–Weil generators and no hypothesis on Sha**. The complementary verdict YES is not forced by this data alone without a Sha input.

> **Theorem W3-C (minimal input for full decidability, and that it is strictly weaker than generators).** Let B be an integer with Sha(J/Q)[2^∞] = Sha(J/Q)[2^B] (an exponent bound; such B exists iff Sha(J)[2^∞] is finite). Given B, (Γ) is **fully decidable**: iterated 2-power descent on E_0 self-terminates at level 2^{B+1}, outputs the Mordell–Weil rank r and the exact image of E_0(Q) in every finite quotient E_0(Q)/[2^k]E_0(Q), and hence decides (Γ). No Mordell–Weil generators are produced or needed. This input is strictly weaker than effective Mordell–Weil: generators determine (r, B), but there is no computable map (r, B) ↦ generators — for fixed r and trivial Sha the generator heights are unbounded — while (Γ) is decided from (r, B) [indeed from B alone]. So "(Γ) decidable" sits strictly below "effective Mordell–Weil" in input strength.

Because the hyperplane class of E_0 ⊂ P^3 has degree 4, period(E_0) | 4 and, when ELS, [E_0] ∈ Sha(J)[4] ⊂ Sha(J)[2^∞] (GammaCoreCongruenceFilterIsEffective, Prop. 5). The entire obstruction is **2-primary**; this is why the minimal input is a bound on Sha[2^∞] and the relevant coverings are 2-power (4- and 8-) descents.

## 1. Inputs (used exactly as cited)

- **(Jac)** An–Kim–Marshall–Marshall–McCallum–Perlis, *Jacobians of genus one curves*, J. Number Theory 90 (2001): from two quadrics cutting E_0 ⊂ P^3, the Weierstrass model of J = Jac(E_0) and the torsor identification E_0 ∈ H^1(Q,J) are computable. (Cited.)
- **(Per)** A smooth genus-one curve with a rational divisor class of degree n has period dividing n in H^1(Q,J). Here n = 4. (Classical; Lang–Tate, Cassels. Cited.)
- **(Form)** For each prime ℓ, the reduction filtration E_0(Q_ℓ) ⊇ E_0^0(Q_ℓ) ⊇ E_0^1(Q_ℓ) ⊇ …, with E_0^1 the formal group (a finitely generated Z_ℓ-module, pro-ℓ up to finite index) and E_0(Q_ℓ)/E_0^0 the component group; every layer and reduction map mod ℓ^a is computable from an integral model. The group E_0(Q_ℓ)/[m]E_0(Q_ℓ) is finite, of order computable from the Tamagawa/component data and |E_0(Q_ℓ)[m]| (Silverman AEC VII; Mattuck). (Classical, cited.)
- **(nDesc)** Cremona–Fisher–O'Neil–Simon–Stoll, *Explicit n-descent on elliptic curves* I–III (J. reine angew. Math. 615 (2008), 632 (2009); and Fisher's higher-descent work): for a genus-one model, the n-Selmer group Sel^{(n)}(J/Q) and the n-coverings of a torsor are explicitly computable as finite sets of genus-one models, each with decidable everywhere-local-solubility. In particular 2-, 4-, and 8-descent on genus-one quartics are algorithmic. (Cited.)
- **(CT)** Cassels–Tate pairing ⟨·,·⟩ : Sha(J) × Sha(J) → Q/Z, alternating and (if Sha finite) nondegenerate; computable on Selmer quotients (Poonen–Stoll, *The Cassels–Tate pairing on polarized abelian varieties*, Ann. Math. 150 (1999); Fisher–Newton; Steiner). The second-descent image Im(Sel^{(n^2)} → Sel^{(n)}) is cut out by this pairing. (Cited.)
- **(BM)** For a torsor X under an abelian variety J over Q, the Brauer–Manin set X(A_Q)^{Br} is cut out inside X(A_Q) by the Cassels–Tate pairing against Sha(J); the descent obstruction equals the Brauer–Manin obstruction; and it is the **only** obstruction to X(Q) ≠ ∅ **iff** Sha(J) is finite (Manin; Wang; Skorobogatov, *Torsors and rational points*, §6; Stoll, *Finite descent obstructions and rational points on curves*, Algebra & Number Theory 1 (2007)). (Cited.)
- **(LocSol)** Everywhere-local-solubility of a genus-one model is decidable (good reduction outside an explicit finite set; Hensel/compactness at bad primes and ∞; point-count at good primes). (Classical, cited.)
- **(Filter)** GammaCoreCongruenceFilterIsEffective (173c0da): U = ∏_{ℓ|D} U_ℓ is clopen and computable; U_ℓ is the preimage of an explicit finite S_ℓ ⊆ E_0(Z/ℓ^{a_ℓ}) under reduction, and is a union of cosets of H_ℓ := ker(E_0(Q_ℓ) → E_0(Z/ℓ^{a_ℓ})). period(E_0)|4, so ELS ⇒ [E_0] ∈ Sha(J)[4]. (Cited, and the starting point of §2.)

## 2. The congruence filter is a Kummer condition (Theorem W3-A)

Work with E_0 everywhere locally soluble (otherwise (Γ) is NO by (LocSol), decided at once). Then E_0(Q_ℓ) ≠ ∅ for all ℓ, and choosing a local point identifies E_0(Q_ℓ) ≅ J(Q_ℓ) as a J(Q_ℓ)-torsor; the subgroups H_ℓ of (Filter) become open finite-index subgroups under this torsor action, and "union of H_ℓ-cosets" is well-defined.

**Lemma 2.1 (the level subgroup contains a multiplication image).** For each ℓ | D the finite abelian group E_0(Q_ℓ)/H_ℓ has a computable exponent e_ℓ, and [e_ℓ]E_0(Q_ℓ) ⊆ H_ℓ. Setting M := lcm_{ℓ|D} e_ℓ, we have [M]E_0(Q_ℓ) ⊆ H_ℓ for every ℓ | D, so H_ℓ is a union of cosets of [M]E_0(Q_ℓ).

*Proof.* E_0(Q_ℓ)/H_ℓ is finite (Filter; Form), hence of finite exponent e_ℓ, so multiplication by e_ℓ lands in H_ℓ; this is the torsor action translated into J(Q_ℓ). lcm gives the uniform M. All quantities are computable from the integral model and D ((Form): the component group, |E_0(Q_ℓ)[e_ℓ]| and the formal-group level a_ℓ determine #(E_0(Q_ℓ)/[m]) and the index). ∎

**Remark 2.2 (M is 2-primary up to tame part).** The congruence has modulus D; the formal-group layers contribute ℓ-power exponent at ℓ | D, and the component groups a tame part. For the *global obstruction* only the 2-primary structure of Sha matters (period | 4, §0), so the descent in §§3–4 is taken at 2-power level; the odd/tame part of M is absorbed into the finite local bookkeeping of (Filter) and carries no Sha. We keep a general M in Lemma 2.1 and specialise to 2-power descent where Sha enters.

**Proposition 2.3 (W3-A).** Let δ_M : E_0(Q) → ∏_{ℓ|D} E_0(Q_ℓ)/[M]E_0(Q_ℓ) be reduction followed by the local M-Kummer quotients. There is a computable finite subset A ⊆ ∏_{ℓ|D} E_0(Q_ℓ)/[M]E_0(Q_ℓ) such that for P ∈ E_0(Q): P ∈ U ⟺ δ_M(P) ∈ A. Consequently (Γ) holds iff δ_M(E_0(Q)) ∩ A ≠ ∅.

*Proof.* By Lemma 2.1 each U_ℓ, being a union of H_ℓ-cosets and H_ℓ a union of [M]E_0(Q_ℓ)-cosets, is a union of [M]E_0(Q_ℓ)-cosets; let A_ℓ ⊆ E_0(Q_ℓ)/[M] be the corresponding finite set of classes and A := ∏_ℓ A_ℓ. Membership P ∈ U = ∏_ℓ U_ℓ is then exactly δ_M(P) ∈ A. Finiteness and computability of A follow from (Form) and (Filter). ∎

Thus the QS(4)-specific congruence is **a condition on the M-descent image of the torsor**, a finite object. The question "(Γ)?" is now: *does the global M-Kummer image meet the finite admissible set A?* — and the M-Kummer image is what descent computes, up to Sha.

## 3. Descent on the torsor E_0 refined by A; the unconditional NO (Theorem W3-B)

### 3.1 The refined Selmer set

Fix M = 2^m · M_odd from Lemma 2.1 (M_odd handled by finite local bookkeeping, Remark 2.2). By (nDesc) the M-coverings of the torsor E_0 form a finite computable set of genus-one models; they are a torsor under Sel^{(M)}(J/Q) ⊆ H^1(Q, J[M]), and the subset that is everywhere locally soluble is the **torsor M-Selmer set** Sel^{(M)}(E_0/Q). A rational point P ∈ E_0(Q) lifts to exactly one M-covering (the one through P), and its class records δ_M(P). The local image of each covering at ℓ | D determines whether that covering can carry a point mapping into A_ℓ. Define

  Sel^{(M)}_A(E_0/Q) := { M-coverings C of E_0 that are everywhere locally soluble **and** whose local class at each ℓ | D lies in A_ℓ }.

This is a finite, computable subset of Sel^{(M)}(E_0/Q): local solubility is (LocSol) per covering, and the A_ℓ-condition is the finite linear-algebra test of Proposition 2.3 read on the covering's local class ((Form), (nDesc)). **No Mordell–Weil input enters.**

**Lemma 3.1 (necessity).** If (Γ) holds, then Sel^{(M)}_A(E_0/Q) ≠ ∅. Contrapositive: Sel^{(M)}_A(E_0/Q) = ∅ ⇒ (Γ) is NO.

*Proof.* A witness P ∈ E_0(Q) ∩ U lies on an M-covering C_P that is everywhere locally soluble (it has the global point P, hence local points everywhere) and whose local class at each ℓ | D is δ_M(P)_ℓ ∈ A_ℓ (Proposition 2.3). So C_P ∈ Sel^{(M)}_A, which is therefore nonempty. ∎

This already gives one unconditional, decidable NO-certificate: **compute Sel^{(M)}_A; if empty, output NO.** It subsumes the plain "not ELS ⇒ NO" and the level-D local failure "some U_ℓ = ∅" of (Filter), and strictly refines them by also using the covering obstruction (a class can be ELS yet have no ELS A-compatible covering).

### 3.2 The Cassels–Tate / Brauer–Manin sharpening

Sel^{(M)}_A nonempty does not yet force a rational point: a covering may be everywhere locally soluble yet represent a nonzero class of Sha(J)[M], hence have no Q-point. The next unconditional filter is (CT)/(BM):

**Lemma 3.2 (Cassels–Tate NO-certificate).** Let C ∈ Sel^{(M)}_A with class ξ_C ∈ Sel^{(M)}(J/Q) (after fixing the torsor base; ξ_C is well-defined modulo the image of E_0's own class). If for every C ∈ Sel^{(M)}_A the class ξ_C fails the second-descent / Cassels–Tate test — i.e. ξ_C ∉ Im(Sel^{(M^2)}(J/Q) → Sel^{(M)}(J/Q)), equivalently ⟨ξ_C, ·⟩ is forced nonzero against a locally-everywhere-trivial class — then C(Q) = ∅ for every such C, so (Γ) is NO. This is computable from (nDesc) + (CT), with no generators and no Sha-finiteness hypothesis.

*Proof.* A covering carrying a rational point has class in the image of the global points, which lies in ∩_k Im(Sel^{(M^k)} → Sel^{(M)}); if ξ_C already leaves Im(Sel^{(M^2)} → Sel^{(M)}) it cannot carry a Q-point. The pairing description of that image is (CT) (Poonen–Stoll; Fisher–Newton). Soundness needs no finiteness of Sha: non-liftability to the next descent level is a purely local-to-global cohomological computation. ∎

**Proposition 3.3 (Brauer–Manin form; W3-B).** Translate U into an adelic clopen neighbourhood 𝒰 ⊆ E_0(A_Q) (𝒰_v = E_0(Q_v) for v ∤ D, v = ∞; 𝒰_ℓ = U_ℓ for ℓ | D). Then (Γ) is YES iff E_0(Q) ∩ 𝒰 ≠ ∅, and

  E_0(Q) ∩ 𝒰 ⊆ 𝒰 ∩ E_0(A_Q)^{Br}.

The right side is cut out by the Cassels–Tate pairing against Sha(J) ((BM)), hence computable from Selmer data alone. If 𝒰 ∩ E_0(A_Q)^{Br} = ∅ then (Γ) is NO, unconditionally. The procedure "compute Sel^{(M)}_A and the Cassels–Tate obstruction on it; if it certifies emptiness, output NO" is sound, effective, Mordell–Weil-free, and Sha-hypothesis-free; it halts with NO on exactly the recursively enumerable set of instances where descent reaches an obstruction. This proves Theorem W3-B.

*Proof.* E_0(Q) embeds in E_0(A_Q) and lands in the Brauer–Manin set (Manin; the Brauer pairing vanishes on global points by global class field theory / reciprocity). Intersecting with 𝒰 gives the displayed inclusion. The equality "descent obstruction = Brauer–Manin obstruction" and the Cassels–Tate description of the pairing are (BM)+(CT). Emptiness of 𝒰 ∩ E_0(A_Q)^{Br} forces E_0(Q) ∩ 𝒰 = ∅. Each ingredient — Sel^{(M)}_A, the pairing, 𝒰's local classes — is finite and computable without generators ((nDesc),(CT),(Form)). r.e.-ness: enumerate M = 2,4,8,… (times the fixed odd part); the obstruction, when present, appears at some finite level. ∎

**Honest boundary of W3-B.** Without a Sha input, Proposition 3.3 is *one-sided*: a nonempty, Cassels–Tate-surviving Sel^{(M)}_A does **not** certify YES, because a surviving class could still be a nonzero element of Sha(J) of 2-divisibility exceeding the descent level reached. This is exactly the irreducible wall of the brief's residual. Removing it is §4.

## 4. Minimal input for full decidability: a Sha[2^∞] exponent bound (Theorem W3-C)

### 4.1 The input

Let **B** be an integer with Sha(J/Q)[2^∞] = Sha(J/Q)[2^B]. Equivalently, Sha(J)[2^∞] is finite and annihilated by 2^B. (Existence of any such B ⟺ Sha(J)[2^∞] finite, the relevant Clay-level open problem; our point is that *this single integer* is all the transcendental input (Γ) needs.) Because the obstruction is 2-primary (period | 4, §0), no other prime's Sha enters.

**Lemma 4.1 (descent self-terminates at level 2^{B+1}).** Suppose Sha(J)[2^∞] = Sha(J)[2^B]. Then for every k ≥ B+1 the natural map
  Im(Sel^{(2^{k})}(J/Q) → Sel^{(2^{B+1})}(J/Q))
stabilises and equals the image of the global Kummer map E_0(Q) → E_0(Q)/2^{B+1} (base-point-twisted on the torsor). Equivalently: the only Selmer classes at level 2^{B+1} that lift to arbitrarily high 2-power descent are those coming from E_0(Q); the Sha-contamination is squeezed out beyond exponent 2^B.

*Proof.* From 0 → E_0(Q)/2^k → Sel^{(2^k)}(J/Q) → Sha(J)[2^k] → 0 and the compatibility of the descent maps, a class at level 2^{B+1} lifts to all levels 2^k iff its image in Sha(J)[2^{B+1}] is infinitely 2-divisible inside Sha(J)[2^∞]. Since Sha(J)[2^∞] = Sha(J)[2^B] is finite of exponent 2^B, its only 2^{B+1}-divisible-to-all-orders element is 0. Hence the stable image is exactly the image of E_0(Q). Finiteness of Sha also makes the Cassels–Tate pairing nondegenerate ((CT)), so the stabilised image is cut out by finitely many pairing conditions and is computable. ∎

**Proposition 4.2 (W3-C, decidability).** Given B, (Γ) is decidable, as follows, with **no Mordell–Weil generators**:
1. If E_0 not ELS, output NO ((LocSol)).
2. Compute Sel^{(2^{B+1})}(J/Q) and the Cassels–Tate pairing on it ((nDesc),(CT)); by Lemma 4.1 extract the exact image I := δ_{2^{B+1}}(E_0(Q)) ⊆ ∏_{ℓ|D} E_0(Q_ℓ)/[2^{B+1}] (combined with the odd/tame local data of M via (Filter), Remark 2.2, giving δ_M(E_0(Q))).
3. The rank r is read off: dim_{F_2} (E_0(Q)/2) = r + dim J(Q)[2], and the torsion is computable ((Tors), Nagell–Lutz/Mazur) — r is thus an **output**.
4. Compute A (Proposition 2.3). Output YES iff δ_M(E_0(Q)) ∩ A ≠ ∅, i.e. iff I meets the image of A. This is a finite check in a finite abelian group.

*Proof.* Correctness of step 2 is Lemma 4.1 (the image is exact, not merely an upper bound, once descent passes the Sha exponent). Since [M]E_0(Q_ℓ) ⊆ H_ℓ (Lemma 2.1) and M | 2^{B+1}·M_odd with the odd/tame part finite-locally resolved, knowing δ_M(E_0(Q)) exactly determines the image of E_0(Q) in ∏_ℓ E_0(Q_ℓ)/H_ℓ, which by Proposition 2.3 decides U-membership. No generator of J(Q) is produced: only the finite mod-2^{B+1} descent image is used. ∎

**Remark 4.3 (B alone suffices; rank is derived).** Step 3 shows the Mordell–Weil rank r is an *output* of the B-bounded descent, not an independent input. We therefore pin the minimal transcendental input as the **single integer B** (the 2-primary Sha exponent bound). The brief's candidate "[MW rank + Sha bound]" is thus refined downward: rank is free. (Including r independently is a harmless cross-check and also covers the weaker situation where only an order bound #Sha(J)[2^∞] ≤ 2^N — hence exponent ≤ 2^N — is known; then take B = N.)

### 4.2 Strictly weaker than effective Mordell–Weil

**Proposition 4.4 (strict reduction of input strength).** 
(a) Effective Mordell–Weil ⇒ B is computable: generators + torsion let one compute Sel^{(2^k)} and match dimensions until Sha[2^k] stabilises, yielding B. 
(b) There is **no** computable function B ↦ (generators of J(Q)). Indeed, fix r = 1 and trivial Sha (so B = 0): the generator's canonical height ĥ(G) = regulator is unbounded across such J (e.g. curves of rank 1 with arbitrarily large generator height — Mordell–Weil lattices of fixed rank realise arbitrarily large covolume), while the pair (r, B) = (1, 0) is constant. A map (r,B) ↦ generators would bound ĥ(G) in terms of (r,B), contradicting unboundedness. 
(c) Nevertheless (Γ) is decided from B alone (Proposition 4.2). 
Hence the input "Sha[2^∞] exponent bound B" is **strictly weaker** than "effective Mordell–Weil (generators)", yet sufficient for (Γ). "(Γ) decidable" therefore sits strictly below "effective Mordell–Weil" in the input-strength preorder.

*Proof.* (a) standard; (b) the stated unboundedness of generator heights at fixed rank and trivial Sha is classical (ranks-and-heights of elliptic curves; the regulator is not bounded by rank), so no computable bound on generators can depend only on (r,B); (c) is Proposition 4.2. Combining: B is produced by generators but does not produce them, and B decides (Γ), giving the strict separation. ∎

## 5. Summary: the sharp W3 picture of (Γ)

For an instance (E_0, D, p):

1. **Unconditional, decidable NO filters** (no generators, no Sha hypothesis), in increasing strength:
   (a) E_0 not ELS ⇒ NO ((LocSol)); (b) some U_ℓ = ∅ ⇒ NO ((Filter)); (c) Sel^{(M)}_A(E_0/Q) = ∅ ⇒ NO (Lemma 3.1); (d) Cassels–Tate / Brauer–Manin obstruction on Sel^{(M)}_A ⇒ NO (Prop. 3.3). These make **NO semi-decided unconditionally** (Theorem W3-B); the set of instances they catch is recursively enumerable.
2. **The one-sided wall:** a Cassels–Tate-surviving nonempty Sel^{(M)}_A does not certify YES without bounding Sha — the irreducible 2-primary Sha residue of the brief.
3. **Full decidability input:** a single integer **B** with Sha(J)[2^∞] = Sha(J)[2^B] (Theorem W3-C). From B: descent self-terminates at 2^{B+1}, outputs rank r and the exact mod-M image of E_0(Q), and decides (Γ) — **no generators**. B is strictly weaker than effective Mordell–Weil (Prop. 4.4), and is a theorem (so (Γ) is unconditionally decided) on every J where Sha(J)[2^∞] is known finite with an exponent bound: e.g. analytic rank ≤ 1 (Kolyvagin/Gross–Zagier, cf. GammaCoreDecidableInAnalyticRankAtMostOne 4a4fa31), 2-Selmer rank 0 (GammaCoreAndTwoSelmerRankZero a81acad, where B = 0), and the Iwasawa-theoretic rank-2 families of the W2 lane.

**Net statement.** (Γ) with answer NO is semi-decided unconditionally by torsor descent / Brauer–Manin, from Selmer data alone. (Γ) is fully decidable from the single integer bound B on the exponent of Sha(J)[2^∞] — strictly weaker than Mordell–Weil generators, with rank as a by-product. Closing (Γ) unconditionally for all inputs is therefore equivalent to producing such a B uniformly, i.e. to effective finiteness of Sha(J)[2^∞] for genus-one-quartic Jacobians — and is a theorem exactly where that is known.

## 6. Honest limits

(a) We do not remove the Sha dependence in general; we reduce it to the sharpest possible input (one integer B, 2-primary only) and show rank and generators are both *more* than needed — generators strictly more. (b) The "descent obstruction = Brauer–Manin, and it is the only obstruction iff Sha finite" facts are (BM), cited, not reproved. (c) Lemma 4.1's self-termination uses finiteness of Sha[2^∞]; without *any* bound, descent only gives monotone upper bounds (semi-decidability, §3), matching the known state of the art. (d) Effectivity means primitive-recursive given B; without B the only incomputability resides, as in the parent and filter packages, in the Sha/Mordell–Weil oracle. (e) The height-unboundedness in Prop. 4.4(b) is used only to separate input strengths, not in any decision procedure.

## 7. Prior art (K0 check, 2026-12-07)

Searched Dugongue/MathProofs and the literature for: torsor/Brauer–Manin treatment of the QS(4) (Γ) core; reduction of the residue-class congruence to a Selmer condition; and the minimal-input (Sha-exponent-bound) characterisation. The sibling packages **GammaCoreCongruenceFilterIsEffective** (173c0da, reduces (Γ) to effective MW; the clopen filter), **GammaCoreDecidableInAnalyticRankAtMostOne** (4a4fa31), and **GammaCoreAndTwoSelmerRankZero** (a81acad, the B = 0 extreme) are cited and extended. The n-descent machinery (nDesc), Cassels–Tate (CT), and descent-obstruction = Brauer–Manin (BM) are classical and cited, not claimed. We found no prior treatment that (i) exhibits the (Γ) congruence filter as a Kummer/Selmer condition on the torsor (Theorem W3-A), (ii) gives the unconditional Mordell–Weil-free NO semi-decision for the *refined* (Γ) via Sel^{(M)}_A + Cassels–Tate (Theorem W3-B), or (iii) pins full decidability to a single 2-primary Sha exponent bound with rank as output and proves strict weakness vs generators (Theorem W3-C). The novelty claim is confined to Theorems W3-A/B/C and §5, and to this search.

## Results table

| # | Statement | Status | Hypotheses |
|---|-----------|--------|------------|
| W3-A | (Γ) congruence filter U factors through the M-Kummer image δ_M(E_0(Q)); U-membership = membership in a finite admissible set A | proved (informal) | ELS; (Jac),(Form),(Filter) |
| W3-B | NO is semi-decided unconditionally by torsor descent: Sel^{(M)}_A empty, or Cassels–Tate/Brauer–Manin obstruction, ⇒ NO; no generators, no Sha hypothesis | proved (informal) | (nDesc),(CT),(BM),(LocSol) |
| W3-C | Given B with Sha(J)[2^∞]=Sha(J)[2^B], (Γ) is fully decidable; rank r is an output; strictly weaker than MW generators | proved (informal) | Sha(J)[2^∞] finite with exponent bound B |
| §5 | Closing (Γ) unconditionally for all inputs ⟺ uniform effective finiteness of Sha(J)[2^∞] for genus-one-quartic Jacobians | characterisation | — |

## Open questions

1. Is there a decision of (Γ) that avoids even the exponent bound B — e.g. a self-certifying descent that detects its own termination from the Cassels–Tate pairing alone? (Equivalent to effective Sha-finiteness in 2-primary part.)
2. Can the odd/tame part M_odd of the modulus (Remark 2.2) ever carry a genuine obstruction, or is it always resolved by finite local bookkeeping? (We claim the latter; a clean lemma would tighten §2.)
3. Quantify the r.e. NO-set of Theorem W3-B: for which arithmetic of (E_0, D) does the Brauer–Manin obstruction on 𝒰 appear already at level 2 or 4?

## Credits

Builds on QuadraticSystemsInFourUnknownsThreeHardCores (3fac23e) and the W1 gamma packages (173c0da, 4a4fa31, a81acad), all Dugongue/MathProofs. Uses An–Kim–Marshall–Marshall–McCallum–Perlis (Jacobians of genus-one curves); Cremona–Fisher–O'Neil–Simon–Stoll (explicit n-descent); Poonen–Stoll and Fisher–Newton (Cassels–Tate pairing); Manin, Skorobogatov, Stoll (descent = Brauer–Manin obstruction). Informal mathematics, not independently audited.

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
