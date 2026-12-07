# Value sequences of entire solutions: proofs

Status: written proof, not independently audited. Cited inputs: Forstnerič's Oka principle for ramified maps (Forum Math. 15 (2003), Theorem 2.1), the local–global principle of the companion package EntireSolutionsInSprayFibredFamilies (which rests on it), and the classification of transcendence-degree-one entire solutions in the repository package EntireSolutionsOfTranscendenceDegreeOne (which cites a big Picard theorem for families, Imayoshi 1983, Noguchi 1985).

## 0. Question and definitions

Over O(C²) with the functions e^{2πi z_j} the Diophantine problem is Σ¹₁-complete (repository package AnalyticCompletenessOfDiophantineProblemsInTwoVariables): reducing modulo e^{2πi z_2} − 1 splits the ring into a product of one-variable rings on the lines z_2 = n, and lines in the other direction couple line n to line n + 1, which is the nearest-neighbour coupling of a domino tiling of a quarter-plane. Recurring domino tiling is Σ¹₁-complete (Harel 1986), while tilings of a strip of bounded height reduce to regular languages and are decidable. For entire functions of one variable, H10 lies in Σ¹₁ trivially and its decidability is open. Question: can one-variable polynomial systems produce nearest-neighbour coupling between sites at all, even in one dimension?

Notation as in the companion package: a system over Q̄[z] defines V → A¹; entire solutions are holomorphic sections; a candidate component W is a horizontal component with geometrically irreducible generic fibre; B is a finite set of bad points; W is spray-fibred if it admits fibre-dominating holomorphic sprays over small discs in C ∖ B.

**Definition 0.1.** For a closed discrete set D ⊂ C and a set S of entire solutions, Val_D(S) = {(s(d))_{d∈D} : s ∈ S}. For a polynomial φ ∈ Q̄[z, u], the *{0,1}-pattern set* of the system on Z is

  Pat_φ = {(φ(n, s(n)))_{n∈Z} : s an entire solution with φ(n, s(n)) ∈ {0, 1} for all n ∈ Z} ⊂ {0, 1}^Z.

A set X ⊂ {0,1}^Z is *representable* if X = Pat_φ for some system and some φ. (The constraint "φ(n, s(n)) ∈ {0,1} for n ∈ Z" is part of the definition, not of the system: the plain language cannot name Z.)

Examples. The full shift {0,1}^Z is representable: the system with one unknown u and no equations, φ = u, gives every pattern by Weierstrass interpolation. The golden-mean shift X_GM = {x : no two consecutive 1s} is the simplest subshift with genuine nearest-neighbour coupling; it is uncountable.

## 1. Freeness in the Oka regime

**Theorem 1 (free interpolation).** Let W be a spray-fibred candidate component which carries an entire solution. Let D ⊂ C be closed and discrete. For every choice of points p_d ∈ W_d (d ∈ D ∖ B), every choice of holomorphic germs of W at the points of B ∩ D, and every k, there is an entire solution s in W with s(d) = p_d for d ∈ D ∖ B, with the chosen k-jets at the points of B ∩ D. In particular

  Val_D(W) = ∏_{d ∈ D∖B} W_d × L,

where L ⊂ ∏_{b ∈ B∩D} W_b is the product of the sets of values at b of holomorphic germs of W at b.

*Proof.* Let s_0 be an entire solution in W, constructed by the companion Theorem A from the chosen germs σ_b at every b ∈ B (germs exist at every b because W carries a solution); by the jet clause there, s_0 has the chosen k-jets at B. For d ∈ D ∖ B pick a closed disc Δ_d around d, the discs pairwise disjoint, locally finite, disjoint from B, and each contained in a disc over which W_B is topologically trivial, W|_{Δ_d} ≅ Δ_d × F with F the (connected) fibre. Since W → C is a submersion near p_d, there is a holomorphic local section σ_d through p_d over a smaller disc Δ'_d. In the trivialisation, s_0|_{∂Δ_d} and σ_d|_{∂Δ'_d} are loops in F that extend over discs, hence are null-homotopic, hence freely homotopic to each other (F is path-connected). A free homotopy defines a continuous section over the annulus Δ_d ∖ int Δ'_d agreeing with s_0 on the outer circle and with σ_d on the inner one. Gluing gives a continuous section F_0 of W, equal to s_0 outside ∪Δ_d, equal to σ_d on Δ'_d, hence holomorphic in a neighbourhood of X_0 = B ∪ D. Apply Forstnerič's Theorem 2.1 (Forum Math. 15 (2003)) with X = C, h : W → C, X_0 = B ∪ D (a closed complex subvariety of C): h is an elliptic submersion over C ∖ X_0, so F_0 is homotopic, through sections agreeing with F_0 on X_0 and tangent to it to order k along X_0, to a holomorphic section s. ∎

