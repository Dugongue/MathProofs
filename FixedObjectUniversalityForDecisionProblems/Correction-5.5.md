# Correction and repair of Corollary 5.5 (update, 2026-12-10)

Verdict: **the citation was inadequate and the statement needed sharpening. The repaired statement is now proved in full, with no "modulo".**

## 1. What was wrong

Corollary 5.5 said it was "proved modulo the von Staudt–Sturmfels encoding". It described Sturmfels' result (rational realisability of matroids versus H10(ℚ); B. Sturmfels, *On the decidability of Diophantine problems in combinatorial geometry*, Bull. AMS 17 (1987)) as having a fixed-object form. That inference is not justified:

- A *matroid* prescribes every dependence and every independence. Different rational solutions of one polynomial system can have different coincidence patterns: two variables equal, a variable equal to 0 or 1, and so on. Under the von Staudt encoding these give *different* matroids. The encoding therefore reduces one system to a finite *disjunction* of matroid realisability problems, not to one matroid.
- The scheme-theoretic version (S. H. Lee and R. Vakil, *Mnëv–Sturmfels universality for schemes*, arXiv 1202.3934) requires all marked points to be distinct (Definition 1.2(iii)). It is *local*: §2.1 fixes a point Q of the target and builds a configuration depending on Q, with separate cases when a variable is "near 0 or 1". So it gives no single configuration that covers all solutions either.

Consequently "one fixed *matroid* with two prescribed cross-ratios realises every c.e. set" is **not established**. It is listed as open in §4.

## 2. Repaired statement

A *weak configuration* consists of:
- a finite set of point labels and line labels;
- a set of required incidences (point on line) and a set of required non-incidences (point not on line);
- four labelled *anchor* points with prescribed coordinates [0:0:1], [1:0:0], [0:1:0], [1:1:1].

Distinct labels may be realised by the same point; nothing else is required. A *realisation over a field K* assigns to every point label a point of ℙ²(K) and to every line label a line of ℙ²(K), so that all required incidences and non-incidences hold.

**Corollary 5.5′ (proved).** There is one weak configuration 𝒞 with two marked points E, N on a marked line ℓ containing three marked anchor-derived points 0, 1, ∞ with the following property. For integers e, n, 𝒞 has a realisation over ℚ in which the cross-ratios of E and of N with respect to (0, 1, ∞) on ℓ equal e and n iff n ∈ W_e. In particular, for a fixed universal index e₀, rational realisability of 𝒞 with one prescribed cross-ratio is Σ⁰₁-complete.

More generally (Theorem 5.5″), for every field K and every finite system F of polynomial equations with integer coefficients there is a weak configuration 𝒞_F, computable from F, whose realisation space over K is in bijection, by a coordinate map, with the set of solutions of F in K. The bijection sends the cross-ratio of the i-th marked point to the i-th variable. This is the elementary, global form of Mnëv–Sturmfels. It is global because weak configurations allow coincidences. Lee–Vakil's stronger local form forbids them.

## 3. Proof

Coordinates: the anchors are O = [0:0:1], H = [1:0:0] (∞ of the x-axis), V = [0:1:0] (∞ of the y-axis), and U = [1:1:1]. Lines are spanned by pairs of points. Fixed derived points are determined successively as intersections of distinct lines:
- the x-axis ℓ = OH, the y-axis OV, and the line at infinity ℓ_∞ = HV;
- 1_x = (1,0) = ℓ ∩ UV, and 1_y = (0,1) = OV ∩ UH;
- D₀ = (direction (1, −1)) = 1_x1_y ∩ ℓ_∞;
- the vertical line v₁ = 1_xV, and the horizontal line h₁ = 1_yH.

Each of these is the intersection of two lines that are distinct because they meet ℓ_∞ in different points, or because one of them contains a point not on the other. So in every realisation they take their standard positions.

Each variable x of F becomes a point X on ℓ with the required non-incidence X ∉ ℓ_∞, so X = (x, 0) with x ∈ K. Bring F into normal form: x = 1, x + y = z, x·y = z. Constants other than 1 are produced by additions. Then superimpose:

**Copy to the y-axis.** X^y = OV ∩ (line X D₀) = (0, x). The line X D₀ is determined because X ∉ ℓ_∞ ∋ D₀. It is not the y-axis because D₀ ≠ V.

**x = 1.** The label X is also required to lie on the line UV. So X = 1_x.

**z = x + y.**
- X′ = (line X V) ∩ h₁ = (x, 1). The two lines are distinct since V ∉ h₁.
- Let Y be the point of y, and D_y = (line 1_y Y) ∩ ℓ_∞. The line 1_yY is determined (1_y ∉ ℓ) and is not ℓ_∞ (1_y is affine).
- Require Z ∈ line X′D_y. This line is determined (X′ is affine and D_y is at infinity), it is not ℓ (X′ ∉ ℓ), and it meets ℓ in an affine point, since D_y = H would make 1_yY horizontal, forcing Y ∈ h₁ ∩ ℓ = ∅ among affine points. The line through (x, 1) in direction (y, −1) meets ℓ at (x + y, 0).

**z = x·y.**
- P = (line Y^y H) ∩ v₁ = (1, y). The two lines are distinct since H ∉ v₁.
- The line OP is determined since O ∉ v₁ ∋ P. It is not vertical, since P has abscissa 1.
- Q = OP ∩ (line X V) = (x, xy). This point is unique and affine.
- R = (line Q H) ∩ OV = (0, xy). Require Z ∈ line R D₀, which gives Z = (xy, 0), as in the copy step.

Every auxiliary point is an intersection of two lines that, as shown, are distinct in every realisation. Every auxiliary line passes through two points that are distinct in every realisation. Hence, by induction along the construction, every realisation is determined by the values x ∈ K of the variable points, and those values satisfy F. Conversely, a solution of F in K defines all points by the displayed formulas. All incidences hold, and the non-incidences X ∉ ℓ_∞ hold because the values are finite. This proves 5.5″. The cross-ratio of X with respect to (0, 1, ∞) = (O, 1_x, H) on ℓ is x.

For 5.5′, take the fixed system over ℚ obtained from Lemma 1.1, with parameters e, n entering linearly. Force every unknown to be an integer by the Diophantine definition of ℤ in ℚ (Bhargava–Burungale, arXiv 2611.16130). Apply 5.5″ with E, N the points of the two parameters. For integer e, n the system has a rational solution iff n ∈ W_e (Lemma 1.1). ∎

## 4. What remains open

- **Matroid form.** Is there one rational *matroid* (all dependencies and independencies prescribed) whose realisations with two prescribed cross-ratios cut out the sets W_e? The coincidence patterns of solutions vary with (e, n), which is exactly the obstruction of §1.
- **Distinct-point form with a fixed configuration.** The same question for incidence configurations in which all marked points must be distinct, as in Lee–Vakil, Definition 1.2.

The comparison with Mnëv–Vakil in §6 of `Proof.md` stands. Its point (ii), universality of the answer set of a decision problem on a fixed object, is now witnessed by a fixed weak configuration, not by a fixed matroid.
