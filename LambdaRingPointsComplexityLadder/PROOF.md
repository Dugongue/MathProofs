# Proofs: Λ-ring points, Witt vectors and Buium derivations

Status: informal, not independently audited. No computation is used as proof.

Conventions. Rings are commutative with 1. For a torsion-free ring, a Λ-structure is the same as a family of commuting ring endomorphisms ψ_p (p prime) with ψ_p(a) ≡ a^p mod p (Wilkerson); we write ψ_m for the composite over the prime factorisation of m. Following Borger, a Λ-ring is the ring of functions of an affine scheme with descent data to F₁. We call a ring map φ: A → B between rings with Adams operations a **ψ-map** if φ∘ψ_m = ψ_m∘φ for all m. The ring Z carries a unique Λ-structure, with ψ_m = id and λ^i(k) = C(k, i).

For a commutative monoid M, Z[M] carries the **toric** Λ-structure ψ_m(g) = g^m for g ∈ M. This is Borger's base change M ⊗_{F₁} Z of the monoid scheme Spec M (Deitmar).

---

## 1. Frobenius-fixed elements recover the monoid

**Theorem 1.** Let M be a commutative cancellative monoid whose group completion is torsion-free, and fix m ≥ 2. In the toric Λ-ring Z[M],

  { f ∈ Z[M] : ψ_m(f) = f^m } = { εg : g ∈ M, ε ∈ Z, ε^m = ε }.

So the set is {0} ∪ M when m is even and {0} ∪ M ∪ −M when m is odd. Imposing the condition for m = 2 and m = 3 together gives exactly {0} ∪ M.

*Proof.* A torsion-free abelian group admits a total order compatible with multiplication (Levi). Fix one on the group completion of M. Then g < h implies g^m < h^m.

Let f = Σ a_k k ≠ 0, let g be the largest element of the support and a = a_g. The largest monomial of ψ_m(f) = Σ a_k k^m is a g^m, and the largest monomial of f^m is a^m g^m. Hence a^m = a.

Suppose the support has a second element, and let h be the largest one below g, with b = a_h ≠ 0. A product of m support elements equals g^{m−1}h only if it has m − 1 factors equal to g and one equal to h. Every product with two or more factors below g is at most g^{m−2}h² < g^{m−1}h. Every product with exactly one factor k < h is g^{m−1}k < g^{m−1}h. So the coefficient of g^{m−1}h in f^m is m a^{m−1} b, which is nonzero because Z is torsion-free and a, b ≠ 0.

In ψ_m(f) the monomials are k^m for k in the support. Since h^m < g^{m−1}h < g^m, the equation k^m = g^{m−1}h would need h < k < g, and no support element lies there. So the coefficient of g^{m−1}h in ψ_m(f) is 0, a contradiction. Hence f = a g with a^m = a. In Z this means a ∈ {0, 1}, or also a = −1 when m is odd. The converse is immediate. ∎

**Corollary 1.1.** The monoid M (with an absorbing 0) is quantifier-free definable in the structure (Z[M], +, ·, ψ_2, ψ_3). The F₁-model of a toric Λ-ring can therefore be read off from its Adams operations.

A ψ-map Z[M] → Z[N] between toric Λ-rings sends M into {0} ∪ N. This recovers, for this class, Borger's statement that maps of F₁-schemes between toric objects are monoid maps.

---

## 2. The ψ-point ladder

Let A = Z[x_1, …, x_n] with the toric structure ψ_m(x_i) = x_i^m. Given f_1, …, f_k ∈ A, let I be the smallest ψ-stable ideal containing them. A **ψ-point** of A/I is a ψ-map A → Z that kills I. These are Borger's F₁-points with values in Z.

**Lemma 2.1.** The ψ-points of A/I are exactly the χ ∈ {0, 1}^n with f_j(χ) = 0 for all j.

*Proof.* A ψ-map φ satisfies φ(x_i)^m = φ(x_i^m) = φ(ψ_m x_i) = ψ_m φ(x_i) = φ(x_i). For m = 2 this forces φ(x_i) ∈ {0, 1}. Conversely, for χ ∈ {0, 1}^n we have χ^m = χ, so (ψ_m f)(χ) = f(χ^m) = f(χ) for every f. Evaluation at χ therefore commutes with every ψ_m, and it kills every ψ_m(f_j), hence all of I, iff it kills every f_j. ∎

**Theorem 2 (ladder).** Measure the size of a relation by its number of terms.

(a) **Two terms: P.** If every f_j has at most two terms, then existence of a ψ-point is decidable in linear time. This covers the Deitmar presentations x^α − x^β and x^α, and also a x^α + b x^β and a x^α + b in general.

(b) **Three terms: NP-complete.** Allowing relations with three terms, already of the single shape x + y − 1, together with monomials, makes existence of a ψ-point NP-complete.

