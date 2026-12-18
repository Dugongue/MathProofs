# Ext-vanishing over finite-dimensional algebras is Skolem-hard

## Headline

**Theorem (Skolem barrier for Ext-orthogonality).** Take an integer linear recurrence u_m = w A^m c of order d, where A ∈ GL_d(Q). There is an explicit finite-dimensional Q-algebra Λ_A of dimension 2d+4, given by a quiver with two vertices and d+2 arrows and quantum-commutation relations, together with modules M_c of dimension d and N_w of dimension 2, such that dim Ext^n(M_c, N_w) = [u_n = 0] + [u_{n−1} = 0] for every n ≥ 1. So deciding "Ext^i(M,N) = 0 for all i > 0" for finite-dimensional Q-algebras is at least as hard as Skolem's problem, which is open from order 5 on. On the whole class of twisted dual-number extensions of hereditary algebras the problem is exactly as hard as Skolem's problem. The same algebra over F_p(t), fed Lech's sequence, gives Ext^n(M,N) ≠ 0 exactly for n ∈ {p^k, p^k+1}. That set is not eventually periodic, whereas in characteristic 0 the Skolem–Mahler–Lech theorem forces eventual periodicity on this class.


## Results

| # | Statement | Status |
|---|---|---|
| 1 | Ext formula for twisted dual numbers: for any finite-dimensional C, σ ∈ Aut(C), Λ = C[x;σ]/(x²) and C-modules L, L', we have Ext^n_Λ(L, L') ≅ ⊕_{p+q=n} Ext^p_C(L, L'_{σ^{−q}}). | PROVED |
| 2 | Skolem hardness. For A ∈ GL_d(Q) and nonzero c, w: dim Ext^n_{Λ_A}(M_c, N_w) = [u_n=0] + [u_{n−1}=0] (n ≥ 1) and dim Hom = [u_0=0]. Hence Skolem's problem reduces many-one to the complement of Ext-orthogonality, with order d mapping to the d-Kronecker quiver. | PROVED |
| 3 | Exact equivalence on the class of inflated modules over C[x;σ]/(x²), C the path algebra over Q of a finite acyclic quiver: Ext-orthogonality is many-one equivalent to the complement of Skolem's problem. Its Ext-support is a finite set plus finitely many arithmetic progressions, and eventual vanishing (Ext^n = 0 for n ≫ 0) is decidable. | PROVED (uses Skolem–Mahler–Lech and Berstel–Mignotte) |
| 4 | Characteristic p. (a) Over F_p(t), with Λ of dimension 10, M of dimension 3 and N of dimension 2: Ext^n(M,N) ≠ 0 ⟺ n ∈ {p^k, p^k+1 : k ≥ 0}. (b) Over any field finitely generated over F_p, Ext-orthogonality on the class of item 3 is decidable, and the Ext-support is p-normal. | (a) PROVED; (b) PROVED using Derksen's effective theorem |
| 5 | No free lunch for the AR condition. For L ≠ 0, the inflation of L is an Auslander–Reiten counterexample over C[x;σ]/(x²) exactly when L is an AR counterexample over C whose σ-orbit is totally orthogonal: RHom_C(L, L_{σ^{−q}}) = 0 for all q ≥ 1. A projective L never qualifies. | PROVED |
| 6 | Over a field algebraic over F_p, the syzygies of any Auslander–Reiten counterexample are pairwise non-isomorphic modulo projectives. Their dimensions tend to infinity, and #{j : dim Ω^j M ≤ D} ≤ (D+1)·q^{rD²}. | PROVED |
| 7 | Placement. For algebras over a computable field: the AR condition for a given (Λ, M) is Π⁰₁; "Λ satisfies the AR conjecture" is Π⁰₂; derived equivalence of finite-dimensional algebras over Q, or k-linear derived equivalence over any computable field, is Σ⁰₁. So Liang's "neither side c.e." phenomenon cannot occur for finite-dimensional algebras. | PROVED (derived part uses Rickard's theorems) |
| 8 | For monomial algebras the AR condition, and more generally "Ext^i(M,Y) = 0 for all i>0", is decidable. | PROVED (uses the Huisgen-Zimmermann syzygy theorem) |

---

## Conventions

k is a field and all algebras are finite-dimensional over k. Modules are finite-dimensional right modules. For an algebra C, an automorphism τ ∈ Aut_k(C) and a right C-module Y, the module Y_τ has the same underlying space and the action y ∗ c := y·τ(c).

