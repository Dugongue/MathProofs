# Entire points on twisted tori over C(z): a local–global principle

**Status: written proof, not independently audited.**

## 0. Setting and notation

- O = O(C), M its fraction field, K = C(z).
- T is an algebraic torus over K of rank n, of any kind (split, norm-one torus of any finite extension, products, ...).
- L̂/K is a finite Galois extension splitting T, Γ = Gal(L̂/K), X^* = X^*(T) the character lattice (a Γ-lattice), Y = Hom(X^*, Z) the cocharacter lattice.
- X is the Riemann surface of L̂ over C: the normalisation of C in L̂. It is a connected open Riemann surface (hence Stein) with a finite branched Γ-Galois covering π: X → C, and M(X) = M ⊗_K L̂.
- T(M) = Hom_Γ(X^*, M(X)^*): a point s is a Γ-equivariant homomorphism χ ↦ χ(s), with (γ^*)χ(s) = (γχ)(s).

**Models.** The unknowns x_1, …, x_N are regular functions on T (elements of K[T]) that generate K[T] as a K-algebra. Write

    x_i = Σ_m c_{i,m} χ^m   (c_{i,m} ∈ L̂),          χ_j^{±1} = Q_j^{±}(x_1, …, x_N)   (Q_j^{±} with coefficients in L̂),

for a Z-basis χ_1, …, χ_n of X^*. Let B ⊂ C be a finite set containing the branch points of π and the images of all poles of the c_{i,m} and of the coefficients of the Q_j^{±}. Put U = C ∖ B.

An *entire point* of the model is s ∈ T(M) with all x_i(s) ∈ O. By the choice of B:

**(0.1)** s ∈ T(M) is an entire point iff every χ(s) is a holomorphic unit on π^{-1}(U) and every x_i(s) is holomorphic at each b ∈ B.

(If x(s) is entire then χ_j^{±1}(s) = Q_j^{±}(x(s)) is holomorphic on π^{-1}(U); conversely x_i(s) is Γ-invariant, hence a meromorphic function on C, holomorphic on U by the choice of B.)

A *local point at b ∈ B* is s_b ∈ T(M_b), M_b the field of convergent Laurent series at b, with all x_i(s_b) holomorphic at b.

By the coset theorem of `EntireSectionsOfTwistedToriAreCosets`, every entire solution of a system whose witnesses lie on a closed subvariety V of a K-torus lies on a K-coset t·T′ ⊂ V, and t·T′ ≅ T′ as K-varieties via τ ↦ tτ. So the entire-point problem on a single coset is the problem above for the torus T′ with coordinates x_i(t·τ).

## 1. Local structure

Fix b ∈ B and a point p ∈ π^{-1}(b) with stabiliser I = Γ_p (cyclic of order e, the inertia group), local parameter t on X at p with t^e = z − b, and γ^*t = ζ_γ t for a faithful character ζ: I → μ_e. Then

    T(M_b) = Hom_I(X^*, C{t}[1/t]^*)                    (1.1)

(the points over the other p′ ∈ π^{-1}(b) are determined by Γ-equivariance).

**Lemma 1.1 (pole bound).** If s_b is a local point then D_p := (χ ↦ ord_p χ(s_b)) ∈ Y^I satisfies |⟨D_p, χ_j^{±1}⟩| ≤ e·κ_b, where κ_b is the maximal pole order at b of the coefficients of the Q_j^{±}.

*Proof.* χ_j^{±1}(s_b) = Q_j^{±}(x(s_b)), with x(s_b) holomorphic. D_p is I-invariant because ord_p ∘ γ^* = ord_p for γ ∈ I. ∎

Write a local point as χ(s_b) = t^{⟨D,χ⟩}·u(χ), with u: X^* → C{t}^* a unit-valued homomorphism. Equivariance of s_b becomes the twisted rule γ^*u(χ) = ζ_γ^{−⟨D,χ⟩}·u(γχ) — an affine-linear condition on the coefficients of u.

**Lemma 1.2 (finite jets).** For D in the finite set allowed by Lemma 1.1 there is N_b (computable) such that: whether x_i(t^D u) is holomorphic at b depends only on the N_b-jet of u, and is given by polynomial equations (with coefficients in the field of definition) in the jet coefficients.