So in the Oka regime the values at different sites are completely independent: there is no coupling, nearest-neighbour or otherwise.

## 2. Two encodings that fail

**2.1 Lattices of zeros.** Let g be entire with simple zeros exactly at a set Λ (a lattice, via the Weierstrass σ-function, or any closed discrete set). Then O(C)/(g) ≅ C^Λ, f ↦ (f(λ))_{λ∈Λ}, because by Weierstrass–Mittag-Leffler interpolation every sequence of values is attained. So an unknown function vanishing on Λ makes the values of the other unknowns at Λ into the coordinates of a product ring, and polynomial identities hold coordinatewise. Coupling between λ and λ + 1 could only come from the system's global geometry, and Theorem 1 shows there is none in spray-fibred components. Quasi-periodicity relations (θ(z + τ) = e^{−πiτ − 2πiz} θ(z)) need the shift z ↦ z + τ, which is not in the language.

**2.2 Pell spins at the zeros of an unknown discriminant.** Consider the system in unknowns D, a, b:

  a² − D·b² = 1.

At a zero c of D one has a(c)² = 1, so every solution carries a spin a(c) ∈ {±1} at every zero of D, and the existential quantifier over D chooses the sites. The spin is a genuine topological invariant of the section near c when c is a zero of odd order: the fibre over z ∉ Z(D) is a C*-conic, u = a + √D·b identifies it with C*, the monodromy around c is u ↦ 1/u, and continuous sections over a small circle around c fall into two homotopy classes (the twisted-conjugacy classes Z/(1 − (−1))Z = Z/2), represented by u ≡ 1 and u ≡ −1. So spins cannot be changed by a modification inside a small disc. Nevertheless:

**Proposition 2.** For every entire D ≢ 0 and every map ε : Z(D) → {±1} there is an entire solution (a, b) of a² − D b² = 1 with a(c) = ε(c) for all c ∈ Z(D).

*Proof.* Let Z_D = {(z, a, b) : a² − D(z) b² = 1} ⊂ C³, h(z, a, b) = z. The vertical differential is (2a, −2Db), never zero on Z_D (if a = 0 then −D b² = 1 so D b ≠ 0), so Z_D is a complex manifold and h a submersion everywhere. The holomorphic vector field θ = D(z) b ∂_a + a ∂_b is tangent to the fibres, complete (its flow is (a, b) ↦ (a cosh(√D t) + √D b sinh(√D t), b cosh(√D t) + a sinh(√D t)/√D), entire in D), and nonvanishing on Z_D (if a = 0 then D b ≠ 0); so (w, t) ↦ flow_t(w) is a fibre-dominating spray on all of Z_D.

Continuous section. If Z(D) is finite this is the finite case below; assume it infinite. There is a homeomorphism of C carrying Z(D) onto {1, 2, 3, …} (any two infinite closed discrete subsets of the plane are ambiently homeomorphic, by a locally finite sequence of compactly supported isotopies), and the construction below is topological, so assume Z(D) = {1, 2, …}. Let Δ_k be the closed disc of radius 1/4 about k and Ω = C ∖ ∪ int Δ_k. Let G ⊂ Ω be the union of the circles ∂Δ_k, the segments [k + 1/4, k + 3/4] on the real axis, and [0, 3/4]. Cutting C along the chain K = [0, ∞) ∪ ∪Δ_k gives a region whose closure is a closed half-plane H̄ with boundary line mapping onto ∂K (each segment appearing twice, from above and below); Ω is H̄ with these boundary points identified, and G is the image of ∂H̄. The vertical-projection deformation retraction of H̄ onto ∂H̄ fixes ∂H̄ pointwise, so it descends to a strong deformation retraction of Ω onto G. In particular G ↪ Ω is a closed cofibration and a homotopy equivalence.

