# Small rationally inflexible Poincaré duality algebras: dimensions 18 and up (even), 21 and up (odd)

Everything below refers to the paper *Simply connected strongly inflexible manifolds* (D. Ganz, December 2026; short version in the repository note SimplyConnectedStronglyInflexibleManifolds) and cites its results by number. "The converse theorem" is the repository note StrongInflexibilityIsRationalInflexibility: a simply connected closed manifold is strongly inflexible if and only if its minimal model is rationally inflexible.

## Results table

| # | Statement | Status |
|---|---|---|
| A | Criterion: let R = S ⊗ Λz, where S is pure, generated in degrees 2 and 3, and has monomial quadratic differentials. If the stabiliser condition and the separation condition hold, then every degree-0 derivation commuting with d acts nilpotently on R. Hence R is rationally inflexible when it is elliptic (Lemma 1). | PROVED |
| B | Even family E_j (j ≥ 0). Elliptic, minimal, formal dimension 18 + 2j, rationally inflexible (Theorem 2). | PROVED |
| C | Odd family O_j (j ≥ 0). Elliptic, minimal, formal dimension 21 + 2j, rationally inflexible (Theorem 3). | PROVED |
| D | Simply connected closed strongly inflexible n-manifolds exist for every n in S_new = {even n ≥ 18} ∪ {odd n ≥ 21}. Question 10.2(2) has a negative answer in every such degree (Corollary 4). | PROVED |
| E | Closed simply connected manifolds whose minimal model is rationally inflexible exist in every n ∈ S_new \ {20, 24, 28, 32} (Corollary 5). | PROVED |
| E′ | The same for n ∈ {20, 24, 28, 32}: the models E_1, E_3, E_5, E_7 are realised by manifolds. | PARTIAL: the intersection form on H^{n/2} was computed by machine and has an explicit Lagrangian; the hand computation of this form is missing |
| F | Explicit certificate P with dP = ∂ν for E_0 (n = 18, ν = y^9), 93 terms. | PROVED as a finite identity, which can be checked by hand term by term. It was found by computer and verified exactly |
| G | Identity (k − N)u ≡ −E(P) modulo coboundaries, for every certificate of a class u of degree k (Lemma 6). | PROVED |
| H | Lower bounds. No improvement: no nonzero rigid class in degree ≤ 7 (Theorem 11.10). The smallest dimension of a strongly inflexible simply connected closed manifold now lies in [8, 18] (the two notions agree by the converse theorem). Dimension 19 is open. | OPEN; the only bound is the one KNOWN from Theorem 11.10 |
| I | No rationally inflexible algebra of the shape in item A (one extra generator z) has formal dimension < 18 within the enumerated range. | Enumeration-only data |

**Final statements.**

- Simply connected closed strongly inflexible manifolds exist in every dimension n ∈ S_new = {n even, n ≥ 18} ∪ {n odd, n ≥ 21}.
- No simply connected Sullivan algebra has a nonzero infinitesimally rigid class in degree ≤ N_new = 7. This is unchanged from Theorem 11.10. Hence no model with rationally inflexible fundamental class exists in dimension ≤ 7.
- Gromov's question 10.2(2) has a negative answer in every degree m ∈ S_new. It has a positive answer in degrees 1–6 (Crowley–Löh). Degrees 7–17 and 19 remain open.

S_new contains the set S of Theorem 8.4. In the open range of question 12.8 it adds every even n in 18..34, every odd n in 37..69, and every n ≡ 1 mod 4 in 73..105, plus the new odd values 21..35.

---

## 1. Setting and notation

R = (ΛV, d) is a simply connected minimal Sullivan algebra over Q of finite type. Notation from the paper:

- Ω_R and ∂ are as in Section 3.
- A class [u] is infinitesimally rigid if [∂u] = 0 (Definition 3.6).
- A certificate is P with dP = ∂u.

Theorem 5.7: when R has Poincaré duality (PD) cohomology of formal dimension n, the following are equivalent:

- (a) R is rationally inflexible;
- (c) every degree-0 derivation θ of R with θd = dθ satisfies θ[ν] = 0;
- (d) [∂ν] = 0.