*Proof.* Each x_i(t^D u) = Σ_m c_{i,m} t^{⟨D,m⟩} u^m, a finite sum. The pole orders of c_{i,m} t^{⟨D,m⟩} are bounded; take N_b larger than all of them. The coefficients of the negative powers of t are polynomials in the first N_b coefficients of the u(χ_j)^{±1}. ∎

**Lemma 1.3 (jets lift).** Every I-twisted-equivariant N-jet of a unit-valued homomorphism u is the jet of a convergent one.

*Proof.* Write the jet as c·(1 + O(t)) with c(χ) the constant term. c is a homomorphism X^* → C^* and satisfies the twisted rule (the twist factors are constants). The quotient v = u/c is untwisted-equivariant and ≡ 1 mod t; its jet logarithm ℓ(χ) is a polynomial in t of degree < N, additive in χ and equivariant, because I acts on C[t] by scaling monomials and truncation commutes with that. Then c·exp(ℓ) is convergent, unit-valued, twisted-equivariant and has the given jet. ∎

**Proposition 1.4 (local decidability).** For input over Q̄[z], the existence of a local point at b is decidable. It holds iff for some D ∈ Y^I in the box of Lemma 1.1 the constructible set of twisted-equivariant N_b-jets satisfying the equations of Lemma 1.2 (with nonzero constant terms) has a complex point. This is decided over Q̄ by elimination.

*Proof.* Lemmas 1.1–1.3. ∎

**Remark (component groups).** Units ≡ 1 mod t^N are exponentials, so the local units Hom_I(X^*, C{t}^*) modulo exp(Lie) are H^1(I, Y) = ker(Norm)/(σ−1)Y, the torsion of the coinvariants Y_I. The divisors D add the free part. Together this is the analytic form of Kottwitz's description T(K_b)/T(K_b)_0 ≅ Y_I. For the Pell torus, H^1(I, Y) = Z/2 is the sign a(r_i) = ±1 at a branch point.

## 2. The local–global principle

**Theorem A.** The model has an entire point iff it has a local point at every b ∈ B. More precisely, given local points s_b (b ∈ B) and any N, there is an entire point s with s ≡ s_b·(1 + O(t^N)) at every point over every b ∈ B.

The proof uses three sheaves on C (analytic topology). For V ⊂ C open:

- 𝒢^{(N)}(V) := Γ-equivariant homomorphisms X^* → O(π^{-1}V)^* whose values are ≡ 1 mod t^N at every point of π^{-1}(B ∩ V);
- ℒ^{(N)}(V) := Γ-equivariant homomorphisms X^* → O(π^{-1}V) whose values vanish to order ≥ N at every point of π^{-1}(B ∩ V);
- j_!Y_U(1): the local system of cocharacters on U, twisted by 2πi and extended by zero across B.

**Lemma 2.1.** ℒ^{(N)} is a coherent analytic sheaf on C.

*Proof.* It is (Y ⊗ π_*𝒥^N)^Γ, with 𝒥 the ideal sheaf of π^{-1}(B). π_*𝒥^N is coherent (π is finite), and the Γ-invariants are the image of the Reynolds idempotent (1/|Γ|)Σγ, hence coherent. ∎

**Lemma 2.2.** The sequence 0 → j_!Y_U(1) → ℒ^{(N)} → 𝒢^{(N)} → 0, with the middle map exp(2πi ·), is exact.

*Proof.* On U this is the usual exponential sequence of the torus, since the cover is étale there and Hom(X^*, ·) is exact.

At b ∈ B, take a small disc. A section of 𝒢^{(N)} has values u(χ) ≡ 1 mod t^N. Shrinking the disc so that |u(χ_j) − 1| < 1/2 for a basis χ_j, the principal logarithm is additive on the subgroup generated, commutes with γ^*, and Log u vanishes to order N. So exp is onto at b.

Kernel at b: if exp(2πi f) = 1 on a disc then f is constant and integer-valued; vanishing at the centre forces f = 0. So the stalk of the kernel at b is 0, which is the stalk of j_!. ∎

**Lemma 2.3.** H^2(C, j_!L) = 0 for every local system L of finitely generated abelian groups on U = C ∖ B.

