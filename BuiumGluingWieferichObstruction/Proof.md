# Buium p-derivations as an arithmetic Kodaira–Spencer datum: the local axioms hold, the gluing fails at Wieferich primes

Status: written argument, not independently audited. The main conjectures (abc, Szpiro, ...) remain OPEN; nothing
here proves them.

Context: a reconstruction of the method behind the announcement of L. Alpöge and coauthor (December 2026,
statements only, alpo.ge/statements_only.tar.gz) predicts that abc comes from an arithmetic Kodaira–Spencer axiom:
for each x ∈ K ∖ {0, 1}, a "logarithmic differential" ω_x = dx/(x(x − 1)) with local orders o_p, archimedean norms,
and a degree formula. The companion package ArithmeticKodairaSpencerSzpiroAbc states this axiom precisely as
(K1) finite local calculus, (K2) archimedean log-derivative lemma, (K3) degree formula with log|D_K|, and proves
(K1) + (K2) + (K3) ⇔ abc. The only classical candidate that differentiates integers at a prime is Buium's
p-derivation. Here we test it as the source of (K1) and (K3).

Labels: PROVED, KNOWN (cited), KILLED (with the hypothesis stated), OPEN.

---

## 1. Set-up

Let 𝔭 be a prime of K over p, unramified, and O = O_{K_𝔭}, which is the Witt ring W(F_q). Let φ be its Frobenius
automorphism (the unique ring endomorphism with φ(x) ≡ x^p mod p). Buium's p-derivation is

    δ(x) = (φ(x) − x^p) / p,   x ∈ O,

which satisfies δ(x + y) = δx + δy + C_p(x, y), C_p(x, y) = (x^p + y^p − (x + y)^p)/p, and
δ(xy) = x^p δy + y^p δx + p δx δy (KNOWN, Joyal 1985; Buium 1996, 2005). For K = Q, φ = id on Z_p and δ is the Fermat
quotient δ(x) = (x − x^p)/p.

**Definition (local datum).** For x ∈ K_𝔭 ∖ {0, 1}, with ord = ord_𝔭:

- if x ∈ O (i.e. ord x ≥ 0): o_𝔭(x) := ord δ(x) − ord x − ord(x − 1);
- if ord x < 0: with u = 1/x, o_𝔭(x) := ord δ(u) − ord(1 − u).

This mimics ω = dx/(x(x − 1)) and, at a pole, ω = −du/(1 − u).

---

## 2. The local axioms hold at every unramified prime

**Proposition 1 (PROVED; (K1) with equality on the support).**

(a) If ord x = m ≥ 1 or ord(x − 1) = m ≥ 1, then o_𝔭(x) = −1.
(b) If ord x = −m < 0, then o_𝔭(x) = m − 1.
(c) If x and x − 1 are units, then o_𝔭(x) = ord δ(x) ≥ 0, with o_𝔭(x) > 0 iff φ(x) ≡ x^p mod p² (for K = Q:
    x^{p−1} ≡ 1 mod p², a Wieferich condition).

*Proof.* (a) If ord x = m ≥ 1: φ preserves valuations, so ord φ(x) = m < pm = ord x^p; hence ord δ(x) = m − 1, and
x − 1 is a unit, so o = −1. If ord(x − 1) = m ≥ 1, write x = 1 + y. Then
φ(x) − x^p = (φ(y) − y^p) − Σ_{0<i<p} C(p, i) y^i, where ord(φ(y) − y^p) = m and each ord(C(p, i) y^i) ≥ 1 + m.
So ord δ(x) = m − 1, x is a unit, o = −1. (b) ord u = m ≥ 1, so ord δ(u) = m − 1 by (a), and 1 − u is a unit.
(c) φ(x) ≡ x^p mod p gives ord(φ(x) − x^p) ≥ 1. ∎

So Buium's p-derivation is an exact arithmetic analogue of "ord(dx) = ord(x − a) − 1", at every unramified prime
simultaneously: (K1) holds with equality at the support of x(x − 1) and at the poles. The places where o_𝔭 > 0
off the support (Wieferich places) play the role of the ramification points of x, where dx vanishes.