(c) **Free λ-generators: Σ⁰₁-complete.** Let Λ_n be the free Λ-ring on n generators (n-fold tensor power of the ring of symmetric functions). For f_1, …, f_k ∈ Z[e_1(x_1), …, e_1(x_n)] ⊂ Λ_n, the ψ-points of Λ_n/(Λ-ideal of the f_j) are the integer zeros of the f_j. So existence of a ψ-point for finitely presented Λ-rings is Σ⁰₁-complete.

*Proof.* (a) By Lemma 2.1, only χ ∈ {0, 1}^n matters. On {0, 1}^n a monomial x^α takes the value AND(α) = Π_{i ∈ supp α} χ_i. Consider a two-term relation a·AND(α) + b·AND(β) = 0 with a, b ≠ 0. The pair (AND α, AND β) can only be (0, 0), or (1, 1) when a + b = 0. If a + b = 0 the relation says AND(α) ↔ AND(β), which is the Horn clauses AND(α) → x_i for i ∈ supp β and AND(β) → x_i for i ∈ supp α. Otherwise it says AND(α) = AND(β) = 0, which is two negative Horn clauses. A one-term relation a·AND(α) = 0 is a negative Horn clause. A relation a·AND(α) + b = 0 is either impossible or forces AND(α) = 1, i.e. unit clauses. All constraints are Horn, so Horn-SAT decides them in linear time (Dowling–Gallier).

(b) Membership in NP: guess χ ∈ {0, 1}^n. For hardness, reduce 3-SAT. For each variable introduce x and x' with x + x' − 1 = 0, so x' = 1 − x on {0, 1}. A clause ℓ₁ ∨ ℓ₂ ∨ ℓ₃ becomes the monomial relation ℓ̄₁ ℓ̄₂ ℓ̄₃ = 0, where ℓ̄ is the complementary variable. So every relation has at most three terms.

(c) A Λ-map Λ_n → Z is determined by the images k_i ∈ Z of the generators, and every choice of k ∈ Z^n occurs, by freeness and because Z is a Λ-ring. A Λ-map kills the Λ-ideal generated by the f_j iff it kills the f_j, since λ^i(0) = 0 and ψ_m(0) = 0. So the ψ-points are {k ∈ Z^n : f_j(k) = 0}. That set is Σ⁰₁, and it is Σ⁰₁-complete by Matiyasevich–Robinson–Davis–Putnam. ∎

**Remarks.**
1. The **toric versus free** distinction is the F₁-type of a generator. A toric generator (ψ_m x = x^m) has Z-valued F₁-points {0, 1}. A free λ-generator (ψ_m x = p_m(x), a power sum) has every integer as an F₁-point. Borger identifies the free Λ-ring on one generator with the Weil restriction of the affine line from Z to F₁, so the unrestricted Z-line is exactly what carries Σ⁰₁.
2. **Comparison with Z-points.** For binomial systems the Z-points are NP-complete (`MonoidSchemeShadowOfManinsTheorem`, 9038dd0), while the ψ-points are in P by (a). The F₁-points keep only the support semilattice. The unit and torus part, where the integer-programming hardness sits, is invisible to them.
3. **Other targets.** For ψ-points of Z[M] with values in the toric Λ-ring Z[C_N] (the cyclic group algebra), the same argument shows a point is a monoid map M → C_N ∪ {0}. For binomial presentations this is a support pattern plus a linear system over Z/N, which is again polynomial time (Smith normal form).
4. The 2 / 3 line in (a)/(b) is the "length-3 additive relation" line of the semilattice methods packages (`SemilatticeMethodsForManinIndex`). At the level of F₁-points it separates P from NP rather than decidable from undecidable. The jump to Σ⁰₁ needs a different ingredient, the free generator.

---

## 3. Witt vectors

Write W(A) for the big Witt vectors, realised as 1 + tA[[t]], and w_1: W(A) → A for the first ghost component, 1 + a_1 t + … ↦ a_1. This is a ring homomorphism. H10_Z(R) is the set of polynomials over Z with a zero in R.

**Theorem 3.** (a) For every ring A, H10_Z(W(A)) ⊆ H10_Z(A).
(b) If A carries a Λ-structure, then H10_Z(W(A)) = H10_Z(A). In particular H10_Z(W(Z)) = H10(Z) is undecidable, and the same holds for W(Z[M]), W(Z[t]) and W(O) for every Λ-ring O.
(c) The inclusion in (a) can be strict: for A = F_p, the constant polynomial p has a zero in F_p but not in W(F_p), which is torsion-free.
(d) For a perfect field k of characteristic p, the p-typical Witt ring W(k) has decidable first-order theory whenever k does. Examples are k = F_q and k = F̄_p. So H10(W(F_q)) and H10(W(F̄_p)) are decidable.

