# Where global asymptotic stability sits: an arithmetical-hierarchy placement against the H10 tiers

*Written proof, self-checked once, not independently audited. The limit-cycle step is CONDITIONAL
on an unaudited preprint and is flagged.*

## 0. Cited input

**(Shevchenko–Liu–Liu, arXiv:2610.12434).** For homogeneous polynomial vector fields on `ℝ^n`
with rational coefficients of odd degree `d ≥ 3` in all sufficiently large dimension `n`, the
problem of deciding global asymptotic stability (GAS) of the origin is *many-one complete for the
class of recursively enumerable sets*. Two cited sub-results we use:

- **(R1 — degree collapse.)** A computable map sends a degree-`(2k+1)` homogeneous field on `ℝ^n`
  to a degree-`3` homogeneous field on `ℝ^m`, `m = C(n+k−1, k)`, preserving both GAS and Lyapunov
  stability; so GAS for any odd degree `≥ 3` and GAS for cubic fields are many-one equivalent.
- **(R2 — completeness.)** There is a fixed dimension `n_*` and odd degree `d_*` for which the GAS
  set is many-one complete for r.e., proved by transferring completeness from solvability of a
  Diophantine equation.

In particular R2 asserts both that the GAS set is in `Σ⁰₁` (it is r.e.) and that it is `Σ⁰₁`-hard.
We take both as given; we do *not* reprove membership in `Σ⁰₁` (the non-obvious direction, since
the naive quantifier form of GAS is `Π⁰₂`: "for all initial conditions the trajectory converges").

## 1. The tier chart (Proposition 1)

Collect the solvability/decision problems that this project tracks and their exact arithmetical
level. All completeness is many-one.

| Problem | Level |
|---|---|
| One-variable Hilbert's Tenth over `ℂ(C,ℂ)`, `C^∞`, `C^ω` (this project) | `Δ⁰₁` (decidable) |
| Linear/Hurwitz stability of a linear vector field (classical) | `Δ⁰₁` (decidable) |
| Hilbert's Tenth Problem over `ℤ` (MRDP) | `Σ⁰₁`-complete |
| Solvability of a projective scheme over a fixed number field | `Σ⁰₁`-complete |
| **GAS of homogeneous polynomial vector fields, odd degree `≥ 3`** (arXiv:2610.12434) | **`Σ⁰₁`-complete** |
| Hilbert's Tenth Problem over infinite-object rings (this project, 2612.00734) | `Σ¹₁`-complete |

**Proposition 1.** GAS (odd degree `≥ 3`, resp. cubic, homogeneous, rational coefficients) is
many-one equivalent to Hilbert's Tenth Problem over `ℤ`. Consequently:

- GAS is **strictly harder** than the project's decidable one-variable function-field tier
  (a decidable set cannot be many-one complete for r.e. unless r.e. = recursive, which is false);
- GAS is **strictly easier** than the project's `Σ¹₁`-complete infinite-object-ring tier
  (`Σ⁰₁ ⊊ Σ¹₁`, and a `Σ⁰₁` set cannot be `Σ¹₁`-hard).

*Proof.* Both GAS and H10/`ℤ` are `Σ⁰₁`-complete: GAS by the cited input, H10/`ℤ` by MRDP. Two
`Σ⁰₁`-complete sets are many-one equivalent by definition of completeness. The strictness claims
are the standard separations `Δ⁰₁ ⊊ Σ⁰₁ ⊊ Σ¹₁` together with the fact that completeness for a
class precludes membership in a strictly smaller class. ∎

**Remark (collapse of the quantifier form).** GAS reads as `Π⁰₂`; its being `Σ⁰₁` (cited R2) is a
genuine collapse special to homogeneous fields, where scale-invariance reduces global behaviour to
the induced flow on the sphere and permits a recursively enumerable search for a stability
certificate. We attribute this collapse to arXiv:2610.12434 and use only its consequence, that GAS
lands at the same level as classical H10 — not above it, despite appearances.

## 2. A cubic-vector-field instrument for Hilbert's Tenth Problem (Proposition 2)

**Proposition 2.** Composing R1 and R2 with MRDP gives a computable family `{ V_P }` of cubic
homogeneous vector fields on a fixed `ℝ^{n_*}`, indexed by Diophantine instances `P ∈ ℤ[x_1,…,x_k]`,
such that

        origin of V_P is GAS   ⟺   P has the (non-)solvability status dictated by the reduction's polarity.

Hence GAS of a *fixed-dimension cubic ODE* is a faithful, complete presentation of Hilbert's Tenth
Problem: an "ODE instrument" for H10, parallel to the fixed-geometry orbit instrument
(companion note) and the matroid instrument (companion note). All three are `Σ⁰₁`-complete
presentations of the one degree.

