# Antiholomorphic coordinates over smooth function rings

**Status: written proof, not independently audited.** Elementary analysis (Taylor expansion, a gauge transformation, unique continuation for a first-order elliptic equation, a Schwarz-function argument). The unconditional question remains open.

## Question

On R = C^∞(C) or C^ω(C) with the constant z and the operator ∂̄ = ∂/∂z̄, the ring O(C) of entire functions is the Diophantine subring ker ∂̄, so a decision procedure would solve Hilbert's tenth problem over O(C), which is open. Is (R, z, ∂̄) undecidable? An earlier package (WirtingerDerivativesOverSmoothFunctionRings) observed that z̄ itself is not available: one only has the class W = {w : ∂̄w = 1} = z̄ + O(C), and for the zero-free member w = z̄ − z + 1 the eigenvalue equation w∂̄f = λf has nonzero solutions for every λ.

## Results

| Statement | Verdict | Where |
|---|---|---|
| For w = z̄ + h with h entire, Z(w) is discrete unless h = −az − b with \|a\| = 1 | proved | Lemma 1.1 |
| If w ∈ W has a nondegenerate zero p (w(p) = 0, \|h'(p)\| ≠ 1) and f ≢ 0 near p solves w∂̄f = λf, then λ ∈ N | proved | Lemmas 2.1, 2.2 |
| (R, z, ∂̄, w₀) is undecidable for every named w₀ ∈ W with a nondegenerate zero (e.g. z̄, z̄ + z², z̄ + 2z) | proved | Thm 3.1 |
| (R, z, ∂̄) is undecidable as soon as some nonempty Diophantine set of such w (each also taking the value 1) exists; in particular if z̄ is Diophantine | proved (conditional form) | Cor 3.2, Red 4.1 |
| (R, z, ∂̄) itself | open; monotonicity obstruction: zero-free elements of W satisfy every condition tried | Obstr 4.2 |

## The mechanism

At a nondegenerate zero p of w, the operator w∂̄ acts on the lowest homogeneous Taylor term of f as (ζ̄ + aζ)∂_ζ̄ (ζ = z − p, a = h'(p)), which is triangular with eigenvalues 0, 1, …, d. A gauge factor (wζ)^λ (index −1) or (w/ζ)^λ (index +1) shows that a solution flat at p vanishes near p, and unique continuation on the connected complement of the discrete zero set (Lemma 1.1) then transports the normalisation f = 1 at a point where w = c₀ to the point p. So every eigenvalue is a natural number, and every natural number n is attained by f = (w/c₀)^n. The ladder lemma of the earlier packages gives undecidability.

So the earlier counterexample was not an accident of the chosen w but the only way to fail: the problem "decide (R, z, ∂̄)" reduces to "existentially force an element of z̄ + O(C) to have a nondegenerate zero". Every existential condition satisfied by z̄ that we tried is also satisfied by a zero-free element, since zero-free elements are units and divisibility and solvability only get easier for units.

## Known versus new

- KNOWN: Cauchy–Riemann, Picard, unique continuation for ∂̄ with smooth coefficients, the Schwarz-function argument, DPRM; the earlier package's Diophantine copy of O(C) and its killed example.
- NEW as far as we found (not found in the literature): Lemma 2.1, Theorem 3.1 and the reduction of the open question to forcing a nondegenerate zero.

## Open questions

1. Is z̄, or any nonempty set of elements of z̄ + O(C) with a nondegenerate zero, Diophantine in (R, z, ∂̄)?
2. The degenerate case: if all zeros of w are degenerate (e.g. w = z̄ − z, zero set a line), what is the eigenvalue set of w∂̄?
3. Does the answer differ between C^∞(C) and C^ω(C)?

## Credits

Matiyasevich, Robinson, Davis, Putnam (DPRM). Picard's little theorem. The Schwarz function of a real-analytic arc (Davis, *The Schwarz function and its applications*).
