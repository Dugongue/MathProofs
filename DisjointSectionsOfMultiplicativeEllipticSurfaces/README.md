# Sections disjoint from the zero section: multiplicative Weierstrass surfaces

**Status: written proof, not independently audited.**

Question (left open in `SectionsThroughCuspidalFibres`): does a Weierstrass elliptic surface over P¹ whose singular fibres are all multiplicative, with some I_n, n ≥ 2, have a continuous section disjoint from its zero section O? The nodal case (all I_1) is `SecondSectionsOfNodalEllipticSurfaces`; surfaces with an additive fibre are `SectionsThroughCuspidalFibres`.

## Results

| # | Statement | Status |
|---|---|---|
| Thm A | Rational case (degree N = 1): unless the fibre-component root lattice is E_8 (a II* fibre), there is a **holomorphic** section disjoint from O. With the cuspidal theorem: every rational Weierstrass surface has a continuous section disjoint from O. In particular every rational multiplicative-only surface, any I_n | PROVED (likely known; lattice theory + Riemann–Roch) |
| Prop B | Every N: a holomorphic section disjoint from O exists iff some v ∈ NS ∩ ⟨O, F⟩^⊥ has v² = −2N and v ∉ T (fibre-component lattice) | PROVED (Shioda–Tate used as cited) |
| Prop C | For a multiplicative configuration κ with Σ n_i ≤ 6N + 1, the stratum of Weierstrass data with exactly that configuration is connected (irreducible incidence variety, sign monodromy of √(−a³)), its members are isotopic with zero sections, and existence of a continuous disjoint section is constant on it | PROVED (isotopy written as a sketch, as in the nodal case) |
| Cor D | Every configuration (Σ n_i ≤ 6N + 1) reached by base change from a rational multiplicative surface, e.g. I_{Nn} + N(12 − n) I_1 for n ≤ 6: every surface with it has a continuous disjoint section | PROVED |
| — | Degree N ≥ 2, configurations not reached by base change, trivial Mordell–Weil group | OPEN |

## Ideas

- For rational surfaces, ⟨O, F⟩^⊥ is the E_8 lattice; any root outside the fibre-component lattice gives, by Riemann–Roch, an effective divisor O + F + v whose section part misses O.
- Strata: near an I_n point, Δ = 27(b − β)(b + β) with β² = −4a³/27, so "order ≥ n" is a jet condition on b with a sign choice; looping a(t_i) around 0 flips the sign, which makes the incidence variety irreducible.
- Holomorphic examples transported along a connected stratum give continuous sections for all its members.

## Open questions

1. N ≥ 2 configurations not reached by base change (or with Σ n_i > 6N + 1) and trivial Mordell–Weil group.
2. Is every boundary loop of a section over the smoothing of I_n (n nodal fibres with one vanishing cycle) in the I_n local set? A yes would settle all multiplicative surfaces from the nodal theorem.
3. Smooth sections through I_n nodes.

## Credits

K. Kodaira and R. Miranda (Weierstrass models, canonical bundle formula, base change); T. Shioda (Shioda–Tate, Mordell–Weil lattices); K. Oguiso and T. Shioda (rational elliptic surfaces); U. Persson (configurations on rational elliptic surfaces); R. Gompf and A. Stipsicz (deformation arguments). Earlier packages: `SecondSectionsOfNodalEllipticSurfaces`, `SectionsThroughCuspidalFibres`.

Files: [Proof.md](Proof.md).