*Proof.* (a) Apply w_1 to a solution. (b) The Λ-structure is a ring map λ_t: A → W(A), a ↦ Σ λ^i(a) t^i, with w_1∘λ_t = id_A. So A is a retract of W(A), and zeros transport both ways. (c) The big Witt vectors of an F_p-algebra decompose as a product of p-typical Witt rings, and W(F_p) is a product of copies of Z_p. (d) W(k)[1/p] is a henselian, unramified, mixed-characteristic valued field with value group Z and perfect residue field k. The Ax–Kochen–Ershov principle for unramified fields (Ershov; see also Bélair, and Anscombe–Jahnke for the general unramified case) makes its theory determined by, and recursively axiomatised from, Th(k). The valuation ring W(k) is definable. ∎

So Witt vectors never create undecidability. Globally they inherit H10 of their Λ-ring, and locally they inherit the residue field's theory.

---

## 4. Buium derivations over Z, Q and Z_p

Buium's p-derivation on a p-torsion-free ring with Frobenius lift φ is δ_p(x) = (φ(x) − x^p)/p.

**Theorem 4.** (a) On every p-torsion-free ring whose only Frobenius lift is the identity, δ_p(x) = (x − x^p)/p. This covers Z, Z_(S), Z_p and every ring with a unique ring endomorphism. The graph of δ_p is the zero set of py − x + x^p. So every system of δ_p-polynomial equations over such a ring is equivalent to a polynomial system with one extra unknown per occurrence of δ_p. The Diophantine problems over (Z, +, ·, δ_p) and over (Z, +, ·) coincide up to this linear-size translation.
(b) The δ_p-constants of Z are {0, 1}, together with −1 when p is odd. These are the F₁-points with signs, in agreement with Theorem 1 and with `BuiumGluingWieferichObstruction` (e930d69), item 2.
(c) For x ∈ Q, x ∈ Z_(p) iff δ_p(x) ∈ Z_(p). So "δ_p(x) is p-integral for all p" defines Z in Q, but only as the universal definition Z = ∩_p Z_(p); it is not an existential definition. Existential definitions of Z in Q exist (Bhargava–Burungale, 2611.16130), and they do not come from δ.
(d) The uniform family {(n, x, y) : n y = x − x^n} is exponential-Diophantine, hence Diophantine over Z (MRDP) and over Q (via the previous point). Making the exponent a variable gives exactly exponentiation and nothing more.
(e) For n ≥ 2, the Fermat-quotient operator δ_n(x) = (x − x^n)/n maps Z to Z iff n is prime or a Carmichael number. So integrality of the would-be derivation does not detect primes: there are infinitely many exceptions (Alford–Granville–Pomerance).

*Proof.* (a) The only ring endomorphism of Z is the identity. An endomorphism of Z_(S) fixes Z and hence each 1/s. An endomorphism φ of Z_p sends units to units, so φ(p^j u) = p^j φ(u) ∈ p^j Z_p; it is therefore p-adically continuous, fixes the dense subring Z, and is the identity. The translation replaces each δ_p(t) by a fresh y with py = t − t^p.
(b) x = x^p in Z.
(c) If v_p(x) < 0 then v_p(x − x^p) = p·v_p(x) < 0, so δ_p(x) is not p-integral. If x ∈ Z_(p) then x^p ≡ x mod p.
(d) MRDP.
(e) The condition is n | x^n − x for all x ∈ Z. By Korselt's criterion this holds iff n is squarefree and p − 1 | n − 1 for every p | n, i.e. iff n is prime or a Carmichael number. ∎

**Reading against 02300a0 / e930d69.** The arithmetic Kodaira–Spencer axiom is numerically equivalent to abc (02300a0). The Buium datum supplies the local axiom and fails the degree axiom through Wieferich zeros (e930d69). Theorem 4 adds the logical side: over Z and Q, Buium derivations are polynomials (a fixed p) or exponentiation (a variable p). They therefore carry no definability or decidability content of their own. Whatever they contribute to abc-type questions is metric (heights and local orders), not logical, which is consistent with the archimedean loophole identified in ae37d79.

---

## 5. Summary of levels

| object | F₁-ingredient | level |
|---|---|---|
| ψ-points, ≤ 2-term relations (Deitmar presentations) | toric Λ, support semilattice | P (Horn) |
| ψ-points, 3-term relations | toric Λ + one additive relation | NP-complete |
| Λ-points of finitely presented Λ-rings with free generators | free λ-line (Weil restriction of A¹) | Σ⁰₁-complete |
| Z-points of binomial systems (9038dd0) | monoid + units | NP-complete |
| W(A), A a Λ-ring | Witt retract | = H10_Z(A) |
| W(k), k perfect, Th(k) decidable | p-typical Witt | decidable |
| (Z, δ_p) | Buium | = H10(Z), δ_p polynomial |
