# Bounded-degree universality — proofs

Informal, not independently audited. `K` always denotes an **infinite** field unless said
otherwise. The only external theorem beyond the classical citations is Bhargava–Burungale,
"ℤ is Diophantine in ℚ" (arXiv:2611.16130), used in Corollary 3 as a proved theorem.

## 0. Definitions

**Line-scheme, faithful realisation.** A line-scheme `S = (𝒫, ℒ, I)` is a finite set of points
`𝒫`, a finite set of lines `ℒ`, and an incidence relation `I ⊆ 𝒫 × ℒ`. A faithful realisation
over a field `K` assigns a point `x_p ∈ P²(K)` to every `p ∈ 𝒫` and a line `y_ℓ ⊂ P²(K)` to
every `ℓ ∈ ℒ` so that:

- `x_p ∈ y_ℓ` exactly when `(p, ℓ) ∈ I`;
- `x_p ≠ x_q` for `p ≠ q`;
- `y_ℓ ≠ y_m` for `ℓ ≠ m`.

This is the notion of LineSchemeRecognitionDichotomy `3efa3e5`. It is self-dual: swapping
points and lines and applying projective duality takes faithful realisations to faithful
realisations. The **point-degree** of `p` is `deg p = #{ℓ : (p,ℓ) ∈ I}`, and
`D(S) = max_p deg p`.

**Frame value.** Let `A, B, U, V` be four distinct points on a line `λ`. Their frame value
`fv(A,B,U;V) ∈ K ∖ {0,1}` is the image of `V` under the unique projective isomorphism
`λ → P¹` sending `A ↦ 0`, `B ↦ ∞`, `U ↦ 1`. It is the cross-ratio, in one fixed convention.

**Fact 0.1 (invariance).** A projective isomorphism `σ : λ → μ` satisfies
`fv(σA,σB,σU;σV) = fv(A,B,U;V)`. Conversely, two ordered quadruples with equal frame value
are related by a unique projective isomorphism. Every value in `K ∖ {0,1}` occurs.

**Fact 0.2 (anharmonic readings).** Reordering `(A,B,U,V)` changes the frame value by one of
the six maps `t, 1/t, 1−t, 1/(1−t), t/(t−1), (t−1)/t`, and each of the six occurs. For
example, `fv(B,A,U;V) = 1/fv(A,B,U;V)` and `fv(U,B,A;V) = 1 − fv(A,B,U;V)`.

**Fact 0.3 (multiplication identity).** For five distinct collinear points `A, B, U, P, Q`,

```
fv(A,B,U;Q) = fv(A,B,U;P) · fv(A,B,P;Q).
```

*Proof.* Take the chart `A = 0`, `B = ∞`, `U = 1`, with `P = p` and `Q = q`. The map fixing
`0` and `∞` and sending `p ↦ 1` is `x ↦ x/p`, so `fv(A,B,P;Q) = q/p`. ∎

Conversely, given `b, c ∈ K ∖ {0,1}` with `b ≠ c`, the points `0, ∞, 1, b, c` are five
distinct points. Their three readings `β = fv(A,B,U;P) = b`, `α = fv(A,B,P;Q) = c/b` and
`γ = fv(A,B,U;Q) = c` all lie in `K ∖ {0,1}`. Five distinct points occur exactly when
`α, β, γ ∉ {0,1}`.

**Fact 0.4 (perspectivity).** Let `λ ≠ μ` be lines and `Z` a point on neither. The map
`X ↦ ZX ∩ μ` is a projective isomorphism `λ → μ`. A projective isomorphism between distinct
lines is a perspectivity exactly when it fixes the point `λ ∩ μ`. This is classical
(e.g. Coxeter, *Projective Geometry*, §4).

## 1. The gadgets

**Ports.** A *port* is an ordered quadruple of distinct collinear declared points, and its
value is `fv` of the quadruple.

- A **wire** is a declared line `w` carrying exactly four declared points `W_1, …, W_4`. Its
  port, in any of the six anharmonic orderings of Fact 0.2, has value `ψ(v)`, where `v` is
  the value of the wire.
- A **multiplication line** is a declared line `g` carrying exactly five declared points
  `A, B, U, P, Q`. It has three ports, `β = (A,B,U,P)`, `α = (A,B,P,Q)` and
  `γ = (A,B,U,Q)`, and by Fact 0.3 every realisation satisfies `γ = β·α`.

