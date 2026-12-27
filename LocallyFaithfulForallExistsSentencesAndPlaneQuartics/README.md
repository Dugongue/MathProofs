# Locally faithful ∀∃ sentences over Z: disjunctions of linear systems, Tung's quadratic-form question, and the plane-quartic residue

Status: Informal, for review.

**Summary.** We answer three questions left open by GeneralPositionProductSystemsAndLinearForallExists.

First, a ∀∃ sentence over Z whose matrix is any positive Boolean combination (∧, ∨) of equations linear in the existential unknowns is decidable. This removes the "single linear system" restriction of that package's Theorem D. The proof transports the problem to the profinite completion Ẑ and decides it there. Different primes may need different disjuncts, so the decision ends in a finite system-of-distinct-representatives check over primes.

The same argument works for any *locally faithful* atom. This answers the homogeneous-quadratic-form part of a question S.-P. Tung raised in 1985: for which F is ∀t ∃z f(t) = F(z) decidable for every polynomial f? It is decidable when F has rank 1, when F is binary with one class in its genus, and when F is indefinite of rank ≥ 4. It is Π⁰₁-complete as soon as the value set of F contains an arithmetic ray but misses an earlier term of it, which covers every positive definite form of rank ≥ 4.

On the existential-degree threshold, Tung's 1985 gadget (2x − 1)(3y − 1) is already *bilinear*. So the threshold of the earlier package is sharp in the stronger sense: jointly linear existential unknowns give a decidable problem, while two existential unknowns of degree 1 each, multiplied together, give an undecidable one.