**Standing shape.** Fix integers K ≥ 1 and m ≥ 1.

- W = Q{x_1, …, x_K} sits in degree 2 and A = Q{a_1, …, a_m} in degree 3.
- S = (Λ(W ⊕ A), d) with d x_i = 0 and d a_j = μ_j, where μ_1, …, μ_m are *distinct quadratic monomials* in the x_i.
- R = S ⊗ Λz with |z| = 2h − 1 ≥ 5 and dz = F, where F ∈ S^{2h} is a cocycle that lies in Λ^{≥2}.

R is a minimal Sullivan algebra: d(A) ⊂ Λ²W and dz ∈ Λ^{≥2}.

**Multigrading.** Give x_i the multidegree e_i ∈ Z^K and a_j the multidegree of μ_j. Then d is multihomogeneous of multidegree 0. So S = ⊕_μ S_μ as a complex, and H(S) = ⊕_μ H(S)_μ. For t = (t_1, …, t_K) ∈ Q^K and a multidegree μ, write χ_μ(t) = Σ μ_i t_i.

**Lower grading.** The lower grading counts odd letters. d lowers it by one. In lower degree 0 the boundaries are exactly the ideal (μ_1, …, μ_m) of Q[x_1, …, x_K], because d(p a_j) = p μ_j.

## 2. The criterion (item A)

Let gl(W) act on Q[W]_2 by derivations: M(pq) = M(p)q + pM(q). Let U = span(μ_1, …, μ_m) and 𝔤 = {M ∈ gl(W) : M(U) ⊂ U}.

**Lemma 1.** Assume the following.

1. *(Stabiliser.)* 𝔤 = 𝔡 ⊕ 𝔫. Here 𝔡 is the diagonal matrices. 𝔫 is spanned by elementary matrices E_{ki}: x_i ↦ x_k, with (k, i) in a set Π. There is a linear form λ on Z^K with λ(e_k − e_i) < 0 for all (k, i) ∈ Π.
2. *(Separation.)* Write F = Σ_q F_q with F_q ∈ S_{μ_q} and the μ_q pairwise distinct.
   - Each class [F_q] ≠ 0 in H(S).
   - μ_p + e_k − e_i ≠ μ_q for all p, q and all (k, i) ∈ Π.
   - The only solution (t, ℓ) ∈ Q^K × Q of the linear system χ_{μ_q}(t) = ℓ (for all q) is t = 0, ℓ = 0.

Then every degree-0 derivation θ of R with θd = dθ is nilpotent on each R^k. If, in addition, H(R) has PD of formal dimension n, then R is rationally inflexible.

*Proof.*

**Step 1: θ preserves S and is determined by a matrix in 𝔤.**

- R^2 = W, because R has no elements of degree 1.
- R^3 = A, because a product of degree 3 would need a factor of degree 1.
- So θ(W) ⊂ W and θ(A) ⊂ A, and therefore θ(S) ⊂ S.
- Write θ|_W = M ∈ gl(W) and θ(a_j) = Σ_k n_{jk} a_k. Applying d gives M(μ_j) = Σ_k n_{jk} μ_k. Hence M ∈ 𝔤.
- The μ_k are linearly independent, so the matrix (n_{jk}) is determined by M.

**Step 2: decompose θ|_S.**

- Write M = D + N with D = diag(t_1, …, t_K) ∈ 𝔡 and N ∈ 𝔫. Both D and N lie in 𝔤.
- Each of D and N therefore determines a derivation of S that commutes with d, call them θ_D and θ_N, and θ|_S = θ_D + θ_N.
- θ_D multiplies S_μ by χ_μ(t). This holds on generators, and both sides are derivations.
- Every E_{ki} with (k, i) ∈ Π maps S_μ into S_{μ + e_k − e_i}. This holds for x_i directly. For a_j the image is a combination of a's whose μ's are obtained from μ_j by one replacement of x_i by x_k. So θ_N maps S_μ into ⊕_{(k,i)∈Π} S_{μ + e_k − e_i}.

