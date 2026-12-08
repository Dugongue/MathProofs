# Proofs

Notation. Γ is a totally ordered abelian group, written additively. T_Γ = (Γ ∪ {−∞}, max, +) is its tropical semifield, whose addition max is idempotent. A point of TP²(Γ) is a class (p_0 : p_1 : p_2) of vectors in Γ³ modulo adding a common constant; finite coordinates suffice for everything below. A tropical line is a class (c_0 : c_1 : c_2) in the same sense. **Incidence** p ∈ L means that max_a (c_a + p_a) is attained at least twice. **Non-incidence** means the maximum is attained exactly once. Points p, p′ are **distinct** when p − p′ is not a constant vector.

## A. Tropical incidence realisability

**Theorem A.** Fix an incidence structure S: finite sets of points and lines, prescribed incidences I, prescribed non-incidences N, and prescribed distinct pairs D. Whether S is realisable in TP²(Γ) is the same for every Γ ≠ 0. The problem is in NP.

*Proof.* Unknowns are the coordinates p_a, c_a. Each prescribed incidence is the disjunction over the three pairs {a, b} of the linear system c_a + p_a = c_b + p_b ≥ c_e + p_e, with e the third index. Each non-incidence is the disjunction over a of the strict inequalities c_a + p_a > c_e + p_e for e ≠ a. Each distinctness condition is the disjunction over ordered pairs (a, b) of p_a − p′_a < p_b − p′_b. After a branch is chosen for every condition, we have a finite **homogeneous** system Σ of linear equalities, weak inequalities and strict inequalities with coefficients in {0, ±1}. It has no constant terms.

Claim: Σ is solvable in a nontrivial Γ iff it is solvable in Q.
(⇐) Clear denominators to get an integer solution. Choose g > 0 in Γ. Then n ↦ ng is an order-preserving group embedding Z → Γ and carries solutions to solutions.
(⇒) Γ embeds, as an ordered group, in its divisible hull Γ ⊗ Q, a nontrivial divisible ordered abelian group. Solvability of Σ is an existential sentence without parameters in the language (+, <, 0). The theory of nontrivial divisible ordered abelian groups is complete (it has quantifier elimination), and Q is a model. So Σ is solvable in Γ ⊗ Q iff it is solvable in Q. A solution in Γ is a solution in Γ ⊗ Q.

So realisability over any Γ ≠ 0 is equivalent to: some choice of branches gives a Q-feasible homogeneous system. A certificate is the branch choice, of size linear in |I| + |N| + |D|. Feasibility of a homogeneous system with strict inequalities is a linear program: replace each strict inequality ℓ > 0 by ℓ ≥ 1, which is legitimate by homogeneity and scaling. This is polynomial time. ∎

Point-degree, the number of lines through a point, enters nowhere. Over fields the wall appears at point-degree ≤4, and possibly 3 (`c71dba9`), and beyond it realisability is equivalent to Th_∃⁰(K). Over T_Γ there is no wall at any degree.

For Γ = 0 every point is (0 : 0 : 0) and every non-incidence fails, so only structures with N = D = ∅ are realisable.

