import Mathlib.Data.Nat.Prime.Defs
import Mathlib.RingTheory.PowerSeries.Derivative
import Mathlib.RingTheory.PowerSeries.Order

namespace CompressedBinomialDifference

/-- A larger Euler period can interfere at only one prime multiple. -/
theorem prime_multiple_period {d₀ d p : ℕ} (h₀ : 0 < d₀) (hlt : d₀ < d)
    (hp : Nat.Prime p) : d ∣ p * d₀ ↔ d / d.gcd d₀ = p := by
  let g := d.gcd d₀
  have hg : 0 < g := Nat.gcd_pos_of_pos_right _ h₀
  have hd : d / g * g = d := Nat.div_mul_cancel (Nat.gcd_dvd_left d d₀)
  have hd₀ : d₀ / g * g = d₀ := Nat.div_mul_cancel (Nat.gcd_dvd_right d d₀)
  have hne : d / g ≠ 1 := by
    intro heq
    have hle : g ≤ d₀ := Nat.gcd_le_right d h₀
    rw [heq, one_mul] at hd
    omega
  have hco : Nat.Coprime (d / g) (d₀ / g) := Nat.coprime_div_gcd_div_gcd hg
  calc
    d ∣ p * d₀ ↔ d / g * g ∣ (p * (d₀ / g)) * g := by rw [hd, mul_assoc, hd₀]
    _ ↔ d / g ∣ p * (d₀ / g) := Nat.mul_dvd_mul_iff_right hg
    _ ↔ d / g ∣ p := ⟨hco.dvd_of_dvd_mul_right, fun h => dvd_mul_of_dvd_left h _⟩
    _ ↔ d / g = p := (Nat.dvd_prime hp).trans ⟨fun h => h.resolve_left hne, Or.inr⟩

open PowerSeries

/-- Multiplication by a normalized series preserves the first disagreement. -/
theorem order_mul_normalized (f g : PowerSeries ℚ) (hg : constantCoeff g = 1) :
    (f * g).order = f.order := by
  have hzero : g.order = (0 : ℕ) := by
    rw [order_eq_nat]
    constructor
    · simp [coeff_zero_eq_constantCoeff_apply, hg]
    · omega
  simpa [hzero] using (order_mul f g)

