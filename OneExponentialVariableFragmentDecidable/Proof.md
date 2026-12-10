# Proofs: the one-exponential-variable fragment of R_exp is decidable

Status: PROVED for the fragment F_1 defined below, unconditionally. The only transcendence input is the Hermite–Lindemann theorem. Schanuel's Conjecture remains open. Sections 4–5 show why the method stops exactly where open transcendence problems begin.

## 1. The fragment

Fix a nonconstant p ∈ Q[x]. **F_1(p)** is the set of L_exp-sentences of the form

Q x ψ(x, exp(p(x))),  Q ∈ {∃, ∀},

where ψ(x, y) is an arbitrary first-order formula of ordered rings with integer coefficients. ψ may quantify over further real variables, but exp is applied only to p(x), for the single outermost variable x. F_1 is the union over p, closed under Boolean combinations. The case p(x) = qx with q ∈ Q covers the terms exp(q_1 x), …, exp(q_k x): with N a common denominator, x = N x′ turns each into a power of exp(x′), and negative powers are cleared by multiplying by a power of the positive quantity exp(x′).

**Theorem 1.** Truth in (R, exp) of sentences in F_1 is decidable.

## 2. Reduction to a sign-vector problem

By Tarski's effective quantifier elimination, ψ(x, y) is equivalent to a computable quantifier-free Boolean combination of conditions h_j(x, y) ⋈ 0, with h_j ∈ Z[x, y] and ⋈ ∈ {<, =, >}. Factor all the h_j in Q[x, y] and let f_1, …, f_m be the pairwise non-associate irreducible factors, scaled to be primitive in Z[x, y]. Put φ_k(x) := f_k(x, exp(p(x))). The sign of each h_j(x, exp p(x)) is a product of signs of the φ_k. Hence ∃x ψ holds iff some sign vector

σ(x) = (sgn φ_1(x), …, sgn φ_m(x)) ∈ {−, 0, +}^m

realised by a real x satisfies the Boolean condition, and ∀x ψ is the negation of ∃x ¬ψ. So it suffices to **compute the finite set of sign vectors realised on R**.

## 3. Lemmas

Write D for the derivation of Q[x, y] with D(x) = 1 and D(y) = p′(x)·y, so that (d/dx) f(x, exp p(x)) = (Df)(x, exp p(x)). Write Z_p for the set of real roots of p. These are finitely many algebraic numbers, and exp(p(α)) = 1 for α ∈ Z_p.

**Lemma A (not identically zero; finitely many zeros).** For f ≠ 0, φ_f(x) = f(x, exp p(x)) is not identically zero, and it has finitely many real zeros.

*Proof.* exp(p(x)) is transcendental over C(x), because a nonconstant algebraic function has polynomial growth along the real axis or poles, while exp(p(x)) grows or decays faster than any power. So φ_f ≢ 0. φ_f is real-analytic and definable in the o-minimal structure R_exp (Wilkie). Its zero set is a definable subset of R with empty interior, hence finite. (An elementary alternative: for p linear the Pólya–Rolle count gives at most Σ_j (deg a_j + 1) − 1 zeros for φ = Σ_j a_j(x) e^{jx}.) ∎

**Lemma B (invariant curves).** If f ∈ Q[x, y] is irreducible and f divides Df, then f is an associate of y.

*Proof.* Write f = Σ_{j=0}^{d} a_j(x) y^j. Then Df = Σ_j (a_j′ + j p′ a_j) y^j, so deg_y Df ≤ d. Hence Df = λ f with λ ∈ Q[x]. Comparing coefficients, a_j′ + j p′ a_j = λ a_j for every j. For each j with a_j ≠ 0, this gives a_j′ / a_j = λ − j p′, a polynomial. But a_j′ / a_j → 0 as x → ∞ (or vanishes when a_j is constant). A polynomial tending to 0 is 0, so a_j is constant and λ = j p′. Since p′ ≠ 0, j is determined by λ, so exactly one coefficient is nonzero, and f = c y^j. Irreducibility gives j = 1. ∎

**Lemma C (zeros off Z_p are transcendental and simple; distinct factors share zeros only on Z_p).** Let f, g ∈ Z[x, y] be irreducible and non-associate.
1. If deg_y f = 0, the zeros of φ_f are the real roots of f(x), which are algebraic.
2. If deg_y f ≥ 1 and α ∉ Z_p is a zero of φ_f, then α is transcendental, unless f is an associate of y, in which case φ_f has no zeros at all.
3. In the situation of 2, φ_f′(α) ≠ 0.
4. If α ∉ Z_p, then φ_f(α) = φ_g(α) = 0 is impossible.

