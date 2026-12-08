# Prime-degree fields and the reach of rank stability: proofs

**Conventions.**
- "Announced" means the Lean statements of L. Alpöge and coauthor (December 2026), released without proofs.
- "BB" means: assuming the Diophantine definition of Z in Q of Bhargava–Burungale (arXiv 2611.16130), together with the
  Pheidas predicate of Pasten–Vidaux (PV, arXiv 2611.24748, Theorem 3.1).
- abc_K is abc over K in Vojta's form. It is supplied by `AbcInequalityFields.Statement`, first conjunct
  `SharpInequalityAllDegrees`. That conjunct reads: for all d, n and every number field F of degree d,
  h(x) ≤ (1 + 1/(n+1))·(logRad(x) + log|disc F|/d) + C(d, n), with x ∈ F, x ≠ 0, 1.
  See HilbertTenthQuadraticFieldsUnderAnnouncedAbc, Lemma 0.1. Only its ineffective content is used.
- Fixed notation:
  - K is a number field;
  - M is a finite Galois extension of Q containing K, with G = Gal(M/Q) and H = Gal(M/K);
  - Ω = Hom(K, M) ≅ H\G, the set of embeddings, on which G acts by composition;
  - for a subfield k ⊆ K, write Ω_k = Hom(k, M), and π : Ω → Ω_k for restriction. The fibres of π have size [K:k].

**Black box (Theorem 3.1 of the repository package MultiquadraticFieldsHilbertTenthUnderAnnouncedAbc).** Assume abc_K and
BB. Suppose K has subfields k_1, …, k_r with ⋂ k_i = Q, and abelian varieties A_i over Q of the form Res_{F_i/Q} E_i
(E_i an elliptic curve over a number field F_i) with

    rank A_i(Q) > 0   and   rank A_i(k_i) = rank A_i(K).

Then Z is Diophantine in K and H10(K) is 1-complete. The case r = 1, k_1 = Q, F_1 = Q is PV Theorem 1.1.

**Descent (standard).** If Z is Diophantine in a finite extension K′ of K, then Z is Diophantine in K. Proof: write
elements of K′ in coordinates over a K-basis containing 1, and translate each equation over K′ into a system over K. An
element x of K corresponds to the coordinate vector (x, 0, …, 0).

**Rank inputs.**
- (Z) Zywina (arXiv 2505.16960): for every quadratic extension L/F of number fields there is E over F with
  rank E(F) = rank E(L) = 1. Unconditional.
- (MR) Mazur–Rubin (Invent. Math. 181, 2010): for every cyclic extension L/F of prime degree there is E over F with
  rank E(F) = rank E(L) = 1, assuming their hypothesis on the 2-primary parts of Shafarevich–Tate groups of elliptic
  curves over F. Cited, not re-read.

## 1. The permutation module

**Lemma 1.** Let σ ∈ G have prime order p, Q = ⟨σ⟩, F = M^Q. Let E over F satisfy rank E(F) = rank E(M) = 1, and let
A = Res_{F/Q} E. Then:
- A(M) ⊗ Q ≅ Q[G/Q] as G-modules;
- for every field L ⊆ M, rank A(L) is the number of Q-orbits on Hom(L, M);
- in particular rank A(Q) = 1.

*Proof.*
1. A(M) = E(F ⊗_Q M). Since M is Galois and contains F, F ⊗_Q M ≅ ∏_{G/Q} M, with one factor for each embedding of F.
   G permutes the factors.
2. Hence A(M) ⊗ Q ≅ Ind_Q^G (E(M) ⊗ Q), where Q acts on E(M) through Galois.
3. E(M) ⊗ Q has dimension 1, and its Q-invariants E(F) ⊗ Q also have dimension 1. So it is the trivial character, and
   Ind_Q^G 1 = Q[G/Q].
4. For L = M^X we have A(L) = A(M)^X. Taking invariants of a finite group commutes with ⊗Q, so
   rank A(L) = dim Q[G/Q]^X = #(X\G/Q).
5. #(X\G/Q) is the number of Q-orbits on X\G = Hom(L, M). ∎

## 2. The prime-step criterion

**Proposition 2.** In the situation of Lemma 1, let k ⊊ K ⊆ M. Then rank A(k) = rank A(K) if and only if all of the
following hold:
- [K:k] = p;
- σ fixes every embedding of k (equivalently, σ is the identity on the Galois closure of k);
- σ fixes no embedding of K.

