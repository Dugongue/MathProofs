# Decidable cases of Lusternik–Schnirelmann category

# Part I. The bilinear encoding does not transfer

**Status: written proof, not independently audited. Prior art checked by one web search only (Part II, Section 11).**

Part I tests a guess: that co-H-space recognition is undecidable and LS category uncomputable, by the bilinear encoding used for extension problems and for Manin's Conjecture 7.2. The test came out against the guess.

Summary.
- Lemma 1: a top-cell criterion for cat ≤ n. PROVED here (probably the Berstein–Hilton / Iwase criterion in the range dim Y ≤ m − 2; not compared with the sources).
- Theorem 2: for two-cones over a wedge of spheres with top cells in one dimension, "is X a co-H-space" is DECIDABLE. PROVED modulo two standard inputs named in the proof. So the predicted undecidability fails on its own first test family.
- Proposition 4: the direct transplant of the bilinear (Čadek–Krčál–Matoušek–Vokřínek–Wagner / Manin) encoding to cat ≤ 2 is dead: the linear constraint annihilates the bilinear term. PROVED rationally, modulo Claim A (stated).
- Section 4: why this is forced (Hess: rational category is a linear problem), and the single question that is left.

Conventions. Spaces are simply connected finite CW complexes with one 0-cell and no 1-cells. cat is normalised, cat(point) = 0. T^{n+1}(X) ⊂ X^{n+1} is the fat wedge, j the inclusion, i_t : X → T^{n+1}(X) the t-th axis. Whitehead's definition: cat X ≤ n iff the diagonal Δ : X → X^{n+1} factors through j up to homotopy. F_n(X) is the homotopy fibre of j, F_n(X) ≃ ΩX * … * ΩX (n + 1 factors). Since Ωj has a right homotopy inverse, π_*(T^{n+1}X) = π_*(X)^{n+1} ⊕ π_*(F_n X).

---

## 1. Top-cell criterion

**Lemma 1.** Let X = Y ∪ e^m_1 ∪ … ∪ e^m_r with attaching classes g_1, …, g_r ∈ π_{m−1}(Y), dim Y ≤ m − 2, n ≥ 1. Then cat X ≤ n iff there is λ : Y → T^{n+1}(Y) with jλ ≃ Δ_Y and

  λ_*(g_j) = Σ_{t=1}^{n+1} (i_t)_*(g_j) in π_{m−1}(T^{n+1}Y), for every j.

*Proof.* T(X) is T(Y) with cells attached: the axis cells e^m_j on axis t, attached by i_t g_j, and cells of dimension ≥ m + 2. So (T(X), T(Y)) is (m − 1)-connected and, T(Y) being simply connected, relative Hurewicz gives π_m(T(X), T(Y)) = Z^{(n+1)r} on the axis cells. Hence

  K := ker(π_{m−1}(TY) → π_{m−1}(TX)) = Z-span of the (i_t)_* g_l.

(⇒) Let ψ : X → T(X) lift Δ_X. As dim Y ≤ m − 2, ψ|Y deforms into T(Y), uniquely up to homotopy; call it λ. Then jλ ≃ Δ_Y because [Y, Y^{n+1}] → [Y, X^{n+1}] is injective in this range. ψ g_j is null, so λ_* g_j ∈ K: λ_* g_j = Σ_{t,l} a^t_{jl} (i_t)_* g_l. Project to the t-th coordinate: g_j = Σ_l a^t_{jl} g_l in π_{m−1}(Y). Apply (i_t)_* and sum over t.

(⇐) Each (i_t)_* g_j bounds an axis cell, so λ extends to ψ : X → T(X). Fix a homotopy jψ|Y ≃ Δ_X|Y. The obstruction to extending it over e^m_j lies in π_m(X^{n+1}), and changing ψ on that cell by θ ∈ π_m(TX) changes it by j_*θ. j_* is onto in π_m (use Σ_t (i_t)_* x_t). ∎

For a lift λ put E_λ(x) = λ_*(x) − Σ_t (i_t)_*(x) ∈ π_*(F_n Y). So: cat X ≤ n iff E_λ(g_j) = 0 for all j, for some λ.

**Lemma 1′ (crossed homomorphism).** E_λ is additive. For n ≥ 2, with x̄ = Σ_t (i_t)_* x,

  E_λ([x, y]) = [x̄, E_λ y] + [E_λ x, ȳ] + [E_λ x, E_λ y]  (Koszul signs suppressed).

