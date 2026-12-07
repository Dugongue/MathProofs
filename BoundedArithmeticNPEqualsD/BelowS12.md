# Below S¹₂, bounded existential induction, and IΔ₀

> **Status.** Informal written proofs, self-checked once by a second reader, for review. Part of [Bounded arithmetic proves NP = D](README.md). Novelty was not checked by a literature search unless stated.

Labels: **proved** (complete proof here), **proved from cited facts** (the facts are named), **sketch**, **cited** (from memory unless marked "opened"), **open**.
References Core.md §x are to the proof of Theorem A. n = |x|.

## Summary

| | Result | Status |
|---|---|---|
| 0 | For C ∈ {TC⁰, NC¹, L, NL, NC², …, P} and its theory VC: VC ⊢ MRDP ⟺ VC ⊢ NP = C. This comes **for free** from Theorem A over S¹₂, with no lowering of the base theory | proved from cited facts |
| 1 | **The bounded form of Theorem A holds in VTC⁰.** Every strict Σᴮ₁ formula is VTC⁰-equivalent to ∃w⃗ ≤ t(x) F(x,w⃗) = 0, with t a #-term | proved from cited facts (Jeřábek's IMUL in VTC⁰) |
| 2 | For bounded T ⊇ VTC⁰: Theorem A (unbounded) holds in T ⟺ the graph of # is Diophantine in T. Also: T ⊢ MRDP ⟺ T ⊢ NP = coNP and "# is Diophantine" | proved |
| 3 | The elliptic guard of Window.md works in VNC² + Bézout axiom | sketch |
| 4 | VTC⁰ + IE₁ = T¹₂. And BASIC + IE₁(L₂) + "bitwise AND is total" = T¹₂. So IE₁+Ω₁ = T¹₂ comes down to proving AND total | proved from 1, plus a direct proof (§4) |
| 5 | **ROOM:** a Diophantine certificate with no guard: every solution has W ≥ 2^{(\|V\|−1)²/2}, provably in IΔ₀. No elliptic curve is used | proved (and checked by C++ for small V) |
| 6 | **IΔ₀ proves MRDP on a log-power cut.** For every φ that is NP in S₂ there are k, p, q: IΔ₀ ⊢ (∃y p=q) → φ(x) for all x, and IΔ₀ ⊢ [2^{\|x\|^k} exists ∧ φ(x)] → ∃y p=q | proved from Theorem A and 5 |
| 7 | Corollaries: IΔ₀ proves MRDP for x with 2^{x^k} existing (k = k(φ); the open case of Chen–Müller–Yokoyama is k = 1); an unconditional absoluteness theorem for semiring embeddings of IΔ₀-models; S₂ ⊢ MRDP ⟺ IΔ₀ ⊢ "MRDP with room" | proved |
| 8 | y = 2^e has Diophantine definitions with witnesses of n^{1+1/h} bits for every fixed h. Fixed POW chains cannot reach n·polylog n | proved / observation |
| 9 | Literature: Kaye 1990, Kołodziejczyk 2011, D'Aquino 1996 (zbMATH reviews read), Pollett 2003 (abstract only), Gaifman–Dimitracopoulos (not accessible) | see §9 |

---

## 0. The free equivalence (proved from cited facts)

Cited (Cook–Nguyen, *Logical Foundations of Proof Complexity*, from memory): for each class C in the list there is a theory VC ⊇ V⁰ with a universal conservative extension \overline{VC} whose function symbols are exactly the FC functions. \overline{VC} proves Σᴮ₀(L_FC) comprehension and induction. Every ∀Σᴮ₁ theorem of VC is witnessed by FC functions, provably in \overline{VC} (witnessing theorem). V¹ = V⁰ + Σᴮ₁-COMP, and V¹ is RSUV-isomorphic to S¹₂. Numbers here are strings read in binary; the arithmetic is the TC⁰ arithmetic (C ⊇ TC⁰).

**Theorem 0.** VC ⊢ MRDP ⟺ every Σᴮ₁ formula is VC-equivalent to an open \overline{VC} formula ("VC ⊢ NP = C"). In that case VC = V¹ = V^∞ (that is, S₂).

*Proof.* ⇒. Let φ be Σᴮ₁. MRDP gives p=q for φ and p′=q′ for ¬φ, so VC ⊢ ∀X∃Y (p=q ∨ p′=q′). The matrix is Σᴮ₀, so witnessing gives f ∈ FC with \overline{VC} ⊢ p(X,f(X))=q(X,f(X)) ∨ p′(X,f(X))=q′(X,f(X)). Then φ(X) ↔ p(X,f(X)) = q(X,f(X)). (←: Diophantine definition. →: otherwise the second disjunct holds, so ¬φ.) This is open in \overline{VC}.
⇐. Σᴮ₀(L_FC) comprehension then yields Σᴮ₁ comprehension, so V¹ ⊆ VC. So VC ⊇ S¹₂ (RSUV), every bounded formula is equivalent to a Σᴮ₁ one, and NP = coNP holds in VC. Consequences.md A1 (3⇒1, which holds for every T ⊇ S¹₂) gives MRDP. With all bounded formulas Δ(C), comprehension holds for all bounded formulas, so VC = V^∞. ∎