In that case the Q-orbits on Ω are exactly the fibres of π.

*Proof.*
1. π : Ω → Ω_k is surjective and Q-equivariant, with fibres of size m = [K:k] ≥ 2. So #(Q-orbits on Ω) ≥
   #(Q-orbits on Ω_k), with equality iff the preimage of every Q-orbit on Ω_k is a single Q-orbit.
2. A Q-orbit on Ω_k of size p has a preimage of size pm. That preimage cannot be one orbit, since orbits have size ≤ p and
   pm > p.
3. So equality forces every embedding of k to be Q-fixed. Then each fibre (size m) must be a single Q-orbit, so m = p and σ
   acts on each fibre as a p-cycle. In particular σ fixes no embedding of K.
4. The converse is immediate from the same count. ∎

**Definition.** A subfield k ⊊ K is a *prime step* of K if there are a Galois M ⊇ K and σ ∈ Gal(M/Q) of prime order p
satisfying the three conditions of Proposition 2.

Enlarging M changes nothing. Take σ′ ∈ Gal(M′/Q) of prime order p restricting to σ: there is one, since a p-power of a
lift of σ has order p and restricts to σ. Then σ′ satisfies the same conditions. Conversely, a σ′ that acts nontrivially
on the fibres of K restricts to an element of order p. So M may be taken to be the Galois closure of K.

**Theorem 3 (CONDITIONAL on abc_K via AbcInequalityFields.lean at d = [K:Q], on BB, and on (MR) over the fields
M^⟨σ_i⟩; (Z) suffices for the steps with p_i = 2).** Suppose K has prime steps k_1, …, k_r (witnesses σ_i of prime orders
p_i) with ⋂ k_i = Q. Then Z is Diophantine in K and H10(K) is 1-complete. The same holds for every subfield of such a K.

*Proof.*
1. For each i, (MR) or (Z), applied to the cyclic degree-p_i extension M/M^⟨σ_i⟩, gives E_i.
2. Lemma 1 gives A_i = Res_{M^⟨σ_i⟩/Q} E_i with rank A_i(Q) = 1.
3. Proposition 2 gives rank A_i(k_i) = rank A_i(K).
4. Apply the black box. For subfields, use the descent remark. ∎

**Corollary 4 (prime degree; CONDITIONAL, same).** Every number field K of prime degree p has Z Diophantine and H10(K)
1-complete.

*Proof.*
1. Take k = Q, so Ω_k is a point. G acts transitively on the p points of Ω, so p divides |G|, and G has an element σ of
   order p. As a permutation of p points of order p, σ is a p-cycle and fixes no point.
2. Proposition 2 holds with [K:Q] = p. The auxiliary field is F = M^⟨σ⟩, and F ⊗_Q K ≅ M is a field.
3. Apply Theorem 3. ∎

Examples:
- Cyclic cubic: F = Q. This is the multiquadratic package's Corollary 5.3.
- Non-Galois cubic with discriminant D: F = Q(√D), and M/F is cyclic cubic.
- Degree-p fields with group S_p: F has degree (p − 1)! and M/F is cyclic of degree p.

**Corollary 5 (composita; CONDITIONAL, same).** Let K_1, …, K_s be fields of prime degrees whose Galois closures M_j are
linearly disjoint, and let K = K_1 ⋯ K_s. Then Z is Diophantine in K.

*Proof.*
1. G = ∏ G_j and Ω = ∏ Ω_j.
2. k_i := ∏_{j≠i} K_j is a prime step. The witness σ_i is a p_i-cycle in G_i, placed in the i-th coordinate: it fixes
   every embedding of k_i and is fixed-point-free on Ω.
3. ⋂ k_i = Q, because the groups G_i × ∏_{j≠i} H_j generate G. ∎

For example, K = Q(∛2, √−q) with q ≠ 3 has two prime steps:
- Q(∛2), with σ the central involution, so (Z) suffices for this step;
- Q(√−q), with σ a 3-cycle, which needs (MR) over Q(√−3, √−q).

## 3. Quadratic steps: exactly the multiquadratic fields

