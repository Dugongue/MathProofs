# Mapping degree sets III: every symmetric computably enumerable set containing 0

Informal written proof, checked by hand once, not independently audited. Date 2026-12-06. No computation is used in any proof.

This continues the folders **PolynomialMappingDegreeSets** (cited [I]) and **UnconditionalAndChiralDegreeSets** (cited [II]) of this repository. Notation: for an alternating trilinear form μ on U = Z^s and α, γ ∈ U^*,

S(μ;α,γ) = { μ(x,y,z) : x,y,z ∈ U, μ(x,y,·) = α, μ(y,z,·) = γ }.

## 0. Results and status

| | Statement | Status |
|---|---|---|
| Thm F | **Pure-value theorem.** For any integer matrices A_0,…,A_n of size N_B × N_A and any a ∈ Z^{N_A}, g ∈ Z^{N_B}, there are (μ,α,γ) with S(μ;α,γ) = { y_0·aᵀw : y_0 = ±1, y' ∈ Z^n, M(1,y')w = g solvable, M(1,y')ᵀξ = a solvable }, where M(y_0,y') = y_0A_0 + Σ y'_kA_k and aᵀw is computed from any solution w. | PROVED-informal |
| Thm G | **Problem B\* of [I] holds.** For every P ∈ Z[t,y_2,…,y_n] there are (μ,α,γ) with S(μ;α,γ) = ±T, T = {t : ∃y P(t,y) = 0}. | PROVED-informal |
| Cor H | **Every symmetric computably enumerable set A ⊆ Z with 0 ∈ A is a mapping degree set D(M,N) of closed, oriented, connected 8-manifolds.** | PROVED-informal, given Theorem A\* of [II], Sullivan's realisation theorem, and Davis–Putnam–Robinson–Matiyasevich |
| §5 | Kill-first checks: membership in S is not decidable in general; S has no forced closure property beyond S = −S. | PROVED-informal (consequence of Thm G) |
| §7 | Asymmetric sets. | OPEN |

Combined with the Löh–Uschold theorem (every D(M,N) is computably enumerable), Cor H says: **a symmetric set A ∋ 0 is a mapping degree set if and only if it is computably enumerable.** (The "only if" is Löh–Uschold.)

## 1. The tripartite form and its constraint equations

**Data.** A = Z^{N_A}, B = Z^{N_B}, C = Z^{n+1} with coordinates c_0,…,c_n, and integer N_B × N_A matrices A_0,…,A_n. Put M(c) = Σ_k c_kA_k. Define T(a,b,c) = bᵀM(c)a on A × B × C.

**The form.** On U = A ⊕ B ⊕ C ⊕ D, D = Z^n with basis e_1,…,e_n (index d = 1..n), put

μ = μ_1 + μ_2,
μ_1(u_1,u_2,u_3) = Σ_{π ∈ S_3} sgn(π)·T((u_{π(1)})_A, (u_{π(2)})_B, (u_{π(3)})_C),
μ_2 = Σ_{d=1}^n e_d^* ∧ ω_d, ω_d = c_0^* ∧ c_d^* (an alternating form on C),

where (e^* ∧ ω)(u,v,w) = e^*(u)ω(v,w) − e^*(v)ω(u,w) + e^*(w)ω(u,v). Both pieces are integral and alternating. μ_1 only involves A, B, C coordinates; μ_2 only C and D coordinates.

**Functionals.** α = (a, 0, 0, 0) and γ = (0, g, 0, 0), i.e. α(u) = aᵀu_A and γ(u) = gᵀu_B.

**Lemma 1.1 (components).** For x, y ∈ U and w in the indicated summand:

* w ∈ A: μ(x,y,w) = x_BᵀM(y_C)w − y_BᵀM(x_C)w.
* w ∈ B: μ(x,y,w) = wᵀM(x_C)y_A − wᵀM(y_C)x_A.
* w ∈ C: μ(x,y,w) = T(x_A,y_B,w) − T(y_A,x_B,w) + Σ_d [x_d ω_d(y_C,w) − y_d ω_d(x_C,w)].
* w = e_d: μ(x,y,e_d) = ω_d(x_C,y_C) = (x_C)_0(y_C)_d − (x_C)_d(y_C)_0.

*Proof.* Put the A-slot on w: the permutations with π(1) = 3 are (3,1,2) (even) and (3,2,1) (odd), giving T(w,x_B,y_C) − T(w,y_B,x_C). The B-slot: (1,3,2) odd and (2,3,1) even give −T(x_A,w,y_C) + T(y_A,w,x_C). The C-slot: (1,2,3) and (2,1,3). The μ_2 terms follow from the formula for e^*∧ω. ∎

So the two conditions μ(x,y,·) = α and μ(y,z,·) = γ are the following ten families of equations (the second set is Lemma 1.1 with (x,y) replaced by (y,z)):