**Step 3: θ(z).** R^{2h−1} = S^{2h−1} ⊕ Qz, so θ(z) = ℓz + Q with ℓ ∈ Q and Q ∈ S^{2h−1}. From dθ(z) = θ(dz) we get

ℓF + dQ = θ_D(F) + θ_N(F).

**Step 4: all weights vanish.** Take the S_{μ_q} component of this equation.

- By separation, θ_N(F) has no component in any S_{μ_q}.
- So (χ_{μ_q}(t) − ℓ) F_q = d(Q_{μ_q}).
- Since [F_q] ≠ 0, this forces χ_{μ_q}(t) = ℓ for every q.
- By the separation hypothesis, t = 0 and ℓ = 0. Hence θ|_S = θ_N and θ(z) = Q ∈ S.

**Step 5: θ_N is nilpotent on S^k.** θ_N lowers the value of λ on multidegrees by at least min_Π |λ(e_k − e_i)| > 0. On the finite-dimensional space S^k only finitely many multidegrees occur, so λ is bounded on them. Hence θ_N is nilpotent on S^k.

**Step 6: θ is nilpotent on R^k.**

- R^k = S^k ⊕ S^{k−2h+1}z.
- θ(S^k) ⊂ S^k, where θ = θ_N is nilpotent.
- θ(sz) = θ_N(s)z ± sQ ≡ θ_N(s)z modulo S^k.
- So θ is block-triangular with nilpotent diagonal blocks, hence nilpotent.

**Step 7: conclusion.** If H^n(R) ≅ Q, then θ induces a nilpotent endomorphism of a 1-dimensional space, which is 0. So θ[ν] = 0. This is condition (c) of Theorem 5.7, and (c) ⇒ (a) gives rational inflexibility. ∎

**Ellipticity and PD.** These are KNOWN facts (Halperin; Félix–Halperin–Thomas, *Rational Homotopy Theory*, Section 32 and Proposition 38.3).

- R with V finite-dimensional is elliptic if and only if its associated pure algebra is elliptic. The associated pure algebra keeps d on even generators and replaces dz by its component d_σz in Λ(W).
- A pure algebra is elliptic if and only if the only common complex zero of the μ_j and of d_σz is 0.
- An elliptic algebra has PD cohomology of formal dimension n = Σ_{odd v}|v| − Σ_{even v}(|v| − 1).
- Here that gives n = 3m + (2h − 1) − K.

## 3. The even family (item B)

**Definition.** Fix j ≥ 0 and put h = 4 + j. E_j has:

- generators x, y, u, v of degree 2; a, b, c, e, f of degree 3; z of degree 2h − 1 = 7 + 2j;
- differentials
  - da = uv, db = yv, dc = yu, de = xv, df = x²,
  - dz = y^j W + x y^{h−1} + y^h + u^h + v^h, where W = u b e − y a e + x a b.

**Theorem 2.** E_j is a simply connected elliptic minimal Sullivan algebra with PD cohomology of formal dimension 18 + 2j, and it is rationally inflexible.

*Proof.*

**dW = 0.** Since b and e are odd, d(be) = db·e − b·de. Then:

- d(ube) = u(yv)e − ub(xv),
- d(yae) = y(uv)e − ya(xv),
- d(xab) = x(uv)b − xa(yv).

So dW = uyve − xuvb − yuve + xyva + xuvb − xyva = 0. Hence d(dz) = 0. Minimality and simple connectivity are clear.

**Ellipticity and formal dimension.** d_σz = x y^{h−1} + y^h + u^h + v^h.

- A common complex zero of uv, yv, yu, xv, x² and d_σz has x = 0.
- At most one of y, u, v is nonzero there.
- Then d_σz = 0 forces that one to vanish too.

So E_j is elliptic, and by Section 2, n = 3·5 + (2h − 1) − 4 = 2h + 10 = 18 + 2j.

**Stabiliser.** Order the variables (x, y, u, v). U = span(uv, yv, yu, xv, x²), and its complement among quadratic monomials is {y², u², v², xy, xu}. Write M(x_i) = Σ_k m_{ki}x_k. Requiring the complement coefficients to vanish gives:

