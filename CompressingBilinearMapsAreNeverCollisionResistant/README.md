# Compressing bilinear maps are never collision resistant over a field

Written proof, not independently audited.

Can the left side f_a(U, V) = (Σ a^{(q)}_{ij} B(u_i, v_j))_q of a bounded bilinear system serve as a collision-resistant hash? Over a field: never, for any coefficients. Over the integers with a box: only through a structured short-integer-solution problem.

## Results

| # | Statement | Status |
|---|-----------|--------|
| 1.1 | Any bilinear Φ: X × Y → Z over a field with dim Z < 2 dim Y: for every x ≠ x' a collision (x, y), (x', y') is found by solving a homogeneous linear system | PROVED |
| 1.2 | Every compressing bilinear map over a field (dim Z < dim X + dim Y), in particular every compressing f_a for every B and every a, has deterministic polynomial-time collisions with prescribed distinct first (or second) components | PROVED |
| 1.3 | The quadratic-map analogue (collisions with prescribed difference are a linear system) | KNOWN, folklore (motivates the two-stage MQ-HASH design) |
| 1.4 | Over F_q with uniform a and ρ r ≥ s p' + k: second preimages by linear algebra | PROVED |
| 2.1 | On the symmetric integer box, (U, V) and (−U, −V) always collide; every box-preserving element of Aut(β) gives collisions | PROVED |
| 2.2 | On the box, collisions with chosen first components ⟺ ℓ∞-short nonzero vectors (bound 2N) in the kernel of a structured integer matrix | PROVED (equivalence, no hardness claimed) |
| — | Collision resistance of f_a on a sign-normalised integer box | OPEN (a structured SIS question) |

## Known versus new

Known: compressing quadratic maps admit linear-algebra collisions when a differential is onto (folklore; see Billet–Robshaw–Peyrin and Aumasson–Meier). Not found in the literature in this form: Theorem 1.1, which needs no surjectivity and no genericity because the homogeneous system in (y, y') always has a kernel, and its consequence that the compression condition alone kills collision resistance for every bilinear map. It is elementary.

## Weakest step

None in the field results. The integer statements are equivalences, not security claims.

## Open questions

- Is f_a on a sign-normalised box collision resistant under a worst-case lattice assumption for some natural distribution of a? (Requires the matrices V ↦ f_a(U, V), which are not uniform, to inherit an Ajtai-type reduction.)
- Second-preimage resistance over F_q in the window ρ r < s p' < r(m + n).

## Credits

O. Billet, M. J. B. Robshaw, T. Peyrin (MQ-HASH); J.-P. Aumasson, W. Meier (analysis of multivariate hash functions); M. Ajtai; D. Micciancio, O. Regev.
