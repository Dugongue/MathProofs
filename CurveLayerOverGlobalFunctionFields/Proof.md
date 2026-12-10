# Proofs

Informal, not independently audited. [recalled] marks inputs quoted from memory, not re-checked. Revised 2026-12-10: §2 Steps 2–4 rewritten (the Frobenius-orbit argument now uses the absolute Frobenius of the target, and the orbits are full, not periodic); §3 rewritten (the height inequality is now cited from sources that were opened, and the one unchecked point, computability of its constant, is named). See §8 for the list of changes.

Notation: K = F_q(B), with constant field F_q algebraically closed in K. For a finite field F' of order Q and an F'-scheme X, Φ_X denotes the absolute Q-power Frobenius of X (identity on points, f ↦ f^Q on functions). It is an F'-morphism, because it fixes F' pointwise, and it commutes with every morphism of F_p-schemes: g ∘ Φ_X = Φ_Y ∘ g for every g: X → Y.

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

**Step 1 (a constant model over a finite Galois extension).** Fix a constant curve D over a finite field F₀ with C ⊗ K̄ ≅ D ⊗ K̄; it is computable from the constant moduli point. The scheme Isom_K(C, D ⊗ K) is finite étale over K, because automorphism group schemes of smooth curves of genus ≥ 2 are finite and unramified in every characteristic (Deligne–Mumford). So it has a point over a finite Galois separable extension L/K, which is computable. Let F' (of order Q) be the constant field of L, write L = F'(B') with B' a smooth projective geometrically connected curve over F', and G = Gal(L/K). We enlarge F' (and L accordingly, by a constant field extension, which keeps L/K Galois) so that F' ⊇ F₀ and every isomorphism between D ⊗ F̄' and any of its Galois conjugates D^τ ⊗ F̄' (τ ∈ Gal(F̄'/F_q)) is defined over F'. This is a finite computation: these Isom schemes are finite.

