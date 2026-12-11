# Conic fibrations cannot define ℤ over ℚ: proofs

## 0. Setting and conventions

A Diophantine definition of a set A ⊆ ℚ with m unknowns is F ∈ ℤ[x, y_1, …, y_m] with A = π(S(ℚ)), where S = {F = 0} ⊆ 𝔸^{1+m} and π is the x-coordinate. In the counting convention of the ℤℚ Diophantine Project tables the total variable count is m + 1 (input included).

K = ℚ(x) is the function field of the input line. For an irreducible closed subvariety Z ⊆ S with π|_Z dominant, the generic fibre Z_η is a variety over K, and K' denotes the algebraic closure of K in ℚ(Z).

A subset T ⊆ ℚ is *thin of type 2* (Serre) if T ⊆ φ(C(ℚ)) for a geometrically irreducible curve C over ℚ and a morphism φ: C → ℙ¹ of degree ≥ 2. "Thin" below means a finite union of finite sets and type-2 sets of this form.

A *conic bundle* over a dense open U ⊆ 𝔸¹_ℚ is a smooth proper morphism 𝒞 → U whose fibres are smooth conics. Its solvability set is B(𝒞) = {x ∈ U(ℚ) : 𝒞_x(ℚ) ≠ ∅}. Its generic fibre is a conic over K, attached to a quaternion class α = (a, b) ∈ Br(K)[2] with a, b ∈ ℚ[x] nonzero. Shrinking U, a(x)b(x) ≠ 0 on U and 𝒞_x is the conic of (a(x), b(x)) for x ∈ U(ℚ).

## 1. Two local lemmas

**Lemma 1 (avoiding a type-2 thin set by one congruence).** Let φ: C → ℙ¹ be as above, of degree d ≥ 2. There are infinitely many primes p for which there is a residue r ∈ 𝔽_p such that no x ∈ ℤ with x ≡ r (mod p) lies in φ(C(ℚ)).

*Proof.* This is the mechanism of Serre, *Topics in Galois Theory*, §3.6 (Theorem 3.6.2); we recall it. Let G be the Galois group of the Galois closure of ℚ(C)/ℚ(x), acting on the d sheets, and N ◁ G the geometric monodromy group (the subgroup fixing the field of constants k of the Galois closure). Since C is geometrically irreducible, N is transitive on the d sheets. By Jordan's lemma a transitive group of degree d ≥ 2 contains a fixed-point-free element σ ∈ N. Take p split completely in k, outside the finitely many primes where C, φ or its branch divisor has bad reduction. By the Chebotarev density theorem for the function field 𝔽_p(x) (Lang–Weil error term), the number of unramified r ∈ 𝔽_p whose Frobenius class is that of σ is c·p + O(√p) with c > 0, which is positive for large p. Fix such an r. The fibre of a smooth proper model of C over r is finite étale with Frobenius permuting its d geometric points without fixed points, so it has no 𝔽_p-point. If c ∈ C(ℚ) had φ(c) = x ∈ ℤ with x ≡ r (mod p), then c would extend to a ℤ_p-point of the proper model (valuative criterion) whose reduction is an 𝔽_p-point over r. This is a contradiction. ∎

**Lemma 2 (a ramified conic bundle is insoluble on a residue class).** Let α = (a, b) with a, b ∈ ℚ[x], and let g ∈ ℚ[x] be an irreducible factor of ab, with ρ a root of g and κ = ℚ(ρ). Write a = g^e a_1, b = g^f b_1 with g ∤ a_1 b_1, and put

  δ = (−1)^{ef} a_1(ρ)^f b_1(ρ)^{−e} ∈ κ^×/κ^{×2}

(the residue of α at ρ). Suppose δ is not a square in κ. Then there are infinitely many primes p, and for each a class c_p mod p², such that for every integer n ≡ c_p (mod p²) the conic (a(n), b(n)) has no ℚ_p-point.

*Proof.* Let M be the Galois closure of κ(√δ)/ℚ. Choose σ ∈ Gal(M/κ) acting nontrivially on √δ. By Chebotarev, a positive density of primes p have a prime 𝔓 of M above p with Frobenius σ. Then 𝔭 = 𝔓 ∩ κ has residue degree 1 and is inert in κ(√δ). Exclude the finitely many p that are 2, divide a denominator or leading coefficient of a or b, divide disc(g), or divide the resultant of g with a_1 b_1 or with the other irreducible factors of ab. Then g has a simple root r mod p (the image of ρ at 𝔭), a Hensel lift ρ̃ ∈ ℤ_p, and δ(r) := (−1)^{ef} a_1(r)^f b_1(r)^{−e} is a nonsquare unit mod p. Let c_p ≡ ρ̃ + p (mod p²). For n ≡ c_p we have v_p(n − ρ̃) = 1, hence v_p(g(n)) = 1, while a_1(n), b_1(n) are p-units congruent to a_1(r), b_1(r). Thus v_p(a(n)) = e and v_p(b(n)) = f. The tame formula for the Hilbert symbol at odd p gives

  (a(n), b(n))_p = ( (−1)^{ef} a(n)^f b(n)^{−e} mod p | p ) = ( δ(r) | p ) = −1,

