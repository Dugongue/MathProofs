# No uniform Diophantine definition of ℤ, and no uniform reduction, across CM fields or totally real fields

Status: written proof, not independently audited. Type: NO-GO (PROVED). Two inputs are cited and not re-derived: ℚ^tr is pseudo real closed (Moret-Bailly; Green–Pop–Roquette; Pop), and the elementary theory of ℚ^tr is decidable (Fried–Haran–Völklein, Thm. 10.1).

## 0. Conventions

All fields lie in a fixed algebraic closure ℚ̄ ⊂ ℂ. An *existential formula* φ(x) is ∃w (P₁(x, w) = 0 ∧ … ∧ P_k(x, w) = 0) with P_j ∈ ℤ[x, w]. Over a field, ≠ and ∨ can be expressed this way. φ *defines ℤ in K* if {x ∈ K : K ⊨ φ(x)} = ℤ. The *size* of φ is the number of variables, plus the total degrees, plus the logarithm of the largest absolute coefficient. There are finitely many formulas of size ≤ B. Th∃(F) is the set of existential sentences with integer coefficients true in F. Existential sentences are preserved upward: if F ⊆ F′ and F ⊨ ψ, then F′ ⊨ ψ.

Write ℚ^tr for the field of all totally real algebraic numbers, and ℚ^cm for the union of all CM fields. A family 𝔉 of number fields is *directed* if any two members lie in a common member. A subfamily 𝒢 ⊆ 𝔉 is *cofinal* if every member of 𝔉 lies in some member of 𝒢.

## 1. The CM compositum

**Lemma 1.1.** ℚ^cm is a field, and ℚ^cm = ℚ^tr(i). A number field F lies in ℚ^cm if and only if F is totally real or CM. CM fields and totally real fields each form a directed family, and every finite subextension of ℚ^cm lies in a CM field.

*Proof.* We use three standard facts (Shimura; Washington, *Cyclotomic Fields*, §4.1). The compositum of finitely many CM fields is CM. A subfield of a CM field is totally real or CM. The compositum of finitely many totally real fields is totally real.

If E is CM, write E = E⁺(√−α) with α ∈ E⁺ totally positive. Every conjugate of √α is a square root of a positive real number, hence real. So √α ∈ ℚ^tr and √−α = i·√α ∈ ℚ^tr(i), which gives E ⊆ ℚ^tr(i). Conversely, every finite subextension of ℚ^tr(i) lies in some K(i) with K totally real, and K(i) is CM. So ℚ^cm = ℚ^tr(i). Directedness follows from the compositum facts. A finite F ⊂ ℚ^cm lies in some CM K(i). Hence F is totally real or CM, and F(i) is a CM field containing it. ∎

**Lemma 1.2 (known).** ℚ^cm is PAC: every geometrically integral variety over ℚ^cm has a ℚ^cm-point, and in fact a Zariski-dense set of them.

*Proof.* ℚ^tr is pseudo real closed (PRC). That is, every geometrically integral ℚ^tr-variety that has a smooth R-point for every real closure R of ℚ^tr has a ℚ^tr-point (Moret-Bailly 1989; Green–Pop–Roquette 1995; Pop 1996). Applying this to open subvarieties shows the points are dense.

Let V be geometrically integral over F = ℚ^tr(i), and let W = Res_{F/ℚ^tr} V. Over ℚ̄, W becomes V × V^c (with c complex conjugation), so W is geometrically integral and its smooth locus is Res(V^sm). For each real closure R of ℚ^tr, W(R) = V(R ⊗ F) = V(R(i)). Since R(i) is algebraically closed, V^sm has R(i)-points. So W has a smooth R-point for every ordering. By PRC, W(ℚ^tr) is dense, and V(F) = W(ℚ^tr). ∎

(This is the classical implication "K PRC ⇒ K(√−1) PAC", due to Prestel, specialised to K = ℚ^tr.)

**Proposition 1.3.** Th∃(ℚ^cm) is decidable. Th∃(ℚ^tr) is decidable (FHV, Thm. 10.1, which covers the full elementary theory).

*Proof for ℚ^cm.* Let X ⊆ 𝔸ⁿ be defined by a finite system over ℤ. We decide whether X(ℚ^cm) ≠ ∅ by recursion on dimension. Throughout, closed subsets are given by equations over explicit number fields.

Let G = Gal(ℚ̄/ℚ^cm). Compute the ℚ̄-irreducible components W₁, …, W_k of X and a finite Galois N/ℚ over which they are all defined. Compute N₀ = N ∩ ℚ^cm. This is the compositum of the subfields of N that are totally real or CM. It is computable: list the finitely many subfields, test total reality by counting real roots, and test the CM property by checking that the field is totally imaginary with a totally real subfield of index 2. The action of G on the components factors through Gal(N/N₀), which is the image of G under restriction, because ℚ^cm/ℚ is Galois.

- If some W_j is G-stable, it is geometrically integral and defined over ℚ^cm. By Lemma 1.2 it has a ℚ^cm-point, so answer *yes*.
- Otherwise, a point x ∈ X(ℚ^cm) lies on some W_j and is G-fixed. So x lies on X′ = ⋃_j ⋂_{τ∈Gal(N/N₀)} τW_j. Each intersection is a proper closed subset of W_j, because W_j is not G-stable and its conjugates are irreducible of the same dimension. Then X′ is closed and G-stable, dim X′ < dim X, and X(ℚ^cm) = X′(ℚ^cm). Recurse on X′. A zero-dimensional irreducible component is a point, and it is G-stable exactly when its coordinates lie in ℚ^cm.

The recursion terminates because the dimension drops at each step, and every step is effective. ∎

## 2. The no-go theorems

