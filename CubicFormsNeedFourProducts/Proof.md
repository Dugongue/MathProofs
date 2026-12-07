# Three products never compute an irreducible cubic

Informal written proof. Not independently audited. Elementary; no computation and no quoted results beyond
unique factorisation in polynomial rings.

## 0. Setting and statement

A **straight-line program with r products** over Q in unknowns x = (x_1, …, x_k) is a sequence

 m_i = A_i · B_i (i = 1, …, r),

where A_i, B_i are affine combinations (rational coefficients) of 1, x_1, …, x_k, m_1, …, m_{i−1}. It **computes**
every affine combination of 1, x, m_1, …, m_r. Additions and scalar multiples are free. This is the definitional
fragment of H_r: each product constraint defines a fresh unknown that is otherwise used only linearly.

For a polynomial F write F_d for its homogeneous part of degree d.

**Theorem 1.** If F has degree 3 and is computed by a straight-line program with at most 3 products, then the cubic
form F_3 is reducible over Q (it has a rational linear factor).

**Corollary 2.** No straight-line program with 3 products computes a polynomial of the form
x³ + y³ + z³ + (terms of degree ≤ 2), nor any polynomial whose cubic part becomes x³ + y³ + z³ after a rational
linear change of variables. The encoding of sums of three cubes with 4 products,

 x³ + y³ + z³ = w³ − 3(x + y)(y + z)(z + x), w = x + y + z,

(products w·w, (w²)·w, (x + y)(y + z), and that times (z + x)) is optimal among straight-line encodings.

*Proof of Corollary 2.* x³ + y³ + z³ is irreducible over Q: a rational linear factor would give a line on the
smooth plane cubic x³ + y³ + z³ = 0. Irreducibility is invariant under linear changes of variables. □

**Corollary 3 (exact description).** A nonzero cubic form f over Q is the cubic part of a polynomial computed with
3 products iff f = L·(a·ℓ_1ℓ_2 + b·ℓ_3ℓ_4) for rational linear forms L, ℓ_i and rational a, b.
*If:* m_1 = ℓ_1ℓ_2, m_2 = ℓ_3ℓ_4, m_3 = L·(a m_1 + b m_2). *Only if:* this is what the case analysis in §2 produces
(Case I gives α·L with α = c_3q_1 + d_3q_2; Cases II and III give q_1·L′ = ℓ_1·(ℓ′_1L′), which is of the stated form
with b = 0; when the program degenerates to 2 products, the only cubic contribution is c_2q_1ℓ′_2 from
m_2 = (c_2m_1 + λ_2)λ′_2, again of this form, since c_2c′_2 ≠ 0 would leave an uncancelled degree-4 term).

## 1. Two products

**Lemma 4.** If F has degree 3 and is computed with at most 2 products, then F_3 has a rational linear factor.

*Proof.* Let m_1 = λ_1λ′_1 with λ_1, λ′_1 affine in x, with linear parts ℓ_1, ℓ′_1. If both are 0, m_1 is a constant
and F is computed with one product of affine forms in x, so deg F ≤ 2. Say ℓ_1 ≠ 0 and restrict to the affine
hyperplane H = {λ_1 = 0}. There m_1 = 0, so m_2 = A_2B_2 is a product of two affine functions on H and F|_H has
degree ≤ 2. Parametrising H as p + v with v ∈ ker ℓ_1, the cubic part of v ↦ F(p + v) is F_3(v). Hence F_3
vanishes on ker ℓ_1, so ℓ_1 divides F_3. □

## 2. Proof of Theorem 1

Let the products be m_1, m_2, m_3, and F = μ_1m_1 + μ_2m_2 + μ_3m_3 + (affine in x). If μ_3 = 0 and m_3 is not
used, or if any product is an affine combination of earlier quantities, F is computed with ≤ 2 products and Lemma 4
applies. Write

 m_1 = λ_1λ′_1, top part q_1 = ℓ_1ℓ′_1;
 m_2 = (c_2m_1 + λ_2)(c′_2m_1 + λ′_2);
 m_3 = A_3B_3, A_3 = c_3m_1 + d_3m_2 + λ_3, B_3 = c′_3m_1 + d′_3m_2 + λ′_3,

with λ's affine in x and rational c, d. If q_1 = 0 then m_1 is affine in x and Lemma 4 applies. So deg m_1 = 2.
Note μ_3 ≠ 0 may be assumed, since otherwise m_3 is unused. All "top parts" below are the highest-degree
homogeneous parts; the polynomial ring is a domain, so the top part of a product is the product of the top parts.

**Case I: c_2 = c′_2 = 0.** Then m_2 = λ_2λ′_2 has degree ≤ 2. A_3, B_3 have degree ≤ 2, with degree-2 parts
α = c_3q_1 + d_3q_2 and β = c′_3q_1 + d′_3q_2 (q_2 = ℓ_2ℓ′_2). Nothing else in F has degree 4, so the degree-4 part
μ_3αβ of F vanishes: α = 0 or β = 0, say β = 0. Then B_3 has degree ≤ 1 with linear part L, and
F_3 = μ_3·α·L (or F_3 = 0 if α = 0 or L = 0). Reducible.