*Proof.* The triangle j_!L → Rj_*L → i_*i^*Rj_*L gives the exact sequence

    H^1(U, L) → ⊕_{b∈B} H^1(D_b^*, L) → H^2(C, j_!L) → H^2(U, L).

U is homotopy equivalent to a wedge of |B| circles, so H^2(U, L) = 0. π_1(U) is free on loops γ_b, one around each b. A 1-cocycle on a free group may take arbitrary values on the free generators. H^1(D_b^*, L) = L/(g_b − 1)L is the class of the value on γ_b. So the first map is onto. ∎

**Proof of Theorem A.** Necessity is trivial. For sufficiency, enlarge N so that, by Lemma 1.2 applied to each s_b, s ≡ s_b·(1 + O(t^N)) implies that x_i(s) is holomorphic at b. Define the sheaf 𝒫 on C:

    𝒫(V) := { s ∈ Hom_Γ(X^*, M(π^{-1}V)^*) : holomorphic units on π^{-1}(V ∖ B), and s/s_b ∈ 𝒢^{(N)} near each b ∈ V ∩ B }.

𝒢^{(N)} acts on 𝒫 freely and transitively. Locally 𝒫 is non-empty: the point 1 works on U, and s_b works on a small disc around b (s_b is convergent by Lemma 1.3, and holomorphic and unit-valued off p). So 𝒫 is a 𝒢^{(N)}-torsor.

By Lemma 2.2, H^1(C, 𝒢^{(N)}) sits between H^1(C, ℒ^{(N)}) and H^2(C, j_!Y_U). The first vanishes by Cartan's Theorem B (C is Stein, Lemma 2.1) and the second by Lemma 2.3. So 𝒫 has a global section s ∈ T(M). By (0.1) and the choice of N, s is an entire point with the required jets. ∎

**Corollary B (decidability of a single coset, any rank).** For every K-torus T, of any rank, split or twisted, with a model defined over Q̄[z], existence of an entire point is decidable: compute B and check Proposition 1.4 at each b ∈ B. In particular the entire-point problem on cosets t·T′ of rank ≥ 2 twisted tori, such as norm-one tori of cubic extensions, is decidable.

**Corollary C (no global parity law; strong approximation).** Let Σ ⊂ C be finite and, for each c ∈ Σ ∪ B, let s_c be a local point. Then some entire point agrees with every s_c to any prescribed jet order: apply Theorem A with B replaced by B ∪ Σ.

Thus the jets of entire points on a torus model at finitely many points form exactly the product of the local jet sets. The Pell sign law a(r_i)a(r_{i+1}) = (−1)^{winding} of `PellEquationsOverEntireFunctions` relates the global class to the local components, but it never obstructs: it is the boundary map H^1(U, Y) → ⊕ H^1(D_b^*, Y), which is onto by Lemma 2.3. In the language of the outline in `EntireSectionsOfTwistedToriAreCosets` §3, the "global parity law" is empty in every rank.

**Example (norm equations).** Let L = K(y) with y^3 = z, and let g ∈ C[z] be nonzero. Then

    a^3 + z b^3 + z^2 c^3 − 3z·abc = g(z)

has entire solutions for every g.

- At b ≠ 0 the cover is unramified. The norm splits as a product ℓ_1ℓ_2ℓ_3 of linear forms that are invertible over O_b, and (ℓ_1, ℓ_2, ℓ_3) = (g, 1, 1) is a local point.
- At 0, α = a + by + cy^2 ranges over all of C{t} (t = y, t^3 = z), and N(α) = α(t)α(ωt)α(ω^2 t). Take α = t^k·h(t^3)^{1/3} with g = z^k h(z), h(0) ≠ 0.

(Here polynomial solutions also exist, since z − β^3 = ±N(y − β); the example only illustrates the local computation.)

**Example (a genuine local obstruction).** On a^2 − (z^2 − 1)b^2 = 1, add the coordinate x = (a − 2)/(z − 1), which is regular on the torus. At the branch point z = 1, every local point has a(1) = ±1, so x has a pole. Hence there is no entire point. Replacing 2 by 1, the local point (a, b) = (1, 0) exists, so by Theorem A entire points exist, with any further jets compatible locally. Every obstruction for torus models is of this local kind.

