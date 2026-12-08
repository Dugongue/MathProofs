# First-order vs. Diophantine undecidability over abelian integer rings

**Status: written proof, not independently audited.**

Two recent results — Mazur–Rubin–Shlapentokh (arXiv:2611.19103) and Springer (arXiv:2609.27210) — prove that the **first-order** theory of the ring of integers of every abelian extension of $\mathbb Q$ (including the infinite ones $\mathbb Q^{\mathrm{ab}}$ and the totally real abelian fields) is undecidable, with $\mathbb Z$ first-order definable by a single parameter-free formula. This note crosses them with the bilinear **master theorem** (arXiv:2612.00484), which equates a geometric Manin-type decision problem with Hilbert's tenth problem over $O_K$ for every *number field* $K$.

Main point: the master correspondence is an **existential** equivalence stated for **finite-degree** fields; the abelian results are **first-order** and do not touch the existential (Diophantine / H10) problem. So the open question "is $\mathbb Z$ Diophantine in $\mathbb Z^{\mathrm{ab}}$?" is **not** resolved by these papers — only the full first-order theory is.

## Results

| # | Statement | Status |
|---|---|---|
| A | The master correspondence $\mathrm{QBLIN}(B_K)\equiv_m \mathrm{H10}_{\mathbb Z}(O_K)$ is existential and uses finiteness of $[K:\mathbb Q]$ twice (finite integral basis; Diophantine model of $\mathbb Z$ via a number-field theorem). Hence 2611.19103 / 2609.27210 neither extend it to $\mathbb Z^{\mathrm{ab}}$ nor alter its (number-field-only) statement. | proved |
| B | For every abelian $K/\mathbb Q$ (finite or infinite) the first-order theory of $(O_K;+,\times)$ is undecidable; and a **single** formula gives a uniform interpretation of $(\mathbb Z;+,\times)$ across all totally real abelian integer rings. First-order "master hardness" is uniform over the whole tower. | proved (transfer) |
| C | Existential gap. H10$(\mathbb Z^{\mathrm{ab}})$ is open and cannot be settled by the first-order results: (C1) Rumely (1986) — the ring of *all* algebraic integers has **decidable** existential theory, bracketing $\mathbb Z^{\mathrm{ab}}$ from above; (C2) the number-field Diophantine models of $\mathbb Z$ fail over $\mathbb Q^{\mathrm{ab}}$ (uncontrolled ranks, infinitely generated / full-torsion units); (C3) the JR-number and torsion-subgroup definitions are not existential. | proved |

Our internal field-laws survey flagged $\mathbb Q^{\mathrm{ab}}$ as OPEN for Hilbert's tenth problem; this note confirms the flag refers to the **existential** problem, which survives, now bracketed below Rumely's decidable example and above the undecidable number rings.

## Open questions

1. Is $\mathbb Z$ Diophantine in $\mathbb Z^{\mathrm{ab}}$ (equivalently, is H10$(\mathbb Z^{\mathrm{ab}})$ undecidable)?
2. Where in the subfield lattice of $\mathbb Q^{\mathrm{ab}}$ does existential decidability turn over?
3. Is there an infinitary master correspondence over the structure tensor of $\mathbb Z^{\mathrm{ab}}$ independent of Diophantineness of $\mathbb Z$?

See `Proof.md` for all proofs, cited inputs, and the dividing-line table.

## Credits

Mazur–Rubin–Shlapentokh (arXiv:2611.19103); Springer (arXiv:2609.27210); Bhargava–Burungale (arXiv:2612.08971); Rumely, J. Reine Angew. Math. 368 (1986); Koymans–Pagano and Alpöge–Bhargava–Ho–Shnidman ($\mathbb Z$ Diophantine in $O_K$); the bilinear master theorem (arXiv:2612.00484, companion work).