*Proof.* (2) Suppose α is algebraic and α ∉ Z_p. Then p(α) is a nonzero algebraic number, so exp(p(α)) is transcendental (Hermite–Lindemann). Since f(α, exp p(α)) = 0 and the coefficients of f(α, Y) are algebraic, f(α, Y) ≡ 0. So the minimal polynomial of α over Q divides f in Q[x][y], and by irreducibility f is that minimal polynomial, contradicting deg_y f ≥ 1.
(3) If f is an associate of y, then φ_f = c·exp(p) has no zeros. Otherwise f ∤ Df by Lemma B. Since f is irreducible, f and Df are coprime in Q[x, y]. Since deg_y f ≥ 1, the resultant R(x) = Res_y(f, Df) ∈ Q[x] is not the zero polynomial. If Df has y-degree 0, use instead the polynomial Df itself, which is nonzero. R lies in the ideal (f, Df), so a common zero (α, exp p(α)) gives R(α) = 0, and α is algebraic. This contradicts (2). Hence φ_f′(α) = (Df)(α, exp p(α)) ≠ 0.
(4) If both have deg_y ≥ 1, then Res_y(f, g) ≢ 0 vanishes at α, so α is algebraic, contradicting (2). If deg_y g = 0, then α is algebraic by (1), and (2) applied to f gives a contradiction. If both have deg_y = 0, distinct irreducible polynomials in Z[x] have no common root. ∎

**Lemma D (exact data on the special points).** Let α be real algebraic, given exactly by its minimal polynomial and an isolating interval.
1. If α ∈ Z_p, then φ_f^{(k)}(α) = (D^k f)(α, 1) is an exactly computable real algebraic number. So the order of vanishing m_f(α) and the sign of the first nonzero derivative are computable. m_f(α) < ∞ by Lemma A.
2. If α ∉ Z_p and deg_y f ≥ 1, then φ_f(α) ≠ 0 by Lemma C(2), and its sign is computable by refining interval enclosures until 0 is excluded.

*Proof.* (1) exp(p(α)) = 1, and the derivatives of φ_f are D^k f evaluated along the curve. (2) As stated. ∎

**Lemma E (bound on the zeros).** A rational B such that every zero of every φ_k lies in (−B, B) is computable.

*Proof.* Write f = Σ_j a_j(x) y^j. As x → +∞, either exp p(x) → ∞, in which case the term with the largest j having a_j ≠ 0 dominates, or exp p(x) → 0, in which case the smallest such j dominates. Either way, explicit inequalities of the form |a_J(x)| ≥ 1 and exp(|p(x)|) ≥ (d + 1)·max_{j≠J} |a_j(x)| hold beyond a computable point, using exp(t) ≥ t^N / N! for t ≥ 0. The same holds for x → −∞. Then φ_f has constant nonzero sign beyond those points. ∎

## 4. The algorithm (proof of Theorem 1)

1. Compute B (Lemma E) and the exact algebraic sets Z_p ∩ (−B, B) and A := {real roots of the factors with deg_y = 0}.
2. *Special points.* For each α ∈ Z_p ∪ A, compute σ(α) exactly with Lemma D: decide each sign of φ_k(α) by D(1) if α ∈ Z_p; for α ∈ A \ Z_p use D(2), or exact vanishing when f_k is the factor with root α.
3. *Neighbourhoods of the points of Z_p.* For α ∈ Z_p and each k with φ_k(α) = 0, let m = m_k(α). Find a rational δ > 0 such that interval evaluation shows φ_k^{(m)} = (D^m f_k)(x, exp p(x)) ≠ 0 on [α − δ, α + δ]. Such δ exists because φ_k^{(m)}(α) ≠ 0. By Rolle, φ_k has at most m zeros, counted with multiplicity, in that interval, and α already accounts for m of them, so α is the only zero there. Use a common δ for all k, also separating the points of Z_p ∪ A from each other.
4. *Generic zeros.* On each closed component I of [−B, B] minus the open δ-neighbourhoods of Z_p, minus small neighbourhoods of the points of A (handled as in step 3 with m = 1 when α ∉ Z_p: there φ_k(α) ≠ 0 by Lemma D(2) unless deg_y f_k = 0, and such factors are constant in sign away from their roots), every zero of every φ_k with deg_y f_k ≥ 1 is simple (Lemma C(3)). Bisect I. A subinterval is discarded once interval evaluation excludes 0 for φ_k, and accepted as containing exactly one zero once a Krawczyk/interval-Newton test succeeds. Near a simple zero the test succeeds on small enough intervals, and away from zeros the exclusion succeeds, so the process terminates (Lemma A ensures finitely many zeros).
5. *Order and signs at generic zeros.* Isolating intervals of zeros of different φ_k are disjoint after refinement (Lemma C(4)). At a generic zero β of φ_k, every other φ_l(β) is nonzero, and its sign is obtained by refining β's interval until φ_l's enclosure excludes 0.
6. *Between zeros.* Sort all special points and generic zeros. In each open gap, including (−∞, first) and (last, ∞), pick a rational r ∉ Z_p ∪ A. Then φ_k(r) ≠ 0 for all k: either deg_y f_k ≥ 1 and r is algebraic, so Lemma C(2) applies, or f_k ∈ Z[x] with f_k(r) ≠ 0. Its sign is computable. By continuity σ is constant on each gap.
7. Output the realised sign vectors, and evaluate the Boolean condition from §2. ∎

