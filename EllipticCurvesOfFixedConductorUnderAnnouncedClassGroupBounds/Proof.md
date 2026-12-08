# Elliptic curves of fixed conductor under the announced class-group bounds: proofs

Status: written proof, not independently audited. Results depend on statements announced by L. Alpöge and coauthor,
December 2026 (alpo.ge/statements_only.tar.gz); full proofs not yet public.

## 0. The announced statements used, exactly

**ClassGroupsAndFields.lean, `Statement`, first conjunct, clause `ClassGroupTorsionWith`** (namespace
`Arithmetic.Variants.ExplicitInequalities.Torsion`): for all d, ℓ, g with ℓ > 0 and every number field K with
[K:Q] = d,

  #{c ∈ Cl(O_K) : c^ℓ = 1} ≤ C(d, ℓ, g) · |disc K|^(1/(g+1)),
  C(d, ℓ, g) = tower 5 (2^(7((d+1)ℓ + 4)⁴) · (g+1)⁶),

where tower 0 x = x, tower (h+1) x = 2^(tower h x). No restriction ℓ ≤ g in this clause. C is explicit, hence every
constant below is effectively computable. We write h_ℓ(K) = |Cl(K)[ℓ]|; for an étale algebra K = ∏ K_i put
h_ℓ(K) = ∏ h_ℓ(K_i).

**SzpiroConjecture.lean, `OverRationals`**: for every n and every globally minimal Weierstrass curve W over Z with
Δ ≠ 0, max(|c₄|³, c₆², 1728|Δ|) ≤ B¹², B = 6 (K_n (36N)^(1+ε))^(1/(2(1−5ε))), ε = 1/(n+6), K_n = tower 3 (12(n+5)+90),
N the conductor. Taking logarithms:

  log |Δ_min| ≤ (6(1+ε)/(1−5ε)) log N + c_n,  c_n explicit.   (0.1)

## 1. Brumer–Silverman (Theorems 1 and 2)

We recall the reduction of Brumer–Silverman (BS96, also written out in Pierce–Turnage-Butterbaugh–Wood §6.3). Let S be
a finite set of primes containing 2 and 3, N_S = ∏_{p∈S} p, and E/Q with good reduction outside S. For the minimal
model, 1728Δ = a·d⁶ with a sixth-power-free and supported on S (so |a| ≤ 1728 N_S⁵ up to the factor at 2, 3 absorbed
in S) and d an S-unit, and (c₄/d², c₆/d³) is an S-integral point on the curve

  E_a : X³ − Y² = a,  i.e. Y³ = X² + a after renaming,

an equation of the form y³ = f(x), f quadratic, with splitting field K_a = Q(√−a).

(i) The number of possible a is ≤ 2·6^|S|.
(ii) Each S-integral point P on E_a comes from at most 2^(|S|+1) curves E (quadratic twists by S-units; BS96 p. 100).
(iii) The number of S-integral points on E_a is ≤ A^(|S|+1) · h₃(K_a) with an absolute effective A (BS96, eq. (4),
from Evertse–Silverman).

Hence #{E/Q good outside S} ≤ 2·6^|S| · 2^(|S|+1) · A^(|S|+1) · max_a h₃(K_a). Now K_a is quadratic with
|disc K_a| ≤ 4|a| ≤ 4·1728·N_S⁵. By the announced clause with d = 2, ℓ = 3:

  h₃(K_a) ≤ C(2, 3, g) · (6912 N_S⁵)^(1/(g+1)).

Since |S| ≤ ω(N_S) ≤ 1.3841 log N_S / log log N_S (Robin), (24A)^|S| ≤ N_S^(o(1)) effectively. Choosing g with
5/(g+1) < ε/2 gives

**Theorem 2.** #{E/Q : good reduction outside S} ≤ C_ε N_S^ε, C_ε effective.

**Theorem 1.** A curve of conductor q has good reduction outside S_q = {p | q} ∪ {2, 3}, and N_{S_q} ≤ 6q; so the
number of E/Q of conductor q is ≤ C_ε (6q)^ε. ∎

This is exactly the deduction Brumer and Silverman had in mind when they asked their question CL(ℓ, d) (for ℓ = 3,
d = 2); the only new input is the announced clause. **PROVED from ClassGroupsAndFields.lean (KNOWN-IMPLICATION).**

## 2. Selmer rank bound

**Lemma 2.1 (2-descent).** Let E: y² = f(x), f ∈ Z[x] monic cubic with nonzero discriminant D_f, and K_f = Q[x]/(f)
(an étale algebra of total degree 3). Then

  rank E(Q) ≤ dim_{F₂} Sel₂(E/Q) ≤ 3 + 3 ω(2D_f) + log₂ h₂(K_f).

