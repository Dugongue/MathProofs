# Problem classes over a common domain

**Status:** written proofs, not independently audited. No Lean formalization. Theorems 1 and 2 are classical arguments (Artin's independence of characters, Lovász's homomorphism vectors, the component interpolation of Dyer and Greenhill) stated in one general form. The instances for finite homotopy types and the change-of-domain statement for free loops are the new content.

The aim is to make one sentence precise: *when computational problems are treated as mathematical objects, two problems sharing a domain are instances of one class, and they differ only in a set of quantifiable variables.*

## 1. The setting

A **counting class** consists of

- a commutative monoid of probes (𝒟, ⊕, ∅), the common domain of all the problems;
- a set 𝒯 of targets, taken up to isomorphism;
- a function h : 𝒟 × 𝒯 → ℝ≥0 with h(∅,A) = 1 and h(X ⊕ X′, A) = h(X,A) h(X′,A);
- separation: if A ≠ B then h(X,A) ≠ h(X,B) for some probe X.

The problem attached to a target A is P_A : X ↦ h(X,A). All problems of the class have the same inputs. Examples, with ⊕ the disjoint union:

| Probes and targets | h | Separation |
|---|---|---|
| finite graphs or relational structures | number of homomorphisms | [Lovász](https://doi.org/10.1007/BF02280291) |
| finite groups, probes finitely presented groups under free product | number of homomorphisms | Lovász's argument |
| finite CW complexes into π-finite spaces | homotopy cardinality of the mapping space | weighted reconstruction ([HomotopyBinding](../HomotopyBindingLaws/HomotopyBinding.lean); compare [Reutter–Schommer-Pries](https://arxiv.org/abs/2206.10031)) |

## 2. The class is a set of points; the variables are its coordinates

**Theorem 1.** Each P_A is a character of the probe monoid, distinct targets give distinct characters, and the family {P_A} is linearly independent in ℝ^𝒟.

Proof. Take a shortest nontrivial relation Σ c_i P_{A_i} = 0 and a probe X with P_{A_1}(X) ≠ P_{A_2}(X). Evaluating at X ⊕ Z and subtracting P_{A_1}(X) times the relation at Z gives a shorter nontrivial relation.

So a problem of the class *is* the point (h(X,A))_X of ℝ^𝒟. The coordinates h(X,·) are the quantifiable variables of the sentence: two problems of the class are the same problem exactly when all coordinates agree, and any finite family is told apart by finitely many of them.

**Evaluation and comparison.** Two tasks are attached to a class. *Evaluation* fixes A and computes P_A(X). *Comparison* takes two targets and asks whether P_A = P_B. By separation, comparison is the isomorphism problem of the targets. This is why two different kinds of tiers appear around one class: P, NP-complete, #P-complete and undecidable tiers classify evaluation as the variables move, while graph-isomorphism-complete and tensor-isomorphism-complete tiers are the complexity of comparison, that is, of deciding whether the variables are equal.

## 3. Mixtures decompose

**Theorem 2 (separation).** Let A_1,…,A_N be distinct targets and c_i ≠ 0. There are finitely many probes F_1,…,F_m and rational coefficients λ_{i,k} such that for every probe X

  c_i P_{A_i}(X) = Σ_k λ_{i,k} Q(X ⊕ k_1F_1 ⊕ … ⊕ k_mF_m),  Q = Σ_i c_i P_{A_i},

the sum over exponent vectors k of total degree below N. Hence Q and the tuple (P_{A_1},…,P_{A_N}) are equivalent under reductions that keep the domain, make a constant number of queries and add a constant to the input size. In particular Q is polynomial-time computable exactly when every constituent is, and Q is as hard as its hardest constituent.

Proof. Choose for each pair i ≠ j a probe on which A_i and A_j differ, giving F_1,…,F_m. The points a_i = (h(F_1,A_i),…,h(F_m,A_i)) of ℝ^m are distinct. For each i there is a polynomial ℓ_i of degree at most N − 1 with ℓ_i(a_j) = δ_ij: multiply, over j ≠ i, a linear form in one coordinate separating a_i from a_j. Write ℓ_i = Σ_k λ_{i,k} x^k. Since Q(X ⊕ kF) = Σ_j c_j P_{A_j}(X) a_j^k, the stated combination equals c_i P_{A_i}(X). Zero values of h cause no difficulty.

**The observer matters.** The proof divides by differences of coordinates. For an exact observer this is harmless. For an observer that reads only residues modulo M it fails when those differences are not units, and independence itself can fail: replacing every vertex of a graph H by m twins multiplies the number of homomorphisms from G by m^{|V(G)|}, which vanishes modulo every prime dividing m. So "the class is a set of independent points" is a statement about the exact observer, and a modular observer can identify problems that are different.

**Theorem 3 (connected probes).** Suppose there are pointed connected probes with a wedge ∨ and connected targets T with h(pt,T) > 0 and h(X ∨ X′, T) = h(X,T) h(X′,T) / h(pt,T). Let T_1,…,T_N be connected targets and m_i > 0. On connected probes, an oracle for S = Σ m_i P_{T_i} computes every P_{T_i} with constantly many queries.

Proof. χ_T(X) = h(X,T)/h(pt,T) is a character for ∨, and S(X ∨ F) = Σ m_i h(pt,T_i) χ_{T_i}(X) χ_{T_i}(F). Group the targets by their character χ. The argument of Theorem 2 applied to the distinct characters returns w_J χ_J(X) for each group J, with w_J = Σ_{i∈J} m_i h(pt,T_i) > 0 a known constant. Then P_{T_i}(X) = h(pt,T_i) χ_J(X).

For graphs this is the reduction of a disconnected target to its components. For homotopy types the wedge law holds because Map(X ∨ X′, T) is the fibre product of the two mapping spaces over T.

**Corollary (ordinary against weighted counting).** Let Y be π-finite. For connected finite complexes X,

  |[X,Y]| = Σ_T h Map(X,T),

the sum over the components T of the free loop space LY. By Theorem 3, counting homotopy classes of maps into Y is equivalent, with constant overhead, to the family of weighted counting problems into the components of LY. Ordinary counting into Y is therefore not a new kind of problem: it is the mixture of the weighted problems attached to the loop components, and it is as hard as the hardest of them.

## 4. Changing the domain changes the variables by an adjoint operation

**Theorem 4.** Let L : 𝒟′ → 𝒟 preserve ⊕ and let R : 𝒯 → 𝒯′ satisfy h′(X′, RA) = h(LX′, A). Then P′_{RA} = P_A ∘ L. Restricting every problem of the class to the subdomain L(𝒟′) produces exactly the problems P′_{RA}, and two problems become equal after restriction if and only if RA = RB.

The proof is the displayed identity together with separation in the second class. The content is in the instances.

- **Products and exponentials.** L = − × W and R = Map(W,−). Asking only about inputs of the form X × W replaces the variable Y by Y^W. Nothing is lost exactly when Y ↦ Y^W is injective on the class.
- **Free loops.** For W = S¹ and finite homotopy types, restriction to inputs X × S¹ is ordinary counting, by h(LS) = |π₀S|. It loses nothing on finite unions of torsors under bundles of infinite loop spaces over finite classifying spaces, at every prime ([free-loop cancellation](../LensLoopCancellation/Proof.md)). Whether it loses nothing on all π-finite spaces is open.
- **Graphs.** For W = K₂ the restricted domain is the bipartite double covers, and the question is whether H^{K₂} determines H. This exponent cancellation problem is treated by [Hammack](https://www.people.vcu.edu/~rhammack/reprints/DMGT2021Exponent.pdf), who relates it to neighbourhood reconstruction.

So a subdomain is not a weaker version of the same question with the same variables. It is the full question for a different variable, obtained from the old one by the adjoint operation, and the loss of information is a cancellation problem.

## 5. An explicit set of variables

For a target Y = P_hG in the class of [free-loop cancellation](../LensLoopCancellation/Proof.md), the coordinates on tori are

  h Map(Tʲ,Y) = (1/|G|) Σ_{A ≤ G abelian} gen_j(A) · g_A(j − d(A)),

so on this subdomain the problem depends on Y only through finitely many integers: |G|, the numbers of surjections onto abelian subgroups, and the orders of the homotopy groups of the fixed-point spectra E^{hℤ^{d(A)}}. Two targets with the same values of these integers pose the same problem on all tori, and by tail uniqueness the values for j ≥ 1 already fix the value at j = 0.

## 6. What is and is not established

- Established (written): Theorems 1 to 4, the corollary, and the two remarks on observers and on evaluation against comparison.
- Classical: Theorems 1 and 2 for graphs and relational structures; Theorem 3 for graph components.
- Not established: any new evaluation dichotomy. The framework says how problems of one class relate to each other; it does not by itself locate the thresholds between tiers.
- Open: injectivity of Y ↦ LY on all π-finite spaces; a description of which subsets of coordinate space are the tractable problems of a class.