On each Δ_k put the constant section (a, b) = (ε(k), 0), a holomorphic solution on the whole disc. On the segments: proceed along the chain from 0 to ∞; on each segment lift the path starting at the value already fixed at its left end; at the right end k + 3/4, which lies on ∂Δ_{k+1}, the lift lands in the fibre there, a connected C*; insert, in a local trivialisation near that point, a path in the fibre to the prescribed value (ε(k+1), 0). This gives a continuous section over G that agrees with the constant sections on the circles. Over Ω the family is a locally trivial bundle (Z(D) ∩ Ω = ∅), hence a Hurewicz fibration, and by Strøm's lifting property the section extends from G to Ω. Together with the constant sections on the discs this is a continuous section of Z_D over C, holomorphic near Z(D).

Apply Forstnerič's Theorem 2.1 with X_0 = Z(D): the resulting holomorphic section agrees with the continuous one on Z(D), so a(c) = ε(c). The finite case is the same with finitely many discs. ∎

So the Pell mechanism produces one free bit per site and no coupling. (The parity of the total winding along a large circle equals the number of −1 spins inside it modulo 2, but there is no condition at infinity, so this imposes nothing.)

## 3. Fibre dimension one

**Theorem 3.** Let a system over Q̄[z] have generic fibre of dimension ≤ 1, and let D ⊂ C be closed and discrete. Then the set of all entire solutions S satisfies: Val_D(S) is a finite union of sets of the form ∏_{d∈D∖B} W_d × L (Theorem 1, one for each spray-fibred candidate component carrying a solution) together with Val_D(P), where P is the countable union over k of the finite-dimensional algebraic families P_k of polynomial solutions of degree ≤ k.

*Proof.* Reduce to smooth generic fibre by resolution (companion package, Lemma 2.1); in fibre dimension ≤ 1 every candidate component of the resolution, and of every singular stratum, has fibre a smooth affine curve or a finite set. Finite fibres: entire solutions are algebraic, hence polynomial. A smooth affine curve fibre of genus 0 with one or two places at infinity gives a spray-fibred component (companion package, 6.2). Otherwise the fibre is hyperbolic, and an entire solution s in W has trdeg_{C(z)} C(z)(s) = 0: if it were 1, the Zariski closure of its graph would be W itself (W is a surface), whose generic fibre is hyperbolic, contradicting Theorem 1 of EntireSolutionsOfTranscendenceDegreeOne. So s is algebraic over C(z) and entire, hence polynomial. ∎

**Corollary 4 (no strip coupling in fibre dimension one).** For systems of generic fibre dimension ≤ 1 every representable set is contained in a finite union of sets of the form ∏_n A_n ∩ {0,1}^Z with (A_n) eventually constant as n → ±∞, plus a countable set. In particular the golden-mean shift X_GM is not representable by any system of fibre dimension ≤ 1.

*Proof.* Take D = Z and a spray-fibred component W carrying a solution. By Theorem 1, the patterns from W are ∏_n A_n ∩ {0,1}^Z with A_n = φ(n, W_n) (for n ∉ B; finitely many coordinates at B are restricted further). For e ∈ {0, 1}, the set {x ∈ C : e ∈ φ(x, W_x)} is constructible in A¹ (Chevalley), so its intersection with Z is finite or cofinite; hence A_n ∩ {0,1} is eventually constant in both directions. From P_k: the set Y_k = {p ∈ P_k : φ(n, p(n)) ∈ {0, 1} for all n ∈ Z} is an intersection of algebraic sets, hence algebraic, with finitely many connected components; each n ↦ φ(n, p(n)) is continuous on Y_k with values in {0, 1}, hence constant on components, so P_k contributes finitely many patterns; P contributes countably many.