*Proof.* The 2-descent map embeds E(Q)/2E(Q), and Sel₂, into the kernel of the norm on K_f(S, 2) =
{x ∈ K_f^*/K_f^{*2} : v(x) even for all finite v ∉ S}, S = places of K_f above 2D_f. For each field factor K_i there
is an exact sequence 1 → O_{K_i,S}^*/2 → K_i(S,2) → Cl_S(K_i)[2] → 1, and dim O_{K_i,S}^*/2 = r₁(K_i) + r₂(K_i) +
#S_fin(K_i). Summing over factors: Σ(r₁ + r₂) ≤ 3, Σ #S_fin ≤ 3 ω(2D_f) (at most three primes of K_f above each
rational prime), and dim Cl_S(K_i)[2] ≤ log₂ h₂(K_i). Finally rank ≤ dim Sel₂ (the 2-torsion only lowers it). ∎

Each field factor K_i has degree ≤ 3 and |disc K_i| ≤ |D_f|. By the announced clause (d ≤ 3, ℓ = 2; C is increasing
in d, so use d = 3):

  log₂ h₂(K_f) ≤ 3 log₂ C(3, 2, g) + (3/(g+1)) log₂ |D_f|.   (2.2)

## 3. Integral points (Theorem 3)

Let E: y² = x³ + Ax + B, A, B ∈ Z, Δ = −16(4A³ + 27B²) ≠ 0. Helfgott–Venkatesh (2006) prove
#E(Z) ≤ C'_ε |Δ|^ε e^((β+ε) rank E(Q)) with β = 0.2782...; this is the form used by Bhargava, Shankar, Taniguchi,
Thorne, Tsimerman, Zhao, who combine it with h₂ ≪ D^0.2784 to get |Δ|^(0.1117...+ε). Insert Lemma 2.1 (D_f = Δ/(−16))
and (2.2): e^(β rank) ≤ e^(β(3 + 3ω(2Δ))) · (C(3,2,g)³ |Δ|^(3/(g+1)))^(β/log 2). Since e^(ω(n)) = n^(o(1)) and g is
arbitrary, #E(Z) ≤ C_ε |Δ|^ε. For y² = x³ + k, Δ = −432k². **PROVED from ClassGroupsAndFields.lean
(KNOWN-IMPLICATION).**

## 4. Rank in terms of the conductor (Theorem 4)

Let E/Q have conductor N and minimal model with invariants c₄, c₆, Δ_min. Use the model y² = f(x),
f(x) = x³ − 27c₄x − 54c₆, whose discriminant is

  D_f = 4·27³ c₄³ − 27·54² c₆² = 2² 3⁹ (c₄³ − c₆²) = 2² 3⁹ · 1728 Δ_min = 2⁸ 3¹² Δ_min.

So ω(2D_f) = ω(6Δ_min) = ω(6N) (same primes divide Δ_min and N), and by Lemma 2.1, (2.2) and (0.1):

  rank E(Q) ≤ 3 + 3ω(6N) + 3 log₂ C(3,2,g) + (3/(g+1)) (log₂(2⁸3¹²) + (6(1+ε)/((1−5ε) log 2)) log N + c_n/log 2).

Take n = 1 (ε = 1/7), so the coefficient is 6(8/7)/(2/7) = 24. Given η > 0
choose g with 72/((g+1) log 2) < η. Then

**Theorem 4.** rank E(Q) ≤ 3ω(6N) + η log N + C(η), with C(η) = 3 + 3 log₂ C(3, 2, g) + O(1) explicit.

With ω(6N) ≤ ω(N) + 2 and ω(N) ≤ 1.3841 log N / log log N for N ≥ 3 (Robin 1983), the term 3ω(6N) is
O(log N / log log N), but the term η log N is not: for fixed η it dominates. Hence:

**Corollary 4'.** rank E(Q) ≤ (η + o(1)) log N for every η > 0, i.e. rank E(Q) = o(log N), with an effective rate:
take g = g(N) maximal with 3 log₂ C(3, 2, g) ≤ log N. Then g(N) → ∞ and
rank E(Q) ≤ 3ω(6N) + (72/((g(N)+1) log 2) + o(1)) log N.
Because C(3, 2, g) is a tower of exponentials in g, g(N) grows only at an iterated-logarithmic rate, so this is far
weaker than log N / log log N. **PROVED from ClassGroupsAndFields.lean and SzpiroConjecture.lean (`OverRationals`).**

*Correction note.* An earlier version of this package stated rank E(Q) ≤ (4.153 + o(1)) log N / log log N. That
does not follow: it drops the η log N term. The correct consequence is Corollary 4' (rank = o(log N)).