(xA) M(y_C)ᵀx_B − M(x_C)ᵀy_B = a  (xB) M(y_C)x_A = M(x_C)y_A  (xC) [C-component] = 0  (xD) x_C ∧ y_C = 0 (pairs (0,d))
(zA) M(y_C)ᵀz_B = M(z_C)ᵀy_B  (zB) M(y_C)z_A − M(z_C)y_A = g  (zC) [C-component] = 0  (zD) y_C ∧ z_C = 0 (pairs (0,d))

and the output is μ(x,y,z) = α(z) = aᵀz_A ([I, Prop. 4.1]).

The terms with y_A, y_B, x_C, z_C in (xA), (zB) are the *cross-talk*: they turn the bilinear system M(y)w = g into M(y)w − M(y'')w'' = g with a second left vector, which destroys anchors (an anchor row y_0w = 1 becomes y_0w − y''_0w'' = 1, a mere coprimality condition). The two gadgets below remove it.

## 2. Two gadgets

**Frame.** Assume A has two coordinates f, h and B two coordinates f', h' such that the only nonzero entries of all A_k in row f', row h', column f and column h are (A_0)_{f'f} = (A_0)_{h'h} = 1. Assume a_f = 1, g_{h'} = 1.

**Lemma 2.1 (frame forces a unit).** For every solution (x,y,z), (y_C)_0 = ±1.

*Proof.* Write y_0 = (y_C)_0, x_0 = (x_C)_0, z_0 = (z_C)_0. Three of the equations, read at the frame coordinates, are

(xA) at column f: y_0(x_B)_{f'} − x_0(y_B)_{f'} = 1,
(zB) at row h': y_0(z_A)_h − z_0(y_A)_h = 1,
(zA) at column f: y_0(z_B)_{f'} = z_0(y_B)_{f'}.

Let ℓ be a prime dividing y_0, or ℓ = 0 if y_0 = 0, and reduce modulo ℓ. The second equation makes z_0 a unit, the third then gives (y_B)_{f'} ≡ 0, and the first becomes 0 ≡ 1. So y_0 has no prime factor and is nonzero. ∎

**Lemma 2.2 (the D-gadget removes cross-talk).** For every solution (x,y,z) there is a solution (x̃,y,z̃) with the same output, x̃_C = z̃_C = 0.

*Proof.* By Lemma 2.1, y_0 = ±1. (xD) says (x_C)_d y_0 = x_0(y_C)_d for d = 1..n, so x_C = s·y_C with s = y_0x_0 ∈ Z. Likewise z_C = t·y_C with t = y_0z_0. Put x̃ = x − sy and z̃ = z − ty. Since μ(y,y,·) = 0, μ(x̃,y,·) = μ(x,y,·) and μ(y,z̃,·) = μ(y,z,·), and μ(x̃,y,z̃) = μ(x,y,z) because μ(x,y,y) = μ(y,y,z) = 0. ∎

**Proposition 2.3 (pure equations).** Under the frame hypothesis,

S(μ;α,γ) = { aᵀz_A : y_C ∈ C with (y_C)_0 = ±1, ∃z_A M(y_C)z_A = g, ∃x_B M(y_C)ᵀx_B = a }.

The value aᵀz_A equals x_Bᵀg and does not depend on the choice of z_A or x_B.

*Proof.* ⊆: by Lemma 2.2 take x_C = z_C = 0. Then (xA) reads M(y_C)ᵀx_B = a and (zB) reads M(y_C)z_A = g; Lemma 2.1 gives (y_C)_0 = ±1. The output is aᵀz_A = x_BᵀM(y_C)z_A = x_Bᵀg, which also shows independence of the choices.
⊇: given y_C, z_A, x_B, put y = y_C, x = x_B, z = z_A (all other components 0). (xA), (zB) hold by assumption. (xB) and (zA) read 0 = 0. (xD), (zD) hold since x_C = z_C = 0. (xC): T(0,0,w) − T(0,x_B,w) + 0 = 0. (zC): the C-component of μ(y,z,·) is T(y_A,z_B,w) − T(z_A,y_B,w) + Σ_d[y_dω_d(z_C,w) − z_dω_d(y_C,w)] = 0, as y_A = y_B = 0, z_C = 0, z_d = 0. The output is aᵀz_A. ∎

**Theorem F.** Given arbitrary A_0..A_n (size N_B × N_A), a, g, adjoin the frame block (two new columns f, h, two new rows f', h', entries 1 at (f',f) and (h',h) in A_0 only, a_f = 1, a_h = 0, g_{f'} = 0, g_{h'} = 1). Then S(μ;α,γ) = { y_0·aᵀw : y_0 = ±1, y' ∈ Z^n, M(1,y')w = g and M(1,y')ᵀξ = a solvable }, a computed on the original coordinates. PROVED-informal.

*Proof.* The frame block is a direct summand of M. Its own equations are y_0(z_A)_f = 0, y_0(z_A)_h = 1, y_0(x_B)_{f'} = 1, y_0(x_B)_{h'} = 0, always solvable when y_0 = ±1, and they contribute a_f(z_A)_f = 0 to the output. On the original block, M(y_0,y) = y_0M(1,y') with y' = y_0y (as y_0² = 1), so solutions correspond by z_A = y_0w, x_B = y_0ξ, and the output is y_0aᵀw. Apply Proposition 2.3. ∎

## 3. Theorem G (Problem B\*)

Let P ∈ Z[y_1,…,y_n] have degree ≤ m, P = Σ_{|ν|≤m} p_ν y^ν. Let Mon = {ν ∈ Z_{≥0}^n : |ν| ≤ m}. For ν ≠ 0 let i(ν) be the least i with ν_i > 0.

* Columns (A, before framing): one coordinate v_ν for each ν ∈ Mon.
* Rows (B, before framing): r_0; r_ν for each ν ∈ Mon∖{0}; r_P.
* A_0: entry 1 at (r_0, v_0); entry 1 at (r_ν, v_ν); entry p_ν at (r_P, v_ν).
* A_i (i = 1..n): entry −1 at (r_ν, v_{ν−e_i}) for every ν with i(ν) = i.
* g = e_{r_0} (the right-hand side 1 in row r_0, 0 elsewhere); a = e^*_{v_{e_1}} (reads the coordinate v_{e_1}).

So with y_0 = 1 the rows of M(1,y')w = g say: w_0 = 1; w_ν = y'_{i(ν)}w_{ν−e_{i(ν)}} for ν ≠ 0; Σ p_νw_ν = 0.

**Theorem G.** For μ, α, γ built from these data by Theorem F, S(μ;α,γ) = { ±t : ∃y_2..y_n P(t,y_2,…,y_n) = 0 }. PROVED-informal.

*Proof.* *z-system.* By induction on |ν|, the first two kinds of rows force w_ν = y'^ν. The last row then reads P(y') = 0. So M(1,y')w = g is solvable iff P(y') = 0, with the unique solution w_ν = y'^ν, and aᵀw = y'_1.

*x-system.* M(1,y')ᵀξ = a has one equation per column v_ν:
ξ_{r_ν} − Σ_{ν' : i(ν') = i, ν'−e_i = ν} y'_i ξ_{r_{ν'}} + p_νξ_{r_P} = δ_{ν,e_1}   (with ξ_{r_0} in place of ξ_{r_ν} for ν = 0).
Put ξ_{r_P} = 0 and solve for ξ_{r_ν} in order of decreasing |ν|: the equation for ν involves, besides ξ_{r_ν}, only ξ_{r_{ν'}} with |ν'| = |ν| + 1. Every ξ obtained is an integer. So the x-system is always solvable.

By Theorem F, S = { y_0y'_1 : y_0 = ±1, P(y') = 0 } = ±{ t : ∃y_2..y_n P(t,y_2,…,y_n) = 0 }. ∎

The construction is effective: s = dim U = (|Mon| + 2) + (|Mon| + 3) + (n + 1) + n = 2|Mon| + 2n + 6 (columns with frame, rows with frame, C, D).

**Remark (right unknowns and divisibility come free).** Theorem F accepts any bilinear system, not only polynomial equations. With right unknowns (columns with no defining chain row, as in the polynomial-linear normal form of the folder FewLeftUnknownsPinning, Lemma 1.1), conditions such as D(y') | E(y') or gcd-divisibilities are imposed directly. The only extra requirement is that the transposed system M(1,y')ᵀξ = a be solvable whenever the main one is; in the triangular designs above this is automatic for a supported on chain columns.

## 4. Corollary H (topological realisation)

Let A ⊆ Z be symmetric, computably enumerable, 0 ∈ A. By [II, §6, normal form] (Davis–Putnam–Robinson–Matiyasevich plus Lagrange), A = {0} ∪ ±{y_1 : P(y) = 0} for some integer polynomial P. Theorem G gives (μ,α,γ) with S(μ;α,γ) = ±{y_1 : P(y) = 0}. By Sullivan's theorem there is a closed oriented 3-manifold Y with H_1(Y;Z) torsion-free and triple cup product form μ; α, γ correspond to classes η_1, η_2 ∈ H²(Y;Z) by Poincaré duality. Theorem A\* of [II] gives closed oriented connected 8-manifolds M, N with D(M,N) = {0} ∪ S(μ_Y;η_1,η_2) = A.

Status: PROVED-informal, given Theorem A\* of [II] (which rests on Mostow rigidity, Gromov's inequality, Belolipetsky–Lubotzky and principal-bundle facts), Sullivan's realisation theorem with torsion-free H_1 (cited from memory, as in [I], [II]), and DPRM.

Examples, all now mapping degree sets of closed 8-manifolds: {0} ∪ ±{primes}; {0} ∪ ±{2^k : k ≥ 0}; {0} ∪ ±K for K the halting set (coded in Z_{>0}), which is not decidable. The first answers the "first unsolved instance" named in [I, §8]. Lemma E of [II] shows the first cannot come from any symmetrised polynomial image; the gain comes from the solvability conditions, which polynomial images do not have.

## 5. Kill-first checks

* (a) Decidability of membership: no. By Theorem G, S can be ±K with K undecidable.
* (b) Forced closure: S = −S always ((x,y,z) ↦ (−x,−y,−z)). Nothing more is forced: every symmetric c.e. set is an S. In particular S need not contain an infinite progression, need not be closed under multiplication by squares, and need not have the "infinitely many multiples" property of Lemma E of [II] (primes).
* (c) Sanity: {0} ∪ ±{primes} and {0} ∪ ±{2^k} are covered (both are Diophantine).

## 6. Routes tried before the D-gadget (recorded for others)

1. **Frames alone.** Lemma 2.1 forces y_0 = ±1 even under cross-talk, but (zB) still reads M(y_C)z_A − M(z_C)y_A = g, so chain rows y_0w_ν − y_iw_{ν−e_i} acquire the extra terms −(z_C)_0(y_A)_ν + (z_C)_i(y_A)_{ν−e_i}. KILLED as a complete method.
2. **Forcing y_A = 0 through (xC).** With y_B = 0, (xC) gives x_BᵀA_ky_A = 0 for the n+1 indices k only: n+1 equations for N_A unknowns. Enlarging the family {A_k} makes M(y_C) too flexible unless the new coefficients are pinned. KILLED.
3. **Automorphisms u ↦ u + Ψ(u_C) with Ψ: C → A.** These preserve μ_1 iff A_kΨe_j = A_jΨe_k; with A_0 = I this is commutation of the A_k, i.e. the setting of Theorem B of [I], where only polynomial images arise. KILLED as a way to absorb y_A in non-commuting designs.
4. **Commuting self-adjoint designs with non-unit p.** Over Q the output is the rational function J(â,Φ(y_E)^{-1}ĝ) whatever y_W is (the computation of [I, §5, Step 2] goes through over Q), and only integrality conditions remain; no route to general Diophantine conditions was found. Superseded.

The decisive observation is that the conditions depend on x, y, z only through the bivectors x∧y and y∧z, so x and z may be moved along y. Making x_C and z_C parallel to y_C (the D-gadget) and y_C primitive (the frame) lets the move delete every cross-talk term.

## 7. Open

1. **Asymmetric sets.** The target of Theorem A\* has −1 in its self-degree set ([II, Lemma 3.1]), so only symmetric sets arise. An asymmetric version needs an even-rank analogue of Theorem A\* together with an analogue of Theorem F; [II, §5] rules out fibred 4-dimensional sources. The full conjecture "every c.e. set containing 0 is a mapping degree set" remains OPEN.
2. **Dimension.** Cor H is in dimension 8. Whether 7 or lower dimensions suffice for all symmetric c.e. sets is open.
3. **Size.** For a fixed universal Diophantine polynomial, Theorem G gives a single (μ,α,γ) family of bounded rank parametrised by the coefficients; explicit rank bounds were not optimised.

## 8. What it rests on

* Theorem A\* of [II], with its sources listed there.
* D. Sullivan, *On the intersection ring of compact three dimensional manifolds*, Topology 14 (1975): every alternating trilinear form on a free abelian group of finite rank is the triple cup product form of a closed oriented 3-manifold with torsion-free H_1. Cited from memory.
* Davis–Putnam–Robinson–Matiyasevich; Lagrange's four-square theorem.
* Löh–Uschold, Proposition A.1 (degree sets are c.e.), as quoted in arXiv 2303.11922 and 2301.13719; only for the "only if" direction.

## 9. Weakest steps

1. Inherited: Sullivan's theorem with torsion-free H_1 (cited from memory), and the Belolipetsky–Lubotzky reading in [II, Lemma 1.4].
2. In the new algebra: the component formulas of Lemma 1.1 (sign conventions). The proof is insensitive to signs in the cross-talk terms, because they are removed by Lemma 2.2, which uses only that the conditions are unchanged under x ↦ x − sy, z ↦ z − ty. The frame argument uses three equations whose signs only matter up to units modulo ℓ.
3. Lemma 2.2 needs y_C primitive; this is exactly what Lemma 2.1 supplies, through (y_C)_0 = ±1.