**Relay.** A relay joins a port `H = (H_1..H_4)` on a line `h` to a port
`G = (G_1..G_4)` on a line `g ≠ h`. It consists of the following declared objects:

- a relay line `r` with four new points `R_1..R_4`;
- a centre `Z_1` with four declared 3-point lines (rays) `{Z_1, H_k, R_k}`;
- a centre `Z_2` with four rays `{Z_2, R_k, G_k}`.

*Soundness of a relay.* In a faithful realisation, `Z_1` lies on neither `h` nor `r`,
because those incidences are undeclared. The ray through `Z_1` and `H_k` meets `r` in
exactly one point, and that point is `R_k`. Hence `(R_k) = π_1(H_k)` for the perspectivity
`π_1 : h → r` with centre `Z_1`. In the same way `(G_k) = π_2(R_k)`. By Fact 0.1,
`fv(H) = fv(G)`. **A relay forces equality of port values.** Composing it with an
anharmonic reordering of `H` forces `fv(G) = ψ(fv(H))`.

*Constructibility of a relay (Lemma 1.1).* Suppose the lines `h ≠ g` and the ports `H`, `G`
are already placed, and `fv(H) = fv(G)`. Then a relay realising the link exists. Its
parameters range over an irreducible 3-dimensional rational family, and `Z_2` ranges over a
dense open subset of `P²`.

*Proof.* Let `σ : h → g` be the projective isomorphism with `σ(H_k) = G_k`; it exists by
Fact 0.1. Pick `X ∈ g` with `X ≠ h ∩ g`, `X ∉ G` and `σ⁻¹(X) ∉ H`, and put `Y = σ⁻¹(X) ∈ h`.
Then `Y ≠ X`, because `X ∉ h`. Pick `Z_1` on the line `XY`, other than `X` and `Y`. Pick a
line `r` through `X`, other than `g` and `XY`. Then `Z_1` lies on neither `h` nor `r`. Let
`π_1 : h → r` be the perspectivity from `Z_1` and put `R_k = π_1(H_k)`. Since `Z_1, Y, X`
are collinear, `π_1(Y) = X`. The isomorphism `τ = σ ∘ π_1⁻¹ : r → g` sends
`X = π_1(Y) ↦ σ(Y) = X`, so it fixes `r ∩ g = X`. By Fact 0.4, `τ` is a perspectivity with
some centre `Z_2`, and `τ(R_k) = G_k`. Also `R_k ≠ G_k`, since equality would force
`R_k = X`, that is `H_k = Y`, which was excluded.

The parameters `(X, Z_1, r)` range over a tower of open subsets of `A¹`-bundles, which is
irreducible and rational. The construction is symmetric under `h ↔ g`: reversing the relay
exchanges `Z_1` and `Z_2`. As `X` and `Z_1` vary, `Z_1` sweeps an open subset of `P²`, so by
symmetry `Z_2` does as well. ∎

**Degree bookkeeping.**

- A relay adds exactly one ray at each of the four points of each port it joins.
- Its own points `R_k` have degree 3: the line `r` and two rays.
- Its centres have degree 4.
- Every ray has 3 points, the relay line 4, a wire 4, and a multiplication line 5.

Hence:

- a wire point on `w` with at most 3 incident relays has degree `1 + 3 ≤ 4`;
- on a multiplication line with one relay per port, `A` and `B` lie in all three ports and
  have degree `1 + 3 = 4`, while `U` (ports `β, γ`), `P` (`β, α`) and `Q` (`α, γ`) have
  degree `1 + 2 = 3`.

**Every point has degree at most 4.** ∎(bookkeeping)

## 2. The masked straight-line normal form

Fix `F = {f_1, …, f_r} ⊂ ℤ[x_1, …, x_n]`. We build a finite **value program** `Φ_F` whose
variables are meant to range over `K ∖ {0,1}`. Its relations are of two kinds:

- *equality-up-to-anharmonic* `v' = ψ(v)`;
- *multiplication triples* `(β, α, γ)` with `γ = β·α`.

**Primitive variables:** `a_i`, `b_i` for `i ≤ n`, and `τ_j` for `j ≤ r`. These are free.
The intended meaning is `x_i = a_i − b_i`.

