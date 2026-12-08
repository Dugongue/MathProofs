# Field-uniform two-unknown equations, rank oracles and Turing degrees: proofs

## 0. The input, read exactly

EffectiveMordell.lean, `Arithmetic.CurveHeights.Plane`, says the following. Take:
- natural numbers d and δ;
- a number field K with [K:Q] = d and an embedding i: K → Q̄;
- G ∈ K[x, y] of total degree ≤ δ, with `HasLargeHeight (map i G)`, that is, G is irreducible over Q̄ and its function field has genus g ≥ 2 (Riemann–Roch genus);
- a real H ≥ h(c) for every coefficient c of G.

Here h(c) = log H₁(c)/[K:Q] is the absolute logarithmic height, which does not depend on the field containing c. Then for **every** P ∈ K² with G(P) = 0 and each j,

h(P_j) ≤ A_d,δ (1 + H + log|disc K|) + B_d,δ, with A_d,δ = (15δd)^{2·10⁹ d} and B_d,δ = (15δd)^{4·10¹⁶ d}.

Points to note:
- There is no exceptional set: singular points are covered.
- The bound is explicit in (d, δ, H, disc K).
- A and B increase with d.
- Only `Plane` is used below. `PlaneGenus` (agreement of the two genus notions) is used only to say that "genus ≥ 2" can be checked classically. We check it by computing the geometric genus of a plane curve (Puiseux / adjoint ideals), which is standard.

Notation as in the README.

Input from the earlier package TwoUnknownEquationsAndMordellWeilRanks:
- (TU1) RANK(K) ≤_T D_2(K), unconditional and uniform in K.
- (TU2) RANK(K) ≡_T MW(K) ≡_T G1(K), unconditional and uniform.
- (TU3) Using `Plane`: D_2(K) ≤_T RANK(K), uniformly.

## 1. DIM1U ≡_T D2U ≡_T RANKU

D2U ≤ DIM1U is trivial: a single equation in two unknowns has a zero set of dimension ≤ 1, or else it is the zero polynomial. RANKU ≤_T D2U is (TU1). It remains to show DIM1U ≤_T RANKU using `Plane`.

**Lemma 1.1** (finite exclusion). Using `Plane`, relative to RANKU, take as input:
- a number field K;
- G ∈ K[x, y] irreducible over K;
- a finite set Σ ⊂ Q̄².

One can then decide whether G(K) ∖ Σ ≠ ∅.

*Proof.*

*Not geometrically irreducible.* If G is not irreducible over Q̄, then every K-point lies on all Galois conjugates of a geometric component. So G(K) lies in a finite, computable intersection, and we test its points directly.

*Geometrically irreducible.* Otherwise, compute the geometric genus g of G = 0 and the normalisation data (finitely many singular points and the places above them).

- **g ≥ 2.** `Plane` bounds h(P_j) for all P ∈ G(K). The set of P ∈ K² of bounded height is finite and can be listed (effective Northcott in a fixed field), so G(K) is computable. Compare it with Σ.

- **g = 0.** The smooth projective model C̃ is a conic over K, and Hasse–Minkowski decides whether C̃(K) ≠ ∅.
  - If C̃(K) ≠ ∅, then C̃ ≅ P¹ over K. It has infinitely many K-points, and all but finitely many map to K-points of G that avoid Σ. Answer yes.
  - If C̃(K) = ∅, then G(K) consists of images of singular points only. That set is finite and computable; test it against Σ.

- **g = 1.**
  - First decide whether the smooth model C̃ has a K-point. This is G1(K), which is ≤_T RANK(K) by (TU2).
  - If C̃(K) = ∅, proceed as in the case g = 0.
  - Otherwise C̃ = E is an elliptic curve over K.
    - Rank > 0: E(K) is infinite, so G(K) ∖ Σ ≠ ∅. Answer yes.
    - Rank 0: E(K) is the torsion subgroup, which is finite and computable (reduction at two good primes, then test the candidates). Push it forward to G, add the images of the singular points, and compare with Σ.

All steps are uniform in (K, G, Σ). ∎

**Theorem 1.2.** Using `Plane`: DIM1U ≤_T RANKU. Hence DIM1U ≡_T D2U ≡_T RANKU.