So the hope "each success gives T ⊢ MRDP ⟺ T ⊢ NP = its class" needs no lowering of Theorem A at all. Lowering matters for theories T that are not of the form VC, for the model-theoretic corollaries (§2), and for IE₁ (§4).

## 1. The bounded form of Theorem A in VTC⁰ (proved from cited facts)

**Cited.** (V1) VTC⁰ = V⁰ + counting. It has TC⁰ functions with Σᴮ₀(TC⁰) comprehension and induction, and iterated sums of polynomially many numbers with the usual laws (Cook–Nguyen). (V2) VTC⁰ proves IMUL: iterated products ∏_{i<m} x_i are total with their recursive definition, and so is integer division ⌊x/y⌋. *Opened:* the abstract and introduction of Jeřábek, arXiv 2011.03095. (V3) Consequently VTC⁰ proves the RSUV translation of induction for sharply bounded formulas (same abstract).

A number is *small* if it is ≤ |a| for some a (the number sort). Small numbers satisfy IΔ₀ + "2^m exists", so all elementary arithmetic of small numbers is available: prime factorisation, Bézout, counting and pigeonhole for sets of small numbers.

**Theorem 1_TC.** Every Σᴮ₀ formula φ (number and string variables; strings are binary numbers) has a guarded system G in the sense of Core.md §0, with (S) provable in VTC⁰. Existence (E) is witnessed by *TC⁰ functions* w⃗ = w(x⃗,V⃗,W⃗), provably in VTC⁰. Hence (as in Core.md Theorems 2, 3):
- **(bounded form)** for every strict Σᴮ₁ formula φ there are F and a #-term t with VTC⁰ ⊢ φ(x) ↔ ∃w⃗ ≤ t(x) F(x,w⃗) = 0;
- **(unbounded form)** if T ⊇ VTC⁰ has a guard D with (G1), (G2) of Core.md Theorem 3, then for every strict Σᴮ₁ φ, T ⊢ φ ↔ ∃y p=q.

*Proof.* Go through Core.md and replace each use of polynomial time and of Euclid. Everything not mentioned below goes through verbatim. The inductions of Core.md §8 are all on small lengths, for predicates that are now TC⁰.

**(a) Powers (§2).** Define u_j(C) = Σ_i (−1)^i C(j−1−i, i) C^{j−1−2i}, a TC⁰ function by (V2). Pascal's rule gives u_{j+2} = Cu_{j+1} − u_j: shift the index in the second sum and use C(j−i,i) + C(j−i,i−1) = C(j+1−i,i). The facts listed under §2 then follow by LIND as before. *Lemma 2.1 (Pell descent) is replaced by an index-by-size argument with no iteration:*

**Lemma 1.1.** Let C ≥ 4, s < t and s² + t² = Cst + 1. Then (s,t) = (u_j, u_{j+1}) for some j < |t|.

*Proof.* Put Q(x,y) = x² − Cxy + y². u_j is strictly increasing with u_{j+1} ≥ 3^j, so there is a largest j ≤ |t|+1 with u_j ≤ s (Σᴮ₀ maximisation). Write u = u_j, u′ = u_{j+1}, u″ = u_{j+2}, so u ≤ s < u′. Put p = su′ − tu and r = su″ − tu′. Expanding as a quadratic form in (s,t), using Q(u,u′) = 1 and u″ = Cu′ − u, gives Q(r,p) = Q(s,t) = 1. (The coefficients of s² and t² are Q(u′,u) = 1; the coefficient of st is −C. Checked by hand and by C++ on 6352 cases.)
*Claim:* if Q(s,t) = Q(u,u′) = 1, 0 < u ≤ s, t > s, u′ > u, then su′ ≥ tu. The other root of Q(s,·) is (s²−1)/t < s < t, so 2t > Cs; likewise 2u′ > Cu. If tu > su′, subtract the two identities (tu)² − C(su)(tu) + (su)² = u² and (su′)² − C(su)(su′) + (su)² = s² to get (tu − su′)(tu + su′ − Csu) = u² − s² ≤ 0. But both factors are > 0, a contradiction.
So p ≥ 0 (for u = 0, p = s ≥ 0). By the claim applied to (s,t) and (u′,u″), with s < u′, r ≤ 0. r = 0 is impossible: for s = 0 we get r = −u′ < 0; for s > 0 the same subtraction gives 0 = u′² − s² > 0. So r ≤ −1. Then 1 = r² + p² + C|r|p forces r = −1 and p = 0. From p = 0 and uu″ − u′² = −1: −u = ur = s(uu″ − u′²) = −s, so s = u. Likewise −u′ = u′r = −t, so t = u′. Finally t = u_{j+1} ≥ 2^j, so j < |t|. ∎

