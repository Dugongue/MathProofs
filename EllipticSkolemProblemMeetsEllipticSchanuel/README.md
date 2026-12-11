# The elliptic Skolem problem: what is decidable, and conditional decidability from an adelic Mordell–Lang principle and p-adic elliptic logarithms

**Status: informal, not independently audited.** Full proofs in [Proof.md](Proof.md). Theorems 1–3 are unconditional (modulo cited published theorems). Theorem 4 is conditional on two named hypotheses, CAML and PELI, stated below; neither is known. The elliptic Skolem problem remains **OPEN** in general.

## The problem

Let A = E_1 × ⋯ × E_g be a product of elliptic curves over a number field K, P ∈ A(K), and V ⊆ A a closed subvariety over K. Put

  Z(P, V) = {n ∈ ℤ : nP ∈ V},  Z⁺(P, V) = Z(P, V) ∩ ℕ.

**ESk** (elliptic Skolem problem): given (A, P, V), decide whether Z⁺(P, V) ≠ ∅. **ESk_ℤ** is the two-sided version, and **ESk-Loc** asks for the set Z(P, V) itself. This is the analogue of the Skolem problem for linear recurrences, with the torus 𝔾_m^d replaced by A and the orbit of a diagonal matrix replaced by a cyclic subgroup. For E with Weierstrass coordinates, "x(nP_1) = x(nP_2)" or "W_n(P) satisfies a polynomial relation with W_n(Q)" (elliptic divisibility sequences) are typical instances.