*Proof.* λ_* preserves Whitehead products. For n ≥ 2 and t ≠ t′ the product Y_t × Y_{t′} lies in T^{n+1}(Y), so [i_t x, i_{t′} y] = 0 and [x̄, ȳ] = Σ_t i_t[x, y]. ∎

For n = 1 the cross terms [i_1 x, i_2 y] do not vanish. That is the whole difference between n = 1 and n ≥ 2.

---

## 2. n = 1: co-H recognition is decidable on two-cones

Let W = ∨_i S^{n_i}, all n_i ≥ 2. Write π_*(W♭W) = ker(π_*(W ∨ W) → π_*(W)²) and G = Π_i π_{n_i}(W♭W), a finitely generated abelian group. Lifts of Δ_W to W ∨ W are exactly the maps μ_P, P ∈ G, with μ_P|S^{n_i} = i_1ι_i + i_2ι_i + P_i.

**Theorem 2.** Let X = W ∪_{f_1..f_r} e^m, dim W ≤ m − 2.
- (a) If X is a co-H-space, every f_j has finite order.
- (b) If every f_j has finite order, there is a computable N ≥ 1 with μ_{P+NQ} ∘ f_j = μ_P ∘ f_j for all P, Q ∈ G.
- (c) X is a co-H-space iff every f_j has finite order and μ_P ∘ f_j = i_1f_j + i_2f_j for all j, for some P in a set of representatives of the finite group G/NG. This is decidable.

*Proof.* (a) π_*(ΩW) ⊗ Q is the free graded Lie algebra L(V), and π_*(Ω(W ∨ W)) ⊗ Q = L(V′ ⊕ V″). μ_P induces v ↦ v′ + v″ + P(v), with P(v) of bracket length ≥ 2. Suppose f ⊗ Q ≠ 0 and let f_l be its part of lowest bracket length; l ≥ 2 because deg f exceeds dim W. The length-l part of μ_P f is f_l(v′ + v″). Its component with exactly one letter from V″ is D f_l, where D is the derivation v ↦ v″. Folding v′, v″ ↦ v sends D f_l to l·f_l ≠ 0. But i_1f + i_2f has no such component. So no P works.

(b) By Hilton's theorem f = Σ_w w ∘ α_w, a finite sum over basic products w in the ι_i, with α_w ∈ π_{m−1}(S^{|w|}); f has finite order iff every α_w has. Then μ_P ∘ f = Σ_w z_w(P) ∘ α_w, where z_w(P) = w(i_1ι + i_2ι + P) is multilinear, so z_w(P + NQ) − z_w(P) ∈ N·π_{|w|}(W ∨ W). It remains to see that v ↦ v ∘ α is N-periodic for α of finite order t. By Hilton's distributive law, (x + y) ∘ α = xα + yα + Σ_j w_j(x, y) ∘ h_j(α), a finite sum, so v ↦ v ∘ α is a polynomial map of degree ≤ m between abelian groups; its values have order dividing t because v ∘ (tα) = t(v ∘ α). A polynomial map of degree ≤ d from Z² into a group of exponent t is a combination of C(a, i)C(b, j) with i + j ≤ d, and C(b + M, j) ≡ C(b, j) mod t when t·d! divides M (Vandermonde). Take N = t·m! with t the lcm of the orders of the α_w.

(c) Lemma 1 with n = 1, Y = W, then (a) and (b). For decidability one needs: the Hilton decomposition and the orders of the α_w are computable, and equality of two classes in π_{m−1}(W ∨ W) is decidable. Both are standard effective homotopy theory for simply connected finite complexes (Brown 1957; Filakovský–Vokřínek for deciding homotopy of maps). Not checked at source. ∎

Consequence. On this family the problem has no unbounded unknown at all: the unknown comultiplication matters only modulo N. The mechanism is that a co-H-space is rationally a wedge of spheres, so every obstruction is torsion-valued and a polynomial map into a torsion group is periodic. I expect the same for all simply connected finite complexes (the general case has Moore-type cells, where the conditions become congruences mod p in the earlier unknowns), but that is NOT proved here.

---

## 3. n = 2: the bilinear encoding and why it dies

The extension-problem proofs get a bilinear system from h_*[ι_i, ι_j] = [h ι_i, h ι_j] with h an unknown map. For category the unknown is a section, and Lemma 1′ replaces this by

  E([ι_i, ι_j]) = [ῑ_i, δ_j] + [δ_i, ῑ_j] + [δ_i, δ_j],  δ_i = E(ι_i).

