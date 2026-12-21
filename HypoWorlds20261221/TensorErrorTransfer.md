# Exact transfer of mutual-unbiasedness error under tensor products

For orthonormal bases `B,D` of `ℂᵈ`, write `pᵢⱼ=|⟨bᵢ,dⱼ⟩|²` and define their pair error

`E_d(B,D)=Σᵢⱼ(pᵢⱼ−1/d)²`.

For orthonormal bases `C,F` of `ℂᵉ`, define `E_e(C,F)` in the same way. The tensor-product pair `B⊗C,D⊗F` is a pair of orthonormal bases in `ℂᵈᵉ`.

**Theorem.** Its error obeys the exact identity

`1+E_de(B⊗C,D⊗F) = (1+E_d(B,D))(1+E_e(C,F))`.

**Proof.** Each transition matrix is unitary. Hence `Σᵢⱼ pᵢⱼ=d`, and expanding the square gives `E_d(B,D)=Σᵢⱼ pᵢⱼ²−1`. Likewise `E_e(C,F)=Σᵤᵥ qᵤᵥ²−1`, where `qᵤᵥ=|⟨cᵤ,fᵥ⟩|²`. Tensor-product squared overlaps are `pᵢⱼ qᵤᵥ`. Their sum is `de`, so the same expansion gives

`1+E_de(B⊗C,D⊗F)=Σᵢⱼᵤᵥ(pᵢⱼ qᵤᵥ)²=(Σᵢⱼpᵢⱼ²)(Σᵤᵥqᵤᵥ²)=(1+E_d(B,D))(1+E_e(C,F))`. ∎

All errors are nonnegative. Therefore a tensor-product pair is mutually unbiased **if and only if** both factor pairs are mutually unbiased. More quantitatively, `E_de=E_d+E_e+E_dE_e≥max(E_d,E_e)`.

For aligned families of `k` bases in both dimensions, the identity applies separately to every pair of basis indices. Thus an aligned tensor-product family is mutually unbiased **if and only if** both factor families are mutually unbiased. In particular, it proves the standard world implication `μ(d)≥k ∧ μ(e)≥k ⇒ μ(de)≥k` by tensoring the families. It also says that no nonzero pair error in either chosen factor family can be canceled by tensoring with another pair.

**Dimension-ten by dimension-fourteen crossover.** Suppose a dimension-ten basis pair lies in the common-involution `8+3` fixed-ray sector of [the quantitative block theorem](NearFullQuantitative.md). Then `E_10>16/225000`. Tensor it with *any* pair of orthonormal bases in `ℂ¹⁴`: the resulting pair in `ℂ¹⁴⁰` has `E_140≥E_10>16/225000`, so that tensor pair cannot occur in a MUB family. The identical statement holds with the dimension-fourteen `12+3` sector, yielding `E_140>16/617400` for any dimension-ten factor pair. These are sufficient exclusions for the specified product sectors, with no claim about unrestricted MUBs in dimension 140.

The tensor-product construction itself is standard; see [Cárdenes Wuttig and Tindall, Eq. (2)](https://arxiv.org/html/2609.40311). The error identity and the displayed sector consequences are proved here informally. No originality or Lean kernel verification is claimed.
