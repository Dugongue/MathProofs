# Part 1. Prior art, the exact open statement, and what is forbidden

Every source below was read, unless it is marked "abstract only" or "review only".

## 0. Verdict in four lines

1. No smooth hypersurface or smooth complete intersection of dimension at least 3, over any number field, is known to fail the Hasse principle. This is stated in print by Poonen (book, 2017, after Thm 8.6.12), by Poonen–Voloch (2004, Rem. 3.7), and by Kebekus–Pereira–Smeets (2019/2021, §1.1). I found nothing later that changes it, up to 6 Dec 2026. The hexagonmath.org listing was also scanned (§7).
2. In dimension at least 3, X(A)^{ét,Br} = X(A)^{descent} = X(A) for every smooth complete intersection over a number field (Poonen's book, Thm 8.6.12, using Colliot-Thélène's appendix to Poonen–Voloch). So the target is exactly an everywhere locally soluble, pointless smooth complete intersection of dimension at least 3.
3. Colliot-Thélène's conjecture forbids this in the Fano range Σ d_i ≤ N. The circle method proves the Hasse principle on part of that range. A hit must have Σ d_i ≥ N+1, which means Calabi–Yau or general type.
4. Poonen asked in 2009, twice, whether rational-point existence on nice (smooth projective geometrically integral) hypersurfaces is as hard as for arbitrary varieties. The question is open. Nobody in print derives Hasse failures on nice hypersurfaces from undecidability. The general principle "local-global principle on a class implies decidability on the class" is stated by Poonen, Stoll and Koenigsmann. The contrapositive is not drawn anywhere for hypersurfaces.

## 1. The known examples, exactly

All of the following are smooth projective varieties with X(A)^{ét,Br} ≠ ∅ and X(k) = ∅. **None is a hypersurface or a complete intersection.** Each one is fibred over a curve, or maps onto P^1 through a surface.

| Source | Field | Variety | Key mechanism | Read? |
|---|---|---|---|---|
| Poonen, Annals 171 (2010), arXiv 0806.1312 | any global field, char ≠ 2 | threefold: family of Châtelet surfaces over a curve C with C(k) finite and nonempty | each fibre over a point of C(k) fails the Hasse principle; every finite étale cover comes from C | read |
| Harpaz–Skorobogatov, Ann. Sci. ENS 2014, arXiv 1212.6019 | any number field | surface fibred over a curve with exactly one k-point; that fibre is geometrically a union of P^1's, with an adelic point, trivial Brauer group, no k-point | singular fibre over the unique point | read (abstract and intro) |
| Colliot-Thélène–Pál–Skorobogatov, Math. Z. 282 (2016), arXiv 1310.5055 | real fields; real quadratic | quadric bundles and conic bundles over a curve with one point | smooth fibres satisfy HP and WA | read (intro) |
| Smeets, arXiv 1409.6706 | number field | quadric or Châtelet families over an explicit Beauville surface | trivial Albanese. A simply connected example under abc (Campana orbifold Mordell) | read |
| Kebekus–Pereira–Smeets, arXiv 1905.02795 (v2 Nov 2021) | global function field, char p ≫ 0 | fourfold Y = (Châtelet family) ×_{P^1} S, with S a simply connected general-type surface, S → P^1, and S(K) finite and nonempty | orbifold Mordell over function fields, proved there. **First unconditional simply connected example, but not over a number field and not a hypersurface** | read §1, §12 |

Unconditional simply connected examples over a number field: none found. Skorobogatov (Bristol lecture notes, §3.3) says: "In all known unconditional counterexamples ... the variety has non-trivial geometric fundamental group." KPS Remark 1.3 says that over number fields the only simply connected examples are conditional: Sarnak–Wang and Poonen 2001 assume Bombieri–Lang, and Smeets assumes abc.

