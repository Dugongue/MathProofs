# Proofs

Informal, not independently audited. [recalled] marks inputs quoted from memory, not re-checked.

Notation: K = F_q(B), with constant field F_q algebraically closed in K. For a finite extension F'/F_q, B_{F'} = B ⊗ F'. Fr denotes the relative p-power Frobenius morphism. For a curve Y over a finite field F' = F_{p^e}, the p^n-twist Y^{(p^n)} depends only on n mod e.

## 0. Reductions shared with the characteristic-0 case

The sorting of an instance into finitely many questions "(C ∖ Z)(K) ≠ ∅?" (C smooth projective geometrically integral, Z finite) plus zero-dimensional questions is done by Gröbner bases over K, as in `30ff991` §0 (E2). Two points need care in characteristic p:

- *Normalisation.* A geometrically integral curve may have a non-smooth regular model (K is imperfect). We use the normal model; its K-points are those of the smooth locus, plus finitely many computable points.
- *Non-geometrically-reduced components.* These have finitely many K-points, which are computable.

Local solubility at each place is decidable, and holds automatically outside a computable finite set of places (Hensel's lemma plus Weil bounds over the finite residue fields). Genus 0: a conic has a K-point iff its quaternion algebra splits at every place (Albert–Brauer–Hasse–Noether, valid for global fields of every characteristic, char 2 included). If it does, C ≅ P¹ and (C ∖ Z)(K) ≠ ∅, because K is infinite.

## 1. Genus one, and R_K ≤_tt CL_K

Fix a prime ℓ ≠ p. Sel⁽ℓ⁾(E/K) is finite and computable, and its elements are represented by explicit ℓ-coverings (Cassels' algebra works over any global field when ℓ is invertible). The ℓ-torsion E(K)[ℓ] is computable. A Selmer element s is in the image of E(K)/ℓ iff its covering C_s has a K-point. So #E(K)/ℓE(K) = #{s : C_s(K) ≠ ∅} = ℓ^{R(E)}·#E(K)[ℓ], and R_K ≤_tt CL_K.

Conversely, given R(E), generators of E(K) are computable as in `afb184d` Theorem 1(a). Independence is exact here because the height pairing is rational (Shioda's formula, also for constant and isotrivial E). Points of bounded height are sections of bounded degree, and over a finite field there are finitely many of them. A genus-one C is then decided by the Selmer membership test of `30ff991` §1.3. If C(K) ≠ ∅, compare C(K) ≅ E(K) with Z: infinite if R > 0, explicit if R = 0.

## 2. Theorem 1(a): isotrivial curves of genus ≥ 2

Let C/K be isotrivial of genus g ≥ 2. Isotriviality is decidable: the moduli point is constant.

**Step 1 (a constant model over a finite Galois extension).** Fix a constant curve C₀ over a finite field F₀ with C ⊗ K̄ ≅ C₀ ⊗ K̄; it is computable from the constant moduli point. The scheme Isom_K(C, C₀ ⊗ K) is finite étale over K, because automorphism group schemes of smooth curves of genus ≥ 2 are finite and unramified in every characteristic (Deligne–Mumford). So it has a point over a finite Galois separable extension L/K, which is computable. Enlarge L so that its constant field F' contains F₀ and the fields of definition of all automorphisms of C₀ ⊗ F̄₀. Write L = F'(B'), with B' a smooth projective curve over F', and G = Gal(L/K). Fixing an isomorphism φ: C ⊗ L → C₀ ⊗ L gives a cocycle ξ_σ = φ ∘ σ(φ)^{−1} ∈ Aut(C₀ ⊗ F'). Then

C(K) ≅ {P ∈ C₀(L) : ξ_σ(σ·P) = P for all σ ∈ G},

where σ·P is the natural semilinear action of G on C₀(L) = Mor(B', C₀ ⊗ F') (σ acts on B' and on F').

**Step 2 (structure of C₀(L)).** Let f: B' → C₀ ⊗ F' be a morphism. Either f is constant, giving one of the finitely many points of C₀(F'), or f factors uniquely as f = h ∘ Fr^n with n ≥ 0, where Fr^n: B' → B'^{(p^n)} is the n-fold relative Frobenius and h: B'^{(p^n)} → C₀ ⊗ F' is separable and non-constant. Riemann–Hurwitz holds for separable maps in every characteristic, so deg h ≤ (2g(B') − 2)/(2g − 2). Separable non-constant maps to a curve of genus ≥ 2 are rigid: H⁰(f*T_{C₀}) = 0 because f*T_{C₀} has negative degree, so the Hom scheme is zero-dimensional at such maps. The Hom scheme of bounded degree is of finite type, so the separable maps form a finite set H_i for each of the finitely many twists B'^{(p^i)} (0 ≤ i < e, F' = F_{p^e}). These sets are computable: they are the zero-dimensional components of an explicit Hom scheme. They are defined over a finite extension of F', and we enlarge F' and L once more so that every h ∈ ∪ H_i is defined over F'.

So C₀(L) = C₀(F') ⊔ {h ∘ Fr^n : n ≥ 0, n ≡ i (mod e), h ∈ H_i}, and the representation of each non-constant point is unique.

**Step 3 (the fixed-point condition is periodic in n).** Take σ ∈ G and f = h ∘ Fr^n. The relative Frobenius commutes with morphisms up to twisting: for any morphism u, u^{(p^n)} ∘ Fr^n = Fr^n ∘ u. So

ξ_σ ∘ (σ·f) = ξ_σ ∘ (σ·h)^{tw} ∘ Fr^n,

where (σ·h)^{tw} is the conjugate of h by σ transported to the twist B'^{(p^n)}. It is again separable, and it depends on n only through n mod e', where e' is a computable multiple of e: σ acts on F' through a power of Frobenius, and all data are defined over F'. Uniqueness of the factorisation then gives

f is a fixed point ⟺ ξ_σ ∘ (σ·h)^{tw(n mod e')} = h for all σ ∈ G.

This is a condition on the pair (h, n mod e') alone. Checking every h ∈ ∪ H_i against every residue a mod e' is a finite computation. Write E = e'. Then

C(K) = (finite set of constant fixed points) ⊔ ⋃_{(h,a) admissible} {h ∘ Fr^n : n ≡ a (mod E)}.

Each admissible pair contributes infinitely many distinct points, since the h ∘ Fr^n have strictly increasing degree.

**Step 4 (decision with punctures).** (C ∖ Z)(K) ≠ ∅ iff there is an admissible pair (each gives infinitely many points, so it is not exhausted by the finite Z), or a constant fixed point outside Z. Both are decidable. ∎

## 3. Theorem 1(b): non-isotrivial curves of genus ≥ 2

Samuel (1966) proved that C(K) is finite [recalled]. Szpiro's height inequality in characteristic p bounds the height of K-rational points of a non-isotrivial curve. The bound depends on g, g(B), the number of singular fibres and the inseparability degree p^m of the moduli map, which is computable from C [recalled: Szpiro, "Propriétés numériques du faisceau dualisant relatif", Astérisque 86, 1981]. With such a bound, C(K) is a search over finitely many sections of bounded degree. This is the one step resting on a recalled statement, and Theorem 1(c) is labelled accordingly.

## 4. Theorem 1(c)

R_K ≤_tt CL_K by §1. For CL_K ≤_T R_K: genus 0 by §0, genus one by §1, genus ≥ 2 by §§2–3, with finitely many queries to R_K. Every algorithm takes (q, B) as input, so the reduction is uniform. Without §3, the same argument gives CL_K^{≤1} ≡_T R_K, and isotrivial genus ≥ 2 is decided by §2. ∎

## 5. Theorem 2

The L-function L(E/K, s) is a polynomial in q^{−s}, computable from the reduction data (Grothendieck; degree given by the Grothendieck–Ogg–Shafarevich formula). So u(E) = ord_{s=1} L(E, s) is computable. Tate showed R(E) ≤ u(E), with equality iff Sha(E)[ℓ^∞] is finite for some ℓ, iff Sha(E) is finite, iff T¹ holds for the elliptic surface (Tate; Milne 1975 for ℓ ≠ p; Kato–Trihan 2003 for the p-part) [recalled]. Algorithm: compute u, then search for u independent points. It halts exactly on the T¹ locus, and there it outputs R. The unconditional cases are:

- *Constant E = E₀ ×_{F_q} K.* BSD holds (Milne 1968 [recalled]). Directly: E(K) = Mor(B, E₀) has rank equal to rank Hom(Jac B, E₀), which Tate's isogeny theorem over finite fields computes from the Frobenius characteristic polynomials.
- *Isotrivial E.* E becomes constant over a finite Galois L/K. The kernel of Sha(E/K) → Sha(E/L) lies in H¹(Gal(L/K), E(L)), which is finite because E(L) is finitely generated and the group is finite. Sha(E/L) is finite by the constant case, so Sha(E/K) is finite.
- *Rational elliptic surfaces* (Tate is classical; ρ = b₂ = 10) and *K3 elliptic surfaces* (the Tate conjecture for K3 surfaces over finite fields, all p: Nygaard–Ogus, Maulik, Charles, Madapusi Pera, Kim–Madapusi Pera [recalled]).
- *Ulmer's curves*, for which Ulmer proves BSD (Annals 155, 2002). ∎

## 6. Corollary 3

Suppose T¹ holds for all elliptic surfaces over finite fields. Then CL_K is decidable (Theorems 1 and 2, modulo §3 for the genus ≥ 2 non-isotrivial part). H10(K) is undecidable (citations in README). So the undecidable instance families of H10(K) cannot consist only of curves: they need varieties of dimension ≥ 2. The unconditional part follows from §0 (genus 0), §2 (isotrivial genus ≥ 2) and §5 (the listed genus-one families). ∎

## 7. What is new

The ingredients are classical. The new parts are: the uniform equivalence CL_K ≡_T R_K over all global function fields; the decision procedure for isotrivial curves of genus ≥ 2, based on the periodicity of the twisted fixed-point condition along Frobenius orbits; and the conditional placement of the classical undecidability of H10 over global function fields in dimension ≥ 2. A structure theorem for points on isotrivial curves as Frobenius orbits is probably known in some form (work of Voloch and others on the Mordell conjecture in characteristic p). We claim the decision procedure, not the structure.