*Proof.* Take as input (K, system F) with dim V(F) ≤ 1. Compute a K-irreducible decomposition of V(F); primary decomposition over number fields is effective.

*0-dimensional components.* These are finite sets of algebraic points; test which are K-rational.

*1-dimensional K-irreducible components Z that are not geometrically irreducible.* Z(K) is contained in the intersection of two distinct geometric components, which is finite and computable.

*Geometrically irreducible 1-dimensional components Z.*
1. Search for integer linear forms ℓ₁, ℓ₂ such that π = (ℓ₁, ℓ₂): Z → A² is birational onto its image. Generic forms work, and birationality is checkable by elimination.
2. The image is a plane curve G = 0 with G ∈ K[x, y], irreducible over Q̄. Compute a rational inverse ψ: G ⇢ Z defined over K.
3. Let Σ be the finite, computable set where ψ is undefined, together with the π-images of points where π is not a local isomorphism onto its image.
4. Then Z(K) ≠ ∅ iff one of the following holds:
   - the finite, computable set π⁻¹(Σ) ∩ Z(K) is nonempty, or
   - G(K) ∖ Σ ≠ ∅. Decide this by Lemma 1.1. ∎

**Corollary 1.3** (genus ≥ 2 part). Using `Plane`: for systems over K in which every 1-dimensional geometric component has geometric genus ≥ 2, the full solution set in K^N is finite and computable, uniformly in (K, F). No oracle is needed.

*Proof.* In the proof of 1.2 only the case g ≥ 2 of Lemma 1.1 occurs, and it uses no oracle. ∎

## 2. Turing degrees

**Lemma 2.1** (unconditional). R≥(K) = {(E, r) : rank E(K) ≥ r} is c.e., uniformly in K. Moreover RANK(K) ≡_T R≥(K).

*Proof.*
- *R≥ is c.e.* rank E(K) ≥ r iff there are P₁, …, P_r ∈ E(K) whose Néron–Tate regulator det(⟨P_i, P_j⟩) is nonzero. A zero regulator means a dependence, since the pairing is positive definite on E(K) ⊗ R.
  - The canonical height is computable to any precision: Silverman; for number fields, Cremona–Prickett–Siksek and later work.
  - So "regulator > 0" is semi-decidable (approximate until a positive lower bound appears).
  - Enumerating tuples of points makes R≥ c.e.
- *RANK(K) ≤_T R≥(K).* Query (E, 1), (E, 2), … and stop at the first "no". This terminates because the rank is finite (Mordell–Weil).
- *R≥(K) ≤_T RANK(K).* Trivial. ∎

**Theorem 2.2.** D_2(K) is c.e. (search K²). Using `Plane` together with (TU1):

D_2(K) ≡_T RANK(K) ≡_T R≥(K).

So D_2(K) has the degree of a c.e. set, and exactly one of the following holds:
1. D_2(K) is decidable;
2. D_2(K) is c.e. and neither decidable nor complete;
3. D_2(K) ≡_T 0′.

Case 3 holds iff RANK(K) ≡_T 0′. Case 1 holds if Sha(E/K)[p^∞] is finite for all E/K and some p (KNOWN-IMPLICATION, recalled in the earlier package). The same statements hold for D2U and RANKU.

*Proof.* Combine 1.2, 2.1 and (TU1). The trichotomy is a restatement of the fact that a c.e. set is computable, incomplete noncomputable, or Turing-complete. ∎

*Remark.* For each fixed K, H10 over O_K is Σ₁-complete (Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman). Using `Plane`, the two-unknown fragment over the field K is pinned at the degree of R≥(K). Over the ring O_K the two-unknown fragment is decidable (earlier package, Theorem 4, using `AllDegrees.Siegel`). So the field side is the only place where the Mordell input leaves an oracle.

## 3. Weil restriction

**Theorem 3.1** (unconditional). RANKU ≤_T RANK_AV(Q). Also RANK_AV over all number fields is ≡_T RANK_AV(Q).

*Proof.* For E/K, the Weil restriction R = Res_{K/Q} E is an abelian variety over Q of dimension [K:Q], and R(Q) = E(K) as groups. So rank E(K) = rank R(Q). Equations for R (projective, with group law) are computed from those of E and a Q-basis of K (Weil). The same argument applies to abelian varieties over K. ∎

