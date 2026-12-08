# Proofs

h is the absolute logarithmic Weil height. For a tuple of elements of a number field F of degree ≤ δ, the total bit length Λ of their coordinates (with a common denominator) and the height of the tuple satisfy h ≤ Λ·log 2 + O_F(1) and Λ ≤ poly(h); we only use the first inequality, in the form h(z) ≤ Λ + O(1) for every entry z.

## 1. The announced statement used

LangSilvermanConjecture.lean, `Statement = LangSilverman ∧ OverGround ∧ HeightGap`. Only `HeightGap` is used:

for every number field K, abelian variety A over K, and embedding datum c of A (an affine cover with transition sections, giving a height `c.height` and its canonical limit `c.canon P = lim c.height(nP)/n²`), with B = (2[K:Q])^{ack(32, dim A)}:
(HG1) every non-torsion rational point P has 1 ≤ B·c.canon P;
(HG2) every subgroup Γ of rank ≤ r has at most B·(⌊√(BT)⌋ + 1)^r points P with c.canon P ≤ T.

Definition fidelity: the bound is uniform in A and in the embedding datum, depends on K only through its degree, and on A only through dim A. `c.height` is normalised by [K : Q]. For an elliptic curve in Weierstrass form we apply it to the embedding datum given by the standard affine charts of the Weierstrass model in P², for which c.canon is a fixed positive multiple κ ∈ {1, 3/2, 3} of the usual Néron–Tate height ĥ (normalised by ĥ(P) = lim h(x(2^n P))/(2·4^n)); we absorb κ into the constant 10 of Theorem 2b.

## 2. Theorem 1: tori

Let c ∈ F be a non-square, L = F(√c), [L : Q] ≤ 2δ, and P = (X, Y) ∈ F² with X² − cY² = 1, corresponding to the unit u_P = X + Y√c of L of relative norm 1. P = mQ in the group means u_P = u_Q^m. Q has infinite order, so u_Q is not a root of unity, and by Voutier (Acta Arith. 74 (1996)), h(u_Q) ≥ 2/(D (log 3D)³) with D = [Q(u_Q) : Q] ≤ 2δ. Hence

h(u_P) = abs(m)·h(u_Q) ≥ abs(m)/(δ (log 6δ)³).

On the other hand h(u_P) ≤ h(X) + h(Y) + h(√c) + log 2 ≤ h(X) + h(Y) + h(c)/2 + log 2 ≤ 3·max(h(X), h(Y), h(c)) + log 2. So max(h(X), h(Y), h(c)) ≥ abs(m)/(3δ (log 6δ)³) − 1, and Λ ≥ the same − O(1). Nothing depends on c or Q. ∎

The split torus G_m (u_P ∈ F^*) is the same computation with L = F.

## 3. Theorem 2: elliptic curves

Let E: y² = x³ + Ax + B_0 over F with A, B_0 among the certificate data (if they are fixed polynomials in the input and other witnesses, their heights are bounded by a constant times Λ plus O(1), which is all we use). Let w = max(1, h(j_E), h(Δ_E)); then w ≤ C_1·(h(A) + h(B_0) + 1) ≤ C_1 Λ + O(1) for an absolute C_1.

*Height difference* (Silverman, Math. Comp. 55 (1990)): for every P ∈ E(F̄),
ĥ(P) − ½h(x(P)) ≤ (1/12)h(j) + (1/12)h(Δ) + 1.07, so h(x(P)) ≥ 2ĥ(P) − w/3 − 2.14.

*(2b), conditional on HG1.* ĥ(Q) ≥ 1/(κB), so ĥ(P) = m²ĥ(Q) ≥ m²/(κB) and
h(x(P)) ≥ 2m²/(κB) − (C_1/3)Λ − O(1).
As h(x(P)) ≤ Λ + O(1), we get Λ(1 + C_1/3) ≥ 2m²/(κB) − O(1), so Λ ≥ m²/(10B) − O(1) once the absolute constants (κ ≤ 3, C_1 a small absolute constant from the formulas for j and Δ) are inserted; we do not optimise. ∎