Finally, we reduce the open cell (degree 4, two unknowns) of Hilbert's tenth problem over Z to one explicit residual class. It consists of absolutely irreducible quartics of geometric genus 2 or 3 whose places at infinity are all conjugate over Q. We give a concrete subfamily inside it on which every known effective method stops.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | ∀x∈Z^m ∃y Φ(x,y) is decidable when Φ is a positive Boolean combination of polynomial equations that are linear in y (coefficients in Z[x]). The same holds over the ring of integers of any number field | PROVED modulo Ax–Kochen–Ershov, Ax 1968, Weil bound |
| 2 | (Local-faithfulness principle.) The conclusion of 1 holds for any positive combination of *locally faithful* atoms, i.e. atoms whose integral solvability is the conjunction of their Z_p-solvability over all primes p | PROVED (same citations) |
| 3 | Tung's question for a homogeneous integral quadratic form F of rank w: the family ∀t∈Z^n ∃z∈Z^w f(t) = F(z), with n and f ∈ Z[t] arbitrary, is decidable if w = 1; if w = 2 and the genus of F has one class (definite or indefinite, primary or not); if w = 3, F is indefinite and its genus has one class; and for every indefinite F with w ≥ 4 | PROVED modulo the cited representation theorems |
| 4 | (Ray criterion.) If the value set V of F (any integer polynomial, homogeneous or not) contains a + bw for all w ≥ w₀ and misses a + bw₁ for some w₁ < w₀, then the family in 3 is Π⁰₁-hard already with n = 11 universal unknowns (n = 9 modulo Sun's preprint arXiv 2609.01594). This holds for (2x−1)(3y−1) and x²+y²+z² (both Tung 1985), and for every positive definite form of rank ≥ 4 | PROVED (rank ≥ 4 definite: modulo Tartakowsky–Kloosterman) |
| 5 | Threshold correction. With the matrix restricted to positive combinations of equations, existential degree ≤ 1 (jointly) is decidable for every number of universal unknowns (Result 1). Two existential unknowns appearing *bilinearly* already give undecidability. So the threshold "existential degree 2" holds even in the multilinear sense | PROVED (combining 1 with Tung's gadget) |
| 6 | HZ(4,2) (equations and systems of degree ≤ 4 in two unknowns over Z) is decidable iff the residual class R(4,2) is decidable. R(4,2) consists of the absolutely irreducible quartics of geometric genus 2 or 3 whose places at infinity form a single Gal(Q̄/Q)-orbit. Membership in R(4,2) is computable. It contains f = F₄(x,y) + ℓ(x,y) with F₄ irreducible over Q and ℓ affine. Deciding that subfamily by bounds would need an effective irrationality exponent < 3 for quartic numbers, and none is known | PROVED (reduction) modulo Baker–Coates, Runge–Walsh and genus-0 results; residual OPEN; OBSTRUCTION for the subfamily |
| 7 | Novelty check of GeneralPositionProductSystemsAndLinearForallExists Theorem D against Tung's work. Tung 1985 proves ∀ⁿ∃ decidable and ∀²⁷∃² undecidable over Z, and decides ∀t∃x,y f(t)=x²+y² (via Schinzel). Tung's 1986, 1990 and 1999 papers treat ∀¹∃¹ and truth in all fields or all integral domains. None of them contains "∀∃ linear in the existential unknowns". Theorem D and Result 1 stand as new as far as we can find. The bilinear gadget and the original bound 27 are Tung's | CREDIT NOTE |

Unchanged (OPEN): the least m₂ with ∀^{m₂}∃² undecidable over Z (still 1 ≤ m₂ ≤ 11, ≤ 9 modulo Sun 2609.01594); the Pell case of product × binary form; the support-3 zero branches of H₄ at k = 8; the fragment dichotomy over Z. What this package adds on each is in §7.

Method. UniversalEngineTransport isolates the failure mode "a solution may exist at every valuation without any one solution working everywhere". Here that is exactly the disjunction problem: different primes may need different disjuncts. Following that package, we keep the object preserved by the reduction, here the profinitely closed solvability set, as part of the statement. UniversalEngineTransfer then supplies the matching step: failure of covering becomes a Hall-type deficit among local types realized at distinct primes.

---

## 1. Positive combinations of linear systems

Let x = (x₁,…,x_m). Every positive Boolean combination of equations linear in y can be written in disjunctive normal form. Each disjunct is a conjunction of equations linear in y, that is, a linear system. Since ∃ distributes over ∨, the sentence is equivalent to

  ∀x ∈ Z^m : ⋁_{i=1}^{r} ∃y ∈ Z^{k_i} A_i(x) y = c_i(x),  A_i ∈ Z[x]^{l_i×k_i}, c_i ∈ Z[x]^{l_i}.  (★)

Put S_i = {x ∈ Z^m : ∃y ∈ Z^{k_i}, A_i(x)y = c_i(x)}. For a prime p put T_{i,p} = {a ∈ Z_p^m : ∃y ∈ Z_p^{k_i}, A_i(a)y = c_i(a)}.

**Lemma 1.1 (local–global per fibre).** For x ∈ Z^m: x ∈ S_i ⟺ x ∈ T_{i,p} for every p.

*Proof.* Write A_i(x) = UDV in Smith normal form over Z, with U, V ∈ GL(Z) ⊂ GL(Z_p) and D = diag(d₁,…,d_ρ,0,…). Put e = U^{-1}c_i(x) ∈ Z^{l_i}. Over a PID R ⊇ Z in which U, V stay invertible, the system is solvable iff d_j | e_j for j ≤ ρ and e_j = 0 for j > ρ. For integers, d_j | e_j in Z iff d_j | e_j in Z_p for all p. ∎

**Lemma 1.2 (closedness).** Each T_{i,p} is closed in Z_p^m.

*Proof.* Let a_N → a with a_N ∈ T_{i,p} and solutions y_N ∈ Z_p^{k_i}. Z_p^{k_i} is compact, so a subsequence of the y_N converges to some y. Continuity gives A_i(a)y = c_i(a). ∎

**Lemma 1.3 (transport to Ẑ).** Let T_i = ∏_p T_{i,p} ⊆ Ẑ^m = ∏_p Z_p^m. Then (★) holds iff Ẑ^m ⊆ T_1 ∪ … ∪ T_r.

*Proof.* By Lemma 1.1, S_i = Z^m ∩ T_i under the diagonal embedding. The set T_i is closed, as a product of closed sets, so ⋃T_i is closed. Z^m is dense in Ẑ^m (Chinese remainder theorem). Hence Z^m ⊆ ⋃T_i iff Ẑ^m ⊆ ⋃T_i. ∎

**Local types.** For a ∈ Z_p^m let τ_p(a) = {i : a ∈ T_{i,p}} ⊆ [r], and let 𝓕_p = {τ_p(a) : a ∈ Z_p^m}. For J ⊆ [r] let P_J = {p : J ∈ 𝓕_p}.

**Lemma 1.4 (covering = no Hall deficit).** Ẑ^m ⊆ ⋃T_i fails iff there are s ≤ r *distinct* primes p₁,…,p_s and sets J_j ∈ 𝓕_{p_j} with J₁ ∩ … ∩ J_s = ∅. Equivalently, iff for some family (J₁,…,J_s) with s ≤ r and empty intersection, the sets P_{J₁},…,P_{J_s} have a system of distinct representatives.

*Proof.* A point (a_p)_p of Ẑ^m lies in T_i iff i ∈ τ_p(a_p) for every p, so it lies in no T_i iff ⋂_p τ_p(a_p) = ∅. If such a point exists, then for each i ∈ [r] some prime p has i ∉ τ_p(a_p). Choosing one such prime for each i gives at most r distinct primes whose types already have empty intersection. Conversely, given p₁,…,p_s and J_j, pick a_{p_j} of type J_j and arbitrary a_p at the other primes. That point lies in no T_i. ∎

**Lemma 1.5 (uniform p-adic decision).** Work in the language L_val of rings with a predicate for the valuation ring, and read each Q_p as (Q_p, Z_p). There is an algorithm that, given an L_val-sentence σ, decides whether P(σ) = {p : Q_p ⊨ σ} is finite and, if so, lists it.

*Proof.* By Ax–Kochen (J. Ax, S. Kochen, "Diophantine problems over local fields III", Ann. of Math. 83 (1966)), building on Ax ("The elementary theory of finite fields", Ann. of Math. 88 (1968)), the set of L_val-sentences true in Q_p for all but finitely many p is decidable. It is the set of consequences of a recursive theory T_AK: Henselian valued fields with value group a Z-group and residue field pseudo-finite of characteristic 0.

P(σ) is finite iff ¬σ lies in that set, which is decidable. If it does, search for a proof of ¬σ from T_AK. The proof uses finitely many axioms, and each holds in Q_p for all p beyond an explicit bound:
- Henselianity and the value-group axioms hold for all p.
- "Residue characteristic ≠ ℓ" holds for p ≠ ℓ.
- F_p has exactly one extension of each degree, and is perfect, for every p.
- The axiom "every absolutely irreducible plane curve of degree d has a point" holds in F_p once p exceeds an explicit c(d), by the Weil bound.

So ¬σ holds in Q_p for p > N, with N computed from the proof. The primes p ≤ N are checked one at a time, since each Th(Q_p) is decidable (Ax–Kochen; Yu. Ershov, Algebra i Logika 4 (1965)). ∎

**Theorem 1.** Sentences (★) are decidable, uniformly in the data.

*Proof.* For each J ⊆ [r], J ∈ 𝓕_p is the L_val-sentence

  σ_J := ∃a ∈ O^m [⋀_{i∈J} ∃y ∈ O^{k_i} A_i(a)y = c_i(a) ∧ ⋀_{i∉J} ¬∃y ∈ O^{k_i} A_i(a)y = c_i(a)],

with integer constants only. By Lemma 1.5, compute for each J whether P_J is infinite, or else the finite list P_J. By Lemmas 1.3 and 1.4, (★) fails iff some family (J₁,…,J_s), s ≤ r, with empty intersection has a system of distinct representatives from the P_{J_j}. Infinite P_J can always take a fresh prime, so only the finitely listed ones need a finite matching check. ∎

**Over O_K.** Replace Z_p by the completions O_𝔭. Lemma 1.1 holds because O_K is a Dedekind domain and a linear system over it is solvable iff it is solvable in every localisation (the module-theoretic local–global principle for the cokernel), and the localisations are faithfully flat into the completions. Lemma 1.5 holds by Ax–Kochen–Ershov for the finite extensions K_𝔭 of degree [K:Q], uniformly in 𝔭 (the residue fields are finite fields F_{p^f} with f ≤ [K:Q]).

**Remark (why the quadratic gadget escapes).** Take S = {x : D(x) ≠ 0}, which is what the quadratic gadget D(u)y = (2t−1)(3t−1) and Tung's value set {(2x−1)(3y−1)} = Z∖{0} express. Here 0 is a limit of nonzero integers in Ẑ (for instance of n!), so S is not the trace of a closed set. Lemma 1.3 is exactly what fails. The invariant behind the decidable/undecidable split is therefore *profinite closure of the fibre-solvability set*. Degree is only a proxy for it.

## 2. The local-faithfulness principle

Call an atom α(x) := ∃z ∈ Z^w θ(x, z), with θ a conjunction of polynomial equations, **locally faithful** if for every x ∈ Z^m:

  α(x) holds in Z  ⟺  for every prime p, ∃z ∈ Z_p^w θ(x, z).

**Theorem 2.** Let Φ be a positive Boolean combination of locally faithful atoms whose existential blocks are pairwise disjoint (or shared only among linear atoms). Then ∀x ∈ Z^m Φ(x) is decidable.

*Proof.* Lemma 1.2 holds for every atom, because z ranges over the compact Z_p^w. A conjunction of atoms with disjoint blocks is again locally faithful, since the local sets intersect coordinatewise. Write Φ in DNF. Then Lemmas 1.3–1.5 and the proof of Theorem 1 apply verbatim. ∎

Linear systems are locally faithful (Lemma 1.1). The next section gives the quadratic examples.

## 3. Tung's question for quadratic forms

S.-P. Tung ("On weak number theories", Japan. J. Math. 11 (1985), §2) proved that ∀t ∃x,y f(t) = x² + y² is decidable. More generally, he proved this for primary binary forms with one class in their genus, using Schinzel's theorem that such representations come from polynomial identities. He also proved that ∀t ∃x,y f(t) = (2x−1)(3y−1) and ∀t ∃y₁,y₂,y₃ f(t) = y₁² + y₂² + y₃² are undecidable, and asked for the classification of conics F according to the decidability of the family

  Fam(F) = {∀t ∈ Z^n ∃z f(t) = F(z) : n ≥ 0, f ∈ Z[t₁,…,t_n]}.

Let F be a nondegenerate integral quadratic form of rank w and V_F = F(Z^w).

**Theorem 3.** F(z) = f(t), as an atom in t, is locally faithful, and Fam(F) is decidable, in each of the following cases.
(a) w = 1.
(b) w = 2 and the genus of F consists of one class (any signature, primary or not, isotropic or not).
(c) w ≥ 3, F indefinite, and F represents every integer that is represented by its genus. This holds if the genus has one class. For w ≥ 4 it holds for every indefinite F.

*Proof.* By Theorem 2 it suffices to prove local faithfulness: if m ∈ Z is represented by F over Z_p for every p, then m ∈ V_F.

(a) F = a z². For each p, m = a·u_p² with u_p ∈ Z_p, so v_p(m/a) is even and ≥ 0. Then m/a ∈ Q is a square in every Q_p, hence a square in Q. If d ≠ 1 is squarefree, some Q_p has d as a non-square: take p = 3 for d = −1, and for other d a prime with (d/p) = −1, which exists by quadratic reciprocity and Dirichlet. Since v_p(m/a) ≥ 0, the square root is an integer.

(b) If m = 0, take z = 0. If m ≠ 0, then F represents m over Q_v iff the ternary form F ⊥ ⟨−m⟩ is isotropic over Q_v. (If F is isotropic over Q_v it is a hyperbolic plane and universal.) The set of places where a nondegenerate ternary form is anisotropic has even cardinality (Hilbert reciprocity). It contains no finite place, so it does not contain ∞ either, and m is represented over R. Now m is represented over R and over every Z_p, so it is represented by some form in the genus of F (J. W. S. Cassels, *Rational Quadratic Forms*, 1978, Ch. 9, the representation of locally represented integers by the genus). With one class in the genus, that form is F.

(c) An indefinite form of rank ≥ 3 represents every real number, so the real condition is automatic, and the genus represents m as in (b). For w ≥ 4 and F indefinite, the genus, the spinor genus and the class coincide in what they represent. This is Eichler's strong-approximation theorem for the spin group, and for rank ≥ 4 there are no spinor exceptions (Cassels, Ch. 11; Kneser 1956). So F represents m. ∎

This drops Tung's "primary" hypothesis in rank 2 and needs no polynomial-identity theorem. It also adds all indefinite forms of rank ≥ 4, and arbitrary positive combinations of such atoms with linear systems (Theorem 2).

**Proposition 4 (ray criterion).** Let F ∈ Z[z₁,…,z_w] be any polynomial with V = F(Z^w). Suppose there are a, w₀, w₁ ∈ Z and b ≥ 1 with w₁ < w₀, a + bw ∈ V for all w ≥ w₀, and a + bw₁ ∉ V. Then Fam(F) restricted to n = 11 universal unknowns is undecidable (Π⁰₁-hard), and n = 9 suffices modulo Sun, arXiv 2609.01594.

*Proof.* Let K = w₀ − w₁ and, for D ∈ Z[u₁,…,u_n], put f(u) = a + b(w₁ + K·D(u)²). If D(u) = 0, then f(u) = a + bw₁ ∉ V. If D(u) ≠ 0, then w₁ + KD(u)² ≥ w₀, so f(u) ∈ V. Hence ∀u ∃z f(u) = F(z) holds iff D has no integer zero. Z.-W. Sun (Sci. China Math. 64 (2021)) proved H10(Z) undecidable for 11 unknowns. ∎

Instances:
- F = (2x−1)(3y−1). Here V = Z∖{0}, with a = 0, b = 1, w₀ = 1, w₁ = 0 (Tung's gadget).
- F = x²+y²+z². Here 3 + 8w ∈ V for w ≥ 0 (Gauss–Legendre), and −5 ∉ V (Tung).
- F positive definite of rank w ≥ 4. Choose z₀ with a := F(z₀) ≠ 0. For each prime p | 2·disc(F), let b be divisible by p^{e_p} with e_p > v_p(a) + 3. Then a + bw ∈ a·(Z_p^×)² for every w, so a + bw is represented over Z_p, and its p-adic valuation is bounded. At p ∤ 2·disc(F), F is unimodular of rank ≥ 3 and represents all of Z_p. By Tartakowsky (rank ≥ 5) and Kloosterman–Tartakowsky (rank 4, bounded divisibility at anisotropic primes), a + bw ∈ V for all w ≥ w₀. Negative values are not in V, so take w₁ < w₀ with a + bw₁ < 0.

**Corollary 5 (dichotomy for homogeneous forms, as far as it goes).** For a nondegenerate integral quadratic form F:
- Fam(F) is decidable in rank 1, in rank 2 with one class per genus, and for indefinite forms of rank ≥ 4.
- Fam(F) is Π⁰₁-complete for sums of three squares and for positive definite forms of rank ≥ 4. Here V_F is decidable, so the family is Π⁰₁.

Open: binary forms whose genus has ≥ 2 classes (V_F is then cut out by a Hilbert-class-field condition that is not profinitely closed, but no ray hole exists in rank 2, since V_F has density 0 by Landau and Bernays); ternary definite forms other than sums of three squares (expected Π⁰₁-complete via Duke–Schulze-Pillot, with care at spinor-exceptional classes: CONJECTURE); ternary indefinite forms with spinor exceptions; inhomogeneous conics in general.

## 4. Consequences for the ∀∃ thresholds over Z

**Result 5.** Within ∀*∃* sentences whose matrix is a positive combination of equations:
- if every equation has degree ≤ 1 *jointly* in the existential unknowns, the problem is decidable for every number of universal unknowns (Theorem 1);
- one existential unknown of any degree is decidable (Tung 1985);
- two existential unknowns entering as the single bilinear product (2x−1)(3y−1) give undecidability with 11 universal unknowns (Tung's gadget with Sun's bound; Tung's own bound was 27).

This replaces the sharpness example "one linear and one quadratic existential unknown" of GeneralPositionProductSystemsAndLinearForallExists by a bilinear one, and credits it to Tung.

**The least m₂.** Nothing here lowers m₂ ≤ 11 (≤ 9 modulo Sun 2609.01594), or raises m₂ ≥ 1. Theorems 1 and 3 explain why. Every known proof uses the existential pair only to express "≠ 0", that is, a ray hole (Proposition 4). Any ∀^m∃² matrix that is linear in the pair, or of the form f(t) = F(x,y) with F binary and one class per genus, is decidable for *every* m. So an undecidability proof at small m must use a non-closed ∃²-definable set other than a ray hole. And a proof of m₂ ≥ 2 must handle non-closed sets such as Z∖{0} with one universal unknown, where ∀t D(t) ≠ 0 is decidable (one-variable integer roots).

## 5. Degree four in two unknowns

**Theorem 6.** HZ(4,2) is computably equivalent to the decision problem for R(4,2): the absolutely irreducible f ∈ Z[x,y] of degree 4 whose curve has geometric genus 2 or 3 and whose places at infinity form a single Gal(Q̄/Q)-orbit. Membership of f in R(4,2) is decidable.

*Proof.* R(4,2) is a subproblem, which gives one direction. For the converse:

**Systems to one equation.** As for degree 3, take g = gcd(f_i). The f_i/g have finitely many common complex zeros, computed by resultants.

**Reducible over Q.** Then f is a product of factors of degree ≤ 3, decided by GeneralPositionProductSystemsAndLinearForallExists Theorem C.

**Q-irreducible, not absolutely irreducible.** Then f = c·∏_σ g^σ with distinct conjugate curves g^σ over a number field. A rational point on one g^σ lies on all of them, so the integer points lie in the finite set ⋂_σ Z(g^σ), which is computed and tested.

**Absolutely irreducible.** The geometric genus g ≤ 3, the singular points, and the places at infinity with their Galois orbits are all computable (Puiseux expansions at the points at infinity; factorisation over Q of the corresponding data).
- g = 0: the integer points are decidable. With at least 3 places at infinity they are effectively bounded through S-unit equations (Baker; D. Poulakis, "Points entiers sur les courbes de genre 0", Colloq. Math. 66 (1993)). With at most 2 places, D. Poulakis and E. Voskos, "Solving genus zero Diophantine equations with at most two infinite valuations", J. Symbolic Comput. 33 (2002), give an algorithm that describes all integer points.
- g = 1: A. Baker and J. Coates, Proc. Cambridge Philos. Soc. 67 (1970), give effective bounds.
- g ∈ {2, 3} with at least two Galois orbits of places at infinity: Runge's method gives effective bounds (C. Runge, J. reine angew. Math. 100 (1887); explicit form P. G. Walsh, Acta Arith. 62 (1992)).
What remains is R(4,2). ∎

**Proposition 6′ (a concrete residual subfamily, OBSTRUCTION).** Let F₄ ∈ Z[x,y] be an irreducible binary quartic form and ℓ ≠ 0 an affine form. Then f = F₄ + ℓ lies in R(4,2): the closure F₄(X,Y) + ℓ(X,Y,Z)Z³ is smooth at its four points at infinity [α_i : 1 : 0], which are conjugate. For generic ℓ it is smooth, so of genus 3.

Every integer solution with H = max(|x|,|y|) large satisfies |α − x/y| ≪ |y|^{−3} for a real root α of F₄(t,1). The reason is this. |F₄(x,y)| = |ℓ(x,y)| ≪ H. If |y| ≤ εH for a small fixed ε, then |x| ≍ H and all four factors |x − α_i y| are ≫ H, so |F₄(x,y)| ≫ H⁴, which is impossible. So y ≍ H. The three factors with i ≠ 1 are ≫ H, so |x − α₁y| ≪ H^{−2}.

An effective bound for these solutions would therefore follow from an effective irrationality exponent < 3 for quartic algebraic numbers. The known effective exponents (Baker, Feldman) are 4 − δ with small δ > 0. So no current method decides this subfamily by bounds. Decidability could still hold without bounds, so this is an obstruction to the methods, not a proof of undecidability.

## 6. Credit check on Theorem D of GeneralPositionProductSystemsAndLinearForallExists

We read S.-P. Tung, "On weak number theories", Japan. J. Math. (N.S.) 11 (1985) 203–232, from the J-STAGE scan. Its Chapter 2 contains:
- Prop. 2.1: ∃²⁷ and ∀²⁷∃² over Z are undecidable.
- Thm 2.3: ∀ⁿ∃ over Z is decidable.
- the gadget (2x−1)(3y−1).
- Prop. 2.4: ∀t ∃x,y f(t) = x²+y² is decidable (Schinzel).
- Prop. 2.5: three squares, undecidable.
- the remark on primary one-class-per-genus forms and the classification question.
- Thm 2.6: ∀ⁿ∃ over rings of integers.
- Jones' ∀²∃ over N.

There is no result on ∀∃ sentences linear in the existential unknowns.

The survey C.-Y. Lin, arXiv 1912.09155, lists Tung's later work:
- Bull. London Math. Soc. 18 (1986): ∀¹∃¹ over N, Z, Q, number fields.
- Ann. Pure Appl. Logic 47 (1990) 189–197: polynomial-time decision of ∀∃ sentences in normal form true in *all* integral domains of characteristic 0, and an algorithm for all integral domains.
- J. Symbolic Logic 55 (1990): ∀¹∃¹ theories of fields.
- Inform. and Comput. 149 (1999); Inform. and Comput. 206 (2008).

Truth in all integral domains is a different question from truth in Z. We therefore keep Theorem D, and its extension Theorem 1, as not found in the literature. We credit Tung for the one-existential-unknown theorems (already corrected in the earlier package), for the bilinear gadget, for the bound 27, and for the classification question answered in part by Theorem 3.

## 7. Targets not advanced, with what is now known

1. **H₄ at k = 8, support-3 zero branches.** Eliminating the free side g, an instance is: ∃(x,y) in a rank-5 coset (the six remaining arguments subject to λ_i = 0) and g ∈ Z with x_j y_j − ℓ_j(x,y) = β_j g for j = 1, 2, 3, all β_j ≠ 0. For each fixed g this is an H₃ instance of rank 5 < 6, so it is not determined, and g is unbounded. Neither the size recursion nor Theorem 1 applies: the problem is purely existential, and the fibration in g has non-constant coefficients. OPEN.
2. **Product × Pell.** In the sub-cases α′ = 0 or β′ = 0, the system reduces to one divisibility on a Pell lattice: ∃ξ ∈ Λ with N(ξ) ≠ c and (N(ξ) − c) | L(ξ), plus the decidable branches L(ξ) = 0 and N(ξ) = c. For each fixed value of N(ξ) the condition is periodic along the unit group, so it is decided, but the norm is unbounded. OPEN.
3. **m₂.** See §4. Still 1 ≤ m₂ ≤ 11 (≤ 9 modulo Sun 2609.01594).
4. **Fragment dichotomy over Z (Conjecture 4.1 of UndecidabilityThresholdsOfFragmentFamilies).** Unchanged as a conjecture. The cell (3,2) is decidable (earlier package), and Theorem 6 isolates the cell (4,2) residue. For the ∀∃ analogue, Corollary 5 gives a partial dichotomy: each family Fam(F) of homogeneous quadratic forms covered so far is either decidable or Π⁰₁-complete.

## Earlier packages affected

- GeneralPositionProductSystemsAndLinearForallExists: Theorem D extended to disjunctions, and to positive combinations, which was its stated first case beyond D. Sharpness example replaced by Tung's bilinear gadget. Novelty doubt resolved: not in Tung's papers. Open item 3, the (4,2) cell, reduced to R(4,2).
- OneExistentialUnknownThreshold: the bound "∀^m∃² undecidable" history: 27 (Tung 1985), 11 (via Sun 2021), 9 modulo Sun 2609.01594.
- UndecidabilityThresholdsOfFragmentFamilies: cell (4,2) residue made explicit.

## Open questions

1. Decide Fam(F) for binary forms with several classes in the genus, e.g. F = x² + 5y².
2. Ternary forms: definite (via Duke–Schulze-Pillot), and indefinite with spinor exceptions.
3. Inhomogeneous conics F (Tung's full question).
4. R(4,2), starting with F₄(x,y) + ℓ(x,y).
5. m₂; product × Pell; H₄ at k = 8.
6. Does Theorem 1 admit an elementary proof (without Ax–Kochen) via determinantal divisors? The local sets are defined by valuation inequalities between gcds of minors, which suggests one.

## Credits

S.-P. Tung (1985, 1986, 1990, 1999, 2008); C.-Y. Lin (arXiv 1912.09155); J. Ax and S. Kochen; Yu. Ershov; A. Weil; A. Schinzel; J. W. S. Cassels; M. Eichler and M. Kneser; W. Tartakowsky and H. D. Kloosterman; W. Duke and R. Schulze-Pillot; Z.-W. Sun (Sci. China Math. 2021; arXiv 2609.01594); A. Baker and J. Coates; C. Runge and P. G. Walsh; D. Poulakis and E. Voskos; N. I. Feldman; Gauss and Legendre (three squares). Earlier packages are cited by name, together with UniversalEngineTransport and UniversalEngineTransfer.

Authored by AI; not verified by humans.