| Image | Complement coefficient | Conclusion |
|---|---|---|
| M(x²) | xy, xu | m_yx = m_ux = 0 |
| M(uv) | v², u², xu | m_vu = m_uv = m_xv = 0 |
| M(yv) | v², y² | m_vy = m_yv = 0 |
| M(yu) | u², y², xu, xy | m_uy = m_yu = m_xy = m_xu = 0 |
| M(xv) | v² | m_vx = 0 |

All twelve off-diagonal entries vanish. So 𝔤 = 𝔡 and Π = ∅.

**Multidegrees.** With order (x, y, u, v):

- a = (0,0,1,1), b = (0,1,0,1), c = (0,1,1,0), e = (1,0,0,1), f = (2,0,0,0).
- Each of ube, yae, xab has multidegree (1,1,1,2), so y^jW is homogeneous of multidegree (1, 1 + j, 1, 2).
- The pieces of F and their multidegrees:

| Piece | Multidegree |
|---|---|
| y^jW | (1, 1+j, 1, 2) |
| xy^{h−1} | (1, h−1, 0, 0) |
| y^h | (0, h, 0, 0) |
| u^h | (0, 0, h, 0) |
| v^h | (0, 0, 0, h) |

These are pairwise distinct.

**Non-vanishing of the pieces.**

- xy^{h−1}, y^h, u^h and v^h are monomials of lower degree 0. None of them is divisible by uv, yv, yu, xv or x², so none lies in the ideal of boundaries.
- y^jW has lower degree 2. Boundaries in its multidegree come from S_3 in that multidegree. A product of three distinct odd letters has to fit inside (1, 1+j, 1, 2):
  - f is excluded (x-component 2);
  - abc has multidegree (0,2,2,2), abe (1,1,1,3), ace (1,1,2,2), so all three are excluded;
  - bce has multidegree (1,2,1,2), so it is allowed only if j ≥ 1, multiplied by y^{j−1}.
- For j = 0 there are therefore no boundaries in this multidegree, and W ≠ 0.
- For j ≥ 1, d(y^{j−1}bce) = y^j vce − y^j ube + xy^{j−1}vbc. This does not contain the monomial y^{j+1}ae, which occurs in y^jW. So y^jW is not a multiple of it.
- Hence [y^jW] ≠ 0.

**Linear system.** χ_{μ_q}(t) = ℓ for all q gives:

- h t_y = h t_u = h t_v = ℓ, so t_y = t_u = t_v = ℓ/h;
- t_x + (h − 1) t_y = ℓ, so t_x = ℓ/h;
- t_x + (1 + j) t_y + t_u + 2 t_v = ℓ, so (5 + j)ℓ/h = ℓ, that is ℓ/h = 0.

Hence ℓ = 0 and t = 0.

Lemma 1 applies (with Π = ∅), and E_j is rationally inflexible. ∎

## 4. The odd family (item C)

**Definition.** Fix j ≥ 0 and put h = 4 + j. O_j has:

- generators x, y, u, v of degree 2; a, b, c, e, f, g of degree 3; z of degree 2h − 1;
- differentials
  - da = v², db = uv, dc = yv, de = yu, df = xu, dg = x²,
  - dz = y^j(W_1 + W_2) + x y^{h−1} + y^h + u^h, where W_1 = vbc − uac + yab and W_2 = vef − ybf + xbe.

**Theorem 3.** O_j is a simply connected elliptic minimal Sullivan algebra with PD cohomology of formal dimension 21 + 2j, and it is rationally inflexible.

*Proof.*

**Cocycles.**

- d(vbc) = uv²c − yv²b, d(uac) = uv²c − uyva, d(yab) = yv²b − yuva. Hence dW_1 = 0.
- d(vef) = yuvf − xuve, d(ybf) = yuvf − xyub, d(xbe) = xuve − xyub. Hence dW_2 = 0.

**Ellipticity and formal dimension.** d_σz = xy^{h−1} + y^h + u^h.

- A common zero of v², uv, yv, yu, xu, x² and d_σz has x = v = 0 and yu = 0.
- Then d_σz = 0 forces y = u = 0.

So O_j is elliptic, and n = 3·6 + (2h − 1) − 4 = 2h + 13 = 21 + 2j.

