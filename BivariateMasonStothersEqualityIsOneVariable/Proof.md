# Equality in bivariate Mason–Stothers forces one linear variable

## Setting

K is a field of characteristic 0. In K[x, y], deg means total degree, and rad(h) is the product of the distinct irreducible factors of h, defined up to a unit. Let a, b, c ∈ K[x, y] be nonzero with a + b = c and gcd(a, b) = 1. Then a, b, c are pairwise coprime: a common factor of a and c divides b = c − a. Put N = max(deg a, deg b, deg c) and assume abc is not constant, so N ≥ 1.

Statements over Z[x, y] reduce to this setting with K = Q:
- rad over Z[x, y] differs from rad over Q[x, y] only by integer constants, which have degree 0;
- by Gauss's lemma, relative primality in Z[x, y] gives coprimality in Q[x, y].

## 1. The Wronskians

For i ∈ {x, y} write ∂_i for the partial derivative and put

  W_i = b ∂_i a − a ∂_i b.

Because a + b = c, the same polynomial can be written in two other ways:

  W_i = c ∂_i a − a ∂_i c = b ∂_i c − c ∂_i b.  (1.1)

**Lemma 1.** Let g = abc / rad(abc). Then g divides W_i.

*Proof.* Let f be irreducible with f^e ∥ a and e ≥ 1. Then f^{e−1} divides both a and ∂_i a, so f^{e−1} divides W_i = b∂_i a − a∂_i b. The same argument works for f | b with the first form, and for f | c with the form c∂_i a − a∂_i c. The prime powers involved are pairwise coprime, because a, b, c are, and g = ∏ f^{e_f − 1}. Unique factorisation in K[x, y] then gives g | W_i. ∎

Define U_i = W_i / g ∈ K[x, y].

**Lemma 2 (degree).** If U_i ≠ 0, then deg U_i ≤ deg rad(abc) − N − 1.

*Proof.* Each form in (1.1) is a difference of two products of a polynomial and a derivative of another one. So deg W_i ≤ deg p + deg q − 1 for every pair {p, q} ⊂ {a, b, c}. Choosing the pair that omits the polynomial of degree N gives deg W_i ≤ deg(abc) − N − 1. Then deg U_i = deg W_i − deg g = deg W_i − deg(abc) + deg rad(abc). ∎

**Lemma 3.** (U_x, U_y) ≠ (0, 0).

*Proof.* Suppose both are zero. Then W_x = W_y = 0, so both partial derivatives of the rational function a/b vanish. In characteristic 0 this makes a/b a constant κ. Then a = κb with gcd(a, b) = 1, so a and b are constants, hence so is c, and abc is constant. This contradicts the assumption that abc is not constant. ∎

**Corollary 4 (bivariate Mason–Stothers).** deg rad(abc) ≥ N + 1.

*Proof.* By Lemma 3 some U_i is nonzero, so its degree is at least 0. Lemma 2 then gives 0 ≤ deg rad(abc) − N − 1. ∎

## 2. Every prime factor is an eigenvector

Let D = U_x ∂_y − U_y ∂_x.

**Lemma 5.** Every irreducible f dividing abc satisfies f | D f.

*Proof.* Suppose f | a. Write a = f^e a′ with e ≥ 1 and f ∤ a′, and g = f^{e−1} g′ with f ∤ g′. Differentiating,

  W_i = b(e f^{e−1} a′ ∂_i f + f^e ∂_i a′) − f^e a′ ∂_i b ≡ e f^{e−1} a′ b ∂_i f  (mod f^e).

Since W_i = f^{e−1} g′ U_i, dividing by f^{e−1} gives g′ U_i ≡ e a′ b ∂_i f (mod f). Therefore

  g′ · D f = g′U_x ∂_y f − g′U_y ∂_x f ≡ e a′ b (∂_x f ∂_y f − ∂_y f ∂_x f) = 0  (mod f).

Since f ∤ g′, we get f | D f. If f | b, the same computation works with the roles of a and b exchanged (W_i changes sign). If f | c, use W_i = c∂_i a − a∂_i c. ∎

## 3. The equality case

