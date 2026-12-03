# Phase diagrams in coordinates

**Status:** written proofs, not independently audited. No Lean formalization. The dichotomies used (Dyer–Greenhill, Bulatov–Grohe, Dyer–Richerby) are cited. Section 2 restates the Dyer–Greenhill criterion as one equation between two homomorphism counts; whether that restatement is in the literature has not been checked.

This note joins two descriptions of the same thing. [Complexity phase diagrams](../ComplexityPhaseDiagrams/README.md) place a family of problems in a parameter space ordered by restriction and prove that, in general, only order-theoretic laws hold there. [TractableRegions.md](TractableRegions.md) places the problems of a counting class in coordinate space, by their counts h(X,·) on probes, and shows that the tractable ones are where a family of linear inequalities D_X ≥ 0 is tight. Here the deficiencies D_X are read as order parameters, and the laws of the phase diagram are compared with what the coordinates give.

Notation as in [Proof.md](Proof.md) and TractableRegions.md. "Easy" means in FP and "hard" means #P-hard; in the classes considered there is nothing in between.

## 1. The deficiency is an order parameter

**Proposition 1.** In a relational counting class and in the class of finite homotopy types (over a base or not), the functions D_X on targets satisfy:

1. D_X ≥ 0 everywhere, and the easy phase is exactly the common zero set of the D_X.
2. *Sums.* If X is connected with both marks nonempty, then D_X(A ⊔ B) = D_X(A) + D_X(B).
3. *Products.* For relational targets, D_X(A × B) ≥ h(Θ₇X, B) · D_X(A), where Θ₇X is seven copies of X glued along both marks. For homotopy types the same holds with a positive constant depending on B and X.
4. *Exponentials.* D_X(A^W) = D_{X × W}(A), with marks S × W and T × W.

Proof. (1) is Theorems 5, 6, 8 to 14 of TractableRegions.md. (2): the gadgets Γ_{ijkl}(X) are connected, a map from a connected probe lands in one summand, and D_X is linear in the counts. (3): N^{A×B}_X is the Kronecker product, so D_X(A × B) is the sum over pairs of quadruples of xx′·zz′·ww′·(xx′yy′ − zz′ww′)². All terms are non-negative. Keep those with a′ = c′ = β and b′ = d′ = δ; there x′ = y′ = z′ = w′ = m = N^B(β,δ) and the term is m⁷ · xzw(xy − zw)². Summing over β, δ gives Σ m⁷ = h(Θ₇X, B). (4): products with W commute with the gluing that defines the gadgets, and h(Γ × W, A) = h(Γ, A^W).

So each D_X behaves like an order parameter in the sense used for phase diagrams: a non-negative quantity that vanishes on one phase and is positive on the other. It is additive over mixtures, it cannot be destroyed by multiplying with a second problem that admits the witness, and it is transported exactly under change of domain.

## 2. One equation decides the phase for graphs

**Theorem 1.** Let H be a finite undirected graph, loops allowed. Let P be the path with three edges and C₄ the four-cycle. Then

  hom(P, H) ≥ hom(C₄, H),

and counting homomorphisms into H is in FP if equality holds and #P-complete otherwise. The difference is the number of walks c – b – a – d in H whose ends are not adjacent.