Without Szpiro one still gets rank ≤ 3ω(6N) + η log|Δ_min| + C(η); Szpiro converts |Δ_min| into N. Unconditionally
(using h₂ ≪ D^(1/2+ε) or the BSTTTZ bound) one only gets rank ≪ log N.

**Remark 6.** Mestre's bound rank ≪ log N / log log N assumes the Riemann hypothesis for L(E, s) and bounds the
analytic rank; to reach the algebraic rank it needs rank ≤ analytic rank (part of BSD). ExtendedRiemannHypothesis.lean
concerns Dedekind zeta functions only and does not cover L(E, s) (it is not an Artin L-function). Theorem 4 does not
reach Mestre's order; what it gives is an algebraic-rank bound o(log N) by an independent route, improving the
unconditional rank ≪ log N.

## 5. Number fields (Theorem 5, sketch)

Let K be a number field of degree n. Choose a finite set S₀ of primes of K such that O_{K,S₀} is a principal ideal
domain (primes of norm up to the Minkowski bound) and containing the primes above 6. For E/K with conductor 𝔮, let
S = S₀ ∪ {𝔭 | 𝔮}. E has an S-integral model with Δ an S-unit, unique up to scaling by S-units, since O_{K,S} is a PID.
Write 1728Δ = a d⁶ with a in a fixed set of representatives of O_{K,S}^*/(O_{K,S}^*)⁶ (at most 6^(|S|+n) classes,
each representative chosen of height ≪_K N(𝔮)^5 · O_K(1)), and (c₄/d², c₆/d³) is an S-integral point on X³ − Y² = a.
Curves giving the same point differ by quadratic twists by S-units: ≤ 2^(|S|+n). Evertse–Silverman (stated over
number fields) bound the number of S-integral points on y³ = x² + a by A(n)^(|S|+1) · h₃(L_a), L_a = K(√−a) of degree
≤ 2n with |disc L_a| ≤ |disc K|² · N(4a)^(O(1)). The announced clause with d ≤ 2n and ℓ = 3 gives
h₃(L_a) ≤ C(2n, 3, g)·|disc L_a|^(1/(g+1)). Since |S| ≤ |S₀| + n ω(N(𝔮)), every exponential in |S| is
N(𝔮)^(o(1)), and

**Theorem 5.** #{E/K : N(cond E) = q} ≤ C(K, ε) q^ε. **PROVED (sketch).** The weakest step is the exact shape of the
Evertse–Silverman bound over K, used as Brumer–Silverman use it over Q.

## 6. Consistency checks

* Lower bounds: no known family of conductors q has E(q) ≥ q^c for a fixed c > 0,
  so Theorem 1 is not in tension with anything known.
* Ranks: record ranks of curves over Q are far below 4.153 log N/log log N for their conductors; no conflict with Theorem 4.
* ClassGroupTorsion for ℓ = 2, d = 2 is known unconditionally (genus theory); for ℓ = 3, d = 2 the best unconditional
  exponent is 1/3 + ε (Ellenberg–Venkatesh), for ℓ = 2, d = 3 it is 0.2784 (BSTTTZ). The announced clause is far
  stronger, as expected for a statement that implies the Brumer–Silverman conjecture.

## References

A. Brumer, J. H. Silverman, The number of elliptic curves over Q with conductor N, Manuscripta Math. 91 (1996).
J.-H. Evertse, J. H. Silverman, Uniform bounds for the number of solutions to Yⁿ = f(X), Math. Proc. Cambridge Philos.
Soc. 100 (1986). H. A. Helfgott, A. Venkatesh, Integral points on elliptic curves and 3-torsion in class groups,
J. Amer. Math. Soc. 19 (2006). M. Bhargava, A. Shankar, T. Taniguchi, F. Thorne, J. Tsimerman, Y. Zhao, Bounds on
2-torsion in class groups of number fields and integral points on elliptic curves, J. Amer. Math. Soc. 33 (2020).
J. Ellenberg, A. Venkatesh, Reflection principles and bounds for class group torsion, IMRN 2007. L. B. Pierce,
C. L. Turnage-Butterbaugh, M. M. Wood, On a conjecture for ℓ-torsion in class groups of number fields: from the
perspective of moments (arXiv 1902.02008). A. Brumer, K. Kramer, The rank of elliptic curves, Duke Math. J. 44 (1977).
J.-F. Mestre, Formules explicites et minorations de conducteurs de variétés algébriques, Compositio Math. 58 (1986).
G. Robin, Estimation de la fonction de Tchebychef θ sur le k-ième nombre premier et grandes valeurs de la fonction
ω(n), Acta Arith. 42 (1983). L. Alpöge and coauthor, announced statements, December 2026
(alpo.ge/statements_only.tar.gz).
