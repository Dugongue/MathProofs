# Proofs

The language is L = {+, ·, 0, 1, exp}. An exponential field F has a homomorphism exp: (F,+) → (F^×,·), and ker(F) = {x : e^x = 1}. "Standard kernel" means ker(F) = ωZ for some ω ≠ 0 transcendental over Q. B = B_exp is Zilber's pseudo-exponential field of cardinality continuum, and T_B = Th(B). Kirby–Zilber (KZ) = J. Kirby and B. Zilber, *Exponentially closed fields and the conjecture on intersections with tori*, APAL 165 (2014), arXiv 1108.1075.

## 0. The input: CIT

CIT, in the form KZ use (§2.3): for every irreducible W ⊂ G_m^n there is N such that W^atyp, the union of the atypical components of W ∩ H over all algebraic subgroups H, lies in the union of the proper algebraic subgroups of depth ≤ N. The depth of a proper subgroup is the least N such that it lies in a hypersurface ∏ y_i^{m_i} = 1 with 0 < max|m_i| ≤ N.

The announced ZilberPinkConjecture asserts Zilber–Pink in the optimal-subvariety form for every mixed Shimura datum of its Lean encoding. The torus datum (Lie lattice Qw ⊕ Q^N with [w, e_i] = 2e_i, u = 0) is a valid datum, and its special subvarieties are exactly the torsion cosets of subtori; this is checked against the Lean definitions in the earlier package AnnouncedZilberPinkForTori, Lemma 1. Independently, the catalogue entry #26–#27 gets CIT from Gu–Huang (arXiv 2410.17755).

We now derive CIT from the optimal form. Let C be an atypical component of W ∩ H, so dim C > dim W + dim H − n. Write δ(Y) = dim⟨Y⟩ − dim Y, where ⟨Y⟩ is the smallest torsion coset containing Y. Then

δ(C) ≤ dim H − dim C < n − dim W ≤ δ(W).

Choose an irreducible Y with C ⊆ Y ⊆ W, first with δ(Y) minimal and then with dim Y maximal. Then Y is optimal, and Y ≠ W because δ(Y) ≤ δ(C) < δ(W). Also

dim⟨Y⟩ = δ(Y) + dim Y < n − dim W + dim W = n,

so ⟨Y⟩ = ζT is a proper torsion coset. It lies in the proper algebraic subgroup ⟨ζ⟩T, which has the same dimension as T. There are finitely many optimal Y, so finitely many such subgroups, and their depths are bounded by some N. ∎

## 1. Proposition 1 (existential definitions)

Let F have standard kernel ωZ and let exp be onto F^×.

**Q.** If e^w = 1 and w ≠ 0, then w = mω with m ∈ Z∖{0}. If also e^{xw} = 1, then xmω ∈ ωZ, so xm ∈ Z and x ∈ Q. Conversely, for x = a/b take w = bω. The condition w ≠ 0 is expressed as ∃v (wv = 1).

**Z.** Let x = a/b in lowest terms with b ≥ 1, let e^t = 2 (t exists because exp is onto), and let y = e^{xt} ∈ Q. Then y^b = e^{bxt} = e^{at} = 2^a. A rational number y with y^b = 2^a forces b | a, so b = 1. Conversely, for x ∈ Z take y = 2^x.

**Consequences.** Relativising quantifiers to the ∃-definable set Z gives Th(Z,+,·) ≤_m Th(F). A Diophantine equation over Z becomes an existential L-sentence, so H10(Z) ≤_m ∃Th(F). B has standard kernel and its exp is onto (KZ axioms 1, 2), and so does C_exp. ∎

## 2. Lemma 2 (Π₁-verification)

(a) Fix W ⊂ G_m^n over Q̄ (computably presented) and N. Let A_N(W) be the union of the atypical components of W ∩ H over the subgroups H of depth ≤ N; it is constructible and computable. Then

"N works for W" ⇔ ∀H (algebraic subgroup): every atypical component of W ∩ H lies in A_N(W) ∪ ⋃_{depth(H')≤N} H'.

For each H, given by an integer matrix, the bracket is a sentence of the first-order theory of algebraically closed fields with constants from Q̄. That theory is decidable, and the fibre dimension theorem makes "atypical component" first-order. So "N works" is Π₁. CIT says some N works, and then every larger N works. Hence 0'' computes the least working N(W).

(b) The same argument applies to Zilber's first-order definitions of rotundity and multiplicative freeness in a parametric family (V_p) (Zilber 2005, Thm 3.2). That theorem gives a finite set F of integer matrices such that V_p is rotund ⇔ dim(M·V_p) ≥ rank M for all M ∈ F. "F works for the family" ⇔ ∀M ∀p [(∧_{M'∈F} dim(M'·V_p) ≥ rank M') → dim(M·V_p) ≥ rank M]. For each fixed M the bracket is an ACF₀ sentence, so the condition is Π₁, and 0'' finds a working F. ∎

## 3. Theorem 3

**Upper bound.** Assume CIT, which holds by §0. KZ Prop 5.2 and Thm 5.4 (stated in their introduction as Thm 1.3) give:

- ECF is axiomatised by first-order axiom schemes 1, 2a, 2b, 2c, 3 (SPOK, the Schanuel property over the kernel) and 4 (SEAC, strong exponential-algebraic closedness);
- this theory is complete;
- its unique completion is T_B.

