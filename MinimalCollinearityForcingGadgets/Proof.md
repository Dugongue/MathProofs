# Minimal collinearity-forcing gadgets — proofs

Status: informal, not independently audited.

## 0. Definitions

A *scheme* G = (𝒫, ℒ, I) is a finite set of points, a finite set of lines, and an incidence relation. Every line here is declared with exactly 3 points, and two lines share at most one point. A *faithful realisation* over a field K sends points to P²(K) and lines to lines of P²(K) so that:
- x_p ∈ y_ℓ ⟺ (p, ℓ) ∈ I;
- points are pairwise distinct;
- lines are pairwise distinct.

This is the notion used in DesarguesForcingAndTheConcurrenceWallAtThree and BoundedDegreeConcurrenceUniversality. Undeclared triples may be collinear.

**Forcing gadget.** A forcing gadget over K is a scheme G with three distinguished points X, Y, Z (the *targets*) such that:
- {X, Y, Z} is not a declared line;
- G has a faithful realisation over K;
- in every faithful realisation over K, the points X, Y, Z are collinear.

The other points are *new points*. A *target line* is a line through a target. A *new-only line* is a line containing no target. Throughout §2, K is an infinite field.

**Deformation principle.** Let 𝔉 be an irreducible rational K-variety, and let each K-point of a dense open subset of 𝔉 give an assignment of points and lines satisfying all declared incidences of G. Suppose:
- one such assignment is a faithful realisation;
- the condition "X, Y, Z not collinear" holds at one point of a nonempty open subset of 𝔉 (a K̄-point suffices).

Then G is not a forcing gadget over K.

*Proof.* Faithfulness is a finite conjunction of conditions "polynomial ≠ 0" (non-incidences and distinctness), and so is non-collinearity. Each defines a nonempty open subset of the irreducible 𝔉, so their intersection is nonempty open. Since K is infinite and 𝔉 is rational, K-points are Zariski dense, and a K-point in the intersection is a faithful realisation with X, Y, Z not collinear. ∎

## 1. The Pappus gadget

**Definition.** P(X, Y, Z) adds six new points A, B, C, a, b, c and eight declared lines, each with exactly three points:

  ABC, abc, AbX, aBX, AcY, aCY, BcZ, bCZ.

The line XYZ is not declared.

**Theorem 1.1 (soundness, every field).** In every faithful realisation over any field K of a scheme containing P(X, Y, Z), the points X, Y, Z are collinear.

*Proof.*
- The lines l = ABC and m = abc are distinct declared lines.
- A, B, C lie on l and not on m, since those incidences are undeclared. Similarly a, b, c lie on m and not on l. Choose coordinates with l: y = 0 and m: x = 0.
- A point of l other than l ∩ m = (0,0,1) can be written (1, 0, s). So A = (1,0,α), B = (1,0,β), C = (1,0,γ) with α, β, γ distinct. Similarly a = (0,1,α′), b = (0,1,β′), c = (0,1,γ′) with α′, β′, γ′ distinct.
- The line through (1,0,s) and (0,1,t) is z = s·x + t·y.
- The lines Ab and aB are distinct declared lines, so X is their unique common point. The nonzero vector

  x = (α′ − β′, α − β, αα′ − ββ′)

  satisfies both equations: α(α′−β′) + β′(α−β) = αα′ − ββ′ = β(α′−β′) + α′(α−β). So x represents X.
- Likewise y = (α′ − γ′, α − γ, αα′ − γγ′) represents Y = Ac ∩ aC, and z = (β′ − γ′, β − γ, ββ′ − γγ′) represents Z = Bc ∩ bC.
- Now x − y + z = 0, a nontrivial linear relation among representatives of three distinct points. So X, Y, Z are collinear. ∎