## 5. Honesty tests

The algorithm decides, for example:
- P(e) = 0 for P ∈ Z[t], via ∃x (x = 1 ∧ P(exp x) = 0) with p(x) = x. This is consistent with Hermite's theorem: e is transcendental, and the algorithm always answers "false" for P ≠ 0.
- P(log 2) = 0, via ∃x (exp x = 2 ∧ P(x) = 0). Consistent: log 2 is transcendental.
- P(e^{√2}) = 0 and sign questions such as e^{√2} > 4.1132…, via x² = 2, x > 0. Consistent: Hermite–Lindemann.

It never decides a question about two independent exponential values. A sentence in F_1 evaluates exp at points of a single one-parameter curve (x, exp p(x)), and the semialgebraic ψ cannot transport a second value exp(p(x′)). Every constant it touches is of the form exp(p(α)) with α algebraic, or a transcendental zero of a single φ_f, and Lemma C needs only Hermite–Lindemann. In particular it says nothing about e + π (π is not in play), e^e, log 2 · log 3 or e·π.

## 6. The frontier: two exponentiated values encode open problems

**Proposition 2.** Let F_2^flat be the set of existential sentences ∃x_1 ∃x_2 ∃z θ, with θ a single equation that is polynomial in x_1, x_2, z, exp(x_1), exp(x_2). Exponentials are applied to two variables, with no nesting. Let F_2^nest be the existential sentences with one nested occurrence exp(exp(x)). Then:
1. For every P ∈ Z[s, t], the sentence ∃x_1 ∃x_2 [(exp x_1 − 2)² + (exp x_2 − 3)² + P(x_1, x_2)² = 0] lies in F_2^flat and is true iff P(log 2, log 3) = 0.
2. For every P ∈ Z[t], ∃x [(x − 1)² + P(exp(exp x))² = 0] lies in F_2^nest and is true iff P(e^e) = 0.

*Proof.* Immediate from the definitions and positivity of the summands. ∎

**Consequence.** A uniform decision procedure for F_2^flat would decide, instance by instance, every polynomial relation between log 2 and log 3. Their algebraic independence is open: it would follow from SC, and it is a known open case beyond Baker's theorem, which gives only linear independence over Q̄. Likewise F_2^nest contains all the instances "P(e^e) = 0", and the transcendence of e^e is open. Such a procedure would not prove these independence statements. It would make them Π⁰₁ statements with decidable instances. So any proof that F_2 is decidable would need new transcendence input, at least in the form of the uniform zero recognition of RealExponentialDecidabilityIsZeroRecognition. The boundary between F_1 and F_2 is exactly the boundary between Hermite–Lindemann and the open cases of Schanuel's Conjecture.

## 7. The constant problem at depth one

**Proposition 3 (classical).** Given algebraic numbers a_1, …, a_r, α_1, …, α_r (minimal polynomials plus isolating boxes), it is decidable whether Σ a_i exp(α_i) = 0.

*Proof.* Group equal exponents. Equality of algebraic numbers is decidable. By the Lindemann–Weierstrass theorem in Baker's form, the sum is zero iff every grouped coefficient Σ_{α_i = β} a_i vanishes. ∎

Depth two, with exp applied to expressions that already contain exp, includes e^e, so it is open for the reason given in §6.
