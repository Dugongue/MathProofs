# Honest Diophantine definitions of Z over C[z]: what they need, and the torus trade-off

Written proof, not independently audited.

## 0. Setting

Fix a system F(c, z, w) over Z in one parameter c and unknowns w = (w₁, …, w_k). It defines the set of constants

 S_F = { c ∈ C : ∃ w ∈ C[z]^k with F(c, z, w) = 0 }.

For c ∈ S_F let δ_F(c) be the least D such that a solution with all deg w_j ≤ D exists, and put C_D = { c : δ_F(c) ≤ D }. Following the packages ShortSolutionsPolynomialRings and WitnessDegreeGrowthOverComplexPolynomialRings, a set L ⊆ Z is **honestly Diophantine over C[z]** if L = S_F for some F with δ_F(a) ≤ p(log(|a| + 2)) for a polynomial p. Given Yu's theorem (NP = D over Z), Z is honestly Diophantine over C[z] iff every NP subset of Z is (WitnessDegreeGrowth…, Theorem 5.3); whether this holds is OPEN. Denef's definition has δ(a) = |a| (same package, Proposition 5.2).

Let W_D(F) ⊆ C × C^{k(D+1)} be the variety of pairs (c, coefficients of w) with deg w_j ≤ D and F(c, z, w) = 0 (coefficient extraction; package CountingBoundedDegreeSolutionsOverPolynomialRings, Lemma 0.1). C_D is its image under projection to the c-coordinate. Write cc(·) for the number of connected components.

## 1. Honesty needs exponentially many components

**Theorem 1 (PROVED).** If S_F ⊆ Z, then |C_D| ≤ cc(W_D(F)) for every D. Consequently, if Z = S_F honestly with δ_F(a) ≤ A(log(|a| + 2))^κ, then

 cc(W_D(F)) ≥ 2·2^{(D/A)^{1/κ}} − 3  for all D.

*Proof.* The image of a connected component of W_D under the continuous projection is a connected subset of C_D ⊆ Z, hence one point. So the number of points of C_D is at most the number of components. Every integer a with A(log(|a|+2))^κ ≤ D lies in C_D, i.e. all |a| ≤ 2^{(D/A)^{1/κ}} − 2. ∎

The general upper bound cc(W_D) ≤ d^{O(kD)} (Milnor–Thom / Bezout on the coefficient system) gives the known unconditional lower bound δ(a) ≥ c·log|a| for infinitely many a and nothing more, so Theorem 1 converts honesty into the requirement that the witness spaces have component counts exponential in a power of D.

**Proposition 1.1 (PROVED; Theorem 1 is not an obstruction by itself).** Exponential component counts occur for fixed systems: for x² − (z² − 1)y² = 1, x = u·v, the variety W_D has at least 2^D irreducible components, pairwise disjoint (u runs over the scalar multiples of the 2^D products of subsets of the D distinct roots of the Chebyshev polynomial X_D). See the counting package, Remark 3.1.

So an honest definition, if one exists, must read integers from *combinatorial* witness families (divisors, subsets of roots), never from group-like families. Section 2 makes the second half exact.

## 2. The torus trade-off: exponent exactly 1/r

**Theorem 2 (PROVED).** Suppose S_F ⊆ Z and cc(W_D(F)) ≤ B·D^r for all D ≥ 1. Then for every M ≥ 1, at least (2M + 1) − B·D^r integers a ∈ [−M, M] are outside C_D; in particular, if S_F ⊇ [−M, M] ∩ Z, then at least M + 1 integers a in [−M, M] satisfy

 δ_F(a) > (M/B)^{1/r}.

*Proof.* By Theorem 1, |C_D| ≤ B D^r. Take D = ⌊(M/B)^{1/r}⌋; then |C_D| ≤ M, so at least M + 1 of the 2M + 1 integers in [−M, M] have δ_F > D. ∎

So any definition whose witness spaces have polynomially many components is exponentially dishonest: δ(a) ≥ c|a|^{1/r} on a positive proportion of [−M, M].

