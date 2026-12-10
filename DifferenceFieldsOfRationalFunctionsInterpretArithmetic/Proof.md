# Difference fields of rational functions interpret arithmetic: proofs

Status: informal, not independently audited.

**Conventions.**
- K is a field of characteristic 0, and K̄ is its algebraic closure.
- The language is that of difference rings: +, ×, σ, 0, 1. pe means positive-existential.
- Invertibility is pe: "z invertible" abbreviates ∃z′ zz′ = 1.
- For a difference field (F, σ), the constants are F^σ = {c : σc = c}, and the operator Δ = σ − 1 acts on F.
- "f is summable" means f ∈ ΔF.

## 0. Constants

**Lemma 0.** For σ_q (q not a root of unity) and for the shift, the constant field of K(t) is K. The same holds for K̄(t) with constant field K̄.

*Proof.* Let f ∈ K̄(t) be nonconstant with σf = f. Its zeros and poles in K̄^× form a finite set stable under z ↦ z/q (for σ_q) or z ↦ z − 1 (for the shift). These maps have infinite orbits on K̄^×, respectively on K̄, because q has infinite order and the characteristic is 0. So the set is empty.
- For σ_q, f = c·t^m. Then q^m = 1 forces m = 0.
- For the shift, f has no zeros or poles in K̄, so it is constant.

## 1. The q-dilation case

Fix q ∈ K^× of infinite order and write σ = σ_q, σf(t) = f(qt). An orbit means a set b·q^Z with b ∈ K̄^×. Each orbit is infinite.

**Lemma 1 (pole parity).** For every g ∈ K̄(t) and every orbit O, the function σg − g has either no pole in O or at least two poles in O.

*Proof.* The poles of σg are P_g/q, where P_g is the pole set of g. Write P_g ∩ O = {b·q^e : e ∈ E}, where E is finite. If E = ∅, then σg − g is regular on O. Otherwise let e₋ = min E and e₊ = max E.
- The point b·q^{e₋−1} is a pole of σg, because q·b·q^{e₋−1} ∈ P_g. It is not a pole of g, because e₋ − 1 ∉ E. So it is a pole of σg − g.
- The point b·q^{e₊} is a pole of g. It is not a pole of σg, because e₊ + 1 ∉ E. So it is a pole of σg − g.

These two points are distinct, since e₋ − 1 < e₊. ∎

**Lemma 2 (constant term is the cokernel on Laurent polynomials).** Let f ∈ K̄[t, t⁻¹] and c ∈ K̄. Then f − c is summable in K̄(t) iff c = CT(f), the coefficient of t⁰.

*Proof.* (⇐) Take g = Σ_{i≠0} a_i (qⁱ − 1)⁻¹ tⁱ. Then σg − g = f − CT(f).

(⇒) Suppose f − c = σg − g. The left side has no poles in K̄^×. By Lemma 1, g has no poles in any orbit, so g is a Laurent polynomial. Then CT(σg − g) = 0, hence c = CT(f). ∎

**Lemma 3 (the family).** For an integer m ≠ 0 and an indeterminate X, put Y_m = (1 − X^m)/(1 − X) ∈ Z[X, X⁻¹] and F_m = X^{1−m} Y_m². Then the coefficient of X⁰ in F_m is |m|.

*Proof.*
- For m > 0: Y_m = Σ_{i=0}^{m−1} Xⁱ. The coefficient of X⁰ in X^{1−m}Y_m² is the coefficient of X^{m−1} in Y_m². This counts the pairs (i, j) with 0 ≤ i, j ≤ m − 1 and i + j = m − 1, so it equals m.
- For m = −n < 0: 1 − X^{−n} = −X^{−n}(1 − Xⁿ), so Y_m = −X^{−n}Y_n. Then F_m = X^{1+n}·X^{−2n}Y_n² = X^{1−n}Y_n² = F_n, and its coefficient of X⁰ is n. ∎