/-- Multiplying the derivative by X preserves a positive first disagreement
with the constant series one over the rationals. -/
theorem order_euler_derivative (f : PowerSeries ℚ) (n : ℕ) (hn : 0 < n)
    (hf : (f - 1).order = (n : ENat)) : (X * derivative ℚ f).order = (n : ENat) := by
  have hc (i : ℕ) (hi : 0 < i) :
      coeff i (X * derivative ℚ f) = coeff i (f - 1) * (i : ℚ) := by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hi.ne'
    rw [coeff_succ_X_mul, coeff_derivative]
    simp [Nat.succ_eq_add_one]
  rw [order_eq_nat] at hf ⊢
  constructor
  · rw [hc _ hn]
    exact mul_ne_zero hf.1 (by exact_mod_cast hn.ne')
  · intro i hi
    by_cases hi₀ : i = 0
    · simp [hi₀]
    · rw [hc i (Nat.pos_of_ne_zero hi₀), hf.2 _ hi, zero_mul]

end CompressedBinomialDifference

#print axioms CompressedBinomialDifference.prime_multiple_period
#print axioms CompressedBinomialDifference.order_mul_normalized
#print axioms CompressedBinomialDifference.order_euler_derivative

/-!
# Leading terms of differences of compressed binomial products

Given an explicit list of rational binomials in \(n\) variables, each with its factor multiplicity written in binary, a product can have enormous degree and coefficient height. Take two such products, allowing a rational scalar multiplier on each, and subtract them. For an input integral weight vector, the largest surviving exponent in weighted-lexicographic order can be computed in deterministic polynomial bit time. The same algorithm detects an identically zero difference. It returns the leading coefficient exactly as an arithmetic expression of polynomial size using powers with binary exponents. The exponent vectors of the binomial monomials are themselves given in binary, and the number of variables is part of the input.

For the order, compare the integral weight first and use ordinary descending lexicographic order to break ties. Pick an integer base \(B\ge2\) larger than every possible exponent coordinate in the expanded products. An upper bound follows by adding the per-factor coordinate maxima multiplied by the input multiplicities. Put \(W=B^n\) and encode an exponent vector \(\alpha\) by
\[
\lambda(\alpha)=W\langle w,\alpha\rangle+\sum_{j=1}^n\alpha_jB^{n-j}.
\]
All integers here have polynomial bit length. The radix part ranges from zero to \(W-1\), so the encoding is injective on the possible support, preserves the order, and can be decoded from the least nonnegative residue modulo \(W\). The substitution \(X_j\mapsto t^{Ww_j+B^{n-j}}\) uses Laurent monomials if necessary.

Discard factors of multiplicity zero and inspect any monomials or factors with coinciding terms exactly. A zero factor of positive multiplicity makes its entire product zero. For each nonzero product after substitution, remove the higher Laurent power of each binomial and its coefficient, raised to the corresponding multiplicity. This gives an expression \(C_i t^{D_i}F_i(t^{-1})\) with \(F_i(0)=1\), where \(C_i\) is a product of rational scalars with binary powers. Each \(F_i(z)\) is a product of factors \((1+c z^d)^e\) with \(d>0\), \(c\ne0\), and \(e>0\). If either product is zero or \(D_1\ne D_2\), the largest surviving exponent and its coefficient are immediate. If the \(D_i\) agree, compare \(C_1,C_2\) exactly.

The comparison takes polynomial bit time without expanding the powers. Compute the sign of \(C_1/C_2\) by the parity of the exponents on negative factors. For its absolute value, write a product of positive integer bases with signed binary exponents, and drop units. Combine equal bases. When two distinct bases \(u,v\) have common divisor \(g=\gcd(u,v)>1\), replace them by \(u/g,v/g,g\), giving \(g\) the sum of their exponents and retaining the original exponents on the quotients. Merge coincident bases and discard units or zero exponents. The product of the distinct bases drops by at least a factor of two at each step, so the number of steps is bounded by the initial sum of base bit lengths. Base lengths never increase, and adding exponents increases their maximum bit length by at most one per step. At the end the bases are coprime in pairs. Such a product equals one precisely when every surviving exponent is zero, by prime valuations. Thus the comparison is exact. If the coefficients differ, output their difference as an expression and decode the common \(D_i\).

It remains to handle equal highest exponents \(D\) and equal leading coefficients \(C\). The reversed normalized difference is \(F_1-F_2\). Put \(R=F_1/F_2\), viewed as a formal series of constant term one. Use \(1+c z^d=(1-c^2z^{2d})/(1-cz^d)\) when \(c>0\), and \(1+c z^d=1-(-c)z^d\) otherwise. Collect the equal pairs \((a,d)\) in the resulting expression
\[
R(z)=\prod_{j=1}^s(1-a_j z^{d_j})^{m_j}
\]
with distinct pairs, positive rational \(a_j\), positive integer \(d_j\), and nonzero signed integer \(m_j\). An empty list gives equality of the products. The following finite search also proves that a nonempty list cannot represent one. Its bound depends on the number of records, even when the multiplicities have enormous numerical value.

Let \(d_0=\min_jd_j\), and put \(G=-zR'/R\). Its coefficient at degree \(v>0\) is
\[
\Gamma_v=\sum_{d_j\mid v}m_jd_j a_j^{v/d_j}.
\]
If \(R-1\) first differs from zero at degree \(\nu>0\) with coefficient \(u\), then \(G\) first differs at the same degree with coefficient \(-\nu u\). Suppose \(r\) records use \(d_0\). Every other record rules out at most one prime \(p\) in the test \(v=pd_0\), since \(d_j\mid p d_0\) is equivalent to \(d_j/\gcd(d_j,d_0)=p\). Among the first \(s\) primes there are therefore at least \(r\) good primes. On each, \(\Gamma_{p d_0}/d_0=\sum_{d_j=d_0}m_j a_j^p\). An \(r\)-term sum of real exponentials with distinct positive bases and nonzero coefficients has at most \(r-1\) distinct real zeros. To see this, divide out the smallest-base exponential, differentiate, and apply Rolle's theorem and induction. Therefore some coefficient in this prime bank survives.

The \(s\)-th prime is at most \(16s^2\). For even \(x\), \(\binom{x}{x/2}\ge 2^x/(x+1)\), and the contribution of each prime to this binomial coefficient is at most \(x\). Indeed at each level \(p^j\) the difference \(\lfloor x/p^j\rfloor-2\lfloor (x/2)/p^j\rfloor\) is zero or one. Thus \(x^{\pi(x)}\ge 2^x/(x+1)\); substituting \(x=16s^2\) gives \(\pi(x)\ge s\). This proves the bound without any search for primes.

To find the *first* surviving coefficient, assemble the dictionary for all \(v\le16s^2d_0\) by adding the terms \(m_jd_j a_j^\ell\) at keys \(d_j\ell\) for \(1\le\ell\le \lfloor16s^2d_0/d_j\rfloor\). The number of entries visited with multiplicity is \(O(s^3)\), every rational power uses exponent \(O(s^2)\), and all arithmetic is on quantities of polynomial bit length. The least key with nonzero sum is \(\nu\). Multiplication by \(F_2\), which has constant coefficient one, preserves the first coefficient, so \(F_1-F_2\) first differs at degree \(\nu\) with coefficient \(-\Gamma_\nu/\nu\). Therefore the required largest Laurent exponent is \(D-\nu\), with coefficient \(-C\Gamma_\nu/\nu\). Decoding gives the multivariate exponent, and the formula computes its coefficient in the required exact succinct form.

## Unique normalization

The prime-bank argument also proves that the factors \(1-a z^d\), with \(a\) positive rational and \(d\) positive integral, are multiplicatively independent over integer powers. Consequently the finite signed list of the distinct pairs and their multiplicities is a canonical representation of a normalized binomial rational function, after absorbing signs as in the displayed identity. Two different normalized lists with a total of \(s\) nonzero difference records disagree by degree at most \(16s^2 d_0\), where \(d_0\) is the least degree among those records. This yields a finite coefficient criterion as well as the direct equality test.
-/
