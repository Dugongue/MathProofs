# Recognising conjugation racks on a fixed set: proofs

**Status: written proof, not independently audited.**

## 0. The problem

A *rack* is a set X with an operation ◁ such that every ρ_y: x ↦ x◁y is a bijection and (x◁y)◁z = (x◁z)◁(y◁z). A group structure · on X *realises* the rack if x◁y = y^{-1}xy for all x, y.

**CONJ-REC.** Given a finite rack (X, ◁) by its table, decide whether some group structure on the same set X realises it.

By Hexagon 2612.00662 (Militaru), Proposition 2.8(2), a solution R(x, y) = (y, r_y(x)) of the braid equation (all l_x = id) arises from a skew left brace iff the rack x◁y := r_y(x) is realised by a group on X. Thus CONJ-REC is exactly brace recognition for solutions with all l_x = id. For a general finite solution, Remark 2.4(1) there shows that "the derived rack is realised by a group on X" is one of the conditions in the recognition criterion, Theorem 2.3. The paper notes that recognition is in NP (Remark 2.4(2)).

n = |X| throughout.

## 1. Structure of a realisation

For a rack, the rack axiom gives ρ_y ∘ ρ_x = ρ_{x◁y} ∘ ρ_y, that is,

 ρ_{x◁y} = ρ_y ∘ ρ_x ∘ ρ_y^{-1}.  (1)

Suppose ρ(X) = {ρ_y} is a subgroup of Sym(X). Let Q be this subgroup with the *opposite* product q*q' := q' ∘ q, and let Q act on X on the right by x·q := q(x). Then (1) reads

 ρ(x·ρ(y)) = ρ(y)^{-1} * ρ(x) * ρ(y).

So ρ: X → Q is equivariant for the right action of Q on itself by conjugation. For q ∈ Q, write X_q = ρ^{-1}(q) and C(q) for the centralizer of q in Q. Since C(q) fixes q under conjugation, it acts on X_q.

If a group G on X realises the rack, then ρ_{gh} = ρ_h ∘ ρ_g, so ρ: G → Q is a surjective homomorphism with kernel the centre Z(G). Every fibre X_q is a coset of Z := Z(G), and X·ρ(y) is conjugation by y.

**Lemma 1.** Let G realise the rack, Z = Z(G), and for q ∈ Q let q̃ ∈ G be any lift. For c ∈ C(q) with lift c̃, the commutator [q̃, c̃] lies in Z and depends only on (q, c). The group C(q) acts on X_q = q̃Z by translation, x ↦ x·[x, c̃], and [x, c̃] = [q̃, c̃] for all x ∈ X_q. Consequently all points of X_q have the same stabilizer

 N_q = {c ∈ C(q) : [q̃, c̃] = 1}.

*Proof.* q̃ and c̃ commute modulo Z, so [q̃, c̃] ∈ Z. Replacing q̃ by q̃z or c̃ by c̃z (z ∈ Z) does not change the commutator. Conjugation by c̃ sends x = q̃z to c̃^{-1}q̃c̃·z = x·[q̃, c̃]. ∎

**Central extensions and homology.** Let Q be finite, Z a finite abelian group with trivial Q-action, and ω a normalized 2-cocycle. Then G_ω = Z × Q with (a, q)(b, c) = (a + b + ω(q, c), qc) is a central extension. For commuting q, c, the commutator of the lifts (0, q), (0, c) is ω(q, c) − ω(c, q). In the bar complex, s_{q,c} := [q|c] − [c|q] is a 2-cycle, and ω(q, c) − ω(c, q) = ⟨ω, s_{q,c}⟩ is the Kronecker pairing of [ω] with the class of s_{q,c} in H_2(Q; ℤ). By the universal coefficient theorem, H²(Q; Z) → Hom(H_2(Q; ℤ), Z) is onto. So for every homomorphism f: H_2(Q; ℤ) → Z there is an extension G_f in which

 [q̃, c̃] = f(s_{q,c}) for all commuting q, c.  (2)

## 2. The criterion

**Theorem 2.** A finite rack (X, ◁) is realised by a group structure on X iff:

- (R1) ρ(X) is a subgroup of Sym(X);
- (R2) all fibres of ρ have the same size k;
- (R3) for every q ∈ Q, all points of X_q have the same stabilizer N_q in C(q);
- (R4) there are an abelian group Z of order k and a homomorphism f: H_2(Q; ℤ) → Z such that, for all commuting q, c ∈ Q,

  f(s_{q,c}) = 0 ⟺ c ∈ N_q.

**Lemma 3 (classification of Q-sets over Q).** Let X, X' be right Q-sets with equivariant maps ρ, ρ' to Q (with the conjugation action). Suppose that for every q both fibres have size k and C(q) acts on both with all point stabilizers equal to the same N_q. Then there is a Q-equivariant bijection Φ: X → X' with ρ'Φ = ρ.

*Proof.* N_q is normal in C(q), because the stabilizer of x·c is c^{-1}N_q c. So X_q and X'_q are both disjoint unions of k/[C(q) : N_q] copies of N_q\C(q), and there is a C(q)-isomorphism Φ_q: X_q → X'_q. Do this for one q_i in each conjugacy class. For x with ρ(x) = q_i^u, put x_0 = x·u^{-1} ∈ X_{q_i} and Φ(x) = Φ_{q_i}(x_0)·u. If also x = x_1·u', then u u'^{-1} ∈ C(q_i) and x_1 = x_0·uu'^{-1}, so Φ_{q_i}(x_1)·u' = Φ_{q_i}(x_0)·u. Hence Φ is well defined. It is clearly equivariant, bijective and over Q. ∎