POW is now sound and complete as in Core.md Lemmas 2.2 and 2.3. The intended solution u_e(A) is a TC⁰ function of (g,e,V).

**(b) Divisibility without Euclid.** "Coprime" is used only through Bézout *witnesses*: a, b are *comaximal* if ua + vb = 1. What is needed:
- Comaximal pairs behave as in Core.md §1.2 items 1–3. Every use in Core.md involves either a witness given by the system or one of the next two.
- *Small against large:* if r is small and no prime q | r divides B, then gcd(r, B mod r) = 1 in small numbers, which gives a small Bézout relation, hence r^{-1} mod B. A product of a small-length family of small units mod B is a unit (iterated product, V2).
- *Hensel:* if ab ≡ 1 mod B, so ab = 1 − Bz, then b·Σ_{i<k}(Bz)^i inverts a mod B^k (TC⁰).
- *CRT* for small families of powers p^e of small primes: x = Σ_j x_j (Q/q_j)·inv_j mod Q, with inv_j from the two items above. Q/q_j is a unit mod p_j, as a product of units mod p_j.

**(c) Binomials of long T (§4.1).** Define c_j = ∏_{i<j}(T−i)/j! for j ≤ K small; the product and the division are TC⁰ (V2). *Integrality:* for each prime p ≤ j, v_p(j!) = Σ_e ⌊j/p^e⌋, and for each e at least ⌊j/p^e⌋ of the factors T−i are divisible by p^e (counting). So p^{v_p(j!)} divides the product. The prime powers are pairwise comaximal small numbers, so j! divides the product by (b). Then (j+1)c_{j+1} = (T−j)c_j holds outright. This is (B), and it gives (D) coefficientwise: (j+1)c_{j+1} + jc_j = Tc_j. Bounds 0 ≤ c_j ≤ T^j: if T < j a factor is 0. No binary recursion f_{2T} = f_T² is needed.

**(d) Padé sequences (§3).** Let cen(a,c,n) = Σ_i C(n,i)² a^{n−i} c^i, the middle coefficient of ((X+a)(X+c))^n (binomial theorem for small n, by LIND). Put P_n = n!·cen(a,a+b,n). Lemma 3.1's recurrence for P is proved as in Core.md: the polynomials h^n have explicit TC⁰ coefficients, and (h^{n+1})′ = (n+1)h′h^n holds coefficientwise. **S_n is defined by telescoping:**
 S_n = P_n · Σ_{m=1}^{n} 2((m−1)!)²β^{2m−1} / (P_m P_{m−1}),
a rational TC⁰ value with the common denominator ∏_m P_m. By construction P_nS_{n+1} − P_{n+1}S_n = 2(n!)²β^{2n+1} (Lemma 3.2(i)). *Recurrence:* let W_n be that determinant, so W_{n+1} = (n+1)²β²W_n. Then
 P_{n+1}S_{n+2} = W_{n+1} + P_{n+2}S_{n+1} = (n+1)²β²W_n + (2n+3)eP_{n+1}S_{n+1} − (n+1)²β²(W_n + P_{n+1}S_n),
so S_{n+2} = (2n+3)eS_{n+1} − (n+1)²β²S_n, as P_{n+1} > 0. With S_0 = 0 and S_1 = 2β, LIND shows that S_n is an integer. Lemma 3.2(ii), Lemmas 3.3 and 3.4 and CEN go through unchanged.
*Polynomial versions (§4.2).* For R a power of two above 2c_N, with c_n = (8(n+1)²)^n, let σ_n ∈ Z[X] be the polynomial of balanced base-R digits of S_n(1,R). By LIND, deg σ_n ≤ n, its coefficients are at most c_n in absolute value, and σ_{n+2} = (2n+3)(2+X)σ_{n+1} − (n+1)²X²σ_n. (The right side has coefficients ≤ c_{n+2} < R/2 and value S_{n+2}(1,R), and balanced digits are unique.) The same for P. Then Lemma 4.1 is the LIND of Core.md on coded polynomials, and σ_n(b) = S_n(1,b) for every b, because both satisfy (R).

**(e) Lemmas 4.2, 4.3, 5.1–5.3, FACT.** Truncated composition S(Z) in A_K: powers Z^i come from integer powers of Z(R) read in base R (Kronecker), with the recursion law by digit uniqueness. The chain rule and "composition is a homomorphism" hold by LIND on i and by reindexing finite sums. "P(B) is a unit mod B^k": o_N is a product of small numbers comaximal with B (Lemma 5.1, whose proof is about small numbers), then (b). L = N! is comaximal with B, and the witness for Coprime(L,B) is a TC⁰ product of inverses.

