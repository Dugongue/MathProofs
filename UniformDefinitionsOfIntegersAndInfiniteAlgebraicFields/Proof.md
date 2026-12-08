# Uniform definitions of Z across number fields, and infinite algebraic fields: proofs

"Announced" refers to the Lean statements of L. Alpöge and coauthor (December 2026), released without proofs. "PV" is
Pasten–Vidaux (arXiv 2611.24748); "Theorem 3.1" refers to the subfield version in the companion package
MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc. A Diophantine (existential) formula means
φ(x) = ∃y P(x, y) = 0 with P ∈ Z[x, y].

## 1. No uniform Diophantine definition on cofinal families

**Lemma 1.1 (persistence; PROVED).** Let L be an algebraic extension of Q and 𝓕 a family of number fields contained in L
that is cofinal: every finite subextension of L/Q lies in some member of 𝓕. If one Diophantine formula φ defines Z in
every member of 𝓕, then φ defines Z in L.

*Proof.* If x ∈ Z, then φ(x) holds in a member F ⊆ L, hence in L (existential formulas go up). If φ(x) holds in L with
witnesses y, then x and y lie in a finite subextension, hence in a member F; so φ(x) holds in F and x ∈ Z. ∎

**Theorem 1.2 (PROVED, from the cited decidability theorems).** There is no Diophantine formula defining Z in every
member of any cofinal family of number fields inside L, for each of:

1. L = Q^tr, the field of totally real algebraic numbers. In particular no single Diophantine formula defines Z in all
   totally real number fields (or in all totally real Galois fields).
2. L = Q̄ ∩ Q_p for a fixed embedding Q̄ → Q̄_p. In particular no single Diophantine formula defines Z in all number fields
   having a prime above p of residue degree 1 and ramification index 1.
3. L = Q̄ ∩ R. In particular no single Diophantine formula defines Z in all number fields with a real place.
4. L = Q̄ (all number fields).

*Proof.* By Lemma 1.1 such a formula would define Z in L, so H10(Z) would reduce to H10(L) and the existential theory of
L would be undecidable. But the full first-order theory of L is decidable in each case: (1) Fried–Haran–Völklein (1994);
(2) L is p-adically closed (henselian, algebraically closed in Q_p, elementarily equivalent to Q_p), and Th(Q_p) is
decidable (Ax–Kochen, Ershov); (3) L is real closed (Tarski); (4) Q̄ is algebraically closed. For the families: a number
field F embeds in Q_p (resp. R) iff it has a prime above p with e = f = 1 (resp. a real place); the subfamily of those
contained in L for the fixed embedding is cofinal in L. ∎

Remarks.
- Case 4 is classical. Case 1 is the instructive one: J. Robinson defined Z first-order in the *ring* of totally real
  integers, while the *field* Q^tr is decidable; so for fields even first-order uniformity on totally real fields is
  impossible in the strong sense that no formula persists. Mazur–Rubin–Shlapentokh (arXiv 2208.09963) record the
  analogous non-uniformity for rings of integers.
- Consequence for the announced statements. The announced abc (AbcInequalityRelative, `AllDegrees`) is uniform over
  all number fields, but any Pasten–Vidaux-type Diophantine definition built from it must depend on the field beyond
  the constants: on a cofinal family of totally real fields, or of fields with a split prime over p, no uniform
  definition exists at all. The multiquadratic definitions of the companion package depend on K through the curves
  E_N and the finite exceptional sets, consistently with this.
- Not excluded: a uniform definition over all quadratic fields, or over all real multiquadratic fields (these families
  are not cofinal in Q^tr). OPEN.

## 2. Infinite algebraic fields: the three inputs of the Pasten–Vidaux mechanism

The proof of Theorem 3.1 (and of PV) uses, over the field in question:

(R) rank stability: a Diophantine group Γ of points of an abelian variety over Q, lying in A(k) for subfields k with
    trivial intersection and containing a non-torsion rational point;
(C) abc with a constant, to get (d − 4 − ε)h(b) ≤ Ň(G(b)) + C;
(N) Northcott, to turn a height bound into finiteness of X ∖ Q.

Over an infinite algebraic field L each of these can fail.

**Proposition 2.1 (rank; PROVED, elementary).** For every elliptic curve E over Q, rank E(Q(√d)) > rank E(Q) for infinitely
many squarefree d. Hence rank E(L) = ∞ for every field L containing infinitely many quadratic fields (Q^ab, Q^(2), Q^tr,
Q^(d) of Bombieri–Zannier), and no elliptic curve over Q can serve as in (R) with k = Q for such L.

