# Desargues forcing, kernel-checked: the formal proof

Status: formal (Lean 4, Mathlib), kernel-checked; the file is `DesarguesWall.lean`. This note describes the proof; the Lean source is authoritative.

## 1. Model

Points and lines are nonzero vectors of K³. Incidence is `a ⬝ᵥ ℓ = 0`; equality of points (lines) is vanishing of the cross product. Collinearity is the vanishing determinant `a ⬝ᵥ (b ⨯₃ c)`. This is exactly P²(K) in homogeneous coordinates. Every statement is invariant under rescaling representatives.

Basic facts, all over an arbitrary field:
- `eq_smul_of_cross_eq_zero`: a × b = 0 and b ≠ 0 give a = c·b. This comes from Mathlib's `crossProduct_ne_zero_iff_linearIndependent`.
- `eq_smul_cross_of_dot`: a covector vanishing on independent a, b is a multiple of a × b. Use ℓ × (a × b) = (ℓ·b)a − (a·ℓ)b.
- `cross_ne_zero_of_sep`: if ℓ contains a ≠ 0 but not b, then a × b ≠ 0. This is the only way distinctness is ever derived.
- `mem_span_of_dot`: (a × b)·c = 0 with a ≠ 0 and a × b ≠ 0 gives c ∈ span(a, b).

## 2. Lemma 1.1 (`desargues_forcing`)

Hypotheses:
- the 27 incidences;
- o ≠ 0 and ℓ₁, ℓ₂, ℓ₃ ≠ 0;
- O ≠ P, Q, R;
- P, Q, R pairwise distinct, and P′, Q′, R′ pairwise distinct;
- PQX ≠ P′Q′X, QRY ≠ Q′R′Y and RPZ ≠ R′P′Z.

Proof.
1. From ℓ₁ ∋ O, P, P′ and O ≠ P we get p′ = αp + βo (`span_of_line`). Likewise q′ = α′q + β′o and r′ = α″r + β″o.
2. ℓ₄ = c₄(p × q) and ℓ₅ = c₅(p′ × q′), and x = k(ℓ₄ × ℓ₅) because ℓ₄ ≠ ℓ₅.
3. The identity `desargues_key`, checked by `ring` coordinatewise:

   (p × q) × ((αp + βo) × (α′q + β′o)) = (o·(p × q))·(αβ′p − βα′q).

4. So x, y and z are scalar multiples of A = αβ′p − βα′q, B = α′β″q − β′α″r and C = α″βr − β″αp. Moreover det(A, B, C) = 0 identically (`desargues_det`), since β″A + βB + β′C = 0.

The informal proof's steps (i)–(ii) are not needed: P, Q, R non-collinear, and O off the sides. In this formulation the degenerate cases are excluded by the distinctness of ℓ₄ and ℓ₅, which forces ℓ₄ × ℓ₅ ≠ 0.

## 3. Lemma 1.2 (`gadget_generic`, `withGadgets_complete`)

**Normalisation (`normalise`).** For distinct collinear points a, b, c, write b = αc + βa with α, β ≠ 0, and put x = −βa, z = αc. Then a, b, c are multiples of x, z − x, z.

**Parametrisation.** Take
- P = u, Q = u − x, R = u − z;
- P′ = v, Q′ = v − x, R′ = v − z;
- O = v − u.

The lines are:
- OPP′ = u × v, OQQ′ = (u − x) × (v − x), ORR′ = (u − z) × (v − z);
- PQX = u × x, P′Q′X = v × x;
- QRY = (u − x) × (u − z), Q′R′Y = (v − x) × (v − z);
- RPZ = u × z, R′P′Z = v × z.

All 27 incidences are polynomial identities (`gadget_inc`, `gadget_inc_old`). This parametrisation is equivalent to the source's (O, P, Q, P′) one, with the scalars absorbed into representatives.

**Conditions.** A faithful extension needs only non-incidences. Distinctness of every pair of points and lines then follows by separation, using these combinatorial facts, all checked by `decide`:
- every new point lies on one of OPP′, OQQ′, ORR′, which carry no old point;
- distinct gadget points are separated by a gadget line;
- distinct gadget lines are separated by a gadget point.

There are three kinds of non-incidence:
- new point off old line, `pt_new · ln_old ≠ 0`;
- new point off a non-declared gadget line, from the same or another gadget;
- old point off a gadget line on which it is not declared.

Each is a polynomial in the parameters of all gadgets (`IsPoly`, closed under +, −, ×, cross and dot).

**Each condition holds somewhere.**
- New point off an old line: each gadget point is a surjective affine function of (u, v) (`gPt_surj`).
- Internal: in the frame (x, z, n) with n·(x × z) ≠ 0, one of the four choices (u, v) ∈ {(z, n), (n, x), (n, 0), (0, n)} makes the value ±n·(x × z) (`internal_witness`, 42 cases).
- Point of another gadget: choose that gadget's line nonzero, then this gadget's point off it.
- Old point w off a line whose declared old point differs from w (`old_witness`). For the lines through no old point, use det(a, b, w) ≠ 0. For PQX, use u·(x × w) ≠ 0 with x ≠ w. For QRY, the line is −(u − x) × (z − x), so use (u − x)·((z − x) × w) ≠ 0 with Y ≠ w. Similarly for the others.

**Common witness (`exists_common_ne_zero`).** Each condition polynomial is nonzero. The product is nonzero since MvPolynomial over a field is a domain. Over an infinite field, `MvPolynomial.funext` gives a point where the product, hence every factor, is nonzero. This works in every characteristic, with no PGL₃ argument.

## 4. Corollary 1.3 and the reduction

- `chain_collinear`: induction along the chain, keeping two consecutive points on the line through the first two (`on_line_of_coll`).
- `virtualise S D`: keep the short lines, and add one gadget for each consecutive triple of each long line (`LongLines` lists its points injectively).
- Soundness: `withGadgets_sound`, then `chain_collinear` on each long line. The result is a weak realisation (`WeakRealisable`).
- Completeness: restrict a faithful realisation of S to the short lines. Triples on a long line are collinear (`coll_of_on_line`) and distinct. Then `withGadgets_complete` applies.
- `degree_three_reduction` composes these with the hypothesis `DegreeFourInput`. `realisable_dual_iff` is the self-duality used for Theorem B.

## 5. Relation to the informal source

- Lemma 1.1, Lemma 1.2 (in all characteristics, infinite fields), Cor. 1.3 and the S_F → T_F step: confirmed.
- The weak point "genericity table of Lemma 1.2" is now replaced by a machine-checked argument.
- The weak point "completeness of the inherited degree-4 construction" is isolated as the first half of `DegreeFourInput`.
- The source's soundness argument through relays is isolated as the second half.
- The char-2 issue in the size paragraph of Theorem A, found independently by the companion analyses, concerns the encoding of sentences into S_F. That is outside this formal scope and is not affected either way.
