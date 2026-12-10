# PriorArtAndRulesForBraneLandscapeDecidability

**Is the chiral spectrum of intersecting D6-brane models on one fixed orientifold decidable? Exact model-building rules, prior art, and a dichotomy table.**

On an orientifold, the orientifold image turns the full chiral spectrum of a D6-brane configuration into the complete matrix M_ab = X_a·Y_b of a fixed non-degenerate pairing between the σ-even and σ-odd parts of the 3-cycle lattice. As a consequence, when branes may wrap arbitrary integral classes on a split lattice (untilted T⁶/ΩR, bulk lattice of T⁶/(ℤ₂×ℤ₂)), realisability of a prescribed spectrum with RR tadpole cancellation is decidable by a lattice computation. This holds for the full spectrum, for a visible sector with a free hidden sector, and with or without visible–hidden matter. So the naive undecidability statement for general cycles, obtained from DPRM-type lattice gadgets, is false once the physical data are taken into account. Undecidability can only come from data that really lose information: low-energy merging through massive U(1)s, lattice or K-theory congruences, or restricted brane classes such as factorizable branes.

On the supersymmetric side, a calibration argument shows that on T⁶/ΩR every supersymmetric tadpole-cancelling configuration has all branes parallel to the O6-plane, so there is no chiral matter at all. The meaningful SUSY/non-SUSY comparison is therefore on T⁶/(ℤ₂×ℤ₂). There the Douglas–Taylor finiteness proof can be made effective with polynomial bounds, so SUSY realisability is decidable.

The package also records the exact rules for both toroidal geometries: intersection numbers with tilted tori, orientifold images, tadpoles, K-theory, the chiral table including symmetric and antisymmetric matter, Green–Schwarz masses and SUSY conditions. It flags two typographical inconsistencies in the literature, and gives a novelty survey.

## Results

| Statement | Status |
|---|---|
| Lemma 1.1: Sym/Anti multiplicities are forced by the tadpole via the cubic anomaly | PROVED (also in Cvetič–Shiu–Uranga, Blumenhagen et al.) |
| Lemma 2.1: full chiral data ⇔ complete matrix M_ab = X_a·Y_b | PROVED |
| Thm 2.2: FULL realisability with arbitrary integral classes on a split orientifold lattice is decidable | PROVED |
| Cor 2.3: without orientifold (T⁶), realisable iff Σ_a N_a I_ab = 0 and rank(I) ≤ 20 | PROVED |
| Thm 2.4: visible sector prescribed, hidden free (with or without visible–hidden matter): decidable | PROVED |
| Thm 2.5: SUSY on T⁶/ΩR ⇒ all branes parallel to O6, no chiral matter | PROVED |
| Thm 2.6: Douglas–Taylor finiteness on T⁶/(ℤ₂×ℤ₂) is effective (windings ≤ poly(T)); SUSY realisability decidable | finiteness proved in Douglas–Taylor; effectivity PROVED |
| §2.5: congruences I_ab ≡ I_ab′ (mod 2), #Sym, #Anti ∈ 4ℤ on untilted T⁶/ΩR | PROVED |
| Partial spectra (some pairs open), arbitrary classes, b₃ ≥ 6 (companion ChiralSpectrumUndecidabilityOnEveryCompactification) | Σ⁰₁-complete |
| Full spectra of maximal rank on every orientifold lattice, incl. tilts and K-theory (same companion) | decidable |
| Degenerate-rank full spectra with tilts or K-theory | OPEN (expected decidable) |
| Factorizable branes, full spectrum (companion RigidityOfIntersectingBraneSpectraOnTheTorus) | OPEN; rigid; decidable under a triangle condition |
| SUSY on T⁶/(ℤ₂×ℤ₂) (companion SupersymmetricBraneSpectraAreDecidable) | decidable, explicit bound 326592·T⁷, LP moduli |
| Bounded windings, binary ranks, non-SUSY T⁶/ΩR (same companion) | NP-complete |
| Low-energy ∏SU(N)×U(1)_Y spectra: Σ⁰₁-hardness | OPEN (only remaining route) |
| Target "Σ⁰₁-complete without SUSY, decidable with SUSY, same geometry" | holds on T⁶/(ℤ₂×ℤ₂) for partial spectra (arbitrary classes vs factorizable SUSY branes; brane positivity conditional); false for complete brane-level data with arbitrary cycles; open for factorizable branes |
| No prior proof of undecidability of brane spectra found | literature survey |

The dichotomy table (§3.2 of Proof.md) lists every regime.

Status: written proof, not independently audited.

## Open questions

1. Decidability of FULL with general classes on tilted tori and with K-theory imposed (congruence-refined lattice problem).
2. FULL for factorizable branes on T⁶/ΩR: the rank-one tensor condition makes the problem nonlinear; decidable or Σ⁰₁-complete?
3. The least physical information loss that yields Σ⁰₁-hardness: is one massive U(1) with merged (N_a, 1) and (N_a, 1̄) multiplicities enough?
4. Complexity of SUSY realisability on T⁶/(ℤ₂×ℤ₂) as a function of the tadpole T.

## Credits

Rules: Blumenhagen, Görlich, Körs, Lüst (hep-th/0007024); Blumenhagen, Körs, Lüst (hep-th/0012156); Aldazabal, Franco, Ibáñez, Rabadán, Uranga (hep-th/0011073, hep-ph/0011132); Ibáñez, Marchesano, Rabadán (hep-th/0105155); Cvetič, Shiu, Uranga (hep-th/0107143, hep-th/0107166); Uranga (hep-th/0011048); Marchesano, Shiu (hep-th/0409132); Maiden, Shiu, Stefanski (hep-th/0602038); Blumenhagen, Cvetič, Langacker, Shiu (hep-th/0502005); Blumenhagen, Körs, Lüst, Stieberger (hep-th/0610327); Gmeiner, Blumenhagen, Honecker, Lüst, Weigand (hep-th/0510170, hep-th/0411173). Finiteness: Douglas, Taylor (hep-th/0606109); Kumar, Wells (hep-th/0604203); Loges, Shiu (2206.03506, 2112.08391). Complexity and computability in the landscape: Denef, Douglas (hep-th/0602072); Halverson, Long, Sung (1706.02299); Halverson, Ruehle (1809.08279); Halverson, Plesser, Ruehle, Tian (1911.07835); Cvetič, García-Etxebarria, Halverson (1009.5386); Halverson, Nelson, Ruehle (1903.11616); Rej (0909.1869, 1212.3912); Bousso, Polchinski (hep-th/0004134).