*(2a), unconditional.* Masser (Counting points of small height on elliptic curves, Bull. SMF 117 (1989)) gives ĥ(Q) ≥ c_2(δ)·w^{−3}(log 2w)^{−2} for Q of infinite order. Then
Λ + O(1) ≥ h(x(P)) ≥ 2c_2 m² w^{−3}(log 2w)^{−2} − w/3 − O(1), with w ≤ C_1Λ + O(1).
If Λ < abs(m)^{1/2}/log abs(m), the right side is ≥ c m²·m^{−3/2}(log m)^{3}(log m)^{−2} − o(m^{1/2}) ≫ m^{1/2}, contradiction for large m. ∎

Any lower bound of the form ĥ(Q) ≥ c·w^{−κ'} gives Λ ≥ abs(m)^{2/(1+κ')−o(1)}: index certificates on elliptic curves are exponentially long in ℓ(x) with or without the announcement. The announcement (HG1) removes the dependence on w and gives the exponent 2, which is optimal (the honest model nQ_0 on a fixed curve has height ≍ n²).

## 4. Theorem 3: counting, any rank

Suppose x ↦ P_x ∈ Γ is injective on {1, …, X}, Γ ⊆ A(F) of rank ≤ r. If all c.canon P_x ≤ T, HG2 gives X ≤ B(√(BT) + 1)^r, so √(BT) ≥ (X/B)^{1/r} − 1 and T ≥ ((X/B)^{1/r} − 1)²/B ≥ (X/B)^{2/r}/(2B) for X large. ∎

For a fixed A, Néron's asymptotic #{P ∈ Γ : ĥ(P) ≤ T} ~ c_Γ T^{r/2} gives the same exponent with constants depending on A; HG2 makes it uniform over all abelian varieties of dimension g over fields of degree ≤ δ, which is what is needed when the group itself is part of the witness. To pass from canonical to naive heights one needs a height-difference bound for the chosen embedding; for elliptic curves it is Silverman's (Section 3), for Jacobians and general A it depends on the embedding, so Theorem 3 is stated for canonical heights.

## 5. Theorem 4: the cited definitions

- **Denef (Trans. AMS 257 (1980)), totally real K.** Integers are represented as indices n of solutions (X_n, Y_n) = ±(a + √(a² − 1))^n of X² − (a² − 1)Y² = 1 over O_K, with a in a Diophantine set making the relative norm-one units of K(√(a² − 1))/K of rank one; the certificate for x ∈ Z is a solution of index n with n ≡ x modulo a − 1 and archimedean conditions forcing n = x. Theorem 1 with m = n = x applies: Λ ≥ c(δ)·abs(x).
- **Poonen-type models (ANTS 2002) and the rank-one / rank-stable elliptic approach** (Shlapentokh, Cornelissen–Pheidas–Zahidi, Mazur–Rubin): the integer n is represented through the point nP of a rank-one curve over K. Theorem 2 applies with m = n.
- **Kozachinskiy–Pasten–Vidaux (Z in Q under abc).** The earlier package FiniteFoldDefinitionsOfIntegersUnderAnnouncedAbc, Theorem 3.2, shows that for all but finitely many t the elliptic witness is forced to be tP on a fixed curve. Theorem 2 (even with a fixed curve, where ĥ(P) > 0 suffices) gives Λ ≥ c·t².
- **Bhargava–Burungale.** Not an index certificate in this sense; its witnesses are exponentially long for another reason (ShortSolutionsPolynomialRings, Theorem 4).

We have checked the index structure only from the published descriptions; for Koymans–Pagano (2024) and Alpöge–Bhargava–Ho–Shnidman (2025) we checked only that they produce rank-stable elliptic curves and then follow the Poonen–Shlapentokh route, and we do not claim more than that their integers are certified through multiples of points.

## 6. Theorem 5: what an honest definition may do

By 1–3, a certificate in which an index m with abs(m) ≥ abs(x)^{ε} appears has 2^{Ω(ε ℓ(x))} bits. So in an honest definition every index has absolute value poly(ℓ(x)). This is what the proof of NP = D over Z does: the Pell pairs encode powers g^e with exponent e of polynomial size; the input value is carried by binary digits distributed over Chinese-remainder rows. A short definition of Z in O_K or in Q must therefore certify rationality or integrality positionally. ∎

## Status

PROVED: Theorems 1, 2a, 3 for fixed A, 4 (from published descriptions), 5. CONDITIONAL on LangSilvermanConjecture.lean `HeightGap`: Theorem 2b, Theorem 3 uniformly in A.