**Theorem A′.** For fixed S and Γ = Q or R, the realisation space, a subset of Γ^{3(#pts + #lines)} modulo the lineality space (one constant per object), is a finite union of relatively open rational polyhedral cones.

*Proof.* It is the union over branch choices of the solution sets of homogeneous systems Σ. Each solution set is a relatively open rational polyhedral cone. ∎

*Consequence (von Staudt fails tropically).* Over a field, von Staudt's constructions define addition and multiplication of the coordinate field from incidences. Mnëv's theorem then makes realisation spaces stably equivalent to arbitrary semialgebraic sets over Z. By A′, every relation on coordinates defined by a tropical incidence structure (projecting a realisation space) is semilinear over Q. No tropical gadget defines classical multiplication, whose graph is not semilinear in any coordinates in which incidence is semilinear. The "multiplication" that tropical incidences can express is tropical multiplication, which is addition in Γ and linear. Idempotence of max is exactly what turns each incidence into a finite disjunction of linear conditions.

**Proposition A″.** If N = ∅ and D consists of pairwise distinctness of all points and of all lines, then S is realisable over every Γ ≠ 0.

*Proof.* In affine coordinates (x, y) = (p_1 − p_0, p_2 − p_0), a tropical line with apex v is the union of three rays from v with directions (−1, 0), (0, −1), (1, 1). Take g > 0 and let L_j have apex (−jg, −jg) for j = 1, …, m. These lines are pairwise distinct, and each contains the ray {(s, s) : s ≥ −g}. Place the points at (ig, ig) for i = 0, 1, …. They are pairwise distinct and each lies on every line. Every prescribed incidence holds. ∎

So tropical lines through two points are not unique, and positive incidence data alone say nothing. Theorem A is meaningful only with non-incidences, and tropicalisation of field configurations does not preserve those. The tropical shadow of a field configuration therefore carries no information about the wall. This is the sharp negative: the semilattice semantics cannot detect the wall from incidence data.

## B. Residue inheritance

Let (K, v) be a valued field with valuation ring O, maximal ideal m and residue field k = O/m. Let M be a rank-r matroid on [n]. A **constant-coefficient realisation** of M over (K, v) is a K-realisation whose Plücker vector (p_B) satisfies v(p_B) = v(p_{B′}) for all bases B, B′. Equivalently, the tropicalised Plücker vector is the trivially valuated matroid of M.

**Theorem B.** (i) A constant-coefficient realisation of M over (K, v) gives a realisation of M over k.
(ii) If K contains a subfield k₀ ⊆ O mapping isomorphically onto k (a coefficient field), then every realisation of M over k gives a constant-coefficient realisation over (K, v).
(iii) Without a coefficient field (ii) can fail: the Fano matroid F_7 is realisable over F_2 but has no constant-coefficient realisation over (Q_2, v_2).

*Proof.* (i) Scale the Plücker vector so that v(p_B) = 0 on bases. Then all p_B lie in O, bases give units, and non-bases give 0. The Grassmann–Plücker relations are polynomial identities with integer coefficients, so the reduction p̄ ∈ k^{\binom{n}{r}} satisfies them, and p̄ ≠ 0. Over a field, a nonzero vector satisfying the Grassmann–Plücker relations is the Plücker vector of an r-dimensional subspace. Its support is exactly the set of bases of M, so it realises M over k.
(ii) Transport the k-realisation matrix into k₀ ⊆ O. Its maximal minors are elements of k₀: nonzero ones are units of O, and zero ones are 0. So all basis Plücker coordinates have valuation 0.
(iii) A constant-coefficient realisation over Q_2 would be a realisation over Q_2. F_7 is realisable only in characteristic 2. ∎

Coefficient fields exist for every complete equicharacteristic discrete valuation ring (Cohen), for k((t)), k((t^Q)) and Puiseux series by construction, and for every henselian valued field of residue characteristic 0 (lifting of the residue field).

**Corollary B′.** Let (K, v) have a coefficient field and an infinite residue field k. On configurations in the universal point-degree range, constant-coefficient tropical realisability over K is equivalent to realisability over k, hence to Th_∃⁰(k) by `RelativeConcurrenceWallEveryField` (`133cec5`). The reduction is uniform, since the identity map on configurations is the reduction.

For a henselian equicharacteristic-0 field, K and k have the same existential theory by Anscombe–Fehm, so ordinary realisability over K already gives the same answer. B′ moves the wall only where K and k differ, as in mixed characteristic and part E.

## C. Q-valuated matroids over Hahn fields

Let K = k((t^Q)), char k = 0, with valuation v(Σ a_q t^q) = min{q : a_q ≠ 0}. Let w be a Q-valuated matroid on rank r and [n]: w_B ∈ Q on bases, ∞ on non-bases, satisfying the tropical Plücker relations.

**Theorem C.** Realisability of w over K, meaning a K-subspace whose Plücker vector has valuation w_B + const, is Turing-equivalent to Th_∃⁰(k), uniformly in w.

*Lower bound.* Constant-coefficient matroids (w ≡ 0 on bases) form a special case. By B(ii) and B(i), with k ⊆ O, realisability is equivalent to realisability over k, which is equivalent to Th_∃⁰(k) on configurations (`133cec5`, k infinite).

*Upper bound.* Fix a basis B₀ and a common denominator q with m_B = q(w_B − w_{B₀}) ∈ Z. Let φ_w be the parameter-free existential sentence in the language of valued fields (ring language plus a predicate for O):

∃z ∃A ∈ K^{r×n} [ z ∈ m ∧ z ≠ 0 ∧ ⋀_{B non-basis} det A_B = 0 ∧ ⋀_{B basis} v(det A_B^{q}) = v(det A_{B₀}^{q} · z^{m_B}) ],

where negative m_B are moved to the other side. Equality of valuations is existential: x ≠ 0, y ≠ 0 and x = uy with u, u⁻¹ ∈ O.

If A realises w, take z = t: then v(det A_B^q) − v(det A_{B₀}^q) = q(w_B − w_{B₀}) = m_B = v(z^{m_B}). Conversely, suppose φ_w holds with v(z) = γ ∈ Q_{>0}. Then A realises the valuated matroid γ·w up to shift. The map σ(Σ a_s t^s) = Σ a_s t^{s/γ} is a valued-field automorphism of k((t^Q)) dividing valuations by γ, and σ(A) realises w. So w is realisable iff K ⊨ φ_w.

K is henselian of equicharacteristic 0. By Anscombe–Fehm (2016), the existential theory of (K, O) without parameters is determined by Th_∃(k), and we use it as decidable relative to Th_∃(k) (equal to Th_∃⁰(k) here). **This is the conditional step: we read their theorem as giving a uniform Turing reduction.** ∎

*Algebraically closed case.* If k is algebraically closed, K is algebraically closed and ACVF_{0,0} is complete and decidable (Robinson). Then φ_w is decided outright, giving an unconditional decision procedure for Q-valuated matroid realisability over C{{t}}, Q̄{{t}} and Puiseux fields. The same holds over ACVF_{0,p} and ACVF_{p,p}.

## D. Point-degree ≤2 lifts

`ConcurrenceTwoStratumFieldFreeAndFeasible` (`db9d776`) realises every partial linear space of point-degree ≤2 over every infinite field. It uses lines ℓ_a = (1, a, a²) and points p_{xy} = (xy, −(x + y), 1), with p_{xy}·ℓ_a = (a − x)(a − y). Prescribed incidences are therefore polynomial identities in the integer parameters. Required non-incidences and non-collinearities are nonzero polynomials over Z, and they remain nonzero over the residue field k because the witness works over every infinite field.

**Theorem D.** Let (K, v) have an infinite residue field k, in any characteristic, with or without a coefficient field. A point-degree ≤2 configuration has a constant-coefficient tropical realisation over (K, v) iff it is a partial linear space.

*Proof.* Necessity follows from B(i) and the necessity in `db9d776`. For sufficiency, choose parameters in k avoiding the finitely many nonzero polynomials. Lift them arbitrarily to O. The required nonzero quantities reduce to nonzero elements of k, so they are units, and incidences hold identically. Every required nonvanishing has valuation 0, which is constant coefficients. ∎

So below the wall the tropical and residue pictures agree with the field-free picture of `db9d776`, even in mixed characteristic.

## E. Mixed characteristic

Over (Q_p, v_p), constant-coefficient realisability of M is the sentence "there is A over Z_p with every basis minor a unit and every non-basis minor 0". This is first-order in Q_p, with Z_p definable. Th(Q_p) is decidable (Ax–Kochen, Ershov), so the problem is decidable. Over (Q, v_p), Z_(p) is Diophantine in Q (J. Robinson), so the same sentence is existential over Q and the problem is ≤_T H10(Q). We do not know a reduction in the other direction. A matroid realisable over Q need not have a realisation with p-adic unit minors.

## Remarks

- The semilattice structure is used twice. Idempotent max turns incidences into disjunctive linear systems (A). The valuation is a morphism K → T_Γ of hyperfields (Baker–Bowler), so v(x + y) ≥ min(v x, v y) is a semilattice bound, and that bound is what makes reduction modulo m a ring map on O (B).
- Threshold law. `ConcurrenceWallInTheTiersOfUndecidability` (`55d3bf3`) gives threshold 3 or ∞ for fields; `c71dba9` corrects this to universality proved at point-degree 4, with exact degree 3 open. For tropical semifields the threshold is ∞ at every Γ. For constant-coefficient tropical data over valued fields with a coefficient field, the threshold is that of the residue field.
