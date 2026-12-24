# Growth exponents of bounded l-ary partition functions

This package continues [FrontierOpenQuestionsI/CalkinWilfMaximalGrowth.md](../FrontierOpenQuestionsI/CalkinWilfMaximalGrowth.md). That file answered Calkin–Wilf CW2 and computed the **limsup** exponent of b_{k,l} for l ≤ k ≤ l^2-1. Here b_{k,l}(n) is the number of ways to write n = Σ a_p l^p with digits a_p ∈ [0, k]. Here l ≥ 2 and k ≥ l−1 are integers. The questions come from M. Coons, *The Calkin–Wilf problems on l-ary partition functions*, [arXiv:2611.08109](https://arxiv.org/abs/2611.08109).

The package studies the two exponents

  α⁻(k) = liminf log b_{k,l}(n)/log n,   α⁺(k) = limsup log b_{k,l}(n)/log n.

**Status:** Theorems L, A and B and their corollaries are informal written proofs. They have no formal proof audit. The exponents in the certified table are computer-assisted, with exact certificates and an independent exact verifier.

## Results

| # | Result | Status | File |
|---|---|---|---|
| L | **Liminf exponent for every l-1 ≤ k ≤ l^2-1.** Write k = al+r with 0 ≤ r < l. Then α⁻(k) = log_l L(k). At k = l-1 set L = 1. For a ≥ 1 use L = a if a+r ≤ l-1. Otherwise L is the larger root of x² − (a+1)x + (l−1−r) = 0. The minimum on each window [l^m, l^{m+1}) is L^{m+o(m)}, and it is attained up to subexponential factors at n = l^m. | Written proof | [LiminfExponent.md](LiminfExponent.md) |
| C1 | **Coons's liminf question, complete answer.** For all l ≥ 2 and k ≥ l-1, α⁻(k) = 0 if and only if k ≤ 2l-2. For k ≥ 2l-1, α⁻(k) ≥ log_l 2. The previously known counterexamples covered k ≤ max(l, 2l-3). | Written proof | same |
| C2 | **Strictness of α⁻.** α⁻ is nondecreasing. On [l-1, l^2-1] it is constant exactly on the runs [al+l-1, (a+1)l+l-2-a] for 0 ≤ a ≤ l-2, so exactly l(l-1)/2 of the l^2-l consecutive pairs are not strict. | Written proof | same |
| C3 | **When the growth exponent exists.** For l-1 ≤ k ≤ l^2-1, lim log b_{k,l}(n)/log n exists if and only if k ≡ -1 (mod l). In every other case α⁻ < α⁺. | Written proof | same |
| A | **k ≡ -1 (mod l), every size.** b_{al+l-1,l}(n) = Σ_{j ≤ n/l} b_{a,l}(j), and b_{al+l-1,l}(n) = Θ(n^{log_l(a+1)}). So α⁻ = α⁺ = log_l((k+1)/l), including all k ≥ l² in this residue class. | Written proof | [ResidueMinusOne.md](ResidueMinusOne.md) |
| B | **Sandwich for every k = al+r ≥ l.** log_l a ≤ α⁻ ≤ log_l((k+1)/l) ≤ α⁺ ≤ log_l(a+1). Hence α^± = log_l k - 1 + O(1/k), and α⁻ ≥ 1 for k ≥ l^2-1. | Written proof | same |
| T | **Exact α⁺ beyond l^2.** α⁺(k) = log_l ρ, with ρ an explicit algebraic number of known minimal polynomial, for 73 pairs (l,k) with k ≥ l^2 and k ≢ -1 (mod l), for l = 2, 3, 4, 5. Examples: l=2, k=4: ρ⁴-2ρ³-2ρ²+2ρ-1 = 0, ρ ≈ 2.53862; l=2, k=6: ρ³-4ρ²+2ρ-1 = 0; l=3, k=10: ρ = 2+√3. In all of these α⁺ exceeds the average order, so the growth exponent does not exist. | Computer-assisted, exact certificates | [CertifiedLimsupExponents.md](CertifiedLimsupExponents.md) |

Together with the earlier limsup theorem, this gives the complete picture of both exponents for l-1 ≤ k ≤ l^2-1:

| k = al + r | α⁺ (earlier) | α⁻ (new) |
|---|---|---|
| r ≥ a | log_l(a+1) | log_l L, with L < a+1 unless r = l-1 |
| r < a | log_l ρ, x^2 = ax + r + 1 | log_l L |

## Method

The lower bound for α⁻ reuses the borrow automaton of the limsup proof, run in reverse. Each good prefix has at most l-1-r special extensions, so T_{p+2} ≥ (a+1)T_{p+1} - (l-1-r)T_p. The matching upper bound comes from n = l^m. After the first borrow the clash rule gives a transfer matrix. When 1 ≤ l−1−r ≤ a its two row classes give the quadratic in Theorem L.

## Scope for k ≥ l²

Theorem A covers the residue class −1 modulo l. Outside this class the general lower exponent is undetermined here. The table establishes the upper exponent only for its 73 listed pairs. In particular, for l = 2 and k in {30, 32, 38, 40} only the bounds of Theorem B are claimed.

## Verification

With Python 3 and SymPy installed, run the following from this package directory. The verifier checks the transfer matrices against direct counts, then checks the 73 saved certificates. All proof comparisons use exact arithmetic.

```sh
cd certificates
python verify.py
```

## Files

- [LiminfExponent.md](LiminfExponent.md): Theorem L and corollaries C1–C3.
- [ResidueMinusOne.md](ResidueMinusOne.md): Theorems A and B.
- [CertifiedLimsupExponents.md](CertifiedLimsupExponents.md): certificate lemma, method and table.
- `certificates/`:
  - `verify.py`: independent exact verifier, with a self-test against brute-force counts.
  - `cert_l*_k*.json`: the certificates.
  - `certify.py`, `poly.py`, `mats.py`: search code.
  - `make_table.py` regenerates the table from a directory of certificates.
  - `check_liminf.py`, `mn.cpp`, `mx2.cpp`: numerical controls.