**Theorem 6 (PROVED).** If K has prime steps k_1, …, k_r, all with p_i = 2 and ⋂ k_i = Q, then K is multiquadratic. Hence
the fields reached by Theorem 3 using (Z) alone, including subfields of such fields, are exactly the multiquadratic
fields.

*Proof.*
1. Take M to be the Galois closure of K. Then G acts faithfully on Ω, and H is core-free.
2. Let σ witness a quadratic step k. For g ∈ G, σ^g = gσg⁻¹ is also the identity on the Galois closure of k, because that
   closure is Galois. It is fixed-point-free on Ω and preserves the fibres of π, which have size 2. So σ^g swaps each fibre,
   exactly as σ does.
3. By faithfulness σ^g = σ, so σ is central.
4. The block stabiliser H_i for k_i is H⟨σ_i⟩. ⋂ k_i = Q means G = ⟨H, σ_1, …, σ_r⟩. Since the σ_i are central, H is
   normal in G. Being core-free, H = 1.
5. So G = ⟨σ_i⟩ is generated by central involutions, which makes it elementary abelian of exponent 2, and K = M is
   multiquadratic.
6. Subfields of multiquadratic fields are multiquadratic. Conversely, every multiquadratic field is reached (multiquadratic
   package, Theorem 4.2). ∎

For odd p the argument fails, as it must: in S_3, a transposition conjugates a 3-cycle to its inverse, which acts
differently on Ω.

## 4. Obstructions to reach, even through extensions

**Lemma 7 (orbit form).** Let H ≤ H′ ≤ G, Q ≤ G of prime order, and let A be as in Lemma 1. Then
rank A(M^{H′}) = rank A(M^H) iff H′ ⊆ H·Q^g for every g ∈ G.

*Proof.* The surjection H\G/Q → H′\G/Q is a bijection iff H′gQ = HgQ for all g, that is iff H′ ⊆ H·gQg⁻¹ for all g. ∎

**Theorem 8 (Galois-subfield obstruction; PROVED).** Suppose K′ ⊇ K satisfies the hypothesis of Theorem 3. Then every
subfield L ⊆ K that is Galois over Q has Gal(L/Q) abelian of squarefree exponent.

*Proof.*
1. Let ρ : G′ → Γ = Gal(L/Q). Then ρ(H′) = 1, since L ⊆ K ⊆ K′.
2. By Lemma 7, H′_i ⊆ H′Q_i^g for all g. Hence ρ(H′_i) ⊆ ⋂_γ ρ(Q_i)^γ, the core of ρ(Q_i) in Γ. That core is a normal
   subgroup of order 1 or p_i.
3. The H′_i generate G′, so Γ is generated by normal subgroups of prime order.
4. Two distinct such subgroups A, B satisfy [A, B] ⊆ A ∩ B = 1. So Γ is abelian of squarefree exponent. ∎

Consequences:
- Cyclic ℓ^n fields (n ≥ 2) and Galois S_3-sextics are not reached.
- No field containing one of them is reached.
- For Galois K, the reach is exactly "abelian of squarefree exponent": sufficiency is Theorem 3 with H = 1 and normal
  subgroups of prime order.

**Proposition 9 (necessary condition (N); PROVED).** Suppose K′ ⊇ K satisfies the hypothesis of Theorem 3, and let
π : G′ → G. Put X_i = π(H′_i) and R_i = π(Q_i). Then:
- ⟨H, X_1, …, X_r⟩ = G;
- X_i ⊆ S(R_i) := { x ∈ G : ω_0·x ∈ I(R_i) }, where ω_0 = H ∈ Ω and I(R) = ⋂_{g} ω_0·R^g is the intersection of the
  orbits through ω_0 of all conjugates of R.

*Proof.*
1. π(H′) ⊆ H. Lemma 7 then gives X_i ⊆ H·R_i^g for every g ∈ G.
2. H·R^g is the set of x with ω_0x ∈ ω_0R^g.
3. Since π maps the generating family onto G, ⟨H, X_i⟩ = G. ∎

If some conjugate of R fixes ω_0 (in particular if R = 1), then I(R) = {ω_0} and S(R) = H.

**Corollary 10 (PROVED).** None of the following fields is a subfield of a field satisfying Theorem 3:
- quartic fields with group C_4, D_4, A_4 or S_4;
- S_n- and A_n-fields of composite degree n ≥ 4.

