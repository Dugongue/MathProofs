# Tensor isomorphism under isometry groups whose reductive part is a torus

Written proof, not independently audited.

## 0. The question and the answer

**The question.** Chen, Grochow, Qiao, Tang and Zhang (CGQTZ, Question 7.5) ask for the complexity of tensor-isomorphism problems when GL is replaced by Isom(B), the isometry group of a bilinear form B that need not be symmetric or skew. Membership TI_{Isom(B)} ⊆ TI is CGQTZ Theorem 1.10.

**What was known.**
- Large multiplicities in the asymmetry σ = B⁻¹Bᵀ give TI-hardness through Levi sections.
- On the easy side, the earlier argument enumerated the whole reductive part L(F_q). That needs dim L = O(log n / log q), which excludes the generic case, where L is a torus of dimension about n/2.

**What this package proves.** When the reductive part of Isom(B) is a torus (more generally of multiplicative type), and the characteristic is large, the large torus costs nothing. The orbit problem for D ⋉ U, with D diagonalisable and U unipotent, is solved by:
- a D-equivariant canonical form for U-orbits, from a weight basis adapted to the filtration by U;
- followed by a multiplicative system over F_q^×, which Smith normal form and power-residue tests decide without discrete logarithms.

Throughout, F = F_q, p = char F is odd, V = F^n, and B is a nondegenerate bilinear form on V.

## 1. An abstract orbit theorem

**Data.**
- A space W = F^N with a basis (w_1, …, w_N).
- A finite abelian group D of matrices, diagonal in that basis, given by a parametrisation t(z) for z ∈ (F^×)^c × μ_2^f. The i-th diagonal entry is the character χ_i(z) = Π_j z_j^{a_{ij}}, with integer exponents of polynomial bit size.
- A Lie algebra 𝔫 ⊆ End(W) given by a basis, such that every product of p elements of 𝔫 is 0, and t𝔫t⁻¹ = 𝔫 for t ∈ D.

Put U := exp(𝔫). By the truncated Baker–Campbell–Hausdorff formula (Lazard correspondence: the associative nilpotency index is ≤ p, so only Lie words of degree < p occur, with p-integral coefficients), U is a group, exp: 𝔫 → U is a bijection, and D normalises U. Write G := DU.

**Theorem A (PROVED).** Given X, Y ∈ W, one can decide in deterministic time poly(N, dim 𝔫, log q, bit size of the a_{ij}) whether some g ∈ G has gX = Y.

*Proof.*

**Step 0: filtration and adapted weight basis.**
- Put F^0 = W and F^{j+1} = 𝔫F^j. Then F^L = 0 for some L ≤ p, and 𝔫F^j ⊆ F^{j+1}. Each F^j is D-stable, since t𝔫 = 𝔫t.
- Group the basis vectors into classes [χ] by equality of χ_i as functions on D. This is decidable: compare the exponents modulo q − 1 on the F^× coordinates and modulo 2 on the μ_2 coordinates. Let W_{[χ]} be the coordinate subspaces.
- |D| is coprime to p, so D acts semisimply and every D-stable subspace is the sum of its intersections with the W_{[χ]}.
- By linear algebra, choose a basis (b_i) such that each b_i lies in one W_{[χ]} and each F^j is spanned by a subset of the b_i. Then D still acts diagonally on (b_i).
- Let B_j be the set of b_i lying in F^j but not in F^{j+1}. Coordinates in B_j identify F^j/F^{j+1} with a coordinate space.

**Step 1: equivariant canonical form for U-orbits.**

Put X_0 := X. For j = 0, …, L − 1:
- let 𝔰_j := {M ∈ 𝔫 : MX_j ∈ F^{j+1}}, a subspace computed by linear algebra;
- let V_j be the image of 𝔰_jX_j in F^{j+1}/F^{j+2};
- let z be the B_{j+1}-coordinates of X_j, and let z* be the unique element of z + V_j that vanishes at the pivot positions of the reduced row echelon form of V_j;
- choose M ∈ 𝔰_j with MX_j ≡ z* − z (mod F^{j+2}), and set X_{j+1} := exp(M)X_j.

Output c(X) := X_L.

Four facts are needed. In each, u ∈ U acts trivially on every F^i/F^{i+1}, because u − 1 = M·E(M) with E(M) = Σ M^k/(k+1)! invertible and filtration-preserving.

