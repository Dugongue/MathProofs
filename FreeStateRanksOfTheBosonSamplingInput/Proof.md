# Free-state ranks of the boson sampling input: proofs

Status: informal, not independently audited.

Setting. Modes 1, …, m with m ≥ n; a_j† are the creation operators. A passive network U ∈ U(m) acts by Û a_j† Û† = Σ_k U_kj a_k†. Fock state |1^n⟩ = a₁†⋯a_n†|0⟩. *Bargmann picture:* the Fock space is isometric to the space of entire functions f(z₁, …, z_m) with ‖f‖² = Σ_c |f_c|² c!, where f_c is the coefficient of z^c and c! = ∏ c_j!. Under this isometry |c⟩ ↦ z^c/√(c!), |1^n⟩ ↦ z₁⋯z_n, and the coherent state |α⟩ ↦ e^{−‖α‖²/2} e^{α·z}. Each coefficient functional f ↦ f_c is continuous. The n-photon sector is the space of homogeneous polynomials of degree n, and it is canonically the symmetric tensors Sym^n(ℂ^m): first quantisation sends z₁⋯z_n to P_n/n!, where P_n = Σ_σ e_{σ(1)} ⊗ ⋯ ⊗ e_{σ(n)}.

Approximate (border) rank with respect to a class 𝔉 of free states: the least r such that ψ is a norm limit of superpositions of r states in 𝔉. If ψ_ε has fidelity ≥ 1 − ε with ψ, then after a phase ‖ψ − ψ_ε‖ → 0. So this agrees with the fidelity definition of Cottier–Chabaud (their Definition 2).

## 1. Theorem 1, item 1 (product rank = formula size = propagation cost)

For A ∈ M_n(ℂ) with rows a₁, …, a_n, the permanent is per A = (a₁ ⊗ ⋯ ⊗ a_n)(P_n), viewing a_i as linear forms. So a decomposition P_n = Σ_{s≤r} v_{s,1} ⊗ ⋯ ⊗ v_{s,n} gives the formula per A = Σ_s ∏_i (a_i · v_{s,i}). Conversely, a formula per A = Σ_s ∏_i ℓ_{s,i}(a_i) with linear forms ℓ_{s,i} on ℂⁿ, valid for all A, writes ℓ_{s,i}(a) = a·v_{s,i}. Both sides are multilinear in (a₁, …, a_n) and agree, so P_n = Σ_s ⊗_i v_{s,i}. Limits correspond to limits.

Amplitudes. In first quantisation Û acts as U^{⊗n}. For a collision-free output S = {s₁, …, s_n}, symmetry of U^{⊗n}P_n gives ⟨S|Û|1^n⟩ = ⟨e_{s₁} ⊗ ⋯ ⊗ e_{s_n}, U^{⊗n} P_n⟩ = per(U_{S,[n]}). With a product decomposition this is Σ_s ∏_i (U v_{s,i})_{s_i}, which costs O(r n²) operations per amplitude: each term is propagated as a product state. ∎

## 2. Ordering of the four ranks

- Product ≤ one-mode: a one-mode term (Σ v_j a_j†)^n|0⟩ is, in first quantisation, a multiple of v ⊗ ⋯ ⊗ v, a product state.
- One-mode ≤ coherent (approximate): let Π_n be the orthogonal projection onto the n-photon sector. It has norm 1, commutes with passive optics and fixes |1^n⟩. And Π_n|α⟩ = e^{−‖α‖²/2}(α·a†)^n|0⟩/n! is a one-mode state. So r-term coherent approximations project to r-term one-mode approximations.
- Gaussian ≤ coherent: coherent states are Gaussian. ∎

## 3. Theorem 2

By §2, any coherent or Gaussian decomposition may be replaced by its n-sector projection for computing output amplitudes, since ⟨S|Û Π_n = ⟨S|Û for an n-photon pattern S. In the n-sector the one-mode states are free: Û maps (v·a†)^n|0⟩ to ((Uv)·a†)^n|0⟩, whose amplitude on a collision-free S is n! ∏_{j∈S} (Uv)_j. The one-mode rank of |1^n⟩ equals the Waring rank of x₁⋯x_n, which is 2^{n−1}; the lower bound is Ranestad–Schreyer, and the upper bound is Glynn's identity

  x₁⋯x_n = (1/(2^{n−1} n!)) Σ_{δ ∈ {±1}^n, δ₁ = 1} (∏ δ_k)(Σ_j δ_j x_j)^n

(Han, arXiv 2609.09141, §1). The border version, which is the approximate one-mode rank, is also 2^{n−1} (Han, Theorem A, characteristic 0). By Prop. 6 the coherent rank is 2^n.

