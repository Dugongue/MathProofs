import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-!
# Which phase diagrams can a closed witness relation have?

An observation keeps a specified set of tracks of a solution. Its feasibility set consists of the visible records admitting at least one joint solution. Knowing that a problem has an analytic projection describes one observation. Here we classify which observations of **one and the same problem** can have that complexity together.

## The finite diagram

Write \(C=2^{\mathbb N}\) for binary streams and \(B=\mathbb N^{\mathbb N}\) for streams of natural numbers. Take a finite labelled set \(I=K\sqcup L\sqcup N\). The spaces for the three kinds of track are \(C\), \(\mathbb N\times C\), and \(B\), respectively. A track of the middle kind carries one unbounded integer tag and a binary stream. Write \(R_S=\pi_S R\) for the projection of a nonempty effectively closed relation in the full product onto the tracks in \(S\). An effectively closed relation is specified by an enumeration of forbidden finite observations. The labels used below describe sets of infinite records, with the product topology.

| Label | Exact phase of \(R_S\) |
|---|---|
| 0 | Closed |
| 1 | A countable union of closed sets (\(F_\sigma\)), and nonclosed |
| 2 | Analytic and outside \(F_\sigma\) |

**Theorem 1 (simultaneous realization).** An assignment \(p:2^I\to\{0,1,2\}\) occurs exactly when all three conditions hold.

1. \(p(\varnothing)=p(I)=0\).
2. If \(p(S)\ge1\) and \(S\subseteq T\subseteq S\cup K\), then \(p(T)\ge1\).
3. If \(p(S)=2\) and \(S\subseteq T\subseteq S\cup K\cup L\), then \(p(T)=2\).

Every permitted diagram has a single realization with a computable joint solution. Simultaneously, every 0 face can be effectively closed, every 1 face can be \(\Sigma^0_2\)-complete and every 2 face can be \(\Sigma^1_1\)-complete, under computable continuous reductions for effective sets. The hard examples are also complete for the corresponding boldface classes under continuous reductions on zero-dimensional Polish spaces. Individual relations can have intermediate degrees within a label.