The bilinear term is there. So is a linear "action" term, and it is not optional.

**Design.** Y = W ∨ Z, W = ∨_i S^k_i, Z a fixed complex with cat Z = 2 and dim Z = 2a (for instance the union of the pairwise products of several copies of S^a), k = 3a − 1 the bottom dimension of F_2(Z), m = 2k. Attach cells by g_q = Σ_{i<j} a^q_{ij}[ι_i, ι_j] + γ_q with γ_q ∈ π_{2k−1}(Z). The hope: δ_i = h_i ∈ π_k(F_2 Z) is a free integer vector, and E(g_q) = 0 reads Σ a^q_{ij}[h_i, h_j] = −E(γ_q), an arbitrary bilinear system.

**Claim A (used, not proved here).** Rationally π_*(ΩF_2 Y) is free on a shifted copy of Ī ⊗ Ī ⊗ Ī, Ī the augmentation ideal of A = H_*(ΩY; Q), and x̄ acts on these generators by the diagonal left multiplication. This is the usual description of the holonomy of the fat-wedge fibration.

**Proposition 4.** In the design above, rationally: if E_λ(g_q) = 0 for all q then Σ_j ã^q_{ij} h_j = 0 for all i and q (ã the antisymmetrised matrix), hence Σ a^q_{ij}[h_i, h_j] = 0, and the condition collapses to E_{λ|Z}(γ_q) = 0. No bilinear system survives.

*Proof.* A = T(V_W) ∐ H_*(ΩZ) is graded by the number of W-letters, and so is everything built from it. Classes of F_2(Y) with at least one W-letter have dimension ≥ k + 2a − 1, which exceeds both k and dim Z. So δ_i lies in π_k(F_2 Z) and λ|Z takes values in T³(Z): both have W-count 0. Take the W-count 1 component of E_λ(g_q) = 0. Only the action terms contribute: Σ_i [ῑ_i, Σ_j ã^q_{ij} h_j] = 0. Pass to generators (Claim A). The ι_i are free generators of A, A^{⊗3} with the diagonal action is a free left A-module, so Σ_i Δ(ι_i)·w_i = 0 forces every w_i = 0. Hence Σ_j ã^q_{ij} h_j = 0, and Σ_{i<j} a_{ij}[h_i, h_j] = ½ Σ_i [h_i, Σ_j ã_{ij} h_j] = 0. ∎

The same computation in general form: for g a Lie polynomial in free generators, the first-order condition is Σ_i (∂g/∂ι_i)·u_i = c with ∂ the Fox derivative, and the second-order term is the same contraction applied twice. The linear condition kills the quadratic term whenever the ι_i act freely.

---

## 4. Why this had to happen, and what is left

Hess's theorem (rational category equals module category) says the rational problem "does G_n(X) → X have a section" is equivalent to a linear one. So no construction can make a rationally essential bilinear system out of LS category; Proposition 4 is one instance. Rational category is computable for the same reason.

So "LS category is uncomputable via the bilinear encoding" is not available. What is left is a purely integral question, and it can go either way:

**Question.** For simply connected finite X, is cat X ≤ 2 decidable?

- Decidable side: after the linear rational stage the remaining conditions are of the shape M·y = Q(x) over Z with M a fixed integer matrix. If M never depends on the earlier unknowns x, these are congruences and the problem is decidable, exactly as in Theorem 2. The statement would then be the opposite of the guess: LS category of simply connected finite complexes is computable.
- Undecidable side: needs M to depend on x, i.e. a BLIN-shaped system (Σ x_i A_i) y = c over Z that is rationally trivial. The only place this can come from is a base whose classes do not act freely: Y in which the ι_i commute (polyhedral products), where Koszul syzygies let Σ_j ã_{ij} δ_j be nonzero. That is the next concrete test: Y = union of pairwise products of spheres, g built from the higher Whitehead products of triples.

Not done: the general co-H case; Claim A; any literature comparison (Berstein–Hilton 1960, Iwase 1998, Stanley 2002, Costoya on co-H-spaces and localisation, Hess 1991 are the sources to check first).


---

# Part II. Is cat ≤ n decidable?

Continues Part I (Lemma 1, Lemma 1′, Theorem 2, Proposition 4). Same conventions: simply connected finite complexes, cat(point) = 0, T^{n+1} the fat wedge, j : T^{n+1}(Y) → Y^{n+1}, F_n(Y) its fibre, E_λ(x) = λ_*x − Σ_t (i_t)_*x.