Proof. Take X a single edge with its two ends marked, so N is the adjacency matrix A with entries 0 and 1. In D_X = Σ xzw(xy − zw)² a term is nonzero only if A_ab = A_ad = A_cb = 1, and then it equals 1 − A_cd. So D_X(H) counts the stated walks, and it equals Σ A_ab A_ad A_cb − Σ A_ab A_ad A_cb A_cd = hom(P,H) − hom(C₄,H). Vanishing means every component is complete bipartite or complete with all loops, which is the criterion of [Dyer and Greenhill](https://doi.org/10.1002/1098-2418(200010/12)17:3/4%3C260::AID-RSA5%3E3.0.CO;2-W).

Checks: for K₂ both counts are 2; for the star K₁,₂ both are 8; for the triangle 24 against 18; for the path with three edges the difference is 2.

This answers, for graph targets, the question of the phase-diagram programme whether a single formula decides the phase: two coordinates of the problem suffice, and the phase is read from whether they are equal.

## 3. The weighted dial: an algebraic boundary of positive codimension

Let the target be a symmetric n × n matrix A with non-negative real entries, the dial space being the closed orthant of such matrices.

**Theorem 2.** Let D(A) = Σ_{a,b,c,d} A_ab A_ad A_cb (A_ab A_cd − A_ad A_cb)², a polynomial of degree seven in the entries, equal to h(Γ₃₂₁₁) − 2h(Γ₂₁₂₂) + h(Γ₁₀₃₃) for the edge probe. Then the partition function of A is in FP if D(A) = 0 and #P-hard if D(A) > 0. For n ≥ 2 the easy phase is a closed, nowhere dense, semi-algebraic subset of the dial space, and the hard phase is open and dense.

Proof. D(A) = 0 exactly when A is block-rank-one, which is the criterion of [Bulatov and Grohe](https://doi.org/10.1016/j.tcs.2005.09.011). The zero set of a polynomial is closed. A matrix with all entries positive and a nonzero 2 × 2 minor has D > 0, and such matrices are dense for n ≥ 2.

Consequences for the phase-diagram laws.

- The statement recorded there as plausible, that on algebraic dials the easy phase has codimension at least one, holds on this dial, with an explicit defining polynomial.
- The entries of A are dials, not restrictions: the easy phase is not a down-set for the entrywise order (the all-ones matrix is easy, and lowering one entry makes it hard). So the Lipschitz-boundary law for restriction orders does not apply, and the boundary here is an algebraic set instead. This is consistent with the distinction drawn there between honest restriction coordinates and dials.
- D is continuous, so the hard phase is entered continuously: D can be arbitrarily small and positive. Whether the size of D controls any quantitative hardness (approximation, running time) is open.

## 4. Laws in parameter space against laws in coordinates

| Phase-diagram law (restriction order) | What the coordinates add for counting classes |
|---|---|
| Phases are order-convex; easy is a down-set | Restricting the domain along L projects the coordinates and sends D_{X′} to D_{LX′}. So the zero set can only grow: Proposition 1(4) is the down-set law in exact form. |
| Easy phase is an ideal; hard phase is a filter that is **not** prime in general | For targets under ⊔ the hard phase **is** prime, by additivity: a mixture is hard exactly when a constituent is. Under × it is prime up to vanishing of counts, with the quantitative bound of Proposition 1(3). The general counterexample (Ladner splitting) lives in the lattice of instance restrictions, not in the monoid of targets. |
| Order theory is the complete set of universal laws; intermediate phases can occur | In these classes there is no intermediate phase and the easy phase is a closed condition (equalities among counts). The extra regularity comes from the multiplicative structure of the class, as that law predicts it must come from the kind of family. |
| Over a well-quasi-order the hard phase has finitely many corners | For graph targets the corners are one configuration: a walk of three edges with non-adjacent ends (Theorem 1). For homotopy types each target has one certificate, the probe X_V of TractableRegions.md, but no finite set of probes serves all targets: see Proposition 2. |
| A slice determines only its cones | A slice in coordinate space is a set of probes. The probes of dimension at most d decide the phase of every target with homotopy below degree d, and say nothing forced about higher targets. |
| No critical points on cut boundaries | In the dimension dial below this holds exactly: the phase is monotone in the probe dimension and each target has one threshold. |

**Proposition 2 (the dimension dial).** For a finite homotopy type Y and d ≥ 0 let φ(Y,d) be the complexity of h Map(−,Y) on probes of dimension at most d. Then φ is monotone in d, and for Y with homotopy below degree D it is hard for d ≥ D + 1 unless Y is on the face. For every d there is a target that is hard but easy on all probes of dimension at most d. Hence the hard phase of the class is not generated by finitely many probes.

Proof. Monotonicity is inclusion of instance sets. The bound D + 1 is Corollary 1 of Section 8 of TractableRegions.md. For the last statement take even k with 2k − 2 ≥ d and Y the fibre of the cup square K(𝔽₃,k) → K(𝔽₃,2k). It is not an H-space, since the square is not primitive. On probes of dimension at most 2k − 2 the obstruction group H^{2k} vanishes and the mapping space fibres over that of K(𝔽₃,k) with fibre the mapping space of K(𝔽₃,2k−1), so its homotopy cardinality equals that of the product K(𝔽₃,k) × K(𝔽₃,2k−1) and is computed by linear algebra.

So in the two-parameter diagram with axes "target" and "probe dimension", each target has a single threshold dimension, the thresholds are unbounded over the class, and below its threshold a hard target is indistinguishable in complexity from an easy one.

## 5. What is and is not established

- Established (written): Proposition 1; Theorem 1 as a restatement of Dyer–Greenhill; Theorem 2 as a restatement of Bulatov–Grohe with its topological consequences; Proposition 2; the comparison table.
- Not established: any meaning of the size of D_X; a coordinate description of decision (as opposed to counting) phases, where three tiers occur and a closed-condition description is not expected to be this simple; the exact threshold dimension of a given target (between the first failure of the Mal'cev condition and D + 1).
- Not checked: whether Theorem 1 in the form hom(P,H) = hom(C₄,H) is already recorded.
