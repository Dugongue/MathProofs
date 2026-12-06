# The determinant phase diagram of tensor isomorphism

For a finite field \(F=\mathbb F_q\), let \(G\) be the product of the three general linear groups of a tensor format and let \(D=(F^\times)^3\). For tensors \(A,B\) and \(d\in D\), the common question is whether there is a transporter \(g:A\to B\) with \(\det g=d\). Ordinary TI asks only whether the transporter set is nonempty. Special-linear TI asks for \(d=1\).

The Lens distinguishes a restriction of the objects, a change in the observation, and a change of computational model. A **source slice** restricts the source tensors, keeping the transporter question and allowing arbitrary targets. A **character projection** keeps the same tensors and forgets part of the determinant requirement. An **enriched slice** supplies a witness, frame, or compatible auxiliary structure; forgetting it gives a map to the source space, and an algorithm on the enriched inputs alone does not supply that data from raw tensors. Changing the field or the endpoint ring gives a comparison between distinct sheets. Only an answer-preserving reduction produces an implication between their computational phases. [The Lens phase-diagram framework](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/ComplexityPhaseDiagrams) · [Tensor examples](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/PhaseDiagramsOfTensorProblems)

This distinction gives a common space for the restricted results. Their domains, observations and resource bounds are part of the data. A fixed-gadget lower bound belongs to the compiler-model axis, and a conditional complexity result belongs to the sheet with that assumption. Neither supplies a hardness result for unrestricted special-linear TI. [Published Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5)

## Exact reconstruction from determinant projections

Write \(\Delta_A=\det(\operatorname{Aut}_G(A))\). If ordinary transport exists, the attainable determinant triples form one coset \(C=c\Delta_A\). This follows by composing a fixed transporter on the right with source automorphisms. Put \(V=\Delta_A^\perp\) in the finite character group \(\widehat D=\operatorname{Hom}(D,F^\times)\). These are precisely the characters that have constant values on \(C\). Their values are the relative, rather than absolute, orientation data.

For a subgroup \(H_i\le\widehat D\), its projected test asks whether there exists a transporter agreeing with \(d\) on every character in \(H_i\). Denote this test by \(R_{H_i}\). The source, target and prescribed triple are shared, but the witnesses for different tests may differ. Define
\[
 W=\sum_i(H_i\cap V).
\]
Then the set of triples passing every projected test is exactly
\[
 \widehat C= cW^\perp.
\]
Consequently the projections recover the full determinant coset precisely when \(W=V\). In general the excess factor in the number of admitted triples is exactly
\[
 \frac{|\widehat C|}{|C|}=[V:W].
\]

Proof. A triple passes projected test \(i\) exactly when it is in \(c\Delta_A H_i^\perp\). The annihilator of \(\Delta_A H_i^\perp\) is \(V\cap H_i\). Annihilation exchanges products and intersections; equivalently this follows by decomposing the finite abelian groups into their cyclic primary parts with the standard perfect pairing. Hence the intersection of these cosets has the displayed annihilator. Counting via the perfect pairing proves the excess formula. If the ordinary transporter set is empty, all the nonempty-list tests reject. Include ordinary TI as a guard whenever the list may be empty. [Earlier determinant-coset character criterion](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/TISLCharacterObservations)

This gives an integer deficiency in each prime direction, \(v_\ell([V:W])\). It is zero in all directions exactly when gluing preserves the answer. The formula uses \(\sum_i(H_i\cap V)\), since projected feasibility uses independent witnesses. When every \(H_i\le V\), the same observations can use different witnesses harmlessly: every transporter already agrees on each such character. If all relevant characters are tested individually, every element of \(V\) is included, recovering the familiar full-character criterion.

## Combining a reading with a certificate of coverage

Assume we have a polynomial family of exact projected decision tests. A correction certificate \(K\le\Delta_A\) gives the computable upper bound \(V\le K^\perp\). Therefore a verified generator list for \(W\) whose span contains \(K^\perp\) certifies that the existing tests, conjoined, decide full prescribed-determinant TI. There is a second independent certificate: the number \(s_A\) of special-linear orbits within the ordinary orbit is \(|V|\). If one result computes that number and another recovers generators of \(W\) with \(|W|=s_A\), their combination also decides full prescribed-determinant TI. This certificate uses the orbit count without needing a construction of any particular ordinary transporter.