**Stabiliser.** U = span(v², uv, yv, yu, xu, x²), and its complement is {y², u², xy, xv}. Requiring the complement coefficients to vanish gives:

| Image | Complement coefficient | Conclusion |
|---|---|---|
| M(x²) | xy, xv | m_yx = m_vx = 0 |
| M(v²) | xv | m_xv = 0 |
| M(uv) | xv, u² | m_xu = m_uv = 0 |
| M(yv) | xv, y² | m_xy = m_yv = 0 |
| M(yu) | u², y² | m_uy = m_yu = 0 |
| M(xu) | u², xv | m_ux = m_vu = 0 |

The only free off-diagonal entry is m_vy. Indeed E_{vy}: y ↦ v maps yv ↦ v² and yu ↦ uv, both in U. So 𝔤 = 𝔡 ⊕ Q·E_{vy}, Π = {(v, y)}, and λ = (y-component) satisfies λ(e_v − e_y) = −1 < 0.

**Multidegrees.**

- a = (0,0,0,2), b = (0,0,1,1), c = (0,1,0,1), e = (0,1,1,0), f = (1,0,1,0), g = (2,0,0,0).
- The pieces of F are y^jW_1, y^jW_2, xy^{h−1}, y^h and u^h, with multidegrees

| Piece | Multidegree | Shifted by e_v − e_y |
|---|---|---|
| y^jW_1 | (0, 1+j, 1, 3) | (0, j, 1, 4) |
| y^jW_2 | (1, 1+j, 2, 1) | (1, j, 2, 2) |
| xy^{h−1} | (1, h−1, 0, 0) | (1, h−2, 0, 1) |
| y^h | (0, h, 0, 0) | (0, h−1, 0, 1) |
| u^h | (0, 0, h, 0) | killed by E_{vy} |

- The unshifted multidegrees are pairwise distinct.
- The shifted ones have v-components 4, 2, 1, 1, while the pieces have v-components 3, 1, 0, 0, 0. Compare entries: (1, j, 2, 2) and (1, h−2, 0, 1) and (0, h−1, 0, 1) match no piece. So separation holds.

**Non-vanishing.**

- y^h, u^h and xy^{h−1} are not divisible by any of v², uv, yv, yu, xu, x².
- For y^jW_1, of multidegree (0, 1+j, 1, 3), f and g are excluded (x-component 0). Triples from a, b, c, e:
  - abc = (0,1,1,4) and abe = (0,1,2,3) are excluded, and so is bce = (0,2,2,2);
  - ace = (0,2,1,3) is allowed only for j ≥ 1, times y^{j−1}.
  - d(y^{j−1}ace) = y^{j−1}v²ce − y^j vae + y^j uac contains no term vbc. So it is not proportional to y^jW_1, which contains y^jvbc.
- For y^jW_2, of multidegree (1, 1+j, 2, 1), a and g are excluded. Triples from b, c, e, f:
  - bce = (0,2,2,2), bcf = (1,1,2,2) and bef = (1,1,3,1) are excluded;
  - cef = (1,2,2,1) is allowed only for j ≥ 1, times y^{j−1}.
  - d(y^{j−1}cef) = y^j vef − y^j ucf + xy^{j−1}uce does not contain y^{j+1}bf. So it is not proportional to y^jW_2.

**Linear system.**

- h t_y = h t_u = ℓ and t_x + (h − 1)t_y = ℓ give t_x = t_y = t_u = ℓ/h.
- The y^jW_2 equation gives (4 + j)ℓ/h + t_v = ℓ, so t_v = 0.
- The y^jW_1 equation gives (2 + j)ℓ/h + 3t_v = ℓ, so 2ℓ/h = 0.

Hence everything vanishes. Lemma 1 applies, and O_j is rationally inflexible. ∎

## 5. Consequences (items D, E, E′)

**Corollary 4.** For every n ∈ S_new = {even n ≥ 18} ∪ {odd n ≥ 21}:

- there is a simply connected closed strongly inflexible n-manifold, and
- Question 10.2(2) has a negative answer in degree n.

*Proof.*