**Theorem A.** Let Φ(c) be the formula

 σc = c ∧ ∃x, μ, u, λ, y, g [σx = μx ∧ σμ = μ ∧ (σx − x invertible) ∧ σu = λu ∧ σλ = λ ∧ (u invertible) ∧ y(1 − x) = 1 − u ∧ x·y²·u⁻¹ − c = σg − g].

(u⁻¹ is the witness u′ of invertibility.) Then {c ∈ K(t) : Φ(c)} = N.

*Proof.* **(⊇)** Let c = m ∈ N.
- If m = 0, take x = t, u = 1, y = 0 and g = 0.
- If m ≥ 1, take x = t, μ = q, u = t^m, λ = q^m, y = Y_m(t) and f = F_m(t).
- By Lemma 2 there is g ∈ K(t) with f − m = σg − g. The construction in Lemma 2 has coefficients in K.

**(⊆)** Let c, x, μ, u, λ, y, g witness Φ. Work in K̄(t).

*Step 1: the shape of x.* By Lemma 0, μ and λ lie in K. From σx = μx with x ≠ 0, the zeros and poles of x in K̄^× form a finite set stable under division by q. So the set is empty, and x = a·t^k with a ∈ K^×. Then σx − x = a(q^k − 1)t^k ≠ 0 forces k ≠ 0. In the same way u = b·tⁿ with b ∈ K^×.

*Step 2: the shape of y.* We have y = (1 − b tⁿ)/(1 − a t^k). The roots of 1 − a t^k in K̄^× are r·ζ^j, j = 1, …, |k|, where ζ is a primitive |k|-th root of unity.

*Case 1: (1 − a t^k) divides (1 − b tⁿ) in K̄[t, t⁻¹].* Then b(rζ^j)ⁿ = 1 for all j, so ζⁿ = 1. Hence n = mk for some integer m, and b = a^m because (r^k)^{-1} = a. So u = x^m, y = Y_m(x) and f := x y² u⁻¹ = F_m(x).
- f is a Laurent polynomial in x, hence in t.
- Since x^j = a^j t^{kj} with k ≠ 0, the coefficient of t⁰ in f equals the coefficient of X⁰ in F_m.
- By Lemmas 2 and 3, c = |m| ∈ N for m ≠ 0. For m = 0 we get y = 0, so c = 0.

*Case 2: otherwise.* Then y has a pole at some root ρ = rζ^j of 1 − a t^k.
- The poles of f = x y² u⁻¹ in K̄^× lie among the |k| roots rζ^i, and ρ is one of them.
- Two of these roots lie in the same orbit only if q^s = ζ^{i−i′} for some s ≠ 0. That is impossible, since q is not a root of unity.
- So the orbit of ρ contains exactly one pole of f − c.
- By Lemma 1, f − c is not summable, which contradicts the last conjunct of Φ. ∎

**Corollary A.** (K(t), σ_q) pe-interprets (Z, +, ×) without parameters: take N ⊆ K with K's addition and multiplication, then Z as differences. So Th_∃+(K(t), σ_q) is Σ⁰₁-hard by the Matiyasevich–Robinson–Davis–Putnam theorem. If K is a computable field, the theory is c.e., by searching for rational-function witnesses and checking identities. So it is then Σ⁰₁-complete.

## 1′. Laurent series and convergent Laurent series (added 2026-12-10)

Let F be K((t)), or F = C({t}) (convergent Laurent series at 0) with K = C and |q| ≠ 1. Let σ_q act by t ↦ qt. Lemma 1 is no longer available. In C({t}), Σ_{e≥0} φ(qᵉt) can telescope a single pole away. We replace the single-pole normalisation by a **ratio of two constant terms**.

**Lemma 2′.** For f ∈ F and c ∈ K: f − c ∈ ΔF iff c = CT(f). The constants of F are K, and {u ≠ 0 : σu/u ∈ K} = K^×·t^Z.

