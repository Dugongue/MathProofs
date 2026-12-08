# A Kodaira–Spencer axiom over number fields, its exact equivalence with abc and Szpiro, and what it cannot be

Status: written argument, not independently audited. The main conjectures (abc, Szpiro, ...) remain OPEN; this
note does not prove them. It proves implications and equivalences between precisely stated axioms and those
conjectures, two sharpness statements and one kill.

Context: L. Alpöge and coauthor announced (December 2026, statements only, alpo.ge/statements_only.tar.gz) uniform
abc over number fields with radical and discriminant coefficient 1 + ε, and Szpiro with 6 + ε. A reconstruction of
the method predicts a function-field Kodaira–Spencer argument transported to Spec O_K. Here we state that axiom
precisely and determine exactly how strong it is.

Labels: PROVED (complete argument here), KNOWN (cited), KILLED (shown impossible), OPEN.

---

## 0. Notation

K is a number field, d = [K:Q], δ_K = log|D_K| / d. For a finite place p, ord_p is the normalised valuation and Np the
norm; for an archimedean place σ, d_σ ∈ {1, 2} and |·|_σ extends the usual absolute value. For x ∈ K,

    h(x) = N(x, ∞) + m(x, ∞),   N(x, ∞) = (1/d) Σ_p max(0, −ord_p x) log Np,   m(x, ∞) = (1/d) Σ_σ d_σ log⁺|x|_σ.

For a ∈ {0, 1}: N(x, a) = N(1/(x − a), ∞). Truncated counts: N¹(x; a) = (1/d) Σ_{p : ord_p(x − a) > 0} log Np for
a = 0, 1, and N¹(x; ∞) = (1/d) Σ_{p : ord_p x < 0} log Np. The three prime sets are disjoint, and their union is the
set of p where x or x − 1 is not a unit, so

    N¹(x) := N¹(x; 0) + N¹(x; 1) + N¹(x; ∞) = (1/d) Σ_{p : x or x−1 ∉ O_p^×} log Np,

which is the radical term of the announced abc file. Write Λ_ℓ = (1/d) Σ_{p | ℓ} log Np; since Σ_{p|ℓ} e_p f_p = d,
Λ_ℓ ≤ log ℓ.

**abc_K(ε, C).** For all x ∈ K ∖ {0, 1}:  h(x) ≤ (1 + ε)(N¹(x) + δ_K) + C.

For an elliptic curve E/K, N¹(E) = (1/d) Σ_{p bad} log Np, the sum over places where E has no model with good
reduction over O_p (tame conductor).

**SZ_K(ε, C).** For all E/K:  h(j_E) ≤ (6 + ε)(N¹(E) + δ_K) + C.

"Uniform" means C depends only on (ε, d); all transfers below preserve this and are explicit, so effective
constants transfer to effective constants.

---

## 1. The function-field template (KNOWN; written out to isolate the ingredients)

Let B be a smooth projective curve of genus q over an algebraically closed field of characteristic 0 and x a
non-constant rational function. The differential ω = dx / (x(x − 1)) is non-zero and has, at a point P:

- order −1 if x(P) ∈ {0, 1}  (if x − a has a zero of order m, dx has order m − 1);
- order m − 1 ≥ 0 if x has a pole of order m at P (dx has order −m − 1, x(x − 1) has order −2m);
- order ≥ 0 elsewhere.

Since deg div(ω) = 2q − 2,

    2q − 2 ≥ −#x^{-1}{0, 1} + Σ_{poles} (m_P − 1) = deg x − #x^{-1}{0, 1, ∞},

i.e. deg x ≤ 2q − 2 + #x^{-1}{0, 1, ∞} (Mason–Stothers form of abc). Four ingredients were used:

- (L) local calculus: ord(dx) = ord(x − a) − 1 at zeros of x − a ("simple log poles", the truncation);
- (N) non-vanishing: ω ≠ 0 because x is non-constant (in the family language: the Kodaira–Spencer map of the
  Legendre family over B is non-zero unless the family is isotrivial);
- (D) the degree formula deg Ω_B = 2q − 2, exact;
- nothing at infinity: function fields have no archimedean places.

Szpiro's inequality for a non-isotrivial semistable elliptic surface over B with s singular fibres follows the same
way (Section 3 makes the reduction explicit): at good fibres j has zeros of order divisible by 3 and j − 1728 of
order divisible by 2, so with n = deg j, n ≤ 2q − 2 + n/3 + n/2 + s, i.e. deg j = deg Δ_min ≤ 6(2q − 2 + s).

---