**Subroutines.** Each is a constant number of triples and twists.

- `Mul(u, z)`: one triple `(u, z, u·z)`.
- `Neg(u)`: a triple whose `β` is the twist `1 − u` and whose `α` is the twist `u/(u−1)`.
  Its `γ` equals `(1−u)·u/(u−1) = −u`.
- `P1(u)`: the twist `1 − Neg(u) = u + 1`.
- `M1(u)`: `Neg(1 − u) = u − 1`.
- `Add(R, T)`:
  1. a triple `(R, q, T)`, so that `q = T/R`;
  2. `n = Neg(q)`;
  3. `m = 1 − n` (twist), so `m = 1 + q`;
  4. a triple `(R, m, s)`, so that `s = R·(1 + q) = R + T`.

**Program for `f_j`.** Expand `f_j(a − b)` as a polynomial in `(a, b)`:
`f_j(a−b) = c_0 + Σ_μ c_μ μ`, where the sum runs over monomials `μ` of degree at least 1.

1. Compute each monomial `μ = z_1 ⋯ z_k`, with each `z_l ∈ {a_i, b_i}`, by a chain of `Mul`.
2. Start a running sum `R := τ_j`.
3. For each `μ`, apply `|c_μ|` times `R := Add(R, μ)` if `c_μ > 0`, or `R := Add(R, Neg(μ))`
   if `c_μ < 0`.
4. Apply `|c_0|` times `P1` or `M1`, according to the sign of `c_0`.
5. Impose the final relation `R_fin = τ_j`.

**Lemma 2.1 (soundness).** Suppose an assignment in `K ∖ {0,1}` satisfies `Φ_F`. Then
`x_i := a_i − b_i` is a common zero of `F`.

*Proof.* Every relation is a field identity among nonzero quantities, and every division
used is by a variable that is `≠ 0`. By induction along the program,
`R_fin = τ_j + f_j(a − b)`, and `R_fin = τ_j` then gives `f_j(x) = 0`. ∎

**Lemma 2.2 (completeness).** Suppose `ξ ∈ K^n` is a common zero of `F`. Then `Φ_F` has a
solution in `K ∖ {0,1}`.

*Proof.* Put `b_i = a_i − ξ_i`, with `a` and `τ` free. Every program variable is then a
rational function of `(a, τ)`. We check that none is identically `0` or `1`. Then, since
`K` is infinite, some `(a, τ) ∈ K^{n+r}` avoids the finitely many proper hypersurfaces
`{v = 0}`, `{v = 1}` and `{denominator = 0}`, and that point gives the solution.

- `a_i` and `b_i = a_i − ξ_i` are nonconstant linear polynomials.
- Monomials and their partial products are products of these, so they are nonconstant
  polynomials.
- A twist `ψ(u)` of a nonconstant `u` is nonconstant, and it is never identically `0` or `1`,
  because `ψ` is a bijection of `P¹` and `u` takes infinitely many values.
- `Neg(u) = −u` is nonconstant.
- Invariant: every running sum has the form `R = τ_j + G(a)`, where `G` does not involve
  `τ_j`. In `Add(R, T)` the term `T = ±μ(a)` is nonzero and free of `τ_j`. Hence
  `q = T/(τ_j + G)`, `n = −q`, `m = (τ_j + G + T)/(τ_j + G)` and `s = τ_j + G + T` are all
  nonconstant in `τ_j`.
- `P1` and `M1` act on values `τ_j + G ± k`, again nonconstant.
- Finally `R_fin = τ_j + f_j(ξ) = τ_j`, so the last relation holds identically. ∎

The program never needs the values `0`, `1` or `−1` as constants, and it works in every
characteristic. In characteristic 2, `Neg` is the identity on values and its triple is
still nondegenerate.

## 3. From the program to a scheme `S_F`

For each program variable `v`, let `k_v` be the number of relation-slots in which `v`
occurs. Build a **copy path** of wire lines `w_v^{(1)}, …, w_v^{(k_v)}`, consecutive ones
joined by identity relays. Attach each occurrence of `v` to its own wire of the path by a
relay. An occurrence is either a port of a multiplication line, read through the required
anharmonic twist, or one side of an equality relation, in which case the relay joins two
copy paths directly. Each multiplication triple becomes one multiplication line with one
relay per port.