- **(a) The set S_j := {u ∈ U : uX_j ≡ X_j mod F^{j+1}} equals exp(𝔰_j).** For u = exp(M), uX_j − X_j = E(M)MX_j, and E(M) is invertible and preserves F^{j+1}. So uX_j ∈ X_j + F^{j+1} iff MX_j ∈ F^{j+1}.
  - 𝔰_j is a Lie subalgebra: [M, M′]X_j ∈ 𝔫F^{j+1} ⊆ F^{j+1}.
  - For M ∈ 𝔰_j, exp(M)X_j ≡ X_j + MX_j (mod F^{j+2}), since M^kX_j ∈ F^{j+k}.
  - Hence {sX_j mod F^{j+2} : s ∈ S_j} = X_j + V_j.
- **(b) Invariance: c(uX) = c(X) for u ∈ U.** Let O_j := {Z ∈ U·X : Z ≡ X_j mod F^{j+1}}. Then O_0 = U·X, since U acts trivially on W/F^1.
  - If Z ∈ U·X and Z ≡ X_j mod F^{j+1}, then Z = vX_j with v ∈ U and v ∈ S_j. So O_j = S_jX_j, and its image mod F^{j+2} is X_j + V_j.
  - V_j does not depend on the base point: for X_j′ = sX_j with s ∈ S_j, 𝔰_j(X_j′) = Ad(s)𝔰_j(X_j), so V_j(X_j′) = sV_j(X_j) ≡ V_j(X_j), because s acts trivially on F^{j+1}/F^{j+2}.
  - So the canonical class mod F^{j+2}, and hence O_{j+1}, depend only on O_j. Running the construction on uX produces the same sets O_j. Finally O_L = {c(X)}.
- **(c) Completeness.** c(X) ∈ U·X.
- **(d) Equivariance: c(tX) = t·c(X) for t ∈ D.** t normalises U and preserves each F^j, so tO_j(X) = O_j(tX) and tV_j = V_j(tX). A diagonal invertible t preserves the coordinate flag, so V and tV have the same pivot set. Then t·z* lies in tz + tV and vanishes on the pivots, so it is the reduced representative of tz + tV.

**Step 2: reduction to D.** Some tu (t ∈ D, u ∈ U) maps X to Y iff some t ∈ D has t·c(X) = c(Y).
- If Y = tuX = (tut⁻¹)(tX), then Y ∈ U·tX, so c(Y) = c(tX) = t·c(X).
- Conversely, if t·c(X) = c(Y), then c(tX) = c(Y), so tX ∈ U·Y and Y ∈ U·tX = tU·X.

**Step 3: the diagonal problem without discrete logarithms.**
- Write c(X) = Σ x_ib_i and c(Y) = Σ y_ib_i. If the supports differ, answer no.
- Otherwise put γ_i := y_i/x_i on the support. The question is whether some z ∈ (F^×)^{c+f} satisfies χ_i(z) = γ_i for every i in the support, together with z_l² = 1 for the f coordinates of μ_2.
- In additive notation in the cyclic group F^× this is a system Mz = γ with an integer matrix M. Compute unimodular P, Q with PMQ = diag(d_1, …, d_ρ, 0, …), in polynomial time with polynomial bit sizes (Kannan–Bachem).
- Substituting z = Qw, which is a bijection of (F^×)^{c+f}, gives the system d_iw_i = γ′_i for i ≤ ρ and 0 = γ′_i for i > ρ, where γ′_i = Π_k γ_k^{P_{ik}}.
- In the cyclic group of order q − 1 this is solvable iff γ′_i = 1 for i > ρ and γ′_i^{(q−1)/gcd(d_i, q−1)} = 1 for i ≤ ρ.
- Everything is fast exponentiation in F. ∎

**Theorem A′ (D split only over an extension; PROVED).** Suppose D is diagonal only over F′ = F_{q^ℓ}, i.e. it is a group of multiplicative type defined over F. Then the same decision takes time poly(N, dim 𝔫, ℓ, log q).

*Proof.*
- Run Steps 0–1 over F′ for the groups D(F′) and U(F′), with the conditions on t written in the F′-coordinates. The F-points D(F) are cut out inside the diagonal group over F′ by Frobenius equations z_{φ(i)} = z_i^q. These are multiplicative equations with exponent q, so Step 3 applies in the cyclic group F′^×.
- Step 2 needs one more argument. Suppose tX ∈ U(F′)·Y with t ∈ D(F) and X, Y rational. The transporter {u ∈ U : uY = tX} is a torsor over F under Stab_U(Y) = exp(stab_𝔫(Y)). That stabiliser is connected: by Step 1(a), exp(M)Y = Y iff MY = 0. By Lang's theorem H¹(F, Stab_U(Y)) = 0, so the torsor has an F-point. ∎

## 2. Application to Isom(B)