**Case II: exactly one of c_2, c′_2 is nonzero,** say c_2 ≠ 0 = c′_2. If ℓ′_2 = 0 then m_2 is an affine combination
of m_1 and constants and Lemma 4 applies. Otherwise deg m_2 = 3 with top part c_2q_1ℓ′_2.
- d_3 ≠ 0 ≠ d′_3: m_3 has degree 6 and nothing cancels it. Impossible.
- d_3 ≠ 0 = d′_3 (or symmetrically): deg m_3 = 3 + deg B_3, and only m_3 can have degree > 3, so B_3 is a constant
 b. Then m_3 = b·A_3 is an affine combination of m_1, m_2 and x; Lemma 4.
- d_3 = d′_3 = 0: A_3, B_3 ∈ span(m_1, affine), so the degree-4 part of m_3 is c_3c′_3q_1², which must vanish:
 c_3c′_3 = 0, say c′_3 = 0, so B_3 = λ′_3 is affine. The cubic part of m_3 is c_3q_1ℓ′_3. Hence
 F_3 = q_1·(μ_2c_2ℓ′_2 + μ_3c_3ℓ′_3), divisible by ℓ_1.

**Case III: c_2c′_2 ≠ 0.** Write m_1 = q_1 + ℓ_m + const. Then m_2 has degree 4, top part c_2c′_2q_1², and cubic part
q_1·L_2 with L_2 = 2c_2c′_2ℓ_m + c_2ℓ′_2 + c′_2ℓ_2.
- d_3 ≠ 0 ≠ d′_3: degree 8, nothing cancels. Impossible.
- d_3 ≠ 0 = d′_3 (or symmetrically): deg m_3 = 4 + deg B_3 and only m_2 can cancel degree 4, so B_3 is a constant;
 m_3 is an affine combination of earlier quantities; Lemma 4.
- d_3 = d′_3 = 0: A_3B_3 = c_3c′_3m_1² + m_1(c_3λ′_3 + c′_3λ_3) + λ_3λ′_3, whose cubic part is
 q_1·(2c_3c′_3ℓ_m + c_3ℓ′_3 + c′_3ℓ_3). Hence F_3 = q_1·(μ_2L_2 + μ_3(2c_3c′_3ℓ_m + c_3ℓ′_3 + c′_3ℓ_3)), divisible
 by ℓ_1.

In every case F_3 is reducible or F has degree ≤ 2. □

*Remark.* The proof shows more: with 3 products, F_3 is either divisible by a linear factor of q_1 = ℓ_1ℓ′_1 (the
first product), or equals α·L with α in the pencil spanned by the top parts of the first two products.

## 3. What this does and does not say about H_3

- It covers every H_3 encoding of "x³ + y³ + z³ = k" in which the three product constraints are definitions (each
 product value a fresh unknown used linearly elsewhere) and the three cubes appear through a polynomial identity.
 Such encodings do not exist; the known one uses 4 products, so sums of three cubes are in H_4 and not in the
 definitional fragment of H_3.
- It does not cover encodings with genuine product equations (where a product value is constrained by a relation
 that is not a definition), nor encodings through a different variety whose integer points correspond to those of
 the cubic surface. Whether sums of three cubes lie in H_3 stays OPEN.
- Congruent numbers are untouched: their natural encodings are intersections of two quadrics (Proposition 8 of
 ThreeProductSystemsStrata), with cubic part irrelevant; the open point there is the nonvanishing condition Y ≠ 0.

## 4. Side remark on the cost of positivity (two products)

In the normal form of BilinearUsesAndIsotopes (Lemma 1.6), an instance with two products has exact rank e ∈ {0, 1, 2}.
For defining N ⊂ Z with two products: e = 0 is the straight-line case, impossible by Proposition B of the package
ProductThresholdSignSavings; e = 2 is a closed system, which by Theorem 1 of ThreeProductSystemsStrata is a finite
union of one-product instances, and by the classification in Lemma 0.5(b) of MultiplicativeComplexityThresholds each
of these has an image in Z that is finite, of density zero, or unbounded below; a finite union of such sets is not N.
So τ_+ = 2 would have to come from e = 1: a quadratic polynomial (whose quadratic part lies in the pencil of the two
products) restricted to the integer points of one quadric α a_1b_1 + β a_2b_2 = ψ. That case is OPEN.

## 5. Sources

- Elementary. The substitution idea (kill a product by restricting to a hyperplane) is the classical substitution
 method of V. Ya. Pan for lower bounds on multiplicative complexity; the degree bookkeeping is standard.
- Repository packages: MultiplicativeComplexityThresholds (Lemma 0.4, Lemma 0.5), ThreeProductSystemsStrata
 (Theorem 1, Proposition 8), ProductThresholdSignSavings (Proposition B), BilinearUsesAndIsotopes (Lemma 1.6).