## 3. Systems on a subvariety of a torus

**Theorem D (reduction).** Let V ⊂ T be a closed K-subvariety, with coordinates as in §0 for T (restricted to V). Then V has an entire point iff there are a K-subtorus T′ ⊂ T, with quotient q: T → T/T′, and a point ȳ ∈ (T/T′)(K) such that:

1. q^{-1}(ȳ) ⊂ V;
2. ȳ is B-integral: for every λ ∈ X^*(T/T′), λ(ȳ) ∈ L̂ is a unit on π^{-1}(U), with orders at π^{-1}(B) bounded as in Lemma 1.1;
3. the coset q^{-1}(ȳ), which is a T′-torsor with a K-point by Steinberg–Tsen, has a local point at each b ∈ B.

*Proof.*

- (⇒) Let s be an entire point of V. By the coset theorem its closure is t·T′ ⊂ V. Put ȳ = q(t) = q(s). For λ ∈ X^*(T/T′), λ(s) = λ(t) is algebraic and is a holomorphic unit on π^{-1}(U), so it is a unit of the affine curve π^{-1}(U). The bound follows from Lemma 1.1. Local points at b are given by s itself.
- (⇐) Theorem A applied to the coset.

∎

The B-integral points of T/T′ with bounded orders form finitely many cosets of the group of Γ-equivariant homomorphisms X^*(T/T′) → O_S^*, where O_S^* = C^* × (free of rank |S| − 1) is the unit group of the affine curve π^{-1}(U). So Theorem D reduces H10 over O(C), for systems whose witnesses lie in a torus, to two things:

- (a) a Laurent / Mordell–Lang problem for S-units over the function field L̂: points of the subvarieties W_{T′} = {ȳ : q^{-1}(ȳ) ⊂ V} in a group that is (constants) × (finitely generated);
- (b) the local conditions of Proposition 1.4, which depend algebraically on the jets of ȳ.

**Expected decidability, not proved here.** Over function fields, the S-unit equation has effective height bounds for solutions with no vanishing subsum (Mason; Brownawell–Masser 1986; Voloch 1985). The standard partition-into-vanishing-subsums argument should give an effective description of W ∩ (O_S^*)^n as a finite union of sets {u·c : c in a constructible set of constant points, u from a finite list}, times free directions. The Zariski closures of the free directions are positive-dimensional cosets in V, which are handled by Theorem A. Writing this out (Γ-equivariance included, and positive-dimensional constant families with jet conditions) would make H10 over O(C) decidable for every system whose witnesses lie in a torus, of any rank and any twist. This step is left open.

## 4. Status

- Proved here: Lemmas 1.1–1.3, Proposition 1.4, Theorem A, Corollaries B and C, Theorem D.
- Cited, not reproved:
  - Cartan's Theorem B on Stein manifolds; Weierstrass on open Riemann surfaces (Stein property of X);
  - the coset theorem of `EntireSectionsOfTwistedToriAreCosets`, which itself cites Borel's theorem on finite ramified coverings (Noguchi);
  - Steinberg's theorem with Tsen's theorem;
  - elimination theory over algebraically closed fields.
- Open: the effective Mordell–Lang step in §3.

## References

- R. Kottwitz, Isocrystals with additional structure II, Compositio Math. 109 (1997), §7 (component description T(K)/T(K)_0 ≅ X_*(T)_I).
- H. Grauert, Analytische Faserungen über holomorph-vollständigen Räumen, Math. Ann. 135 (1958) (Oka–Grauert principle; Theorem A is an equivariant, jet-constrained instance proved directly).
- W. D. Brownawell, D. W. Masser, Vanishing sums in function fields, Math. Proc. Cambridge Philos. Soc. 100 (1986); J. F. Voloch, Diagonal equations over function fields, Bol. Soc. Brasil. Mat. 16 (1985); R. C. Mason, Diophantine Equations over Function Fields (1984).
- M. Laurent, Équations diophantiennes exponentielles, Invent. Math. 78 (1984).
- R. Steinberg, Publ. IHÉS 25 (1965); C. Tsen (1933).