since the p-power and the unit g(n)/p cancel in a(n)^f b(n)^{−e} (exponent ef − fe = 0). So the conic has no ℚ_p-point. ∎

**Lemma 3 (Faddeev).** If α ∈ Br(K)[2] has trivial residue at every closed point of 𝔸¹_ℚ, then α is the image of a constant class α_0 ∈ Br(ℚ), and α(x) = α_0 for every x ∈ U(ℚ).

*Proof.* Faddeev's exact sequence 0 → Br(ℚ) → Br(ℚ(x)) → ⊕_{ρ ∈ 𝔸¹} H¹(κ(ρ), ℚ/ℤ) (Gille–Szamuely, Cor. 6.4.6). Evaluating a constant class gives the constant. ∎

## 2. The covering theorem

**Theorem B.** There do not exist a finite set E ⊂ ℚ, a thin set T, and conic bundles 𝒞_j → U_j (j = 1, …, k) with

  (i) ℤ ∖ E ⊆ T ∪ B(𝒞_1) ∪ … ∪ B(𝒞_k), and
  (ii) B(𝒞_j) ⊆ ℤ ∪ E for every j.

*Proof.* Suppose they exist. Split the j into three kinds by Lemma 3.

* α_j constant and zero. Then B(𝒞_j) = U_j(ℚ), which contains infinitely many non-integers, contradicting (ii).
* α_j constant and nonzero. Then B(𝒞_j) = ∅ (Hasse–Minkowski: α_0 ≠ 0 is nonzero at some place).
* α_j nonconstant. Then α_j has a nontrivial residue at some closed point of 𝔸¹, and Lemma 2 applies with a pair (p_j, c_j).

Write T ⊆ E' ∪ φ_1(C_1(ℚ)) ∪ … ∪ φ_s(C_s(ℚ)) with E' finite and the φ_i of degree ≥ 2. By Lemma 1 choose primes q_i and residues r_i. Lemmas 1 and 2 give infinitely many admissible primes for each piece, so all the q_i and p_j can be taken pairwise distinct. By the Chinese remainder theorem the congruences n ≡ r_i (mod q_i) and n ≡ c_j (mod p_j²) define an arithmetic progression of integers. Choose n in it outside the finite set E ∪ E' ∪ ⋃_j (𝔸¹ ∖ U_j)(ℚ). Then n ∉ T by Lemma 1. For every nonconstant α_j, the conic 𝒞_{j,n} is insoluble at p_j by Lemma 2, so n ∉ B(𝒞_j). The constant classes contribute nothing. This contradicts (i). ∎

**Remark.** Hypothesis (ii) is essential, and it is exactly what a definition of ℤ supplies (Proposition 4 below). Without it, ℤ ⊆ B(𝒞) for the trivial bundle. The proof does not use the real place, so the same statement holds with ℤ replaced by any infinite subset of ℤ that meets every arithmetic progression, for example ℕ.

## 3. From definitions to Theorem B

**Proposition 4 (decomposition of a definition).** Let F ∈ ℤ[x, y_1, …, y_m] with π(S(ℚ)) = ℤ. There are a finite set E, a thin set T, finitely many conic bundles 𝒞_j satisfying (ii), and finitely many geometrically irreducible closed subvarieties Z_1, …, Z_t of S (the *residual components*) such that

  ℤ ∖ E ⊆ T ∪ ⋃_j B(𝒞_j) ∪ ⋃_i π(Z_i(ℚ)).

Every residual component is dominant over the input line, satisfies K' = K, and has a generic fibre Z_{i,η} that is geometrically integral of dimension ≥ 1 over K, is not geometrically rational of dimension 1, and has no K-rational point.

*Proof.* Induct on dimension over the finitely many irreducible components of S and of the proper closed subsets produced below. Let Z be an irreducible closed subvariety of S defined over ℚ.

