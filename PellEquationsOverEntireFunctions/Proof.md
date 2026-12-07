# Pell equations over entire functions: proofs

## 0. Setting

O = O(C) is the ring of entire functions of z. Let d ∈ C[z] be square-free of degree m ≥ 1, with roots r_1, …, r_m. We study

    (P_d)    a^2 − d(z) b^2 = 1,    a, b ∈ O.

Let X = {(z, w) : w^2 = d(z)} ⊂ C^2. It is a smooth affine curve (d square-free), π: X → C, (z, w) ↦ z, is a proper double cover branched exactly over the r_i, and σ(z, w) = (z, −w) is the deck involution; its fixed points are the points r̂_i = (r_i, 0). X is connected (m ≥ 1), hence a connected open Riemann surface, hence Stein.

Two descent facts are used throughout.

**(D1)** A σ-invariant holomorphic function on X is h∘π for a unique h ∈ O. (h is well defined and continuous on C, holomorphic off the r_i, hence entire by Riemann's removable singularity theorem.)

**(D2)** A σ-anti-invariant holomorphic function A on X is w·(k∘π) with k ∈ O. (A vanishes at each r̂_i since A(r̂_i) = −A(r̂_i); w has a simple zero there because d has simple roots; so A/w is holomorphic and σ-invariant; apply D1.)

**Dictionary.** For (a, b) ∈ O^2 put f = a + w b ∈ O(X). Then f · σ^*f = a^2 − d b^2. Conversely, for f ∈ O(X) put a = (f + σ^*f)/2 and b = (f − σ^*f)/(2w); by D1 and D2 these are entire. Hence

    Sol(P_d) ≅ G_d := { f ∈ O(X) : f · σ^*f = 1 },

a group under multiplication; the group law on solutions is (a, b)(a', b') = (aa' + d bb', ab' + a'b). The polynomial solutions correspond to G_d ∩ C[X].

## 1. Structure of the solution group

Let Γ := exp(w·O) = { e^{w k(z)} : k ∈ O } ⊂ G_d. Note e^{wk}·σ^*e^{wk} = 1.

**Theorem 1.** (a) There is a split exact sequence

    1 → {±1} × Γ → G_d —c→ H^1(X, Z) → 0,    H^1(X, Z) ≅ Z^{m−1},

where c(f) is the class of the closed form (1/2πi) df/f. Hence G_d ≅ {±1} × (O, +) × Z^{m−1} (k ↦ e^{wk} is injective, see below).

(b) The integer invariants are winding numbers: for each i, join r_i to r_{i+1} by an arc in C avoiding the other roots, let γ_i be one of its two lifts to X (from r̂_i to r̂_{i+1}) and ℓ_i = γ_i − σγ_i the resulting loop. The loops ℓ_1, …, ℓ_{m−1} form a basis of H_1(X, Z), and

    ⟨c(f), ℓ_i⟩ = (1/πi) ∫_{γ_i} df/f ∈ Z.

(c) The polynomial solutions form {±1} × Λ with Λ ≅ Z or 0, and c is injective on Λ. Λ = 0 when m is odd.

*Proof.* (a) The exponential sequence on the Stein surface X (H^1(X, O) = 0) gives O(X)^*/exp O(X) ≅ H^1(X, Z) via f ↦ c(f). Topology: χ(X) = 2χ(C) − m = 2 − m and X is a connected open surface, so H^1(X, Z) ≅ Z^{m−1} (free). The involution acts by −1 on H^1(X, Q): its invariants are H^1(X/σ, Q) = H^1(C, Q) = 0, and σ^2 = 1. Hence c(f·σ^*f) = c(f) + σ^*c(f) = 0 for every unit f.

*Surjectivity.* Given a class, pick a unit f with that class. g := f·σ^*f is a σ-invariant unit of class 0, so g = e^h with h ∈ O(X). σ^*h − h is a constant 2πin; applying σ twice gives n = 0, so h is invariant. Then f e^{−h/2} ∈ G_d has the same class.

*Kernel.* If f ∈ G_d has class 0, f = e^H, and H + σ^*H is a constant 2πin (X connected). With H_0 = H − πin, f = (−1)^n e^{H_0} and H_0 is anti-invariant, so H_0 = wk by D2. Uniqueness of the sign: e^{wk} = −e^{wk'} would make w(k − k') a constant πi·odd, but it vanishes at r̂_1. Injectivity of k ↦ e^{wk}: e^{wk} = 1 makes wk a constant, which vanishes at r̂_1, so k = 0. The sequence splits because Z^{m−1} is free.

(b) Let T ⊂ C be the arc r_1 → r_2 → … → r_m (a simple polygonal arc through the roots). C ∖ T is homeomorphic to a punctured disc {1 < |ζ| ≤ ∞} ∖ {∞}, and π^{-1}(C ∖ T) is a double cover of it, unbranched: one annulus if m is odd, two if m is even (the monodromy around T is (−1)^m). Radial retraction of these annuli onto their inner boundaries shows X deformation retracts onto the graph Γ_T = π^{-1}(T), which has m vertices r̂_i and 2(m − 1) edges (two lifts of each segment). Its first homology is free of rank 2(m − 1) − m + 1 = m − 1, with basis the loops ℓ_i formed by the two lifts of the i-th segment. For f ∈ G_d, f(r̂_i)^2 = f(r̂_i) · σ^*f(r̂_i) = 1, so f(r̂_i) = ±1. Choose a continuous branch L of log f along γ_i; on σγ_i the function log(f∘σ) = −L∘σ is a continuous branch, so ∫_{ℓ_i} df/f = 2(L(r̂_{i+1}) − L(r̂_i)) = 2∫_{γ_i} df/f, and the formula follows (L changes by an element of πiZ since both endpoint values are ±1).

(c) If f ∈ G_d is algebraic (a, b polynomials) and c(f) = 0, then f = ±e^{wk} has a single-valued logarithm on X. Near a puncture of the smooth completion, f = t^N·(unit) in a local parameter t; a single-valued log forces N = 0, so f is bounded near every puncture, hence constant, hence ±1. So c is injective on algebraic solutions modulo ±1. Algebraic units of C[X] modulo constants are free of rank ≤ (number of punctures) − 1 (their divisors are supported at the punctures and have degree 0, and a unit is determined by its divisor up to a constant); X has one puncture for m odd and two for m even. ∎

So, for every square-free d of degree m, the entire solutions of P_d are

    a + w b = ± u_1^{n_1} ⋯ u_{m−1}^{n_{m−1}} · e^{w k(z)},    n ∈ Z^{m−1}, k ∈ O,

for any fixed units u_1, …, u_{m−1} ∈ G_d whose classes form a basis; the data (±, n, k) are unique. For d = z^2 − 1 (m = 2) one may take u_1 = z + w and recovers the known description a = ±cosh Φ, b = ±sinh Φ/√(z^2−1), Φ = n·arccosh z + √(z^2−1)·k(z).

## 2. Signs at the branch points

For f ∈ G_d, f(r̂_i) = a(r_i) ∈ {±1} (since w = 0 there). Put s(f) = (a(r_1), …, a(r_m)) ∈ {±1}^m; s is a homomorphism.

**Theorem 2.** (a) a(r_i)·a(r_{i+1}) = (−1)^{⟨c(f), ℓ_i⟩}.
(b) s induces an isomorphism G_d / G_d^2 ≅ {±1}^m. In particular every sign vector occurs, and f is a square in G_d iff a(r_i) = 1 for all i.

*Proof.* (a) In the proof of Theorem 1(b), L(r̂_{i+1}) − L(r̂_i) = πi·⟨c(f), ℓ_i⟩, and e^{L} = f takes the values a(r_i), a(r_{i+1}) at the endpoints.
(b) Squares map to (1, …, 1). By Theorem 1, G_d/G_d^2 ≅ {±1} × (Z/2)^{m−1} (Γ is divisible: e^{wk} = (e^{wk/2})^2), of order 2^m. Injectivity: if s(f) = (1, …, 1), then by (a) c(f) ∈ 2H^1(X, Z), so f = h^2 for a unit h on X. Then h·σ^*h is an invariant unit with square f·σ^*f = 1, so it is a constant ±1; at r̂_1 it equals h(r̂_1)^2 = f(r̂_1) = 1. So h ∈ G_d. An injective homomorphism between groups of order 2^m is bijective. ∎

## 3. Jet freedom

**Lemma 3 (jet freedom).** Let Σ ⊂ X be finite and σ-stable, N ≥ 1. For each p ∈ Σ prescribe an N-jet j_p of a holomorphic unit at p, such that j_{σp} = 1/σ^*j_p (the jet condition f·σ^*f = 1) and, at branch points r̂_i ∈ Σ, j(r̂_i) = ±1. Prescribe also a class c_0 ∈ H^1(X, Z) and signs s_i at the branch points not in Σ, compatible with c_0 by Theorem 2(a) and with the prescribed values at the branch points in Σ. Then some f ∈ G_d has class c_0, these signs and these jets.

*Proof.* Pick f_1 with class c_0 (Theorem 1). By Theorem 2(a) the class determines the sign vector up to a global sign, and −f_1 realises the other one; so f_0 = ±f_1 has class c_0 and the required sign vector (the hypothesis says it is compatible with c_0). Seek f = f_0·e^{wk}, which has the same class and the same signs. At a non-branch point p ∈ Σ, z − π(p) is a local coordinate and w(p) ≠ 0; let λ_p be the N-jet of log(j_p / f_0) / w at π(p) (any branch). The condition at σp gives the same jet, since there w changes sign and j_{σp}/σ^*f_0 = (j_p/f_0)^{−1}∘σ. At a branch point r̂_i ∈ Σ, u = j/f_0 is a unit jet with u·σ^*u = 1 and u(r̂_i) = 1, so u = e^{A} with A the anti-invariant jet satisfying A(r̂_i) = 0, and A = w·λ_i with λ_i a jet in z (D2 for jets). Hermite interpolation gives a polynomial k with the prescribed jets at the finitely many points π(Σ) (to order N in z, which suffices also at branch points where t^2 = z − r_i). ∎

## 4. Twisted-torus components are decidable

We use the setting and notation of the companion classification of entire solutions of transcendence degree one (package EntireSolutionsOfTranscendenceDegreeOne; normalised surface Z' of an entire solution s, bad set B, the type of the generic fibre). In the twisted-torus case the generic fibre Z'_η is isomorphic over K = C(z) to {α^2 − d β^2 = 1} with d ∈ C[z] square-free of positive degree (Tsen's theorem gives a rational point on the genus-0 completion; the two points at infinity are conjugate over K(√d)). Enlarging B, fix this isomorphism over U = C ∖ B, and include the roots of d in B.

Coordinates: every x_i restricted to Z'_U is a polynomial F_i(α, β, z) with coefficients in O(U) — polynomial in α, β with coefficients that are rational in z and regular on U. Pulling back to X, α = (f + f^{−1})/2, β = (f − f^{−1})/(2w), so x_i is a Laurent polynomial in f, σ-symmetric, with coefficients rational on X.

An entire solution s on Z gives f := (α + wβ)∘s', a meromorphic function on X, holomorphic and zero-free on π^{-1}(U), with f·σ^*f = 1. Write D = div f, supported on π^{-1}(B) and anti-invariant (D + σD = 0); so D vanishes at branch points.

**Pole bound.** As for the split torus, if some x_i has a nonzero coefficient of f^j with j ≠ 0 (it then also has one of f^{−j} by σ-symmetry), the dominant-term argument bounds |ord_p f| ≤ M_p, computable from the F_i. Some x_i is non-constant in f, otherwise Z_U would be a section.

**Lemma 4.** For every anti-invariant divisor D supported on π^{-1}(B) there is h_D, meromorphic on X, holomorphic and zero-free elsewhere, with div h_D = D and h_D·σ^*h_D = 1. Every f as above with div f = D lies in h_D·G_d.

*Proof.* Weierstrass's theorem on the open Riemann surface X gives h_0 with div h_0 = D. Then h_0·σ^*h_0 is an invariant unit; as in Theorem 1 it is e^{h} with h invariant, and h_D = h_0 e^{−h/2}. If div f = D then f/h_D ∈ G_d. ∎

**Theorem 5 (twisted torus stratum).** Z carries an entire section if and only if there are: an anti-invariant divisor D on π^{-1}(B) with |D(p)| ≤ M_p, and for every p ∈ π^{-1}(B) a Laurent N-jet φ_p of order D(p) with φ_{σp} = 1/σ^*φ_p, φ(r̂) = ±1 at branch points in B, such that every F_i(φ) is holomorphic at π(p) to order 0 (N taken larger than all pole orders occurring in the coefficients). This is a constructible condition over Q̄ on finitely many jet coefficients, hence decidable.

*Proof.* Necessity: take D = div f and the jets of f. Sufficiency: pick h_D (Lemma 4). The jets φ_p/h_D are unit jets satisfying the hypotheses of Lemma 3 (the value at a branch point r̂ is φ(r̂)/h_D(r̂) = ±1, since h_D is a unit there with h_D^2(r̂) = 1); by Theorem 2(b) some element of G_d has the required signs at the branch points in B; take its class and its remaining signs and get g ∈ G_d with these jets. Then f = h_D·g has the jets φ_p, so each x_i := F_i(f) is holomorphic at B; it is σ-invariant and holomorphic on X, so by D1 it is entire on C, and (x, z) lies on Z over U, hence everywhere. ∎

**Corollary 6.** Let S be a system over Q̄[z] whose generic fibre has dimension ≤ 1. Then

    S is solvable in O(C)  ⇔  S is solvable in Q̄[z], or some horizontal surface component of V of split or twisted torus type carries an entire section,

and the second alternative is decidable. Hence H10 over O(C) for such systems is Turing-reducible to H10 over Q̄[z] for the same systems (indeed only for the components of hyperbolic type, since line and torus components are decided by jets).

*Proof.* A non-polynomial entire solution has transcendence degree 1, so Z(s) is a two-dimensional irreducible subvariety dominating A^1, hence (the generic fibre having dimension ≤ 1) one of the finitely many horizontal surface components of V, computable by primary decomposition. Hyperbolic: impossible; line type: gives a polynomial solution; split torus: decidable jet criterion; twisted torus: Theorem 5. ∎

This closes the "twisted torus" gap left in the transcendence-degree-one classification: the only undecided part of H10 over O(C) in fibre dimension ≤ 1 is polynomial points on hyperbolic curves over Q̄(z).

## 5. What the winding numbers can and cannot do

**Proposition 7 (definable invariants).** For each fixed N ≥ 1, G_d^N = { f^N } is existentially definable over O with coefficients in Z[z] (when d ∈ Z[z]): (a, b) ∈ G_d^N iff there is (a', b') with a'^2 − d b'^2 = 1 and a + wb = (a' + wb')^N expanded into its two components. G_d^N consists of the f with c(f) ∈ N·Z^{m−1} and (for N even) s(f) = (1, …, 1). Thus the class mod N and the sign vector are Diophantine invariants, and the additive structure of Z^{m−1} is Diophantine (multiplication in G_d adds classes).

*Proof.* Theorem 1 and Theorem 2; Γ is divisible. ∎

**Theorem 8 (evaluation blindness).** For any finite set of points of C, any jet order and any class c_0, the jets of solutions (a, b) of class c_0 at those points are exactly all jet solutions of a^2 − d b^2 = 1, subject only to a(r_i) = ±1 at roots of d with the sign pattern determined (up to global sign) by c_0 mod 2. In particular, for d = z^2 − 1, b(1) = ±(n + k(1)) takes every complex value in every class: Denef's evaluation b(1) = n is unavailable, and no condition on finitely many jets sees more than c mod 2.

*Proof.* Lemma 3. ∎

**Theorem 9 (divisibility blindness).** Let f, g' ∈ G_d with b_f ≢ 0. Then there is g ∈ g'·Γ (same class, same signs as g') with b_f | b_g in O. So the divisibility relation b_f | b_g — the second ingredient of Denef's encoding over C[z], where it forces the index of f to divide that of g — places no restriction on the class of g.

*Proof.* The zero set of b_f in C is discrete. At a zero z_0 that is not a root of d, with fibre {p, σp}: b_f = (f − 1/f)/(2w) vanishes at z_0 iff f(p) = ±1, and its order μ equals ord_p(f ∓ 1). We need g with ord_p(g^2 − 1) ≥ μ: require w k ≡ log(±1/g') to order μ at p (one branch), i.e. a prescribed μ-jet of k at z_0; the condition at σp is the same (as in Lemma 3). At a root r_i: locally f = ±e^{wκ_f}, b_f = ±sinh(wκ_f)/w, whose order at r_i is ord_{r_i} κ_f; similarly g = ±e^{w(κ_{g'} + k)}, so prescribe the jet k ≡ −κ_{g'} to that order. Weierstrass–Mittag-Leffler interpolation in O(C) produces an entire k with prescribed finite jets on a discrete set. With g = g'e^{wk}, every zero of b_f is a zero of b_g of at least the same order. ∎

**Proposition 10 (polynomial Pell solutions).** Let P = { (a, b) ∈ C[z]^2 : a^2 − (z^2 − 1) b^2 = 1 }. If P is existentially definable in O(C) with coefficients in Z[z], then Z is existentially definable in O(C) and H10 over O(C) with coefficients in Z[z] is undecidable.

*Proof.* The constants C are Diophantine in O: x ∈ C iff ∃y: y^2 = x^3 + 1. Indeed, if (x, y) is an entire solution, z ↦ (x(z), y(z)) maps C into the affine elliptic curve E ∖ {O}; it lifts to the universal cover C of E and omits the lattice, so it is constant by the little Picard theorem; conversely constants have constant square roots. Then Z = { c ∈ C : ∃(a, b) ∈ P, ∃q ∈ O, b − c = (z − 1)q } since ±U_{n−1}(1) = ±n. With Z Diophantine inside the subring C, every integer Diophantine equation is equivalent to an equation over O, so Matiyasevich's theorem applies. ∎

Thus deciding whether the polynomial Pell solutions are Diophantine in O(C) is at least as hard as one direction of the open problem; Theorems 8 and 9 show that the two standard tools (evaluation and divisibility) cannot define them.

## 6. Status

Cited, not reproved: the exponential sequence and H^1(X, O) = 0 on open Riemann surfaces; Weierstrass and Mittag-Leffler theorems with finite jets (on C and on open Riemann surfaces); little Picard theorem; Tsen's theorem; Matiyasevich's theorem; the companion classification for transcendence degree one (which itself cites the big Picard theorem for families of curves of genus ≥ 2, Imayoshi 1983 and Noguchi 1985). Everything else is proved above.