**What arXiv 1905.02795 is.** It is the Kebekus–Pereira–Smeets fourfold above. Its §1.1 is the source of the "2019 survey" sentence quoted in the problem statement. That sentence is in the introduction of a research paper, not a survey: "we do not have any examples of smooth hypersurfaces of general type in P^n_Q, where n ≥ 4, for which the Hasse principle fails". It covers general type and n ≥ 4. Poonen's book makes the stronger statement for all degrees in dimension ≥ 3.

**Conditional hypersurface examples.**
- Sarnak–Wang, C. R. Acad. Sci. Paris 321 (1995) 319–322 (zbMATH review read, paper not obtained). The paper gives explicit hypersurfaces X_k ⊂ P^4 that are everywhere locally soluble and have vacuous Brauer–Manin obstruction. **The statement is a disjunction:** either some X_k has no rational point, or a related hyperbolic X ⊂ P^5 has infinitely many rational points, contradicting Lang. The degree 1130 comes from Smeets and from Skorobogatov's notes. Skorobogatov's notes place the hyperbolic Z in P^6 and the sections in P^5. The paper's title and the review say P^4/P^5, so I follow the title. The mechanism is a pencil of hyperplane sections of a hyperbolic Z. Lang makes Z(Q) finite. Lang–Weil makes infinitely many sections everywhere locally soluble, and only finitely many contain a point of Z(Q).
- Poonen, "The Hasse principle for complete intersections in projective space", Prog. Math. 199 (2001) 307–311 (zbMATH review only). Suppose some complete intersection X ⊂ P^n of dimension ≥ 3 has X(K) ≠ ∅ with Zariski closure of codimension ≥ 2. Then a 3-dimensional complete intersection exists that fails HP and is not explained by Brauer–Manin or descent. **That hypothesis is not known for any single complete intersection.** It would follow from Bombieri–Lang.

**Surfaces in P^3** (smooth, degree d):
- d ≤ 2: Hasse principle holds.
- d = 3: Hasse failures are classical. Swinnerton-Dyer 1962 and Cassels–Guy 1966 (5x^3+12y^3+9z^3+10t^3) are cited from memory. All known failures are explained by Brauer–Manin, and Colliot-Thélène–Sansuc conjecture that this always holds (rational surfaces). Browning–Zanoli 2611.33932 (25 Nov 2026, abstract read) show that 100% of cubic surfaces ordered by height satisfy HP.
- d = 4 (K3): Brauer–Manin failures are known, both algebraic and transcendental. Swinnerton-Dyer's 7x^4+8y^4−9z^4−14w^4 is quoted in Marmon–Vishe; Hassett–Várilly-Alvarado 1110.1738 is title seen only. Skorobogatov conjectures that Brauer–Manin is the only obstruction for K3 surfaces (stated in 2103.01784, search snippet only).
- d ≥ 5 (general type): I found no unconditional Hasse failure. Poonen–Voloch Rem. 3.7 (2004) says no unconditional failure is known for any (d, n) with d > n+1 and n ≥ 3, and that range includes these surfaces.
- Grothendieck–Lefschetz for π_1 needs only dimension ≥ 2 (SGA 2, XII, Cor. 3.5, cited from memory). So smooth surfaces in P^3 are geometrically simply connected and **X(A)^{ét,Br} = X(A)^{Br}** for them. But Br X̄ ≅ (Q/Z)^{b_2−ρ} ≠ 0 and Pic can have rank > 1, so the Brauer–Manin set can be a proper subset of X(A).
- The surface target would therefore be a smooth surface in P^3 with X(A)^{Br} ≠ ∅ and X(Q) = ∅. That is open for every degree. In degrees 3 and 4 it is forbidden by the Colliot-Thélène–Sansuc conjecture and by Skorobogatov's K3 conjecture respectively, so only d ≥ 5 is unforbidden.