An *integer linear recurrence sequence* (LRS) of order d is u_m = w A^m c with A ∈ M_d(Z) and c, w ∈ Z^d. Every sequence satisfying u_{m+d} = a_1u_{m+d−1}+…+a_du_m has this form, with A the companion matrix. If a_d = 0, the shifted sequence (u_{m+1}) satisfies a recurrence of smaller order. So, after checking finitely many initial terms, one may assume A ∈ GL_d(Q). Rational and integer LRS are interchangeable after clearing denominators.

*Skolem's problem* asks: given an LRS, does u_m = 0 for some m ≥ 0? It is decidable for order ≤ 4 (Mignotte–Shorey–Tijdeman, J. reine angew. Math. 349 (1984); Vereshchagin, Mat. Zametki 38 (1985)). It is open in general; Derksen's paper below restates this in its Section 1. Its complement is co-Skolem.

*Ext-orthogonality problem*: given an algebra Λ by structure constants and modules M, N by action matrices, decide whether Ext^i_Λ(M,N) = 0 for all i ≥ 1.

---

## 1. Twisted dual numbers and their Ext

**Definition.** For an algebra C and σ ∈ Aut_k(C), put Λ(C,σ) := C ⊕ Cx with multiplication

(a + bx)(a' + b'x) = aa' + (ab' + b σ(a')) x.

This is the quotient of the Ore extension C[x;σ] by the two-sided ideal (x²), because x²c = σ²(c)x². It is associative, has dimension 2 dim C, and satisfies xc = σ(c)x. The map π: Λ → C, a + bx ↦ a, is a surjective algebra map with kernel Cx = xC. For a C-module L, write M_L for L viewed as a Λ-module through π, so that x acts by 0.

**Theorem 1 (PROVED).** For all C-modules L, L' and all n ≥ 0,

Ext^n_Λ(M_L, M_{L'}) ≅ ⊕_{q=0}^{n} Ext^{n−q}_C(L, L'_{σ^{−q}}).

In particular Hom_Λ(M_L, M_{L'}) = Hom_C(L, L').

*Proof.* Regard C as a (C, Λ)-bimodule, with left multiplication and right action through π. Then M_L = L ⊗_C C. Since C is free as a left C-module, L ⊗^L_C C = L ⊗_C C. Derived tensor–Hom adjunction gives

RHom_Λ(M_L, Y) ≅ RHom_C(L, RHom_Λ(C, Y)) (∗)

for every Λ-module Y. Here RHom_Λ(C, Y) is a complex of right C-modules, computed from any resolution of the bimodule C by bimodules that are projective as right Λ-modules.

*A bimodule resolution of C.* For q ≥ 0 let P_q := Λ, with right Λ-action by multiplication and left C-action c·λ := σ^{−q}(c)λ. Define d_q: P_q → P_{q−1} by λ ↦ xλ for q ≥ 1, and ε = π: P_0 → C.

- d_q is a bimodule map: d_q(c·λ) = xσ^{−q}(c)λ = σ^{−q+1}(c)xλ = c·d_q(λ). Likewise ε(cλ) = cε(λ).
- The sequence is exact. The kernel of λ ↦ xλ is {a + bx : σ(a)x = 0} = Cx, and its image is xΛ = xC = Cx. Also ker ε = Cx.

Each P_q is free of rank one as a right Λ-module.

*The complex for Y.* We have Hom_Λ(P_q, Y) ≅ Y via f ↦ f(1). The differential becomes f ↦ f∘d_q, and f(d_q(1)) = f(x) = f(1)·x, so it is right multiplication by x. The right C-structure is (f·c)(1) = f(c·1) = f(σ^{−q}(c)) = f(1)σ^{−q}(c), so the q-th term is (Y|_C)_{σ^{−q}}.

For Y = M_{L'}, x acts by 0, so every differential vanishes. Therefore RHom_Λ(C, M_{L'}) is the complex with zero differential whose q-th term is L'_{σ^{−q}}. Since each degree has a single term, the product and the sum agree, and this complex is ∏_{q≥0} L'_{σ^{−q}}[−q]. RHom_C(L, −) commutes with products, so (∗) gives RHom_Λ(M_L, M_{L'}) ≅ ∏_q RHom_C(L, L'_{σ^{−q}})[−q]. Taking H^n gives the claim, and only q ≤ n contributes. ∎

**Remark.** With C = k and σ = id we recover Ext^n_{k[x]/(x²)}(k,k) = k for all n. The formula is elementary but I found no statement of it in the supplied sources. It is the "twisted" analogue of the Wang sequence used for the mapping-torus algebras T(A,σ) in Enomoto, *Counterexamples to the Auslander–Reiten conjecture via algebraic spheres and path fibrations* (Hexagon 2612.03868, Lemma 3.2 and Proposition 3.4). There, the key vanishing is that q^r − 1 ≠ 0 for every r ≥ 1, which in the language below is the order-one case of Skolem's problem.

---

## 2. Skolem hardness of Ext-orthogonality

**The algebra.** Fix d ≥ 1 and A ∈ GL_d(k). Let V = k^d with basis α_1,…,α_d. Let C = C_d be the path algebra of the d-Kronecker quiver: basis e_1, e_2, α_1, …, α_d, with orthogonal idempotents e_1 + e_2 = 1, α_i = e_1α_ie_2, and all products of two α's equal to 0. C is hereditary.

A right C-module is a triple (Y_1, Y_2, φ), where Y_i = Y e_i and φ: V → Hom_k(Y_1, Y_2) records y ↦ yα. Let σ_B be the automorphism fixing e_1, e_2 and sending α ↦ Bα for α ∈ V. Then (Y_1,Y_2,φ)_{σ_B} = (Y_1, Y_2, φ∘B).

Put Λ_A := Λ(C_d, σ_{A^{−1}}), of dimension 2d+4. As a quiver with relations it has vertices 1 and 2, arrows α_1,…,α_d from 1 to 2, a loop x_1 at 1 and a loop x_2 at 2 (x = x_1 + x_2, since x commutes with e_1 and e_2), and relations

x_1² = 0, x_2² = 0, x_1α_i = Σ_j (A^{−1})_{ji} α_j x_2 (1 ≤ i ≤ d).

Products are written left to right along paths. The paths e_1, e_2, x_1, x_2, α_i, α_ix_2 span the quotient of the path algebra. There are 2d+4 of them, which equals dim Λ_A, so the presentation is exact.

**The modules.** For 0 ≠ c ∈ V let H_c := e_1C/cC. This is (k, V/kc, φ) with φ_α(1) = α mod c, of dimension d. Its projective resolution is 0 → e_2C → e_1C → H_c → 0, where 1 ↦ c. For a nonzero functional w ∈ V^∗ let E_w := (k, k, φ_α = w(α)), of dimension 2. Put M_c := M_{H_c} and N_w := M_{E_w}.

**Lemma 2.1.** dim Hom_C(H_c, E_v) = dim Ext^1_C(H_c, E_v) = [v(c) = 0], and Ext^{≥2}_C = 0.

*Proof.* Hom_C(e_1C, Y) = Y_1 and Hom_C(e_2C, Y) = Y_2. The induced map Y_1 → Y_2 is y ↦ yc = φ_c(y), which for Y = E_v is multiplication by v(c). Its kernel and cokernel are Hom and Ext^1. C is hereditary, so Ext^{≥2}_C = 0. ∎

**Theorem 2 (PROVED).** Let u_m := w(A^m c). For every n ≥ 1,

dim_k Ext^n_{Λ_A}(M_c, N_w) = [u_n = 0] + [u_{n−1} = 0], and dim Hom_{Λ_A}(M_c, N_w) = [u_0 = 0].

Consequently Ext^i(M_c, N_w) = 0 for all i ≥ 1 if and only if u_m ≠ 0 for all m ≥ 0. The map from an LRS to (Λ_A, M_c, N_w) is computable, so Skolem's problem many-one reduces to the complement of the Ext-orthogonality problem over Q. An LRS of order d gives a quiver with 2 vertices and d+2 arrows, an algebra of dimension 2d+4, and modules of dimensions d and 2.

*Proof.* With σ = σ_{A^{−1}} we have σ^{−q} = σ_{A^q}, so (E_w)_{σ^{−q}} = E_{w∘A^q}. By Theorem 1 and C hereditary,

Ext^n_Λ(M_c, N_w) ≅ Hom_C(H_c, E_{w∘A^n}) ⊕ Ext^1_C(H_c, E_{w∘A^{n−1}}).

By Lemma 2.1 the two summands have dimensions [w(A^nc) = 0] and [w(A^{n−1}c) = 0]. For the reduction: if the LRS is identically zero, output a fixed instance with u_0 = 0; otherwise c ≠ 0 and w ≠ 0 in the companion form, after the reduction to invertible A in the Conventions. ∎

**Corollaries.**
- (2a) An algorithm deciding Ext-orthogonality for finite-dimensional Q-algebras, even restricted to algebras with two vertices and modules of dimension ≤ 5 and 2, would decide Skolem's problem of order 5, which is open.
- (2b) No bound on the first nonvanishing Ext degree depends only on dimensions. With d = 2, A = diag(2,1), c = (1,1) and w = (1, −2^N), the algebra has dimension 8, the modules have dimensions 2 and 2, and Ext^n ≠ 0 exactly for n ∈ {N, N+1}.

---

## 3. The exact equivalence on hereditary twisted dual numbers

Let 𝒦 be the class of instances (C, σ, L, L') with C = QΓ for a finite acyclic quiver Γ (so C is hereditary), σ ∈ Aut_Q(C) given by its matrix, and L, L' finite-dimensional C-modules. The question is whether Ext^i_{Λ(C,σ)}(M_L, M_{L'}) = 0 for all i ≥ 1.

**Theorem 3 (PROVED).**
- (a) Ext-orthogonality on 𝒦 is many-one equivalent to co-Skolem over Q.
- (b) For every instance, the Ext-support S = {n ≥ 1 : Ext^n(M_L, M_{L'}) ≠ 0} is a finite set together with finitely many arithmetic progressions.
- (c) It is decidable whether S is finite, that is, whether Ext^n = 0 for n ≫ 0. The periodic part of S is computable.

*Proof.* Theorem 2 lies inside 𝒦, which gives co-Skolem ≤ 𝒦. For the converse, Theorem 1 gives, for n ≥ 1,

Ext^n = Hom_C(L, L'_{σ^{−n}}) ⊕ Ext^1_C(L, L'_{σ^{−(n−1)}}).

*The Hom term.* Let S be the matrix of σ^{−1} on C in a fixed basis c_1, …, c_r. Then Hom_C(L, L'_{σ^{−q}}) is the set of f ∈ Hom_Q(L, L') with f∘ρ_L(c_j) = Σ_i (S^q)_{ij} ρ_{L'}(c_i)∘f for all j. This is the kernel of a matrix Φ(q) whose entries are fixed linear combinations of the entries of S^q. Put N := dim L · dim L'. Then dim Hom = N − rank Φ(q). The condition rank Φ(q) < s holds exactly when every s×s minor vanishes. Each minor is a polynomial in the entries of S^q, hence a fixed linear combination of entries of (S^{⊗s})^q for s up to the minor size. So it is an LRS in q, computable from the data (Cayley–Hamilton). Over Q, finitely many LRS vanish simultaneously at q exactly when their sum of squares, again an LRS, vanishes at q.

*The Ext^1 term.* C is hereditary, so χ(X,Y) := dim Hom − dim Ext^1 is additive on short exact sequences in each variable and depends only on composition factors. Twisting by σ^{−q} permutes the isomorphism classes of simple C-modules. So χ(L, L'_{σ^{−q}}) = χ_{q mod π} is periodic, with π the order of that permutation, and computable. Then Ext^1_C(L, L'_{σ^{−q}}) = 0 exactly when dim Hom = χ_{q mod π}. If χ_{q mod π} < 0 this never happens; otherwise it means rank Φ(q) ≥ N − χ_{q mod π}, the non-vanishing at q of a computable LRS.

So "Ext^n = 0 for all n ≥ 1" is a conjunction over the finitely many residue classes ρ mod π of statements "a computable LRS v_ρ has no zero on the progression ρ + πN". The restriction of an LRS to a progression is an LRS. If some residue class has χ_ρ < 0, output a fixed no-instance. Otherwise output the product of the restricted sequences, which is an LRS with no zero iff all factors have none. This proves (a).

(b) S is a finite union of sets {n : v(n) = 0} ∩ (ρ + πN), each of which is a finite set plus finitely many arithmetic progressions by the Skolem–Mahler–Lech theorem (Derksen, *A Skolem–Mahler–Lech theorem in positive characteristic and finite automata*, Invent. Math. 168 (2007), Theorem 1.1, which records Skolem, Mahler and Lech).

(c) Berstel and Mignotte (Bull. SMF 104 (1976), *Deux propriétés décidables des suites récurrentes linéaires*) proved that one can decide whether an LRS over Q has infinitely many zeros, and compute the arithmetic progressions on which it vanishes. Apply this to each v_ρ. ∎

**Remark.** Theorem 3(a) is the precise sense in which "Ext-vanishing for all degrees" is a Skolem problem: deciding it on 𝒦 is neither easier nor harder. The *eventual* version is decidable on 𝒦, which is the expected dichotomy.

---

## 4. Positive characteristic: Lech's sequence as an Ext-support

**Theorem 4(a) (PROVED).** Let k = F_p(t), d = 3, A = diag(1+t, t, 1), c = α_1+α_2+α_3 and w = α_1^∗ − α_2^∗ − α_3^∗. Then Λ_A has dimension 10. It is the quiver with arrows α_1, α_2, α_3: 1 → 2 and loops x_1, x_2, with relations x_1² = x_2² = 0, x_1α_1 = (1+t)^{−1}α_1x_2, x_1α_2 = t^{−1}α_2x_2 and x_1α_3 = α_3x_2. With dim M_c = 3 and dim N_w = 2,

Ext^n_{Λ_A}(M_c, N_w) ≠ 0 ⟺ n ∈ {p^k : k ≥ 0} ∪ {p^k + 1 : k ≥ 0} (n ≥ 1),

and Hom = 0. In particular the Ext-support is not a finite set plus finitely many progressions, so the characteristic-0 conclusion of Theorem 3(b) fails in characteristic p.

*Proof.* Here u_m = (1+t)^m − t^m − 1 = Σ_{0<j<m} C(m,j) t^j. This vanishes in F_p[t] exactly when p divides C(m,j) for all 0 < j < m, which for m ≥ 1 means m is a power of p (Lech's example, Derksen loc. cit. Example 1.3). Also u_0 = −1 ≠ 0. Apply Theorem 2, which is valid over any field. ∎

**Theorem 4(b) (PROVED, using Derksen's Theorem 1.10).** Over a field finitely generated over F_p, the proof of Theorem 3 runs verbatim, with C the path algebra of a finite acyclic quiver over that field. The sum-of-squares trick is replaced by forming the LRS for each minor and intersecting the zero sets. The Ext-support is a finite union of zero sets of LRS restricted to progressions. Derksen (loc. cit., Theorem 1.8) shows each such zero set is p-normal, and Theorem 1.10 shows it can be determined effectively. So Ext-orthogonality on this class is decidable in characteristic p, and the Ext-support is p-normal. Over a finite field all twists σ^{−q} are periodic in q, and decidability is immediate. ∎

So on this natural class the decision problem is decidable in characteristic p and Skolem-equivalent in characteristic 0. Meanwhile the *shape* of the Ext-support is tamer in characteristic 0 (progressions) than in characteristic p (p-nested sets).

---

## 5. The Auslander–Reiten condition on twisted dual numbers

**Proposition 5 (PROVED).** Let C be any finite-dimensional algebra, σ ∈ Aut(C), Λ = Λ(C,σ), and L ≠ 0 a C-module.
- (i) Ext^n_Λ(M_L, Λ) ≅ Ext^n_C(L, C) for all n ≥ 0.
- (ii) M_L is never projective.
- (iii) M_L satisfies Ext^i_Λ(M_L, M_L ⊕ Λ) = 0 for all i > 0 if and only if three conditions hold: L ∈ ^{⊥>0}C, Ext^{>0}_C(L,L) = 0, and RHom_C(L, L_{σ^{−q}}) ≃ 0 for every q ≥ 1.
- (iv) When these hold, L is not projective. So M_L is an AR counterexample only if L already is one over C.

*Proof.* (i) In the complex of Theorem 1 for Y = Λ_Λ, the differentials are right multiplication by x on Λ. The kernel is {a+bx : ax = 0} = Cx and the image is Λx = Cx. So RHom_Λ(C, Λ) ≃ Cx in degree 0. Its right C-structure is bx·c = bσ(c)x, so it is isomorphic to C_σ, which is isomorphic to C_C via m ↦ σ^{−1}(m). Then (∗) gives (i).

(ii) Cx is a square-zero ideal, so it lies in rad Λ. If P is a nonzero projective direct summand of Λ^m with Px = 0, then P lies in the right annihilator of x in Λ^m, which is (Cx)^m ⊆ Λ^m rad Λ. Projecting onto P gives P = P rad Λ, so P = 0 by Nakayama's lemma.

(iii) By Theorem 1, Ext^n(M_L, M_L) = ⊕_{p+q=n} Ext^p_C(L, L_{σ^{−q}}). Vanishing for all n ≥ 1 means Ext^p_C(L,L) = 0 for p ≥ 1 (the terms with q = 0) and Ext^p_C(L, L_{σ^{−q}}) = 0 for all p ≥ 0 and q ≥ 1. Combine with (i).

(iv) Suppose L is projective and eC is an indecomposable summand. The map m ↦ τ^{−1}(m) is an isomorphism (eC)_τ ≅ τ^{−1}(e)C, so twisting permutes the finitely many isomorphism classes of indecomposable projectives. Some q ≥ 1 therefore has (eC)_{σ^{−q}} ≅ eC, and Hom_C(L, L_{σ^{−q}}) ≠ 0. ∎

This is why Theorems 2–3 say nothing about the AR condition. The Skolem dynamics lives in RHom_C(L, L'_{σ^{−q}}), while the AR condition forces L to be an AR counterexample over C to begin with. A Skolem-hard family of AR instances would need an algebra C carrying a known counterexample L together with a family of automorphisms whose orbits make RHom(L, L_{σ^{−q}}) vanish according to a linear recurrence. This is Open Question 1.

---

## 6. Auslander–Reiten counterexamples over fields algebraic over F_p

All known counterexamples use a unit of infinite order or transcendental parameters. Tang, *A note on counterexamples to homological conjectures* (Hexagon 2610.00143), covers every field containing an element of infinite multiplicative order, and also refutes the Nakayama, generalized Nakayama and finitistic dimension conjectures there. Enomoto, 2612.03868, Section 1, lists the others. Over a field algebraic over F_p every unit has finite order, and all these conjectures remain open there. The following is a necessary condition.

**Theorem 6 (PROVED).** Let K be algebraic over F_p, Λ a finite-dimensional K-algebra, and M a non-projective module with Ext^i(M, M ⊕ Λ) = 0 for all i > 0. Let Ω^j M be the minimal syzygies. Then:
- (i) For j ≠ j', the modules Ω^jM and Ω^{j'}M are not isomorphic modulo projective summands.
- (ii) Λ and M are defined over a finite field F_q ⊆ K. If Λ is generated as an algebra by r elements, then #{j : dim Ω^jM ≤ D} ≤ (D+1)q^{rD²}. In particular dim Ω^jM → ∞, and M has complexity at least 2.

*Proof.* (i) We use the facts proved in Enomoto, 2612.03868, Proposition 2.4 and its proof (a reformulation of Chen–Hu–Qin–Wang, Lemma 2.1). For M ∈ ^{⊥>0}Λ and any module Y, Hom_{D_sg}(M, Y) = \underline{Hom}(M, Y) and Ext^i(M, Y) ≅ Hom_{D_sg}(M, Y[i]) for i > 0. Also M ≇ 0 in D_sg(Λ) because M is not projective.

In D_sg we have Ω^jM ≅ M[−j]. If Ω^aM ≅ Ω^bM modulo projectives with a < b, then M ≅ M[a−b] in D_sg. Hence Hom_{D_sg}(M, M[b−a]) ≅ End_{D_sg}(M) ≠ 0. But this group is Ext^{b−a}(M,M) = 0, a contradiction.

(ii) The finitely many structure constants of Λ and the entries of M's action matrices lie in a finite field F = F_q. Ext and projectivity commute with the base change F → K, because Ext^1(M_F, ΩM_F) ⊗ K = Ext^1(M, ΩM) decides whether 0 → ΩM_F → P → M_F → 0 splits. Since F is perfect, rad(Λ_F) ⊗ K = rad(Λ), so minimal resolutions base change to minimal resolutions and Ω^jM = (Ω^jM_F) ⊗ K. Isomorphism over F implies isomorphism over K, so by (i) the F-modules Ω^jM_F are pairwise non-isomorphic modulo projectives.

A module of dimension D' over F_q is determined by the r action matrices of the generators, so there are at most q^{rD'^2} isomorphism classes of each dimension D'. Summing over D' ≤ D gives the bound. ∎

So over F̄_p a counterexample cannot have bounded syzygies. In particular it cannot come from a module that is periodic up to a twist by an automorphism of finite order, which is the mechanism behind the order-one Skolem instances in the characteristic-0 constructions.

---

## 7. Arithmetical placement

**Proposition 7 (PROVED).** Let k be a computable field, with algebras and modules given by structure constants and action matrices.
- (a) {(Λ, M) : Ext^i(M, M ⊕ Λ) = 0 for all i > 0} is Π⁰₁. So is the set of AR counterexamples, since projectivity is decidable: M is projective iff 0 → ΩM → P → M → 0 splits, which is a linear system for a section.
- (b) {Λ : Λ satisfies the AR conjecture} is Π⁰₂ when k is countable, since modules can be enumerated by their action matrices.
- (c) For k = Q, derived equivalence of finite-dimensional algebras, D^b(mod A) ≃ D^b(mod B) as triangulated categories, is Σ⁰₁. Over any computable field this holds for k-linear derived equivalence.

*Proof of (c).* Over Q every additive functor between Q-linear categories is Q-linear. By Rickard's Morita theorem (J. London Math. Soc. 39 (1989), Theorem 6.4) and his two-sided tilting theorem (J. London Math. Soc. 43 (1991), Theorem 3.3), A and B are derived equivalent iff there are bounded complexes X of A-B-bimodules and Y of B-A-bimodules with X ⊗^L_B Y ≅ A in D(A^e) and Y ⊗^L_A X ≅ B in D(B^e).

One may take X and Y with finite-dimensional terms that are projective over B and over A respectively. Take a bimodule projective resolution and truncate it, using that X restricted to B is perfect. Then the derived tensor products are ordinary tensor products. An isomorphism in D^b(mod A^e) is a roof of quasi-isomorphisms through a bounded complex of finite-dimensional modules, since D^b is the localization of K^b(mod).

So a finite certificate consists of four things:
- X and Y;
- explicit splittings showing their terms are summands of free one-sided modules;
- the roofs;
- the vanishing of the cohomology of the cones.

All of this is checkable by linear algebra over k. Conversely, any such certificate yields an equivalence −⊗^L_A X. Enumerate certificates. ∎

This is the finite-dimensional counterpart of the repository note HexagonCrossingsWithTopResults (ProjectiveIsomorphismHierarchy.md, Theorems 1–2). The "neither positive nor negative instances c.e." phenomenon of Liang, *Undecidability for commutative DG algebras and smooth affine hypersurfaces* (Hexagon 2612.03852, Theorem D), cannot occur for derived equivalence of finite-dimensional algebras over Q, because the positive instances are always c.e. Whether derived equivalence of finite-dimensional algebras is decidable is Open Question 3.

---

## 8. Monomial algebras

**Proposition 8 (PROVED, using the Huisgen-Zimmermann syzygy theorem).** Let Λ = kQ/I with I generated by paths, over a computable field. Given M and Y, it is decidable whether Ext^i(M,Y) = 0 for all i > 0. In particular the AR condition is decidable for monomial algebras.

*Proof.* Let 𝒮 be the finite set of isomorphism classes of the cyclic modules pΛ, for p a nonzero path of positive length. Each is local, hence indecomposable. Huisgen-Zimmermann (*Predicting syzygies over monomial relations algebras*, Manuscripta Math. 70 (1991)) shows that Ω²M is a direct sum of modules from 𝒮. The minimal syzygy of pΛ is ⊕ qΛ over the minimal paths q with pq ∈ I (Green–Happel–Zacharia, 1985). So there is a nonnegative integer matrix T on 𝒮 with m_{j+1} = T m_j for j ≥ 2, where m_j is the multiplicity vector of Ω^jM.

m_2 is computable. Compute Ω²M by linear algebra, then test it against each of the finitely many candidate sums of the right dimension. Isomorphism of finite-dimensional modules is decidable: over a finite field by enumeration; over an infinite computable field because M ≅ N iff the determinant of a generic element of Hom(M,N) is a nonzero polynomial, which is tested on a finite grid of points larger than its degree.

For n ≥ 3, Ext^n(M,Y) ≅ ⊕_s m_{n−1}(s)·Ext^1(s, Y). It vanishes iff supp(m_{n−1}) avoids Z_Y := {s : Ext^1(s,Y) ≠ 0}. The supports supp(m_j) evolve under the Boolean matrix of T, so they are eventually periodic, with preperiod plus period at most 2^{|𝒮|}. So it suffices to check n ≤ 2^{|𝒮|} + 3. ∎

---

## What is new relative to the sources

1. Theorem 1: a general Ext formula for C[x;σ]/(x²). It is not in Enomoto 2612.03868 (whose twisted construction is the triangular mapping torus) and not in Liang 2612.03852.
2. Theorem 2: the first reduction of Skolem's problem to Ext-vanishing over finite-dimensional algebras. Enomoto's scalar twist is its order-one case.
3. Theorem 3: the exact Skolem equivalence on a natural class, together with structure and decidability of eventual vanishing. New.
4. Theorem 4: a non-eventually-periodic Ext-support {p^k, p^k+1} from Lech's sequence, and decidability in characteristic p via Derksen. New.
5. Proposition 5: twisted dual numbers cannot manufacture new AR counterexamples. This explains why the construction stops short of the AR condition. New.
6. Theorem 6: a necessary condition for AR counterexamples over F̄_p, the case left open by all of Tang, Enomoto, Kitamura and Chen. The argument is short; the special case of periodic modules over self-injective algebras is classical.
7. Proposition 7: placement. Routine. The Σ⁰₁ bound for derived equivalence parallels the repository note ProjectiveIsomorphismHierarchy.md for varieties.
8. Proposition 8: decidability for monomial algebras. Routine, given Huisgen-Zimmermann's theorem.

The repository notes ManinGanzProjectiveMorphisms and ABCLogicalStrengthAndDecisionBarrier are not used as inputs. The "decision barrier" format of the latter is the model for Theorem 2: hardness relative to a named open decision problem rather than outright undecidability.

## Enumeration-only data

The program ext_check.cpp, kept beside this report (g++ -O2 -std=c++17, runtime well under two minutes), works over F_1000003. It builds Λ_A, M_c and N_w for random invertible A and random c, with w chosen so that u_m = 0 at a prescribed m ∈ {0,…,4} or nowhere. It computes Ext^n(M_c, N_w) directly from projective covers and syzygies, using dim Ext^n = dim Hom(Ω^n, N) − rank(Hom(P_{n−1}, N) → Hom(Ω^n, N)).

- Cases: d = 2, 3, 4, six instances each, n ≤ 6 (n ≤ 5 for d = 4) plus Hom.
- Result: 120 of 120 values agree with Theorem 2's prediction [u_n=0]+[u_{n−1}=0].
- Side observation: the syzygies Ω^n M_c have constant dimension d+2, so M_c has complexity one.

## Open questions

1. **(Target (a), unresolved.)** Is the Auslander–Reiten condition "Ext^i(M, M ⊕ Λ) = 0 for all i > 0" decidable for finite-dimensional Q-algebras? Is it Skolem-hard, or Π⁰₁-complete? By Proposition 5, a Skolem-hard family needs a base algebra with a known AR counterexample L and automorphisms whose orbits control RHom(L, L_{σ^{−q}}) by a linear recurrence.
2. Is Ext-orthogonality Π⁰₁-complete for finite-dimensional Q-algebras? Equivalently, can Ext-vanishing encode a Diophantine condition beyond linear recurrences, as Liang's Euler-eigenvalue trick does for DG algebras?
3. Is derived equivalence of finite-dimensional algebras over Q, or over Q̄, decidable? By Proposition 7 it is Σ⁰₁; is it Σ⁰₁-complete?
4. In characteristic 0, is the Ext-support {n : Ext^n(M,N) ≠ 0} of finite-dimensional modules over a finite-dimensional algebra always a finite set plus finitely many arithmetic progressions? Theorem 3(b) proves this on 𝒦; Theorem 4(a) shows it fails in characteristic p.
5. Does the Auslander–Reiten conjecture hold over F̄_p? By Theorem 6 a counterexample has syzygies of unbounded dimension. Enomoto (remark after the transgression corollary in Section 6) asks for a divided-power transgression in characteristic p, and his Ext^{2p}(N,N) ≠ 0 is the obstruction there.
