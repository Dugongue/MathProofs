# Artin–Schreier reversal and Hilbert's tenth problem over k(t) for every field k of characteristic p

Audited: the repository note **ArtinSchreierH10** ("Four Artin–Schreier equations and Hilbert's tenth problem over every positive-characteristic rational function field") and the repository note **FrobeniusQuartic** ("A plane quartic whose section predicate interprets arithmetic in every odd characteristic").

Notation used throughout. p is a prime, k is an arbitrary field of characteristic p, K = k(t) with t transcendental over k, and k̄ is an algebraic closure of k. For a field F of characteristic p let ℘(Z) = Z^p − Z and ℘(F) = {Z^p − Z : Z ∈ F}. Write f ≡ g (in F) if f − g ∈ ℘(F). This is a positive-existential relation in the language of rings. Every formula below is in the language of rings with the single constant symbol t. Integer constants are allowed, which means coefficients in F_p.

---

## Audit verdict

**Main theorem of ArtinSchreierH10: CONFIRMED after one repair.** The claim is that for each prime p there is an effective positive-existential interpretation of F_p[T] (with T named) in k(t) (with t named), and that the same formulas work for every field k of characteristic p.

- The core of the note is correct as written: the Artin–Schreier classes, the reversal lemma, and the interpretation of equality, addition and multiplication. Brute-force search also found no counterexample to the reversal lemma.
- Section 3, the power predicate, has a **GAP as written**. It needs a positive-existential definition of {t^(p^N) : N ≥ 0}. It takes this from a cited note, "One plane quartic for every Frobenius orbit, including characteristic two". That note is not the supplied FrobeniusQuartic: the notation U, V of its Section 2 does not occur in FrobeniusQuartic, and FrobeniusQuartic excludes characteristic 2.
  - Read against the supplied quartic, one step of Section 3 is false. It claims that "the remaining sign changes act trivially on the quotient". For half of the eight sections the quotient coordinate is the Möbius image M_a(t^q) = −(t^q + 2a)/(2t^q + 1), not t^q (Proposition 6).
  - **Repair.** Replace Section 3 by Theorem 1 below. Theorem 1 is a three-condition Artin–Schreier definition of {t^(p^N)}, valid for every p (including p = 2) and every k. With it the main theorem holds for every prime p, and no plane quartic is needed. For odd p there is a second repair that uses the supplied quartic plus one extra condition u ≡ t (Proposition 6).

**Prior art.** The undecidability consequence is already stated by A. Fehm, "Existential definability in F_p(t)", arXiv 2612.11560, Corollary 1.6 (the label is `cor:arbitrary-undec`). In his words: "The existential L_ring(t)-theory of F(t) is undecidable for every field F of positive characteristic." There it is derived from his Theorem 1.1, which in the abstract's words holds "Assuming the results of the companion paper". That companion paper is an unrefereed, AI-generated preprint, Lean-checked only for p = 3. Fehm's route is different: pole predicates, finite constant fields, and a transfer to arbitrary F through existential closedness.

So for the *statement* "Hilbert's tenth problem with t named is undecidable for k(t), for every field k of characteristic p", the verdict is **KNOWN conditionally** (Fehm, Corollary 1.6). The *interpretation* of ArtinSchreierH10 and its proof, as repaired here, are new relative to the supplied sources. They are elementary and unconditional, and they give more than Corollary 1.6:

- one positive-existential interpretation that works for all k at once;
- coefficients restricted to F_p[t];
- every positive instance has a witness over F_p(t).

**FrobeniusQuartic (its own statements): CONFIRMED.** Every step was checked; details are in the second table. It is *not* the note that ArtinSchreierH10 actually cites, and its result cannot be plugged into Section 3 of ArtinSchreierH10 as written (see above).

### Step table: ArtinSchreierH10