**Weighted projective hypersurfaces.** Brauer–Manin failures exist on del Pezzo surfaces of degree 2 and 1, which are hypersurfaces in P(1,1,1,2) and P(1,1,2,3), and on double sextic K3 surfaces in P(1,1,1,3). These are surfaces explained by Brauer–Manin, recalled from memory, not re-read. I found no smooth weighted hypersurface of any dimension failing étale Brauer–Manin, and none of dimension ≥ 3 failing HP. Quasi-smooth weighted complete intersections of dimension ≥ 3 also satisfy Lefschetz-type statements (Dolgachev, from memory), so the same reduction is expected there. I did not verify this.

**Function-field case.** Over global function fields, HTP is undecidable unconditionally (Pheidas, Videla, Shlapentokh, Eisenträger, as cited in Poonen JEMS §11). Poonen JEMS §11 derives undecidability for *projective geometrically integral* varieties only if the CTSSD descent theory works there. It gets *regular* ones only by assuming resolution of singularities as well. Nothing in print covers hypersurfaces. KPS's fourfold is the only simply connected example, and it is not a hypersurface. So the function-field analogue of the target is open too.

## 2. The Lefschetz reduction (dimension ≥ 3)

**Theorem (Poonen, *Rational Points on Varieties*, AMS GSM 186 (2017), Thm 8.6.12; read).** Let k be a number field and X ⊂ P^n_k a smooth complete intersection with dim X ≥ 3. Then X(A)^{descent} = X(A)^{ét,Br} = X(A)^{Br} = X(A).

**Hypotheses actually used.** Smooth; a complete intersection, i.e. X = H_1 ∩ … ∩ H_r with dim X = n − r (Poonen Def. 8.6.11); dim X ≥ 3; char k = 0 for the Brauer computation. Geometric integrality is automatic: a positive-dimensional complete intersection is connected (Hartshorne III Ex. 5.5), and smooth plus connected gives integral.

**Proof, in the steps the sources give.**

1. *X̄ is algebraically simply connected.* Weak Lefschetz gives π_1(X(C)) → π_1(P^n(C)) an isomorphism (Milnor, Morse Theory, Thm 7.4, cited by Poonen). This needs only dim X ≥ 2 (SGA 2 XII Cor 3.5 for the étale version). The comparison theorem then gives π_1^{ét}(X̄) = 1.

2. *Br k → Br X is an isomorphism* (Colliot-Thélène, Appendix A to Poonen–Voloch, Prop. A.1; read). This holds over any field of characteristic 0 and needs dim X ≥ 3. The Hochschild–Serre sequence gives
   0 → Pic X → (Pic X̄)^G → Br k → ker(Br X → Br X̄) → H^1(k, Pic X̄).
   - Noether–Grothendieck–Lefschetz (Hartshorne, Ample Subvarieties, IV Cor. 3.3, dim ≥ 3) gives Pic X̄ = Z·O(1), generated by a class defined over k. So Pic X = (Pic X̄)^G and H^1(k, Z) = 0.
   - Br X̄ = 0 comes from Kummer theory and Katz's weak Lefschetz (Appendix B, Cor. B.6). For X ⊂ P^N cut out by N − d forms, H^i(P^N, Z/ℓ) → H^i(X, Z/ℓ) is an isomorphism for i < d = dim X. Taking i = 2 needs d ≥ 3. Then Pic X̄/ℓ ≅ H^2(X̄, Z/ℓ), so (Br X̄)[ℓ] = 0 for every ℓ.
   - Consequently X(A)^{Br} = X(A), since constant classes pair to zero by reciprocity (Cor. A.2).

3. *Étale step.* Let f: Y → X be a torsor under a finite étale k-group G. Because π_1^{ét}(X̄) = 1, Y is the pullback of a k-torsor P under G, i.e. Y ≅ X ×_k P (SGA 1 IX 6.8 style, as in the Skorobogatov notes, Lemma 3.8). The twist by the class of P^{-1} has a component ≅ X. An adelic point of X(A)^{Br} lifts into that component, and classes on the other components pair to zero there. So X(A)^{Br} ⊆ ∪_σ f^σ(Y^σ(A)^{Br}), hence X(A)^{ét,Br} = X(A)^{Br}. KPS §12.3 uses exactly this step: "geometrically simply connected, so that X(A)^{ét,Br} = X(A)^{Br}".