In this section 𝔉 is either the family of CM fields with F_∞ = ℚ^cm, or the family of totally real fields with F_∞ = ℚ^tr. In both cases 𝔉 is directed, every finite subextension of F_∞ lies in a member of 𝔉 (Lemma 1.1), the union of 𝔉 is F_∞, and Th∃(F_∞) is decidable (Proposition 1.3).

**Theorem 2.1 (no cofinal uniform definition).** For every existential formula φ(x) with integer coefficients there is E_φ ∈ 𝔉 such that φ does not define ℤ in any K ∈ 𝔉 with K ⊇ E_φ.

*Proof.* Let 𝒢 = {K ∈ 𝔉 : φ defines ℤ in K}. Suppose that 𝒢 is cofinal; we show φ then defines ℤ in F_∞.

- If x ∈ ℤ, pick any K ∈ 𝒢. Then K ⊨ φ(x), and so F_∞ ⊨ φ(x).
- If F_∞ ⊨ φ(x) with witnesses w, the finite field ℚ(x, w) lies in a member of 𝔉, hence in some K ∈ 𝒢. Then K ⊨ φ(x), so x ∈ ℤ.

So φ defines ℤ in F_∞. The map P ↦ ∃x (⋀_i φ(x_i) ∧ P(x) = 0) is then a computable many-one reduction from H10(ℤ) to Th∃(F_∞). This is impossible, because H10(ℤ) is undecidable (DPRM) and Th∃(F_∞) is decidable.

So 𝒢 is not cofinal. Some E ∈ 𝔉 lies in no member of 𝒢, which means that no K ⊇ E in 𝔉 belongs to 𝒢. Take E_φ = E. ∎

**Corollary 2.2 (finite families).** No finite set {φ₁, …, φ_r} of existential formulas has the property that every member of 𝔉 is defined correctly by one of them. More precisely, for E = E_{φ₁}⋯E_{φ_r} (adjoin i in the CM case), no φ_j defines ℤ in any member of 𝔉 containing E.

*Proof.* The compositum lies in a member E′ of 𝔉 by Lemma 1.1. Every K ⊇ E′ in 𝔉 contains each E_{φ_j}. ∎

**Corollary 2.3 (sizes grow along every exhausting tower of totally real fields).** For a totally real K, let σ(K) be the least size of an existential formula defining ℤ in K. It is finite by arXiv 2612.08971, Theorem A. For every B there is a totally real E_B with σ(K) > B for all totally real K ⊇ E_B. Consequently σ(K_n) → ∞ along every tower K₁ ⊆ K₂ ⊆ … of totally real fields whose union is ℚ^tr.

*Proof.* Apply Corollary 2.2 to the finitely many formulas of size ≤ B. An exhausting tower eventually contains E_B, because E_B is finitely generated. ∎

The same holds for CM fields, *conditionally* on ℤ being Diophantine in every CM field (for instance under abc, by arXiv 2612.08971, Cor. 1.4).

**Theorem 2.4 (no cofinal uniform reduction).** Let f be a computable map that sends each polynomial P ∈ ℤ[x₁, …, x_n] (n varying) to a finite system f(P) with integer coefficients. Then the set of K ∈ 𝔉 such that, for every P, P has a ℤ-solution ⇔ f(P) has a K-solution, is not cofinal. In particular each such f works for only finitely many fields in any exhausting tower.

*Proof.* If the set were cofinal, then P ∈ H10(ℤ) ⇔ f(P) has an F_∞-solution. For "⇒", use any good K, since solutions persist upward. For "⇐", a solution lies in a finite subextension, hence in a good K ⊇ it. This would make H10(ℤ) many-one reducible to Th∃(F_∞), which is decidable. ∎

**Contrast.** For a fixed totally real K, arXiv 2612.08971, Corollary 1.1(1)–(2), gives one quartic definition and one reduction that work simultaneously for all unital subrings of K. Theorem 2.4 shows that uniformity cannot be extended across fields.

**Remark 2.5 (parameters).** The same proofs work for formulas with parameters from a fixed finite subextension F₀ ⊂ F_∞, restricted to fields containing F₀. The decision procedure of Proposition 1.3 accepts algebraic constants from ℚ^cm unchanged. For ℚ^tr, use FHV with constants, or eliminate algebraic constants as in the law Th∃(K, a) ≤_m Th∃(K) of an earlier package.

## 3. What this does not show

- The arguments need a directed family whose union has a decidable existential theory. Imaginary quadratic fields are not directed (ℚ(i)ℚ(√−2) is not imaginary quadratic), so nothing follows for them.
- Corollary 2.3 bounds the *size* of a definition from below. It does not show that the *number of unknowns* must grow. Fixed-shape formulas with growing coefficients are not excluded.
- Nothing here decides whether any CM field lies in 𝒟, the class of fields in which ℤ is Diophantine.

## References

- M. Bhargava, A. Burungale, arXiv 2612.08971 (Theorem A; Corollaries 1.1, 1.4; Remark 4.4 for the totally real uniformity remark that Theorem 2.1 refines).
- M. Fried, D. Haran, H. Völklein, *Real Hilbertianity and the field of totally real numbers*, Contemp. Math. 174 (1994), Thm. 10.1.
- L. Moret-Bailly, *Groupes de Picard et problèmes de Skolem II*, Ann. Sci. ÉNS (1989); B. Green, F. Pop, P. Roquette, *On Rumely's local-global principle*, Jber. DMV (1995); F. Pop, *Embedding problems over large fields*, Ann. of Math. 144 (1996).
- A. Prestel, *Pseudo real closed fields*, LNM 872 (1981).
- M. Fried, M. Jarden, *Field Arithmetic* (decidability for PAC fields with a decidable algebraic part).
- M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich (DPRM).
