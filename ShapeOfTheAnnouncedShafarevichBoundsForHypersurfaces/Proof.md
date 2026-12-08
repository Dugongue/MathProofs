# Proofs

Source: ShafarevichVarieties.lean, `Hypersurfaces = Count ∧ Szpiro`, announced by L. Alpöge and coauthor, December 2026 (alpo.ge/statements_only.tar.gz); full proof not yet public.

**Definitions in the statement.** A form F of degree d ≥ 3 in n variables over a number field K has *good reduction at v* if there are a ∈ K^×, g ∈ GL_n(K) and a form F₀ over the valuation ring with F₀ = a·(F∘g) and F₀ smooth: no non-zero common zero of F₀ and all its partials over any residue field. Put

    cond S = 1 + Σ_{v∈S} log Nv + log|D_K|,

not normalised by [K:Q].

- `Szpiro`: there is a computable G such that every F with good reduction outside S has an equivalent a·(F∘g), with a ∈ K^× and g ∈ GL_n(K), all of whose coefficients have logarithmic height ≤ (2[K:Q])^{G(n+d)}·cond S.
- `Count`: such F fall into at most exp((2[K:Q])^{G(n+d)}·cond S) classes under the same equivalence.

## 1. Proposition 1 (the linear dependence on log N_S in `Szpiro` cannot be improved)

**Prop 1.** Over K = Q with n = 2 and d = 4, there are finite sets S_k with log N_{S_k} → ∞ and binary quartics F_k with good reduction outside S_k such that every equivalent form a·(F_k∘g) has a coefficient of height ≥ log N_{S_k} − O(1). So no bound o(log N_S) is possible: the announced shape (linear in cond S) is optimal up to the constant.

*Proof.* Let c_k = 3^(2^k), t_k = c_k, and F_k = xy(x − y)(x − t_k y). Its roots in P^1 are 0, ∞, 1, t_k.

Let S_k be the primes dividing 3(c_k − 1). For p ∉ S_k, the four roots stay distinct mod p, because t_k and t_k − 1 are p-adic units. So F_k is smooth over Z_(p): good reduction outside S_k.

As in the elliptic case, 2^(k+2) | c_k − 1 for k ≥ 1, so log N_{S_k} ≤ log(3(c_k − 1)/2^(k+1)) < log c_k.

The j-invariant of a binary quartic, j = c₀·I³/(4I³ − J²) for an absolute constant c₀ (I, J the classical invariants of degrees 2 and 3), is a ratio of invariants of degree 6. It equals the j-invariant of the genus-one curve y² = F(x, 1), whose Jacobian is the Legendre curve of the cross-ratio λ of the roots. It is unchanged by F ↦ a·(F∘g), since the factors a^6 det(g)^12 cancel. So for every equivalent form with maximal coefficient height h₀, h(j) ≤ 6h₀ + O(1). On the other hand, j(F_k) = j(λ) = 256(λ² − λ + 1)³/(λ²(λ − 1)²) with λ = t_k. Because λ and λ − 1 are coprime integers, the numerator and denominator share only powers of 2 below 2^8, so h(j) ≥ 6 log c_k − O(1). Hence h₀ ≥ log c_k − O(1) ≥ log N_{S_k} − O(1). ∎

The same S-unit construction over any K, with base change, gives the analogous lower bound in Σ_S log Nv / [K:Q] for every K.

## 2. Proposition 2 (consistency of `Count` with lower bounds)

**Prop 2.** For K = Q, n = 2 and d = 4, the number of classes with good reduction outside S is at least (1/6)·#{solutions of the S-unit equation u + v = 1}. By Erdős–Stewart–Tijdeman this can be as large as exp((4 − o(1))(s/log s)^{1/2}) with s = |S|. The announced upper bound exp(κ(1 + log N_S)) ≥ exp(κ s log 2) is much larger. **No tension.**

*Proof.* A solution (u, 1 − u) gives F_u = xy(x − y)(x − uy) with good reduction outside S. Equivalent forms have the same j-invariant, and j determines λ = u up to the six cross-ratio substitutions. ∎

For d = 3 there is no modulus: every binary cubic with three distinct rational roots is equivalent to xy(x + y). This explains why the lower-bound constructions need d ≥ 4.

## 3. Proposition 3 (S = ∅ over Q in dimension ≤ 3; KNOWN)

**Prop 3.** For 2 ≤ n ≤ 5 and d ≥ 3, the forms over Q with good reduction at every prime form exactly one class, xy(x + y) (n = 2, d = 3), and no class otherwise.

*Proof.*
- *n = 2.* The roots form a degree-d étale Q-algebra, which is unramified everywhere. By Minkowski it is Q^d, so all d roots are rational. The roots stay distinct mod 2, but P^1(F_2) has 3 points, so d ≤ 3. Any three rational points are PGL_2(Q)-equivalent to 0, ∞, −1, and xy(x + y) is smooth over Z.
- *n = 3 (plane curves of genus ≥ 1).* The Jacobian would be an abelian variety over Q with good reduction everywhere, which does not exist (Fontaine, Abrashkin).
- *n = 4, d = 3.* The 27 lines form a finite étale scheme over each Z_(p) model, so Galois acts on them through an everywhere-unramified extension. By Minkowski that action is trivial. Mod 2, the reduction is then a smooth cubic surface over F_2 with 27 rational lines. Each line has 3 points and each point lies on ≤ 3 lines, so #X(F_2) ≥ 27. But a split cubic surface has q² + 7q + 1 = 19 points. (Smooth del Pezzo models over Z are classified by Bernasconi–Martin–Patakfalvi.)
- *n = 4, d ≥ 4, and n = 5.* There is an off-diagonal Hodge number with p + q ≤ 3: h^{2,0} ≥ 1 for surfaces; h^{2,1} = 5 or 30 for cubic and quartic threefolds; h^{3,0} ≥ 1 for d ≥ 5. Fontaine's theorem forbids this. Fontaine's argument uses only crystallinity at each p and unramifiedness away from p, both of which follow from local good reduction. ∎

The announced `Count` is consistent with this. Dimension ≥ 4 (cubic fourfolds and beyond) is open, and the announcement only bounds it by exp(2^{G(n+d)}).

## 4. Self-check

- *Fidelity.* Equivalence in `Szpiro` and `Count` allows a ∈ K^× and g ∈ GL_n(K), not GL_n(O_K). The j-invariant is invariant under exactly this equivalence, which is what Prop 1 uses.
- *Weakest step.* The invariant-theory normalisation of the quartic j-invariant (standard: Salmon, Cremona). In Prop 3, the use of Fontaine for varieties with only local smooth models.
- *Status.* Props 1 and 2 are unconditional statements about the announced bounds (optimality of shape and consistency). Prop 3 is KNOWN. Nothing here uses the announced statements as hypotheses. This is a consistency and sharpness package.