4. *Descent.* X(A)^{descent} = X(A)^{ét,Br} for every nice X over a number field (Poonen Thm 8.5.4, combining Demarche, Harari, Skorobogatov and Stoll).

**Consequence (the reduction used by Part 2–Part 4).** For a smooth complete intersection of dimension ≥ 3 over a number field, "X(A)^{ét,Br} ≠ ∅ and X(k) = ∅" is equivalent to "X fails the Hasse principle". Brauer groups are irrelevant there. In dimension 2 (surfaces in P^3, or complete-intersection surfaces), steps 1, 3 and 4 still hold but step 2 fails. There, étale Brauer–Manin equals Brauer–Manin, but not X(A).

## 3. Degree constraints: what is forbidden, what is proved

Write X ⊂ P^N for a smooth hypersurface of degree d with dim X = N − 1 ≥ 3, so N ≥ 4. Adjunction gives ω_X = O_X(d − N − 1) (Poonen OWR 2009 Rem. 5). So X is Fano for d ≤ N, Calabi–Yau for d = N+1, and of general type for d ≥ N+2. For a complete intersection of degrees d_1, …, d_r, replace d by Σ d_i.

| Range | Status of HP | Source |
|---|---|---|
| d = 1, 2 | proved (trivial; Hasse–Minkowski) | — |
| N+1 > (d−1)2^d (Birch: n − dim Sing X > (d−1)2^d, n = N+1 variables, dim ∅ = −1) | **proved** (circle method) | Birch 1962, as quoted in Marmon–Vishe 1712.07594 and BLS 2006.02356 (read) |
| cubics, N+1 ≥ 9 | proved | Hooley 1988 (nonary cubics), from memory |
| quartics, N+1 ≥ 30 | proved | Marmon–Vishe 1712.07594 (read). Earlier 41 (Browning–Heath-Brown), 40 (Hanselmann) |
| d ≥ 5 | Birch slightly improved | Browning–Prendiville, cited in Marmon–Vishe |
| general Fano, d ≤ N | **forbidden by Colliot-Thélène's conjecture.** Smooth Fano implies rationally connected (Kollár, Thm V.2.13). The conjecture says Brauer–Manin is the only obstruction (stated in print in Colliot-Thélène 2003, p. 3; PV04 Conj. 3.2), and the obstruction is vacuous (§2). So HP is predicted | PV04 Prop. 3.4 (read) |
| Fano, ordered by height | **proved for 100%** (dim ≥ 3), Browning–Le Boudec–Sawin. Cubic surfaces: Browning–Zanoli 2026 | 2006.02356 (read); 2611.33932 (abstract) |
| d = N+1 (Calabi–Yau) | no conjecture predicts HP. Poonen–Voloch: "we do not know what to expect" | PV04 after Conj. 2.2 |
| d ≥ N+2 (general type) | PV04 Conj. 2.2(i): 100% have no rational point. PV04 Thm 3.6 (proved): a positive proportion are everywhere locally soluble. Together these predict many failures. **Unconditionally, none is known** | PV04 Rem. 3.7 (read) |

For complete intersections the same rule applies with Σ d_i: Fano iff Σ d_i ≤ N. Circle-method results exist for systems with many variables. Examples: Northey–Vishe, two cubics, n ≥ 39 variables (search snippet); Heath-Brown, two quadrics in P^n, n ≥ 7 (snippet; also listed in Poonen OWR 2009 with n ≥ 8). **An admissible target therefore has Σ d_i ≥ N+1. A claimed failure with Σ d_i ≤ N would contradict Colliot-Thélène's conjecture. In the Birch range it would contradict a theorem.**