Every wire then has at most 3 incident relays: at most 2 path neighbours and 1 occurrence.
By §1, **every point of `S_F` has degree at most 4**, and every line has at most 5 points.
The construction is explicit and polynomial in the size of `Φ_F`, and it does not depend on
`K`.

## 4. Proof of Theorem 1

**(Realisation ⇒ solution.)** In a faithful realisation, every wire and every
multiplication line carries distinct collinear points, so every port value lies in
`K ∖ {0,1}`. Relays force the equalities-up-to-twist (§1), and multiplication lines force
`γ = β·α` (Fact 0.3). Hence the port values satisfy `Φ_F`, and Lemma 2.1 gives a zero of `F`.

**(Solution ⇒ realisation.)** Take a solution of `Φ_F` from Lemma 2.2, with its parameters
`(a, τ)` generic. Build the realisation in three stages:

1. **Place the nodes.** Fix a standard model of each wire (points `0, ∞, 1, v`) and of each
   multiplication line (`0, ∞, 1, b, c`). Apply to each model an independent generic
   `γ_w ∈ PGL_3(K)`.
2. **Place the relays.** Taking the relays in any order, construct each one by Lemma 1.1
   with generic parameters.
3. **Check.** All declared incidences hold by construction.

*Faithfulness (genericity lemma).* The total parameter space `Π` is a product of open
subsets of `PGL_3`, the relay parameter families, and the value parameters. It is
irreducible and rational, so its `K`-points are Zariski-dense, because `K` is infinite. Each
faithfulness requirement is a condition "some polynomial `≠ 0`": an undeclared incidence
fails, two points differ, or two lines differ. It therefore suffices to show that no such
condition holds identically on `Π`. Go through the elements in construction order and
compare each new element with everything built before it.

- **Node versus node.** Distinct nodes carry independent `γ_w`. Moving one node by a generic
  projective transformation moves its points off any fixed line and its line off any fixed
  point. Within a node, the points are distinct because the values avoid `0` and `1`.
- **Relay element versus earlier elements.**
  - `Z_1` sweeps an open subset of `P²` (Lemma 1.1), and so does `Z_2`. So each avoids every
    earlier line and point, and the rays through it avoid every earlier point other than the
    one point they are meant to contain.
  - The line `r` is a generic line through `X`, and `X` is a generic point of `g` that is not
    a declared point. So `r` avoids every earlier declared point and differs from every
    earlier line.
  - With `X` and `Z_1` fixed, rotating `r` about `X` moves `R_k` along `Z_1H_k`, and
    `R_k = X` is excluded. So `R_k` lies on an earlier line `ℓ` only for a proper set of
    `r`. The one exception would be `ℓ = Z_1H_k`, which is impossible because `Z_1` lies on
    no earlier line.
  - In the same way `R_k` differs from earlier points, and `G_k` lies on no earlier ray
    except its own.
- **Inside one relay.** The relay's own points (`R_1..R_4`, `Z_1`, `Z_2`) are pairwise
  distinct, and no undeclared incidence occurs among its own lines, for generic parameters.
  Each such coincidence is a proper condition that already fails in the explicit
  construction of Lemma 1.1, for instance `R_k ≠ G_k` and `Z_i` lying on neither end line.

Hence a generic point of `Π(K)` is a faithful realisation. ∎(Theorem 1)

## 5. Corollaries

**Corollary 2 (relativised wall).** Let `K` be infinite. Realisability of schemes of
point-degree at most 4 over `K` is many-one equivalent to `Th_∃⁰(K)`, and so is
realisability with no degree bound.

*Proof.*

- *Lower bound.* An existential sentence `∃x̄ φ`, with `φ` a positive Boolean combination of
  equations and inequations over ℤ, is first rewritten as one system `F` over ℤ. Use
  products for disjunctions, the Rabinowitsch trick `u ≠ 0 ⟺ ∃w (uw = 1)` for inequations,
  and sums of products for conjunctions of disjunctions. Theorem 1 then applies to `F`.
- *Upper bound.* A faithful realisation of `S` is a witness for an existential sentence
  `φ_S` with integer coefficients. The incidences are bilinear equations. The conditions
  "nonzero vector" and "distinct directions" are disjunctions of nonvanishing minors, which
  are existential by Rabinowitsch. ∎