Whenever the field is fixed, the groups and tuples have bounded size. The effective group \(H_i\cap V\) itself is observable by applying the projected test to \((A,A)\) for every \(d\in D\) and annihilating its acceptance subgroup. Hence one obtains an explicit polynomial-time Turing reduction, with ordinary TI as oracle, on any source class with a polynomial schedule of compiled tests and either coverage certificate. Without an oracle, the same applies if all the projected tests are in deterministic polynomial time. A deterministic many-one conclusion requires the schedule and a valid coverage guarantee without asking those oracle queries; in that case the ordinary TI guard and compiled leaves are a positive conjunction and the existing conjunction construction supplies one instance. If a proposed complete schedule merely returns certified subgroups, its final positive conjunction still imposes all required determinants by the coverage equation. [Existing tensor conjunction construction](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/TensorDeterminantConjunction)

The coverage requirement can be certified separately at each prime. If a complete family of projections is given, some subfamily of at most \(3\omega(q-1)\) projections is already complete, where \(\omega\) counts distinct prime divisors. Indeed each primary part of \(V\) is a subgroup of a product of three cyclic prime-power groups and needs at most three generators. Choose at most three elements from the projected primary subgroups whose images span \(V_\ell/\ell V_\ell\). They generate \(V_\ell\), since a finite \(\ell\)-group quotient that equals its own \(\ell\)-multiple is zero. Each chosen element comes from one projection. With explicit exponent generators the entire span and the upper-bound comparison can be computed by integer normal form. A factorization-free greedy selection keeps a projection only when it grows the span, and uses at most \(\log_2|V|\le3\log_2(q-1)\) projections. These bounds apply once coverage is available and do not assume any universal source chart.

## The arithmetic shape of the scalar-correction slice

Suppose each of the three dimensions \(n_i\) is coprime to \(q-1\). Write \(a_i=n_i^{-1}\pmod{q-1}\). For every tensor of this format, scalar maps with product one realize exactly the kernel of
\[
 \chi(d_1,d_2,d_3)=d_1^{a_1}d_2^{a_2}d_3^{a_3}.
\]
Indeed the determinant of the scalar map \(s_i I\) is \(s_i^{n_i}\), and the powers have inverses. The kernel projects onto every proper subset of the three coordinates, because all three exponents are units. Hence every attainable coset projects surjectively even onto **each pair of coordinates**. On a concise source the whole relative determinant obstruction lies in the one cyclic line generated by \(\chi\); if \(\Delta_A\ne D\), the exact obstruction is intrinsically three-way in ordinary determinant coordinates. A nonzero scalar tensor gives the simplest example, where \(\Delta_A=\ker\chi\).

If one mode is deficient, scaling one complement direction fixes the source and supplies every determinant independently in that coordinate. The scalar kernel plus this line generates all of \(D\). On this parameter slice prescribed-determinant TI and ordinary TI therefore have exactly the same yes pairs, with an explicit correction of any supplied witness. On arbitrary dimensions there is a uniform upper bound on the character group \(V\): take the annihilator of the scalar-image subgroup and the free determinant axes of all deficient modes. It is obtained by a three-row modular calculation. This recovers the effect of the old padding result at the level of the entire determinant coset. [Earlier determinant power conditions](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/TensorDeterminantPowers)

The three-way example is stronger than a comparison of two ordinary orbit answers. For a nonzero scalar tensor and its rescaling, the independent one-coordinate and two-coordinate tests always accept any requested projections, yet the joint answer can differ after changing the rescaling. Thus filling the missing information by reading all proper projections is impossible even when every projected algorithm is exact. The mixed character supplies the missing equation.

## Translating the project record into the diagram

| Proof family | Slice and observation | Exact phase information |
|---|---|---|
| Support and zero-padding, centroid and adjoint corrections, scalar tests | Ambient support restrictions and certified subgroups of \(\Delta_A\) | Shrink the possible obstruction \(V\). Padding all three modes kills the obstruction while preserving ordinary TI. |
| Two-slice and bounded-median cases, weighted Jordan pencils | Format and strict module type | Full determinant tests on the stated source families. Decision and construction bounds stay distinct. |
| Rank-divisor pencils and incidence frames | Intrinsic factor spans, block decompositions, or support relations | Full decision under the respective coverage conditions. A rank-divisor flag or incidence character by itself can expose only one part of the orientation data. |
| Transpose and multiplicity cancellation | A constrained matrix-mode pair and a short residual tuple | Gives selected ratio characters. To enforce two ratios on one witness, use the shared-label tensor-system proof, or certify coverage by the projected-coset formula. |
| Étale and truncated multiplication isotopes, square-zero additions | Structure of the centroid and radical | Oracle-free decision for the recognized classes, plus the orbit count \(|V|\). This supplies a numerical certificate for the same character space the other charts probe. |
| Rank 3 orthogonal and unitary recognition | Change the acting group; then restrict the source on that sheet | Exact decision on every accepted source against every target. A finite-field ordinary GL conclusion needs its own transfer. |
| Signed flips, primary amplification, extension fields and descent | Operations between character or field sheets | A phase implication is available for every explicitly reflected operation. The extension-degree direction is a divisibility order, not an order by ordinary numerical size. |
| Supplied-marker, fixed-ring and classical-group encodings, finite experiments and marker lower bounds | Enriched instances, different endpoints, or bounded compiler models | The result transfers with its original data, arithmetic and resource hypotheses. |

