# Proof: large-cardinal Busy Beaver rows by containment transfer, and the barrier among them

## 0. Conventions and sources

BB(k) is the ordinary blank-tape binary Busy Beaver function with k working states, counting moves through the first halt. For a c.e. theory T interpreting arithmetic (set theories via finite ordinals) write

R(T, k) :  ∀b ¬Prov_T(⌜BB(k) = ḃ⌝),

where ḃ is the numeral for b. "N_T ≤ k" abbreviates the assertion that R(T, k′) holds for all k′ ≥ k.

**[G]** E. Glazer, github.com/elliotglazer/busy-beaver, commit 77450d8 (11 December 2026), research-notes/ordinary-bounds-12674.md, with the linked proofs. For each listed theory T′ and count k(T′) it states the paper conclusion

EFA + Con(T′) ⊢ R(T′, k(T′)),

and the same at every larger count by padding. The rows used here, as in revision 12676 of the bbchallenge wiki page "Logical independence":

| T′ | k(T′) | source of the machine |
|---|---:|---|
| ZFC + I3 | 276 | J. Chang |
| ZFC + huge cardinal | 411 | numerical-records/huge411 in [G] |
| ZFC + Woodin cardinal | 450 | numerical-records/woodin450 in [G] |
| ZFC + 0# | 339 | maxilism |
| ZFC + subtle cardinal | 315 | numerical-records/subtle315 in [G] |
| ZFC + weakly compact cardinal | 354 | numerical-records/weak354 in [G] |
| M = ZFC + {∃κ Mahlo(κ, n) : n ∈ ω} | 181 | NF_CS_181 (December 2 NF package), with the finite Mahlo printer of [G] |
| ZFC + Mahlo cardinal | 352 | numerical-records/mahlo352 in [G] |

In [G], Mahlo(κ, 0) is inaccessibility and Mahlo(κ, n+1) says κ is inaccessible and {α < κ : Mahlo(α, n)} is stationary in κ. So Mahlo(κ, 1) says κ is a Mahlo cardinal.

Everything below is used as a black box from [G]: we never open the machines. The only input is the displayed implication for each T′.

## 1. The containment transfer

**Lemma 1.1.** Let T and T′ be theories in the language of set theory, both containing ZF, with T = ZF + Σ and T′ = ZF + Σ′ for finite or elementary-recognisable sets of sentences. Suppose that for each σ ∈ Σ there is a T′-proof π_σ of σ, and that the map σ ↦ π_σ is elementary (for finite Σ it is a finite table). Then

EFA ⊢ ∀φ (Prov_T(φ) → Prov_{T′}(φ)),

and consequently EFA + Con(T′) ⊢ R(T, k) whenever EFA + Con(T′) ⊢ R(T′, k).

*Proof.* Given a T-proof p of φ, replace each use of an axiom σ ∈ Σ by the proof π_σ, and keep the ZF axioms and logical steps. The result is a T′-proof of φ of length elementary in that of p, and EFA proves by bounded induction on p that the replacement is a correct T′-proof of φ. The two theories have the same language, so arithmetic sentences, the formula BB(k) = x and numerals are interpreted identically and no identification of number systems is needed. Now argue in EFA + Con(T′). If some T-proof of BB(k) = ḃ existed, the replacement would give a T′-proof of the same sentence, contradicting R(T′, k). ∎

The new entries in this package come from applying Lemma 1.1 to pairs where the stronger theory has the **smaller** machine. The hypothesis needed is Con(T′), the consistency of the stronger theory. This is a conditional entry in the sense of the italicised entries of the wiki table, for example "132 assuming Con(NF)".

## 2. What ZFC + I3 proves

I3 is the axiom: there are a limit ordinal λ and a nontrivial elementary embedding j : V_λ → V_λ. Let κ = crit(j) < λ and κ_n = j^n(κ). Since κ ∈ V_λ, every κ_n is in V_λ, so κ_n < λ for all n. Each of the statements below is a standard ZFC theorem; we give the short derivations since only the first few levels of the embedding are used.

**Lemma 2.1 (I3 ⇒ measurable).** U₀ = {X ⊆ κ : κ ∈ j(X)} is a nonprincipal κ-complete ultrafilter on κ. So κ is measurable.

*Proof.* Each X ⊆ κ is in V_{κ+1} ⊆ V_λ, so j(X) is defined. Elementarity of j for the Δ₀ facts "X ∩ Y", "κ \ X" and "⋂_{α<γ} X_α" (for a sequence in V_λ of length γ < κ, which j fixes coordinatewise because j(α) = α for α < κ) gives the ultrafilter properties and κ-completeness. Nonprincipality: j({α}) = {α} for α < κ. ∎

**Lemma 2.2 (I3 ⇒ huge).** κ is huge with target κ₁.