Status: written proof, not independently audited. One web search for prior art, three sources looked up at abstract level (Section 11).

**Verdict.** On every family worked out here, cat ≤ n is decidable, for four different reasons (Theorems C, D, F and Proposition G). The test proposed at the end of Part I (bases where sphere classes commute) has no unknown at all. There is one family where the unknown is a genuinely unbounded lattice, and there it enters linearly. No bilinear system survived anywhere. What is left is one algebraic question (Section 10). This is evidence for "LS category of simply connected finite complexes is computable". It is not a proof of it.

---

## 5. The unique-lift range: no unknown

**Theorem C.** Let Y be (c − 1)-connected, c ≥ 2, n ≥ 1, and dim Y ≤ (n + 1)c − 2.
- (i) cat Y ≤ n, and the lift λ_Y : Y → T^{n+1}(Y) of the diagonal is unique up to homotopy.
- (ii) Let X = Y ∪ e^m_1 ∪ … ∪ e^m_r with attaching classes g_j and dim Y ≤ m − 2. Then cat X ≤ n iff h(g_j) = 0 for all j, where h := E_{λ_Y} : π_{m−1}(Y) → π_{m−1}(F_n Y) is a homomorphism that depends only on Y.
- (iii) The condition in (ii) is decidable.

*Proof.* Y^{n+1}/T^{n+1}(Y) is the (n + 1)-fold smash, which is ((n + 1)c − 1)-connected, so j is ((n + 1)c − 1)-connected and [K, T^{n+1}Y] → [K, Y^{n+1}] is a bijection for dim K ≤ (n + 1)c − 2. Take K = Y: this is (i). (ii) is Lemma 1 with the single available λ. For (iii): λ_Y is computable by obstruction theory in the stable range, and h(g_j) = 0 is an equality of two classes in π_{m−1} of a simply connected finite complex, which is decidable (Filakovský–Vokřínek). ∎

The top cells may have any dimension m. So this goes far outside the metastable range of Section 6.

**The test from Part I, Section 4.** Let Y_K be the union of the products S^c_i × S^c_j over the edges of a graph K, c ≥ 2. Then dim Y_K = 2c ≤ 3c − 2, so Theorem C applies with n = 2: for X = Y_K ∪ top cells, cat X ≤ 2 iff h(g_j) = 0. Here h is the crossed homomorphism (Lemma 1′) with h(ι_i) = 0 for degree reasons and h(ω_T) = the bottom class of F_2 for each triangle T of K, ω_T the triple Whitehead product (naturality plus cat(S^c × S^c × S^c) = 3). Result: no unknown, no system. PROVED.

So unknowns can only live on cells of Y of dimension ≥ (n + 1)c − 1.

## 6. The metastable range

**Theorem D.** For (c − 1)-connected X with dim X ≤ 2(n + 1)c − 3, cat X ≤ n is decidable.

*Proof.* cat X ≤ n iff Δ lifts through j up to homotopy. The fibre of j is d-connected with d = (n + 1)c − 2. Čadek–Krčál–Vokřínek decide existence of a solution of a lifting-extension problem when the fibre is d-connected and dim X ≤ 2d + 1. ∎

Status: PROVED modulo the exact hypotheses of the cited theorem, read only at abstract level.

Below this bound the bracket term [E x, E y] of Lemma 1′ cannot occur for degree reasons. Everything interesting is above it.

## 7. An unbounded unknown that enters linearly

Fix n = 2. Let Y′ be as in Theorem C (dim Y′ ≤ 3c − 2), λ′ its unique lift, h′ = E_{λ′}. Let W = ∨_i S^{k_i} with k_i ≥ c of any size, and Y = W ∨ Y′.

**Lemma 7.1.** Lifts of Δ_Y correspond to δ = (δ_i) ∈ A := ⊕_i π_{k_i}(F_2 Y): λ_δ = λ′ on Y′ and λ_δ|S^{k_i} = ῑ_i + δ_i.

*Proof.* A map out of a wedge is a tuple. On Y′ the lift into T³(Y) is unique because j is (3c − 1)-connected and dim Y′ ≤ 3c − 2. On a sphere, π_k(T³Y) → π_k(Y³) is split onto with kernel π_k(F_2 Y). ∎