*Proof.* Write E: y² = f(x). For x₀ ∈ Q with f(x₀) ≠ 0 put d = f(x₀); the twist E^d: dy² = f(x) has the point (x₀, 1),
which has infinite order except for finitely many x₀: a torsion point of a quadratic twist with rational x-coordinate
comes from a torsion point of E over a quadratic field, of bounded order (Kamienny–Kenku–Momose), and there are finitely
many of those. If only finitely many square classes d
occurred, then Q would be covered by the x-coordinates of the rational points on finitely many double covers
d_i y² = f(x), each a thin set; finitely many thin sets do not cover Q (Hilbert irreducibility). Finally
rank E(Q(√d)) = rank E(Q) + rank E^d(Q). ∎

**Proposition 2.2 (the announced uniform abc does not give finiteness; PROVED).** Let F range over number fields and
δ_F = log|disc F|/[F : Q]. The announced `AllDegrees` inequalities have the shape

    h(x) ≤ A·N(x) + B·δ_F + C·(1 + log[F : Q])^E      (x ∈ F ∖ {0, 1}),

with explicit (A, B, C, E) (slope A = 2 + 1/(t+1), B = A, E = 2^60; or A = 1 + 1/(t+1) with larger B, C, E). Run Lemma 1.1
of the companion package inside a number field F ⊆ L. The resulting bound for an element b ∈ X ∖ k is

    h(b) ≤ c₁·δ_F + c₂·(1 + log[F : Q])^E + c₃ + c₄·ρ_F,

where ρ_F = Σ_{p ramified in F} log p comes from the excluded primes in Lemma 1.1, and c_i depend only on G, A, B, C, E.

(a) The δ_F term cannot be removed from any uniform abc: for an integer a ≥ 3 with a(a − 1) squarefree and n ≥ 2, let
    F_n = Q((a(a − 1))^{1/n}) (degree n, Eisenstein at every p | a(a − 1)) and x = a. Every prime dividing a(a − 1) is
    totally ramified, so N(x) = log(a(a − 1))/n ≤ 2 log a/n, while h(x) = log a. With B = 0 the inequality would give
    log a ≤ 2A·log a/n + C′(1 + log n)^E for all a, false for n > 4A and a large.
(b) Consequently, in any infinite L the bound above is met by infinitely many elements whenever L contains number fields
    F of unbounded degree having generators of height ≤ δ_F/2 + O(1). This holds if L contains infinitely many number
    fields with a real place, by the Vaaler–Widmer small-generator theorem for fields with a real embedding (cited,
    not re-read). So for such L, (C) and (N) together give no finiteness, even when (R) holds.
(c) In L = Q(μ_{p^∞}) (one ramified prime, so ρ_F = log p), δ_F = (n − 1/(p − 1)) log p for F = Q(μ_{p^n}), so the bound is
    h(b) ≪ (log deg b)^E; but already the elements 2ζ (ζ a root of unity) form an infinite set of height log 2. Northcott
    fails, and the mechanism gives no finiteness, although (R) is available there for suitable curves (Kato, Rohrlich,
    Ribet; see Mazur–Rubin–Shlapentokh Theorem 1.10, which uses exactly this to define Z in the ring of integers of such
    fields).

*Proof.* The displayed bound is Step 2–3 of Lemma 1.1 with the constants of the announced inequality pushed through the
Belyi map (a fixed finite composition of rational maps defined over Q, which multiplies the coefficients by constants
depending only on G); the excluded-prime term is bounded by Σ_{𝔭 above ramified p} log N𝔭/[F:Q] ≤ Σ log p. (a) is the
computation stated. (b) If α generates F with h(α) ≤ δ_F/2 + O(1), then α satisfies the bound with c₁ ≥ 1/2; infinitely
many such F give infinitely many α. (c) is immediate. ∎

**Corollary 2.3 (exact status of Q^ab; OPEN with located obstruction).** Over Q^ab both (R) (Proposition 2.1, for every
elliptic curve over Q) and (N) (roots of unity) fail, so neither PV nor Theorem 3.1 reaches H10(Q^ab), with or without
the explicit uniform constants of the announcement. The ring version over abelian fields with finitely many ramified
primes is known (Mazur–Rubin–Shlapentokh, Theorem 1.10); the field version needs a replacement for Northcott.

## 3. Self-check

- Lemma 1.1 needs cofinality, not directedness; it uses only that existential formulas with integer coefficients persist
  upward and that witnesses lie in a finite subextension.
- Theorem 1.2 uses decidability of the existential theory only; the cited theorems give the full theory.
- Proposition 2.1 is over Q only. For Weil restrictions Res_{F/Q}E with F ≠ Q, whether rank grows in infinitely many
  quadratic twists by rational d is not settled here (the twist trick produces d ∈ F); so we do not claim that Theorem 3.1
  fails over Q^(2) for every Weil-restricted variety.
- Weakest step: Proposition 2.2(b) cites the Vaaler–Widmer small-generator bound; (a) and (c) are self-contained.