**Set-up.**
- Let σ = B⁻¹Bᵀ, let 𝒞 be the centraliser algebra of σ in M_n(F), and let a* := B⁻¹aᵀB be the B-adjoint.
- σ* = σ⁻¹, so 𝒞 is *-stable.
- Every isometry commutes with σ: g⁻¹σg = B⁻¹gᵀBᵀg = σ, using Bg = g^{−T}B.
- Hence Isom(B) = {g ∈ 𝒞 : g*g = 1}.

**Hypothesis (H).** 𝒞/rad 𝒞 is commutative. Since 𝒞/rad 𝒞 ≅ Π_{λ,k} M_{m_{λ,k}}(F(λ)), this holds iff, for each eigenvalue λ of σ over F̄, the Jordan blocks of σ at λ have pairwise distinct sizes. Let ℓ be the degree of the splitting field of the characteristic polynomial of σ.

**Lemma 2.1.** Assume (H) and p odd.
- There is a *-stable subalgebra S ⊆ 𝒞 with 𝒞 = S ⊕ rad 𝒞 (Taft's theorem). Over F′ = F_{q^ℓ}, S ≅ F′^s.
- * permutes the primitive idempotents e_1, …, e_s of S ⊗ F′ by an involution π, which pairs (λ, k) with (λ⁻¹, k).
- Isom(B) = D ⋉ U, with:
  - D = {a = Σ a_ie_i ∈ S^× : a_ia_{π(i)} = 1}, a group of multiplicative type: (F′^×) for each 2-cycle of π and μ_2 for each fixed point, with F-structure given by Frobenius;
  - U = {u ∈ 1 + rad 𝒞 : u*u = 1} = exp(𝔲), where 𝔲 = {r ∈ rad 𝒞 : r* = −r}, provided p ≥ n.

*Proof.*
- **Decomposition.** Write g ∈ 𝒞^× as g = a(1 + r) with a ∈ S^× and r ∈ rad 𝒞. Reducing g*g = 1 modulo the radical gives a*a = 1, because S → 𝒞/rad 𝒞 is a *-isomorphism. Then u := a⁻¹g satisfies u*u = 1.
- **The torus.** (Σ a_ie_i)* = Σ a_ie_{π(i)}, which gives the description of D.
- **The unipotent part.** For p ≥ n, exp and log are inverse polynomial bijections between rad 𝒞 and 1 + rad 𝒞, and they commute with *. So u*u = 1 iff (log u)* = −log u. ∎

**Theorem B (PROVED).** Let p ≥ 3n, assume (H), and let ℓ be as above. Consider any action of Isom(B), or of Isom(B)^k for k ≤ 3 acting mode-wise, on V⊗V⊗V in which each mode carries g or g^{−T}. Then TI_{Isom(B)} is decidable:
- in time poly(n, ℓ, log q), given the factorisation of the characteristic polynomial of σ;
- in Las Vegas time poly(n, ℓ, log q) in general;
- in deterministic polynomial time when σ splits over F and its eigenvalues are given.

*Proof.*
- **The torus on W.** D acts on V diagonally in a basis adapted to V = ⊕ e_iV, by the scalar a_i on e_iV. On W = V^{⊗3}, with dual bases on the dual modes, it acts diagonally with monomial characters in the a_i.
- **The unipotent part on W.** U acts through dρ(r) = r⊗1⊗1 + 1⊗r⊗1 + 1⊗1⊗r, with −rᵀ on dual modes. A product of 3n − 2 such operators is a sum of terms r^a⊗r^b⊗r^c with a + b + c = 3n − 2, and each vanishes because some exponent is ≥ n. Since p ≥ 3n, the hypothesis of Theorem A holds, and ρ(exp r) = exp(dρ(r)): the three commuting summands have all mixed products of length ≥ p equal to 0.
- **Theorems A and A′ apply** to W with D and 𝔫 = dρ(𝔲).
- **Computing the data.**
  - 𝒞 and rad 𝒞 are computed in deterministic polynomial time (Rónyai; Cohen–Ivanyos–Wales).
  - (H) is tested by checking that commutators of a basis lie in the radical.
  - The primitive idempotents of the commutative semisimple algebra 𝒞/rad 𝒞 come from factoring polynomials over F (Las Vegas; deterministic given the factorisation).
  - Idempotents are lifted to 𝒞 by Newton iteration e ↦ 3e² − 2e³ and made *-stable as in Taft's theorem.
- **Product groups.** For Isom(B)^k, take the products of the D's and the 𝔫's. ∎

**Corollary C (PROVED).** Write Isom(B) = L ⋉ U with L = D × L_ns, where D is of multiplicative type and L_ns is the part of the Levi factor coming from multiplicities m_{λ,k} ≥ 2: a product of GL_m(F(λ)), O and Sp. Suppose p ≥ 3n and ℓ_D, the splitting degree of D, is polynomial. Then TI_{Isom(B)} is decidable in time |L_ns(F)|·poly(n, ℓ_D, log q). In particular it is in polynomial time when dim L_ns = O(log n / log q).

*Proof.* Enumerate h ∈ L_ns(F). Since D commutes with L_ns and normalises U, the question "is there g ∈ Isom(B) with gX = Y" becomes: for some h, is there t ∈ D, u ∈ U with tu(hX) = Y? Each instance is Theorem A or A′. ∎

This strictly extends the earlier enumeration criterion, which required dim L = O(log n / log q) for the whole Levi factor, torus included. Generic forms have L a torus of dimension about n/2. They are now polynomial whenever ℓ is polynomial, for example when σ splits over F.

## 3. What remains open

1. **Large splitting degree.**
   - For a generic form over F_q, ℓ is the order of the Frobenius permutation on the roots of a random polynomial. Under the usual heuristic that this permutation is uniform, Erdős–Turán gives log ℓ ≈ ½ log² n for most forms, so Theorem B gives quasi-polynomial time n^{O(log n)} for them. This heuristic is not proved here.
   - A genuinely F-rational version of Step 1 would need D(F)-equivariant canonical complements for F-subspaces of a sum of F(λ)-lines on which D acts by F(λ)^×-scalars. Equivalence under such scalars leads to questions of the form "does an F-subspace of F_{q^m} meet a given multiplicative subgroup". We did not settle these. OPEN.
2. **Small characteristic.**
   - For p < 3n, exp is unavailable. The images V_j become F_p-subspaces, and diagonal F^×-scalars do not preserve F_p-row-echelon forms. Sun's unipotent transporter decides U-orbits, but no equivariant canonical form is known. OPEN.
3. **Nonabelian Levi factors of intermediate size.** Multiplicities between ω(√(log n / log q)) and n^{o(1)}, and GL_m over large-degree extensions F(λ) with m ≥ 2 (the Frobenius-twisted case), are covered neither by Corollary C nor by the hardness criterion. OPEN.

## 4. Self-check

1. **Step 1(b), base-point independence of V_j.** This is the delicate point. It uses only that U acts trivially on F^{j+1}/F^{j+2}, which follows from 𝔫F^i ⊆ F^{i+1}.
2. **Step 1(d), equivariance.** It needs the adapted basis to diagonalise D. The intersections F^j ∩ W_{[χ]} decompose the filtration because |D| is prime to p. The classes [χ] are taken as functions on D(F), not as algebraic characters.
3. **Theorem A′, rationality.** It uses the connectedness of Stab_U(Y), which holds because of exp and fails in general in small characteristic.
4. **Lemma 2.1, Taft's theorem.** The *-stable Wedderburn complement in odd characteristic is quoted, not re-derived. So is its effective computation (Newton lifting plus symmetrisation). This is the weakest step for Theorem B.
5. **Theorem B, nilpotency bound.** The bound 3n − 2 for the action on V^{⊗3} is the source of the hypothesis p ≥ 3n.

## References

- Z. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang, On the complexity of isomorphism problems for tensors, groups, and polynomials III: actions by classical groups, ITCS 2024, arXiv:2306.03135.
- J. A. Grochow, Y. Qiao, Isomorphism problems for tensors, groups, and cubic forms, SIAM J. Comput. (2023), arXiv:1907.00309.
- E. J. Taft, Invariant Wedderburn factors, Illinois J. Math. 1 (1957).
- C. Riehm, The equivalence of bilinear forms, J. Algebra 31 (1974); P. Gabriel, Appendix: degenerate bilinear forms, J. Algebra 31 (1974).
- L. Rónyai, Computing the structure of finite algebras, J. Symbolic Comput. 9 (1990).
- A. M. Cohen, G. Ivanyos, D. B. Wales, Finding the radical of an algebra of linear transformations, J. Pure Appl. Algebra 117/118 (1997).
- R. Kannan, A. Bachem, Polynomial algorithms for computing the Smith and Hermite normal forms of an integer matrix, SIAM J. Comput. 8 (1979).
- M. Lazard, Sur les groupes nilpotents et les anneaux de Lie, Ann. ENS 71 (1954).
- E. M. Luks, Computing in solvable matrix groups, FOCS 1992.
- P. Erdős, P. Turán, On some problems of a statistical group-theory III, Acta Math. Acad. Sci. Hungar. 18 (1967).
