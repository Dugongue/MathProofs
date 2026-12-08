# OrbitIntersectionDiophantineSlices

**Status:** written proof, not independently audited. No AI-generated input is relied upon.

A fixed algebraic dynamical system whose orbit-intersection sets realise every recursively
enumerable set gives a *fixed-geometry* source of Hilbert's Tenth Problem: the undecidability
lives entirely in the initial/target subvarieties, never in the dynamics. Each fixed-time slice
is an explicit existential (Diophantine) system over the base field, and the compositional
degree growth of a nonlinear self-map is pinned as the exact resource that makes the family hard,
with linear self-maps being Skolem–Mahler–Lech-tame.

See `Proof.md` for statements and proofs.

## Credits / inputs
- **arXiv:2610.22123**, Jason Bell, *An undecidable problem in dynamics* — cited for the
  recursive-enumerability/undecidability of the orbit-intersection set for a fixed ambient
  variety and morphism (its Theorem is used as a black box; we prove the Diophantine-slice and
  Skolem-boundary crossover ourselves).
- Skolem–Mahler–Lech theorem (classical) for the linear boundary.
- The "master theorem" (projective-scheme solvability over all number fields ⟺ Hilbert's Tenth
  Problem) is this project's companion result; used only as the consumer of the geometric family.

Co-Authored-By: Claude Opus 4.8 <noreply@anthropic.com>