**Proposition 2 (PROVED; non-vanishing (N) holds exactly off the roots of unity).** For x ∈ K and 𝔭 unramified
with x ∈ O_{K_𝔭}, δ(x) = 0 iff x is 0 or a root of unity of order prime to p (a Teichmüller element). In particular
the datum is non-zero at every unramified place iff x is neither 0 nor a root of unity. For K = Q: δ_p(x) = 0 iff
x ∈ {0, ±1} (p odd).

*Proof.* δ(x) = 0 iff φ(x) = x^p. The Teichmüller elements satisfy this. Conversely, if φ(x) = x^p then
φ^f(x) = x^{q} with q = p^f, and φ^f = id on W(F_q), so x^q = x, so x is 0 or a (q − 1)-th root of unity. ∎

This is the predicted dictionary "constants of the absolute derivation = 0 and the roots of unity", which matches the
announced abc having no exceptional set.

**Proposition 3 (PROVED; no datum at ramified primes).** If e(𝔭/p) ≥ 2, then O_{K_𝔭} has no ring endomorphism φ
with φ(x) ≡ x^p mod p.

*Proof.* Normalise ord(p) = e. Let π be a uniformiser, π^e = pu with u a unit. If φ existed, φ(π) = π^p + pa has
ord ≥ min(p, e) ≥ 2. But φ(π)^e = p φ(u) and φ(u) ≡ u^p mod p is a unit, so e · ord φ(π) = e, ord φ(π) = 1.
Contradiction. ∎

So the Buium datum exists exactly at the unramified primes, and is missing exactly on the support of the different,
which is where the term δ_K = log|D_K|/d of (K3) lives. That is a non-trivial consistency check of the dictionary
"deg Ω_{O_K} = log|D_K|": the degree term sits where the Frobenius lift fails.

---

## 3. The gluing: the degree formula becomes abc plus a Wieferich sum

**Proposition 4 (PROVED; the exact degree of the glued datum over Q).** Let a, b, c be pairwise coprime non-zero
integers with a + b = c, and x = a/c. With the Buium datum at every prime,

    Σ_p o_p(x) log p = log|c| − log rad(abc) + W(a, c),   W(a, c) := Σ_{p ∤ abc} (ord_p(a^{p−1} − c^{p−1}) − 1) log p,

where W(a, c) ∈ [0, +∞] is a sum of non-negative terms.

*Proof.* By Proposition 1: each p | a (zero of x) and each p | b (zero of x − 1 = −b/c) contributes −log p; each
p | c with ord_p c = m (pole of order m) contributes (m − 1) log p, in total log|c| − log rad(c). For p ∤ abc,
x and x − 1 are units and o_p = ord_p(x − x^p) − 1 = ord_p(x^{p−1} − 1) − 1 = ord_p(a^{p−1} − c^{p−1}) − 1. ∎

**Corollary 5 (PROVED).** With the Buium datum at the finite places and any archimedean datum satisfying (K2) with
error E_∞, the degree formula (K3) at x = a/c with error E_deg is equivalent to

    h(x) + W(a, c) ≤ N¹(x) + E_∞ + E_deg,       (abc-W)

since log|c| + log⁺|a/c| = log max(|a|, |c|) = h(x), N¹(x) = log rad(abc) and δ_Q = 0.

So the glued Buium datum satisfies the arithmetic Kodaira–Spencer axiom iff abc holds in the strengthened form
(abc-W), in which the Wieferich sum is added to the height.

**Corollary 6 (PROVED).** If the glued Buium datum satisfies KS_Q(ε, C), then for every coprime pair (a, c) the
weighted Wieferich sum W(a, c) is finite; in particular, at x = 1/2 (a = b = 1, c = 2, h = N¹ = log 2),

    Σ_{p odd, 2^{p−1} ≡ 1 mod p²} (ord_p(2^{p−1} − 1) − 1) log p ≤ (2 ε log 2 + C),

so there are only finitely many base-2 Wieferich primes, and similarly finitely many Wieferich primes for every base.

**Theorem 7 (KILLED, conditional).** If there are infinitely many base-2 Wieferich primes, the glued Buium datum
violates the degree formula (K3) at x = 1/2 for every ε and C: its degree is +∞.

*Status of the hypothesis* (KNOWN): only 1093 and 3511 are known; the standard heuristic predicts about log log X
base-2 Wieferich primes up to X, hence infinitely many (Crandall–Dilcher–Pomerance 1997). Neither finiteness nor
infiniteness is known for any base (to the best of our knowledge). Silverman (1988) proved that abc implies
infinitely many NON-Wieferich primes in every base; (abc-W) would go much further and predict finitely many
Wieferich primes, against the heuristic. So: KILLED modulo the Wieferich heuristic; unconditionally, the glued
Buium datum makes the Kodaira–Spencer axiom at least as strong as abc, plus a statement expected to be false.