**Corollary 3.2.** Using `Plane`: D2U ≤_T RANK_AV(Q). A single oracle over Q decides two-unknown equations over every number field.

## 4. Heights against discriminants

**Theorem 4.1.** Let G ∈ Q[x, y] be of degree δ, irreducible over Q̄, of geometric genus ≥ 2, with coefficient height H. Let P ∈ G(Q̄) with K = Q(P) of degree n′ ≤ n.

(a) Using `Plane`: h(P_j) ≤ A_n,δ (1 + H + log|D_K|) + B_n,δ.

(b) Unconditional: log|D_K| ≤ c_n (max_j h(P_j) + 1), with c_n explicit.

*Proof.*
- (a) Apply `Plane` with this K, d = n′ and G viewed in K[x, y]. Coefficient heights are absolute, so H is unchanged. Then use the monotonicity of A and B in d.
- (b) Pick θ = P₁ + cP₂ with c ∈ {0, …, n′²} such that Q(θ) = K (all but at most n′(n′−1)/2 values of c work). Mahler's inequality bounds the discriminant of the primitive minimal polynomial of θ by n′^{n′} M(θ)^{2n′−2}, and D_K divides it. Also log M(θ) = n′ h(θ) ≤ n′(h(P₁) + h(P₂) + log(2c + 2)). This is the inequality used by Silverman (Duke 1984). ∎

So on points of degree n with large height, h(P) and log|D_{Q(P)}| agree up to factors depending only on (n, δ, H).

**Corollary 4.2.** Using `Plane`: for every (G, n, X), the set {P ∈ G(Q̄) : [Q(P):Q] ≤ n, |D_{Q(P)}| ≤ X} is finite and computable. The same holds for "Q(P) unramified outside S", with S finite.