*Proof of Theorem 2.* (⇒) (R1): ρ(X) is the image of the homomorphism ρ. (R2): the fibres are cosets of Z(G). (R3) is Lemma 1. (R4): G is a central extension of Q ≅ G/Z(G) by Z = Z(G), with |Z| = k. Let f be the image of its class in Hom(H_2(Q), Z). By (2) and Lemma 1, f(s_{q,c}) = [q̃, c̃] = 1 iff c ∈ N_q.

(⇐) Choose ω realising f and form G_f. Q acts on G_f on the right by conjugation through lifts, (a, x)·c := c̃^{-1}(a, x)c̃, and the projection π: G_f → Q is equivariant. Its fibres have size k. By the computation of Lemma 1, which holds in any central extension, C(q) acts on π^{-1}(q) by translation through the commutator, with all stabilizers equal to {c : f(s_{q,c}) = 0} = N_q. Lemma 3 gives Φ: X → G_f, equivariant and over Q. Transport the group structure: x ⋆ y := Φ^{-1}(Φ(x)Φ(y)). Then

 Φ(x◁y) = Φ(x·ρ(y)) = Φ(x)·ρ(y) = Φ(y)^{-1}Φ(x)Φ(y),

because Φ(y) is a lift of ρ(y). So ⋆ realises the rack. ∎

**Remark.** The realising group has centre of order exactly k. Q acts faithfully on X, so no q ≠ 1 has a central lift in G_f. Only the image of the extension class in Hom(H_2, Z) matters; the Ext(Q^{ab}, Z) part is free.

## 3. The algorithm

**Theorem 4.** CONJ-REC can be decided in deterministic time k^{t}·poly(n) ≤ n^{O(log² n)}, where t = d(H_2(Q; ℤ)) is the minimal number of generators of the Schur multiplier of Q = ρ(X), and k is the common fibre size. A realising group, if one exists, is constructed within the same time.

*Proof.*

1. Compute all ρ_y. Check (R1) by composing, and (R2) and (R3) directly. Time poly(n).
2. Compute H_2(Q; ℤ) from the normalized bar complex ℤ[Q³] → ℤ[Q²] → ℤ[Q], whose ranks are at most n³, using Smith normal forms over ℤ (Kannan–Bachem, polynomial time). This gives H_2 ≅ ⊕_{i ≤ t} ℤ/d_i with explicit cycle representatives z_i and the coordinates of every s_{q,c}.
3. For each abelian group Z of order k (at most k of them) and each homomorphism f, given by the images of the t generators (at most k^t choices), test (R4) on all commuting pairs (at most n² tests).
4. If some f passes, compute a cocycle ω with ⟨ω, z_i⟩ = f(z_i) by solving a linear system over Z. Then build G_f and Φ (Lemma 3 is constructive).

*Bound on t.* The p-primary part of H_2(Q) embeds in H_2(P) for a Sylow p-subgroup P, because the transfer followed by the map induced by inclusion is multiplication by [Q : P]. By Green's theorem, |H_2(P)| ≤ p^{a(a−1)/2} when |P| = p^a. So t ≤ max_p a_p(a_p − 1)/2 ≤ (log₂ n)²/2, and k^t ≤ n^{(log₂ n)²/2}. ∎

**Corollary 5.**

1. CONJ-REC, and therefore brace recognition for solutions with all l_x = id, is in DTIME(n^{O(log² n)}). It is therefore not NP-complete unless NP ⊆ DTIME(n^{polylog n}).
2. It is in polynomial time on instances with gcd(k, |H_2(Q)|) = 1, for instance when gcd(k, |Q|) = 1, or when every Sylow subgroup of Q is cyclic (H_2(Q) = 0). Then only f = 0 is possible, so the rack is realised iff (R1)–(R3) hold and N_q = C(q) for all q. In the coprime case the realisation is a direct product A × Q' with Q' centreless.
3. More generally it is in polynomial time whenever t·log k = O(log n).
4. For an arbitrary finite solution, the necessary condition "the derived rack is a conjugation rack on X" (Militaru's (C3); Proposition 3.10 there lists it among the necessary conditions) can be tested in time n^{O(log² n)}.

## 4. What is not claimed

- No polynomial-time algorithm in general, and no hardness. The search in step 3 can be phrased as finding a subgroup K ≤ H_2(Q) of index dividing k that contains a prescribed set and avoids another. For abstract finite abelian groups that avoidance problem is NP-hard: over F_2 it contains the critical problem for binary matroids, and 4-colourability. But the instances arising here carry all commuting pairs of Q, and I have no reduction.
- General skew-brace recognition (nontrivial l_x): the conditions (C1) "l_x is an automorphism" and (C2) "l_{x + l_x(y)} = l_x l_y" constrain the choice of the identification Φ, which has too many choices to enumerate. Its complexity remains open beyond NP.

## References

- Hexagon 2612.00662, G. Militaru, *When does a solution of the set-theoretic braid equation arise from a skew left brace?* (Theorem 2.3, Remark 2.4, Proposition 2.8(2), Proposition 3.10; read and checked for the steps used).
- J. A. Green, On the number of automorphisms of a finite group, Proc. Roy. Soc. A 237 (1956) (bound on the Schur multiplier of a p-group).
- K. S. Brown, *Cohomology of Groups*, Springer (bar resolution, universal coefficients, transfer).
- R. Kannan, A. Bachem, Polynomial algorithms for computing the Smith and Hermite normal forms of an integer matrix, SIAM J. Comput. 8 (1979).
- C. Miller, The second homology group of a group; relations among commutators, Proc. AMS 3 (1952).