*Proof.* In each case we show I(R) = {ω_0} for every prime-order R, or that the S(R) generate only a proper block
stabiliser. Then (N) fails.

1. *C_4.* By Theorem 8.
2. *S_4, A_4.* Here ω_0 = 4 and H fixes 4.
   - R of order 3: some conjugate fixes 4.
   - R = ⟨(12)(34)⟩: the conjugates' orbits through 4 are {4,1}, {4,2}, {4,3}, with intersection {4}.
   - R a transposition (S_4 only): some conjugate fixes 4.
3. *D_4,* acting on the vertices 1, 2, 3, 4 of a square, with ω_0 = 1.
   - Reflections through vertices fix points.
   - The edge reflections (12)(34) and (14)(23) are conjugate, with orbits {1,2} and {1,4}.
   - Only R = ⟨(13)(24)⟩ (central) gives I = {1,3}. Then S(R) is the stabiliser of the block {1,3}, which is proper, so
     ⟨H, S(R)⟩ ≠ G.
   - In field terms: the quadratic subfield is a prime step of K, but it is the only one.
4. *S_n, A_n with n composite.*
   - If R is not semiregular, some conjugate fixes ω_0.
   - If R is semiregular, it is a product of n/p ≥ 2 disjoint p-cycles. Conjugating by a permutation fixing ω_0 moves the
     p-cycle through ω_0 to a p-set meeting the old one only in ω_0, which is possible since n ≥ 2p.
   - For A_n, if the conjugating permutation is odd, compose it with a transposition of two points lying in one cycle of
     the new element. This keeps the orbits and makes the permutation even.
   - Hence I(R) = {ω_0}. ∎

So among quartic fields only the biquadratic ones are reached. S_n- and A_n-fields are reached exactly in prime degree.

## 5. What remains, and the comparison with rings of integers

1. **Exact remaining input.** Consider a field of Theorem 8 or Corollary 10, for example a cyclic quartic K. Any
   application of the black box needs one W-type A over Q with 0 < rank A(Q) = rank A(K): for a Galois field with cyclic
   group, some k_i must be Q. Write A = Res_{F/Q}E. Then A(K) = E(F ⊗ K), and each factor field of F ⊗ K contains F. So
   rank A(K) ≥ (number of factors)·rank E(F), and F ⊗ K must be a field, that is F ∩ K = Q. The input is therefore: E over
   some F with F ∩ K = Q and 0 < rank E(F) = rank E(FK), where FK/F is cyclic of degree ℓ^n. This is a prescribed
   Diophantine-stability statement of non-prime degree (OPEN).
2. **Rings of integers.** For O_K, Diophantine subrings can be intersected without any Galois-fixedness condition, and
   Sylow subgroups give chains of cyclic prime-degree steps (Shlapentokh; Mazur–Rubin). That is why (MR) gives every O_K.
   The field method needs Lemma 1.1 of the multiquadratic package, whose witnesses must lie in the subfield k_i. This is
   precisely what Proposition 2 encodes. The Galois S_3-sextic is the smallest field on which the two reaches differ.
3. **Gap between (N) and Theorem 3.** OPEN in general. In every case computed above, (N) and the prime-step hypothesis
   agree.

## 6. Self-check

- **Quantifiers.** For each fixed K the definition depends on K: the curves E_i and the finite exceptional sets. No
  uniformity in K is claimed.
- **Where each hypothesis lives.** abc is needed over K, through Lemma 1.1 of the black box. (MR) is needed over the
  auxiliary fields M^⟨σ_i⟩, which in general are not subfields of K and can have large degree. BB is needed over Q.
- **W-type.** A_i = Res_{F_i/Q} E_i is exactly the form required by the norm-approximation Lemma 2.1 of the multiquadratic
  package, with rank A_i(Q) = rank E_i(F_i) = 1.
- **Limits of the negative results.** Results 5–7 are statements about this method with prime-degree inputs. They do not
  say Z fails to be Diophantine in those fields.
- **Field versus ring.** Northcott is used only inside the black box, in the number field K.
- **Weakest step.** Inside the package: Lemma 1, the identification A(M) ⊗ Q ≅ Ind_Q^G(E(M) ⊗ Q), standard and checked
  once. Outside it: the Mazur–Rubin statement (cited, not re-read), BB, and PV Lemma 2.2.