**Theorem F.** Let X = Y ∪ e^m_1 ∪ … ∪ e^m_r, dim Y ≤ m − 2, with attaching classes linear in the free spheres:

  g_q = Σ_i [ℓ_{qi}, ι_i] + γ_q,  ℓ_{qi} ∈ π_*(Y′), γ_q ∈ π_{m−1}(Y′).

Then cat X ≤ 2 iff the system

  Σ_i [λ′_*ℓ_{qi}, δ_i] = −c_q (q = 1..r),  c_q := Σ_i [h′(ℓ_{qi}), ῑ_i] + h′(γ_q),

has a solution δ ∈ A. Each map δ_i ↦ [λ′_*ℓ_{qi}, δ_i] is a homomorphism of finitely generated abelian groups, so this is a linear system over Z and the problem is decidable.

*Proof.* By naturality and bilinearity of Whitehead products, λ_δ(g_q) = Σ_i [λ′ℓ_{qi}, ῑ_i + δ_i] + λ′γ_q. For n = 2 the cross terms [i_tℓ, i_{t′}ι] vanish, so Σ_t i_t g_q = Σ_i [ℓ̄_{qi}, ῑ_i] + γ̄_q. Subtract, using λ′ℓ = ℓ̄ + h′(ℓ). Apply Lemma 1. ∎

**Example 7.2 (the kernel is infinite).** Y′ = S^c × S^c with sphere classes u, v, so [u, v] = 0 and h′(u) = h′(v) = 0. Two free spheres of dimension k = 4c − 2 and one cell g = [u, ι_1] + [v, ι_2]. The system is [ū, δ_1] + [v̄, δ_2] = 0. For every n ∈ π_{3c−1}(F_2 Y), which is a nonzero free abelian group,

  δ_1 = [v̄, n], δ_2 = ∓[ū, n]

is a solution, by the Jacobi identity and [ū, v̄] = 0. These are pairwise distinct rationally (Claim A of Part I). So the set of category-2 structures compatible with the cell is an infinite lattice. Compare Theorem 2 (n = 1), where the unknown mattered only modulo N.

This is the first place where an x-like unknown exists. It comes from a Koszul syzygy of a commuting pair, exactly as predicted at the end of Part I. And it is linear.

## 8. Rigidity when the cells are not linear

Rationally L := π_*(ΩY) ⊗ Q = L(V_W) ∐ L′ and A := UL. Every x ∈ L has Fox derivatives ∂_i x ∈ A with respect to the free generators ι_i, defined by x = Σ_i (∂_i x)·ι_i + (an element of A·Ī′).

**Proposition G.** Let g_1, …, g_r ∈ π_{m−1}(Y) be arbitrary. Suppose the Fox matrix has trivial right kernel: Σ_i (∂_i g_q)·a_i = 0 for all q forces all a_i = 0. Then the system E_{λ_δ}(g_q) = 0 has at most one solution δ ⊗ Q. Hence all integral solutions lie in one coset of the torsion subgroup of A, a finite set.

*Proof.* Let δ, δ′ be two solutions, s, s′ : L → π_*(ΩT³Y) ⊗ Q the Lie maps they induce, D = s′ − s. Then D vanishes on L′ and D[x, y] = [s x, D y] + [D x, s y] + [D x, D y]. Let 𝔣 = π_*(ΩF_2 Y) ⊗ Q, filtered by bracket length, and let p be least with some D(ι_i) ∉ 𝔣^{≥p+1}. Modulo 𝔣^{≥p+1}, D is a derivation cocycle into the A-module gr^p 𝔣, so D(x) ≡ Σ_i (∂_i x)·n_i with n_i the class of D(ι_i). gr^p 𝔣 sits inside a free A-module (Claim A: it is a submodule of a tensor power of A^{⊗3} with the diagonal action). D(g_q) = 0 then gives Σ_i (∂_i g_q)·n_i = 0 coordinatewise, so n = 0, a contradiction. ∎

Status: PROVED modulo Claim A. Turning it into an algorithm needs the rational candidate computed order by order (each order is a linear system with injective operator); routine in principle, not written out.

Example: g = [ι_1, ι_2] + γ has Fox derivatives (∓ι_2, ι_1), right-independent because the ι_i are free. So δ = 0 is forced and the condition is h′(γ) = 0. This is Proposition 4 again, now with its reason.

So over a wedge-type base there are two regimes with a proof: trivial Fox kernel (rigid, finite check) and cells linear in ι (linear Diophantine system).

## 9. The cone-structure version is a single-orbit problem

