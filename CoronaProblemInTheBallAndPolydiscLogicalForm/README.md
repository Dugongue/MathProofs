# The logical form of the corona problem in the ball and the polydisc

**Status: informal, not independently audited. The corona problem for H^∞ of the ball B_n and of the polydisc D^n, n ≥ 2, remains open.** Full proofs in [Proof.md](Proof.md).

Corona(Ω): every N-tuple f of bounded holomorphic functions with Σ|f_j| ≥ δ > 0 on Ω has bounded holomorphic g with Σ f_j g_j = 1. Equivalently (Gelfand), Ω is dense in the maximal ideal space of H^∞(Ω). As written, Corona quantifies over all data and all solutions, which suggests a projective statement. This package computes its real position, removes the one feature that keeps it above arithmetic for the polydisc family, and explains why the Σ¹₁ compiler has nothing to encode.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 0 | Corona(Ω) ⇔ Ω dense in M(H^∞(Ω)) | KNOWN (Gelfand theory; proof included) |
| Thm 1 | Corona(Ω) is a Π¹₁ sentence: the uniformly effectively-G_δ sets of bad data are empty. For a single computable datum, solvability is Σ⁰₂ | PROVED |
| Cor 1.1 | Corona(Ω) is absolute: it cannot be made independent by forcing | PROVED (Mostowski absoluteness) |
| Thm 2 | Corona with a bound, BC(Ω; N, δ, C), is Π⁰₂. Corona with bounds, BC(Ω) = ∀N, δ ∃C BC(Ω; N, δ, C), is Π⁰₃ | PROVED |
| **Thm 3** | **Product amplification: qualitative Corona(Ω × D) implies Corona with uniform bounds on Ω** (interpolating Blaschke product plus P. Beurling's interpolating functions on the extra disc) | PROVED |
| Cor 3.1 | Polydisc ladder BC(D^{n+1}) ⇒ Corona(D^{n+1}) ⇒ BC(D^n) ⇒ Corona(D^n). So "Corona(D^n) for all n" is equivalent to a single Π⁰₃ sentence | PROVED |
| Cor 3.2 | Corona(B_n × D) ⇒ BC(B_n). Whether Corona(B_{n+1}) ⇒ BC(B_n) is open (slices of the ball shrink) | PROVED / OPEN |
| Prop 4.1 | Monotonicity in dimension for balls and polydiscs | PROVED (elementary) |
| Prop 4.2 | Data of the form h ∘ Φ with Φ : Ω → D of dense image are solvable with Carleson's bound (e.g. functions of z_1, of ⟨z, ζ⟩, of z_1⋯z_n) | PROVED (elementary) |
| Prop 4.3 | Data continuous on Ω̄ are solvable in A(Ω) (maximal ideal space Ω̄) | KNOWN (proof included) |

## Corrections for the pasted list

* "Is Corona above arithmetical?" As written it is Π¹₁ (Theorem 1), not higher, and it is absolute. With bounds it is Π⁰₃ (Theorem 2). For the polydisc family the two coincide (Corollary 3.1), so the full polydisc corona problem is arithmetical.
* Normal families and weak-* compactness are exactly what makes the solution quantifier arithmetical (Theorem 1). Non-uniformity of bounds is the only possible non-arithmetical feature, and Theorem 3 removes it one product dimension up.

## What the Σ¹₁ method did and did not give

* Step 1: done (Theorems 1 and 2, Corollary 3.1).
* Step 2: there is no genuine Σ¹₁ witness. The solution g ranges over a compact set (Montel), the compactness cap of CoupledProductPrincipleForAnalyticCompleteness (Theorem C) and of GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo (Theorem 1). Any compiled system would be a trivial re-encoding.
* Step 3: no geometric invariant of a compiled system bears on corona. The relevant geometry is the classical analytic one (Carleson measures, ∂̄-estimates, Toeplitz/Hilbert-space corona conditions).
* The real gain is Theorem 3. It is the honest form of the "normal families" remark: corona one product dimension up forces uniform bounds below.

## Background (known, cited, not re-verified)

Carleson (1962): corona theorem for the disc, with bounds. Wolff's ∂̄ proof. Varopoulos: BMO/H^p-type corona results in the ball. Andersson–Carlsson: H^p corona in strictly pseudoconvex domains. Treil–Wick: matrix H^p corona in the disc and polydisc. Costea–Sawyer–Wick: corona for multiplier algebras of Besov–Sobolev spaces on the ball, including Drury–Arveson. Amar and Trent–Wick: Toeplitz corona theorems on the ball and polydisc. Sibony: a smoothly bounded weakly pseudoconvex domain, in higher dimension, where the corona theorem fails. Interpolating sequences and P. Beurling's theorem as in Garnett, *Bounded Analytic Functions*.

## Prior art and novelty

Theorems 1 and 2 are routine effective descriptive set theory, and we did not find them stated. Theorem 3 uses a classical device (Beurling interpolating functions along an interpolating sequence). We did not find the implication "Corona(Ω × D) ⇒ uniform bounds on Ω" stated, but it may be folklore. The repository has no earlier corona package.

## Open questions

1. Does qualitative Corona(B_{n+1}) imply bounds for B_n? Does qualitative Corona(Ω) imply bounds for Ω itself, for Ω = B_n or D^n?
2. Is BC(D^n; N, δ, C) Π⁰₁ rather than Π⁰₂? This would need an effective way to certify that a datum is not in E_C.
3. Does the ball admit an analogue of Theorem 3 with the extra disc replaced by a holomorphic family of shrinking slices plus a second gluing function that handles the sphere?

## Credits

L. Carleson, T. Wolff, N. Varopoulos, M. Andersson, H. Carlsson, S. Treil, B. Wick, Ş. Costea, E. Sawyer, É. Amar, T. Trent, N. Sibony, P. Beurling, J. Garnett, I. M. Gelfand, A. Mostowski, J. Shoenfield.