**Necessity.** Forgetting compact factors preserves closedness. Forgetting a product of the first two kinds preserves \(F_\sigma\). Indeed, exhaust the forgotten space by compact sets, intersect each closed component with each compact slab, and project. This gives countably many closed sets. In the effective setting each compact binary slab has a computable finite-cover test on enumerated cylinders, by searching for a finite subcover. These two projection laws and the endpoints give the three conditions. The domain is Polish, so every projected set is analytic. [Pauly, Proposition 5.2](https://arxiv.org/abs/1204.3763)

**One factor that singles out an interval.** Choose a nonempty set of share holders \(A\), a disjoint nonempty set of certificate holders \(J\), and a closed test \(V(g,w)\). Give each \(i\in A\) a binary stream \(x_i\). Give each \(j\in J\) an identical copy of \(w\). Require \(V(\bigoplus_{i\in A} x_i,w)\), where the sum is coordinatewise modulo two. Use a test with a computable stream \(g_*\) accepted with every \(w\). The defining conditions are effectively closed when \(V\) is. There is a computable joint solution by taking one share equal to \(g_*\), every other share zero, and a computable certificate.

For a mask \(T\), the projected test has the following exact description.

| What \(T\) retains | Test on the visible variables |
|---|---|
| A share is missing | All visible certificate copies agree. An omitted share can set the sum to \(g_*\). |
| All shares and at least one certificate | All visible certificate copies agree and \(V(\bigoplus_i x_i,w)\) holds for their common value. |
| All shares and no certificate | \(\bigoplus_i x_i\in P\), where \(P=\{g\mid \exists w\,V(g,w)\}\). |

Agreement is vacuous with at most one visible copy. Only the third row can bring the complexity of \(P\) into the diagram. In that row the sum map has a computable continuous section, obtained by putting \(g\) on one share and zero on all the others. Thus the projected test and \(P\) reduce to each other. The same finite sharing idea allows a determinant character to be independent of all its proper coordinate projections. Here repeated certificates also control the effect of *adding* an observation. Additive access structures have a separate earlier literature. [Ito, Saito and Nishizeki](https://onlinelibrary.wiley.com/doi/abs/10.1002/ecjc.4430720906) · [Benaloh and Leichter](https://viterbi-web.usc.edu/~shanghua/teaching/Fall2014-476/BenalohLeichter.pdf)

**Two tests suffice.** For label 1 use \(w=m\in\mathbb N\) and require \(g(k)=0\) for every \(k\ge m\). Its projection FIN consists of streams with finitely many ones. It is \(\Sigma^0_2\)-complete. For an effective union of closed tests on an input, at stage \(n\) take the least index at most \(n\) still unrefuted, or \(n+1\) if there is none. This nondecreasing sequence stabilizes exactly on the union. Output one each time it changes. The same argument with an oracle for the tests gives continuous completeness. FIN is dense and proper, and \(g_*=0^\infty\) works.

For label 2 interpret the bits of \(g\) as flags on finite strings of natural numbers, using a computable bijection. Let \(w\in B\) and require the flag of every prefix of \(w\) to be one. The projected set IF has an infinite branch. The recursive-tree normal form of analytic sets gives \(\Sigma^1_1\)-completeness. More explicitly, a closed relation on an input and a witness is represented by their surviving finite prefix pairs. With the input fixed, output the flags of the surviving witness prefixes, using at length \(n\) the first \(n\) input symbols and \(n\) stages of the forbidden-prefix enumeration. The output has a path exactly when the input belongs to the projection. The full flag stream works for every certificate. Classical analytic non-Borel sets show that IF is outside \(F_\sigma\). [Moschovakis, *Descriptive Set Theory*](https://doi.org/10.1090/surv/155)

**Assembly.** For each \(A\) with \(p(A)\ge1\) install a FIN factor with \(J=I\setminus(A\cup K)\). For each \(A\) with \(p(A)=2\) also install an IF factor with \(J=I\setminus(A\cup K\cup L)\). Both holder sets used are nonempty by the endpoint and propagation conditions. The exceptional intervals in the third row of the table are exactly \([A,A\cup K]\) and \([A,A\cup K\cup L]\), respectively. The hypotheses put each interval entirely inside its designated upper level. Conversely the factor for \(A=T\) reaches \(T\) itself.

Take the product of all factors, with independent variables, and regroup by the original track labels. A binary track packs finitely many binary streams by interleaving. A middle track packs these streams and a finite tuple of integers using a computable pairing. A Baire track can interleave natural streams, bits and integer slots. Equivalently add unused free fields and use \(B\cong B\times C\) by digitwise parity and quotient, and \(B\cong\mathbb N\times B\) by removing its first term. These recodings respect whole-track projections and leave computable points. An empty factor list is the full relation. Projection now commutes with this finite product. Place a variable input in one complete factor, fixing every other factor to its computable solution, to obtain the lower bounds. Finite intersections of effectively closed sets or effective \(F_\sigma\) sets give the corresponding upper bounds at labels 0 and 1. This proves the simultaneous assertion.

## What a measured table determines about its axes

**Theorem 2 (least track types).** A complete phase table with closed endpoints has a unique coordinatewise least choice of track types among \(C,\mathbb N\times C,B\), ordered as listed, that realizes it.

- Assign \(B\) to direction \(i\) if some edge \(S\to S\cup\{i\}\) falls from 2 to a smaller label.
- Of the remaining directions, assign \(\mathbb N\times C\) to \(i\) if some edge in that direction falls from 1 to 0.
- Assign \(C\) to every other direction.

Every coordinatewise larger assignment also realizes the table. Indeed, the two propagation laws force each indicated lower bound. If an interval violates either law, following its one-coordinate edges encounters a first downward crossing of that threshold. The displayed assignments exclude precisely the forbidden directions for that crossing. Apply Theorem 1. This identifies the least ambient types capable of explaining the data. A particular representation can always carry unused information.

For example, suppose observing \(a\) gives phase 2, observing \(a,w\) gives phase 1, and observing \(a,w,m\) gives phase 0. The first comparison forces a Baire direction at \(w\), and the second forces at least an integer-tag direction at \(m\). Both bounds can be sharp in one relation. Take \(a=(g,h)\) as one binary track, \(w\) as a path through the flags \(g\), and \(m\) as a cutoff for \(h\), with a free binary field on the \(m\) track. With \(a\) alone the test is \(\mathrm{IF}(g)\land\mathrm{FIN}(h)\). With \(w\) visible the first test is closed and the second is still complete for \(F_\sigma\). With all three visible both tests are closed. The comparison recovers two different witness resources from three observations.

**Theorem 3 (incomplete tables).** Give exact labels on any family of masks, including both endpoints with label 0. For proposed track types let \(U_1=K\), \(U_2=K\cup L\). For \(j=1,2\), take every observed \(s\) of label at least \(j\) and every observed \(t\supseteq s\) of label below \(j\). A completion exists precisely if each such difference \(t\setminus s\) meets \(I\setminus U_j\). To prove sufficiency, form \(H_2\) by closing the observed 2 masks upward along \(U_2\). Form \(H_1\) from \(H_2\) and the upward closure along \(U_1\) of all observed positive masks. Since \(U_1\subseteq U_2\), these sets obey both laws. The difference tests prevent unwanted labels at known masks, including when a forced 2 would meet a known 0. The resulting two threshold sets are the least possible. Theorem 1 realizes them. Necessity follows by projection.

Thus the minimum number of Baire directions on the closed/non-\(F_\sigma\) two-label slice with only binary and Baire axes allowed is the minimum size of a hitting set for the differences from high to closed observations. Every finite nonempty hypergraph with nonempty edges occurs as that optimization problem: add one marker \(a\), observe \(\{a\}\) high, \(\{a\}\cup E\) closed for each edge \(E\), and both endpoints closed. The extra difference at the top is the entire vertex set and gives a redundant test. This realizes the ordinary hypergraph transversal number as a minimum witness-resource count. On a full table with only Baire axes every interior mask is independently programmable, giving exactly \(3^{2^{|I|}-2}\) distinct tables for \(|I|\ge1\).

## Uniform families have a second exact boundary

**Theorem 4.** Fix finite binary and Baire track sets \(K,N\). For a uniformly effectively closed family \(R_e\), put \(H(e,S)\) if \((R_e)_S\) is topologically nonclosed. The tables obtainable this way are precisely the lightface \(\Sigma^1_2\) predicates on \((e,S)\) satisfying the two closed endpoints and upward propagation along \(K\) for each \(e\). The construction gives a uniform computable joint point. This theorem classifies variation **over a discrete input index**. Its positive entries need only be nonclosed.

For the upper bound, nonclosedness says there is a visible record \(x\) outside the image which is approached by a sequence of projected joint solutions. Code \(x\) and the sequence of full solutions into one real. Excluding any joint solution with visible part \(x\) takes one universal real quantifier. All remaining tests are arithmetic. This gives \(\Sigma^1_2\).

Conversely take any such predicate. Uniformly in \(e,A\), the analytic normal form gives an analytic \(E_{e,A}\subseteq C\) with
\[
H(e,A)\quad\Longleftrightarrow\quad E_{e,A}\ne C .
\]
Indeed write \(H(e,A)\) as \(\exists x\in C\,\forall y\, Q(e,A,x,y)\) with \(Q\) arithmetic and take \(E=\{x\mid \exists y\,\neg Q(e,A,x,y)\}\). Make its projection dense by using
\[
D=(C\times(C\setminus\{0^\infty\}))\ \cup\ (E\times\{0^\infty\}).
\]
This is uniformly effective analytic. It is full when \(E=C\) and dense proper otherwise. Recode the two binary streams as one. Take a uniformly effectively closed presentation of \(D\) with a Baire witness. On a leading bit zero accept every tail and every witness, and on a leading bit one use the presentation of \(D\). The resulting closed test has a computable \(g_*\) accepted with every witness. Its projection is full exactly in the negative case and nonclosed exactly in the positive case.

Use this test for every nonempty \(A\) omitting a Baire track, with certificate copies on \(N\setminus A\). All other \(A\) are necessarily negative. The factor is nonclosed exactly on its interval \([A,A\cup K]\) when \(H(e,A)\) holds, and has closed projections everywhere otherwise. Every factor has a uniform point. The finite product is closed at a given mask if all projected factors are closed, and is nonclosed if any factor is nonclosed, by intersecting with the continuous section that fixes the other factors. The union of positive intervals is exactly the prescribed table. No decision about \(H(e,A)\) enters the construction.

Already on two Baire tracks, determining which indices have a nonclosed first projection is \(\Sigma^1_2\)-complete for a fixed uniform family, while the other three masks always have closed projections. Take a universal \(\Sigma^1_2\) set of integers as the predicate at that one mask. This is a different decision problem from checking membership of an infinite record in one fixed projection.

## Transfer to the Manin and Lens slices

The finite-dimensional Manin observation spectrum varies the dimension of the input pair and the marking. It realizes prescribed first distinguishing dimensions on a single target. The published exact-branch-space construction varies the marked start of a fixed periodic system and recovers a full path, including its track readouts. These results supply different ingredients: dimension can select which extension tests are available, and the exact coding can carry joint witnesses into another problem. The classification above varies the observed coordinates of a fixed marked witness problem. [Finite-dimensional observation spectrum](https://github.com/Dugongue/MathProofs/tree/dc8e1e33e5c586161add2f9f1989eeb8c5105dff/ManinObservationSpectrum) · [Phase-diagram laws](https://github.com/Dugongue/MathProofs/tree/dc8e1e33e5c586161add2f9f1989eeb8c5105dff/ComplexityPhaseDiagrams)

**Corollary 5 (geometric readouts).** Each diagram of Theorem 1, and each indexed family of Theorem 4, occurs on decoded readouts of the fixed periodic rank-three integral matrix pattern and the marked group-homomorphism model of the exact-branch-space theorem. Relative sphere-extension classes carry the same topological diagrams. Encode the finite tracks as one effectively closed subset of Baire space, uniformly in the input. Integer tags occupy a single digit, and binary subtracks have the closed restriction to digits at most one. The project realization identifies a joint solution with the encoded branch. Compose each coordinate projection with the decoding map. All masks now read the corresponding coordinates of the very same object. For the first two models the published identifications are computable homeomorphisms. For the sphere model the published statement concerns the quotient topology on relative classes. The observations here are infinite decoded streams. A bound on how many raw matrix entries or finite cells one observes would require a different argument. [Exact branch spaces](https://github.com/Dugongue/MathProofs/blob/dc8e1e33e5c586161add2f9f1989eeb8c5105dff/ManinLensExactBranchSpaces/ExactBranchSpaces.md) · [Geometric realizations](https://github.com/Dugongue/MathProofs/blob/dc8e1e33e5c586161add2f9f1989eeb8c5105dff/ManinLensExactBranchSpaces/GeometricRealizations.md)

**Corollary 6 (gating by a finite extension instance).** Fix a computably enumerable marked extension slice from the finite-dimensional observation theorem. Take a finite list of its instances, one per desired factor in Theorem 1. There is a uniform computable transformation to one joint relation whose threshold sets are the unions of the corresponding intervals for precisely those instances admitting extensions, counting a successful IF interval at both thresholds. In particular, on a c.e.-complete slice the index question whether a designated readout reaches phase 2 is c.e.-complete for the family obtained using just that factor. A computable joint solution exists for every input.

For the construction, put an extra binary header on every track of a factor and allow arbitrary payloads when all headers are zero. Impose the closed disjunction “all headers are identically zero” or “all headers equal the permitted first-acceptance header and the payload satisfies the factor.” To enumerate the complement reject malformed or unequal headers. The active header is \(0^t10^\infty\). Once a delimiter first appears at \(t\), simulate exactly \(t\) steps (with the indexing convention starting at step zero), reject unless first acceptance was at \(t\), and enumerate failures of the original closed test. With valid all-zero headers every payload is allowed. Thus the baseline is closed and always supplies a computable solution. For a fixed instance at most one active header is possible. At every nonempty observed mask the baseline projection is closed and the active component, when present, is isolated by a clopen finite-header test. The union has exactly the active component's phase, taking label 0 when inactive. Independent products preserve the threshold unions as in Theorem 1. For a successful IF factor its nonclosed and non-\(F_\sigma\) masks coincide with its exceptional interval. This proof uses only the semidecision procedure on the specified finite Manin slice. [Marked extension complexity](https://github.com/Dugongue/MathProofs/blob/dc8e1e33e5c586161add2f9f1989eeb8c5105dff/ManinObservationSpectrum/ManinObservationSpectrum.lean)

**Corollary 7 (a phase table invisible on all proper determinant views).** Work over a finite field with at least three elements, fix distinct nonzero scalars \(a,b\), and use a one-by-one-by-one tensor with source scalar 1. Its transporter with determinant triple \(d\in(F^\times)^3\) has target \(\chi(d)=d_1d_2d_3\). Couple this finite problem to the joint witness relation \(R\) by allowing target \(a\) on every record and target \(b\) on exactly the records in \(R\). This is one effectively closed relation on the triple and the tracks. It is a coupled problem with two allowed targets.

Retain any proper subset of the three determinants and any mask of the witness tracks. The observed relation is the entire ambient product: complete the missing determinant to give target \(a\), and fill the unobserved tracks arbitrarily. Hence **all proper determinant views agree exactly for every choice of \(R\)**, even with all witness tracks visible. With the full determinant triple retained, the visible relation is the disjoint union of the clopen \(a\) fiber times the entire track space and the \(b\) fiber times \(R_S\). It has exactly the phase of \(R_S\). Observing the single mixed character \(\chi\) also recovers this phase. Pulling back a point of the \(b\) fiber gives the lower bound, and finite clopen decomposition gives the upper bound. Thus every diagram allowed by Theorem 1, including a maximal analytic phase, can be hidden from every proper determinant-coordinate view at once. The same argument applies to Theorem 4 with the same readouts for every input index. The determinant calculation is elementary and uses the one-dimensional tensor convention with the direct action in all modes. [Project determinant characters](https://github.com/Dugongue/MathProofs/tree/dc8e1e33e5c586161add2f9f1989eeb8c5105dff/TISLCharacterObservations)

## Holding the solution space itself fixed

**Theorem 8 (same joint space, different diagrams).** For a fixed list of track types, all of Theorem 1's tables have realizations in which the joint solution space is computably homeomorphic to the full ambient product. In particular, if at least one Baire track is available, one fixed copy of Baire space supports every admissible diagram through different computable track maps. The joint map is a computable homeomorphism onto an effectively closed image. Requiring this last property makes simultaneous reconstruction of the entire witness part of the conclusion.

Here is an explicit parametrization. Choose one share in each factor and solve for it from the sum and the other shares. The other shares are free binary streams. For the FIN factor, the admissible pairs \((m,g)\) are indexed by the integer \(m\) and a binary word of length \(m\). These pairs form a computably discrete space isomorphic to \(\mathbb N\), by putting words in length order. For the IF factor, freely choose a path \(w\) and one binary stream. Set the flags on its prefixes to one, and in a fixed enumeration put the free bits on all finite strings off the path. Prefix membership is decidable relative to \(w\), and infinitely many strings are off the path. Reading the bits back is a computable inverse. Repeating the same certificate on several tracks adds no joint degree of freedom. Hence the joint solution space before unused fields is a finite product of copies of \(C,\mathbb N,B\).

Add one free field of its original type on each track. This multiplies each visible set by a full space with a computable base point, preserving its phase in both directions. Pack the fields coordinatewise as in Theorem 1. If there is a Baire axis, a free \(B\) absorbs every finite product of \(C,\mathbb N,B\) by the explicit interleavings. If there are integer-tag axes but no Baire axis, only FIN factors were installed, and a free \(\mathbb N\times C\) absorbs all remaining binary streams and finite tuples of integers. In the all-binary case all labels are zero and the full product works. The empty list is a singleton. This proves the assertion in every case.

There is also a sharp minimum for the joint witness space across all representations with the given table. A closed-only table has a point realization. If the largest label is 1, the joint space can be \(\mathbb N\times C\), and no compact joint space suffices. If it is 2, the joint space can be \(B\), and no \(\sigma\)-compact joint space suffices. For label 1 keep the FIN factors and one spare binary field, fixing unused coordinates to constants, even on available Baire axes. Finite tuples of bits, streams and discrete tags embed as computably closed subspaces in the allotted coordinates. At least one FIN factor supplies a free discrete parameter, so the joint product is of the asserted type. For label 2 apply the preceding parametrization. The lower bounds follow because continuous images of compact sets in Hausdorff spaces are closed, and images of countable unions of compact sets are \(F_\sigma\).

In particular, take the **single fixed affine rule** that allows every consecutive pair of integers, and fix its initial state. Its forward trajectory space is computably homeomorphic to \(B\). On any board with a Baire axis, Theorem 8 gives computable readouts of these same trajectories with any admissible table and with computable recovery from all readouts together. The published one-rule classification concerns the trajectory space in state coordinates. A collection of readout maps has extra mathematical structure, even when the joint readout is lossless. The encoded systems of Corollary 5 instead keep the project decoder and vary the mark. [One-relation trajectories and exact readouts](https://github.com/Dugongue/MathProofs/blob/dc8e1e33e5c586161add2f9f1989eeb8c5105dff/ManinLensExactBranchSpaces/ExactBranchSpaces.md)

The written proofs establish the classification, its uniform version and the readout transfers, the latter using the cited project theorems at their stated level of verification. Lean verifies the exact additive projection formula, the compact projection and integer-certificate lemmas, the order-theoretic completion criterion, and the two-target projection identity. Priority for the simultaneous classification has not been established.
-/

namespace ObservationFaces

theorem complete_partial_spectrum {ι : Type*} (K : Set ι) (hard good : Set (Set ι)) :
    (∃ H : Set (Set ι), hard ⊆ H ∧ Disjoint H good ∧
      ∀ ⦃s t : Set ι⦄, s ∈ H → s ⊆ t → t ⊆ s ∪ K → t ∈ H) ↔
    ∀ ⦃s t : Set ι⦄, s ∈ hard → t ∈ good → s ⊆ t → ¬ t ⊆ s ∪ K := by
  constructor
  · rintro ⟨H, hHard, hGood, hUp⟩ s t hs ht hst htk
    exact Set.disjoint_left.mp hGood (hUp (hHard hs) hst htk) ht
  · intro h
    let H : Set (Set ι) := {t | ∃ s ∈ hard, s ⊆ t ∧ t ⊆ s ∪ K}
    refine ⟨H, ?_, ?_, ?_⟩
    · intro s hs
      exact ⟨s, hs, Set.Subset.rfl, Set.subset_union_left⟩
    · apply Set.disjoint_left.mpr
      rintro t ⟨s, hs, hst, htk⟩ ht
      exact h hs ht hst htk
    · rintro s t ⟨a, ha, has, hsk⟩ hst htk
      refine ⟨a, ha, has.trans hst, ?_⟩
      intro i hi
      rcases htk hi with his | hik
      · exact hsk his
      · exact Or.inr hik

/-- A compact forgotten factor preserves closedness of the observed relation. -/
theorem compact_forgetting {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace Y] {R : Set (X × Y)} (h : IsClosed R) :
    IsClosed (Prod.fst '' R) :=
  isClosedMap_fst_of_compactSpace R h

/-- Exact projection after retaining some additive shares and some copies of one witness. -/
theorem project_shared_certificate {I J G W : Type*} [Fintype I] [AddCommGroup G]
    (R : G → W → Prop) (s : Set I) (t : Set J) (x : I → G) (y : J → W) :
    (∃ (u : I → G) (w : W), (∀ i ∈ s, u i = x i) ∧
      (∀ j ∈ t, w = y j) ∧ R (∑ i, u i) w) ↔
    ∃ w : W, (∀ j ∈ t, w = y j) ∧
      (s = Set.univ → R (∑ i, x i) w) ∧ ∃ g, R g w := by
  classical
  constructor
  · rintro ⟨u, w, hu, hy, hr⟩
    refine ⟨w, hy, ?_, ∑ i, u i, hr⟩
    intro hs
    have eq : u = x := funext (fun i => hu i (hs ▸ Set.mem_univ i))
    simpa [eq] using hr
  · rintro ⟨w, hy, hfull, g, hg⟩
    by_cases hs : s = Set.univ
    · exact ⟨x, w, fun _ _ => rfl, hy, hfull hs⟩
    · obtain ⟨k, hk⟩ := (Set.ne_univ_iff_exists_notMem s).mp hs
      let u (i : I) := x i + (if i = k then g - ∑ j, x j else 0)
      refine ⟨u, w, ?_, hy, ?_⟩
      · intro i hi
        have hik : i ≠ k := fun e => hk (e ▸ hi)
        simp [u, hik]
      · have total : ∑ i, u i = g := by
          simp only [u, Finset.sum_add_distrib]
          rw [Fintype.sum_ite_eq' k (fun _ => g - ∑ j, x j)]
          rw [add_comm, sub_add_cancel]
        simpa [total] using hg


/-- An integer certificate and a compact remainder give a countable union of closed observations. -/
theorem integer_certificate {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace Y] (R : ℕ → Set (X × Y)) (hc : ∀ n, IsClosed (R n)) :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧
      {x | ∃ n y, (x, y) ∈ R n} = ⋃ n, F n := by
  refine ⟨fun n => Prod.fst '' R n, fun n => compact_forgetting (hc n), ?_⟩
  ext x
  simp only [Set.mem_ofPred_eq, Set.mem_iUnion, Set.mem_image]
  constructor
  · rintro ⟨n, y, h⟩
    exact ⟨n, (x, y), h, rfl⟩
  · rintro ⟨n, ⟨a, b⟩, h, rfl⟩
    exact ⟨n, b, h⟩
/-- A proper collection of shares cannot distinguish a free target from a gated target. -/
theorem two_target_projection {I G : Type*} [Fintype I] [AddCommGroup G]
    (s : Set I) (x : I → G) (a b : G) (q : Prop) :
    (∃ u : I → G, (∀ i ∈ s, u i = x i) ∧
      ((∑ i, u i) = a ∨ (∑ i, u i) = b ∧ q)) ↔
    (s = Set.univ → ((∑ i, x i) = a ∨ (∑ i, x i) = b ∧ q)) := by
  let R (g : G) (_ : Unit) := g = a ∨ g = b ∧ q
  have h := project_shared_certificate R s (∅ : Set Unit) x (fun _ => ())
  constructor
  · rintro ⟨u, hu, hg⟩
    obtain ⟨_, _, hall, _⟩ := h.mp ⟨u, (), hu, by simp, hg⟩
    exact hall
  · intro hall
    obtain ⟨u, _, hu, _, hg⟩ := h.mpr ⟨(), by simp, hall, a, Or.inl rfl⟩
    exact ⟨u, hu, hg⟩

end ObservationFaces