*Proof.* Put U = {X ⊆ P(κ₁) : j″κ₁ ∈ j(X)}. Here P(P(κ₁)) ∈ V_{κ₁+3} ⊆ V_λ, so j(X) is defined, and j″κ₁ ∈ P(κ₂) lies in V_λ. As in Lemma 2.1, U is a κ-complete ultrafilter. It is normal: if f(x) ∈ x for U-almost all x, then j(f)(j″κ₁) ∈ j″κ₁, say j(f)(j″κ₁) = j(α), and then {x : f(x) = α} ∈ U. Finally, Δ₀ elementarity gives j({x ⊆ κ₁ : ot(x) = κ}) = {y ⊆ κ₂ : ot(y) = κ₁}, which contains j″κ₁. By the ultrafilter characterisation of hugeness (A. Kanamori, *The Higher Infinite*, §24: κ is huge iff some κ-complete normal ultrafilter U over P(μ) contains {x ⊆ μ : ot(x) = κ}), κ is huge. ∎

**Lemma 2.3 (huge ⇒ Woodin).** If κ is huge with embedding i : V → M, M^{i(κ)} ⊆ M, then κ is a Woodin cardinal.

*Proof.* Put μ = i(κ). Since M is closed under μ-sequences and μ is inaccessible in M, μ is regular in V, and P(α) ⊆ M for α < μ gives that μ is a strong limit in V. For γ < μ, i″γ ∈ M, so W_γ = {X ⊆ P_κ(γ) : i″γ ∈ i(X)} is a normal fine measure on P_κ(γ), and W_γ ∈ V_μ. Hence V_μ ⊨ ZFC + "κ is supercompact". Every supercompact cardinal is Woodin (a ZFC theorem; Kanamori §26), so V_μ ⊨ "κ is Woodin". Woodinness of κ is a statement about V_{κ+1} (for every A ⊆ V_κ there is α < κ that is γ-A-strong for all γ < κ, witnessed by extenders in V_κ), and V_{κ+1} ⊆ V_μ, so κ is Woodin in V. ∎

**Corollary 2.4.** ZFC + I3 proves each of: ∃ huge cardinal; ∃ Woodin cardinal; 0# exists; ∃ subtle cardinal; ∃ weakly compact cardinal; ∃ Mahlo cardinal; ∃κ Mahlo(κ, n) for every standard n.

*Proof.* Huge by Lemma 2.2. Woodin by Lemma 2.3, applied to the huge embedding from Lemma 2.2. The measurable κ of Lemma 2.1 gives the rest by standard ZFC theorems (Kanamori §§6–9): 0# exists if there is a measurable cardinal (Silver, via Rowbottom's theorem); every measurable cardinal is ineffable, hence subtle and weakly compact; every weakly compact cardinal κ is Mahlo(κ, n) for every n (indeed {α < κ : Mahlo(α, n)} is stationary in κ by Π¹₁-indescribability, by induction on n). ∎

## 3. The new conditional entries

**Theorem 3.1.** In EFA, each of the following is provable from the displayed consistency hypothesis:

| Row T | unconditional entry of [G] | new entry | hypothesis |
|---|---:|---:|---|
| ZFC + huge cardinal | 411 | **276** | Con(ZFC + I3) |
| ZFC + Woodin cardinal | 450 | **411** | Con(ZFC + huge cardinal) |
| ZFC + Woodin cardinal | 450 | **276** | Con(ZFC + I3) |
| ZFC + weakly compact cardinal | 354 | **276** | Con(ZFC + I3) |
| ZFC + Mahlo cardinal | 352 | **181** | Con(ZFC + {∃κ Mahlo(κ, n)}ₙ) |
| ZFC + 0# | 339 | **276** | Con(ZFC + I3) |
| ZFC + subtle cardinal | 315 | **276** | Con(ZFC + I3) |

That is, for each line, EFA + Con(T′) ⊢ R(T, k) for every k at least the new entry.

*Proof.* Each line is Lemma 1.1 with T′ the theory in the hypothesis and the input EFA + Con(T′) ⊢ R(T′, k(T′)) from [G], padded to larger k. The containments: lines with T′ = ZFC + I3 are Corollary 2.4 (a single fixed ZFC + I3 proof of the one extra axiom of T). The Woodin line with T′ = ZFC + huge is Lemma 2.3. The Mahlo line uses that ZFC + Mahlo is the n = 1 axiom of M, so T ⊆ T′ literally. ∎

