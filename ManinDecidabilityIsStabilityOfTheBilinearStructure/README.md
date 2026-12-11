# Manin decidability is stability of the bilinear structure

**Summary.** Let B: U × V → W be a bilinear map over a commutative ring R of finite type, with U and V finitely generated R-modules. The Manin 7.2 dichotomy (D. Ganz, Hexagon 2612.00484, proved) says that solving systems Σ a_ij B(u_i, v_j) = c is decidable when the image of B generates a finite group, and c.e.-complete otherwise. This package proves that the same dividing line is a classification-theoretic one. The three-sorted structure F(B) = (U, V, W; +, B) is **stable** exactly when the Manin problem is decidable. Otherwise F(B) interprets (ℕ, +, ×), so it is not stable, has the independence property, and is wild in every classical sense. The hard direction is an explicit first-order interpretation, inside F(B), of the ring of scalars P(B): pairs of adjoint endomorphisms. This ring is an infinite, finitely generated commutative ring exactly when the image is infinite. Applied to commutator pairings, the equivalence gives the following: for a finitely generated class-2 nilpotent group G, the Manin problem of its commutator map is decidable ⇔ G is virtually abelian ⇔ Th(G) is stable ⇔ Th(G) is NIP. With Ershov's theorem, these are also equivalent to Th(G) being decidable.

## The equivalence and the translation F

- **Class.** R-bilinear maps B: U × V → W, with R a commutative ring of finite type over ℤ and U, V finitely generated R-modules.
- **P(B):** the Manin problem for B is decidable (2612.00484: equivalently, ⟨B(U,V)⟩ is finite; otherwise it is c.e.-complete).
- **F(B):** the three-sorted first-order structure (U, V, W; +, 0, B). It has no ring of scalars and no constants.
- **Q:** Th(F(B)) is stable. Equivalent forms are: NIP; does not interpret (ℕ,+,×) with parameters.

**Theorem A.** For B in the class, the following are equivalent:
1. the Manin problem for B is decidable;
2. ⟨B(U,V)⟩ is finite;
3. F(B) is stable;
4. F(B) is NIP;
5. F(B) does not interpret (ℕ, +, ×) with parameters.

If ⟨B(U,V)⟩ is infinite, F(B) interprets with parameters an infinite, finitely generated commutative ring P(B), namely Myasnikov's largest ring of scalars. The interpretation is built explicitly in Proof.md.

**Not a renaming.** Decidability and stability are unrelated in general:
- ACF is stable and decidable;
- (ℤ,+,<) is decidable and unstable;
- RCF is decidable and unstable.

Theorem A also fails as soon as the finite-generation hypothesis is dropped. Multiplication ℝ × ℝ → ℝ has a decidable Manin problem (Tarski), but F(B) is the real field, which is unstable. Multiplication on ℤ_p is decidable (Ax–Kochen–Ershov) and unstable. So the equivalence is a theorem about the finitely generated world, not a tautology. The translation does real work: the interpretation of the scalar ring uses only B and finitely many generators as parameters.

## Instance table (both sides known independently)