Now suppose X_GM = Pat_φ. Each product Π = ∏ A_n ∩ {0,1}^Z contributing to it is contained in X_GM. If 1 ∈ A_n for all n ≥ N (or all n ≤ −N) then 1 ∈ A_n ∩ A_{n+1} for some n and, all A_m being nonempty, Π contains a sequence with two consecutive 1s, impossible. So A_n ∩ {0,1} ⊂ {0} for all |n| large, and Π consists of finitely supported sequences: countably many. Then X_GM would be countable, but it is uncountable (it contains every concatenation of the blocks 0 and 01). ∎

## 4. Higher fibre dimension

**Theorem 5 (conditional on rigidity of the base).** Suppose every candidate component W of a system (after the resolution reduction, recursively) admits a morphism W → H over C ∖ B to a family H → C such that (i) every entire section of H is polynomial, and (ii) for every polynomial section h of H, the family W_h = W ×_H h → C is spray-fibred. Then the conclusion of Corollary 4 holds for this system: representable sets are contained in finite unions of eventually-constant products plus a countable set, and X_GM is not representable.

*Proof.* An entire solution s in W maps to an entire, hence polynomial, section h of H, and is a section of W_h. By Theorem 1 applied to W_h, the patterns obtained over a fixed h form a product ∏ A_n(h) with A_n(h) = φ(n, (W_h)_n); as in Corollary 4, membership of 0 and 1 in A_n(h) is constructible in n along the algebraic curve n ↦ (n, h(n)), so it is eventually constant. If such a product lies in X_GM it consists of finitely supported sequences. The union over all h is therefore contained in the countable set of finitely supported sequences together with the products not contained in X_GM. Hence X_GM is not representable. ∎

Hypothesis (i) holds when H is hyperbolically embedded over C ∖ B (Noguchi's extension theorem: sections extend meromorphically over B ∪ {∞}; cited, not re-checked here) and trivially when H → C is the identity. Hypothesis (ii) holds for the spray-fibred families of the companion package, Section 6. Taking H = W (hyperbolically embedded W) or H = C (spray-fibred W) recovers the two pure regimes.

## 5. Where both arguments break

Encoding (a) needs sections that are rigid enough to propagate information from a site to its neighbour and flexible enough that far-apart sites are independent. Theorem 1 shows that spray-fibred families are too flexible (no coupling at all). Rigid families (hyperbolically embedded, entire sections polynomial) are too rigid: a polynomial of bounded degree is determined by finitely many values, and pattern sets are countable. Theorem 5 extends the obstruction to every twisted product "flexible over rigid".

The invariant argument (b) therefore fails exactly on candidate components with no factorisation as in Theorem 5: fibres of dimension ≥ 2 that are neither spray-fibred over a rigid base nor rigid, for instance families of log Calabi–Yau surfaces such as P² minus a smooth cubic (dominable by C², Buzzard–Lu 2000; to our knowledge not known to be Oka, and not hyperbolic), or families of non-Oka special varieties in Campana's sense. Campana's conjectural core fibration would supply a map W → H with H of (orbifold) general type and special fibres; Theorem 5 then applies provided (i) orbifold Lang-type rigidity holds for H and (ii) special fibres are spray-fibred along polynomial sections. Neither is known in general (for affine fibres, (ii) would need special affine varieties to be Oka with sprays in families, which is open already for P² minus a smooth cubic), so the honest residual class is: fibres whose special part is not known to be Oka.

No mechanism found produces nearest-neighbour coupling in one variable, and the obstruction covers every system of fibre dimension ≤ 1. Whether some system of fibre dimension ≥ 2 represents the golden-mean shift is open.

## 6. Relation to the Σ¹₁ question

H10 over O(C) is Σ¹₁ (an entire function is a sequence of Taylor coefficients with an arithmetical growth condition). Σ¹₁-hardness through a tiling-type reduction requires coupling of the kind ruled out above. Results here do not exclude Σ¹₁-hardness by another route, nor Σ⁰₁-hardness (undecidability) via an existential definition of Z, which needs no coupling at all; the latter is the open question for O(C) and is known for growth-restricted subrings (Pasten, arXiv 2406.12791) and for exponential polynomials (Chompitaki–Garcia-Fritz–Pasten–Pheidas–Vidaux, arXiv 2004.00612).