Notation: H = Zariski closure of ℤP, B = H° (an abelian subvariety, defined over K), N = [H : B], δ(P) = dim B (the *orbit dimension*), R_V = {r ∈ ℤ/N : rP + B ⊆ V}.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 0 | B, N and R_V are computable from (A, P, V) | PROVED (uses computability of Hom between elliptic curves, of torsion, and of Néron–Tate heights; cited by name) |
| Thm 1 | **Structure.** Z(P, V) = {n : n mod N ∈ R_V} ∪ F with F finite. Hence "Z⁺(P, V) is infinite" is decidable, and ESk, ESk_ℤ and ESk-Loc are Turing-equivalent to computing F | PROVED (from Faltings' theorem) |
| Thm 2 | **Unconditional decidable classes.** ESk-Loc is decidable (a) when δ(P) ≤ 1; (b) more generally when (rP + B) ∩ V is finite for every r ∉ R_V; (c) (**height dominance**, the elliptic dominant-root case) when some F ∈ K[X_1, …, X_g] vanishing on x(V) is monic in X_1 and ĥ(P_1) > Σ_{i≥2} deg_{X_i}(F)·ĥ(P_i): then every n ∈ Z(P, V) satisfies n² ≤ C/(2(ĥ(P_1) − Σ_{i≥2} deg_{X_i}F·ĥ(P_i))) with C explicit | PROVED |
| Thm 3 | **Effective count.** For one prime of good reduction, |F| ≤ Σ_r S_r, where S_r is a Strassmann index of an explicit p-adic analytic function, computable without any zero test. So Z(P, V) is computable in the limit with a computable bound on the number of mind changes | PROVED (elliptic Skolem–Mahler–Lech argument) |
| Thm 4 | **Elliptic Skolem meets elliptic Schanuel.** (i) Under CAML, ESk_ℤ is decidable. (ii) Under CAML + PELI, ESk and ESk-Loc are decidable. (iii) The algorithm outputs a certificate whose verification is unconditional: the hypotheses are used only for termination | CONDITIONAL (on CAML, PELI) |
| Rem 4′ | **Other route.** Under the effective Faltings-cosets statement announced by Alpöge (2026; Lean statement only), Γ ∩ V is computable for every finitely generated Γ. In particular ESk-Loc is decidable, by Theorem 1 of our package EffectiveMordellLangForFinitelyGeneratedGroups. Theorem 4 is an independent route from two classical-type conjectures, CAML and PELI, with unconditionally checkable output, in the style of the Skolem algorithms for linear recurrences. Neither route implies the other's hypotheses | CONDITIONAL (under announced effective Faltings cosets (Alpöge 2026)) |
| Cor 5 | Endomorphism orbits: for φ ∈ End(A) and the orbit φⁿ(P), the hitting problem reduces to ESk for the finitely generated group ℤ[φ]P. For φ = [m] the zero set is {n : mⁿ ∈ Z(P, V)}, decidable whenever ESk-Loc is | PROVED |

### The two hypotheses

- **CAML (cyclic adelic Mordell–Lang; the elliptic Skolem conjecture).** Fix a finite set S of places outside which A and the closure of V have good reduction. Let Ẑ_V be the set of ν ∈ ℤ̂ with ν·P̃ ∈ Ṽ(k_v) for every v ∉ S (well defined because A(k_v) is finite). Then Ẑ_V is the closure of Z(P, V) in ℤ̂.
  It is the analogue of the Skolem conjecture (exponential local–global principle) for linear recurrences. For V a point it follows from injectivity of A(K) ⊗ ℤ̂ → ∏_v A(k_v) (a theorem attributed to Serre; cited by name, not opened). For curves in Jacobians and the full Mordell–Weil group, the corresponding statement is Scharaschkin's and Stoll's conjecture, which is supported by Poonen's Mordell–Weil sieve heuristic. Poonen–Voloch proved function-field cases. All of these are cited by name, not opened.
- **PELI (p-adic elliptic logarithm independence, homogeneous form).** Let v be a finite place, B ⊆ A an abelian subvariety over K, and Q ∈ B(K) in the formal group at v with ℤQ Zariski dense in B. Then no nonzero homogeneous polynomial with algebraic coefficients, in the coordinates of a K-basis of Lie B, vanishes at log_v(Q).
  This is implied by the p-adic analogue of the elliptic (Bertolin, Grothendieck–André) period conjecture for logarithms. It is trivial when dim B = 1 and open otherwise.

## Corollaries and comparison

- ESk ≡_T ESk-Loc, and the only undecidable part is the finite exceptional set F. This matches the tier collapse for linear recurrences in our package SkolemProblemTierCollapseAndProfiniteBlindness, and Theorem C (point-hitting ⇔ effective DML) of DynamicalMordellLangArithmeticalPositionAndEffectivity. Translations are étale, so DML holds here unconditionally by Faltings.
- Theorem 4 is the elliptic version of the Bilu–Luca–Nieuwveld–Ouaknine–Purser–Worrell algorithm ("Skolem meets Schanuel", arXiv 2204.13417, abstract opened). There is one structural difference: in the elliptic case only the *homogeneous* independence of p-adic elliptic logarithms is needed, because Taylor coefficients in exponential coordinates are homogeneous forms in log_v(P).
- The profinite blindness theorem of SkolemProblemTierCollapseAndProfiniteBlindness (no algorithm reading a fixed finite set of primes decides Skolem) is consistent with Theorem 4. Our certificates use a finite set of places that depends on the instance.
- Elliptic divisibility sequences: W_n(P) = 0 iff nP = O and m | W_n iff nP reduces to O modulo the primes of m (for good primes), so both are decidable. "W_n = c" is decidable through David's lower bounds for linear forms in elliptic logarithms (cited by name). Finiteness of prime terms (Einsiedler–Everest–Ward) remains a conjecture.

## Open questions

1. Is ESk decidable for δ(P) = 2, that is, for a curve of genus ≥ 2 inside an abelian surface E_1 × E_2 or E², meeting a dense cyclic group? This is the first case not covered by Theorem 2. Chabauty's condition (rank 1 < 2) holds, so the obstacle is location, not finiteness.
2. Is CAML true for hypersurfaces? No counterexample is known to us. Poonen's heuristic is written for curves.
3. Is ESk Skolem-hard, i.e. does the classical Skolem problem reduce to it? We see no reduction: 𝔾_m is not a subgroup of any abelian variety.

## Prior art and credits

Skolem, Mahler, Lech; Strassmann; Faltings (Mordell–Lang for abelian varieties); Ghioca–Tucker (Mordell–Lang and Skolem–Mahler–Lech for endomorphisms of semiabelian varieties, arXiv 0710.1669, abstract only); Bell–Ghioca–Tucker; Bilu, Luca, Nieuwveld, Ouaknine, Purser, Worrell (arXiv 2204.13417); Luca–Ouaknine–Worrell (arXiv 2607.15510); Serre, Scharaschkin, Stoll, Poonen, Poonen–Voloch (adelic and Mordell–Weil sieve principles); Kowalski, Perucca, Weston, Jossen (detecting linear dependence by reduction); Silverman (height difference bounds, computation of canonical heights); David (elliptic logarithms); Masser–Wüstholz (isogeny estimates); Bertolin (elliptic period conjectures). Our packages SkolemProblemTierCollapseAndProfiniteBlindness, DynamicalMordellLangArithmeticalPositionAndEffectivity and EffectiveMordellLangForFinitelyGeneratedGroups (the announced-statement route). The height-dominance criterion is elementary; we did not find it stated.