**Which definitions satisfy the hypothesis.** Let T_r be the system of r Pell tori a_i² − (z² − 1)b_i² = 1 (i ≤ r). In C[z] its solutions are a_i = ±X_{n_i}, b_i = ±Y_{n_i} (Denef), with deg a_i = |n_i|, so W_D(T_r) is a finite set of (4D + 2)^r points. Any system F(c, z, a, b, h) consisting of T_r together with equations that determine c and the remaining unknowns h uniquely and polynomially from (a, b) (for instance c − P(b₁, …, b_r) = (z − 1)h, which forces c = P(n) and h = (P(b) − c)/(z − 1)) has |W_D| ≤ (4D + 2)^r, finite, hence cc ≤ B D^r. Disjunctions (products of two such systems, valid in the domain C[z]) at most add the counts.

**Theorem 3 (PROVED; the exponent 1/r is attained).** For every r ≥ 1 there is a definition of Z over C[z] of the form above, using r Pell tori, with δ(a) ≤ C_r·|a|^{1/r} + C_r for all a ∈ Z. Together with Theorem 2: among Pell-torus definitions with r tori, the optimal witness degree is Θ(|a|^{1/r}).

*Proof.* Let P_r(x₁, …, x_r) = x₁^r + x₂^{r−1} + ⋯ + x_{r−1}² + x_r. *Claim:* every integer N ≥ 0 equals P_r(n) with integers 0 ≤ n_i ≤ C_r N^{1/r} + C_r. Greedy: put N₁ = N, n₁ = ⌊N₁^{1/r}⌋, N₂ = N₁ − n₁^r. Since (n₁ + 1)^r > N₁, N₂ < (n₁+1)^r − n₁^r ≤ r(n₁ + 1)^{r−1} ≤ r(N^{1/r} + 1)^{r−1}. Continue with exponent r − 1: n₂ = ⌊N₂^{1/(r−1)}⌋ ≤ r^{1/(r−1)}(N^{1/r} + 1), N₃ < (r−1)(n₂ + 1)^{r−2}, and so on; at step j, N_j ≤ K_j (N^{1/r} + 1)^{r−j+1} with constants K_j, and n_j ≤ N_j^{1/(r−j+1)} ≤ K_j^{1/(r−j+1)}(N^{1/r} + 1). Finally n_r = N_r ≤ K_r(N^{1/r} + 1). All n_j ≥ 0 and P_r(n) = N by construction.

The definition: c ∈ Z iff ∃ Pell pairs (a_i, b_i) (i ≤ r) and h with

 [c − P_r(b₁, …, b_r) = (z − 1)h]  or  [c + P_r(b₁, …, b_r) = (z − 1)h],

the "or" written as a product of the two (one equation each side moved to zero; the product vanishes in the domain C[z] iff one factor does). Soundness: evaluating at z = 1 gives c = ±P_r(n) with n_i = b_i(1) ∈ Z. Completeness: for c ≥ 0 choose n as in the claim, b_i = Y_{n_i}, a_i = X_{n_i}, h = (P_r(b) − c)/(z − 1)·(−1) of degree ≤ r·max_i deg b_i; for c < 0 use the second factor with N = −c. Degrees are ≤ r·(C_r |c|^{1/r} + C_r). ∎

*Remark.* The witness for c needs Θ(log|c|) bits of information, and an r-torus witness of degree D carries only r·log(2D + 1) bits (it is one of (4D+2)^r points), which is the heuristic behind Theorems 2 and 3. Honesty requires the witness spaces of degree D to carry D^ε bits, i.e. exp(D^ε) components (Theorem 1).

## 3. Infinite sets of integers need positive fibre dimension

**Theorem 4 (PROVED).** If S_F ⊆ Z, then the set of a ∈ S_F for which the system F(a, z, w) has generic fibre dimension ≤ 0 over C(z) (in the unknowns w) is finite.