Fix an isomorphism φ: C ⊗ L → D ⊗_{F'} L. For σ ∈ G, the σ-semilinear scheme automorphism id_C × Spec(σ) of C ⊗ L is carried by φ to a σ-semilinear scheme automorphism ρ_σ of D ⊗_{F'} L. The scheme D ⊗_{F'} L with the semilinear map ρ_σ exhibits an L-isomorphism D ⊗ L ≅ D^{σ} ⊗ L, where D^σ is the conjugate of D by σ|_{F'}. An L-isomorphism between constant curves of genus ≥ 2 is constant (Isom_{F'}(D, D^σ) is finite étale over F', so its L-points are its F'-points, by the choice of F'). Hence

ρ_σ = u_σ × Spec(σ), with u_σ an automorphism of the F_p-scheme D lying over σ|_{F'} on F'.

**Points.** D(L) = Hom_{F'}(Spec L, D) = Hom_{F'}(B', D), by the valuative criterion (D is proper). Under φ, C(L) ≅ D(L), and the Galois action on C(L) becomes the twisted action

T_σ(f) = u_σ ∘ f ∘ v_σ, where v_σ is the automorphism of the scheme B' induced by σ^{−1} (the exact convention, σ or σ^{−1}, does not matter below).

T_σ(f) is again an F'-morphism: u_σ is σ-semilinear, v_σ is σ^{−1}-semilinear. So

C(K) ≅ D(L)^G = {f ∈ Hom_{F'}(B', D) : T_σ(f) = f for all σ ∈ G}.

**Step 2 (factoring off the Frobenius of the target).** Let Ψ(f) = Φ_D ∘ f. Every non-constant F'-morphism f: B' → D factors uniquely as

f = Φ_D^m ∘ h,  m ≥ 0,  h non-constant with inseparable degree deg_i(h) < Q.

*Existence.* Let p^k = deg_i(f). Write k = m·r + j with Q = p^r and 0 ≤ j < r. Let M = F'(B'). The image f^*(F'(D)) ⊂ M is a subfield over which M has inseparable degree p^k. The separable closure of f^*(F'(D)) in M is the unique subfield over which M is purely inseparable of degree p^k, namely M^{p^k} (M is a function field of one variable over the perfect field F'). So f^*(F'(D)) ⊂ M^{p^k} ⊂ M^{Q^m}. Define h^* = (Φ^m)^{−1} ∘ f^*, the Q^m-th root. It is a field embedding F'(D) → M, and it is F'-linear because c^{1/Q^m} = c for c ∈ F'. Then f^* = Φ^m ∘ h^*, i.e. f = h ∘ Φ_{B'}^m = Φ_D^m ∘ h. Inseparable degrees multiply: deg_i(h) = p^j < Q.
*Uniqueness.* deg_i(Φ_D^m ∘ h) = Q^m·deg_i(h) with 1 ≤ deg_i(h) < Q determines m. And Φ_D ∘ h = Φ_D ∘ h' means h^*(x)^Q = h'^*(x)^Q for all x, so h = h' (Q-th powers are injective in a field of characteristic p).

**Step 3 (the finite set H).** Let H be the set of non-constant F'-morphisms h: B' → D with deg_i(h) < Q. Each h ∈ H factors as h = s ∘ Fr^j with 0 ≤ j < r, Fr^j: B' → B'^{(p^j)} the relative Frobenius over F' and s: B'^{(p^j)} → D separable and non-constant. Since g(B'^{(p^j)}) = g(B'), Riemann–Hurwitz for separable maps (valid in every characteristic) gives deg s ≤ (g(B') − 1)/(g − 1). The morphisms of bounded degree form a scheme of finite type over F' (Grothendieck's Hom scheme), with explicit equations. At a separable non-constant s the tangent space is H⁰(s^*T_D) = 0, because deg s^*T_D = deg(s)(2 − 2g) < 0. Separability (ds ≠ 0) is an open condition. So the separable locus is an open subscheme of finite type all of whose points have zero tangent space: it is finite and étale over F', and its points are computable. After a last finite enlargement of F' (and L), every element of H is defined over F'. So H is a finite computable set.

*H is stable under every T_σ:* u_σ and v_σ are scheme automorphisms, so T_σ(h) is non-constant with the same inseparable degree.

**Step 4 (the fixed-point condition does not depend on m).** For every scheme morphisms u, v, Φ_D ∘ u = u ∘ Φ_D and v commutes with Φ_{B'}. Hence

T_σ(Φ_D^m ∘ h) = u_σ ∘ Φ_D^m ∘ h ∘ v_σ = Φ_D^m ∘ T_σ(h).

By uniqueness in Step 2 and T_σ(h) ∈ H,

Φ_D^m ∘ h is G-fixed ⟺ T_σ(h) = h for all σ ∈ G.

So, with H^G the G-fixed elements of the finite set H and D(F')^G the G-fixed constant points,

C(K) ≅ D(F')^G ⊔ {Φ_D^m ∘ h : m ≥ 0, h ∈ H^G}.

Each h ∈ H^G contributes infinitely many distinct points, since deg(Φ_D^m ∘ h) = Q^m deg h increases strictly. (In terms of C: C(K) is stable under the operation induced by Ψ, which on a constant curve is composition with the Q-Frobenius.)

**Step 5 (decision with punctures).** (C ∖ Z)(K) ≠ ∅ iff H^G ≠ ∅ (an infinite family is not exhausted by the finite Z) or some point of D(F')^G lies outside φ(Z). Both are finite checks. ∎

*Comparison with the first version.* The first version factored through powers of the relative Frobenius of the source B' and asserted that the transported conjugate of h depends on n only through n mod e'. That assertion was not proved there: identifying the twists B'^{(p^n)} for n in one residue class needs a choice of isomorphism that must itself be shown to be G-compatible. Using the absolute Frobenius of the target removes the issue, and shows that the admissible orbits are full Frobenius orbits {Φ^m ∘ h : m ≥ 0}, with no congruence condition on m. The decision procedure and the conclusion "decidable unconditionally" are unchanged.

## 3. Theorem 1(b): non-isotrivial curves of genus ≥ 2

*Finiteness.* C(K) is finite for non-isotrivial C of genus ≥ 2 (Samuel 1966; see the account in Kebekus–Pereira–Smeets, arXiv 1905.02795, §3.4.2, which also attributes to Szpiro (Astérisque 86, 1981, Sect. 8, Cor. 1) the extension of Parshin's approach to arbitrary characteristic).

*Height inequality (sources opened).* Kim, *Geometric height inequalities and the Kodaira–Spencer map*, Compositio Math. 105 (1997), as stated by the author in his expository note arXiv math/0210330, Theorem 5: if X/B is not isotrivial, then for algebraic points P,

h(P) ≤ p^e (2g − 2) d(P) + O(√h(P)),

where p^e is the inseparable degree of the classifying map B → M_g and d(P) is the relative discriminant (for a K-rational point d(P) = 2g(B) − 2). Kebekus–Pereira–Smeets (1905.02795, §3.2.5) state that their Theorem 3.8 with empty boundary in positive characteristic is due to Kim (1997, Thm. 1); their hypothesis is that the Kodaira–Spencer sequence does not split on the generic fibre. The reduction from "non-isotrivial" to "non-zero Kodaira–Spencer class" is by a purely inseparable base change: X is defined over L^r for a separable L/K and a power r of p, with non-zero Kodaira–Spencer class there (Healey–Hindes, arXiv 1805.10897, proof of Theorem 3.7, citing Voloch's survey, Cortona 1994). For a K-rational point the inequality reads h ≤ A + c√h with A explicit, hence h ≤ (c/2 + √(c²/4 + A))², a bound on the degree of the section.

*Effectivity.* The decision procedure needs the implied constant c (and the base change data r, L) to be computable from the equations of C. The opened statements give the shape of the inequality but none of them asserts that the constant is effective; we could not obtain Szpiro's original Astérisque paper or Kim's Compositio paper. The constants in proofs of this type are intersection numbers on a computable model, so effectivity is expected, but it is not checked here. With a computable bound, C(K) is a finite search over sections of bounded degree.

*Literature on EH_p (second revision, 12-10).* Two opened sources say explicitly that Szpiro's characteristic-p bound is effective. (1) Voloch, *Diophantine geometry in characteristic p: a survey* (Cortona 1994), §1: Szpiro "gave an effective proof" of the Mordell conjecture over function fields of characteristic p, and in the section on heights he had "the first result" on height bounds for rational points on curves of genus ≥ 2 ("i.e. effective Mordell"), improved by Moriwaki (J. Algebraic Geom. 3, 1994) and Kim. (2) Pacheco–Pazuki, arXiv 1208.5610, §1: Szpiro (Astérisque 86, 1981) "in fact gives an explicit upper bound for the height of points in X(K)", depending on the geometry of a semi-stable fibration X → C giving a minimal model of X/K. Such a fibration exists after a finite separable extension K'/K, and K' is computable (for instance, adjoin the ℓ-torsion of the Jacobian for a prime ℓ ≥ 3, ℓ ≠ p: the Jacobian then has semistable reduction everywhere, hence so does the curve [recalled: Raynaud's criterion and Deligne–Mumford]). Its invariants (genus of C, degrees of the relative dualizing sheaf, number of singular fibres, inseparable degree of the moduli map) are computable from equations, and X(K) ⊂ X(K'). So EH_p is a theorem of Szpiro as reported by these two sources. What remains unchecked is only that we have not opened Astérisque 86 to read off the explicit formula. Buium–Voloch (Compositio 103, 1996) give an explicit bound for the *number* of points when X is not defined over K^p. By EffectiveFinitenessVersusEffectivityForDiophantineSets (`53d0eb8`), a count bound alone gives only bounded mind changes, not a decision procedure, so it does not replace the height bound. (We also saw a 2020 MIT thesis whose repository record describes an algorithm for Y(K), Y smooth and non-isotrivial, based on Szpiro's height bound; its text was behind a verification page and was not read.)

**Status of Theorem 1(b):** finiteness proved (Samuel); computability of C(K) proved modulo effectivity of the constant in the characteristic-p height inequality (named hypothesis EH_p). The first version described the dependence of Szpiro's bound on the number of singular fibres from memory; that description is withdrawn.

## 4. Theorem 1(c)

R_K ≤_tt CL_K by §1. For CL_K ≤_T R_K: genus 0 by §0, genus one by §1, genus ≥ 2 by §§2–3, with finitely many queries to R_K. Every algorithm takes (q, B) as input, so the reduction is uniform. The genus ≥ 2 non-isotrivial step uses EH_p. Without §3, the same argument gives CL_K^{≤1} ≡_T R_K, and isotrivial genus ≥ 2 is decided by §2. Without EH_p one still has CL_K ≤_T R_K ⊕ F_K^{ni}, where F_K^{ni} lists the (finite) point sets of non-isotrivial curves of genus ≥ 2, exactly as over number fields. ∎

## 5. Theorem 2

The L-function L(E/K, s) is a polynomial in q^{−s}, computable from the reduction data (Grothendieck; degree given by the Grothendieck–Ogg–Shafarevich formula). So u(E) = ord_{s=1} L(E, s) is computable. Tate showed R(E) ≤ u(E), with equality iff Sha(E)[ℓ^∞] is finite for some ℓ, iff Sha(E) is finite, iff T¹ holds for the elliptic surface (Tate; Milne 1975 for ℓ ≠ p; Kato–Trihan 2003 for the p-part) [recalled]. Algorithm: compute u, then search for u independent points. It halts exactly on the T¹ locus, and there it outputs R. The unconditional cases are:

- *Constant E = E₀ ×_{F_q} K.* BSD holds (Milne 1968 [recalled]). Directly: E(K) = Mor(B, E₀) has rank equal to rank Hom(Jac B, E₀), which Tate's isogeny theorem over finite fields computes from the Frobenius characteristic polynomials.
- *Isotrivial E.* E becomes constant over a finite Galois L/K. The kernel of Sha(E/K) → Sha(E/L) lies in H¹(Gal(L/K), E(L)), which is finite because E(L) is finitely generated and the group is finite. Sha(E/L) is finite by the constant case, so Sha(E/K) is finite.
- *Rational elliptic surfaces* (Tate is classical; ρ = b₂ = 10) and *K3 elliptic surfaces* (the Tate conjecture for K3 surfaces over finite fields, all p: Nygaard–Ogus, Maulik, Charles, Madapusi Pera, Kim–Madapusi Pera [recalled]).
- *Ulmer's curves*, for which Ulmer proves BSD (Annals 155, 2002). ∎

## 6. Corollary 3

Suppose T¹ holds for all elliptic surfaces over finite fields, and EH_p holds. Then CL_K is decidable (Theorems 1 and 2). H10(K) is undecidable (citations in README). So the undecidable instance families of H10(K) cannot consist only of curves: they need varieties of dimension ≥ 2. The unconditional part follows from §0 (genus 0), §2 (isotrivial genus ≥ 2) and §5 (the listed genus-one families). ∎

## 7. What is new

The ingredients are classical. The new parts are: the uniform equivalence CL_K ≡_T R_K over all global function fields (modulo EH_p in genus ≥ 2); the decision procedure for isotrivial curves of genus ≥ 2, based on the invariance of the twisted fixed-point condition under the absolute Frobenius of the target; and the conditional placement of the classical undecidability of H10 over global function fields in dimension ≥ 2. A structure theorem for points on isotrivial curves as Frobenius orbits is probably known in some form (work of Voloch and others on the Mordell conjecture in characteristic p). We claim the decision procedure, not the structure.

## 8. Changes in the 2026-12-10 revision

1. §2: the orbit description is now C(K) ≅ D(F')^G ⊔ {Φ^m ∘ h : m ≥ 0, h ∈ H^G}. The first version's "n ≡ a (mod E)" orbits and its periodicity argument are replaced; no descent of D to F_q is needed.
2. §3: the recalled form of Szpiro's inequality is withdrawn. The inequality is cited in Kim's form from opened sources, and its effectivity is the named hypothesis EH_p. Theorem 1(b), 1(c) for genus ≥ 2 non-isotrivial curves and Corollary 3 now carry EH_p explicitly.