The table groups proof mechanisms from the September dossier, the later public atlas and the December crossover files. Individual archival claims retain their original verification status. [TI project dossier](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/TISLSynthesis) · [Public synthesis](https://github.com/Dugongue/MathProofs/tree/7ef213a28175aee57c1147319ccfd0c400e19c53/TISLSynthesis)

Under restriction of inputs, or any verified answer-preserving map, the usual Lens monotonicity applies. On a source stratum with known \(V\), the observation lattice inside \(V\) is particularly rigid: adding points in the character directions means taking their generated subgroup, and the extra acceptance count is exactly the index above. Across source strata, \(V\), effectivity and coverage can all change. The subgroup law is a coordinate description of the determinant question. It describes one mathematical layer of the complexity diagram and provides a sufficient reduction rule whenever its tests have the advertised encoded bounds.

## Actual connections between slices

- The growing characteristic-two family in [Gluing determinant characters](CharacterGluing.md) has an order-three observation recovered from its coefficients and an order-five observation recovered from its incidence data. Each method alone misses a genuine ordinary-YES pair with the wrong prescribed determinant. On the intersection the two observed groups generate the full relative character group, so the resulting comparison uses one ordinary TI instance.
- [Finite-field extension comparisons](ArithmeticSlices.md) give an exact period across extension degrees even for a disconnected ordinary stabilizer and a target without an ordinary transporter over the base field. On a stratum with bounded period, the degree sheet factors through a finite divisor diagram. With a rational ordinary witness, certified primary degree tests combine with shared-label amplification to give answer-preserving comparison maps between sheets.
- [Specialization and padding](AlgebraicSlices.md) prove a sharp change on the directed arrows themselves. On the étale-to-truncated multiplication families there is polynomial-time endpoint equality, and deciding rational or Laurent degeneration is NP-complete. With no padding, an étale source reaches exactly its original SL orbit, even against arbitrary raw targets. One unused coordinate already admits exactly the GL specialization relation for the stated multiplication targets. Thus a change of one support parameter can change the computational behavior of the transitions while the complexity of endpoint equality stays fixed.

## Lean proof of affine-coset gluing

```lean
import Mathlib.Algebra.Group.Subgroup.Lattice
import Mathlib.Tactic.Abel

namespace ProjectedCosets

/-- A projected affine coset is the translate of the sum of the
    original subgroup and the kernel of the observation. -/
theorem projected_mem_iff {G : Type*} [AddCommGroup G]
    (H K : AddSubgroup G) (c d : G) :
    (∃ h ∈ H, d - (c + h) ∈ K) ↔ d - c ∈ H ⊔ K := by
  rw [AddSubgroup.mem_sup]
  constructor
  · rintro ⟨h, hh, hk⟩
    exact ⟨h, hh, d - (c + h), hk, by abel⟩
  · rintro ⟨h, hh, k, hk, heq⟩
    refine ⟨h, hh, ?_⟩
    have hdk : d - (c + h) = k := by
      calc
        d - (c + h) = (d - c) - h := by abel
        _ = k := by rw [← heq]; abel
    rwa [hdk]

/-- The intersection of projected translates is itself a translate.
    The witnesses for the projections need not be the same. -/
theorem all_projections_iff {G ι : Type*} [AddCommGroup G]
    (H : AddSubgroup G) (K : ι → AddSubgroup G) (c d : G) :
    (∀ i, ∃ h ∈ H, d - (c + h) ∈ K i) ↔ d - c ∈ ⨅ i, H ⊔ K i := by
  simp only [projected_mem_iff, AddSubgroup.mem_iInf]

end ProjectedCosets
```