**Proposition 8 (PROVED; renormalising gives nothing).** If one keeps Buium's o_p at the support of x(x − 1) and at
poles, and sets o_p := 0 at all other primes (discarding the Wieferich zeros), then Σ_p o_p log p =
log|c| − log rad(abc) exactly, and (K3) is literally abc over Q. This is the tautological datum of the companion
package: Buium's derivations contribute (K1) and (N) and nothing towards (K3).

**Number fields (PROVED, same computation).** For x ∈ K, at unramified 𝔭 with x, x − 1 units, o_𝔭(x) = ord_𝔭 δ(x)
≥ 0, and the glued degree is d(h(x) − m(x, ∞) − N¹(x)) + W_K(x) + (ramified places, no datum), with
W_K(x) = Σ_{𝔭 unram., x, x−1 ∈ O^×} ord_𝔭(δ x) log N𝔭. The conclusion of Corollary 6 and Theorem 7 is the same.

---

## 4. What this says about the missing object

1. (K1) and (N) are local and are available now, from Buium's p-derivations, with constants of the derivation
   exactly the roots of unity (Propositions 1–2). The needed object is therefore not missing locally.
2. The datum is missing exactly at ramified primes (Proposition 3), where the discriminant term must be produced.
3. The obstruction is global: δ_p on Z_p uses the identity Frobenius, so δ_p(x) has extra zeros at Wieferich
   places, which are uncontrolled and expected infinite in number (Theorem 7); discarding them returns abc itself
   (Proposition 8). Any working absolute derivation must move: its Frobenius lifts cannot be the identity on Z_p,
   i.e. it must live on a larger object (a self-product or a q-deformation), in line with the requirement that
   Frobenius lifts at all primes exist only on auxiliary objects, never on O_K (companion obstruction package).
4. The error of the axiom must be at least √h/log h infinitely often (companion package, Theorem 6); in the Buium
   datum the Wieferich sum has the wrong sign to supply it (it adds to the degree), so the error must sit in the
   archimedean lemma (K2) or in a correction at ramified places.

## 5. Status table

| # | statement | status |
|---|---|---|
| 1 | Buium datum satisfies (K1) at every unramified prime, with equality on the support | PROVED |
| 2 | datum non-zero iff x is not 0 or a root of unity (constants = roots of unity) | PROVED |
| 3 | no Frobenius lift, hence no datum, at ramified primes: the gap is the support of the different | PROVED |
| 4 | glued degree over Q = log|c| − log rad(abc) + W(a, c), W = weighted Wieferich sum | PROVED |
| 5 | (K3) for the glued datum ⇔ abc-W: h(x) + W(a, c) ≤ N¹(x) + error | PROVED |
| 6 | (K3) for the glued datum ⇒ finitely many Wieferich primes in every base | PROVED |
| 7 | glued Buium datum fails (K3) at x = 1/2 if base-2 Wieferich primes are infinite | KILLED, conditional (heuristic, OPEN) |
| 8 | discarding Wieferich zeros returns exactly abc (tautology) | PROVED |
| — | an object satisfying (K1) + (K3); abc | OPEN |

## 6. Weakest steps

1. Theorem 7 is conditional on an open (though heuristically supported) statement; it is not an unconditional kill.
2. The claim that no base is known to have finitely many Wieferich primes is from memory.
3. Only the naive gluing (identity Frobenius on each Z_p) is tested; Buium's p-jet spaces of curves and the
   δ-modular forms are not.

## References

Alpöge and coauthor, announcement and statements, December 2026 (statements only), alpo.ge/statements_only.tar.gz.
Buium, Geometry of p-jets, Duke Math. J. (1996); Arithmetic Differential Equations, AMS (2005). Crandall, Dilcher,
Pomerance, A search for Wieferich and Wilson primes, Math. Comp. (1997). Joyal, δ-anneaux et vecteurs de Witt, C. R.
Math. Rep. Acad. Sci. Canada (1985). Silverman, Wieferich's criterion and the abc-conjecture, J. Number Theory
(1988).