*Where the factor 2 goes.* A coherent superposition Σ_δ c_δ|tδ⟩ has sector-k component t^k Σ_δ c_δ (δ·z)^k/k!, up to the normalisations e^{−t²n/2}. With c_δ = ∏δ_k summed over all of {±1}^n, every sector k < n vanishes, since each monomial would need every z_j to an odd power. With the half sum (δ₁ = 1), the sectors k < n with k ≢ n (mod 2) survive, and they dominate as t → 0. So the 2^{n−1}-term Glynn decomposition lives only in the n-sector, and lifting it to coherent states costs the factor 2 that Prop. 6 shows is unavoidable. ∎

## 4. Theorem 4 (border Comon form)

A Waring decomposition of x₁⋯x_n of length r polarises to a symmetric Segre decomposition of P_n of length r (the polarisation of ℓ^n is ℓ ⊗ ⋯ ⊗ ℓ, and that of x₁⋯x_n is P_n/n!), and limits polarise to limits. Hence b_n ≤ (border Waring rank of x₁⋯x_n) = 2^{n−1} by Han. So b_n = 2^{n−1} iff the two border ranks coincide. For n ≤ 6 they do: b₄ = 8 (Han–Ju–Kim), b₅ = 16 (Liu), b₆ = 32 (SixRowPermanentExact). ∎

## 5. Proposition 5 (Gaussian border rank ≤ 2^{⌈n/2⌉})

The two-mode squeezed vacuum TMSV_r = sech r Σ_{k≥0} tanh^k r |k, k⟩ is a pure Gaussian state, and so is |0, 0⟩. Put

  φ_r = (cosh r · TMSV_r − |0,0⟩)/tanh r = Σ_{k≥1} tanh^{k−1} r |k, k⟩.

Then ‖φ_r − |1,1⟩‖² = Σ_{k≥2} tanh^{2(k−1)} r = tanh²r/(1 − tanh²r) → 0 as r → 0. So |1,1⟩ has Gaussian border rank ≤ 2. For n = 2q, the q-fold tensor product φ_r^{⊗q} is a superposition of 2^q tensor products of Gaussian states, each Gaussian. It converges to |1⟩^{⊗2q}, since ‖x⊗y − x′⊗y′‖ ≤ ‖x − x′‖‖y‖ + ‖x′‖‖y − y′‖. For odd n, tensor with the two-term approximation (|t⟩ − |−t⟩)/(2t e^{−t²/2}) → |1⟩. Total: 2^{⌈n/2⌉} terms. ∎

*Remark (n-sector).* The n-sector part of a centred Gaussian state e^{q(z)} (q quadratic) is q^{n/2}/(n/2)!. Writing z₁⋯z_{2q} = y₁⋯y_q with y_i = z_{2i−1}z_{2i}, and applying Glynn's identity in the y variables, expresses it with 2^{q−1} such terms. So the n-sector Gaussian rank is ≤ 2^{⌈n/2⌉−1}.

## 6. Proposition 6 (coherent lower bound; Reardon-Smith's Theorem 4, independent proof)

Fix m = (m₁, …, m_k) and the box B = {a ∈ ℕ^k : a ≤ m}. For an entire function f, let H_f be the B×B matrix H_f[a, b] = coefficient of z^b in ∂^a f = ((a+b)!/b!) f_{a+b}. It depends linearly and continuously on f, since it uses finitely many coefficients.

- For f = e^{α·z}: ∂^a f = α^a f, so H_f[a, b] = α^a α^b / b!, an outer product. Rank ≤ 1.
- For f = z^m: ∂^a z^m = (m!/(m−a)!) z^{m−a}, so H_f[a, b] = (m!/(m−a)!) δ_{b, m−a}. This is a permutation matrix scaled by nonzero numbers, of rank |B| = ∏(1 + m_j).

If ψ_ε = Σ_{s≤r} c_s(ε)|α_s(ε)⟩ → |m⟩ in norm, the Bargmann functions converge in norm, hence coefficientwise. So H_{ψ_ε} → H_{z^m/√(m!)} entrywise. Each H_{ψ_ε} has rank ≤ r, and rank is lower semicontinuous, so r ≥ ∏(1 + m_j).

Upper bound: for one mode, with ω = e^{2πi/(m+1)}, Σ_{j=0}^{m} ω^{−jm}|tω^j⟩ has sector-ℓ coefficient (m+1)e^{−t²/2} t^ℓ/√(ℓ!) when ℓ ≡ m (mod m+1), and 0 otherwise. After dividing by (m+1)e^{−t²/2}t^m/√(m!), it converges to |m⟩ as t → 0. Tensor products give ∏(1 + m_j) terms for a multimode Fock state. For |1^n⟩ the rank is 2^n. ∎

The same matrix for the n-sector one-mode problem gives only the catalecticant bound C(n, ⌊n/2⌋) (Han, §1). The jump to 2^n comes from using every sector at once, which is possible only because coherent states fill all sectors.