1. *Z not geometrically irreducible.* Galois permutes the geometric components transitively and fixes every rational point, so Z(ℚ) lies in their common intersection. This is a proper closed subset; recurse.
2. *π|_Z constant.* Contributes one value; put it in E.
3. *K' ≠ K.* Since Z is geometrically irreducible, ℚ is algebraically closed in ℚ(Z) and hence in K'. So K' = ℚ(C) for a geometrically irreducible curve C with φ: C → ℙ¹ of degree [K' : K] ≥ 2, and Z ⇢ C is defined on a dense open V ⊆ Z, compatibly with π. Then π(V(ℚ)) ⊆ φ(C(ℚ)), which goes into T; recurse on Z ∖ V. This covers curves Z with deg(π|_Z) ≥ 2, where C is the normalisation.
4. *K' = K and Z_η has a K-point.* The point spreads out to a section s: U → Z over a dense open U ⊆ 𝔸¹, so π(Z(ℚ)) ⊇ U(ℚ). This contains non-integers, which is impossible. (For a curve Z, this is the case deg(π|_Z) = 1.)
5. *K' = K, no K-point, and Z_η a curve of geometric genus 0.* Z_η is birational over K to a smooth conic, which spreads out to a conic bundle 𝒞 → U with opens V ⊆ Z_U and W ⊆ 𝒞 isomorphic over U. Then π(V(ℚ)) ⊆ B(𝒞); recurse on Z ∖ V. Conversely, 𝒞 ∖ W has dimension ≤ 1, so outside a finite set of x it meets 𝒞_x in finitely many points. A smooth conic with a rational point has infinitely many. Hence B(𝒞) ∖ E_Z ⊆ π(V(ℚ)) ⊆ ℤ with E_Z finite, which is (ii).
6. *Otherwise* Z is residual.

The recursion terminates by dimension. ∎

## 4. Consequences

**Theorem A (one unknown).** ℤ is not Diophantine over ℚ with one unknown (two variables in the table convention).

*Proof.* For m = 1 every Z has dimension ≤ 1, so there are no residual components (a residual Z_η must have dimension ≥ 1 over K, forcing dim Z ≥ 2). Apply Theorem B with no conic bundles. ∎

Theorem A was already proved in our package HasseBarrierAndUniformityForFewUnknownDefinitions (one-unknown sets are thin or cofinite). It is included for completeness.

**Theorem C (two unknowns).** Let F ∈ ℤ[x, y, z] define ℤ over ℚ. Then the residual components in Proposition 4 are surfaces Z dominating the input line whose generic fibre is a geometrically integral curve over ℚ(x) of geometric genus ≥ 1, with no ℚ(x)-point on the affine fibre. The set ⋃_i π(Z_i(ℚ)) ∩ ℤ is not thin.

*Proof.* For m = 2 a residual Z_η is a curve, so its geometric genus is ≥ 1 (genus 0 is case 5). If the residual union were thin, it could be absorbed into T and Theorem B would give a contradiction. ∎

**Corollary D (quadratic in the unknowns).** No F ∈ ℤ[x, y, z] whose degree in (y, z) is at most 2 defines ℤ over ℚ. Every two-unknown definition of ℤ has degree at least 3 in its unknowns.

*Proof.* For such an F every component of the generic fibre is a plane curve over K of degree ≤ 2, which has geometric genus 0. So no residual component exists, and Theorem C gives a contradiction. ∎

**Corollary E (any number of unknowns; rational sections).** In any definition of ℤ over ℚ, no geometrically irreducible closed subvariety Z ⊆ S dominating the input line with K' = K has a ℚ(x)-point on its affine generic fibre (case 4). If all non-thin contributions come from conic bundles, then by Theorem B no definition exists, whatever the number of unknowns.

## 5. Scope and what is not proved

* Theorem C leaves exactly one geometry open for a two-unknown (three-variable) definition: genus ≥ 1 fibrations over the input line without an affine K-point. The simplest examples are elliptic surfaces whose zero section lies at infinity, and genus-one torsors. Whether ℤ is Diophantine over ℚ with two unknowns is open. A positive answer needs a fibration with positive rank exactly over the integers, up to a thin set.
* Lemma 2 also shows that a genus ≥ 1 family whose fibres acquire a local obstruction on residue classes at infinitely many primes cannot be residual unless other components cover those classes. No general statement for genus ≥ 1 is claimed.
* Severi–Brauer fibres of any dimension, and quadric fibres of dimension ≥ 3, can be added to Theorem B by the same argument. The first need the residue formula for cyclic classes. The second are always soluble at all finite places, so (ii) forces them into E. Quadric-surface fibres are not treated.
* Nothing here lowers an upper bound. The current record upper bound for literal definitions remains 20 total variables, so the true minimum lies in {3, …, 20}, and 3 requires the geometry of Theorem C.

## References

J.-P. Serre, *Topics in Galois Theory*, §3 (thin sets, Theorem 3.6.2). J.-P. Serre, *Lectures on the Mordell–Weil Theorem*, §9. P. Gille and T. Szamuely, *Central Simple Algebras and Galois Cohomology*, §6.4 (Faddeev). J.-P. Serre, *A Course in Arithmetic*, Ch. III (Hilbert symbols, Hasse–Minkowski). J.-P. Serre, *Spécialisation des éléments de Br₂(ℚ(T₁,…,T_n))*, C. R. Acad. Sci. Paris 311 (1990), for the density version of Theorem B, which we do not need.