*Proof.* Write g = Σ g_i tⁱ. Then Δg = Σ (qⁱ − 1)g_i tⁱ, so the image of Δ is exactly the set of series with CT = 0. The preimage g_i = a_i/(qⁱ − 1) is formal in K((t)). In C({t}) with |q| ≠ 1 it converges wherever f converges, because inf_{i≠0} |qⁱ − 1| > 0. For the last two claims, σu = λu forces q^i u_i = λ u_i for every i, so u has a single term. ∎

**Theorem A′.** Let Φ′(e) be the formula

 σe = e ∧ ∃ x, μ, w, h, u, λ, y, c, c′, g, g′ [ σx = μx ∧ σμ = μ ∧ (σx − x invertible) ∧ w(1 − x) = 1 ∧ w − 1 = σh − h ∧ σu = λu ∧ σλ = λ ∧ (u invertible) ∧ y(1 − x) = 1 − u ∧ σc = c ∧ σc′ = c′ ∧ x u⁻¹ y² − c = σg − g ∧ x u⁻¹ y − c′ = σg′ − g′ ∧ (c′ invertible) ∧ e c′ = c ].

Then {e : F ⊨ Φ′(e)} = {1, 2, 3, …}, with no parameters. Hence (F, σ_q) pe-interprets (Z, +, ×), and its pe theory is Σ⁰₁-hard.

*Proof.* As before, x = a t^k with a ∈ K^×, k ≠ 0, and u = b tⁿ with b ∈ K^×.

*The condition on w forces k > 0.*
- If k > 0, then w = 1/(1 − x) = Σ_{i≥0} xⁱ, so CT(w) = 1.
- If k < 0, then w = −Σ_{i≥1} x^{−i}, so CT(w) = 0.

By Lemma 2′, w − 1 ∈ ΔF iff CT(w) = 1 iff k > 0.

*The two constant terms.* Put S = Σ_{i≥0} xⁱ, so y = (1 − u)S.
- f′ := x u⁻¹ y = b⁻¹ t⁻ⁿ Σ_{i≥1} xⁱ − Σ_{i≥1} xⁱ. Since xⁱ = aⁱ t^{ki} with k > 0, the second sum has no t⁰ term. The first has one exactly when n = k·i₀ for some i₀ ≥ 1, and then c′ = CT(f′) = a^{i₀}/b. Otherwise c′ = 0, which the formula excludes.
- f := x u⁻¹ y² = u⁻¹ xS² − 2xS² + u xS², where xS² = Σ_{j≥1} j xʲ. When n = k i₀ with i₀ ≥ 1: the first summand contributes i₀ a^{i₀}/b, the second contributes nothing, and the third would need kj + n = 0 with j ≥ 1, which is impossible since n > 0.
- So c = i₀ a^{i₀}/b, and by Lemma 2′ the formula forces e = c/c′ = i₀ ∈ {1, 2, …}.

Conversely, for m ≥ 1 take x = t, u = t^m and w = Σ tⁱ. Then c = m and c′ = 1. ∎

**Remarks.**
1. Φ′ does not work in K(t). There, w − 1 = x/(1 − x) has a single pole on its orbit, so by Lemma 1 it is never summable, and Φ′ defines the empty set. The two settings need different normalisations: pole parity in K(t), and a ratio of constant terms in K((t)).
2. The Ax–Kochen–Ershov theorems for valued fields with a valuation-preserving automorphism (Bélair–Macintyre–Scanlon; Azgin–van den Dries) assume a residue difference field with a strong closure property, such as linear difference closedness. Here σ_q induces the identity on the residue field K, so those theorems do not apply, and Theorem A′ shows that this degenerate residue case is genuinely undecidable.
3. For |q| = 1 with q not a root of unity, C({t}) has small divisors. Lemma 2′ can fail for convergent series when q is Liouville, so this case is left open.

## 2. The shift case