**Corollary 3 (threshold).** Realisability of point-degree-at-most-2 schemes over infinite
fields is decided in linear time, uniformly in `K` (`3efa3e5`, Theorem 1). By Corollary 2,
degree at most 4 already captures all of `Th_∃⁰(K)`. So for any infinite `K` whose
`Th_∃⁰(K)` is not decidable in linear time, the least point-degree at which realisability
becomes as hard as `Th_∃⁰(K)` is 3 or 4.

Take `K = ℚ`. By Corollary 2, realisability of point-degree-at-most-4 line-schemes over ℚ
is many-one equivalent to Hilbert's tenth problem over ℚ. By Bhargava–Burungale (ℤ is
Diophantine in ℚ, arXiv:2611.16130), `Th_∃⁰(ℚ)` is Σ⁰₁-complete. Hence realisability of
point-degree-at-most-4 line-schemes over ℚ is undecidable, and in fact Σ⁰₁-complete,
unconditionally.

**Corollary 4 (duality).** Dualising `S_F` gives schemes with at most 4 points per line and
at most 5 lines per point, and these are universal in the same sense.

## 6. Degree 3: what is known, and why this method stops at 4

**Degree 3 is not trivial.** Each of the following has point-degree at most 3.

- The Fano plane, a 7₃ configuration, is faithfully realisable exactly in characteristic 2.
- The non-Pappus configuration is realisable over no commutative field.
- MacLane's 8₃ configuration, also known as the Möbius–Kantor configuration, requires a root
  of `z² − z + 1`. In characteristic 0 it is realisable exactly over fields containing a
  primitive cube root of unity.

So degree-3 realisability can force the characteristic and force algebraic numbers. Unlike
degree 2, it is not "always yes".

**Why the cross-ratio calculus needs 4.**

1. Every link between ports is a composite of perspectivities. A perspectivity between
   distinct lines either has a 4-ray centre, or fixes a declared shared point and uses a
   3-ray centre. In the second case the shared point lies on both lines and inherits the
   link-load of both, so its degree is at least 2 plus the other links on each side.
   Either way, **each link adds at least one line at each of the four points of each port it
   joins**.
2. A multiplicative identity `x·y = z` among cross-ratios of points on one line must, by
   unique factorisation of the difference factors `(p_i − p_j)`, involve two points common
   to all three quadruples. Each cross-ratio is a product of four such factors, and
   cancellation propagates around the 4-cycle of factors. Those two points carry 3 links,
   hence have degree at least 4.
3. Fan-out also needs a port joined to three links.

So any proof of degree-3 universality must use genuinely two-dimensional gadgets, of the
MacLane or Desargues type, rather than one-dimensional cross-ratio transport. Whether such
gadgets exist in general is **open**.

## 7. Corrections to earlier packages

- **"Concurrence degree" read as polynomial degree.** RealisabilityRecognitionDichotomy
  `f85aaa9` §0 defines it as the maximal degree of a non-removable equation. Read that way,
  the island fails. Every finite system over ℤ is equivalent, by introducing variables
  `y = x_i x_j`, to a system of polynomials of degree at most 2. So polynomial degree at most
  2 is as hard as `Th_∃⁰(K)`. The decidable island is the **combinatorial** point-degree at
  most 2, as in `3efa3e5`, and it is linear-time and always "yes" once the combinatorial test
  passes. It is not a "conic arithmetic" phenomenon.
- **Degree-3 hardness.** `f85aaa9` §3 and `aa09927` §2 assert that point-degree 3 is
  HTP-hard via von Staudt. The von Staudt number line has unbounded point-degree, exactly
  as `3efa3e5` §3 warns. The bounded-degree statement that is actually proved is Theorem 1,
  at degree 4. Over ℚ the Hilbert's-tenth-problem side is unconditional by
  Bhargava–Burungale (arXiv:2611.16130), so the only remaining gap is bounded point-degree
  universality at exactly 3.
- **The "characteristic-p face".** Boege–Yashfe (arXiv:2607.14907) concerns *algebraic*
  matroids, that is, transcendence-degree rank functions. It is not linear realisability
  over `F_p(x)`, so it is not a face of this wall. The linear problem over `F_p(t)` is, by
  Corollary 2, `Th_∃⁰(F_p(t))`, the integer-coefficient existential theory with no constant
  for `t`. Its decidability is, as far as we know, open.
