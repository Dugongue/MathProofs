# How the pieces assemble

This file derives the speck statement of the README from the cited packages. Nothing here is new mathematics beyond the bookkeeping. Each step names the theorem it uses.

Notation: γ = gcd(n, q − 1); π(g) = d₁d₂d₃; GEO(T, T′) = "some transporter has π = 1"; KUM = TI_SL under the GEO promise.

**Step 1 (splitting, every input).** OQ 1.9 ⟺ GEO ≤ TI ∧ KUM ≤ TI.
- (⇒) GEO ≤ TI_SL with γ² queries on the same first tensor. The queries are TI_SL(T, hT′) for h = (diag(a,1,…), diag(b,1,…), diag((ab)^{-1},1,…)), with a, b over representatives of F^*/F^{*n}. KUM is a promise restriction of TI_SL.
- (⇐) TI_SL = GEO ∧ (KUM under GEO).

(SpecialLinearTensorIsomorphismReductionTree, Theorem 3.1.)

**Step 2 (generic core).** For n ≥ 8 the strongly rigid tensors have density 1 − O(q^{−n²+6n+3}) (Lemma R of TensorStructureQueriesSeeOnlyDeterminants). On them, TI_SL = TI ∧ [π = 1] ∧ [d₁ ∈ F*ⁿ] ∧ [d₂ ∈ F*ⁿ] (RigidChargeSplittingAndKummerConservation, Proposition 1). Permuting the modes carries the d₂-test to a d₁-test, so KUM_ae is one test on d₁ (Tree, RS). If γ = 1 the Kummer tests are vacuous. Over F_q the class of d₁ mod F*ⁿ is detected by the character d ↦ d^{(q−1)/γ}, the γ-th power-residue symbol. This gives (G) and (K).

**Step 3 (invariant form of (G)).** There is an SL³-invariant of degree dn with gcd(d, q − 1) = 1 (CoprimeInvariantDegreesOfCubeTensors, Theorems 1–2). Wherever f(T) ≠ 0, π(g₀)^d = f(T′)/f(T), so π(g₀) = 1 ⟺ f(T′) = f(T). The set {f ≠ 0} contains almost all F_q-points only when q ≫ dn (Tree, edge F). Hence "over large fields". The same object is the only possible algebraic fixed-orbit transport (ChargeTransportIntoAFixedOrbit, Corollary 2).

**Step 4 (field transfer into (G)).** Let E = F_{q^{mn}} and suppose T is strongly rigid over E.
- GEO_{F_q}(T, T′) = TI_SL,E(T, T′), by Lemma 2 (F_q^* ⊆ E^{*n}) and Theorem 3 (Hilbert 90) of SpecialLinearChargeUnderChangeOfScalars.
- An assumed reduction TI_SL,E ≤ TI_E, composed with TI_E ≤ TI_{F_q} (Theorem 4 there), gives GEO_{F_q} ≤ TI_{F_q}.
- If γ = 1, Step 2 makes this all of TI_SL,F_q on those pairs (Corollary 5 there).

**Step 5 (closing the method classes around (K)).** Suppose a procedure depends on the Kummer coordinate only through one of the following:
- algebraic constructions (RigidChargeSplittingAndKummerConservation, Theorem 2);
- algebraic transports into a fixed orbit (ChargeTransportIntoAFixedOrbit, Theorem 1);
- coefficient homomorphisms of a change of field or ring (SpecialLinearChargeUnderChangeOfScalars, Theorem 8);
- base-change-stable procedures (MethodEliminationLadderForSpecialLinearTI, T1).

Each of these maps Kummer classes to Kummer classes, kills them, or is constant on them. So no such procedure separates charge 1 from a nontrivial Kummer charge. Every class of Q occurs inside every rigid orbit (take T′ = gT with prescribed determinant triple). So none of these procedures decides KUM when γ > 1. T2 of the ladder names the complement: disconnected-stabiliser TI queries or q-specific arithmetic.

**Step 6 (closing the query models around both).**
- Model S at subexponential size: Theorem G / Corollary G1.
- One-sided structure queries: q^{Θ(n)} (NormalSubgroupOrbitLaw, Theorem 5).
- Covariant marks: CovariantMarkQueriesForTensorSearch.
- The generic-action world: GenericActionWorldsForSpecialLinearTensorIsomorphism, Theorem 3.
- Algebraic covariants of degree < q when γ > 1: Theorem M5.

Together these give the "reads coordinates non-generically" clause.

**Step 7 (logic).** OQ 1.9 is Σ⁰₂ (ProvabilityOfTensorIsomorphismReductions). A positive answer provable in PV is witness-producing (KPT). A negative answer implies P ≠ NP (ChargePseudorandomnessForSpecialLinearTI, Proposition 5), and in PV it gives PV ⊢ P ≠ NP.

**Step 8 (global fields).** On uniformly rigid pairs over F_q(t), OQ 1.9 follows from OQ 1.9 over all finite fields F_{q^e} (GlobalSpecialLinearTensorIsomorphismByReductionModPrimes, Result 2). F_q embeds as the constant slice (SpecialLinearChargeUnderChangeOfScalars, Theorem 1). So the finite-field rigid core is the bottom of every transfer. Nothing moves the speck to a field where it is known.

**Why the worst case is not covered.** Steps 2–4 need strong rigidity. Strong rigidity is not known to be decidable with a TI oracle. Equivariant constructions Φ satisfy Aut(T) ↪ Aut(Φ(T)), so they cannot rigidify (Tree, failed edges). The worst-case statement is therefore only Step 1.