The schemes are built as follows.

- Axioms 1, 2a and 2b form a computable set.
- 2c is the relativisation to Z(F) of Th(Z,+,·), so it is computable from 0^(ω).
- SPOK (KZ §2.5) consists of, for each family V over Q, one sentence. That sentence uses W^atyp, which CIT makes first-order through the depth bound N(W) (KZ §2.3). The sentence is computable from the family and from N.
- SEAC (KZ Lemma 5.1) consists of, for each family, one sentence. That sentence uses Zilber's first-order definitions of rotundity and multiplicative freeness, so it is computable from the family and the finite matrix sets of Lemma 2(b).

By Lemma 2, 0'' ≤_T 0^(ω) computes all these choices. So the axiom set is computably enumerable in 0^(ω). The theory is complete, so for each sentence σ, either σ or ¬σ is eventually derived. Hence T_B ≤_T 0^(ω).

**Lower bound.** By Proposition 1, Th(N,+,·) ≤_m T_B.

Therefore T_B ≡_T 0^(ω). ∎

**Remark (what was conditional).** Without CIT, KZ Thm 1.4 says ECF is not an elementary class. In that case T_B has no axiomatisation of this kind, and no upper bound on its degree is known. The announced statement is used only qualitatively here; its Ackermann bounds are not needed, because of Lemma 2.

## 4. Theorem 4 (existential theory)

**Normal form.** Introduce new variables for the arguments of nested exponentials (z = xy, then e^z, and so on), and split disjunctions. Every existential L-sentence then becomes a finite disjunction of sentences

∃x̄ [(x̄, e^{x̄}) ∈ V ∖ Z], with V, Z ⊂ G_a^n × G_m^n constructible over Q.

**Certificate.** A certificate consists of:

- an integer matrix A;
- constants q̄ ∈ Q^n;
- an irreducible W ⊂ G_a^r × G_m^r over the algebraic closure K of Q(t).

It must satisfy the following, all decidable over the computable field K:

- the map π(a, y) = (Aa + q̄t, y^A·e^{q̄t}) sends W into V;
- π(W) ⊄ Z;
- W is **rotund**: dim(M·W) ≥ rank M for every integer matrix M (this is the only clause that is not decidable).

Here e^{q_i t} stands for the root of unity e^{q_i ω} once t is specialised to ω. Since ω is transcendental, Q(ω)^alg ≅ K.

**(⇒)** Let x̄ be a witness in B. Choose a Q-basis of span_Q(x̄) modulo ker, scaled so that x̄ = Aā + q̄ω with A an integer matrix and ā Q-linearly independent over ker. Let W = Loc(ā, e^{ā} / Q(ω)^alg).

For an integer M of rank k, Mā is Q-linearly independent over ker. KZ axiom 3 (SPOK) for B gives td(Mā, e^{Mā} / Q(ker)) ≥ ldim_Q(Mā / ker) = k. Moreover dim(M·W) = td(Mā, e^{Mā} / Q(ω)^alg), and Q(ker) = Q(ω). So W is rotund. Also π(ā, e^ā) = (x̄, e^x̄) ∈ V ∖ Z, so this is a certificate.

**(⇐)** Let g vanish on π^{-1}(Z) ∩ W but not on W. Put

W'' = {(a, s, y, u) : (a, y) ∈ W, u·g(a, y) = 1} ⊂ G^{r+1}.

W'' is rotund. Take M = [M₀ | c] of rank k.

- If c = 0, then M·W'' = M₀·W has dimension ≥ k.
- If c ≠ 0, row-reduce over Q (this does not change dimensions) so that only the last row involves the s-coordinate. The first k − 1 rows give dimension ≥ k − 1 by rotundity of W. The last additive coordinate contains the free summand s, which adds 1.

Under CIT, B satisfies exponential-algebraic closedness for rotund varieties (KZ Thm 1.5). So some (a, s) has (a, s, e^a, e^s) ∈ W''. Then (a, e^a) ∈ W with g ≠ 0, and π of it gives a witness of σ.

**Complexity.** The sentence σ is true ⇔ ∃ certificate (decidable conditions ∧ a Π₁ rotundity condition). So ∃Th(B) ∈ Σ₂. By Proposition 1 it is Σ₁-hard. ∎

## 5. Corollary 5

Zilber's conjecture C_exp ≅ B makes Th(C_exp) = T_B, and Theorem 3 applies. The contrapositive is immediate. KZ (introduction) record that the conjecture is equivalent to Schanuel's conjecture plus strong exponential-algebraic closedness of C_exp, and neither is in the announcement. ∎

## 6. Remark 6

KZ §7: axiom 2c is used only through completeness. Replacing Th(Z,+,·) by the complete theory of an integral domain R with (R,+) ≡ (Z,+), together with recursive CIT bounds, would give a decidable complete theory of ELA-fields when Th(R) is decidable. The announced MixedShimuraBounds give recursive bounds on the number and degree of optimal subvarieties for the torus datum, hence recursive CIT depth bounds. This uses the lemma that an optimal Y of bounded degree lies in a coset of a subtorus of bounded degree, which we do not prove here. Lemma 2(b), however, only gives 0''-computable definitions of rotundity, not recursive ones. So the decidable variant still needs (i) a computable rotundity definition and (ii) a ring R as above. Both are OPEN here.
