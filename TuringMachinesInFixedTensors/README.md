# Turing machines in one fixed tensor

> **Status.** Informal written proofs, for review. Each main proof was read through once after it was written; cited theorems were checked against their sources only where a chapter says so. Not formalized, not refereed. Literature searches were light (a few queries per chapter), so **no novelty claim** is made.

hexagon:2612.00619 shows that every projective scheme is the scheme of lines of a smooth hypersurface, and that on one fixed smooth hypersurface connectivity of rational marks by chains of lines is computably enumerable complete. A hypersurface of degree d is a symmetric tensor F of order d, and a line on it is a 2-dimensional subspace on which F vanishes identically. So that theorem already puts a universal machine into one fixed nondegenerate symmetric tensor of large order.

This package asks what happens in the formats tensor work actually uses (order 3, bilinear maps, alternating and symmetric maps, matrix spaces), how faithfully running time is reflected, and which fields allow unconditional statements.

## Results

| Statement | Status | Where |
|---|---|---|
| One fixed concise bilinear map B over Z, of format 9k × 18: connectivity in the zero graph ([u] ~ [v] iff B(u,v) = 0) between computable rational marks is c.e.-complete. Equivalent forms: chains of lines on a fixed linear section of a Segre variety; chains of pencils of rank-≤1 matrices in a fixed matrix space. Same answer over every field of characteristic 0; the marks always connect in characteristic p | proved, given Nies–Sorbi | [LowOrderTensors](LowOrderTensors.md) R1 |
| A fixed concise bilinear map over Q for which connectivity by chains of rational curves of **any** degree is the same as connectivity by rational lines, and is c.e.-complete (no degree bound fixed in advance) | proved, given standard facts and the orbit lemma of 2612.00619; existential | [LowOrderTensors](LowOrderTensors.md) R2 |
| The same for one fixed alternating bilinear map (chains of isotropic 2-planes) and one fixed symmetric bilinear map (orthogonality chains). Corollary: a finitely generated torsion-free nilpotent group of class 2 in which "x and y lie in the same component of the commuting graph" is c.e.-complete | proved, same dependencies | [LowOrderTensors](LowOrderTensors.md) R3 |
| Every S-machine of Sapir–Birget–Rips embeds distance-exactly in the line graph of one smooth hypersurface over Q, over every field of characteristic 0 and for steps of bounded degree | proved, given the bounded-degree theorem of 2612.00619 | [TimeFaithfulMachines](TimeFaithfulMachines.md) Thm A |
| For every nondeterministic Turing machine M there is one smooth hypersurface on which the least chain length for input u is between c₁(T_M(u)+\|u\|)³ and c₂(T_M(u)+\|u\|)³ on accepted inputs and infinite otherwise | proved, given Sapir–Birget–Rips Prop. 4.1 and the proof of their Lemma 3.1 | [TimeFaithfulMachines](TimeFaithfulMachines.md) Thm B |
| On one fixed smooth hypersurface, with marks given by the input word or by Mordell–Weil coordinates in binary: chain connectivity is c.e.-complete; with a length bound in unary it is NP-complete; with a length bound in binary it is NEXP-complete | proved by two independent routes | [TimeFaithfulMachines](TimeFaithfulMachines.md) Thm D; [FieldsAndBounds](FieldsAndBounds.md) Thm D |
| In the line-chain theorem of 2612.00619 itself, Area(w) ≤ chain length ≤ 2·Area(w)·(2\|w\| + 4ρ·Area(w) + 1) | proved; essentially Ol'shanskii–Sapir per word | [TimeFaithfulMachines](TimeFaithfulMachines.md) Thm C |
| Closed conditions on rational points of a power of an elliptic curve are finite unions of lattice cosets, so "counter ≠ 0" and "top letter = a" cannot be tested; the guards that remain are exactly those of S-machines | proved, given Faltings | [TimeFaithfulMachines](TimeFaithfulMachines.md) Lemma 2 |
| For every computable infinite field K₀ and K ⊇ K₀: "does this smooth hypersurface over K₀ contain a K-rational r-plane" is many-one equivalent to "does this projective scheme over K₀ have a K-point" | proved, given 2612.00619 | [FieldsAndBounds](FieldsAndBounds.md) Thm A |
| **Unconditional:** whether a smooth hypersurface over Z[t] contains a line over R₀(t), R₀ ⊆ R real closed, is undecidable | proved, given Denef 1978 (read as restated by Moret-Bailly) | [FieldsAndBounds](FieldsAndBounds.md) Lemma B0, Thm B |
| Over every number field k the same question is equivalent to Hilbert's tenth problem over k | proved, given Poonen 2009 | [FieldsAndBounds](FieldsAndBounds.md) Thm C |
| Modulo good primes the least chain length for a word that is not connected over Q is at least c·log m(p) − O(\|w\|) and at most 2m(p)⁶, m(p) the order of the base point mod p | proved; a sharper upper bound given Salehi Golsefidy–Varjú | [FieldsAndBounds](FieldsAndBounds.md) Thm F |
| For a single symmetric tensor of order d, the scheme of isotropic (j+1)-planes satisfies max embedding dimension − min component dimension ≤ C(d+j, j), smooth or not; so no fixed order is universal | proved | [LowOrderTensors](LowOrderTensors.md) S1 |
| Over every field, finite fields included: every projective scheme is the scheme of lines of an intersection of quadrics, and the scheme of isotropic 1×2 boxes of a concise bilinear map | proved | [LowOrderTensors](LowOrderTensors.md) S2, S3 |
| Rank of rational 3-tensors stays as hard as Hilbert's tenth problem over Q under the promise that the rank bound holds over R, every Q_p, Q(√2) and Q(∛2) | proved, given Shitov 2016, Thm 2 | [StandardTensorProblems](StandardTensorProblems.md) Thm C |

