# Tangency schemes and the derivation up to scale

Status: informal, not independently audited.

## Question

Is there an analogue of the Desargues Δ = 3 theorem (DesarguesForcingAndTheConcurrenceWallAtThree) for a **differential field** (K, ∂) and its existential theory? What is the incidence problem, where is the wall, and what plays Desargues' role?

## Answer

There is a natural incidence geometry, and it captures a slightly *weaker* structure than (K, ∂). This is a clean failure of the naive conjecture, with an exact repair.

**Tangency.** A point p = [x̂] lies on the line ℓ = [ŷ] *tangentially* if ŷ·x̂ = 0 and ŷ·∂x̂ = 0, that is, ℓ = span(x̂, ∂x̂) or p is constant. This does not depend on the representatives. It is **self-dual**: differentiating ŷ·x̂ = 0 gives ŷ·∂x̂ = −∂ŷ·x̂. A **tangency scheme** is a line-scheme with declared tangent pairs T⁺ and declared non-tangent pairs T⁻.

**The structure it sees.** Tangency is unchanged when ∂ is replaced by c∂ for any c ∈ K^×. So is every condition on the osculating flags span(x̂, ∂x̂, …, ∂^k x̂). What is invariant is the relation

  Rat(s, z, σ) :⟺ ∂s = σ·∂z,

the derivation up to a multiplier. Write Th_∃⁰(K, [∂]) for the parameter-free existential theory of (K, +, ·, Rat).

| | Statement | Status |
|---|---|---|
| Lemma 1 | A point on two declared lines that are both tangent at it is constant, i.e. lies in P²(C), where C is the field of constants. Every line through a constant point is tangent there. | proved |
| Thm 1 | For every differential field (K, ∂) of characteristic 0 with ∂ ≠ 0, tangency-scheme realisability with every point on ≤ 3 lines (lines ≤ 9 points) is polynomial-time equivalent to Th_∃⁰(K, [∂]), by reductions that do not depend on (K, ∂). The same holds for the primal class (lines of exactly 3 points, points on ≤ 9 lines). | proved, using the Desargues Δ = 3 construction (unaudited) as input; the steps used are re-checked |
| Thm 2 | **The naive analogue fails.** (ℂ(t), d/dt) and (ℂ(t), t·d/dt) have identical tangency realisability for every scheme. Their existential theories differ: ∃u ∂u = 1 holds in the first and fails in the second. So **no** reduction from Th_∃⁰(K, ∂) to tangency schemes, computable or not, is correct uniformly in K. The same holds for any decoration defined from osculating flags. | proved |
| Thm 3 | **Repair.** Add one decoration, the *derivative relay*: for collinear O, E, X, Z, W with O, E, X constant, require fv(O,E,X;W) = ∂ fv(O,E,X;Z). Then point-degree-3 realisability is uniformly equivalent to Th_∃⁰(K, ∂). | proved (proof given in full for the new step) |
| Prop 4 | At point-degree ≤ 2 with T⁺ only, realisability is the undecorated question, decided in linear time, independently of K. | proved |
| Prop 5 | **(ℂ, exp).** With an exponential relay fv(…;W) = exp fv(…;Z), point-degree-3 realisability is equivalent to Th_∃⁰(ℂ, exp). The latter is Σ⁰₁-hard, because ℚ is existentially definable as ratios of elements of ker exp (with Bhargava–Burungale). | proved (sketch of the genericity step) |

**The gadget.** Collinearity is forced by the Desargues gadget. The derivation is read by a **tangent-slope gadget**:
- five points O, E_x, E_y, X₁, Y₁ are made constant (two tangent lines each);
- the point P = (e, u) is built in that constant affine frame from two axis ports;
- a declared tangent line through P meets the line at infinity in a point whose frame value is −ρ;
- tangency then says exactly ∂u = ρ·∂e.

With one fixed non-constant reference e, every derivative becomes a ratio ρ_u = ∂u/∂e, and the theory becomes polynomial in the ratios.

## Relation to the Desargues Δ = 3 theorem

- Thm 1 is the differential analogue, at the same wall 3, and Desargues does the same job.
- Thm 2 is where the conjecture "every existential theory has a very similar incidence analogue" fails as stated. A projectively natural geometry over a differential field cannot see the scale of ∂, so the "very similar" incidence problem corresponds to the existential theory of a reduct (K, [∂]), not of (K, ∂).
- Thm 3 shows the price of the repair: one decoration that refers to frame values rather than to point–line incidence alone.

## Prior art

- Differential algebra: Ritt, Kolchin; decidability of the existential theory of DCF₀ (Seidenberg; Robinson; Blum).
- Tangent lines to curves of points, osculating flags and Wronskians are classical (Plücker formulas).
- That a projective-tangency geometry is invariant under rescaling the derivation is elementary. We found no prior statement of its consequence for existential theories.
- (ℂ, exp): existential definability of ℚ from the kernel of exp is a classical observation. Undecidability of H10(ℚ) is Bhargava–Burungale.
- Input constructions: BoundedDegreeConcurrenceUniversality and DesarguesForcingAndTheConcurrenceWallAtThree (unaudited). The steps used are re-checked.

## Open questions

1. Point-degree ≤ 2 with T⁻ allowed: is it still field-independent and polynomial-time (via closure rules for constancy)?
2. Is Th_∃⁰(ℂ(t), [d/dt]) decidable? It defines ℂ (Rat(c, z, 0) ⟺ ∂c = 0).
3. A point–line-level decoration for exp, rather than a port-level relay.
4. Difference fields: the analogue of tangency is the incidence "σ(p) ∈ ℓ". Here σ is an automorphism, so the decoration σ-incidence is projective and *sees σ exactly*. We expect the conjecture to hold there without repair, but have not proved it.

## Credits

J. F. Ritt; E. Kolchin; A. Seidenberg; A. Robinson; L. Blum; J. Plücker; M. Bhargava, A. Burungale; G. Desargues.