Let σ be t ↦ t + 1 on K(t). An orbit is now a set b + Z with b ∈ K̄. Each orbit is infinite because the characteristic is 0.

**Lemma 4 (orbit residue sums).** For every g ∈ K̄(t) and every orbit O, the residues of σg − g at the points of O sum to 0.

*Proof.* Residues are taken with respect to the uniformiser t − z. We have res_z g(t + 1) = res_{z+1} g(t). Both g and σg have finitely many poles in O, so the two finite sums over O coincide. ∎

**Theorem B.** Let Ψ(a) be the formula

 σa = a ∧ ∃x, w, w′, h [σx = x + 1 ∧ w(x + a) = 1 ∧ w′x = 1 ∧ σh − h = w − w′].

Then {a : Ψ(a)} = Z.

*Proof.* If σx = x + 1, then x − t is constant, so x = t + e with e ∈ K. Then w − w′ = 1/(t + e + a) − 1/(t + e).
- **a = n ≥ 0.** Put φ = 1/(t + e). Then φ(t + n) − φ(t) = σh − h with h = Σ_{i=0}^{n−1} φ(t + i). For n = 0 take h = 0.
- **a = −n < 0.** Use h = −Σ_{i=1}^{n} φ(t − i).
- **a ∉ Z.** The two simple poles −e − a and −e have residues +1 and −1 and lie in different orbits. Each orbit has a nonzero residue sum, which contradicts Lemma 4.

This uses residues ±1 ≠ 0, which holds in characteristic 0. ∎

**Corollary B.** As Corollary A: (K(t), t ↦ t + 1) pe-interprets (Z, +, ×) without parameters, and its pe theory is Σ⁰₁-hard (Σ⁰₁-complete for computable K).

## 2′. Prior art for the shift case, and a second (multiplicative) proof (added 2026-12-10)

**Prior art.** The undecidability in Corollary B is essentially contained in S. A. Abramov, *On an undecidable problem related to difference equations with parameters*, Programming and Computer Software 36:2 (2010). By its abstract, no algorithm decides, for a linear difference equation (shift operator) whose polynomial coefficients depend on parameters, whether some numerical values of the parameters give a polynomial solution, or a rational solution. Such a question is a positive-existential sentence of (K(t), σ): existentially quantify the parameters as constants (σc = c), the unknown y with y·z = 1, and x with σx = x + 1. The answer does not change under the difference-field automorphism t ↦ t + e, so naming t is unnecessary. Abramov's result therefore gives Σ⁰₁-hardness of Th_∃+(K(t), t ↦ t + 1). We have only the abstract, not the full text. Abramov and Petkovšek (CASC 2012, LNCS 7442; Section 5, opened) report that in the ordinary q-difference case certain of these parameter problems are decidable, while the differential and difference analogues are not. They cite Abramov, ISSAC 2010, which we have not opened.

**Second proof of Theorem B, through the multiplicative read-out.** Let

 Ψ_×(a) :≡ σa = a ∧ ∃x, u, v [σx = x + 1 ∧ u·v = 1 ∧ x·σu = (x + a)·u].

*Claim.* {a : Ψ_×(a)} = Z.

*Proof.* Write x = t + e. If a = n ≥ 1, put u = x(x + 1)⋯(x + n − 1). Then σu = (x + 1)⋯(x + n) = u·(x + n)/x. If a = 0, put u = 1. If a = −n < 0, put u = 1/((x − 1)(x − 2)⋯(x − n)). Then σu = u·(x − n)/x.

Conversely, let D = div(u), restricted to the finite points of K̄. Then div(σu) is D translated by −1, and the equation gives div(σu) − div(u) = [−e − a] − [−e]. On every Z-orbit, the left side has total degree 0. So −e − a and −e lie in one orbit, and a ∈ Z. ∎