*Proof.*
- By 4.1(a), h(P_j) ≤ A_n,δ(1 + H + log X) + B_n,δ.
- Algebraic numbers of degree ≤ n and bounded height have minimal polynomials with bounded coefficients, so they can be listed.
- List all such pairs and keep those on G with the required degree and discriminant.
- For S: if K is unramified outside S and [K:Q] ≤ n, then v_p(D_K) ≤ n − 1 + n·v_p(n) for p ∈ S (Hensel's bound), so |D_K| ≤ X_S,n, which is explicit. ∎

## 5. Squarefree parts of values of binary forms

**Theorem 5.1.** Using `Plane` with d = 1. Let f ∈ Z[x] be squarefree of degree m ≥ 5, with H_f = log max|coeff f|, and put k = ⌈m/2⌉, F(a, b) = b^{2k} f(a/b) ∈ Z[a, b], A = (15m)^{2·10⁹} and B = (15m)^{4·10¹⁶}. Let a, b be coprime with F(a, b) ≠ 0, M = max(|a|, |b|), and write F(a, b) = s w² with s squarefree. If log M > A(1 + H_f) + B, then

|s| ≥ e^{−1−B/A} M^{1/A}.

*Proof.*
1. The point (a/b, w/b^k) lies on G_s := s y² − f(x) = 0, since s w²/b^{2k} = f(a/b).
2. G_s is irreducible over Q̄ (because f is not a constant times a square) and has genus ⌊(m−1)/2⌋ ≥ 2. Its total degree is m, and its coefficient height is max(log|s|, H_f).
3. `Plane` over Q (d = 1, disc = 1) gives log M = h(a/b) ≤ A(1 + max(log|s|, H_f)) + B.
4. If log|s| ≤ H_f, this contradicts the hypothesis on M. So log|s| > H_f, and log|s| ≥ (log M − B)/A − 1. ∎

*Second route, through the disc term.* Take K = Q(√s) (for s ≠ 1) and the point (a/b, √F(a, b)/b^k) on y² = f(x). Then `Plane` with d = 2 and |disc K| ≤ 4|s| gives the same shape, with A_2,m in place of A. So the twist over Q and the uniformity in the field are two faces of the same bound.

*Prior art.*
- Under abc, much better bounds are known: |s| ≫ M^{m−2−ε}, by Granville's method (abc + Belyi, after Elkies; Langevin for the radical).
- Unconditionally, s → ∞ is known only ineffectively (Faltings applied to each twist).
- An effective power lower bound for |s| is equivalent, up to constants, to an effective height bound on all quadratic twists that is linear in log|s|. This is what `Plane` supplies.

## 6. Sharpness of the disc term (reverse direction, unconditional)

**Proposition 6.1.** Let f ∈ Z[x] be squarefree of degree m ≥ 5. There are infinitely many quadratic fields K with a point P ∈ C(K) on C: y² = f(x) such that h(P₁) ≥ (1/m) log|disc K| − c_f. In particular:
- no bound of the form h(P) ≤ o(log|disc K|) + β_C holds over quadratic fields;
- in any bound α log|disc K| + β_C one needs α ≥ 1/m.

*Proof.*
1. For integers a with f(a) not a square (all but finitely many, since y² = f(x) has genus ≥ 2), put K_a = Q(√f(a)) and P = (a, √f(a)).
2. Then |disc K_a| ≤ 4|f(a)| ≤ 4(m+1)e^{H_f}|a|^m, so log|a| ≥ (1/m) log|disc K_a| − c_f.
3. Each fixed quadratic field contains such points for only finitely many a: they are rational points on a twist of C (Faltings). So infinitely many distinct K_a occur.
4. By Hermite, |disc K_a| → ∞ along them. ∎

`Plane` has coefficient A_2,m = (30m)^{4·10⁹} ≥ 1/m: consistent. The Milnor–Wood form in SharpMordellConjecture.lean (`PointHeightAt`, coefficient 1 + ε on Σ_{bad} log Np + log|disc F|) bounds a height of the *pointed curve*, defined through Laurent expansions. Its normalisation was not compared with h(P₁), so we do not test it numerically. Since 1 + ε ≥ 1/m, no conflict is visible at the level of shape.

## 7. Rank-stable data relative to RANKU

Consider the data (k, L, E): a finite extension of number fields L/k and an elliptic curve E/k with rank E(L) = rank E(k) > 0. From such data, Shlapentokh's criterion, in Poonen's explicit construction, gives a Diophantine definition of O_k in O_L, and the definition is computed from the data (KNOWN). The existence theorems give such data for every number field K: Koymans–Pagano, Alpöge–Bhargava–Ho–Shnidman, and Zywina's rank stability. Chained along finitely many steps, these data give a Diophantine definition of Z in O_K.

**Proposition 7.1.** Relative to RANKU, the map K ↦ (a Diophantine definition of Z in O_K) is computable. Hence H10(Z) ≤_m H10(O_K) by a reduction that is RANKU-computable from K.

*Proof.* Enumerate candidate finite chains of data. With the oracle, "rank E(L) = rank E(k) > 0" is decidable for each step. Existence guarantees that the search halts. Output the composed definition. ∎

*Remark.* Without the oracle, the search would still halt if the existence theorems produced Selmer-certified data, that is, a non-torsion point in E(k) together with a p-Selmer group over L of the matching size. We did not check whether the published constructions provide this, so unconditional computability is left OPEN here. No Mordell input enters 7.1. It is recorded so that the field side (degree of RANK) and the ring side (Σ₁-complete, with RANK needed only to make the reduction uniform) can be compared.

## 8. Self-check

- *Quantifiers.* `Plane` is ∀d ∀δ ∀K ∀i ∀G ∀H ∀P. Every use fixes K first and takes P arbitrary. In 4.1(a), K = Q(P) depends on P, which is allowed because the statement is for all K.
- *Height normalisation.* `absoluteLogHeight` = logHeight₁/[K:Q] is the absolute Weil height. For a/b ∈ Q in lowest terms it is log max(|a|, |b|). For d = 1, log|disc Q| = 0.
- *Effectivity.* All constants are closed forms. Effective Northcott in a fixed field, or for bounded degree, is standard.
- *Field vs ring.* 1–5 are about K-points (fields). The ring statements are quoted from the earlier package.
- *Weakest steps.* Explicit Weil restriction in the RANK_AV input format (3.1). The form of the existence theorems in 7.1.