| Step | Verdict | Reason |
|---|---|---|
| §1 reduced representatives modulo ℘ over k̄ | correct | c·t^(pm) ≡ c^(1/p)·t^m and constants lie in ℘(k̄). If Z^p − Z is a polynomial then Z is a polynomial, and a nonzero difference of reduced representatives has degree prime to p, while ℘(Z) has degree divisible by p. |
| §2 "finite poles impossible" | correct | At a pole α of maximal order e > 0, the term (t−α)x^(p²) has pole order p²e − 1. That exceeds e and is prime to p, but a pole of an element of ℘ has order divisible by p. |
| §2 degree bound (3) | correct | If 1 + p²D > p²Q + D, the difference has degree 1 + p²D, which is prime to p. Also (p²Q − 1)/(p² − 1) < pQ. |
| §2 support comparison, bijections (4) | correct | The reduced exponents p^(N+j−a) + b lie in disjoint intervals (p^m, 2p^m). Comparing the two bijections and their sums gives b = 1. |
| §2 coefficients in F_p | correct | a^p = a^(p²) gives (a^p − a)^p = 0, so a^p = a and a ∈ F_p. Matching then gives b_i = a_(N−i). The constants lie in k because x, y ∈ k(t) ∩ k̄[t] = k[t]. |
| §2 converse | correct | Telescoping: f^(p^m) − f = ℘(f + f^p + … + f^(p^(m−1))). |
| §3 power predicate | **GAP; repaired** | It cites a note other than the supplied one. Its claim about the quotient coordinate fails for the supplied quartic (the ε = −1 sections, Proposition 6), and characteristic 2 is not covered. Replaced by Theorem 1. |
| §4 constants: c^(p²) = c, d = c^(p^(N+2)) | correct | Compare the coefficient at exponent 1. |
| §4 equality and addition by (x − x')^(p²) = x − x' | correct | Σ a_i t^(p^(i+2)) = Σ a_i t^(p^i) forces all a_i = 0 (compare top degrees). The constants already satisfy c^(p²) = c. |
| §4 condition (6) ⇔ N = 2D + 1 | correct | The reduced exponents are 1 + p^|N−D| (if D ≠ N), 2 or 1 (if D = N), and 1 + p^(D+1). |
| §4 multiplication (7) | correct | Product terms reduce to exponent 1 + p^(N−i−j) with coefficient a_i·b_j, and N − i − j ≥ 1. Requiring R(u, z, z') removes the l = N collision in characteristic 2. Constants only reach exponent 1. |
| §5 Denef, single equation via A² − tB² | correct | t is not a square in any k(t), because its order at t = 0 is odd. |

### Step table: FrobeniusQuartic

| Step | Verdict | Reason |
|---|---|---|
| Smoothness of C_a for a ≠ 0, 1/4 (p odd) | correct | A singular point needs z = 0, and xy ≠ 0 forces a = 1/4. |
| Twist ↔ G-equivariant morphisms C_a → C_b | correct | After dividing by D², a point (X, Y) is the same as (x', y') = (xX, yY) ∈ C_b(k(C_a)) commuting with the sign changes. No constant map is equivariant, because the coordinate vertices do not lie on C_b. |
| Frobenius factorisation, Riemann–Hurwitz, equivariant isomorphism is diagonal | correct | A linear map that commutes projectively with diag(−1,1,1) and diag(1,−1,1) fixes the three coordinate vertices. |
| β⁴ = 1, α²β² = 1, bα⁴ = a^q; eight sections of height q − 1 | correct | gcd(2t+1, a − t², D) = 1 because a ≠ 1/4. |
| Local points at every henselisation | correct | The square class group has order 2, so one of A, B, A/B is a square. |
| §2 natural boundary; positive density with a = ζ_l | correct | Hadamard gap theorem; a^(p^r) = b if and only if r ≡ R (mod l − 1); Dirichlet's theorem. |
| §3 orbit relation O, the algebraic closure k_0 of F_p in k, S, F_a, generators σ | correct | The counting (m/2)·p^(d+m/2) < p^m holds with m = 12d. |
| §4 coding of finite relations by Tr(c·) and σ − 1 | correct | Uses trace nondegeneracy and im(σ − 1) = ker Tr. |
| §5 interpretation of (ℕ, +, ×); degree of true arithmetic | correct | O is a Σ₁ relation in a computable presentation; back-and-forth preserves O. |

### Details of the repair

1. **What Section 3 must supply.** A positive-existential Pow(u) with Pow(k(t)) = {t^(p^N) : N ≥ 0} for every k of characteristic p, with witnesses for t^(p^N) available over F_p(t).
   - Theorem 1 gives Pow(u): u ≡ t ∧ u⁻¹ ≡ t⁻¹ ∧ (u − 1)⁻¹ ≡ (t − 1)⁻¹, where each inverse is written as an existential variable w with wu = 1, and so on.
   - For p odd, the last conjunct can be dropped (Proposition 2).
   - For p = 2 it cannot (Proposition 3).
2. **The failing sentence of Section 3.** Using the supplied quartic H_{a,b}, a section with α² = β² = −1 (available as soon as k contains √−1) has quotient coordinate M_b(t^q) ≠ t^q (Proposition 6). Adding the single condition u ≡ t removes these sections. This makes the quartic route correct for odd p, even with a ∈ F_p and no auxiliary field E.
3. **Nothing else changes.** With Pow from Theorem 1, Sections 4 and 5 of the note go through verbatim (Theorem 4).

---

## New results

| # | Statement | Status |
|---|---|---|
| 1 | For every field k of characteristic p (any p): u ≡ t, 1/u ≡ 1/t and 1/(u−1) ≡ 1/(t−1) in k(t) hold if and only if u = t^(p^N) for some N ≥ 0. | PROVED |
| 2 | For p odd the first two conditions already suffice. | PROVED |
| 3 | For p = 2 they do not: u = (t + t³ + t⁷)/(1 + t² + t³)² satisfies both but is not a power of t. | PROVED |
| 4 | (Repaired main theorem.) For every p, one explicit positive-existential interpretation of (F_p[T]; +, ×, 0, 1, T) in k(t) with t named, valid for all fields k of characteristic p. Every true instance has witnesses in F_p(t). | PROVED |
| 5 | Consequences: Hilbert's tenth problem with coefficients in F_p[t] is undecidable over k(t) for every k of characteristic p, by a single reduction independent of k; the same holds over every simple transcendental extension F = k'(t) (for example k(t_1,…,t_n) with one variable named). | PROVED |
| 6 | For p odd and a ∈ F_p \ {0, 1/4}, the quotient coordinates of the k̄(t)-points of the FrobeniusQuartic quartic H_{a,a} form exactly {t^q, M_a(t^q) : q = p^r}. Adding u ≡ t gives a second correct power predicate. | PROVED |
| 7 | Obstruction to removing t: over any infinite k, an existential formula true at t is true at all but finitely many constants. If F_(p²) ⊆ k, the translation of the false equation 1 = 0 becomes true when t is replaced by a constant c ∈ F_(p²) \ {0, 1}. | PROVED |

Two standard facts are used repeatedly.

**Lemma A (poles).** Let F be a function field of one variable over an algebraically closed field κ of characteristic p, and P a place of F. If g ∈ F has v_P(g) = −m with m > 0 and p ∤ m, then g ∉ ℘(F).
*Proof.* If g = Z^p − Z and v_P(Z) ≥ 0 then v_P(g) ≥ 0. If v_P(Z) < 0 then v_P(g) = p·v_P(Z). Neither equals −m. ∎

**Lemma B (purely inseparable descent).** If F ⊆ F' is purely inseparable and g ∈ F ∩ ℘(F'), then g ∈ ℘(F).
*Proof.* Let g = Z^p − Z with Z ∈ F'. Then Z is a root of X^p − X − g ∈ F[X], which is separable, so Z is separable over F. Being also purely inseparable over F, Z lies in F. ∎

### Theorem 1 (power predicate, every p, every k)

Let k be any field of characteristic p and K = k(t). For u ∈ K the following are equivalent:
(i) u ≠ 0, 1, and u ≡ t, u⁻¹ ≡ t⁻¹, (u − 1)⁻¹ ≡ (t − 1)⁻¹ in K;
(ii) u = t^(p^N) for some N ≥ 0.
The witnesses for (ii) ⇒ (i) lie in F_p(t).

*Proof.* (ii) ⇒ (i). For f ∈ F_p(s) and q = p^N we have f(t^q) = f(t)^q, and f(t)^q − f(t) = ℘(Σ_{s<N} f(t)^(p^s)), with the sum in F_p(t). Apply this to f = s, 1/s, 1/(s − 1).

(i) ⇒ (ii).
- *Step 1: pass to k̄.* Since ℘(K) ⊆ ℘(k̄(t)), the three conditions hold in K̄ := k̄(t).
- *Step 2: u is not constant.* If u ∈ k̄, then u ∈ ℘(k̄) because X^p − X − u has a root in k̄. Then t ≡ u ≡ 0 in K̄, but t has a simple pole at ∞, which contradicts Lemma A.
- *Step 3: separable part.* Choose r maximal with u ∈ k̄(t^(p^r)). Such an r exists because p^r divides [K̄ : k̄(u)]. Put T = t^(p^r) and write u = ψ(T) with ψ ∈ k̄(s). Maximality means ψ ∉ k̄(s^p), so k̄(s)/k̄(ψ) is separable (Stichtenoth, *Algebraic Function Fields and Codes*, Proposition 3.10.2). By Step 2, ψ is nonconstant, and ψ ≠ 0, 1.
- *Step 4: move the conditions down.* For f ∈ {s, 1/s, 1/(s−1)} we have f(t) ≡ f(t)^(p^r) = f(T) by the telescoping above. Hence f(ψ(T)) − f(T) ∈ ℘(K̄) ∩ k̄(T) = ℘(k̄(T)) by Lemma B, since K̄/k̄(T) is purely inseparable. Identify k̄(T) with k̄(s) via T ↦ s. Then f_i(ψ) ≡ f_i(s) in k̄(s) for f_1 = s, f_2 = 1/s, f_3 = 1/(s − 1). Taking the sum, f(ψ) ≡ f(s) for f := s + 1/s + 1/(s − 1).
- *Step 5: deg ψ = 1.* Let L = k̄(s)(z) with z^p − z = f. Since f has simple poles at ∞, 0 and 1, the Artin–Schreier genus formula (Stichtenoth, Proposition 3.7.8) shows that L/k̄(s) has degree p, constant field k̄, and genus g = ((p−1)/2)·(−2 + 3·2) = 2(p − 1) ≥ 2. Write f(ψ(s)) = f(s) + W^p − W with W ∈ k̄(s). Define Ψ : L → L by s ↦ ψ(s) and z ↦ z + W. This is well defined because (z + W)^p − (z + W) = f + W^p − W = f(ψ). So Ψ is a k̄-embedding, and [L : Ψ(L)] = [k̄(s) : k̄(ψ)] = deg ψ =: d. The extension L/Ψ(L) is separable, because L ⊇ k̄(s) ⊇ k̄(ψ) is a tower of separable extensions. The Hurwitz genus formula (Stichtenoth, Theorem 3.4.13) for L/Ψ(L), both of genus g, gives 2g − 2 ≥ d(2g − 2). Hence d = 1.
- *Step 6: ψ = s.* Now ψ is a Möbius transformation.
  - If ψ(β) = ∞ with β ≠ ∞, then ψ − s has a simple pole at β, contradicting ψ ≡ s by Lemma A. So ψ(∞) = ∞.
  - If ψ(β') = 0 with β' ≠ 0, then 1/ψ − 1/s has a simple pole at β' (including the case β' = ∞). So ψ(0) = 0.
  - In the same way ψ(1) = 1.
  A Möbius map fixing 0, 1 and ∞ is the identity. Hence u = T = t^(p^r). ∎

### Proposition 2 (p odd: two conditions suffice)

For p odd and every k: u ≠ 0, u ≡ t and u⁻¹ ≡ t⁻¹ in k(t) hold if and only if u = t^(p^N) for some N ≥ 0.

*Proof.* Repeat Theorem 1 with f = s + 1/s. It has two simple poles, so the genus is (p − 1)(2 − 1) = p − 1 ≥ 2. Step 6 gives ψ(∞) = ∞ and ψ(0) = 0, so ψ = λs. Then (λ − 1)s ≡ 0, which forces λ = 1 by Lemma A at ∞. ∎

### Proposition 3 (p = 2: the third condition is necessary)

In characteristic 2 let h = 1 + t² + t³, g = 1 + t + t³ and u₁ = (t + t³ + t⁷)/h². Then u₁ ≡ t and u₁⁻¹ ≡ t⁻¹ in k(t) for every field k of characteristic 2, but u₁ is not a power of t. Consequently (u₁ − 1)⁻¹ ≢ (t − 1)⁻¹ by Theorem 1.

*Proof.* Note h² = 1 + t⁴ + t⁶ and g² = 1 + t² + t⁶.
- u₁ − t = (t³ + t⁵)/h². With Z = (1 + t²)/h, we get Z² + Z = (1 + t⁴ + (1 + t²)h)/h² = (t³ + t⁵)/h².
- u₁⁻¹ − t⁻¹ = (t·h² − t − t³ − t⁷)/(t·(t + t³ + t⁷)) = (t³ + t⁵)/(t²·g²) = (t + t³)/g². With Z = 1/g, we get Z² + Z = (1 + g)/g² = (t + t³)/g².

The function u₁ has degree 7, while t^(2^N) has degree 2^N. ∎

The underlying reason: for p = 2 the curve z² + z = s + 1/s has genus 1, so Riemann–Hurwitz no longer bounds the degree. A second example of the same kind, (t + t³ + t⁹)/(1 + t³ + t⁴)², was found by enumeration (see below).

### Theorem 4 (repaired main theorem)

Fix a prime p. Let Pow be the formula of Theorem 1. For variables u, x, y let R(u, x, y) be the conjunction of the four conditions

t·x^(p^j) ≡ u^(p^j)·y and t·y^(p^j) ≡ u^(p^j)·x, for j = 1, 2.

Define:
- **Dom(x):** ∃u, y (Pow(u) ∧ R(u, x, y)).
- **Eq(x, x'):** (x − x')^(p²) = x − x'.
- **Add(x, y, z):** Eq(x + y, z).
- **Constants:** the codes of 0, 1 and T are 0, t and t^p.
- **Mul(x̃, ỹ, z̃):** there exist u, v, x, y, z, x', y', y*, z*, z' such that:
  - Pow(u) and Pow(v);
  - u·v ≡ t·u^p;
  - Eq(x, x̃), Eq(y, ỹ) and Eq(z, z̃);
  - R(u, x, x'), R(u, y, y'), R(u, z, z'), R(v, y, y*) and R(v, z, z*);
  - x·y* ≡ t·z*.

For every field k of characteristic p, the structure (Dom, Add, Mul, 0, t, t^p) taken modulo Eq is isomorphic to (F_p[T]; +, ×, 0, 1, T). The decoding sends c + Σ a_i t^(p^i) to Σ a_i T^i. All formulas are positive-existential, use only the constant t, and do not depend on k. Every true instance has witnesses in F_p(t).

*Proof.* By Theorem 1, Pow(u) holds exactly when u = t^(p^N) for some N ≥ 0, with witnesses in F_p(t).

**Reversal lemma.** Let u = t^(p^N) and x, y ∈ k(t). Then R(u, x, y) holds if and only if:
- x = c + Σ_{i≤N} a_i t^(p^i) and y = d + Σ_{i≤N} a_i t^(p^(N−i)),
- with a_i ∈ F_p,
- c ∈ k with c^(p²) = c, and d = c^(p^(N+2)).

*Proof of the lemma.* The proof of ArtinSchreierH10 §2, checked line by line above, gives the forward direction. Work in k̄(t).
- *No finite poles.* At a finite pole α of maximal order e > 0, say of x, rewrite t·x^(p²) ≡ (t − α)x^(p²) + α^(1/p²)·x. The left side then has a pole of order p²e − 1 > e that is prime to p, while u^(p²)·y has order ≤ e. This contradicts Lemma A. The case where y has the maximal pole is symmetric. So x, y are polynomials.
- *Degree bound.* If the larger of the two degrees is D > 0, then (p² − 1)D ≤ p²Q − 1, so D < pQ = p^(N+1).
- *Supports.* Write each positive exponent of y as d = p^a·b with p ∤ b, so a ≤ N. The monomial u^(p^j)·t^d reduces to exponent p^(N+j−a) + b. These exponents are pairwise distinct, because those for a given a lie in the interval (p^(N+j−a), 2p^(N+j−a)) and these intervals are disjoint. They are also all > 1. On the other side, t·x^(p^j) has reduced exponents 1 + p^j·e. Comparing reduced representatives gives, for j = 1 and j = 2, a bijection E_y → E_x, d ↦ p^(N−a) + (b − 1)/p^j. The j = 1 map is pointwise ≥ the j = 2 map, strictly where b > 1, and both have the same image, hence the same sum. So every b = 1.
- *Coefficients.* Comparing coefficients gives a_(N−i)^p = b_i^(1/p^i) = a_(N−i)^(p²). Hence a_(N−i) ∈ F_p and b_i = a_(N−i). At exponent 1 the comparison gives c^(p^j) = d^(1/p^(N+j)) for j = 1, 2, hence c^(p²) = c and d = c^(p^(N+2)).
- *Converse.* Telescoping: t^(p^(N+j) + p^(N−i)) = (t^(1 + p^(i+j)))^(p^(N−i)) ≡ t^(1 + p^(i+j)), with coefficients in F_p, and symmetrically for the other pair. When c = d = 0 the witnesses lie in F_p[t].

The remaining claims follow from the lemma:
- **Dom** consists exactly of the elements c + L_P, where L_P = Σ a_i t^(p^i), P ∈ F_p[T] and c ∈ k ∩ F_(p²). Every P has the code L_P.
- **Eq.** (x − x')^(p²) − (x − x') = L_{P−P'}^(p²) − L_{P−P'}, because the constants satisfy c^(p²) = c. This vanishes if and only if P = P', by comparing top degrees. Add is handled the same way.
- **The condition uv ≡ tu^p.** Write u = t^(p^D) and v = t^(p^N). The left side reduces to exponent 1 + p^|N−D| if D ≠ N, and to exponent 2 (p odd) or 1 (p = 2) if D = N. The right side reduces to exponent 1 + p^(D+1). So the condition holds if and only if N = 2D + 1.
- **Mul.**
  - *Shapes of the codes.* By the lemma, x = c + Σ_{i≤D} a_i t^(p^i), y* = d + Σ_{j≤D} b_j t^(p^(N−j)) and z* = d'' + Σ_{l≤D} e_l t^(p^(N−l)).
  - *Reducing the products.* In x·y*, each term a_i·b_j·t^(p^i + p^(N−j)) reduces to a_i·b_j·t^(1 + p^(N−i−j)), because N − j ≥ D + 1 > i. Its exponent satisfies N − i − j ≥ 1. All products involving c or d reduce to exponent 1 or to a constant, and constants lie in ℘(k̄). Similarly t·z* = d''·t + Σ e_l·t^(1 + p^(N−l)) with N − l ≥ 1.
  - *Comparing coefficients.* Compare the coefficients at exponent 1 + p^(N−s) for s = 0, …, N − 1 = 2D. This gives Σ_{i+j=s} a_i·b_j = e_s for all s, that is, PR = B.
  - *Sufficiency.* Conversely, if PR = B, take D at least all three degrees, zero constants and the canonical codes. Every congruence then holds over F_p(t) by telescoping.

Positive answers are witnessed in F_p(t), and k(t) contains F_p(t) with t ↦ t. Negative answers persist because all necessity arguments were carried out in k̄(t). ∎

### Corollary 5

(a) There is a computable map sending each finite system S of polynomial equations over F_p[T] to a finite system S' of polynomial equations with coefficients in F_p[t]. It can be taken to be a single equation, using A² − tB² for conjunction and products for disjunction. For every field k of characteristic p, S has a solution in F_p[T] if and only if S' has a solution in k(t), if and only if S' has a solution in F_p(t).

(b) Hence, by Denef's theorem (J. Denef, "The Diophantine problem for polynomial rings of positive characteristic", Logic Colloquium '78), Hilbert's tenth problem with coefficients in F_p[t] is undecidable over k(t) for every field k of characteristic p. This includes k = F̄_p and every algebraically closed k.

(c) The same holds over every field F = k'(t) that is a simple transcendental extension of some subfield k', with t named. For example F = k(t_1, …, t_n) with t = t_1, where k' = k(t_2, …, t_n), or F = k((s))(t).

*Proof.* (a) Translate S through the interpretation of Theorem 4. (b) follows from (a) and Denef's theorem. (c) Apply (a) and (b) with k' as the constant field. Theorem 4 requires nothing of k beyond its characteristic. ∎

Relative to Fehm, Corollary 1.6, item (b) is the same undecidability statement, now with a proof that does not depend on the companion paper. Items (a) and (c) are uniform strengthenings.

### Proposition 6 (the FrobeniusQuartic route, corrected)

Let p be odd and a ∈ F_p \ {0, 1/4}. Such an a exists for all odd p; for p = 3, take a = 2. Put D = t² + t + a, A = −(2t+1)/D and B = (a − t²)/D. Let M_a(s) = −(s + 2a)/(2s + 1). Let k be any field of characteristic p.

(a) The k̄(t)-points (X, Y) of the affine quartic

a(AX²)² + (BY²)² + (AX²)(BY²) = 1

are exactly the points (X, Y) = (αA^h, βB^h) with h = (q − 1)/2, q = p^r for some r ≥ 0, and α² = β² = ε with ε ∈ {±1}. This is the affine form of H_{a,a} from FrobeniusQuartic, divided by D² and with Z = 1. The quotient coordinate u := (BY² − 1)/(AX²) of such a point equals t^q if ε = 1 and M_a(t^q) if ε = −1.

(b) The formula ∃X, Y (quartic ∧ u·AX² = BY² − 1) ∧ u ≡ t defines {t^(p^N) : N ≥ 0} in k(t).

*Proof.* (a) The classification of points is FrobeniusQuartic §1 with b = a (checked above). Every point has X ≠ 0. For the quotient coordinate: AX² = εA^q and BY² = εB^q. Since B − 1 = tA, the case ε = 1 gives u = (B^q − 1)/A^q = t^q. For ε = −1 we get u = (B^q + 1)/A^q = −(2a + T)/(2T + 1) with T = t^q.

(b) It remains to show that M_a(T) ≢ t. Let γ ∈ k̄ satisfy γ^q = −1/2. Then M_a(T) = −1/2 + (1/4 − a)(t − γ)^(−q), so M_a(T) − t ≡ (1/4 − a)^(1/q)·(t − γ)^(−1) plus a function regular at γ. This has a simple pole at γ, so it is not in ℘ by Lemma A. Witnesses for t^q lie in F_p(t): X = A^h, Y = B^h. ∎

### Proposition 7 (obstruction to removing t from the language)

Let φ(w) be an existential formula of the language of rings with parameters from k, and suppose k is infinite.

(a) If k(t) ⊨ φ(t), then k(t) ⊨ φ(c) for all but finitely many c ∈ k.

(b) Let Γ_{1=0}(w) be the translation through Theorem 4 of the false statement "1 = 0" of F_p[T], with t replaced by a variable w:

∃u, y (Pow_w(u) ∧ R_w(u, w, y) ∧ Eq(w, 0)).

If F_(p²) ⊆ k, then k(t) ⊨ Γ_{1=0}(c) for every c ∈ F_(p²) \ {0, 1}.

So prefixing "∃w" to the translation does not give a reduction for k ⊇ F_(p²). By (a), any reduction that leaves t out of the language must be sound at almost all constant values of the quantified generator.

*Proof.* (a) Write each inequation g ≠ 0 as ∃z (gz = 1). The witnesses are finitely many rational functions in k(t). For c ∈ k outside their finitely many poles, the evaluation t ↦ c is a ring homomorphism from the local ring at c to k. It sends the witnesses to a solution in k ⊂ k(t).

(b) Take u = y = w = c. Every congruence in Pow_c(c) and R_c(c, c, c) is then an identity, for example c·c^(p^j) = c^(p^j)·c. The equality test Eq(c, 0) is the equation c^(p²) = c, which holds because c ∈ F_(p²). ∎

---

## Enumeration-only data

All programs are exhaustive C++ searches; each run below finished within two minutes. None is used in a proof.

**Reversal lemma (`rev p r N lo hi`).** All pairs of Laurent polynomials x, y over k = F_(p^r) with exponents in [lo, hi] were tested against the four conditions with u = t^(p^N). Membership in ℘ was decided exactly for Laurent polynomials: reduce c·t^(pm) to c^(1/p)·t^m; then the reduced part must vanish and the constant must have absolute trace 0. Predicted count = p^(N+1) · |k ∩ F_(p²)|.

| p | q | N | exponents | candidates | solutions | predicted | not of shape (2) |
|---|---|---|---|---|---|---|---|
| 2 | 2 | 0 | [−1,3] | 32 | 4 | 4 | 0 |
| 2 | 4 | 0 | [−2,4] | 16 384 | 8 | 8 | 0 |
| 2 | 4 | 1 | [−2,5] | 65 536 | 16 | 16 | 0 |
| 2 | 4 | 2 | [−1,6] | 65 536 | 32 | 32 | 0 |
| 2 | 8 | 1 | [−1,5] | 2 097 152 | 8 | 8 | 0 |
| 2 | 16 | 1 | [−1,4] | 16 777 216 | 16 | 16 | 0 |
| 2 | 2 | 3 | [−3,12] | 65 536 | 32 | 32 | 0 |
| 3 | 3 | 1 | [−2,5] | 6 561 | 27 | 27 | 0 |
| 3 | 9 | 0 | [−1,3] | 59 049 | 27 | 27 | 0 |
| 3 | 9 | 1 | [−1,4] | 531 441 | 81 | 81 | 0 |
| 3 | 3 | 2 | [−2,11] | 4 782 969 | 81 | 81 | 0 |
| 5 | 5 | 1 | [−1,6] | 390 625 | 125 | 125 | 0 |
| 5 | 25 | 0 | [−1,2] | 390 625 | 125 | 125 | 0 |

In every run the constant pairs (c, d) satisfied c^(p²) = c and d = c^(p^(N+2)).

**Power predicate (`pow p r DN DD`).** All u = n/d over F_(p^r) were tested, with d monic, gcd(n, d) = 1, deg n ≤ DN and deg d ≤ DD. Membership of a general rational function in ℘(F_q(t)) was decided exactly: the denominator must be H^p, and A^p − A·H^(p−1) = numerator must be solvable, which is an F_p-linear system.

| p | q | bounds | u tested | satisfy conditions 1, 2 | satisfy 1, 2, 3 |
|---|---|---|---|---|---|
| 2 | 2 | 9 / 9 | 524 286 | 6: t, t², t⁴, t⁸, (t+t³+t⁷)/(1+t⁴+t⁶), (t+t³+t⁹)/(1+t⁶+t⁸) | 4: t, t², t⁴, t⁸ |
| 2 | 4 | 4 / 4 | 262 140 | 3: t, t², t⁴ | 3 |
| 3 | 3 | 7 / 6 | 4 782 966 | 2: t, t³ | 2 |

---

## Open questions

1. **No t in the language.** Is the existential theory of F̄_p(t) in the language of rings undecidable, with coefficients in F̄_p and t not named? Proposition 7 shows that quantifying the generator is not enough: a reduction must stay sound at almost all constant values of the generator. Fehm's corresponding argument for F_q(t) uses u^q ≠ u, which has no analogue over F̄_p.
2. **Function fields of curves.** Let K/k(t) be finite separable of degree n, and k arbitrary of characteristic p. Do the formulas of Theorem 4, read in K, still interpret F_p[T]?
   - If p ∤ n, then ℘(K·k̄) ∩ k̄(t) = ℘(k̄(t)), because [K·k̄ : k̄(t)] divides n.
   - The open point is the reversal lemma for x, y ∈ K·k̄ that do not lie in k̄(t). The pole step needs p²m − e_P > m and p ∤ e_P at every finite place P, where m is the pole order of x and e_P the ramification index. The support step needs a replacement for monomials.
   - If p | n, the naive transfer can fail. For example, t ∈ ℘(K) when K = k(t)(z) with z^p − z = t.
3. **Uniformity in p.** Is there a single positive-existential formula scheme, independent of p, interpreting F_p[T] in k(t) for all k of every positive characteristic? The present formulas use p in ℘, in the exponents p^j and p², and in u^p.
4. **Definability instead of interpretation.** For arbitrary k of characteristic p, is F_p[t] (or k[t]) existentially definable in k(t) with t named? Fehm's Corollary 1.5 asserts this for algebraic extensions of F_p, conditionally on his companion paper. Theorem 4 gives only an interpretation on additive-polynomial codes.