## 2. The arithmetic Kodaira–Spencer axiom and the proof of abc from it

**Axiom KS_K(ε, C).** To every x ∈ K ∖ {0, 1} is attached a datum ω_x = ((o_p)_p, (ℓ_σ)_σ), with integers o_p (almost
all zero) and real numbers ℓ_σ (to be read as −log‖ω_x‖_σ), such that:

- (K1, finite local calculus) o_p ≥ −1 if ord_p x > 0 or ord_p(x − 1) > 0; o_p ≥ m − 1 if ord_p x = −m < 0;
  o_p ≥ 0 otherwise.
- (K2, archimedean log-derivative lemma) Σ_σ d_σ ℓ_σ ≥ Σ_σ d_σ log⁺|x|_σ − E_∞(x).
- (K3, degree formula) (1/d)(Σ_p o_p log Np + Σ_σ d_σ ℓ_σ) ≤ δ_K + E_deg(x).
- (errors) E_∞(x)/d + E_deg(x) ≤ ε (h(x) + δ_K) + C.

(K1) is (L); (K3) is (D), with deg Ω_{O_K} := log|D_K| (the Arakelov degree of ω_{O_K/Z} with its trace metric,
KNOWN); (K2) has no function-field counterpart and is where the archimedean place enters; the existence of ω_x for
every x ∉ {0, 1} is (N), with no exceptional set (roots of unity satisfy abc trivially).

**Theorem 1 (PROVED).** KS_K(ε, C) with ε < 1 implies, for all x ∈ K ∖ {0, 1},

    h(x) ≤ (1 − ε)^{-1} (N¹(x) + (1 + ε) δ_K + C),

i.e. abc_K(ε', C') with ε' = 2ε/(1 − ε), C' = C/(1 − ε): coefficient 1 + O(ε) on both the radical and the
discriminant, the announced shape.

*Proof.* By (K1), Σ_p o_p log Np ≥ −d N¹(x; 0) − d N¹(x; 1) + Σ_{ord_p x < 0} (−ord_p x − 1) log Np
= d (N(x, ∞) − N¹(x)). By (K2), Σ_σ d_σ ℓ_σ ≥ d m(x, ∞) − E_∞. Adding and using (K3):
d(h(x) − N¹(x)) − E_∞ ≤ d(δ_K + E_deg), so h(x) ≤ N¹(x) + δ_K + ε(h(x) + δ_K) + C. Rearrange. ∎

**Theorem 2 (PROVED; the axiom is exactly abc).** abc_K(ε, C) implies KS_K(3ε, C + ε log 2).

*Proof.* Put o_p equal to the lower bound in (K1) (with equality), ℓ_σ = log⁺|x|_σ, E_∞ = 0. Then the left side of
(K3) equals h(x) − N¹(x). By abc_K, h(x) − N¹(x) ≤ ε N¹(x) + δ_K + ε δ_K + C. Now N¹(x) ≤ N(x, 0) + N(x, 1) + N(x, ∞)
≤ h(x) + h(x − 1) + h(x) ≤ 3h(x) + log 2. ∎

So, as a statement about numbers, the Kodaira–Spencer axiom is equivalent to abc_K up to ε ↦ O(ε). Its whole
content would come from a construction in which (K1) is a local theorem (one place at a time) and (K3) a global
theorem (a product formula or Riemann–Roch) proved independently. Section 5 tests the one classical candidate for
(K1) and the reason (K3) is the open part.

---

## 3. abc ⇔ Szpiro with exact constants (an orbifold-étale cover)

**Theorem 3 (PROVED).** For every K of degree d:

(a) abc_K(ε, C) with ε < 1/5 implies SZ_K(ε₁, C₁) with ε₁ = 36ε/(1 − 5ε) and
C₁ = 6((1 + ε) c₀ + C)/(1 − 5ε) + log 1728, c₀ = 3 log 6 + (log 2)/2.

(b) SZ_K(ε₁, C₁) implies abc_K(ε₁/6, C₂) with C₂ = ((6 + ε₁) log 2 + C₁ + c₁)/6, where c₁ is the absolute
effective constant in h(φ(x)) ≥ 6h(x) − c₁ for the degree-6 map φ(x) = 256(x² − x + 1)³ / (x²(x − 1)²).

