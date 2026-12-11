# Videla's Lemma 2.1 in characteristic 2: what it actually defines

Throughout, F is a finite field of characteristic 2, K = F(t), and ℘(w) = w² + w. The set ℘K = {w² + w : w ∈ K} is an additive subgroup of K, because ℘ is additive in characteristic 2.

## 0. The statement under audit

MathOverflow 303716 quotes Lemma 2.1 of C. Videla, *Hilbert's tenth problem for rational function fields in characteristic 2*, Proc. AMS 120 (1994):

> For x ∈ F(t): x ∈ {t^(2^s) : s ≥ 1} if and only if there are u, v, w, s ∈ F(t) with
> (1) x + t = u² + u, (2) u = w² + t, (3) x⁻¹ + t⁻¹ = v² + v, (4) v = s² + t⁻¹.

The Lean statement of Left to Solve problem mo-303716 (lefttosolve2/open-math-agents PR #215855) is the negation of the universally quantified biconditional:

`¬ ∀ F [Field F] [Fintype F] [CharP F 2] (x : RatFunc F), (∃ n ≥ 1, x = X^(2^n)) ↔ ∃ u v w s, (1) ∧ (2) ∧ (3) ∧ (4)`,

with Lean's convention 0⁻¹ = 0. The Lean proof uses the asker's own witness over F = 𝔽₂:
x₀ = (t² + t⁶ + t¹⁴)/(1 + t⁸ + t¹²).

**Fidelity.** The statement is faithful to the lemma as quoted. The convention 0⁻¹ = 0 does not matter: x = 0 is in neither set (Lemma 2 below).

**Novelty.** None. The counterexample is in the MathOverflow question itself (2018). According to the asker, Videla's paper also gives a counterexample to (1) and (3) alone.

We do not have access to Videla's paper. We rely on the quotation in MathOverflow 303716.

## 1. What the equations define

**Lemma 1.** For x ∈ K, the system (1)–(4) is solvable if and only if x = y² for some y in

  Y := { y ∈ K^× : y + t ∈ ℘K and y⁻¹ + t⁻¹ ∈ ℘K }.

This holds under either convention for 0⁻¹.

*Proof.*
- **(1)–(2).** Substituting (2) into (1) gives x + t = w⁴ + t² + w² + t, that is, x = (w² + w + t)². Conversely, if x = (t + ℘(w))², then u := w² + t satisfies (1) and (2).
- **(3)–(4).** In the same way, they say x⁻¹ = (s² + s + t⁻¹)².
- **Putting them together.** Frobenius y ↦ y² is injective on K. So x = y² with y = t + ℘(w), and x⁻¹ = (y⁻¹)², which forces y⁻¹ = t⁻¹ + ℘(s).
- **The case x = 0.** With 0⁻¹ = 0, the first half would force t = ℘(w), and Lemma 2 rules this out.

So the solution set is exactly {y² : y ∈ Y}. ∎

So equations (2) and (4), which the lemma adds to Pheidas's odd-characteristic template, only say that x is the Frobenius image of an element satisfying the template (1)+(3). They cannot exclude any y that the template alone admits.

**Lemma 2 (poles).** Let w ∈ K have a pole of order k ≥ 1 at a place P. Then ℘(w) has a pole of order exactly 2k at P. Hence every element of ℘K has even pole order at every place. In particular:
- t ∉ ℘K;
- c + t ∉ ℘K for every constant c;
- every y ∈ Y is transcendental over F.

*Proof.* At P, w² has a pole of order 2k, which exceeds the pole order k of w. The element t has a simple pole at ∞, and so does c + t. If y = c were a constant, then c + t ∈ ℘K would contradict this. ∎

## 2. Y is a composition monoid

For y ∈ K transcendental over F, write φ_y : K → K for the F-embedding f(t) ↦ f(y). Composition is z ∘ y := φ_y(z). Let ι be the substitution t ↦ t⁻¹.

**Theorem A.**
(a) t ∈ Y and t² ∈ Y.
(b) If y, z ∈ Y, then z ∘ y ∈ Y.
(c) If y ∈ Y, then y² ∈ Y.
(d) If y ∈ Y, then ỹ := 1/(y ∘ ι) ∈ Y.
(e) deg(z ∘ y) = deg z · deg y, where deg is the degree of a rational function.

*Proof.* Every φ_y is a ring map. So φ_y(℘K) ⊆ ℘K, since φ_y(w² + w) = φ_y(w)² + φ_y(w).

(a) t + t = 0 ∈ ℘K. Also t² + t = ℘(t), and t⁻² + t⁻¹ = ℘(t⁻¹).

(b) First, z∘y + t = φ_y(z + t) + (y + t). Both summands lie in ℘K, and ℘K is a group. Second, 1/(z∘y) + t⁻¹ = φ_y(z⁻¹ + t⁻¹) + (y⁻¹ + t⁻¹), which lies in ℘K for the same reason. Here y is transcendental by Lemma 2, so φ_y is defined.

(c) y² + t = (y + t) + ℘(y). Likewise y⁻² + t⁻¹ = (y⁻¹ + t⁻¹) + ℘(y⁻¹).

(d) ỹ + t = φ_ι(y⁻¹ + t⁻¹), and ỹ⁻¹ + t⁻¹ = φ_ι(y + t).

(e) [K : F(z∘y)] = [K : F(y)] · [F(y) : F(z(y))], by Lüroth. ∎

## 3. A non-monomial element, and infinitely many counterexamples

Let h = 1 + t + t³ and h* = t³h(1/t) = 1 + t² + t³. Put

  y₀ := t·h²/h*² = (t + t³ + t⁷)/(1 + t⁴ + t⁶) ∈ 𝔽₂(t).

**Theorem B.** y₀ ∈ Y, with witnesses w = t³/(1 + t² + t³) and s = 1/(1 + t + t³).

*Proof.*
- **First condition.** y₀ + t = (t + t³ + t⁷ + t + t⁵ + t⁷)/(1 + t⁴ + t⁶) = (t³ + t⁵)/(1 + t⁴ + t⁶). Also w² + w = (t⁶ + t³(1 + t² + t³))/(1 + t² + t³)² = (t³ + t⁵)/(1 + t⁴ + t⁶). So y₀ + t = ℘(w).
- **Symmetry.** y₀ ∘ ι = (t⁻¹ + t⁻³ + t⁻⁷)/(1 + t⁻⁴ + t⁻⁶) = (t⁶ + t⁴ + 1)/(t⁷ + t³ + t) = 1/y₀.
- **Second condition.** Hence y₀⁻¹ + t⁻¹ = φ_ι(y₀ + t) = ℘(w ∘ ι), and w ∘ ι = t⁻³/(1 + t⁻² + t⁻³) = 1/(t³ + t + 1) = s. ∎

**Corollary B1.** Let F be any finite field of characteristic 2, and let k ≥ 1 and j ≥ 0. Then

  x_{k,j} := ((y₀^{∘k})^(2^j))²

satisfies (1)–(4) in F(t) but is not of the form t^(2^s). So Lemma 2.1 fails over every finite field of characteristic 2, and the set it defines contains infinitely many non-monomials. The Lean statement holds in the stronger form "for every F, the biconditional fails".

*Proof.*
- **It satisfies (1)–(4).** y₀ has coefficients in 𝔽₂ ⊆ F, and its witnesses do too, so y₀ ∈ Y over F. By Theorem A(b) and A(c), y := (y₀^{∘k})^(2^j) ∈ Y. By Lemma 1, x_{k,j} = y² satisfies (1)–(4).
- **It is not a power of t.** The degree of y is 7^k·2^j, which is not a power of 2. If x_{k,j} = t^(2^s), then y = t^(2^(s−1)) by injectivity of Frobenius, and that has degree 2^(s−1). ∎

The asker's witness is x_{1,0} = y₀² = (t² + t⁶ + t¹⁴)/(1 + t⁸ + t¹²). The witnesses u, v, w, s are recovered from Lemma 1.

**Remark (the reciprocal-pair family).** For any polynomial h with h(0) ≠ 0 and h* := t^(deg h)·h(1/t), the element y_h := t·h²/h*² satisfies y_h ∘ ι = 1/y_h. So y_h ∈ Y if and only if y_h + t = t·((h + h*)/h*)² lies in ℘K. The second condition comes for free from the first, by Theorem A(d). This explains the palindromic shape of the witness.

## 4. The witness is minimal over 𝔽₂ (finite computation)

**Membership test for ℘K over 𝔽₂.** Write f = n/d' in lowest terms.
- If f = ℘(c/e) with gcd(c, e) = 1, then f = (c² + ce)/e², and gcd(c² + ce, e²) = 1. So d' = e² must be a square.
- Conversely, with d' = d², the condition f ∈ ℘K says the 𝔽₂-linear equation c² + dc = n has a polynomial solution c.
- Any solution has deg c ≤ max(deg n / 2, deg d). Indeed, if deg c > deg d then deg n = 2·deg c.

So membership in ℘K is a finite linear-algebra problem over 𝔽₂.

**Computation.** We ran an exhaustive search (a short C++ program; polynomials over 𝔽₂ as bit masks; Gaussian elimination over 𝔽₂). It enumerated every y = a/b ∈ 𝔽₂(t) with gcd(a, b) = 1 and max(deg a, deg b) ≤ 12. The elements of Y found were exactly

  t, t², t⁴, t⁸, y₀.

So over 𝔽₂, y₀ is the unique non-monomial element of Y of degree ≤ 12. The asker's x₀ = y₀² (degree 14) is the counterexample of least degree to Lemma 2.1 over 𝔽₂.

This section is a finite machine check. Theorems A, B and C do not depend on it.

## 5. The undecidability theorem survives

**Theorem C (Eisenträger, arXiv math/0207029, Theorem 1.3 and abstract).** Let K be an algebraic function field of characteristic 2 whose constant field is finite. Then Hilbert's tenth problem over K is undecidable. In particular, this holds for F(t) with F finite of characteristic 2, with coefficients from the image of ℤ[t].

*How it applies, and why it is independent of Lemma 2.1.*
- **Hypotheses.** Eisenträger's Theorem 1.3 assumes that C, the algebraic closure of 𝔽₂ in K, has a quadratic extension. A finite field always does. It also assumes K = C_K(u, x) with u transcendental and x algebraic over C(u). Take u = x = t.
- **Her key step.** She defines the relation {(x, y) : ∃ s, y = x^(2^s)} existentially (her Theorem 3.12). For this she uses a different system: her Theorem 3.1 and Lemmas 3.4–3.9, which use an auxiliary set V of constants. She enlarges the constant field by a finite extension, which is harmless for undecidability (her Proposition 2.4 and the remark after it).
- **No use of Videla.** In the text we read, the only place she cites Videla 1994 is the historical introduction. The argument itself builds on Pheidas 1987, Shlapentokh 1996 and Shlapentokh 2000.

**Conclusion.** "H10(F(t)) is undecidable for F finite of characteristic 2" remains true. Only the 1994 proof route through Lemma 2.1 has a gap.

This matches the MathOverflow comment by H. Pasten: "even if that particular computation does not quite work there is enough technology in the field".

What we checked in arXiv math/0207029:
- the statements of Theorem 1.3, Theorem 3.1 and Theorem 3.12;
- the reduction in §1.1;
- the places where [Vid94] is cited.

We did not re-verify her Lemmas 3.4–3.9, or Shlapentokh's lemmas that she imports.

## 6. Effect on earlier packages in this repository

Three earlier packages cite Videla 1994 for characteristic 2:
- CurveLayerOverGlobalFunctionFields;
- HilbertTenthCompleteForFinitelyGeneratedRings;
- PlainHilbertTenthOverFiniteFieldFunctionFields.

Each uses it only to say that H10 is undecidable over the global function fields of characteristic 2. Theorem C gives that statement independently, so none of their conclusions changes. The citation for characteristic 2 should read "Eisenträger 2003 (arXiv math/0207029); the original proof in Videla 1994 relies on Lemma 2.1, which is false as stated (MathOverflow 303716)".

## 7. Open questions

1. Is Y generated by t², y₀ and the involution of Theorem A(d), under composition? Over 𝔽₂, the degrees seen so far are only 2^a·7^b.
2. For which h does the reciprocal-pair element y_h lie in Y? Up to degree 12, only h = 1 + t + t³ gives a non-monomial.
3. Is there a short repair of Lemma 2.1 over F(t) itself, without enlarging the constant field? That is, an explicit existential definition of {t^(2^s)} with a few unknowns, in the spirit of Pheidas's odd-characteristic lemma.
