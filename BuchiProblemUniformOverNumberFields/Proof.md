# Büchi's problem uniformly over number fields: proofs

"Announced" refers to the Lean statements of L. Alpöge and coauthor (December 2026), released without proofs.

## 0. The announced statement, read exactly

`UniformBombieriLang.Statement` is the conjunction of `Uniform`, `Lang` and `Count`, all of the form `Uniformly p`:

> for every algebraically closed field k of characteristic 0, every σ, N with N ≤ σ, every set t ⊆ k algebraically
> independent over Q, every intermediate field K of k over Q(t) with [K : Q(t)] ≤ σ, and every X ⊆ k^N cut out by
> polynomials over k of total degree ≤ σ, the property p holds with the bound B = ack(23, σ + 1).

We use only `Lang`: the K-points of X (points of X with all coordinates in K) lie in the union of at most B sets
Z ⊆ X, each Zariski closed in X, irreducible, cut out in degree ≤ B, and such that Z does **not dominate** a variety of
general type. "Dominates" (Lean `Dominates e Z`) means: for a generic point ξ of Z, some field W = k(a_1(ξ)/b(ξ), …) of
rational functions of degree ≤ e is not k itself and is of general type (Lean `GeneralType`: finitely generated, with an
m-pluricanonical form g such that g, g·z_1, …, g·z_n are regular at every divisorial valuation, z a transcendence basis).
So Z is either a point, or a curve of geometric genus ≤ 1, or a variety of dimension ≥ 2 with no dominant rational map
onto a positive-dimensional variety of general type. No hypothesis on X is needed, and B does not depend on K beyond σ.

Taking t = ∅ and k = Q̄ (or C): K ranges over all number fields of degree ≤ σ. Taking t ≠ ∅: K ranges over finitely
generated fields of degree ≤ σ over a purely transcendental field.

## 1. Büchi sequences

For a field K of characteristic 0, a **Büchi sequence** of length M is (x_1, …, x_M) ∈ K^M with

    x_{i+2}² − 2x_{i+1}² + x_i² = 2   (1 ≤ i ≤ M − 2).

Equivalently u_i := x_i² = i² + a i + b for some a, b ∈ K (second difference 2). It is **trivial** if u_i = (c + i)² for
some c ∈ K, i.e. a² = 4b. Büchi's problem over K asks for M such that every Büchi sequence of length M is trivial.

Let X_n ⊂ A^n be the Büchi surface, cut out by the n − 2 quadrics above. A trivial line is {(ε_1(c + 1), …, ε_n(c + n)) : c}
for fixed signs ε ∈ {±1}^n.

**Lemma 1.1 (PROVED).** A K-point of X_n is a trivial sequence iff it lies on a trivial line. A nontrivial sequence lies on
no trivial line, even over k.

*Proof.* If x_i² = (c + i)² for i = 1, …, n with c ∈ k, the quadratic polynomials i² + ai + b and (c + i)² agree at n ≥ 3
points, so a = 2c, b = c², a² = 4b; and then c = a/2 ∈ K. ∎

**Geometric input (Vojta 2000; cited through the survey of Pasten, Pheidas and Vidaux, not re-read).** For n ≥ 8, X_n is
a surface of general type, and its only curves of geometric genus 0 or 1 are the trivial lines. (Vojta deduced Büchi's
problem over Q, and, as noted by Yamagishi and Pasten, over number fields, from the Bombieri–Lang conjecture.)

## 2. Uniform Büchi bound