(Commutativity is used in αα′ etc. This is Pappus' theorem. The point is that faithfulness alone supplies every nondegeneracy hypothesis.)

**Theorem 1.2 (completion).** Let X, Y, Z be distinct collinear points of P²(K) on the line t, and let 𝒪 be a finite set of points and lines.
- If |K| ≥ 3, there is a completion of P(X, Y, Z) over K in which the eight declared incidences hold and no other incidence holds among the 9 points and 8 lines.
- If K is infinite, the completion can moreover be chosen so that:
  - the new points avoid every point and line of 𝒪 other than t;
  - the new lines avoid every point of 𝒪 other than X, Y, Z, and differ from every line of 𝒪;
  - X, Y, Z each lie on exactly two new lines.

*Proof.* **Model.** Take α = α′ = 0 in the coordinates of Theorem 1.1:

  A = (1,0,0), B = (1,0,β), C = (1,0,γ), a = (0,1,0), b = (0,1,β′), c = (0,1,γ′),
  X = (β′, β, ββ′), Y = (γ′, γ, γγ′), Z = (β′−γ′, β−γ, ββ′−γγ′) = X − Y.

The lines, as linear forms, are:
- l: y;
- m: x;
- AbX: β′y − z;
- aBX: βx − z;
- AcY: γ′y − z;
- aCY: γx − z;
- BcZ: βx + γ′y − z;
- bCZ: γx + β′y − z.

Substitute every point into every form. The declared pairs give 0, as verified directly. The undeclared pairs give the following values:

| point | values on its 5 undeclared lines |
|---|---|
| A | m: 1; aBX: β; aCY: γ; BcZ: β; bCZ: γ |
| B | m: 1; AbX: −β; AcY: −β; aCY: γ−β; bCZ: γ−β |
| C | m: 1; AbX: −γ; aBX: β−γ; AcY: −γ; BcZ: β−γ |
| a | l: 1; AbX: β′; AcY: γ′; BcZ: γ′; bCZ: β′ |
| b | l: 1; aBX: −β′; AcY: γ′−β′; aCY: −β′; BcZ: γ′−β′ |
| c | l: 1; AbX: β′−γ′; aBX: −γ′; aCY: −γ′; bCZ: β′−γ′ |
| X | l: β; m: β′; AcY: β(γ′−β′); aCY: β′(γ−β); BcZ: βγ′; bCZ: γβ′ |
| Y | l: γ; m: γ′; AbX: γ(β′−γ′); aBX: γ′(β−γ); BcZ: βγ′; bCZ: β′γ |
| Z | l: β−γ; m: β′−γ′; AbX: γ(γ′−β′); aBX: γ′(γ−β); AcY: β(γ′−β′); aCY: β′(γ−β) |

So every undeclared incidence fails as soon as

  β, γ, β′, γ′ ≠ 0, β ≠ γ, β′ ≠ γ′.  (★)

**Distinctness.**
- A, B, C are distinct (third coordinates 0, β, γ), and so are a, b, c.
- No point outside {A, B, C} lies on l, and no point outside {a, b, c} lies on m.
- X ≠ Y and X ≠ Z, because X lies on AbX and neither Y nor Z does. Y ≠ Z, because Y lies on AcY and Z does not.
- Distinct declared lines carry distinct 3-sets of the nine points, so they are distinct.

Over any K with |K| ≥ 3, take β = β′ = 1 and γ = γ′ = a fixed element of K ∖ {0, 1}. Then (★) holds.

**Transport.** PGL₃(K) is transitive on ordered triples of distinct collinear points: it is transitive on lines, and the stabiliser of a line induces PGL₂ on it, which is sharply 3-transitive. Moving the model to the given X, Y, Z proves the first claim.

**Genericity.** Let H be the group of collineations fixing t pointwise. In an affine chart where t is the line at infinity, H is the 3-dimensional group of maps v ↦ λv + w. Applying h ∈ H to the transported model gives again a completion for X, Y, Z.
- H acts transitively on the affine plane, and no new point lies on t (t has the form X × Y = (βγ(γ′−β′), β′γ′(β−γ), β′γ − βγ′). Its values at A, B, C, a, b, c are βγ(γ′−β′), βγ′(γ−β), γβ′(γ−β), β′γ′(β−γ), β′γ(β′−γ′) and γ′β(β′−γ′), all nonzero under (★)). So the image of each new point under generic h avoids any given point and any given line other than t.
- H acts transitively on the affine lines of a given direction, so each new line through a target moves to a generic line through that target. Such a line contains no other point of t and avoids any given point off t.
- The lines l and m move to generic affine lines.

Each requirement fails only on a proper Zariski-closed subset of H. H is rational, irreducible and has dense K-points, so a generic h satisfies all of them. ∎

*Remark.* The same group argument replaces the external half of Lemma 1.2 of the source package.

## 2. Lower bounds

Fix an infinite field K and a forcing gadget G over K with targets X, Y, Z.

**Lemma 2.1 (structure).**
(a) No declared line contains two targets.
(b) Every target lies on at least two lines of G.
(c) The lines through one target have pairwise disjoint pairs of new points. Hence a target on k lines needs 2k distinct new points.

*Proof.*
(a) If {X, Y, u} is declared, then forcing puts Z on the declared line XYu, which faithfulness forbids. So G would have no faithful realisation.
(b) Suppose X lies on at most one line ℓ. Take a faithful realisation and move X to a generic point of ℓ, or of P² if X is on no line. This is a 1- or 2-parameter rational family containing the realisation. The line ℓ is not the line YZ, since Y ∉ ℓ by faithfulness. So a generic X′ is off YZ. Apply the deformation principle.
(c) Two lines through X share only X, and by (a) each contains two new points. ∎

**Lemma 2.2 (release).** Let T be a target lying on exactly two lines, m = {T, v, w} and n. Suppose the new point v lies on at most one line besides m. Then G is not a forcing gadget.

*Proof.* Take a faithful realisation.
- If v lies only on m, move T along n to T′. Then place v at a generic point of the line T′w.
- If v lies on m and ℓ, keep the two other points of ℓ fixed and move v along ℓ to v′. Put T′ = v′w ∩ n.
  - w ∉ ℓ, because otherwise ℓ and m would share v and w.
  - w ∉ n, because otherwise n and m would share T and w.
  - So v′ ↦ T′ is a projective isomorphism ℓ → n, and T′ ranges over all of n.
  - The other points of ℓ, of n and of m stay fixed. Every declared incidence is preserved: T′ ∈ n, T′ ∈ v′w, v′ ∈ ℓ.

In both cases T′ ranges over n, which is not the line through the other two targets, because those targets are not on n (Lemma 2.1(a)). Apply the deformation principle. ∎

**Lemma 2.3 (deletion).** Suppose a line ℓ = {s, u, u′} has u and u′ new and of degree 1. If G is forcing, so is G′ = G − {ℓ, u, u′}. Points of degree 0 can be deleted likewise.

*Proof.* Every faithful realisation of G restricts to one of G′. Conversely, extend a faithful realisation of G′ in which X, Y, Z are not collinear: draw a generic line through s and put two generic points on it. ∎

**Theorem 2.4.**
(a) G has at least 4 new points. If it has exactly 4, then G is the complete quadrangle on the targets: the new points 1, 2, 3, 4 and the lines {X,1,2}, {X,3,4}, {Y,1,3}, {Y,2,4}, {Z,1,4}, {Z,2,3}. This is a forcing gadget iff char K = 2.
(b) If G has at most 5 new points, then char K = 2 and G contains the quadrangle of (a) on its targets.
(c) If char K ≠ 2, then G has at least 8 lines.

*Proof of (a).*
- By Lemma 2.1, X alone needs 4 new points.
- With exactly 4 new points, each target lies on exactly two lines covering all four new points, that is, on a perfect matching of K₄. Distinct targets use distinct matchings, since two lines may share at most one point. So the three matchings are all present.
- A new-only line would be a triple of new points, and it would contain a pair already used. So there is none.
- In a faithful realisation no three of 1, 2, 3, 4 are collinear. (If 1, 2, 3 were collinear, the declared line {X,1,2} would contain 3.) So take 1, 2, 3, 4 to be the standard frame. Then X = (1,1,0), Y = (1,0,1), Z = (0,1,1), and det = −2.
- Over char ≠ 2 the frame is a faithful realisation with X, Y, Z not collinear: the quadrangle then forces *non*-collinearity. Over char 2 it is the Fano plane minus a line, and collinearity is forced. ∎

*Proof of (b).* Let the new points be 1, …, 5, possibly with some of degree 0. Each target lies on exactly 2 lines (Lemma 2.1(b),(c)), i.e. on a 2-matching of K₅. A 2-matching misses exactly one vertex. The six pairs used by the targets are distinct. A new-only line is a triangle of K₅ that uses none of the six pairs.

*Case A (all three targets miss the same vertex).* This is the quadrangle of (a) plus an isolated point. Apply (a).

*Case B (two targets miss the same vertex, the third a different one).* Up to symmetry, the matchings are X: 12|34, Y: 13|24, Z: 15|23. (Sym₄ is transitive on ordered pairs of distinct perfect matchings of {1,2,3,4}, and the Klein group fixing both is transitive on the vertex missed by Z.) Then point 5 has degree 1 on the line {Z,1,5}, and Z has exactly two lines. Lemma 2.2 applies: not forcing.

*Case C (the missed vertices are distinct, say 5, 4, 3 for X, Y, Z).* The edge-disjoint choices are:

| | X | Y | Z | possible new-only line |
|---|---|---|---|---|
| C1 | 12\|34 | 13\|25 | 15\|24 | none |
| C2 | 12\|34 | 15\|23 | 14\|25 | none |
| C3 | 13\|24 | 12\|35 | 14\|25 | none |
| C4 | 13\|24 | 15\|23 | 12\|45 | none |
| C5 | 13\|24 | 15\|23 | 14\|25 | {3,4,5} |
| C6 | 14\|23 | 12\|35 | 15\|24 | none |
| C7 | 14\|23 | 13\|25 | 12\|45 | none |
| C8 | 14\|23 | 13\|25 | 15\|24 | {3,4,5} |

(These come from listing the 27 triples of matchings and removing those that repeat an edge. The last column lists the triangles of K₅ that avoid the six used edges.)

- Without the new-only line, point 3 lies on exactly two lines, both target lines, and every target has two lines. Lemma 2.2 applies.
- C5 and C8 with the new-only line {3,4,5} remain. Take 1, 2, 3, 4 to be the standard frame, which is allowed on a dense open set, and 5 = (u, u, w) on the line 34: x = y. Then:
  - C5: X = 13∩24 = (1,0,1), Y = 15∩23 = (0,u,w), Z = 14∩25 = (u,w,w), and det = −(u² − uw + w²).
  - C8: X = 14∩23 = (0,1,1), Y = 13∩25 = (u,0,w), Z = 15∩24 = (w,u,w), and det = u² − uw + w².

  Neither polynomial vanishes identically in any characteristic (the coefficient of u² is ±1). The family {5 ∈ 34} is irreducible and rational, and on a dense open subset of it X, Y, Z are given by these formulas. Any faithful realisation lies in this family. By the deformation principle G is not forcing. (Applying the principle needs one faithful realisation. If there is none, G is not a gadget at all.)

  *Remark.* The zero locus u² − uw + w² = 0 is exactly where the 8 points close up into the Möbius–Kantor 8₃ configuration. That configuration needs a root of z² − z + 1, so it is a special fibre, not a forced one. ∎

*Proof of (c).* Assume char K ≠ 2. By (b), G has at least 6 new points. By Lemma 2.1 there are at least 6 target lines.

*Six lines.* Every target lies on exactly 2 lines and there are no new-only lines. That gives 12 incidences on the new points. Delete the degree-0 points. If at most 5 new points remain, (b) applies. Otherwise every line is a target line, so by Lemma 2.2 every remaining new point has degree ≥ 3. That needs at least 18 incidences, more than 12: not forcing.

*Seven lines, case 7a (six target lines and one new-only line L).* Each target has exactly two lines. Let 𝒟 be the new points off L. By Lemma 2.2:
- each point of 𝒟 has degree ≥ 3;
- each point of L has target-degree t ∈ {0} ∪ {2, 3} (target-degree exactly 1 means degree 2 with a target line, which Lemma 2.2 releases).

A target line contains at most one point of L, since otherwise it would share two points with L. The 12 target incidences give 3|𝒟| + Σt = 12, with Σt ∈ {0, 3, 6, 9}:
- Σt = 0: the three points of L have degree 1. Delete L and two of its points (Lemma 2.3), then the third, which is isolated. We are left with six lines, which is not forcing.
- Σt = 3 means t = (3, 0, 0). Delete the two degree-1 points of L and L itself (Lemma 2.3). What is left is the quadrangle on the targets with |𝒟| = 3, which is not forcing in char ≠ 2 by (a).
- Σt = 6: |𝒟| = 2, so there are 5 new points in all, which is not forcing by (b).
- Σt = 9: |𝒟| = 1. Every target line then needs a point of 𝒟, so both lines through a target contain the same point of 𝒟. That is impossible.

*Seven lines, case 7b (seven target lines: X on three, Y and Z on two each, no new-only line).* The X-lines use six distinct new points.
- A further new point g lies only on Y- and Z-lines, so it has degree ≤ 2 on a line through Y or Z. Lemma 2.2 releases it.
- Each X-point v lies on one X-line and on y_v ∈ {0,1} Y-lines and z_v ∈ {0,1} Z-lines.
- If y_v + z_v = 1, then v has degree 2 and lies on a line through a target with exactly two lines. Released.
- So y_v + z_v ∈ {0, 2}, and Σ(y_v + z_v) = 8 forces exactly two X-points u, u′ of degree 1.
  - If u and u′ share an X-line, delete it (Lemma 2.3). We are left with six lines, which is not forcing.
  - Otherwise X lies on {X,u,p}, {X,u′,p′} and {X,q,q′}. Move X along the line qq′ and re-place u and u′ generically on X′p and X′p′. The line qq′ does not contain Y, so the deformation principle applies.

So at least 8 lines are needed. ∎

**Corollary 2.5 (Pappus is optimal).** Let K be infinite.
- If char K ≠ 2, every forcing gadget has at least 6 new points and at least 8 lines. The Pappus gadget attains both bounds at once. The Desargues gadget (7 new points, 9 lines) is not minimal.
- If char K = 2, the minimum is 4 new points and 6 lines, attained exactly by the quadrangle.
- For a gadget that forces over every infinite field, the minimum is 6 new points and 8 lines (Pappus).

## 3. Application: point-degree 7 suffices at line size 3

**Lemma 3.1 (load).** In a scheme built by attaching standalone forcing gadgets to declared points, every target of a gadget carries at least two lines of that gadget (Lemma 2.1(b)). A k-point virtual line built from 3-target gadgets with k ≥ 4 has a point lying in at least two of the gadgets, so that point carries at least 4 gadget lines. (Two distinct triples inside a 4-set share two points. In general, the first gadget that meets a point already covered must share two points with the earlier ones.)

**Theorem 3.2.** In the construction T_F of the source package, replace each Desargues gadget by a Pappus gadget (optional), and on each multiplication line (A, B, U, P, Q) use the three gadgets on {A, U, P}, {B, U, Q}, {B, P, Q} instead of the chain. Then every declared line has exactly 3 points and every point lies on at most 7 lines. Hence, in Theorems A and B of the source package, "≤ 8" improves to "≤ 7". Dually: point-degree exactly 3 with lines of at most 7 points is equivalent to Th_∃⁰(K) for every infinite K.

*Proof.*
- **Collinearity.** {A, U, P} lies on a line t. The triples {B, U, Q} and {B, P, Q} share the two distinct points B and Q, so they lie on one line t′. That line contains U and P, so t′ = t. All five points are therefore collinear.
- **Loads.** A: 2, B: 4, U: 4, P: 4, Q: 4.
- **Rays (source package).** A and B carry 3 rays each; U, P and Q carry 2 each.
- **Degrees.** A: 5, B: 7, U, P, Q: 6.
- **Other points.** Wire points carry ≤ 3 rays plus the chain loads (2, 4, 4, 2), so ≤ 7. Relay-line points: 2 + 4 = 6. Centres: 4. Gadget points: 3.
- **Soundness and completeness.** Both proofs are unchanged. Soundness uses only that each virtual line is a genuine line through its points. Completeness adds the gadgets one at a time by Theorem 1.2. ∎

**Remark 3.3 (7 is the floor for this method).**
- In S_F every point of a wire with three relays carries 3 rays. Lemma 3.1 gives some wire point load ≥ 4, hence degree ≥ 7.
- Adding auxiliary points that carry only gadget lines to the virtual line does not help. Suppose v auxiliary points are made collinear by v − 2 triples and each of the 4 wire points enters exactly one triple (load 2), whose other two members must then be auxiliary points. Then the auxiliary points have 3(v − 2) + 8 = 3v + 2 memberships among them, so one of them lies in ≥ 4 triples, i.e. has degree ≥ 8.
- Going below 7 needs either a different input construction or a 4-target gadget with load 2 at every target. If all new points of such a gadget have degree exactly 3 and all its lines have 3 points, then counting incidences gives 2k + 3N = 3L for k targets and N new points, so k ≡ 0 (mod 3). Any 4-target gadget therefore needs a new point of degree ≤ 2.

## 4. Error found in the source package

The size paragraph of the proof of Theorem A doubles coefficients via (τ′ + 2μ) − τ′, computed by Add(R, T) with R = τ′ + 2μ and T = −τ′. Add needs T ≠ ±R. In characteristic 2, T = −R holds identically, the output 2μ = 0 is a forbidden value, and completeness fails over every field of characteristic 2. So the claim that every intermediate value is nonconstant in its own offset is false for this step.

**Fix.** Flatten the input sentence first, with one fresh variable per subterm (v = u + w, v = u·w, v = 1). Every coefficient is then in {0, ±1}, the unary routine of the input package suffices, and the reduction is linear and independent of K. The theorems stand.

The genericity table of Lemma 1.2 in the source package was re-derived entry by entry and is correct as a union of conditions. Row P′Q′X omits the conditions from p and q (a ≠ 0, b ≠ 0), which appear in other rows. The long conditions in rows Q′R′Y and R′P′Z factor as c(1 − a − b + c) ≠ 0.
