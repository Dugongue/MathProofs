# Orientation-reversing graded symmetries and the sign condition for nilmanifold targets

Written proof, not independently audited. Informal mathematics; no computation.

## 0. Setting

We use the notation of the package [NilmanifoldTargetsAndTheDegreeSetZLeqOne](../NilmanifoldTargetsAndTheDegreeSetZLeqOne/)
(NT). N = Γ\G is a nilmanifold of dimension n with Lie algebra g, gr g = ⊕_j γ_j/γ_{j+1} its Carnot algebra,
V = gr_1 g of dimension k with basis v_1, …, v_k, and W = Σ_j j·dim(γ_j/γ_{j+1}) the total weight. For A ∈ M_k(R),
Φ^gr_A : f_{k,s} → gr g is the graded homomorphism sending the i-th free generator to Σ_j A_{ji} v_j. For a weight-W
class c ∈ H_n(f_{k,s}) the degree polynomial is Π_c(A) = ⟨c, (Φ^gr_A)^* ω_gr⟩ (NT Lemma 1.1). It is homogeneous of
degree W, and by NT Theorem 1.2 the degree set of the corresponding free-nilpotent source is m·Π_c(M_k(Z)).

NT Theorem 2.1 realises Z_{≤1} = {…, −2, −1, 0, 1} as a mapping degree set once an inflexible chiral nilmanifold
(D(N, N) = {0, 1}, dim ≥ 4) satisfies

  (S) some weight-W class c has Π_c ≤ 0 on M_k(Z) and Π_c ≢ 0 on M_k(Z).

NT left (S) open for Dyer's nilmanifold, the standard inflexible chiral example.

## 1. A general obstruction

**Lemma 1.1 (real form of (S)).** For a homogeneous polynomial Π of degree W on M_k(R), Π ≤ 0 on M_k(Z) iff Π ≤ 0
on M_k(R), and Π ≢ 0 on M_k(Z) iff Π ≢ 0 as a polynomial.

*Proof.* For A ∈ M_k(Q) choose q ≥ 1 with qA integral; Π(A) = q^{−W} Π(qA) ≤ 0. Rational matrices are dense and Π is
continuous. A polynomial vanishing on Z^{k²} is the zero polynomial. □

**Lemma 1.2 (left equivariance).** If α is a graded automorphism of gr g (real coefficients allowed) and A_α is the
matrix of α|_V in the basis (v_j), then Π_c(A_α B) = det(α)·Π_c(B) for all B ∈ M_k(R), where det(α) is the
determinant of α on all of gr g.

*Proof.* α ∘ Φ^gr_B and Φ^gr_{A_α B} are graded homomorphisms out of a free nilpotent algebra that agree on the
generators (the i-th generator goes to α(Σ_j B_{ji} v_j) = Σ_j (A_α B)_{ji} v_j), so they are equal. Hence
(Φ^gr_{A_α B})^* ω_gr = (Φ^gr_B)^* α^* ω_gr = det(α)·(Φ^gr_B)^* ω_gr; pair with c. (This is the computation in the proof
of NT Prop. 3.2, without the invariance assumption on c.) □

**Theorem 1.3 (orientation-reversing obstruction). PROVED.** If gr g has a real graded automorphism α with
det(α) < 0, then for every weight-W class c the polynomial Π_c takes both signs or vanishes identically. In
particular (S) fails for N, and also for every nilmanifold with the same Carnot algebra.

*Proof.* Suppose Π_c ≤ 0 on M_k(Z), hence on M_k(R) by Lemma 1.1. α is invertible, so B ↦ A_α B is a bijection of
M_k(R), and Π_c(A_α B) = det(α)Π_c(B) ≥ 0 by Lemma 1.2. So Π_c ≥ 0 everywhere as well, i.e. Π_c ≡ 0. □

**Corollary 1.4 (parity).** If W is odd, (S) fails. *Proof:* the dilation δ_{−1} (multiplication by (−1)^j on gr_j)
is a graded automorphism with det = (−1)^W. (This is the parity remark in NT Thm 2.1, now as a special case.) □

**Corollary 1.5 (multigraded Carnot algebras).** Suppose that for some basis v_1, …, v_k of V the algebra gr g is
Z^k-multigraded, with v_i of multidegree e_i; equivalently gr g = f_k/I for an ideal I spanned by multihomogeneous
elements. Let p = (p_1, …, p_k) be the sum of the multidegrees over a multihomogeneous basis of gr g (the
**multiweight**; Σ_i p_i = W). If (S) holds then every p_i is even.

