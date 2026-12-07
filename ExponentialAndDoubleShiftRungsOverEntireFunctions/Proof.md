# Proofs

## 0. Setting and tools

O = O(C) is the ring of entire functions of one variable z, base language L = {0, 1, +, ·, z} with integer coefficients; named algebraic numbers are allowed where stated. For an extra symbol X we ask whether the existential theory of (O, L ∪ {X}) is decidable (Hilbert's tenth problem for O with X). Whether plain O(C) is decidable is open.

We use the following Diophantine sets of plain (O, L) (proved in the earlier package OperatorLadderOverEntireFunctions, Lemma 1.1; all are elementary):

- (D1) the constants K = C (Picard: c and c − 1 units ⇒ c constant);
- (D2) f ≠ 0;
- (D3) the value relation f(c) = r for constants c, r: (z − c) divides f − r;
- (D4) the derivative relation f'(c) = r: f − f(c) = (z − c)q and q(c) = r.

**Theorem 0.1 (Laczkovich 2003).** The existential theory of the complex exponential field (C, 0, 1, +, ·, exp) is undecidable; in fact Z is existentially definable in it.

Reference: M. Laczkovich, *The removal of π from some undecidable problems involving elementary functions*, Proc. Amer. Math. Soc. 131 (2003), 2235–2240. The abstract states undecidability of the existential theory of the exponential field C; the existential definability of Z is attributed to this paper by J. Kirby, *The rational field is not universally definable in pseudo-exponentiation* (arXiv 1407.1068), introduction. We use only the first statement and did not read the full text of Laczkovich's paper.

**Lemma 0.2 (transfer).** Let X be an expansion of (O, L) in which the graph Γ = {(x, r) ∈ C² : r = e^x} is Diophantine (as a set of pairs of constants). Then the existential theory of X is undecidable.

*Proof.* Given an existential sentence ψ of (C, +, ·, exp), unnest it so that every occurrence of exp is an atomic statement r = exp(x) with variables x, r. Replace every quantifier ∃x by ∃x (x ∈ K ∧ …) using (D1), and each statement r = exp(x) by the Diophantine definition of Γ. The result is an existential sentence of X, true in X iff ψ is true in C_exp, because the constants of O form a copy of C. A decision procedure for X would decide Th_∃(C_exp), contradicting Theorem 0.1. ∎

## 1. Named exponential functions

**Theorem 1.1.** Each of the following named entire functions makes the existential theory of O undecidable:
(a) E = e^z;
(b) e^{h(z)} for any nonconstant polynomial h with algebraic coefficients (the coefficients named);
(c) sin z;
(d) e^{az} for algebraic a ≠ 0 (a special case of (b)).

*Proof.* (a) For constants x, r: r = e^x iff (z − x) | (E − r), by (D3). So Γ is Diophantine; apply Lemma 0.2.

(b) Let F = e^{h}. For constants c, r: (z − c) | (F − r) iff r = e^{h(c)}. Since h : C → C is surjective, Γ = {(h(c), r) : c, r ∈ K, (z − c) | (F − r)}, which is Diophantine (h(c) is a polynomial in c with named coefficients).

(c) Let S = sin z and put σ(c) = s iff (z − c) | (S − s) (that is, s = sin c). The number i is Diophantine up to sign: t² = −1. For either choice t ∈ {i, −i} and every constant c,
 e^{tc} = cos c + t sin c, and cos c = 1 − 2 sin²(c/2)
(for t = −i: cos c − i sin c = e^{−ic}; the half-angle formula holds for all complex c). Hence
 Γ = {(x, r) : ∃t, c, s₁, s₂ ∈ K (t² = −1 ∧ x = tc ∧ σ(c) = s₁ ∧ σ(c/2) = s₂ ∧ r = 1 − 2s₂² + t s₁)}.
(Here c/2 is the constant c₂ with 2c₂ = c.) Every pair (x, e^x) is obtained with t = i, c = −ix. Apply Lemma 0.2. ∎

**Remark 1.2 (what this replaces).** The earlier package OperatorLadderOverEntireFunctions (Remark 3.7) noted that e^z gives the set 2πiZ = {c : (z − c) | (E − 1)} and left open whether a generator ±2πi is existentially definable. Theorem 1.1 bypasses that question: whatever Laczkovich's formula is, it is an existential formula over the exponential field, and the whole exponential field on constants is Diophantine in (O, z, e^z). We did not try to extract an explicit existential definition of ±2πi.

**Remark 1.3 (cos z).** With cos z named one gets the relation {(c, t) : t² − 2cos(c)t + 1 = 0}, i.e. t ∈ {e^{ic}, e^{−ic}}, but not the exponential itself; whether Laczkovich's argument survives this two-valuedness was not checked. Open.

**Proposition 1.4 (Borel computation, recorded for later use).** In (O, z, E), E = e^z,
 {u : u is a unit ∧ ∃v (v is a unit ∧ u − 1 = (E − 1)v)} = {E, E^{−1}}.

*Proof.* E and E^{−1} qualify (v = 1, resp. v = −E^{−1}). Conversely write u = e^g, v = e^k. Then e^g + e^k − e^{z+k} − 1 = 0 is a vanishing sum of four units. By Borel's theorem (a vanishing sum of entire units splits into classes of size ≥ 2, the ratios inside a class constant and each class summing to zero), the four terms split as one class of four (impossible: then e^{z+k}/e^k = e^z would be constant) or two classes of two. The three pairings give: {e^g, e^k}, {e^{z+k}, 1}: e^{z+k} = −1, so e^k = −e^{−z} and u = e^{−z}; {e^g, e^{z+k}}, {e^k, 1}: e^k = 1, u = e^z; {e^g, 1}, {e^k, e^{z+k}}: needs e^z constant, impossible. ∎

With v ranging over sums of at most m units the same method gives a finite set of solutions containing E^{±j}, j ≤ m; it does not give the whole family {E^n : n ∈ Z} with a fixed formula, which is why the route through Theorem 0.1 is used instead.

## 2. Two shifts

For a named constant τ let σ_τ f(z) = f(z + τ); σ = σ₁.

**Lemma 2.1 (common eigenfunctions).** Let τ be a complex number with τ ∉ Q. If f ∈ O is nonzero and σ₁f = λ₁f, σ_τ f = λ₂f for constants λ₁, λ₂, then f = a e^{νz} for some constants a ≠ 0 and ν with e^ν = λ₁, e^{ντ} = λ₂. Conversely every a e^{νz} is such a common eigenfunction.

*Proof.* λ₁ ≠ 0 since f ≠ 0. Choose μ with e^μ = λ₁ and put g = f e^{−μz}. Then g(z + 1) = g(z), so g(z) = G(e^{2πiz}) with G holomorphic on C*, G(w) = Σ_{n ∈ Z} a_n w^n. Also g(z + τ) = κ g(z) with κ = λ₂ e^{−μτ}. With q = e^{2πiτ}, g(z + τ) = Σ a_n q^n w^n, so a_n(q^n − κ) = 0 for all n. Since τ ∉ Q, n ↦ q^n is injective on Z (q^n = q^m ⇒ (n − m)τ ∈ Z ⇒ n = m). Hence at most one a_n is nonzero, g = a w^n, f = a e^{(μ + 2πin)z}. The converse is immediate. ∎

**Theorem 2.2.** Let τ be a named algebraic number with τ ∉ Q (e.g. τ = i or τ = √2). Then (O, L ∪ {σ₁, σ_τ}) has undecidable existential theory. Moreover the family {(c, e^{cz}) : c ∈ C} is Diophantine in it.

*Proof.* Let
 EIG = {u : u(0) = 1 ∧ ∃λ₁, λ₂ ∈ K (σ₁u = λ₁u ∧ σ_τ u = λ₂u)}.
By Lemma 2.1, EIG = {e^{νz} : ν ∈ C}. For u = e^{νz}: u'(0) = ν and u(1) = e^ν. So
 {(c, e^{cz})} = {(u'(0), u) : u ∈ EIG}, and Γ = {(u'(0), u(1)) : u ∈ EIG},
both Diophantine by (D3), (D4). Lemma 0.2 finishes. ∎

For rational τ = p/q the common fixed ring of σ₁ and σ_τ is the ring of 1/q-periodic functions, and the argument fails; that case is the single-shift problem below with period 1/q.

**Remark 2.3.** The family {(c, e^{cz})} is the input required by the earlier package ExponentialsAndTorusFibresOverEntireFunctions; Theorem 2.2 supplies it from two shifts.

## 3. One shift: what is known and where it stops

**Proposition 3.1.** In (O, z, σ):
(a) P := Fix(σ) is a Diophantine subring, isomorphic to O(C*) via p(z) = G(e^{2πiz});
(b) the units of P are c·w^n·e^{H(w)}, w = e^{2πiz}, n ∈ Z, H ∈ O(C*); P^×/(P^×)^m ≅ Z/m generated by the class of w, so "the winding number of a periodic unit is divisible by m" is Diophantine for each fixed m;
(c) for each fixed k, {f : Δ^{k+1} f = 0} = P + zP + … + z^k P, Δ = σ − 1, and z is transcendental over P;
(d) the eigenfunctions σf = λf, λ ∈ C* constant, are e^{μz}·p with e^μ = λ, p ∈ P.

*Proof.* (a) Periodic entire functions are functions of w on C*; Laurent expansion. (b) A unit of O(C*) is w^n e^{H} with n its winding number; c w^n e^H is an m-th power in P iff m | n. (c) Induction on k: Δ(z^j p) = ((z + 1)^j − z^j)p; if Σ_{j ≤ k} p_j z^j = 0 with p_k ≠ 0, applying Δ^k gives k! p_k = 0. (d) f e^{−μz} is periodic. ∎

**Obstruction 3.2.** Every eigenfunction family (d) carries an arbitrary periodic factor p. Normalising u(0) = 1 forces p(0) = 1 but leaves p'(0) free, so u'(0) = μ + p'(0) is an arbitrary complex number and the derivative-at-a-point extraction of Theorem 2.2 gives nothing. More generally the values of a periodic function at points of different Z-orbits are independent (interpolation in O(C*)), so a constant c can be tied to the orbit of 0 only through a rigid object. The second shift in Theorem 2.2 is exactly such a rigid object: it cuts P down to the constants.

**Reduction 3.3.** (O, z, σ) is undecidable as soon as any one of the following is Diophantine in it: (i) the graph of exp on constants; (ii) the set {c·e^{2πiz}} or {e^{±2πiz}}; (iii) Z; (iv) the family {e^{νz} : ν ∈ C}. For (ii): Z = {c : (z − c) | (w − 1)} with w = e^{2πiz} (for c·w normalise the value at 0 to 1 first; w^{−1} has the same zero set of w^{−1} − 1). For (iii): DPRM. For (iv): the extraction in the proof of Theorem 2.2 gives (i). None of these is known to be Diophantine with one shift.