A self-equivalence Θ of Y carries the given two-cone structure W ⊂ Y to another one, and X_g ≃ X_{Θg}. So cat X_g ≤ 2 whenever Θ_*(g_q) ∈ S := im(π_*(W) → π_*(Y)) for all q, for some Θ.

**Proposition E.** Let V = ⊕_{r≥0} V_r be a graded rational vector space and U a group acting on V with (Θ − 1)V_{≥r} ⊂ V_{≥r+1}. Then Θg ∈ V_0 iff Θg = g_0, the degree-0 component of g.

*Proof.* Θg ≡ g_0 modulo V_{≥1}. ∎

For a two-cone with pure differential, L is graded by the number of second-stage generators, S is the degree-0 part, and equivalences inducing the identity on homology act unipotently. So "some Θ moves all g_q into S" is not "an orbit meets a subspace" (which can encode arbitrary polynomial systems, by translation acting on polynomials). It is "the tuple (g_q) lies in the orbit of the single point (g_{q,0})". Orbit membership for arithmetic groups is decidable (Grunewald–Segal). In logarithmic coordinates the first levels are linear: D_1g_0 = −g_1, D_2g_0 = −g_2 − ½D_1g_1; at level 4 the term (1/12)D_1²g_2 that looks quadratic equals −(1/12)[D_1, [D_1, D_2]]g_0 once g_1 has been normalised to 0, and is absorbed by the free unknown D_4.

Status: the proposition is trivial; its application to spaces is a sketch (the grading, the arithmeticity of the image of the self-equivalence group, and the effective form of Grunewald–Segal are not checked). It is only a sufficient condition for cat ≤ 2, since not every lift comes from a cone structure.

## 10. What is left

**Why the bilinear term keeps dying.** In an extension problem the unknown is a homomorphism h and h[x, y] = [hx, hy]. Here the unknown is a crossed homomorphism and E[x, y] = [x̄, Ey] + [Ex, ȳ] + [Ex, Ey]. The two linear terms are an action of H_*(ΩY; Q), a domain, on a torsion-free module. A free direction of E must be a syzygy of that action. Syzygies exist (Example 7.2), but each one found makes the equalities s_δ(g) = σ(g) hold identically on a whole subalgebra, so nothing of second order is left.

**Crux (purely algebraic).** With A = T(V_W) ∐ U(L′) and g_1, …, g_r ∈ L(V_W) ∐ L′: is the solution set of E_δ(g_q) = 0 always the image of an affine lattice under a triangular polynomial change of variables defined over Z? Equivalently: can the Fox matrix have a right kernel along which the second-order term of E_δ(g_q) is not absorbed?

- If the answer is "always an affine lattice", then cat ≤ 2 is decidable over wedge-type bases, and the same argument is the template for the general case.
- If some kernel direction keeps a second-order term, the system has the shape (Σ x_i A_i)y = c and the bilinear encoding behind Manin's Conjecture 7.2 would apply. Nothing found points this way. The one check done: for g_1 = [u, ι_1] + [v, ι_2], any second cell annihilated to first order by the kernel lies in Lie⟨L′, g_1⟩ in the cases tried, and on that subalgebra s_δ does not depend on n at all.

**Not covered.** Bases where the high cells are not wedge summands (then the unknowns ε on product cells interact through Massey-type operations, not through the module action, and the domain argument does not apply directly). The integral bookkeeping for Proposition G. Mixed regimes between Theorem F and Proposition G.

**Conjecture.** For simply connected finite complexes, LS category is computable.

## 11. Prior art looked up (one search each, abstract level only)

- Decidability of cat for simply connected finite complexes: nothing found either way. What is in the literature is undecidability for general complexes of dimension ≥ 4 (not simply connected) and NP-hardness of rational category (Lechuga–Murillo line; Amann, "Computational complexity of topological invariants").
- Čadek–Krčál–Vokřínek, arXiv 1307.6444: d-connected fibre, dim X ≤ 2d computes all classes, existence decidable for dim X ≤ 2d + 1. Used in Theorem D.
- Berstein–Hilton 1960, Iwase (arXiv math/0202119), Stanley 2002: Lemma 1 is their Hopf-invariant criterion in the range dim Y ≤ m − 2. Exact statements not compared.
- Not looked up: Hess 1991, Grunewald–Segal 1980, Filakovský–Vokřínek, Costoya, Roitberg (local-to-global failure for cat, which is why a prime-by-prime proof of the conjecture cannot be the whole argument).