**Structural remark (own proof, elementary; Part 2 K1, Part 3 T1 and Part 4 T2(ii) reached the same conclusion independently).** A smooth complete intersection X of dimension ≥ 3 admits no nonconstant morphism to a curve. Suppose f: X → C is nonconstant. Its general fibres are effective nonzero divisors, and two of them are disjoint. But Pic X = Z·H with H ample, so every nonzero effective divisor is ample. Two ample divisors on a projective variety of dimension ≥ 2 meet, since D_1·D_2·H^{n−2} > 0. This is a contradiction. Every construction in §1 is a fibration over a curve (Poonen, HS, CTPS) or factors through S → P^1 (Smeets, KPS). Hence **none of the known mechanisms can live on the hypersurface itself.** Sarnak–Wang avoids this by using a pencil of hyperplane sections of an ambient Z, i.e. a family of hypersurfaces rather than a fibration of one hypersurface.

## 4. The exact open statement

**Open Problem H (status: open; no claim of progress here).** Find a number field k (k = Q preferred) and a smooth hypersurface X ⊂ P^N_k with N ≥ 4, i.e. dim X ≥ 3, such that X(A_k) ≠ ∅ and X(k) = ∅. By §2 this is equivalent to X(A_k)^{ét,Br} ≠ ∅ and X(k) = ∅, and in that case X(A_k)^{descent} = X(A_k) as well.
- Admissible degrees: d ≥ N+1. Values d ≤ N contradict Colliot-Thélène's conjecture, and the Birch range contradicts a theorem.
- Fallback H′: the same for a smooth complete intersection of dimension ≥ 3 with Σ d_i ≥ N+1. This is also open.
- Surface variant H″: a smooth surface X ⊂ P^3 with X(A)^{Br} ≠ ∅ (equivalently X(A)^{ét,Br} ≠ ∅) and X(Q) = ∅. This is open in every degree. It is conjecturally impossible for d = 3 (Colliot-Thélène–Sansuc) and d = 4 (Skorobogatov), so d ≥ 5.

**Open Problem D (Poonen, JEMS 11 (2009), §12 question (iii); restated in Poonen, Oberwolfach Report 33/2009, §1; both read).** Is deciding whether a smooth projective geometrically integral hypersurface over k has a k-point equivalent to the same problem for arbitrary k-varieties? The 2009 Oberwolfach text says: "It is not known whether these are equivalent to the corresponding question for smooth affine hypersurfaces, or the question for nice hypersurfaces." The [RationalPointDecision](../RationalPointDecision/PROOF.md) package claims the smooth *affine* hypersurface half. The *nice* hypersurface half is open. Over Q the singular projective version is classical: R. Robinson, via Smoryński II.7, cited in Poonen JEMS Rem. 1.2(c), reduces a rational zero of a polynomial to a nontrivial rational zero of a form.

**The link between D and H (general principle, my formulation).**
- Everywhere local solvability of a nice variety over a number field is decidable: Poonen, "Heuristics for the Brauer–Manin obstruction for curves" (2006), proof of Thm 5.2, fact (i), by Weil bounds plus Hensel; Part 2 §1 has a full proof.
- Hence if rational-point existence on nice hypersurfaces of dimension ≥ 3 is undecidable, the Hasse principle fails for infinitely many of them. Otherwise "everywhere locally soluble" would decide the question, up to finitely many exceptions. Then Problem H is solved non-constructively.
- So a positive answer to D, combined with undecidability of HTP over k (Bhargava–Burungale for k = Q, treated as proved here), implies H. Part 2 owns this.
- A negative answer to H for some class would make that class decidable.

## 5. What the literature says about "undecidability implies Hasse failures"

