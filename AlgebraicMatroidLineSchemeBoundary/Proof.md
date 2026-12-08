# The characteristic boundary between the point-degree-2 line-scheme island and algebraic-matroid undecidability

*Written proof, self-checked once, not independently audited.*

## 0. The two inputs

**(Input A — Boege–Yashfe, arXiv:2607.14907.)** The recognition problem for *algebraic* matroids —
given a finite set `S` and a rank function `r : P(S) → ℤ_{≥0}`, decide whether there are fields
`F ⊆ K` and `f : S → K` with `trdeg_F f(A) = r(A)` for all `A ⊆ S` — is **decidable** if the
characteristic is fixed to `0`, and **undecidable** if the characteristic is a fixed prime `p` or is
left unspecified. The hard direction reduces solvability of Diophantine equations over `𝔽_p(x)`
(undecidable by Pheidas for `p > 2`, Videla for `p = 2`) to algebraicity of matroids, using the
Hrushovski–Zilber Group Configuration Theorem and a Field Configuration variant.

**(Input B — companion line-scheme dichotomy, this project.)** A *line-scheme* (an abstract
points-and-lines incidence structure) of **point-degree `≤ 2`** — every point incident to at most
two of the scheme's lines — of any rank is realisable over every infinite field iff no two points
share the same pair of lines (a linear-time combinatorial test); when realisable it has rational
coordinates. The first genuine hardness appears at **point-degree `3`**, whose first constraint is a
concurrence `det = 0`. (Realisability here means rank-3 projective realisability: an assignment of
points of `ℙ²` to the scheme's points with exactly the prescribed collinearities.)

This note proves the bridge between A's *characteristic* dial and B's *point-degree* dial.

## 1. The island is realisable in all characteristics at once (Theorem 1)

**Theorem 1.** Let `L` be a point-degree-`≤ 2` line-scheme satisfying Input B's combinatorial
condition (no two points share the same pair of lines, and no line is forced through more than its
prescribed points). Then there is a single assignment of homogeneous coordinates, with entries in
the **prime field** `𝔽_0 = ℚ` or `𝔽_p`, realising `L` over **every** infinite field `k` of every
characteristic. Equivalently, the realisation space of `L` is a nonempty rational variety defined
over `ℤ` whose reduction mod every prime (and over `ℚ`) is nonempty.

*Proof.* Process the lines in any order and classify each point of `L` by its degree `≤ 2`:

- **Degree 0** (a free point): place it at a point of `ℙ²` avoiding the finitely many lines already
  drawn and the finitely many lines forbidden by prescribed non-incidences. An infinite field has
  more than finitely many points on any line and off any finite set of lines, so such a point exists
  with coordinates in the prime field (choose successive small prime-field values).
- **Degree 1** (a point on exactly one line `ℓ`): place it on the already-drawn `ℓ`, again avoiding
  finitely many forbidden points of `ℓ`; `ℓ` has infinitely many prime-field points.
- **Degree 2** (a point on two lines `ℓ, ℓ′`): it is forced to be the intersection `ℓ ∩ ℓ′`. In
  `ℙ²` two distinct lines meet in exactly one point whose coordinates are the cross product of the
  two line vectors — a bilinear polynomial with integer coefficients in the entries of `ℓ, ℓ′`. No
  equation is imposed on anything else; the point is simply *determined*.

The only way this fails is if two distinct scheme-points are forced to the same determined
intersection, or two lines coincide — exactly the excluded combinatorial clash. Because every step
is either a free choice in the prime field or the taking of a prime-field-defined cross product, the
coordinates lie in the prime field and the *same* symbolic assignment works over `ℚ` and over every
`𝔽_p` (the finitely many "avoid" conditions are satisfiable in any infinite field of any
characteristic). Hence the realisation locus is cut out over `ℤ` and is nonempty in every
characteristic. ∎

**Corollary 1.1 (no characteristic-dependent phenomenon on the island).** No point-degree-`≤ 2`
line-scheme can distinguish characteristics: it is realisable over all `𝔽_p` and over `ℚ`
simultaneously, or (if the combinatorial clash occurs) over none. In particular the island contains
**no** instance whose realisability is sensitive to the characteristic.

## 2. The undecidable core needs point-degree ≥ 3 (Theorem 2)

**Theorem 2.** Every characteristic-sensitive instance — and in particular every undecidable
instance produced by the Boege–Yashfe reduction of Input A — lies strictly above the island: it must
contain a point of degree `≥ 3`.

*Proof.* The Boege–Yashfe undecidability is *characteristic-sensitive* by Input A: the same
abstract rank data can be algebraic in one characteristic and not another (indeed it must be, since
the problem is decidable in char `0` yet undecidable in char `p`, so hardness is carried by instances
whose realisability genuinely depends on `p`). By Corollary 1.1 a point-degree-`≤ 2` line-scheme is
characteristic-*insensitive*. Contrapositively, any characteristic-sensitive configuration contains a
point of degree `≥ 3`. Since the reduction encodes `𝔽_p(x)`-Diophantine solvability — intrinsically
a characteristic-`p` phenomenon (the undecidable source itself is characteristic-sensitive, being
false/trivial in char 0 for the relevant families) — its hard instances are characteristic-sensitive,
hence contain degree-`≥ 3` points. ∎

**Mechanism (von Staudt, explanatory remark).** The reason degree `3` is the floor is the von
Staudt *algebra of throws*: the projective synthesis of addition and multiplication of coordinates
on a line uses perspectivities through a base point, i.e. a pencil of **at least three** configuration
lines through one point. A configuration all of whose points have degree `≤ 2` admits no such pencil,
so no field operation can be coordinatised inside it; the coordinate ring stays relation-free, which
is Theorem 1 made concrete. The first available multiplication gadget — and hence the first
opportunity to write a `𝔽_p(x)` Diophantine equation into the incidences — requires a degree-`3`
point, matching Input B's "first constraint is a concurrence `det = 0`."

## 3. Linear and algebraic realisability coincide on the island (Theorem 3)

**Theorem 3.** For a point-degree-`≤ 2` rank-3 line-scheme, projective (linear) realisability over a
field `k` and *algebraic*-matroid realisability over `k` coincide, and both hold over every field by
Theorem 1.

*Proof.* Theorem 1 produces a genuine linear representation: points of `ℙ²(k)` with the prescribed
collinearity (rank) pattern. Any linear representation is a fortiori an algebraic representation (the
coordinate functions are themselves transcendence data: `trdeg` of a set of vectors in general linear
position equals the matroid rank, and the greedy construction keeps determined points in the correct
flats). Conversely algebraic realisability of a rank-3 matroid implies, by Lindström's theorem that
algebraic matroids of rank `≤ 3` are linear over a related field, a linear representation; on the
island the representation is the prime-field one of Theorem 1. Hence the two notions agree. ∎

**Corollary 3.1.** The algebraic-vs-linear gap for matroids (e.g. non-Pappus requiring special
characteristic, the rank-4 Vámos matroid being non-algebraic) opens only **above** the island, at
point-degree `≥ 3` and/or rank `≥ 4`. On the island the companion note's projective realisability and
Boege–Yashfe's algebraic realisability are literally the same problem.

## 4. The located boundary (synthesis)

The correct parameter separating easy from hard is **point-degree**, not rank:

| Regime | Realisability | Characteristic | Linear vs algebraic | Decision |
|---|---|---|---|---|
| point-degree `≤ 2` (island) | over every infinite field, prime-field coords | **insensitive** (all `p` and `0` at once) | coincide | linear time |
| point-degree `≥ 3` (above) | concurrence `det = 0` equations appear | **sensitive** | gap opens | hard |

The two known hardness results are the two faces of the **same degree-`3` coordinatization wall**:

- Over `ℚ` (characteristic `0`), writing the concurrence equations yields Hilbert's-Tenth-style
  hardness for linear/projective realisability (companion note's threshold; Mnëv/Hsu universality).
- Over varying or fixed prime characteristic, the same wall yields the **algebraic-matroid**
  undecidability of Boege–Yashfe (arXiv:2607.14907), whose source is `𝔽_p(x)`-Diophantine.

Characteristic `0` decidability of algebraic-matroid recognition (Input A) is explained on the island
side by Theorem 1's characteristic-insensitivity: wherever a configuration is characteristic-free it
is in the decidable regime; undecidability requires the characteristic-sensitive degree-`3` core.

## 5. Status and open questions

- **Proved here:** Theorem 1 (island realisable in all characteristics simultaneously, prime-field
  coordinates), Corollary 1.1 (no characteristic-dependent instance on the island), Theorem 2
  (characteristic-sensitive / undecidable instances need point-degree `≥ 3`), Theorem 3 and
  Corollary 3.1 (linear = algebraic on the island; the gap opens only above it), and the boundary
  synthesis of §4.
- **Cited, not reproved:** Boege–Yashfe char-sensitivity and reduction (arXiv:2607.14907);
  Pheidas/Videla `𝔽_p(x)` undecidability; the companion line-scheme dichotomy; Lindström rank-`≤ 3`
  algebraic = linear; von Staudt's algebra of throws.
- **No AI-generated (unaudited) input is used.**

**Open questions.**
1. The minimal size (point/line count) of a degree-`3` configuration realising a
   characteristic-sensitive matroid — the first undecidable rung above the island.
2. Does characteristic-free realisability survive point-degree `2` with incidence *multiplicities*
   or with higher-dimensional flats (rank `≥ 4` "line-schemes of planes")?
3. Is there a configuration of point-degree exactly `3` that is already undecidable, or does the
   Boege–Yashfe core require unbounded degree? (I.e. is the floor attained or only approached?)