- Take R = E_{(n−18)/2} or O_{(n−21)/2}.
- By Theorems 2 and 3 and Theorem 5.7, (a) ⇒ (d), the class [ν] is a nonzero infinitesimally rigid class of degree n ≥ 18.
- Corollary 10.8 gives the manifold and the negative answer. Alternatively, use Theorem 10.3.

∎

**Corollary 5.** For every n ∈ S_new \ {20, 24, 28, 32} there is a simply connected closed smooth n-manifold whose minimal model is rationally inflexible.

*Proof.*

- **n odd.** Theorem 2.11 applies to O_j, since n ≥ 21 is not divisible by 4.
- **n ≡ 2 mod 4.** Theorem 2.11 applies to E_j in the same way.
- **n ≡ 0 mod 4 and n ≥ 36.** Write n = n_1 + n_2 with n_1, n_2 ≡ 2 mod 4 and n_1, n_2 ≥ 18. For example 36 = 18 + 18 and n = 18 + (n − 18). Take T_1 × T_2, where T_1 and T_2 realise E_{(n_1−18)/2} and E_{(n_2−18)/2}. This product is rationally inflexible by Proposition 6.6.

The theorem statement for these n then follows from Theorem 6.1. ∎

**Item E′ (PARTIAL).** For n ∈ {20, 24, 28, 32} the model E_j itself needs the condition of Theorem 2.11 on H^{n/2}. A sufficient condition, with all p_i = 0, is that the intersection form is hyperbolic over Q, that is, nondegenerate with an isotropic subspace of half the dimension.

The Gram matrices were computed by machine, exactly. The bases and matrices below are machine output. A hand derivation of each entry is the missing step.

**n = 20 (E_1), H^10 of dimension 8.**

- Basis:
  - e0 = v^5, e1 = u^5, e2 = y^5,
  - e3 = v²cf − uvbf − xvce + xube,
  - e4 = u²be − yuae + xuab, which is uW,
  - e5 = xu^4,
  - e6 = v²cf − yvaf − xvce + xyae,
  - e7 = yube − y²ae + xyab, which is yW.
- Fundamental class: ν = y^10. Entries are coefficients of [ν].
- The nonzero entries are:
  - b(e0,e3) = b(e0,e6) = 1/2, b(e1,e3) = −1/2,
  - b(e2,e2) = 1, b(e2,e6) = b(e2,e7) = −1/2,
  - b(e4,e5) = −1/2.
- span(e0, e1, e4, e7) is isotropic of dimension 4.

**n = 24, 28, 32 (E_3, E_5, E_7), H^{n/2} of dimension 10.**

- The matrices are identical. The nonzero entries are:
  - b(e0,e3) = 1/2, b(e1,e4) = −1/2,
  - b(e2,e2) = 1, b(e2,e7) = b(e2,e8) = b(e2,e9) = −1/2,
  - b(e5,e6) = −1/2, b(e8,e9) = 1/2.
- span(e0, e1, e5, e7, e9) is isotropic of dimension 5.
- For n = 24 the basis is:
  - e0 = v^6, e1 = u^6, e2 = y^6, e9 = xy^5, e6 = xu^5,
  - e5 = u²W,
  - e8 = y²W.
  - e7 = yv²cf − y²vaf − xyvce + xy²ae.
  - e3 = v³cf − uv²bf − xv²ce + xuvbe, and e4 = uv²cf − u²vbf − xuvce + xu²be.

## 6. Explicit certificate for E_0 (item F)

R = E_0 (n = 18), with fundamental cocycle ν = y^9. Write P = Σ_w P_w ẇ, with the conventions of Section 3 of the paper. The following P satisfies dP = ∂ν in Ω_R; this was checked exactly by computer. The certificate was found by computer and is recorded as a finite identity. Theorem 2 does not depend on it.