## How the chapters relate

- Theorem A of [StandardTensorProblems](StandardTensorProblems.md) and Theorem R1 of [LowOrderTensors](LowOrderTensors.md) are the same theorem with different gadgets; R1 is smaller and is the one to read. Corollary A2 there is the symmetric statement of R3.
- The complexity classification is proved twice: through S-machines in [TimeFaithfulMachines](TimeFaithfulMachines.md), and through groups with prescribed Dehn function in [FieldsAndBounds](FieldsAndBounds.md).
- Open question 2 of [StandardTensorProblems](StandardTensorProblems.md) (curves of bounded degree on an abelian variety inside a Segre section) is answered by Theorem R2 of [LowOrderTensors](LowOrderTensors.md).
- The order bound S1 is a crude count that also covers singular hypersurfaces and higher-dimensional planes. For lines on smooth hypersurfaces sharper bounds are in [SchemeOfLinesSharpBounds](../SchemeOfLinesSharpBounds/README.md).

## Reading notes

- Labels such as `t:fano`, `t:stacks`, `t:lines`, `t:h10lines`, `t:compact` are the labels of hexagon:2612.00619: the full line scheme theorem, preservation of bounded-degree stable maps, the line-chain theorem, the equivalence of rational lines with Hilbert's tenth problem over Q, and the compactification theorem. Line numbers quoted with them refer to the TeX source of that paper; line numbers quoted with other papers refer to their arXiv sources.
- "PROVED MODULO X" means: a complete argument is written here that uses the published statement X as a black box.
- In the tables of candidates set aside, K0 means prior art, K1 a known theorem that refutes or trivializes the candidate, K2 a dimension or parameter count, K3 a small explicit case.
- Encodings matter. In the complexity statements the marks are given by a word or by Mordell–Weil coordinates. Their explicit projective coordinates have exponentially many digits, and hardness with that encoding is open.

## Examined and set aside

- A universal single symmetric tensor of fixed order (S1).
- Direct simulation of counter or stack machines on an abelian variety (the nonzero test is not a closed condition).
- Universality of rank-one loci as a new statement (Mumford 1970); membership in groups of isotropies and orbit problems (Mikhailova 1958 renamed); min-rank over Q (Buss–Frandsen–Shallit, Shitov); matrix-product-state formulations (Kliesch–Gross–Eisert; De las Cuevas et al.); tensor isomorphism over Q as a target for Hilbert's tenth problem (the transporter is a torsor under a linear group).
- A stand-alone "undecidable over C" theorem: it is part (2) of the line-chain theorem restated.
- Integral planes over Z (same as over Q); a fixed order over a finite field (Chevalley–Warning makes large instances trivially positive).
- Lines over Q(t), C(t₁,t₂), F_q(t) by the methods tried: see [FieldsAndBounds](FieldsAndBounds.md).

## Open

1. An S-machine inside the fixed bilinear map: time-faithful order-3 tensors and the NP / NEXP classification for zero-graph connectivity.
2. Linear per-input faithfulness, chain length ≍ T_M(u) + |u|.
3. A genuine smoothness condition at order 3: the zero locus smooth of expected dimension, or a smooth complete intersection of quadrics with prescribed lines. Conciseness is the only nondegeneracy kept here.
4. Lines over Q(t), where Hilbert's tenth problem is known undecidable.
5. A single cubic form with c.e.-complete chain connectivity.
6. Hardness with explicit-coordinate marks; a PSPACE version; hardness of the bounded problem modulo p.

## Weakest steps

1. The per-input lower bound in Theorem B of [TimeFaithfulMachines](TimeFaithfulMachines.md) depends on reading the three-phase structure in the proof of Lemma 3.1 of Sapir–Birget–Rips, not only on its statement.
2. The ambient dimension N = 45 quoted in [TimeFaithfulMachines](TimeFaithfulMachines.md) is that chapter's own count and has not been rechecked.
3. Theorem B′ there depends on a 2023 preprint.
4. Denef's 1978 paper was not obtained; its theorem is used as restated by Moret-Bailly.
5. Everything on smooth hypersurfaces rests on the bounded-degree theorem of 2612.00619.
6. The nilpotent-group corollary and the bilinear machine theorem were checked against the literature with one or two queries only.

## Credits

Nies–Sorbi (finitely presented group with uniformly effectively inseparable word problem); Mikhailova (fibre products in F × F); Sapir–Birget–Rips and Birget–Ol'shanskii–Rips–Sapir (S-machines, Dehn functions); Chornomaz–Wagner (quasilinear S-machines, arXiv:2304.07603); Ol'shanskii–Sapir (distortion and Dehn functions); Faltings (Mordell–Lang); Denef, Moret-Bailly, Poonen (Hilbert's tenth problem over function fields; projective versus affine); Salehi Golsefidy–Varjú (expansion in perfect groups); Shitov (tensor rank and polynomial systems); Bogopolski–Martino–Ventura (orbit undecidability); Mumford (varieties cut out by quadrics); hexagon:2612.00619 for the theorems extended here.