**Theorem 6.** Assume deg rad(abc) = N + 1. Then there is a nonzero linear form ℓ = ux + vy with u, v ∈ K, and there are univariate A, B, C ∈ K[t] with A + B = C, such that

  a = A(ℓ),  b = B(ℓ),  c = C(ℓ),  max deg(A, B, C) = N,  deg rad(ABC) = N + 1.

Conversely, every such composition gives equality. So equality in bivariate Mason–Stothers holds exactly for one-variable equality cases composed with a linear form. In particular, over the algebraic closure every irreducible factor of abc is a union of lines parallel to ℓ = 0.

*Proof.* By Lemma 2, deg U_i ≤ 0, so U_x = u and U_y = v are constants. By Lemma 3, (u, v) ≠ (0, 0). Then D = u∂_y − v∂_x has constant coefficients, so for every f either D f = 0 or deg D f < deg f. By Lemma 5, f | D f, and so D f = 0 for every irreducible factor f of abc.

Put ℓ = ux + vy. Then Dℓ = vu − uv = 0. Choose m = x if v ≠ 0, so that Dm = −v, and m = y otherwise, so that Dm = u. In both cases Dm is a nonzero constant δ. Since Dℓ = 0 and Dm ≠ 0, the linear forms ℓ and m are independent, so K[x, y] = K[ℓ, m]. In these coordinates D = δ ∂/∂m. Hence D f = 0 exactly when f ∈ K[ℓ].

So every irreducible factor of abc lies in K[ℓ]. Therefore a, b and c do too, since each is a unit times a product of such factors. Write a = A(ℓ), b = B(ℓ), c = C(ℓ). Substituting t ↦ ℓ is an injective ring map K[t] → K[ℓ, m] that preserves degree and irreducibility: an irreducible P(t) stays irreducible as a polynomial in ℓ, m that does not involve m. So A + B = C, the degrees are the same, and rad(abc) = rad(ABC)(ℓ). The converse direction is the same substitution read backwards. ∎

**Corollary 7 (MathOverflow 112662, parts 1 and 3, unconditionally).** Let a, b, c ∈ Z[x, y] satisfy abc ≠ 0, a relatively prime to b, and a + b = c.

(i) If xy | rad(abc), then deg rad(abc) ≠ deg c + 1.

(ii) If k ∈ Z \ {0} and x^4 + k y^4 | abc, then deg rad(abc) ≠ deg c + 1.

No hypothesis on the rank of v^2 = u^4 + k is needed.

*Proof.* Suppose deg c < N. Then by Corollary 4, deg rad ≥ N + 1 ≥ deg c + 2, so equality with deg c + 1 is impossible. Otherwise deg c = N, and deg rad = deg c + 1 is the equality case of Theorem 6, so every irreducible factor of abc lies in Q[ℓ].

(i) x and y would both lie in Q[ℓ]. A linear element of Q[ℓ] is a constant multiple of ℓ plus a constant, so x and y would both be multiples of ℓ, which is impossible.

(ii) x^4 + k y^4 is homogeneous and squarefree. Over Q̄ its four linear factors x − ζy, with ζ^4 = −k, are distinct. Every irreducible factor of x^4 + k y^4 over Q divides abc, so it lies in Q[ℓ]. A homogeneous element of Q[ℓ] has the form λℓ^r, so each such factor is a constant multiple of ℓ. Then x^4 + k y^4 = λℓ^4, which contradicts squarefreeness. ∎

**Remark (part 2).** The third configuration in MathOverflow 112662 has xy(x^2 − y^2 − 1) | rad(abc) and deg rad = deg c + 2. The Lean proof in lefttosolve2/open-math-agents PR #212212 settles it with the same Wronskian: there deg U_i ≤ 1 and the eigen-equations for x, y and the conic force U = 0. We did not re-derive that case; Theorem 6 covers the sub-case deg c = N − 1 only.

## 4. Consequence for the abc heuristic in the question

The question's heuristic substitutes integers into an identity with equality, so that factors such as x and y make the radical smaller, and hopes to obtain abc counterexamples. By Theorem 6 every equality identity is a one-variable identity A(t) + B(t) = C(t) evaluated at t = ux + vy. Its integer specialisations are therefore specialisations of one-variable polynomials. Two non-parallel factors such as x and y, or any non-linear irreducible factor, cannot occur in such an identity. So in the equality case, the radical gains nothing from the second variable.

Status: written proof, not independently audited.
