# How the packages fit together

This index contains no new proofs. Below, each cross-package claim of the README is traced to the package and the statement that proves it.

## 1. GI versus GpI-Table

Let f map graphs to Cayley-table groups.

- If f is a polynomial-time Karp reduction and GpI-Table ∈ P (Qiao–Zhang, Theorem 1.1, claimed), then GI ∈ P. This is QiaoZhangTransporterConsequences, Proposition 1.
- If f is a kernel map (X ≅ Y ⟺ f(X) ≅ f(Y)), its output order is 2^{Ω(n^{2/3})} on n-vertex graphs. This is IsomorphismReflectingMapsToCayleyGroups, the counting barrier: groups of order N number at most N^{O(log² N)} (unconditionally for solvable groups; Pyber in general), while n-vertex graphs have 2^{Θ(n²)} types. No computability assumption is needed.
- If f comes with injective homomorphisms Aut(X) → Aut(f(X)), its output order is 2^{Ω(√(n log n))} unconditionally and 2^{Ω(n)} with the classification. This is FaithfulGraphToGroupReductionsAreExponential, Theorem 3.2: the padded inputs X ⊔ K_m carry A_m, and Theorem 2.5 bounds the order of any group on which A_m acts faithfully.

The second and third statements are independent. The second needs no faithfulness. The third gives a larger exponent and does not need isomorphism reflection.

## 2. The one-mode line over Q, Z and F_q

TensorRestrictionDecidabilityLadder sorts the patterns P ∈ {G, M}³:
- GGG: decidable over Q and Z (prior art);
- GGM: Σ⁰₁-complete over Q and Z, NP-complete over F_q (its Theorem on matrix-space containment, from quadratic systems);
- MMM: Σ⁰₁-complete (Shitov).

RationalNilpotentEpimorphismUndecidable turns GGM on alternating spaces, through rank doubling, into the epimorphism criterion for class-2 Lie algebras. The embedding problem is the alternating one-invertible-mode pattern, so it is open together with SPAN-R1.

## 3. TI-completeness from the bilinear side

- BilinearSystemInstanceEquivalence (earlier) together with PinnedSystemEquivalenceIsTensorIsomorphism, Theorem 1, give: bilinear systems with p right-hand-side columns, p in the input, are 3-TI-complete.
- RelabellingIsomorphismOfDiophantineInstances classifies the same instances under smaller groups (S, Mon) and places them between GI, code equivalence and TI.
- QiaoZhangTransporterConsequences, Proposition 7, gives every one of these problems a q^{O(n)} algorithm, modulo Qiao–Zhang Theorem 8.1.

## 4. Consistency checks between packages

- The lex-leader NP-completeness (TensorLexLeaderNPComplete, earlier; Theorem 4.1 of RelabellingIsomorphismOfDiophantineInstances) is consistent with q^{O(n)} isomorphism: its hard instances come from minimum distance of codes, which brute force solves in time exponential in the length.
- GGM is NP-complete over F_q while GGG is not NP-hard unless PH = Σ₂ᵖ. The step is consistent with QZ: QZ handles GGG only.
- No package claims GI ≤ GpI-Table, GI ∈ P, or TI_SL ≤ TI.