*Proof.* The diagonal map τ_i : v_i ↦ −v_i, v_j ↦ v_j (j ≠ i) extends to the graded automorphism acting on a
multihomogeneous element of multidegree d by (−1)^{d_i}. Its determinant is (−1)^{p_i}. Apply Theorem 1.3. □

Check: the Heisenberg algebra h_3 has basis v_1, v_2, [v_1, v_2] with multiweight (2, 2), consistent with
Π = det² ≥ 0 in NT.

## 2. Filiform Carnot algebras

By Vergne's theorem (QUOTED) the Carnot algebra of a filiform Lie algebra of dimension n is L_n
([e_1, e_i] = e_{i+1}, 2 ≤ i ≤ n − 1) or, for n even, Q_n (additionally [e_i, e_{n−i+1}] = (−1)^i e_n, 2 ≤ i ≤ n − 1).
In both, e_1, e_2 span gr_1 and e_i (i ≥ 3) has weight i − 1, so W = 2 + Σ_{i=3}^{n}(i − 1) = 1 + n(n − 1)/2.

**Proposition 2.1. PROVED.** (a) If gr g ≅ L_n, (S) can hold only for n ≡ 3 (mod 4). (b) If gr g ≅ Q_n with
n ≡ 0 (mod 4), (S) fails.

*Proof.* (a) L_n is multigraded with e_1 of multidegree (1, 0), e_2 of (0, 1), e_i of (i − 2, 1). The multiweight is
p = (1 + (n − 1)(n − 2)/2, n − 1). By Corollary 1.5 (S) needs n odd and (n − 1)(n − 2)/2 odd. For n odd write
n = 2m + 1: (n − 1)(n − 2)/2 = m(2m − 1), odd iff m odd, i.e. n ≡ 3 (mod 4). (b) For n = 4m,
W = 1 + 2m(4m − 1) is odd; Corollary 1.4. □

n = 3 is the Heisenberg algebra, where the condition is indeed met. For L_n with n ≡ 3 (mod 4) and Q_n with
n ≡ 2 (mod 4) the torus test passes; whether (S) holds there is open, and in any case these graded algebras are
flexible, so they would matter only as Carnot algebras of inflexible chiral non-graded deformations.

## 3. Dyer's algebra