**(f) Structure of M (§6.1), new proof without gcds.** Assume (A). With U! x′ = ∏_{i<U}(T′−i) and M | Q | x′ we get M | ∏(T′−i) ≡ ±Π mod M, where Π = ∏_{i<U}(U+i), because T′ ≡ −U mod M. So **M | Π**, a product of U small numbers. For each prime p < 2U let e_p ≤ |M| be maximal with p^{e_p} | M. Put M₀ = ∏_{p<2U} p^{e_p}; then M₀ | M, by (b). Let M′ = M/M₀. No prime p < 2U divides M′, since otherwise p^{e_p+1} | M. So M′ is comaximal with every U+i, by (b). Downward LIND on j gives M′ | ∏_{j≤i<U}(U+i); at j = U, M′ = 1. For p ≤ U, p | U!, and M is comaximal with U!, so e_p = 0. For p ∈ (U,2U), p occurs exactly once among the factors U+i (as U+i < 2p), and the other factors are prime to p. So p² ∤ Π and e_p ≤ 1. Hence **M = ∏_{p∈𝒫} p** with 𝒫 ⊆ primes in (U,2U) and |𝒫| < U. This is also simpler than Core.md's proof. The consequence "agree mod p^e for all p ∈ 𝒫 ⇒ agree mod M^e" follows from (b).

**(g) §6.2–6.5.** Lemma 6.1: p divides at most one factor T−i, and the others are units mod p^{2k} by (b). Lemma 6.2: the error estimate is about small numbers, and Y* is a TC⁰ sum. Lemma 6.3: the carries are d_j = ⌊Σ_{i≤j} c_i2^i / 2^j⌋. Lemma 6.4 (Chebyshev): all numbers are strings of polynomial length; "C(2m,m) has no prime factor > 2m" is proved by the argument of (f). Lemma 6.5: CRT from (b). H = (P^{2U}−1)(Q+1)/2 mod Q (+Q if it is 0).

**(h) §7.** Induction on Σᴮ₀ formulas in negation normal form. Atomic formulas: equations between small terms, and X(t) ↔ ∃q,r: X = (2q+1)g + r, r < g, POW(2,t,g); likewise ¬X(t). For ∨ and bounded ∃ the witness function selects the true disjunct, or the least i; this is TC⁰, since the truth of Σᴮ₀ formulas is. For sharply bounded ∀ use Core.md §7.3: the sequence (w⃗_i)_{i<m} is the TC⁰ function i ↦ w(x⃗, i, …), so **no Σᴮ₁ replacement is needed**. That is the reason for the extra clause "witnessed by TC⁰ functions" in (E). The soundness proof of §7.3 uses only digits, SUB soundness and (S) for ψ. A strict Σᴮ₁ formula ∃Y≤t θ just adds Y as an unknown. Theorems 2 and 3 of Core.md follow word for word. ∎

**Corollary 1.2 (models; proved).** Let M, N ⊨ VTC⁰ (one-sorted, RSUV) and h: M → N a semiring homomorphism that preserves #. Then h preserves and reflects every TC⁰ predicate and commutes with all TC⁰ functions. (Both the predicate and its negation are bounded Diophantine with #-terms; apply this to graphs.) Without "# is preserved" it holds whenever # is Diophantine in VTC⁰ (§2).

## 2. What the unbounded form needs below S¹₂ (proved)

**Theorem 2.1.** Let T ⊇ VTC⁰ be bounded. The following are equivalent: (i) Theorem A holds in T (every strict Σᴮ₁ formula is Diophantine, unbounded ∃); (ii) the graph of # (equivalently of x ↦ x#x) is Diophantine in T; (iii) T has a guard D with (G1), (G2).
*Proof.* (i)⇒(ii): z = x#x is Σᴮ₀. (ii)⇒(iii): let D(V,W) say ∃U ≤ V: W = U#U, together with V ≥ κ. Then |W| = |U|² + 1 ≤ |V|² + 1 < V for V ≥ κ, which is (G1). Taking U = V gives |W| ≥ |y|(|V|+1) once |V| > |y|, which is (G2). D is existential polynomial by (ii) and F1 of Consequences.md. (iii)⇒(i): Theorem 1_TC. ∎