**Theorem 2.1 (CONDITIONAL on UniformBombieriLang.lean, conjunct `Lang`, and Vojta's geometric input).** Let σ ≥ 8 and
B = ack(23, σ + 1). For every number field K with [K : Q] ≤ σ, and more generally every field K finite of degree ≤ σ over a
purely transcendental extension Q(t) inside an algebraically closed field of characteristic 0, every Büchi sequence in K
of length ≥ B + 8 is trivial.

*Proof.* Apply `Lang` with N = 8 ≤ σ and X = X_8 (six quadrics, degree 2 ≤ σ). The K-points of X_8 lie in at most B
irreducible closed Z ⊆ X_8 not dominating a variety of general type. No Z is 2-dimensional (a surface component of X_8
is of general type and dominates itself). A 1-dimensional Z has geometric genus ≤ 1 (a curve of genus ≥ 2 dominates itself),
so it is a trivial line, whose K-points are trivial (Lemma 1.1). Hence the nontrivial K-points of X_8 lie in the
0-dimensional Z, and there are at most B of them.

Let (x_1, …, x_M) be a nontrivial Büchi sequence in K. For 0 ≤ j ≤ M − 8 the window (x_{j+1}, …, x_{j+8}) is a K-point
of X_8 with squares (i + j)² + a(i + j) + b = i² + (a + 2j)i + (b + aj + j²); its discriminant (a + 2j)² − 4(b + aj + j²) =
a² − 4b ≠ 0, so every window is nontrivial. Windows with different j have different linear coefficients a + 2j, hence are
different points. So M − 7 ≤ B. ∎

Remarks. (1) The bound depends only on the degree bound σ, not on the field: one explicit M works for all number
fields of degree ≤ σ. For [K : Q] ≤ 8 take σ = 8. (2) Over function fields K ⊇ Q(t) the conclusion is consistent with
the unconditional results of Vojta (meromorphic functions) and Pheidas–Vidaux (function fields). (3) Only the
qualitative `Lang` conjunct is used; `Count` and `Uniform` are not needed.

## 3. Logical consequences

**Corollary 3.1 (CONDITIONAL, same).** Let M = ack(23, σ + 1) + 8. For every field K as in Theorem 2.1 and x, y ∈ K:

    y = x²   ⟺   y + 2ix + i² is a square in K for i = 1, …, M.

Hence multiplication is positive-existentially definable in (K; 0, 1, +, Sq), where Sq is the unary predicate "is a
square", by one formula independent of K, and the positive-existential theory of (K; 0, 1, +, Sq) is many-one equivalent
to H10(K), uniformly in K.

*Proof.* ⇒: y + 2ix + i² = (x + i)². ⇐: the values u_i = y + 2ix + i² have second difference 2, so square roots of them
form a Büchi sequence of length M, trivial by Theorem 2.1: u_i = (c + i)² for i ≤ M, and comparing quadratics in i gives
x = c, y = c². Multiplication: z = xy iff (x + y)² = x² + y² + z + z, using three instances of squaring. Integer
coefficients are sums of 1. Conversely Sq(u) iff ∃v v² = u. ∎

**Corollary 3.2 (CONDITIONAL).** The positive-existential theory of (K; 0, 1, +, Sq) is undecidable (indeed Σ₁-complete)
for: K = Q (assuming Bhargava–Burungale; Büchi over Q needs only the non-uniform statement, repository package
SuccessorCoprimalityAndSquaresUnderAnnouncedBounds); every quadratic field (with HilbertTenthQuadraticFieldsUnderAnnouncedAbc);
every multiquadratic field (with MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc). Each of these uses, in addition to
UniformBombieriLang (`Lang`), the announced abc over K and Bhargava–Burungale.

*Proof.* Corollary 3.1 and the cited Σ₁-completeness of H10(K). ∎

## 4. Self-check

- Fidelity: `Lang` has no hypothesis on X; we checked that a curve of genus ≥ 2 and a surface of general type each
  dominate a general-type variety in the Lean sense (take the identity map: W = the function field). We did not verify
  every clause of the Lean `GeneralType` definition against bigness of the canonical class.
- Quantifiers: B depends on σ only; the field K is arbitrary among those of degree ≤ σ over some Q(t). N = 8 and the
  degree 2 of the equations must be ≤ σ, which is why σ ≥ 8.
- Characteristic 0 is used in Lemma 1.1 (division by 2) and is part of the Lean hypothesis.
- Weakest step: Vojta's classification of genus ≤ 1 curves on X_8, cited, not re-derived; and irreducibility of X_8 is not
  used (every surface component is of general type by Vojta).