**Remarks.**
1. *Pareto structure.* EFA ⊢ Con(ZFC + I3) → Con(ZFC + huge) by Lemma 1.1, and EFA ⊢ Con(ZFC + I3) → Con(M) likewise. So in the Woodin row the two new entries are incomparable (smaller count against stronger hypothesis), and in the Mahlo row 181 dominates the I3 entry 276 in both coordinates.
2. *The axiom formulations.* Lemma 1.1 needs ZFC + (the axiom in the machine's target) to prove the axiom of the row, in the formulation the row's machine uses. [G] targets the standard formulations (I3 with λ limit; one huge, Woodin, subtle, weakly compact or Mahlo cardinal; 0# as the sharp of L). If a machine uses an equivalent presentation, the ZFC proof of the equivalence is one more fixed table entry in Lemma 1.1.
3. *The table becomes monotone on this chain.* After Theorem 3.1, along ZFC + Mahlo ⊆ ZFC + weakly compact ⊆ … ⊆ ZFC + huge ⊆ ZFC + I3, a stronger theory no longer has a smaller best entry than a weaker one, provided conditional entries are allowed.

## 4. None of these entries can become unconditional by a single-machine transfer

Recall the barrier from our earlier package BusyBeaverRowsForWeakArithmeticsDropTo141AssumingOnlyConPA (Proposition 2.2 there): if T and T′ are consistent and either T ⊢ Con(T′) or T′ ⊢ Con(T), then a T′-machine (one that halts iff T′ is inconsistent, provably so in the sense of [G]) is not a single-machine witness for R(T, k) over EFA + Con(T). For completeness, the case used here:

**Proposition 4.1.** Let H(M′) say that M′ halts on the blank tape, with T′ ⊢ ¬H(M′) → Con(T′) (the internal direction of [G]). Suppose T′ is consistent and T′ ⊢ Con(T). Then EFA + Con(T) ⊬ ¬H(M′). So no argument that derives the numeral-value conclusion for T from the non-halting of M′ can use Con(T) alone; it needs a hypothesis that implies Con(T′).

*Proof.* If EFA + Con(T) ⊢ ¬H(M′), then T′, which contains EFA and proves Con(T), proves ¬H(M′) and hence Con(T′). This contradicts the second incompleteness theorem for the consistent theory T′. ∎

**Consistency facts for the pairs of Theorem 3.1.** ZFC + I3 ⊢ Con(ZFC + huge): κ₂ is inaccessible and V_{κ₂} contains the ultrafilter of Lemma 2.2, so V_{κ₂} ⊨ ZFC + "κ is huge". The same model satisfies each of the weaker axioms of Corollary 2.4. ZFC + huge ⊢ Con(ZFC + Woodin): with μ as in Lemma 2.3, V_μ ⊨ ZFC + "κ is Woodin". M ⊢ Con(ZFC + Mahlo): if Mahlo(κ, 2) then κ is inaccessible with a Mahlo cardinal below it, so V_κ ⊨ ZFC + ∃ Mahlo. So every new entry in Theorem 3.1 lies strictly beyond the barrier: its hypothesis cannot be weakened to the row's own consistency by any argument that only uses the cited machine.

## 5. What does not transfer

* **0# to weakly compact or Mahlo.** ZFC + 0# does not prove that a weakly compact or Mahlo cardinal exists: if 0# exists and θ is the least inaccessible, then V_θ ⊨ ZFC + "0# exists" with no inaccessible cardinal. So Lemma 1.1 does not apply. ZFC + 0# proves Con(ZFC + weakly compact) (Silver indiscernibles are weakly compact in L), so by Proposition 4.1 the 339-state machine is not even an unconditional witness for those rows. A consistency-only transfer (T′ ⊢ Con(T) without T ⊆ T′) would need T itself to prove the converse direction ¬Con(T′) → H(M′) of the source comparison. [G] proves that direction inside T′, so we do not claim the conditional entry 339 for the weakly compact or Mahlo rows.
* **I0 at 469 and the DC Reinhardt machine at 336.** The wiki notes that ZF(j) + DC + Reinhardt proves Con(ZFC + I0). That is a consistency statement, not a containment, so Lemma 1.1 does not apply. If the consistency proof goes through a definable inner model of ZFC + I0, which has the same ω, then ZFC + I0 is interpreted in ZF(j) + DC + Reinhardt preserving arithmetic. The proof of Lemma 1.1 then goes through and gives the I0 row **336 assuming Con(ZF(j) + DC + Reinhardt)**. We have not checked that the published argument has this form, so this is stated as conditional on that.
* **Choiceless rows.** ZF + limit club Berkeley (516) ⊇ ZF + Berkeley (451), and ZF(j) + DC + Reinhardt (336) ⊇ ZF(j) + Reinhardt (287). In both pairs the stronger theory has the larger machine, so containment gives nothing new.
* **Other candidates for the weakly compact, subtle and 0# rows.** The table theories with machines below 276 are NF (132), PA (141), ZF/ZFC/NBG (159), NF + AxCount (170), M and NF + CS (181), EFA (187), Z (219), PRA (235) and Z₂ (245). None of them except possibly M proves that a weakly compact cardinal, a subtle cardinal or 0# exists. The set theories among them other than M hold in L_θ for θ the least inaccessible of L (NF and NF + AxCount by their known strength, which is below ZFC + inaccessible), and L_θ has none of these. M holds in L_μ for μ the least cardinal of L that is Mahlo of every finite order, and L_μ has no weakly compact cardinal (each weakly compact cardinal is a limit of such cardinals) and no 0#. Whether M proves that a subtle cardinal exists is left open here; if it does, the subtle row gets 181 assuming Con(M). Among the theories with machines between 276 and the row's own count, ZF(j) + Reinhardt (287) is choiceless and contains none of these ZFC theories. ZFC + subtle (315) does not prove that 0# exists, since a subtle cardinal relativises to L. We did not settle whether ZFC + ∃ subtle proves that a weakly compact cardinal exists. If it does, the weakly compact row also gets 315 assuming Con(ZFC + subtle), which is incomparable with the I3 entry.