```
P_x = 18 v c e z - 18 u^3 a c e - 18 y a e z + 27 y^2 v b c f - 18 y^3 b c e - 27 x y^2 b c e - (63/2) x y^3 z
P_y = 18 v a f z - 63 v^3 a b e + 63 u b e z + 135 u^3 v^3 a - 135 u^4 z - 63 y a e z - 27 y^2 v c e f + 54 y^2 v b c f
      - (27/2) y^2 u b e f + (117/2) y^3 a e f + 18 y^3 a b f + 153 y^3 v^3 e - 9 y^3 v^3 b + 126 y^3 u^3 c + 9 y^4 z
      - 45 y^6 f + 63 x a b z - 54 x y^2 b c e - (81/2) x y^2 a b f - 81 x y^3 z - 54 x y^5 f
P_u = 54 u^2 v a c f - 54 u^3 a b f - 135 u^6 c - 72 y^3 u^3 f - 18 x b e z - 54 x u^2 a c e - 288 x y^3 u^2 c
P_v = 45 a b c e f + 36 v c f z - 18 v^3 a b f - 18 u b f z - 18 u^3 a c f + 72 y v^2 a b e + 18 y^3 c e f - 18 y^3 b c f
      - 18 x c e z - 36 x v^2 a b e
P_a = -9 v b c e f - 18 u^3 v c f + 18 u^4 b f + 18 x v^3 b e + 18 x u^3 c e + 18 x y e z - 18 x^2 b z
P_b = 9 v a c e f - 18 v^4 a f - 27 u a b e f - 18 u v f z - 18 u^4 a f - 18 y^3 v c f - 18 y^3 u e f + 18 x y^3 c e
      - 72 x y^3 v^3 + 18 x^2 a z
P_c = 72 u^4 b e + 135 u^7 - 72 y u^3 a e + 72 x u^3 a b + 216 x y^3 u^3
P_e = 9 v a b c f - 18 v^4 c e + 18 y v^3 a e - 18 y^3 v c f + 18 y^3 u b f - 27 x a b c e + 18 x v c z + 18 x u^3 a c
      - 18 x y a z + 18 x y^3 b c - 72 x y^3 v^3
P_f = (207/4) y^3 v^4 + (63/4) y^3 u^4 + (27/4) y^7 + (27/4) x y^6
P_z = -9 v^2 c f + 9 u v b f - 18 y u b e + 18 y^2 a e + 9 x v c e + (9/2) x u b e - (27/2) x y a e - 18 x y a b
      + 18 x y^4 + (27/2) x^2 a b + 18 x^2 y^3
```

## 7. An identity for lower bounds (item G)

**Lemma 6.** Let R = (ΛV, d) be a Sullivan algebra. Define:

- N, the degree-0 derivation with N(v) = v for v ∈ V (word length);
- d_i, the component of d raising word length by i − 1;
- ε = Σ_{i≥3}(i − 2)d_i;
- E: Ω_R → R by E(rv̇) = (−1)^{|r|} r ε(v).

If u ∈ R^k and ∂u = dP, then (k − N)u = d L(P) − E(P), where L is the R-linear map L(rv̇) = r θ(v) with θ = Deg − N. In particular (k − N)u ≡ −E(P) modulo coboundaries.

*Proof.*

- θ = Deg − N is a degree-0 derivation, where Deg(r) = |r|r.
- [Deg, d] = d and [N, d](v) = Σ_i (i − 1)d_i v. Hence [θ, d](v) = −ε(v).
- For any degree-0 derivation θ, the R-linear map L(rv̇) = rθ(v) satisfies L∂ = θ, because both sides are derivations that agree on V.
- The differential on Ω_R is d(rv̇) = dr·v̇ + (−1)^{|r|} r ∂(dv). So
  (Ld − dL)(rv̇) = (−1)^{|r|} r (θ(dv) − dθ(v)) = (−1)^{|r|} r [θ, d](v).
- Therefore (k − N)u = θ(u) = L∂u = L dP = dL(P) − E(P).

∎

When d is quadratic (ε = 0) this recovers Corollary 5.11 for the positive weight |v| − 1. Lemma 6 measures exactly how far the cubic-and-higher part of d allows a rigid class to escape that corollary. I did not obtain a new lower bound from it (item H). A reduction for degree 8 was attempted and not completed: there, u can be taken to be a quartic polynomial in V^2 lying in the ideal generated by d(V^3).

## Enumeration-only data

All of the following are searches, not proofs. Tests were run modulo 2^61 − 1 or exactly, as stated.