*Proof of (a).* Let E/K have j = j_E. If j ∈ {0, 1728}, h(j) ≤ log 1728. Otherwise put x = j/1728 ∈ K ∖ {0, 1}.
Let p be a place of good reduction with p ∤ 6. A model with good reduction has Δ ∈ O_p^× and c₄, c₆ ∈ O_p, and
j = c₄³/Δ, j − 1728 = c₆²/Δ. Hence ord_p x = 3 ord_p c₄ ≥ 0 and ord_p(x − 1) = 2 ord_p c₆. So at good p ∤ 6:
ord_p x > 0 forces log Np ≤ (1/3) ord_p(x) log Np; ord_p(x − 1) > 0 forces log Np ≤ (1/2) ord_p(x − 1) log Np;
ord_p x < 0 is impossible. Every bad place lies in at most one of the three sets (they are disjoint). Places above 2
and 3 contribute at most Λ₆ ≤ log 6 to each truncated count. Therefore

    N¹(x) ≤ (1/3) N(x, 0) + (1/2) N(x, 1) + N¹(E) + 3 log 6
          ≤ (1/3) h(x) + (1/2)(h(x) + log 2) + N¹(E) + 3 log 6 = (5/6) h(x) + N¹(E) + c₀,

using N(x, a) ≤ h(1/(x − a)) = h(x − a) ≤ h(x) + log 2. Insert into abc_K:
h(x)(1 − (5/6)(1 + ε)) ≤ (1 + ε)(N¹(E) + δ_K) + (1 + ε)c₀ + C. Since 1 − (5/6)(1 + ε) = (1 − 5ε)/6 and
6(1 + ε)/(1 − 5ε) = 6 + 36ε/(1 − 5ε), and h(j) ≤ h(x) + log 1728, (a) follows. ∎

*Proof of (b).* Given x ∈ K ∖ {0, 1}, let E_x: Y² = X(X − 1)(X − x) (Legendre). Its discriminant is 16x²(x − 1)²
and j(E_x) = φ(x). At p ∤ 2 where x and x − 1 are units the Legendre model is integral with unit discriminant, so
good. Hence N¹(E_x) ≤ N¹(x) + Λ₂ ≤ N¹(x) + log 2. Since φ has degree 6, h(φ(x)) ≥ 6h(x) − c₁ (KNOWN, e.g.
Hindry–Silverman, Diophantine Geometry, Thm B.2.5; c₁ is explicit from a resultant). SZ_K gives
6h(x) − c₁ ≤ (6 + ε₁)(N¹(x) + log 2 + δ_K) + C₁. Divide by 6. ∎

**Interpretation (PROVED as stated; standard in spirit).** The Legendre map x ↦ j is the quotient
X(2) = P¹ ∖ {0, 1, ∞} → X(1), orbifold-étale of degree 6. The orbifold canonical degrees per unit degree are
1 for P¹(∞, ∞, ∞) and 1 − 1/3 − 1/2 = 1/6 for P¹(3, 2, ∞). abc_K says

    deg x^*K^{orb} ≤ (1 + ε)(N¹ + δ_K) + C on P¹(∞, ∞, ∞),

SZ_K says (1/6) h(j) ≤ (1 + ε/6)(N¹(E) + δ_K) + C, the same "arithmetic Schwarz lemma" on P¹(3, 2, ∞), with the
non-orbifold points (bad primes) counted once. Theorem 3 is the invariance of this Schwarz lemma under the
orbifold-étale cover, with the factor 6 = ratio of orbifold Euler characteristics. In the function field this
invariance is Riemann–Hurwitz; here it is the bookkeeping above. The proof of (a) works verbatim for any hyperbolic
P¹(m₀, m₁, m_∞), giving coefficient (1 − Σ 1/m_i)^{-1} on the conductor term.

**Corollary 4 (PROVED from Theorem 3 and KNOWN facts).** abc_K(ε) implies, for semistable E/K:

