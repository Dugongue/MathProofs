# The decidability map of the Manin programme under effective abc

**Status: conditional on effective abc over Q (explicit computable constant C(ε)), labelled abc_Q^eff. Each row states whether it uses further hypotheses (BSD, finiteness of Sha, the announced Diophantine definition of Z in Q, Sun–Xie). Informal, not independently audited.** Earlier packages of this repository are cited by name and commit. They are informal and unaudited.

> **Correction (2026-12-08).** Row 8 and the thresholds paragraph quote m\*(H) ≤ 107. That bound is out of date: ProductThresholdSignSavings (`dee84cd`) and ProductSystemsExactRankReduction (`8282c17`) lowered it to 99, conditional on the same preprint universal system. Read 3 ≤ m\*(H) ≤ 99. For row 7, the unconditional upper bound is r\* ≤ 12 (Sun's eleven unknowns); r\* ≤ 6 rests on the Sun–Xie system. All corrections are collected in ManinLawsAndAbcCorrectionsLedger.

We go through every open decidability question of the programme and ask what effective abc decides. The tool is the companion package AbcCoreLawForDiophantineDecision (`ad51da3`). There, Lemma 1 (orbifold Elkies) says that abc acts only through morphisms with hyperbolic log orbifold base. Theorem B there lists the varieties on which abc is inert: genus-one curves for rational points, log-special varieties, and fibration-free surfaces such as smooth tame surfaces in A³. The answer is uniform.

**Main statement (dividing line).** Under abc_Q^eff, every open decidability question on the list below reduces to the oracle **G1** ("does a genus-one curve over Q have a rational point?"), to point existence on **abc-inert pieces of dimension ≥ 2**, or to both. For each question, the inert residue is nonempty, or the question is not arithmetic over a number field at all. So abc closes the curve part of the programme completely and nothing else.

## Results

| # | Question | Unconditional status | Under abc_Q^eff | Residue / reason | Status of the claim |
|---|---|---|---|---|---|
| 1 | Integral points on affine curves over Z | genus 0, 1 decidable; genus ≥ 2 open (effective Siegel) | **decidable**, points computable | Elkies + Baker + Baker–Coates | proved (folklore assembly) |
| 2 | Two-unknown equations over Z, D₂(Z) | open | **decidable**; ν(Z) ≥ 3 | row 1 | proved (folklore under effective Mordell) |
| 3 | Two-unknown equations over Q, D₂(Q) | ≡_T RANK under announced effective Mordell (`b9311ad`) | **D₂(Q) ≡_tt G1** | genus 1 is inert | proved |
| 4 | QS(4) (`3fac23e`) | ≤_tt Γ ⊕ Σ ⊕ Δ | **QS(4) ≡_tt Γ ⊕ Δ** | Σ closed (`e27b48c`). Γ inert (genus one). Δ inert (log CY) | proved |
| 5 | QS(v) threshold v* (`1d0b112`) | 5 ≤ v* | 5 ≤ v* unchanged. Undecidability of QS(v), if any, sits on inert pieces of dim ≥ 2 | AbcCore Thm A(2) | proved |
| 6 | BLIN_3 (`9507e84`, `f707483`) | open; ≤_T LOGRAT ⊕ CURVE | **BLIN_3 ≤_T LOGRAT_sp ⊕ G1**, the same residue as under announced heights. The three-cubes stratum is inert, so BLIN_3 stays open | curve strata closed; κ̄ = 1 non-special pieces fibred away | sketch (uses the κ̄ ≤ 1 core of `9507e84` and Kawamata's C*-fibration) |
| 7 | Manin r-threshold for BLIN_r (`cc5ba3f`) | 3 ≤ r* ≤ 6 (6 conditional on Sun–Xie) | **3 ≤ r* ≤ 6 unchanged** | r = 3 contains sums of three cubes (inert). abc cannot create undecidability | proved |
| 8 | H_n product systems (`2cb24ec`, `636b5fd`, `a4bb319`) | H_1, H_2 decidable; H_3 open; m*(H) ≤ 107 (conditional on Sun's system) | curve shape k = n + 1: **rational solutions computable** (n ≥ 3). H_3 **untouched**. 3 ≤ m*(H) ≤ 107 unchanged | H_3 strata are log CY (`66bfeca`), hence inert | proved; band instances open |
| 9 | Congruent numbers and three cubes inside H_4 / Q_3 | open (congruent numbers decidable under BSD via Tunnell) | **untouched** | congruent numbers are G1-type; three cubes are log CY | proved (inertness) |
| 10 | Concurrence: τ ≤ k slices (`15fb9dd`) | decidable | decidable | none | unconditional |
| 11 | Concurrence: finite degree ≥ 3, point-degree ≤ 4 universal (`60aced4`, `55d3bf3`) | ≡ H10(Q) | **≡ H10(Q), unchanged**. Undecidable if the announced Diophantine definition of Z in Q holds | H10(Q) ≥ G1 and contains inert surfaces | proved |
| 12 | Curve closing loci in universal incidence calculi (`46e6077` P1) | genus 0 decidable; genus ≥ 2 under announced effective Mordell | **genus ≥ 2 decidable**; genus 1 ≤_T G1 | Lemma 1 | proved |
| 13 | QS(4) core Γ in detail (`673fef7`, `4a4fa31`, `a81acad`) | decidable for analytic rank ≤ 1 and 2-Selmer rank 0. Full closure ⟺ uniform effective Sha[2^∞] finiteness | **no change in decidability**. abc gives no Sha bound; under BSD + GRH it makes certificates quantitative | genus one is inert | proved (inertness); quantitative remark sketched |
| 14 | One complex variable: O(C), C^ω, C^∞ (`11ba104`, `f7fd37b`) | open | **unaffected** | not arithmetic over a number field. Its abc analogue, the truncated second main theorem of Nevanlinna, holds unconditionally, and H10 is still undecidable for O(Cⁿ), n ≥ 2 (`52eb7e9`, `8ea4eab`) | proved (observation) |
| 15 | ν(Z), the least number of unknowns for undecidable H10 over Z | ν(Z) ≤ 11 (Z.-W. Sun) | **3 ≤ ν(Z) ≤ 11**. The fibration route to ν(Z) ≥ 4 is blocked: smooth tame surfaces in A³ are gcd-inert and cubic surfaces are log CY | AbcCore B(iii)–(iv) | proved (lower bound); "blocked" means: for the mechanism |

## 1. Curves (rows 1–3, 12)

**Theorem 1.** Assume abc_Q^eff.
- (a) For every affine curve C over Z, C(Z) is finite or of the form "finite ∪ integral points of A¹- or Pell-type curves", and is computable.
- (b) For every curve C over Q of geometric genus ≠ 1, C(Q) ≠ ∅ is decidable, and C(Q) is computable when finite.

*Proof.* Genus 0: Hasse–Minkowski for rational points. For integral points, Baker's theorem on unit equations when there are ≥ 3 points at infinity, and binary quadratic norm equations when there are ≤ 2. Genus 1, integral points: Baker–Coates, unconditional. Genus ≥ 2: Elkies' theorem. Effective abc over Q gives an explicit height bound on C̄(Q), because a Belyi map can be chosen over Q, and C(Z) ⊆ C̄(Q). Reducible or non-reduced curves split into components. Components defined only over a number field K ≠ Q contain their Q-points in finitely many intersections with conjugates. ∎

**Corollary 2 (rows 2, 15).** Systems of polynomial equations over Z in two unknowns are decidable under abc_Q^eff. Hence ν(Z) ≥ 3, and equally ν(N) ≥ 3. *Prior art:* the implication from effective Mordell is folklore. Elkies' paper supplies effective Mordell from effective abc.

**Theorem 3 (row 3).** Under abc_Q^eff, D₂(Q) ≡_tt G1.

*Proof.* (≤) Decompose the plane curve into components. Genus ≠ 1 is handled by Theorem 1(b). For genus 1, ask G1 about the normalisation. Then correct for the finitely many points over singular points and points at infinity. These are computable algebraic points, and checking rationality is a finite check. (≥) A genus-one curve over Q has a birational plane model over Q, obtained by a generic projection defined over Q. Its rational points correspond to rational points of the affine plane model, up to the finitely many points over singularities and at infinity, which are again a finite check. ∎ This replaces the announced effective Mordell input of `b9311ad` by abc_Q^eff.

**Corollary 4 (row 12).** Upgrade of SpecialCoreLawForDiophantineDecision (`46e6077`) Prediction P1(c). In a universal incidence calculus over Q whose programs have realisation spaces U × C with U a rational cell, realisability with closing curve C of genus ≥ 2 is decidable under abc_Q^eff. This is AbcCore Corollary C2.

## 2. QS(4) and QS(v) (rows 4, 5, 13)

**Theorem 5.** Under abc_Q^eff, QS(4) ≡_tt Γ ⊕ Δ.

*Proof.* From `3fac23e` we have QS(4) ≤_tt Γ ⊕ Σ ⊕ Δ, Γ ≤_tt QS(4) and Δ ≤_m QS(4). The core Σ consists of integral points on curves of genus 2 to 5 and is decidable under explicit abc (`e27b48c`). The proof there uses only effective Mordell over Q, so abc_Q^eff suffices. Substituting a decision procedure for Σ into the tt-reduction gives QS(4) ≤_tt Γ ⊕ Δ. The reverse reductions are unconditional. ∎

**Why abc stops there.** Γ asks for rational points, with congruence conditions, on a genus-one quartic. By AbcCore Theorem B(i), genus-one curves are inert: for every map E → P¹ the orbifold base has Σ(1 − 1/m) ≤ 2 by Riemann–Hurwitz, so abc along any rational function gives no height bound. Δ asks for integral points on a log quartic del Pezzo surface with K + H_∞ ∼ 0, i.e. log Calabi–Yau. That pair is special, hence inert by AbcCore Theorem B(ii). Its conic-bundle and genus-one fibrations (`589f862`) have no multiple fibres of hyperbolic type, consistent with this.

**Row 13 (what abc does to Γ quantitatively; sketch).** By `673fef7`, closing Γ needs exactly a uniform bound B with Sha(J)[2^∞] = Sha(J)[2^B]. abc implies no such bound. Szpiro's inequality, which follows from abc, bounds the minimal discriminant by the conductor, |Δ_min| ≪ N^{6+ε}. Combined with the Birch–Swinnerton-Dyer formula and a Lindelöf-type bound for L^{(r)}(E, 1), as in Goldfeld–Szpiro, this yields Reg·|Sha| ≪ N^{1/2+ε}. That is a size bound for certificates *given* BSD and GRH. It is not a decidability result, since BSD alone already gives decidability. So abc enters Γ only through complexity.

**Row 5.** `1d0b112` proved v* ≥ 5. Under abc_Q^eff, AbcCore Theorem A(2) says: if QS(v) is undecidable, then infinitely many instances have a component of dimension ≥ 2 that is inert. That is, the first undecidable QS(v) is witnessed by special or fibration-free surfaces or higher-dimensional pieces, never by curves, including the genus-17 curves that appear at v = 5.

## 3. Few left unknowns, BLIN_3 and the r-threshold (rows 6, 7)

**Proposition 6 (sketch).** Under abc_Q^eff, BLIN_3 ≤_T LOGRAT_sp ⊕ G1, where LOGRAT_sp is integral-point existence on the log-special pieces of κ̄ ∈ {0, 1} occurring in the BLIN_3 log pairs.

*Proof sketch.* By `9507e84`, LGDC_3 ≤_m BLIN_3 ≤_T LOGRAT ⊕ CURVE, and the irreducible core has log Kodaira dimension 0 or 1. The CURVE part is handled by Theorem 1 and G1: genus ≥ 2 curve strata, previously conditional on Stoll's conjecture, are now decided. A κ̄ = 1 piece has a log Iitaka fibration with fibres C* or elliptic (Kawamata). If its orbifold base is hyperbolic (the non-special case), AbcCore Lemma 1 confines the integral points to finitely many fibres. Those are norm tori, which are decidable, or genus-one curves (G1). What remains is κ̄ = 0 pieces, which are log CY and so special, and κ̄ = 1 pieces with non-hyperbolic base, which are special. ∎

This is the same residue that `f707483` obtained under the announced height statements. For BLIN_3, abc does everything that Lang–Vojta does, because its core has κ̄ ≤ 1.

**Corollary 7 (row 7).** Primitive representation of ±m by ternary forms reduces to BLIN_3 (`cc5ba3f`), so sums of three cubes x³ + y³ + z³ = k are a sub-problem. The affine cubic surface is log CY, hence inert. So abc does not decide BLIN_3 by any fibration argument, which agrees with the earlier verdict in `cc5ba3f`. Since abc is a bound and can never produce undecidability, the threshold stays 3 ≤ r* ≤ 6. The upper end depends on Sun–Xie.

## 4. Product systems H_n (rows 8, 9)

- **Curve shape.** Generic instances of shape k = n + 1 are smooth curves of genus 1 + 2^{n−1}(n − 2) (`a4bb319`). Integer solutions are decidable unconditionally (Runge). Under abc_Q^eff their *rational* solutions are computable for n ≥ 3 (Theorem 1(b)). For n = 2 the genus is 1, so this is a G1 question.
- **H_3.** Every open stratum of H_3 (product × Pell, rank-4 split quadric, full pencils without a definite member; `636b5fd`, `3a7cf7a`) is a log CY surface (`66bfeca`), hence inert. abc settles none of them. The product × Pell stratum moreover has Zariski-dense integral points on some instances (`636b5fd`, Prop 7). Any hyperbolic morphism would force the points into finitely many fibres, which gives a second, independent reason for inertness there (conditional on abc).
- **Thresholds.** 3 ≤ m*(H) ≤ 107 is unchanged: the lower bound because H_3 is untouched, the upper bound because abc cannot remove undecidability.
- **Band.** For n + 2 ≤ k ≤ 2n the boundary at infinity consists of 2^n linear components, so units, and possibly hyperbolic morphisms, exist. Whether generic band instances lie in the abc-reducible class is **open** (AbcCore open question 2). Uniform Bombieri–Lang shrinks the band to {2n − 1, 2n} (`a4bb319`). abc shrinks it only where such morphisms exist.
- **Row 9.** The congruent number problem asks for nontrivial rational points on genus-one curves (rank questions), so it is G1-type and inert. Sums of three cubes are log CY and inert. Both stay open under abc. The congruent number problem is decidable under BSD by Tunnell's criterion, and abc contributes nothing to it.

## 5. Concurrence and realisation (rows 10–12)

The slicewise results (`15fb9dd`) are unconditional. Bounded point-degree universality (`60aced4`) and the relative wall (`55d3bf3`) make finite concurrence realisability ≡_m Th_∃⁰(Q) ≡ H10(Q). So abc decides these rows exactly when it decides H10(Q). Two observations show that it does not, by any known route:
- H10(Q) ≥_tt G1, because genus-one plane curves are instances. So "abc ⇒ H10(Q) decidable" would include "abc ⇒ G1 decidable", and no implication from abc to Sha finiteness is known.
- H10(Q) contains rational points on log CY and fibration-free surfaces, which are inert.

Under the announced Diophantine definition of Z in Q, H10(Q) is undecidable outright, and every row equivalent to it stays undecidable whatever abc says. That hypothesis is labelled separately and is not abc.

## 6. Analytic rings (row 14)

H10 for O(C) and for real-analytic and smooth functions C → C (one complex variable) is open (`11ba104`, `f7fd37b`). Number-field abc says nothing about these rings. In Vojta's dictionary, the abc analogue for entire functions is Nevanlinna's second main theorem with truncated counting functions, and that is a theorem. In the same rings in two or more variables, H10 is undecidable (`52eb7e9`, `8ea4eab`). So in the analytic setting the abc-type inequality holds and undecidability is still present. abc-type hyperbolicity constrains curves; it does not prevent undecidability in dimension ≥ 2. This matches AbcCore Theorem A: abc decides curves and fibred towers, and nothing in dimension ≥ 2 without a hyperbolic fibration.

## 7. ν(Z) (row 15)

Under abc_Q^eff, 3 ≤ ν(Z) ≤ 11. For ν(Z) ≥ 4, three-unknown equations, i.e. integral points on surfaces in A³, would have to be decidable. AbcCore Theorem B(iv) shows that every smooth surface f = 0 transversal at infinity is gcd-inert, whatever its degree. Degree 3 is log CY, which includes sums of three cubes with k varying. Degree ≥ 4 is log general type with no hyperbolic gcd-fibration. Effective log Lang–Vojta would decide the degree ≥ 4 surfaces (`82660e2`); abc does not, by the fibration mechanism. Whether ν(Z) = 3 remains open, and abc cannot settle it in either direction: abc never proves undecidability, and its decidability reach stops at curves and fibred towers.

## Open questions

1. Is D₂(Q) ≡_T G1 already unconditional? The ≥ direction is.
2. Are generic H_n band instances in the abc-reducible class? This needs the unit group generated by the 2^n boundary components.
3. Does uniform abc over number fields, through bounded-degree points on curves (Vojta), reach any open row above? The candidates are rows whose surfaces are birational to symmetric squares of curves.
4. Under abc_Q^eff, is QS(5) decidable on all instances whose components of dimension ≥ 2 are rational with a hyperbolic fibration?

## Credits and prior art

Elkies 1991 (abc ⇒ Mordell); Belyi; Baker; Baker–Coates; Siegel; Hasse–Minkowski; Szpiro; Goldfeld–Szpiro (Sha and Szpiro's conjecture); Tunnell; Kawamata (log Iitaka fibrations of open surfaces); Campana (special varieties); Nevanlinna and Vojta (second main theorem and the dictionary); Z.-W. Sun (eleven unknowns over Z); Matiyasevich and Davis–Putnam–Robinson. Every repository package cited by commit is earlier informal, unaudited work. The new content is the row-by-row verdict and the dividing line: under effective abc, the open part of the programme is exactly G1 plus inert surfaces.