**Search space.** R = S ⊗ Λz (or ⊗ Λ(z_1, z_2)), where:

- S is pure with K generators of degree 2 and m generators of degree 3;
- the da_j form a monomial antichain of degree ≤ maxdeg;
- dz runs over generic combinations of all multigraded pieces of H^D(S);
- a candidate passes the screening if it is elliptic, with the resultant test on coordinate planes.

Candidates were then tested by computing H^n, H^{n+1} and H^0(Der R) acting on H^n, exactly.

| K | maxdeg | m ≤ | D ≤ | n ≤ | z's | Candidates by n | Passing (rationally inflexible) |
|---|---|---|---|---|---|---|---|
| 2 | 4 | – | 20 | 36 | 1 | only n = 36, three candidates (one is the paper's R_36) | – |
| 3 | 3 | 5 | – | 35 | 1 | 2151 in total | n = 21, 23: none; n = 24: 15 |
| 4 | 3 | 6 | 20 | 23 | 1 | 1546 in total | n = 18: 24 of 60; n = 20: 101 of 154; n = 21: 38 of 76 |
| 4 | 3 | 7 | 26 | 40 | 1 | n: 18:15, 20:43, 21:44, 22:88, 23:154, 24:188, 25:438, …, 40:4072; **none for n ≤ 17 or n = 19** | not run beyond the families |
| 4 | 2 | – | – | 17 | 1 | none | – |
| 5 | 2 | 7 | 10 | 19 | 1 | none | – |
| 5 | 3 | 6 | 12 | 19 | 1 | none | – |
| 6 | – | – | – | 17 | 1 | none | – |
| 3, 2, 4, 5 | – | – | – | 21–24, 30, 17, 17 | 2 | only the single-z n = 24 example | – |

**Random quadric differentials.** K ∈ {2, 3, 4}, m ∈ {3, 4, 5}, D ∈ {6, 8, 10}, n ∈ [12, 17]. 8 seeds each; every PD instance had derivations moving ν.

**Random algebras of small degree.** Generic random algebras with generator degrees in {2, …, 9} were searched for nonzero rigid classes in degrees 8 to 12. 16 configurations with 200 trials each were run in degree 8, and 72 configurations with 60 trials each in degrees 9–12. No rigid class was found.

**Exact checks of the families.** An exact computation confirmed H^n = Q, H^{n+1} = 0 and that no derivation moves ν:

- for E_j with j = 0, …, 7 (n = 18, …, 32);
- for O_j with j = 0, …, 5 (n = 21, …, 31).

An independent computation of [∂ν] in Ω_R (modulo 2^61 − 1) confirmed rigidity for n = 18, 20, 22 and 21.

## Open questions

1. Is there a rationally inflexible PD algebra, or any simply connected Sullivan algebra with a nonzero rigid class, in some degree from 8 to 17, or in degree 19? The enumeration suggests that the "pure S plus one generator" shape cannot go below 18. A different shape, with generators of degree ≥ 4 or several non-pure generators, would be needed.
2. Give a hand proof that the forms on H^{n/2} of E_1, E_3, E_5 and E_7 are hyperbolic. This would settle item E′. Alternatively, find a different rationally inflexible model in those dimensions with a hand-checkable form.
3. Prove any lower bound N > 7 for rigid classes, even for restricted classes of algebras. Lemma 6 is a starting point.

## Relation to earlier work

- The upper bound 36 of question 12.8 came from the family R_{36+2j} of Theorem 7.10.
- The examples here replace the single "deficit-2" Massey-product mechanism of that family (Remark 7.9) with two ingredients:
  - several degree-3 generators with monomial quadratic differentials;
  - an F whose pieces have characters that are affinely independent over the stabiliser of the ideal.
- This lowers the even dimension to 18 and fills all the odd gaps from 21 upwards.
- The proof uses only condition (c) of Theorem 5.7, as in the paper's treatment of Amann's example (E2). In particular it needs no explicit fundamental cocycle.
- The paper's lower bounds (Theorem 11.10; dimension ≤ 6 formal by Crowley–Löh) are unchanged.