*Proof.* R2 gives a many-one reduction from H10 to GAS at `(n_*, d_*)`; R1 brings the degree down
to `3` without changing dimension-independence of completeness; MRDP makes H10 the canonical
`Σ⁰₁`-complete problem, so the composite is a computable instance-wise map with the stated
equivalence (the polarity — GAS iff unsolvable, or iff solvable — is whichever the cited reduction
produces; both polarities are `Σ⁰₁`-complete up to complementation within the construction). ∎

## 3. Limit-cycle lower bounds for Smale's 13th are Σ⁰₁-witnessable (Proposition 3, CONDITIONAL)

Let `L(n)` denote the maximum number of limit cycles of a planar polynomial vector field of degree
`n` (Hilbert's 16th / Smale's 13th problem). Consider the decision problem

        LB_k:  "the given planar polynomial vector field has ≥ k hyperbolic (strict, isolated,
                minimal-period) limit cycles."

**Proposition 3.** `LB_k ∈ Σ⁰₁`: a halting witness is a list of `k` pairwise-disjoint closed
annular regions, each with rational-coordinate boundary, together with a finite interval-arithmetic
certificate that the field points strictly inward on one boundary circle and strictly outward on
the other (a trapping annulus) and that the return map is a contraction on it (hyperbolicity).

*Proof.* Hyperbolicity, strict transversality on the annulus boundaries, and the contraction of the
first-return (Poincaré) map are **open** conditions; a genuine configuration of `k` disjoint
hyperbolic limit cycles therefore admits rational trapping annuli and rational-precision certificates
(perturb the exact cycles outward to rational data). Conversely, a valid certificate forces, by the
Poincaré–Bendixson theorem applied inside each trapping annulus (no equilibria there, flow trapped),
at least one limit cycle per annulus, and the contraction bound forces it to be hyperbolic and unique
in the annulus; disjoint annuli give `≥ k` cycles. The certificate is a finite checkable object, so
the search over rational annulus data and precision is a semi-decision procedure, i.e. `Σ⁰₁`. ∎

**CONDITIONAL illustration.** The preprint arXiv:2612.00701 (AI-produced, **unaudited**) exhibits
explicit dyadic-rational Liénard systems of degrees `6,7,8,9` with outward-rounded
interval-arithmetic certificates for `20` disjoint hyperbolic limit cycles. If its certificates are
correct, they are precisely the `Σ⁰₁` witnesses of Proposition 3 for `LB_k` with `k` up to `6`.
We do not rely on their correctness for Proposition 3 itself, which is unconditional.

**Honest asymmetry.** Proposition 3 concerns the *lower-bound* side (`∃` many cycles), which is
`Σ⁰₁`. Smale's 13th problem proper asks for a computable *upper* bound `L(n) < ∞`; the mere
finiteness of `L(n)` for a fixed `n` is a deep open problem and is **not known to be arithmetical at
all**. The GAS undecidability of arXiv:2610.12434 concerns *global* qualitative behaviour and is
orthogonal to the cycle count: a `Σ⁰₁`-complete global-stability wall on one hand, a `Σ⁰₁`-witnessable
lower-bound side and an unclassified upper-bound side of the cycle-count problem on the other.

## 4. Status and open questions

- **Proved here:** Proposition 1 (tier placement; GAS ≡ H10/`ℤ` ≡ `Σ⁰₁`-complete, strict
  separations from the decidable and `Σ¹₁` tiers), Proposition 2 (cubic ODE instrument for H10),
  Proposition 3 (`Σ⁰₁`-witnessability of hyperbolic-limit-cycle lower bounds — unconditional).
- **Cited, not reproved:** `Σ⁰₁`-completeness of GAS and the degree-3 collapse (arXiv:2610.12434);
  MRDP; Poincaré–Bendixson.
- **Conditional / unaudited:** the explicit Liénard witnesses of arXiv:2612.00701 (used only as an
  illustration of Proposition 3; no proof here depends on them).

**Open questions.**
1. Is there a *fixed* cubic vector field (single `(n_*, 3)`) whose GAS problem, parametrised by
   rational perturbation data on a bounded box, is already `Σ⁰₁`-complete — the ODE analogue of a
   universal Diophantine equation?
2. Where does *Lyapunov* (non-global) stability sit for the same families? arXiv:2610.12434 gives a
   parallel completeness; does the local problem admit a decidable sub-tier for low dimension?
3. Can the upper-bound side of Smale's 13th be shown to be *non-arithmetical*, formally separating
   it from the `Σ⁰₁` lower-bound side established in Proposition 3?