For the shift, therefore, the multiplicative read-out {σu/u} also produces Z, and Theorem B is not special to the additive cokernel. This is the hypergeometric (Gosper–Abramov) mechanism, and it is a linear equation with one parameter, of exactly Abramov's type. For σ_q the same argument gives σu/u = (x − a)/(x − 1) ⇔ a ∈ q^Z, a set whose induced structure is decidable (Section 3). This matches the reported decidability of linear parameter problems in the ordinary q-case. For σ_q, the additive cokernel used in Theorem A, which needs the nonlinear normalisation of Lemmas 1–3, is the only read-out we know.

**Other literature checked.**
- Karr (J. ACM 1981) and Schneider's ΠΣ-field algorithms decide whether a given f is summable. Theorem C uses this summability problem, but with existentially quantified nonlinear families, which is where decidability is lost.
- Difference Galois theory (van der Put–Singer 1997; Hardouin–Singer 2008) concerns linear systems and contains no existential-theory results that we found.
- Pogudin–Scanlon–Wibmer (1909.03239) prove consistency of difference equations undecidable over real-valued sequences and for actions of Z², N² and the free monoid, but not for rational functions.
- Eggink (2410.03485) treats noncommutative twisted and differential operator rings.
- No source we found states Theorem A, Theorem A′ or the cokernel formulation.

## 3. The mechanism and the boundary

**Theorem C (cokernel read-out; general form).** Let (F, σ) be a difference field with constant field C of characteristic 0, and suppose:
- (i) a pe-definable family of pairs (f, P), with P ranging over a pe-definable set;
- (ii) a pe-definable normalisation under which f lies in a pe-definable C-subspace W ⊆ F;
- (iii) a C-linear functional ℓ : W → C with W ∩ ΔF = ker ℓ ∩ W, such that every non-normalised f satisfies (f + C) ∩ ΔF = ∅.

Then {c ∈ C : ∃ f in the family with f − c ∈ ΔF} = ℓ(normalised family) is pe-definable. If this set is N or Z, then (F, σ) pe-interprets arithmetic on its constants.

*Proof.* This is immediate from the definitions. The content lies in verifying (i)–(iii), which Lemmas 1–3 do for σ_q (W = Laurent polynomials, ℓ = CT) and Lemma 4 does for the shift (ℓ = residue sum along one orbit). ∎

**Boundary (ACFA).** In every model of ACFA, Δ is surjective. Apply the ACFA axiom to V = A¹ and the irreducible curve W = {(x, y) : y = x + f} ⊆ V × V^σ, which projects dominantly to both factors. It gives a with σa = a + f. So the cokernel is 0 and Theorem C has nothing to read. This matches the decidability of ACFA (Chatzidakis–Hrushovski), just as residue group = all constants matches the decidability of DCF₀.

**Why the residue group alone is not enough.** In (K(t), σ_q), the multiplicative residue group {σu/u : u ≠ 0} ∩ K^× = q^Z. On the constants it induces (K, +, ×, q^Z), which is decidable for K = R (van den Dries 1985) and for K = C, where q^Z has the Mann property (van den Dries–Günaydın). So the residue-group criterion of 4c35228 alone predicts no creation. Theorem A shows that creation occurs anyway, through the additive cokernel. Any criterion for difference fields must therefore include both read-outs.

## 4. Remarks on the open cases

- **Mahler, σ(t) = t^p.** On Laurent polynomials, Δ(t^j) = t^{pj} − t^j. The cokernel is spanned by CT and by one functional for each class {i·p^k : k ≥ 0}, p ∤ i. The family F_m has nonzero class sums, for example on the class of 1 when m ≥ 2, so no constant makes F_m − c summable. A different family is needed.
- **K((t)) with σ_q.** Settled in §1′ (Theorem A′): the normalisation is replaced by the ratio of two constant terms.
- **Meromorphic functions on C^×, |q| ≠ 1.** Here the constants are the q-periodic meromorphic functions, i.e. the function field of the Tate curve C^×/q^Z, and single poles are summable. The structure is richer and is left open.