Dyer (1970) constructed a 9-dimensional nilpotent Lie algebra with unipotent automorphism group. We could not
retrieve the original paper. The survey of Ancochea Bermúdez and Campoamor-Stursberg (Extracta Math. 16 (2001), §
on Dyer's example), and arXiv 2207.00318 Remark 3 which copies it, print it on X_1, …, X_9 as

  [X1,X2]=X3, [X1,X3]=X4, [X1,X5]=X7, [X1,X8]=X9, [X2,X3]=X5, [X2,X4]=X7, [X2,X5]=X6, [X2,X7]=−X8,
  [X3,X7]=−[X4,X5]=X9.

**Remark 3.1 (the printed table is not literally Dyer's algebra). PROVED.** (i) The printed brackets violate the
Jacobi identity: J(X1, X2, X5) = [X1,[X2,X5]] + [X2,[X5,X1]] + [X5,[X1,X2]] = [X1,X6] − [X2,X7] − [X3,X5] = X8 ≠ 0
(all other printed brackets being zero), and J(X1, X2, X7) = [X1,[X2,X7]] + 0 + [X7,X3] = −X9 − X9 ≠ 0.
(ii) Every printed bracket is homogeneous for the Z²-multidegree X1 ↦ (1,0), X2 ↦ (0,1), X3 ↦ (1,1), X4 ↦ (2,1),
X5 ↦ (1,2), X6 ↦ (1,3), X7 ↦ (2,2), X8 ↦ (2,3), X9 ↦ (3,3). A Lie algebra graded in this way has the 2-torus of
automorphisms X ↦ a^{d_1} b^{d_2} X, which are not unipotent. So Dyer's algebra, whose automorphisms are all
unipotent, is not a multihomogeneous Lie algebra with this support. The natural reading is that the table records
the leading (lowest filtration weight) parts of Dyer's brackets, with some coefficients or higher-weight terms lost.
Moreover a homogeneous repair, adding brackets into X8 such as [X1,X6] and [X3,X5], restores the identities checked
below only at the cost of a printed sign, and in any case yields a multigraded algebra, hence not Dyer's. Writing [X1,X5] = X7 = [X2,X4] (forced by J(X1,X2,X3)), [X2,X7] = cX8,
[X3,X7] = dX9, [X4,X5] = eX9, [X1,X6] = c'X8, [X3,X5] = fX8, the identities J(X1,X2,X7), J(X2,X3,X4), J(X1,X3,X5),
J(X1,X2,X5) give c = d, e = d, f = d + e and c' = c + f. These are solvable, with d = e, so the printed sign
[X4,X5] = −X9 is incompatible with the printed [X3,X7] = X9 unless further brackets such as [X3,X4] are present.

**Proposition 3.2 (Dyer's target fails (S), conditionally). CONDITIONAL.** Let g be any nilpotent Lie algebra on
X_1, …, X_9 whose brackets are the printed ones up to nonzero rescaling of coefficients, plus any number of further
terms, each of filtration weight at least that of the printed leading term, for the weights
wt = (1, 1, 2, 3, 3, 4, 4, 5, 6). Then dim gr_j g = 2, 1, 2, 2, 1, 1 for j = 1, …, 6, W = 29 is odd, and (S) fails
for every lattice quotient of g. In particular (S) fails for Dyer's nilmanifold, provided Dyer's algebra has this
form (equivalently, provided its lower central series has quotient dimensions 2, 1, 2, 2, 1, 1).

*Proof.* Let F_j be the span of the X_i with wt(X_i) ≥ j. By the weight hypothesis [F_i, F_j] ⊆ F_{i+j}, and
F_1 = g, so γ_j ⊆ F_j by induction. Conversely the leading terms of the printed brackets give: X3 ∈ γ_2 (from
[X1,X2] modulo F_3), and inductively X4, X5 ∈ γ_3 modulo F_4 ([X1,X3], [X2,X3]); X6, X7 ∈ γ_4 modulo F_5 ([X2,X5],
[X1,X5]); X8 ∈ γ_5 modulo F_6 ([X2,X7]); X9 ∈ γ_6 ([X1,X8]). Descending induction on the weight (F_7 = 0) gives
F_j ⊆ γ_j. So γ_j = F_j, dim gr_j = #{i : wt(X_i) = j}, and W = Σ wt(X_i) = 1+1+2+3+3+4+4+5+6 = 29.
Corollary 1.4. □

The leading parts are moreover multihomogeneous with multiweight (13, 16), so the Carnot algebra, if it is the
leading-term algebra of the printed support, also has the orientation-reversing symmetry X1 ↦ −X1 (Corollary 1.5).

**Consequence.** Through pure-weight free-nilpotent sources, Dyer's nilmanifold (under the stated reading) cannot
give Z_{≤1}: every such source has a degree set that is either {0} or meets both signs. More precisely, since the
degree set m·Π_c(M_k(Z)) is the image of a polynomial that takes both signs, the route of NT Theorem 2.1 is closed
for this target. The union lemma route itself is untouched; it needs a different target or mixed-weight sources.

## 4. What remains open

1. An inflexible chiral nilmanifold (dim ≥ 4) whose Carnot algebra has even W and no orientation-reversing graded
   automorphism, and then (S) for it. Candidate Carnot algebras: L_n with n ≡ 3 (mod 4), Q_n with n ≡ 2 (mod 4),
   non-multigraded Carnot algebras with only dilations in their reductive part.
2. Dyer's exact structure constants and lower central series (the original paper; our conclusion is conditional on
   the quotient dimensions 2, 1, 2, 2, 1, 1).
3. Mixed-weight sources into Dyer's nilmanifold, which see more than the Carnot algebra.

## 5. Sources

- Repository: NilmanifoldTargetsAndTheDegreeSetZLeqOne (Lemma 1.1, Thm 1.2, Thm 2.1, Prop. 3.2),
  DegreeSetUnionsOverAsphericalTargets.
- J. L. Dyer, A nilpotent Lie algebra with nilpotent automorphism group, Bull. AMS 76 (1970) 52–56: not opened;
  structure constants used as printed in J. M. Ancochea Bermúdez, R. Campoamor-Stursberg, Characteristically
  nilpotent Lie algebras: a survey, Extracta Math. 16 (2001) 153–210 (arXiv math/0011224), and arXiv 2207.00318,
  Remark 3.
- M. Vergne (1970), classification of graded filiform Lie algebras (L_n, Q_n): used as cited in the survey.
- Prior art: the left-equivariance identity is standard. We did not find the sign obstruction of Theorem 1.3 stated
  for mapping degree sets; it is an elementary consequence and we claim no more than its use here.