Found (all read):
- **Poonen, book §8.2.6** ("Effectivity"): search for k-points by day and for a finite set of Azumaya algebras obstructing by night. "If the Brauer–Manin obstruction to the local-global principle is the only one for X, then this procedure terminates successfully" (citing Poonen 2006, Rem. 5.3).
- **Poonen 2006** ("Heuristics…", Thm 5.2): under his conjecture plus finiteness of Sha, existence on curves is decidable *and* Brauer–Manin is the only obstruction for curves. The two are proved together through the day/night search. Fact (i) there: local solvability of smooth projective varieties is decidable.
- **Stoll, "Finite descent obstructions and rational points on curves"** (math/0606465, §5): if the weakest finite-cover form of the Hasse principle holds for a class of varieties, then existence of rational points is decidable within the class.
- **Koenigsmann, "Undecidability in number theory"** (1309.0441, §1): "whenever a number theoretic problem is reducible to a problem about the local fields R and Q_p (one then says that the problem satisfies a Local-Global-Principle) the number theoretic problem becomes decidable as well."
- **Poonen JEMS 2009, §11:** over global function fields, HTP undecidability plus CTSSD gives undecidability for projective geometrically integral varieties. Since local solvability is decidable there in his setting, this implicitly yields failures among those varieties, but he does not say so.

Not found: any text that draws the contrapositive "rational points on [class] undecidable, therefore Hasse failures in [class]" for nice hypersurfaces or complete intersections, or that uses it to claim a failure in dimension ≥ 3. The closest is Poonen's pairing of "decidable" with "Brauer–Manin is the only obstruction" for curves (2006) and for general X (book §8.2.6). For the class of *all* nice varieties the contrapositive is vacuous as a source of new examples, because Hasse failures there are classical (genus-1 curves).

## 6. Recent work, 2024–2026, checked

- Browning–Zanoli 2611.33932 (Nov 2026): 99.99% of cubic surfaces, completing the Poonen–Voloch Fano conjecture. It concerns the Fano range only, so it is consistent with §3.
- Sun 2610.20691 (v4, 27 Nov 2026; abstract and intro read): reports that HTP over Q was "solved negatively by OpenAI", and proves HTP_{38}(Q) undecidable on that basis. Bhargava–Burungale 2611.16130 is the project's designated input. Neither touches hypersurfaces.
- Searches for unconditional Hasse failures on smooth hypersurfaces or complete intersections of dimension ≥ 3, and for simply connected étale-BM failures over number fields, in 2019–2026, found nothing. They did find Smeets and KPS, which are §1.
- Hexagon listing: see §7.

## 7. hexagonmath.org

The site search is client-side and the search API requires sign-in. I took the 2,657 abstract pages listed in hexagonmath.org/sitemap.xml (2609–2612) and scraped each page's title and description, then searched for Hasse, Brauer, hypersurface, local-global, rational point and étale. **§7a. Result.** I got 2,561 of the 2,657 pages; 96 fetches failed. None concerns a Hasse-principle or (étale) Brauer–Manin failure on any variety. The only hit on rational points of hypersurfaces is hexagon:2611.00716, "Rational points on intersections of cubic and quadric hypersurfaces in 28 variables". It is a circle-method result in the Fano range, consistent with §3. The other relevant hits are hexagon:2612.00539 and hexagon:2612.00619 (2612.00539, 2612.00619). hexagon:2612.00619's scheme-of-lines result is not about rational points of the hypersurface (see Part 4).

## 8. Weakest points of this report

- Sarnak–Wang and Poonen 2001 were read only through zbMATH reviews. In particular the exact form of the Sarnak–Wang dichotomy, the degree 1130, and the P^4 versus P^6 discrepancy come from the review and from secondary sources.
- "No unconditional example of a smooth hypersurface of dimension ≥ 3 failing HP" is a negative literature claim. It rests on Poonen's book (2017), KPS (2021), Skorobogatov's notes, and searches up to Dec 2026. A 2024–2026 paper could have been missed.
- The surface-in-P^3, degree ≥ 5 claim rests on PV04 Rem. 3.7 (2004) plus searches.
- The circle-method thresholds for cubics (Hooley 9) and for d ≥ 5 (Browning–Prendiville) are cited from memory or from secondary quotations.