| B | image | Manin side (source) | stability side (source) | agree |
|---|---|---|---|---|
| ℤ × ℤ → ℤ, multiplication | ℤ | undecidable (Matiyasevich 1970) | (ℤ,+,×) has IP (classical) | yes |
| F_p[t] × F_p[t] → F_p[t], multiplication | F_p[t] | undecidable (Denef 1979) | F_p[t] interprets arithmetic (R. M. Robinson 1951) | yes |
| O_K × O_K → O_K, number ring | O_K | undecidable (Koymans–Pagano; house input of 2612.00484) | O_K interprets ℤ (J. Robinson) | yes |
| ω: ℤ² × ℤ² → ℤ, symplectic (commutator map of H₃(ℤ)) | ℤ | c.e.-complete (2612.00484) | H₃(ℤ) interprets the ring ℤ (Mal'cev) | yes |
| ℤ × ℤ → ℤ/n, (a,b) ↦ ab mod n | ℤ/n | decidable (finite image, 2612.00484 Prop. 5.1) | definable in (ℤ,+), stable (Szmielew) | yes |
| F_q^a × F_q^b → F_q^c, any | finite | decidable | finite structure, stable | yes |

## New predicted case (proved)

**Theorem B.** Let G be a finitely generated nilpotent group of class ≤ 2, and let B_G: G/Z(G) × G/Z(G) → [G,G] be its commutator pairing. The following are equivalent:
1. the Manin problem for B_G is decidable;
2. [G,G] is finite;
3. G is virtually abelian;
4. Th(G) is stable;
5. Th(G) is NIP.

With Ershov's theorem (a f.g. nilpotent group has decidable theory iff it is virtually abelian), these are also equivalent to decidability of Th(G). The equivalence of 1 with 4 is the new link: the Manin dichotomy of the commutator map *is* the stability of the group. Example: H₃(ℤ) × ℤ^k is unstable, while every f.g. class-2 group with finite commutator subgroup, for instance a central product of ℤ^k with an extraspecial group, is stable.

## Results

| Statement | Status |
|---|---|
| Theorem A, (2) ⇒ (3): finite image ⇒ F(B) definable in a disjoint union of abelian groups ⇒ stable | PROVED |
| Lemma: F(B) interprets the nondegenerate full quotient B̄ (finite width) | PROVED |
| Lemma: the ring of scalars P(B̄) is interpretable in F(B), commutative, finitely generated, and infinite iff the image is infinite | PROVED |
| Theorem A, (5) ⇒ (2) via Noskov / Aschenbrenner–Khélif–Naziazeno–Scanlon (infinite f.g. commutative rings interpret ℕ) | PROVED, citing that input |
| Theorem A, (1) ⇔ (2) | 2612.00484 (proved) |
| Theorem B | PROVED (uses Theorem A, 2612.00484, and the classical fact that f.g. FC-groups are centre-by-finite) |
| Extension "decidable ⇔ stable" beyond finite generation | KILLED (ℝ, ℤ_p) |
| Extension "decidable ⇔ stable" to the commutator *equation* problem of groups | KILLED: H₃ has decidable commutator equations (programme law) but is unstable |
| Superstability in place of stability | TRUE when U, V are f.g. abelian groups; FALSE in general for the finite-image side (U = ℤ[t] gives (ℤ^(ω),+), which is not superstable) |

Status: **written proof, not independently audited.**

**Score: 4. Bizarreness: 2.** The two fields are close (logic and logic), but the notions are far apart (an algorithmic dichotomy and the order property). The value of the result is that it identifies the Manin dichotomy as the stable/unstable dividing line inside the finitely generated world.

## Open questions

1. Which ranks are possible in the finite-image case? Does superstability, ω-stability or U-rank of F(B) carry a finer Manin-type invariant, for example the complexity of the *existential* theory?
2. Noncommutative R (left/right modules as in 2612.00484 Prop. 5.1): is the interpreted scalar ring still forced to be infinite and finitely generated, and does it still interpret arithmetic?
3. Class-3 nilpotent groups: the iterated commutator maps are trilinear. Is "Manin-trilinear decidable ⇔ stable" true for f.g. nilpotent groups of class 3?
4. Is there a natural non-finitely-generated class (for instance profinite completions) on which a *different* dividing line, such as NIP versus IP, matches the Manin dichotomy?

## Credits

The Manin 7.2 dichotomy is from D. Ganz, Hexagon 2612.00484. The ring of scalars of a bilinear map is due to A. G. Myasnikov (Definable invariants of bilinear mappings, Sib. Math. J. 31, 1990), and its use for Diophantine problems to A. Garreta, A. Miasnikov and D. Ovchinnikov. Other inputs:
- G. A. Noskov (1983), and M. Aschenbrenner, A. Khélif, E. Naziazeno, T. Scanlon (The logical complexity of finitely generated commutative rings, 2020);
- W. Szmielew; W. Baur and A. Monk; M. Ziegler (stability of abelian structures);
- Yu. Ershov (decidability of f.g. nilpotent groups); A. I. Mal'cev;
- J. Robinson and R. M. Robinson; J. Denef; Y. Matiyasevich; P. Koymans and C. Pagano.

The proofs were written with AI assistance.
