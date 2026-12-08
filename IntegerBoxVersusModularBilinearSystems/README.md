# Integer box versus modular bounded bilinear systems, and SIS/LWE-hard distributions for every bilinear map

Status: **written proof, not independently audited.**

Bounded bilinear systems in Manin's language are over Z with a box; lattice cryptography works mod q. This package gives the exact correspondence between the two, for every nonzero bilinear map B. It then uses a frame gadget to give explicit samplable distributions of bounded B-systems, mod q and over Z, that are as hard as SIS and as LWE.

| # | Statement | Status |
|---|---|---|
| 1.1 | Small coefficients: if q > 2(ℓH·mn|B|N² + Γ), box solutions over Z and mod q coincide. | PROVED |
| 1.2 | For every B and fixed N ≥ N_B, the bounded mod-q problem is NP-complete for all q above a constant q_B. | PROVED |
| 2.1 | Large coefficients: a mod-q system becomes an integer system by adding O(ℓN) slack pairs with coefficient −q per row, provided q ∤ ι_B (the index of the image lattice of B in its saturation). | PROVED |
| 2.2 | Hence the bounded mod-q and bounded integer problems are polynomial-time equivalent for every B. | PROVED |
| 3.1 | Frame gadget S_{X,t}: any box solution yields a short nonzero solution of SIS for [X | −t]; ISIS solutions give box solutions. No frame lemma is needed. | PROVED |
| 3.2 | **For every nonzero B** there is a samplable distribution of bounded B-systems (mod q and over Z) on which finding a solution is as hard as SIS, hence as worst-case SIVP_γ in dimension s. | PROVED (reduction); hardness CONDITIONAL on SIVP_γ |
| 3.3 | On a planted distribution built from LWE samples, solving bounded B-systems recovers the LWE secret: as hard as normal-form LWE with uniform bounded errors. | PROVED (reduction); hardness CONDITIONAL on LWE |
| 4 | Barriers: these hard distributions are in DistNP. A non-adaptive reduction to them from the NP-complete bounded problem would give coNP ⊆ NP/poly (Bogdanov–Trevisan), so the NP-hard layer and the lattice-hard layer are disjoint. | KNOWN (applied) |

**Single strongest statement.** For every fixed nonzero bilinear map B there is a samplable distribution of bounded B-systems over Z (polynomial-size coefficients) on which finding a box solution with non-negligible probability yields an SIS solver, hence solves worst-case SIVP_{Õ(N√(Rs))} in dimension s.

**Known versus new.** The SIS and LWE worst-case-to-average-case theorems and their bounded-error variants are KNOWN and quoted (Ajtai; Regev; Gentry–Peikert–Vaikuntanathan; Micciancio–Peikert; Döttling–Müller-Quade; Applebaum–Cash–Peikert–Sahai). The barrier theorems are KNOWN (Feigenbaum–Fortnow; Bogdanov–Trevisan; Akavia–Goldreich–Goldwasser–Moshkovitz). The Z/mod-q equivalence with slack pairs and the image-lattice index condition, the frame gadget without the frame lemma, and the resulting SIS/LWE-hard distributions for every B were not found in the literature.

**Weakest step.** Theorem 3.3 relies on the cited hardness of LWE with uniform bounded errors, which holds only in specific windows of sample count versus error size. Theorems 3.1–3.2 rely only on GPV. In the gadget distributions one side of the bilinear system is pinned to a constant frame, so they say nothing about genuinely bilinear distributions.

**Open.** (i) Remove the condition q ∤ ι_B in Theorem 2.1, or show it is needed. (ii) A hard distribution in which neither side is pinned and the system is injective; see the conjecture in RankOneSISAndBilinearSystemsWithBothSidesShort.

**Credits.** F. Manin (bilinear systems); M. Ajtai; O. Regev; C. Gentry, C. Peikert, V. Vaikuntanathan; D. Micciancio, C. Peikert; N. Döttling, J. Müller-Quade; B. Applebaum, D. Cash, C. Peikert, A. Sahai; D. Aharonov, O. Regev; J. Feigenbaum, L. Fortnow; A. Bogdanov, L. Trevisan; A. Akavia, O. Goldreich, S. Goldwasser, D. Moshkovitz; R. Impagliazzo, L. Levin, M. Luby.

Companion packages: FeasibleManinBilinearSystems, SISHashesFromFixedBilinearMaps, ModuleSISFromMultiplicationAndTraceMaps, RankOneSISAndBilinearSystemsWithBothSidesShort.