*Proof.* By WitnessDegreeGrowthOverComplexPolynomialRings, Theorem 1, a solvable system of generic fibre dimension ≤ 0 has a solution of degree ≤ ∏_i deg F_i, total degrees in (z, w). Substituting the constant a does not raise these degrees, so all such a lie in C_B with B = ∏_i deg_{(c,z,w)} F_i. C_B is constructible (projection of W_B) and contained in Z, hence finite. ∎

So every Diophantine definition over C[z] of an infinite subset of Z works, for all but finitely many members, through positive-dimensional fibres; Pell tori (fibre dimension 1) are the minimal case, and Theorem 2 shows that group-like one-dimensional fibres cannot be honest.

## 4. A sufficient condition

**Theorem 5 (PROVED).** Let B₀₁ ⊆ C[z] be the set of polynomials all of whose coefficients lie in {0, 1}. If B₀₁ is honestly Diophantine over C[z] — a fixed system G(f, z, w) over Z such that G(f, z, w) = 0 is solvable iff f ∈ B₀₁, and then with deg w ≤ p(deg f + 1) — then Z is honestly Diophantine over C[z]. Given Yu, every NP subset of Z is then honestly Diophantine over C[z].

*Proof.* For c ∈ C: c ∈ N iff ∃ f, h, w with G(f, z, w) = 0 and f − c = (z − 2)h. If f ∈ B₀₁ then f(2) ∈ N and c = f(2). Conversely for c ∈ N let f be the binary expansion of c read as a polynomial in z (degree ≤ log₂ c), h = (f − c)/(z − 2) (a polynomial since f(2) = c), and w from honesty, of degree ≤ p(log₂ c + 2). Then Z = N − N (two copies, one equation c = c₁ − c₂). The NP statement is WitnessDegreeGrowth…, Theorem 5.3. ∎

The obstruction met by every attempt to define B₀₁ is the one recorded in the earlier package: C[z]-equations hold pointwise in z, while membership in B₀₁ is a condition on coefficients. Over F_q[z] (q odd) the analogous coefficient control comes from Frobenius and Hasse–Minkowski, which is why NP = D holds there (ShortSolutionsPolynomialRings).

## 5. Self-check

- Theorem 1: the projection image of a connected component is connected; a connected subset of Z ⊂ C with the Euclidean topology is a point. Correct. Uses only S_F ⊆ Z, not honesty, for the inequality.
- Theorem 2: D = ⌊(M/B)^{1/r}⌋ gives B·D^r ≤ M. Correct; D ≥ 1 needs M ≥ B, and for smaller M the statement is vacuous after adjusting the constant.
- Theorem 3: the claim's constants are uniform in N; n₁^r ≤ N so n₁ ≤ N^{1/r}; the bound N₂ < r(n₁+1)^{r−1} is the mean value theorem. The h in the completeness step: c − P_r(b) vanishes at z = 1 because b_i(1) = n_i, so h exists; the sign convention is immaterial.
- Theorem 4: the degree bound of the cited Theorem 1 is in terms of total degrees of the equations, and for each a with fibre dimension 0 the equations F(a, z, w) have total degree ≤ that of F. Correct. The theorem does not say that the fibre dimension is ≥ 1 for the generic member of the *family* in c; it is a statement about the integer members.
- Weakest step: none of the statements is deep; the substantive limitation is that the question itself (honest Z over C[z]) stays OPEN.

## 6. Open

1. Is Z honestly Diophantine over C[z]? Equivalently (given Yu) NP = D over C[z] for integer inputs.
2. Is B₀₁ (or degree comparison, or composition) Diophantine over C[z] at all, honestly or not?
3. Is there a fixed system with S_F ⊆ Z and |C_D| ≥ exp(D^ε)? (Theorem 1 says honesty needs it; Proposition 1.1 gives exponentially many components but its constants are not integers.)
4. Fibre dimension one beyond tori: for definitions all of whose integer members have generic fibre dimension 1, is δ(a) ≥ |a|^ε forced? (Elliptic and hyperbolic fibres have finitely generated or finite section sets with quadratic or bounded height, which suggests yes; affine-line fibres need an argument.)