**Corollary 2.2.** For bounded T ⊇ VTC⁰: T ⊢ MRDP ⟺ T ⊢ NP = coNP (Π^B_1 ≡ strict Σᴮ₁) and T ⊢ "# is Diophantine". (⇒: Parikh as in Consequences.md Lemma 0, and # is a bounded graph. ⇐: Consequences.md A1 3⇒1 with Theorem 2.1 in place of Theorem A.) **So below S¹₂ the only obstruction to Theorem A is #.**

*Is # Diophantine in VTC⁰?* Open. Window.md's proof needs (1) iterating a halving map ||s|| times and (2) the lemma **(SQ)**: αβ = e², uα + vβ = 1 ⇒ α is a square. The root ⌊√α⌋ is TC⁰, but its correctness is the statement that Pic has no 2-torsion. I found no VTC⁰ proof. A pigeonhole proof exists: Dirichlet with 2⌊√α⌋+1 pigeons and ⌊√α⌋ holes yields λ with λ² ∈ {1,…,4} in the module Z√α + Z√β. So VTC⁰ + WPHP(TC⁰) proves (SQ). Not written out.

## 3. The guard in VNC² + Bézout (sketch)

BEZ: ∀a,b ∃g,u,v (g | a, g | b, g = ua − vb). In VNC² + BEZ, fractions have lowest forms and (SQ), (4th) of Window.md hold, with the roots given as gcds, equal to ⌊√·⌋.
- *Multiples NG, N ≤ |v|:* double-and-add on reduced pairs (MG, (M+1)G). Doubling 2(s,d,t) = (s⁴+2d⁴, 2sdt, ·) is automatically reduced: s⁴+2d⁴ is odd and prime to s, d and t, by Lemma 2 of Window.md. In MG + (M+1)G the cofactor g₊ divides a fixed constant, by Lemma 3's argument with s(G) = 3. So each stage is TC⁰, and there are log N stages: NC².
- *Descent:* carry a pair (S, S+G). Exactly one of them is 2X (ε = 1), and X = (u,v,m) comes from fourth roots. The next pair (X, X+G) is reduced, with denominator F_X/g, where F_X = 9u²+8v² and g² = (u²F_X² + 2v²n₊²)/(c·s(2X+G)), c ∈ {1,3}. That is one more square root. ||s|| stages of a TC⁰ map with geometrically shrinking sizes: NC².
- The bounds of Window.md §6 are then as before.
Not checked line by line; label **sketch**. BEZ is a true ∀∃ sentence, not known to be NC² (gcd ∈ NC is open).

## 4. Bounded existential induction (proved, given §1)

E₁ formulas: ∃y⃗ ≤ t⃗ θ with θ open. IE₁ is value induction for them, with parameters.

**Theorem 4.1.** VTC⁰ + IE₁ = T¹₂ (one-sorted, RSUV).
*Proof.* ⊇ is clear. ⊆: let χ(u) be strict Σᵇ₁, u ≤ a. Replace u by x′ = 2^{|a|+κ} + u. By Theorem 1_TC (bounded form) with a bound t depending on |x′| only, choose t to be a #-term in the length. Then χ(u) ↔ ∃w⃗ ≤ z F(x′,w⃗) = 0 with one parameter z for all u ≤ a. So IE₁ gives induction for strict Σᵇ₁, hence V¹ (V⁰ + Σᴮ₁-IND = V¹, cited), hence S¹₂, and value induction for Σᵇ₁ (in S¹₂ every Σᵇ₁ formula is strict). ∎ This sharpens Consequences.md D1 from S¹₂ + IE₁ to VTC⁰ + IE₁.

**Theorem 4.2.** Let T₀ = BASIC + IE₁(L₂), where E₁ formulas may use the terms of L₂ (|x|, ⌊x/2⌋, #). Let AND be the axiom ∀a,b ∃c ∀i<|a|+|b| (Bit(i,c) ↔ Bit(i,a) ∧ Bit(i,b)). Then **T₀ + AND = T¹₂**.

*Proof.* By Theorem 4.1 it suffices that T₀ + AND ⊢ VTC⁰.
(1) *Basics in T₀.* For y ≥ 2, y is a power of 2 iff y = 1#⌊y/2⌋ (BASIC: |1#z| = |z|+1, 1#(2z) = 2(1#z), 1#(2z+1) = 2(1#z), and equal lengths give equal #-values). So "y = 2^i" is open in L₂, and 2^i exists for i ≤ |a| by E₁ induction. Division with remainder exists by E₁ induction. Hence the block function blk_l^w(A) = ⌊A/2^{lw}⌋ mod 2^w and Bit are Δ (E₁ and U₁ at once). IE₁ ⊢ IU₁ (a−x trick), so induction for U₁ formulas and the least-number principle for E₁ are also available.
(2) *Arithmetic strings without AND.* Geometric sums G = Σ_{l<L} 2^{lw} exist as (2^{Lw}−1)/(2^w−1) (divisibility by E₁ induction), with blocks 1 (induction on L). Products of such closed forms and of the strings Σ_l l·2^{lw} (= w-blocks holding l in binary; closed form as in Core.md §7.3) give, for every polynomial τ(i⃗) in small variables, a number whose block at position ⟨i⃗⟩ (mixed radix, block width w₀ large) holds τ(i⃗). Block equality τ = τ′ is turned into an indicator at the lowest bit of each block by adding a mask of 2^{w₀−1} and using one AND (the carry trick). Each claim is an induction on the number of blocks, for a Δ formula.
(3) *Compression.* If Y has bits only at positions jw (j < L) and L + 2 < 2^w, then Z = Y mod (2^w − 2) has Bit(j,Z) = Bit(jw,Y). Proof: R_l := (Y mod 2^{lw}) mod (2^w−2) satisfies R_{l+1} = R_l + y_l2^l and R_l < 2^l, since 2^{lw} ≡ 2^l and 2^{l+1} < 2^w − 2. This is an induction on l for a Δ formula.
(4) *Comprehension.* By induction on Σᴮ₀ formulas φ(i⃗; X⃗): for every ordering of the variables and every radix tuple with m_r ≥ m_{r+1}⋯m_k + 2, there is a string whose bit at ⟨i⃗⟩ is φ(i⃗). Atomic formulas come from (2). X(i) is spread by multiplying X by a geometric sum and AND-ing with a diagonal mask, then replicated over dummy variables by multiplying by geometric sums; the radix condition makes the spreads disjoint. ¬ is 2^L − 1 − Z. ∧ is AND. For ∃i₁ < m₁ (lowest variable, its radix enlarged to ≥ m₂⋯m_k + 2, with the conjunct i₁ < m₁): mark non-zero blocks by the carry trick, then compress by (3).
(5) *Counting.* Spread X to Σ x_i 2^{iw} and multiply by Σ_{i<L} 2^{iw}. Block l is Σ_{i≤l} x_i, by induction on l (no carries, as the counts are < 2^w).
(1)–(5) give the RSUV translation of V⁰ + counting = VTC⁰. ∎

So **D2 (IE₁+Ω₁ = T¹₂?) is equivalent to: IE₁(L₂) proves that bitwise AND is total.** Here IE₁(L₂) is the L₂ version; Consequences.md's D2 used polynomial E₁ formulas with # only as a bound. This is the theory analogue of Pollett 2003, whose abstract says that bitwise ≤ is coNLOGTIME-complete and that D = NP follows once D contains such a predicate.
**Remark (why no shortcut):** any proof of AND in IE₁(L₂) puts NP inside E₁(L₂) in N, that is, a version of NP = D. So the infrastructure of Core.md must be rebuilt by E₁ induction. I checked that the Padé part can be (existence by E₁ induction on n; uniqueness by the algebra of Lemma 3.3, with no induction). Additivity of the Padé logarithm mod B^{2N+1} under value induction on T is the step I could not do. **Open.**

## 5. ROOM: a lower-bound certificate with no guard (proved)

**ROOM(V,W).** Unknowns s, t, A, s′:
 s < t, s² + t² = 4st + 1, V ≤ t, A = t + V + 10, s′ < W, s′² + W² = As′W + 1, s′ ≡ s and W ≡ t mod A − 4.

**Lemma 5.1.** IΔ₀ ⊢ ROOM(V,W) → W ≥ (A−1)^i ≥ V^i, where i is least with 4^i ≥ t. Hence W ≥ 2^{(|V|−1)²/2}.
*Proof.* Let Ψ(l) be: there are Pell pairs (a,b) at 4 and (a′,b′) at A, all ≤ W, with a ≡ a′, b ≡ b′ mod A−4, b·4^l ≥ t and b′·(A−1)^l ≤ W. This is a Δ₀ formula (exponentiation graph, Hájek–Pudlák V.3, cited). Ψ(0) holds with (s,t), (s′,W). Step, for l < i: b ≥ t/4^l > 1, so a ≥ 1. If (a′,b′) = (0,1), then a ≡ 0, b ≡ 1 mod A−4 with 0 ≤ a < b ≤ t < A−4, so b = 1, which is impossible. So a′ ≥ 1. Descend: (4a−b, a) and (Aa′−b′, a′). These are Pell pairs (b(4a−b) = a²−1 ≥ 0 and 4a−b < a; likewise at A). The congruences are preserved because A ≡ 4. a ≥ b/4 and b′ ≥ (A−1)a′ (from b′ = Aa′ − (Aa′−b′) with 0 ≤ Aa′−b′ < a′). So Ψ(l+1). Bounded induction gives Ψ(i), so W ≥ (A−1)^i. Finally A−1 ≥ V, and 4^i ≥ t ≥ V gives i ≥ (|V|−1)/2. ∎
*Existence:* t = u_{i+1}(4) with i least such that this is ≥ V, s = u_i(4), (s′,W) = (u_i(A), u_{i+1}(A)), using u_l(A) ≡ u_l(4) mod A−4. Then |W| ≤ |V|(|V|+4). *Checked:* C++ brute force for V ≤ 300 and all pairs in range: 1212 solutions, no violation.

Iteration: if |V₀| ≥ 64 and ROOM(V_l, V_{l+1}) for l < h, then |V_h| ≥ |V₀|^{(3/2)^h}, since (L−1)²/2 ≥ L^{3/2} for L ≥ 64. Existence needs only 2^{(|V₀|+c)^{2^h}}.

The point: lower bounds on a Pell index transfer from base 4 to base A by a congruence (a small index cannot be congruent to a large one). Upper bounds cannot be obtained this way. That is why Theorem A still needs the elliptic guard, while room certificates do not.

## 6. IΔ₀ and MRDP on a log-power cut (proved, from Theorem A)

**Lemma 6.0 (cut).** If IΔ₀+Ω₁ ⊢ ∀x θ(x), θ Δ₀, then for some k, IΔ₀ ⊢ ∀x (2^{|x|^k} exists → θ(x)).
*Proof.* Otherwise, by compactness, there is M ⊨ IΔ₀ with a ∈ M such that 2^{|a|^k} exists for all standard k and ¬θ(a). J = {b : b ≤ 2^{|a|^k} for some k} is an initial segment closed under +, ·, and x ↦ x^{|x|} (b ≤ 2^L, L = |a|^k gives b^{|b|} ≤ 2^{L(L+1)} ≤ 2^{|a|^{2k+1}}). So J ⊨ IΔ₀+Ω₁ and ¬θ(a) holds in J, a contradiction. ∎

**Theorem 6.1.** Let φ(x) be Δ₀ and S₂-equivalent to a Σᵇ₁ formula (e.g. every E₁ formula, every Δ₀ definition of an NP set that S₂ proves NP). Then there are k and p, q with
- IΔ₀ ⊢ ∀x [∃y p(x,y) = q(x,y) → φ(x)] (y unbounded), and
- IΔ₀ ⊢ ∀x [2^{|x|^k} exists ∧ φ(x) → ∃y p = q].
*Proof.* Theorem A gives S₂ ⊢ φ(x) ↔ ∃y P(x,y) = Q(x,y). By Lemma 6.0 (in the variable Z), some k₀ has IΔ₀ ⊢ 2^{|Z|^{k₀}} exists ∧ x,y ≤ Z ∧ P = Q → φ(x). The system ∃y,Z: x ≤ Z, y ≤ Z, P(x,y) = Q(x,y), ROOM(V_l,V_{l+1}) for l < h with V₀ = Z + 2^{64}, and (3/2)^h > k₀, certifies 2^{|Z|^{k₀}} by Lemma 5.1. So it is sound in IΔ₀ for all solutions. Existence: if 2^{|a|^k} exists for all k and φ(a), then J (as in 6.0) ⊨ S₂, so the system has a solution in J. Compactness gives one k. ∎

**Corollaries (proved).**
1. *Small numbers.* For each Δ₀ φ there are k, p, q with IΔ₀ ⊢ ∃y p = q → φ(x) and IΔ₀ ⊢ 2^{x^k} exists ∧ φ(x) → ∃y p = q. (Apply 6.1 to "z = 2^x ∧ φ(x)", which is Σᵇ₁ in S₂ by the Consequences.md C1 argument, and quantify z.) Chen–Müller–Yokoyama (arXiv 2211.06121, Def. 5.3 and Thm 5.4, *opened*) need k = 1: then NE ⊄ LINH. Our k grows with φ, which gives no separation. **The gap is exactly k = 1 versus k = k(φ).** Gaifman–Dimitracopoulos give room for a tower of fixed height. This lowers it to 2^{x^k}.
2. *Reduction.* S₂ ⊢ MRDP ⟺ for every Δ₀ φ there are k, p, q as in 6.1 ("IΔ₀ proves MRDP with log-power room"). (⇐: S₂ proves all the room.) The same holds for IΔ₀ + "x^{log log x} is total", which proves no more room of this kind. So the second 1982 question differs from the first exactly by whether room of size 2^{|x|^{k}} can be dispensed with.
3. *Absoluteness.* Let h: M → N be a semiring embedding of models of IΔ₀, and a ∈ M with 2^{|a|^k} ∈ M for all k. Then M and N agree at a on every polynomial-time predicate. If 2^{a^k} ∈ M for all k, they agree at a on every Δ₀ formula. (Apply Theorem 6.1 to φ and ¬φ: a solution in M is a solution in N, and soundness holds in N for all solutions.) Unconditional, and with no # in the theory.

## 7. Quasi-linear witnesses (proved / observation)

**Proposition 7.1.** For every h ≥ 1 there is a Diophantine definition of {(e,y): y = 2^e}, sound for all solutions in N (and in S¹₂), whose intended solution has O(n^{1+1/h}) bits, n = |y|.
*Proof.* Write e = Σ_{r<h} e_r m^r with m arbitrary and 0 ≤ e_r. Conditions: g₀ = 2, POW(g_r, m, g_{r+1}), POW(g_r, e_r, y_r), y = ∏ y_r. Soundness needs no relation between m and e: y = ∏ g_r^{e_r} = 2^{Σ e_r m^r}. Cost: POW(g,e′,·) has t ≈ A^{e′}, |A| ≈ |y| + |V| + e′, so with exponents ≤ m = ⌈e^{1/h}⌉ every unknown has O(m(n+|V|)) bits. Take Window.md's guard with |V| ≈ n^{(1+1/h)/2}; its |W| ≥ |V|²/32 meets the requirement m(n+|V|), and its unknowns have O(|W|) bits. ∎
*Observation:* with a fixed number of POW calls, some exponent is ≥ e^{1/h} while a value has n bits, and t ≥ A^{e′} costs ≥ e′·n. So fixed systems built from POW cannot go below n^{1+1/h}. A quasi-linear Diophantine definition of 2^e, needed for IΔ₀ + x^{log log x} by the route of the Corollary, is not available by these means. I do not know whether one exists (cited from memory: E₁-definability of the graph of exponentiation with linear-size witnesses is open). The rows of SUB also cost ≥ n² bits for n-bit words (C(T,U) with U ≥ n and |T| ≥ n). **So the wall for (c) is already at y = 2^e.**
*"One bounded quantifier, assuming NLIN = coNLIN":* not achieved. Turning NLIN into E₁ with O(n)-bit witnesses is exactly the missing step.

## 8. Checks

- §0 could look circular. It is not: ⇐ uses Theorem A only after VC ⊇ V¹ is established.
- §1(d): S defined by telescoping is a rational number. Integrality comes only from (R) plus LIND, and (R) was derived algebraically from the determinant with P_{n+1} ≠ 0. Correct for a, b ≥ 1 (P > 0).
- §1(f), degenerate case T′ < U: then x′ = 0 and ∏(T′−i) = 0, so M | ∏(T′−i) holds trivially. M | Π is still correct, because the congruence ∏(T′−i) ≡ ±Π mod M (from T′ ≡ −U) does not depend on the size of the factors. So M | Π in all cases.
- Theorem 6.1 does **not** say that IΔ₀ proves MRDP for NP sets. The existence half needs room. Without room, IΔ₀ ⊢ MRDP is equivalent to IΔ₀ ⊢ Δ₀ = E₁ (linear-size witnesses), and nothing here touches that.
- Theorem 4.2: AND is a symbol-free ∀∃ axiom, but E₁ induction is *not* given for formulas mentioning AND. Only arithmetic E₁(L₂) induction and existence of AND-values are used. Correct as stated.

## 9. Literature (what is already there)

- **Kaye, *Diophantine induction*, APAL 46 (1990).** zbMATH review read in full; paper not accessible (the publisher page is behind a bot check). IE₁⁻ (parameter-free) plus an ∀∃ axiom E of exponential growth proves Matiyasevich's theorem; "IΔ₀ ⊢ MRDP?" stated as unsolved. Nothing below exponential growth. No overlap with Theorems 1, 4.2 or 6.1.
- **Kołodziejczyk, APAL 162 (2011).** zbMATH review read in full. T⁰₂ + LeastBit does not prove Matiyasevich's theorem: in some model the primes are bounded, so no Σᵇ₁ formula defines primality. T⁰₂ does not prove that √2 is irrational. Consistent with §1: VTC⁰ proves much more (division, iterated products). Note that T⁰₂ fails irrationality of √2 while VTC⁰ proves "rational square roots are integers" (by the expansion of (√α − a)^n y with |√α − a| ≤ 1/2; my argument, not in the paper).
- **D'Aquino, *Pell equations and exponentiation in fragments of arithmetic* (1996).** zbMATH review read. Over IE₁, "every Pell equation has a nontrivial solution" ⟺ exp. The graph of exponentiation is existentially bounded in the language with #(x,y) = x^{|y|}, with the recursion laws provable. Overlaps with §4(1) (powers of two are open in L₂); our §5 ROOM is a different use of Pell (transfer of index lower bounds).
- **Pollett, *On the bounded version of Hilbert's tenth problem*, AML 42 (2003).** Abstract only (Springer page via search; no open copy found). I5E₁ ⊬ "D = NP", hence ⊬ MRDP; bitwise ≤ and equality are coNLOGTIME-complete. Our Theorem 4.2 is the theory counterpart of the second point. Not a duplicate as far as the abstract shows.
- **Gaifman–Dimitracopoulos 1982** (Monographie de l'Enseignement Math. 30). Not accessible online. Known through CMY's summary (opened): IΔ₀ + exp ⊢ MRDP; questions about x^{log x} and x^{log log x}.
- **Chen–Müller–Yokoyama, arXiv 2211.06121** (opened §§1, 5): small MRDP (k = 1) in a true c.e. Π₁ theory ⇒ NE ⊄ LINH. Compared in §6, Corollary 1.

---

## Open
- Is # Diophantine in VTC⁰ (VNC¹, VL)? Equivalently (SQ) plus the log-iterated descent. VNC² + Bézout: sketch only (§3).
- IE₁(L₂) ⊢ AND? (equivalent to D2).
- IΔ₀ with k = 1 (CMY), and MRDP in IΔ₀ without room.