- classical Szpiro: (1/d) log N(Δ_min) = N(j, ∞) ≤ h(j) ≤ (6 + ε₁)(N¹(E) + δ_K) + C₁;
- the g = 1 case of the arithmetic Arakelov inequality: h_F(E) ≤ (1/2 + ε₁/12)(N¹(E) + δ_K) + C₁/12
  + O(log(2 + h(j))), using 12 h_F(E) = h(j) + O(log(2 + h(j))) for semistable E (KNOWN, Silverman, "Heights and
  elliptic curves", 1986, Prop. 2.1; normalisation of h_F as there). Slope 1/2 = g/2, matching the function-field
  Arakelov inequality deg f_*ω ≤ (g/2)(2q − 2 + s).

Chaining Theorems 1, 3 and Corollary 4: **KS_K ⇒ abc_K ⇒ SZ_K ⇒ the g = 1 Arakelov inequality, with the announced
leading constants 1, 6, 1/2 and discriminant coefficients 1, 6, 1/2.** Each arrow is reversible up to ε.

---

## 4. Sharpness, and a kill

**Theorem 5 (PROVED; the discriminant coefficient 1 is forced).** Suppose that for some c_D ≥ 0, ε ≥ 0, C, every
quadratic field K and every x ∈ K ∖ {0, 1} satisfy h(x) ≤ (1 + ε)(N¹(x) + c_D δ_K) + C. Then
c_D ≥ (1 − ε)/(1 + ε). Hence in uniform abc (even in fixed degree 2) the discriminant coefficient cannot be below
1 − O(ε); by Theorem 3(b) the discriminant coefficient in SZ cannot be below 6 − O(ε).

*Proof.* For m ≥ 2 put x = 2^m ∈ Q and R_m = rad(2^m(2^m − 1)) = 2 · rad(2^m − 1), squarefree with R_m ≡ 2 mod 4.
Let K_m = Q(√R_m), of discriminant 4R_m. Every prime p | R_m ramifies in K_m, with one prime above it, of norm p.
The places where x or x − 1 is not a unit lie over primes dividing R_m (x is integral), so
N¹_{K_m}(x) = (1/2) log R_m < (1/2)(m + 1) log 2, and δ_{K_m} = (1/2) log(4R_m) < (1/2)(m + 3) log 2. Also
h(x) = m log 2. The hypothesis gives m log 2 ≤ (1 + ε)(1/2)((m + 1) + c_D(m + 3)) log 2 + C for all m; divide by m
and let m → ∞: 1 ≤ (1 + ε)(1 + c_D)/2. ∎

Remark. The same family over Q(R_m^{1/e}) (Eisenstein, totally and tamely ramified at odd p | R_m for e odd and
prime to R_m) gives N¹ ≈ (1/e) log R_m while the discriminant term carries the remaining (1 − 1/e) log R_m; the
conclusion is the same. Masser (2002) showed a discriminant term is necessary (KNOWN, cited from memory); the
present elementary family pins its coefficient at 1 to first order, so the announced shape "(1 + ε)(N¹ + δ_K)" is
optimal in both coefficients (the radical coefficient by Stewart–Tijdeman, below). This also forces the degree
normalisation deg Ω_{O_K} = log|D_K| in (K3) to first order: no smaller absolute cotangent degree can work.

**Theorem 6 (KILLED: an ε-free or Nevanlinna-strength axiom).** Over K = Q, KS_Q with error terms
E_∞/d + E_deg ≤ g(h(x)) + C, where g(t) = o(√t / log t), is false. In particular the verbatim transport of the
function-field axiom (errors bounded) and the verbatim Nevanlinna log-derivative lemma (errors O(log h)) are both
false.

*Proof.* Theorem 1's computation gives h(x) − N¹(x) ≤ g(h(x)) + C. KNOWN (Stewart–Tijdeman 1986): for any η > 0
there are infinitely many coprime positive a + b = c with log c > L + (4 − η)√L / log L, L = log rad(abc); L → ∞
along them (bounded radical allows finitely many triples, by S-unit finiteness). Take x = a/c: h(x) = log c,
N¹(x) = L. If h ≤ 2L then g(h) < (4 − η)√L/log L − C for large L (as L ≥ h/2 and g(t) = o(√t/log t)); if h > 2L
then h − L > h/2 > g(h) + C for large h. Either way a contradiction. ∎

This agrees with the obstruction list of the package ObstructionsAbsoluteFrobeniusDerivation (Stewart–Tijdeman
kill of an O(log T) error) and
says where the error must live: in (K2) or (K3), of size at least √h / log h infinitely often, unlike Nevanlinna
theory. A construction whose degree formula (K3) is exact (as for divisors of differentials on curves) and whose
archimedean lemma (K2) has bounded loss cannot exist.

---

## 5. Where a classical Kodaira–Spencer map exists, and why it is not enough

**Proposition 7 (PROVED; Katz–Mazur reformulation).** Let N ≥ 3 and X = X(N) over Z[1/N, ζ_N], with universal
generalised elliptic curve and Hodge bundle ω. The Kodaira–Spencer isomorphism ω^{⊗2} ≅ Ω¹_{X}(log cusps) holds
(KNOWN, Katz–Mazur, Arithmetic Moduli of Elliptic Curves, 10.13). For E/K semistable with full level-N structure,
giving P: Spec O_K[1/N] → X, SZ_K for such E is equivalent, up to ε, errors O(log(2 + h(j_E))) and constants depending on N and d, to

    (1/d) deg P^*(Ω¹_X(log cusps)) ≤ (1 + ε)(N¹(E) + δ_K) + C,

the arithmetic form of "deg f^*Ω_X(log) ≤ deg Ω_B(log S)" that the function-field proof derives from the non-zero
differential df: f^*Ω_X(log) → Ω_B(log S). Here deg is the Arakelov degree with the Petersson metric transported by
the isomorphism. *Proof.* By Katz–Mazur, (1/d) deg P^*Ω¹_X(log cusps) = 2 h_F(E) + O_N(1) (the Faltings height is the
normalised Arakelov degree of P^*ω with the Hodge metric, up to the constant of normalisation), and
2 h_F(E) = h(j_E)/6 + O(log(2 + h(j_E))) (Corollary 4). So the display is SZ_K divided by 6, up to these errors. ∎
(The factor 1/6 is the orbifold factor of Section 3: deg Ω¹_{X(N)}(log cusps) = (1/6) deg(j: X(N) → P¹).)

**Proposition 8 (PROVED, elementary; the classical differential of a point is torsion).** For any P ∈ X(O_K), the
induced map dP: P^*Ω_{X/Z} → Ω_{O_K/Z} has torsion target: Ω_{O_K/Z} is annihilated by the different and has
order |D_K| (locally O_K = O[α] is monogenic and Ω = O[α]/(f'(α))). For K = Q it is zero. So the only classical
derivative of a point sees exactly the number log|D_K| (the right value of deg Ω_B by Theorem 5) and nothing that can
be compared with a height. The single missing datum in the transported proof is a torsion-free line bundle
"Ω_{O_K/F₁}" of degree log|D_K| receiving dP, i.e. (K1) + (K3) for a genuinely new object. Everything else (the
Kodaira–Spencer isomorphism on X(N), the Hodge metric, Faltings–Noether) is unconditional.

---

## 6. Status table

| # | statement | status |
|---|---|---|
| 1 | KS_K(ε) ⇒ abc_K(O(ε)), announced shape | PROVED |
| 2 | abc_K(ε) ⇒ KS_K(3ε): the axiom as a numerical statement is equivalent to abc | PROVED |
| 3 | abc_K(ε) ⇔ SZ_K(O(ε)) with constants 1 ↔ 6, explicit transfer, uniform in degree | PROVED |
| 4 | abc_K ⇒ semistable Szpiro and h_F ≤ (1/2 + ε)(N¹ + δ_K) + O(log h) | PROVED from KNOWN inputs |
| 5 | discriminant coefficient ≥ 1 − O(ε) in uniform abc (≥ 6 − O(ε) in SZ) | PROVED |
| 6 | KS with error o(√h / log h) over Q, in particular O(log h) or bounded | KILLED (from Stewart–Tijdeman) |
| 7 | Szpiro = arithmetic Schwarz lemma for P: Spec O_K → X(N) via Katz–Mazur | PROVED (reformulation) |
| 8 | classical dP is torsion-valued, sees only log|D_K| | PROVED |
| — | KS axiom (K1)+(K3) for any actual object; abc; Szpiro | OPEN |

## 7. Weakest steps

1. Theorem 3(a) at places above 2 and 3 is handled by the crude bound Λ₆ ≤ log 6 per count; this is correct but the
   constant c₀ is not optimised.
2. Corollary 4 relies on the comparison 12 h_F = h(j) + O(log(2 + h(j))) for semistable curves, cited, with its
   normalisation not re-derived here.
3. Theorem 6 uses the Stewart–Tijdeman lower bound as cited (constant 4 − η); only its shape √L / log L matters.

## References

Alpöge and coauthor, announcement and statements, December 2026 (statements only), alpo.ge/statements_only.tar.gz.
Hindry–Silverman, Diophantine Geometry (2000). Katz–Mazur, Arithmetic Moduli of Elliptic Curves (1985). Mason,
Diophantine Equations over Function Fields (1984). Masser, On abc and discriminants, Proc. AMS (2002). Oesterlé,
Nouvelles approches du "théorème" de Fermat, Sém. Bourbaki (1988). Silverman, Heights and elliptic curves, in
Arithmetic Geometry (1986). Stewart–Tijdeman, On the Oesterlé–Masser conjecture, Monatsh. Math. (1986). Szpiro,
Discriminant et conducteur des courbes elliptiques, Astérisque 183 (1990). Vojta, Diophantine Approximations and
Value Distribution Theory, LNM 1239 (1987); A more general abc conjecture, IMRN (1998).
