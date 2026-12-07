# Clocks faster than cubic, and what bounded time cannot read

> **Note added later.** T5 is sharpened in [StrongClocks](StrongClocks.md), Theorem L-C: there no element of the free group outside the accepted language connects, the lower bound is elementary, and the preprint of Chornomaz–Wagner (arXiv:2304.07603, unrefereed) is used for the positivity check only. T2 has a counterpart for symmetric group machines with no sparsity hypothesis in [BlindRegisters](BlindRegisters.md) (Lemma H-B, Theorem H-C2). The remark recorded as candidate C12 (blind symmetric group machines compute cosets) is known for one-sided machines: Ganardi–Majumdar–Zetzsche, LICS 2022. The "route suggested" for a linear clock is made exact in StrongClocks: a strong clock is equivalent to a positive-cone generator of the same cost.

## Summary

1. Faster clocks, partial: Chornomaz–Wagner's quasilinear S-machines DO give a per-input two-sided bound. For each ε > 0 and NTM M there is an S-machine with c_1(T_M(u)+|u|) − c_0 ≤ d_S ≤ c_2(T_M(u)+|u|)^{1+ε}, and d_S = ∞ off L(M). Via TimeFaithfulMachines Thm A this is least chain length on one smooth hypersurface H_{M,ε} (T5; PROVED MODULO CW 2304.07603 and SBR Lemma 3.1). On the bilinear map it follows through Theorem M-A of MachinesInBilinearMaps. Linear or polylog overhead: OPEN.
2. Read limits, structural: in both gadgets, and for every encoding, the set of configurations that reach a closed target within k moves is closed. Every unbounded memory with two push moves has the same closure for "top = a" and "top = b". So no bounded-time procedure reads a symbol exactly, and a push family acts as a group on the span of the genuine configurations (T1; PROVED). This generalises TimeFaithfulMachines Lemma 2 from S-machine encodings to arbitrary encodings, arbitrary linear maps and arbitrary k.
3. Read limits, quantitative: an isolated exact test of the top symbol of a stack of height h, with a target of boundedly many components, needs Ω(h) moves. This is unconditional for P^1-encoded stacks and conditional on a sparsity hypothesis otherwise (T2; PROVED). Positivity (the one-sided Dyck condition) is never closed in any linear representation (T4; PROVED). These explain the SBR per-step cost of Θ(S) per read. They do not bound amortised bulk verification (CW), so no superlinear lower bound follows (OPEN).
4. The idea of exact window factors with only the shift-in guessed is DEAD with an explicit counterexample (T3): the window machine realises exactly the free-group-tape semantics. Integer/division stacks, isogeny moves, one-way linear pushes, joint guards, op-logs and time stamps: all DEAD (see the table of candidates).
5. Hierarchy on ONE fixed tensor (T6; PROVED MODULO T5, Žák's NTIME hierarchy and linear-overhead universal NTMs): CONN_f = {u : d(o,v_u) ≤ f(|u|)} lies in NTIME(O(f+n)), and CONN_{n^b} ∉ NTIME(n^a) whenever b > (1+ε)a. Already from Thm B of TimeFaithfulMachines, b > 3a suffices. A linear clock would make it tight (b > a).

---

## 0. Setting

Two vertex spaces.

- **Linear gadget.** X = P(V)(Ω) for a Q-vector space V and a field Ω ⊇ Q. A *move* is μ = (S, g): S ≤ V a subspace and g ∈ Hom(V,V) injective on S. The edges are [x] — [gx] for [x] ∈ P(S). The move is treated as a partial map P(S) → P(gS), an isomorphism of closed sets. The inverse move (gS, (g|_S)^{-1}) is again a move. By Theorem M-A of MachinesInBilinearMaps, the rook graph of a fixed bilinear map realises such a graph distance-exactly.
- **Abelian gadget.** X = A(Ω), A = E^a (TimeFaithfulMachines §0). A move is μ = (D, φ): D ⊂ A closed and φ an automorphism of the Q-variety A (a GL_a(Z) map composed with a translation by a Q-point), restricted to D. By TimeFaithfulMachines Lemma 1 any closed symmetric correspondence is realised distance-exactly by lines on a smooth hypersurface. On Q-points the guards are finite unions of cosets of pure sublattices (TimeFaithfulMachines Lemma 2). Multivalued (isogeny-type) correspondences are covered only where stated.

In both cases X carries the Zariski topology, which is Noetherian. Each move is a homeomorphism between closed subsets. A finite symmetric set 𝓜 of m moves defines the graph. A *path* follows moves of 𝓜.

The TM side (CW §4, l.4402–4494; SBR Lemma 3.1). By CW Lemma `lem-TM-def` every NTM M has an equivalent symmetric M′ with linear time and space, empty accept configuration, and every command of the form "pop/push one letter at the right end of one tape" or "check that one tape is empty". So every tape is a stack, and the only non-exact operation needed is **pop a**, i.e. the guard "top letter = a". Everything below is about that one operation.

---

## 1. Result T1: bounded-time tests are closed; no bounded-time exact read

**Theorem T1.** Let X and 𝓜 be as in §0 (either gadget).

(a) For every closed Z ⊆ X and every k ≥ 0 the set R_k(Z) of points from which some path of at most k moves ends in Z is closed. This also holds if moves are replaced by arbitrary closed correspondences Γ ⊆ X × X when Ω is algebraically closed, which covers isogeny-type multivalued moves there. (Over a general Ω the set of rational points with a rational successor need not be closed.)

(b) Let ψ be a composite of moves (a partial map along a fixed move sequence). Let C ⊆ X lie in the domain D_ψ of ψ with ψ(C) ⊆ C. Then ψ(cl C) = cl C = cl ψ(C).

(c) Let ψ_a, ψ_b be two such composites, both preserving C (two "pushes"). Then cl ψ_a(C) = cl ψ_b(C) = cl C. Hence, for every closed Z and every k: if every point of ψ_b(C) reaches Z within k moves, then every point of C, in particular every point of ψ_a(C), reaches Z within k moves. Moreover the inverse ψ_a^{-1} is defined at every point of ψ_b(C).

(d) Linear gadget, single-move pushes ψ = (S, g). Let W = span(C). Then W ⊆ S and gW = W. So on P(W) every push is a projective linear automorphism, and the push dynamics on the genuine closure is the action of the subgroup of GL(W) that they generate.

*Proof.*

(a) Fix a move sequence μ_1, …, μ_j with j ≤ k, μ_i = (D_i, φ_i). Write Φ_i = φ_i ∘ ⋯ ∘ φ_1. The set where the sequence is applicable and ends in Z is

  D_1 ∩ Φ_1^{-1}(D_2) ∩ ⋯ ∩ Φ_{j−1}^{-1}(D_j) ∩ Φ_j^{-1}(Z).

Each Φ_i is continuous on its closed domain, so this set is closed. R_k(Z) is the finite union over the at most Σ_{j≤k} m^j sequences.

For a closed correspondence Γ, the set of points with a Γ-successor in a closed Y is pr_1(Γ ∩ (X × Y)). This set is closed because X is proper (P(V), or the abelian variety A), so pr_1 is a closed map. Induct on j.

(b) cl C ⊆ D_ψ because D_ψ is closed. ψ is a homeomorphism from D_ψ onto a closed image, so ψ(cl C) is closed. By continuity ψ(cl C) ⊆ cl ψ(C). Since ψ(cl C) is closed and contains ψ(C), the two sets are equal, and both lie in cl C because ψ(C) ⊆ C.

The closed sets cl C ⊇ ψ(cl C) ⊇ ψ^2(cl C) ⊇ ⋯ form a descending chain, which stabilises: ψ^n(cl C) = ψ^{n+1}(cl C). ψ^n is injective on cl C (all iterates stay inside cl C ⊆ D_ψ), so cl C = ψ(cl C).

(c) The first claim is (b) twice. By (a), R_k(Z) is closed. If it contains ψ_b(C), it contains cl ψ_b(C) = cl C. For the last claim: the domain of ψ_a^{-1} is the closed set ψ_a(D_{ψ_a}), which contains ψ_a(cl C) = cl C ⊇ ψ_b(C).

(d) C ⊆ S and S is a subspace, so W ⊆ S. Also gC ⊆ C, so gW ⊆ W. Since g is injective on S ⊇ W, gW = W by dimension. ∎

Status: **PROVED.**

*Readings.*

- A **stack**: C is the set of genuine encodings, ψ_a = push a, ψ_b = push b. No closed guard, and no bounded-time procedure, distinguishes "top = a" from "top = b". The guessed pop ψ_a^{-1} is always applicable to genuine configurations with a different top. This holds for every encoding: free group, integers, lattices, tensors, P^1, anything.
- A **counter**: C = {n ≥ 0}, ψ = increment. cl{n ≥ 1} = cl{n ≥ 0} ∋ [0], so "n ≠ 0" fails in every encoding and in bounded time. This strengthens candidate C03 of TimeFaithfulMachines from closed guards on E^a to bounded-time tests in every encoding of either gadget.
- (d) kills "one-way" pushes made of non-invertible linear maps (C07). On the genuine closure, all storage is group storage.

## 2. Result T2: an isolated exact read costs Ω(height)

Let a stack over an alphabet with at least two letters a, b be encoded in one tensor factor P(W_0) of the linear gadget. Let C_h be the set of encodings of stack words of length ≤ h, and let A_h ⊂ C_h (resp. B_h) be those with top letter a (resp. b). All other tensor factors are fixed to arbitrary values (a *slice*).

An **exact test of the top symbol at height h within k moves** is a closed target Z (a finite union of subspaces) such that:
- every configuration of the slice whose stack lies in B_h reaches Z within k moves;
- no configuration whose stack lies in A_h does.

**Sparsity hypothesis (Sp_h, p).** Every projective subspace L ⊆ P(W_0) with L ∩ A_h = ∅ satisfies |L ∩ B_h| ≤ p.

**Theorem T2.** Let the guards of the m moves be unions of at most r subspaces each. Under (Sp_h, p), every exact test at height h within k moves satisfies

  (2rm + 1)^k · z · p ≥ |B_h|,  hence  k ≥ log(|B_h|/(zp)) / log(2rm+1),

where z is the number of subspaces in the target Z.

For a binary alphabet, |B_h| = 2^h − 1. For an injective encoding in P^1 (dim W_0 = 2), (Sp_h, 1) holds for h ≥ 1, so k ≥ (h log 2 − 1 − log z)/log(2rm+1). This is Ω(h) when z is bounded independently of h, as it is for the fixed target of a fixed machine. Some bound on z is needed: the target Z = B_h is itself a test with k = 0.

*Proof.* Fix a move sequence. Each move is linear on its guard component, and the slice embedding x ↦ e ⊗ x ⊗ y is linear in x. So the set of x on which the sequence (with chosen guard components) applies and ends in a fixed component of Z is the trace of a linear subspace: a projective subspace L ⊆ P(W_0).

There are at most (2rm+1)^k · z such choices. The union of these subspaces contains B_h, and none of them meets A_h. By (Sp_h, p) each contains ≤ p points of B_h.

In P^1 the proper subspaces are points. P^1 itself is excluded because it contains A_h ≠ ∅. So p = 1. ∎

Status: **PROVED.**

Injective P^1 encodings exist for both the free monoid and free groups:
- Stern–Brocot: L = [[1,0],[1,1]] and R = [[1,1],[0,1]] acting on [1:1]. This is a bijection from {L,R}* onto the positive rationals.
- A purely hyperbolic free subgroup of SL_2(Z) acting on a rational point. Hyperbolic elements fix only quadratic irrationals, so the orbit map is injective.

The abelian gadget gives the same statement with "subspace" replaced by "coset of a pure sublattice" (Lemma 2). Sparsity for TimeFaithfulMachines' SL_2-entry encodings (how many words of length ≤ h have ρ(w) on a fixed proper affine subspace of M_2) is OPEN (§7, Q3).

*What T2 explains and what it does not.* A simulation that reads each symbol by an isolated test pays Ω(S) per simulated step, so Ω(T·S) in total. The SBR S-machine pays Θ(S^2) per step (TimeFaithfulMachines remark), so T2 accounts for part of that cost. CW avoid isolated tests: their reads are guessed and verified in bulk. T2 says nothing about bulk verification, so it gives **no** superlinear lower bound for all simulations.

## 3. Result T3: the window idea realises free-group semantics

*Window machine.* Let M′ be a symmetric stack machine (CW lem-TM-def form). The **window simulation** W(M′) has configurations (q, τ, R):
- q is the state;
- τ ∈ Γ ∪ {⊥} is the exact top symbol, kept in a finite tensor factor and read by linear guards;
- R is the rest of the stack, encoded by a faithful representation of the free group F(Γ). The free group is needed for injectivity.

The moves are:
- push s: (q, τ, R) ↦ (q′, s, R·x_τ), with x_⊥ := 1, guarded on q;
- pop a: guarded on (q, τ = a); it maps to (q′, τ′, R·x_{τ′}^{-1}) for a guessed τ′, one move per τ′. The choice τ′ = ⊥ is guarded on R = 1.

By T1(c), no bounded-time addition can check τ′. The undirected graph of W(M′) is, by construction, the configuration graph of M′ run on the *free-group stack*: the stack is the reduced word R·τ, and a pop of a when the true letter below τ is c ≠ τ′ leaves the junk x_c x_{τ′}^{-1}.

**Theorem T3.** There is a symmetric one-stack machine M′ with L(M′) = ∅ whose window simulation connects the input configuration of u = ab to the accept configuration (f, ⊥, 1).

*Proof.* States s0, …, s5, f. Edges, each with its inverse added:
- s0 —pop b→ s1 —pop c→ s2 —push c→ s3 —push b→ s4 —pop b→ s5 —pop a→ f.

The input stack is the word u, top at the right.

*Real semantics.* From u, pop b needs u = u_1 b, and pop c needs u_1 = u_2 c. Then push c, push b, pop b give u_2 c with top c. Pop a then fails. Inverse edges only retrace, and s0 has no other edge, so L(M′) = ∅.

*Window semantics with u = ab.* Start at (s0, b, x_a).
- pop b, guessing τ′ = c (the true letter is a): (s1, c, x_a x_c^{-1}).
- pop c, guessing τ′ = z: (s2, z, x_a x_c^{-1} x_z^{-1}).
- push c: (s3, c, x_a x_c^{-1}).
- push b: (s4, b, x_a).
- pop b, guessing a: (s5, a, 1).
- pop a, guessing ⊥ (guard R = 1 holds): (f, ⊥, 1). ∎

Status: **PROVED.**

The window factor does read the head symbol exactly. But the shift-in guess c survives because pushing the window back stores the *guessed* symbol, which cancels the junk exactly. This is candidate C06 of TimeFaithfulMachines in a stronger form: the trouble is not in the encoding of the far tape but in the semantics forced by T1.

## 4. Result T4: positivity is never closed

Let D_1 ⊆ {x, x̄}* be the one-sided Dyck language: push x, pop x̄, never popping below zero, ending at zero.

**Theorem T4.** For every monoid homomorphism ρ: {x, x̄}* → GL_d(Ω), the Zariski closure G of ρ(D_1) in GL_d contains ρ(x̄ x). The same holds for several bracket pairs (x_i, x̄_i), and with "closed" replaced by "union of cosets of pure sublattices" on the integral points of an abelian encoding.

*Proof.*

*G is a group.* D_1 is a submonoid, so I ∈ G. For a ∈ ρ(D_1), aG = cl(aρ(D_1)) ⊆ G. Hence ρ(D_1)·G ⊆ G, and taking closures, G·G ⊆ G. A closed submonoid of an algebraic group is a subgroup: for g ∈ G the chain G ⊇ gG ⊇ g^2G ⊇ ⋯ stabilises, so gG = G and g^{-1} ∈ G.

*ρ(x) normalises G.* The map w ↦ x w x̄ preserves D_1, so ρ(x)Gρ(x̄) ⊆ G. Equality follows by the Noetherian chain argument, since the map is injective.

*Conclusion.* c := ρ(x)ρ(x̄) = ρ(xx̄) ∈ G. Then ρ(x)Gρ(x)^{-1} = ρ(x)Gρ(x̄)c^{-1} = Gc^{-1} = G. So

  ρ(x̄x) = ρ(x)^{-1} c ρ(x) ∈ G,

while x̄x ∉ D_1.

The several-pair case is the same argument for each pair. For the abelian gadget, a finite union of rational affine subspaces of M_d is Zariski closed, so it contains G. ∎

Status: **PROVED.**

With T1(a): no bounded-time procedure accepts every encoded one-sided-Dyck log and rejects x̄x. This kills bulk certification of an operation log by any O(1) test (C09). Joint guards such as "u_j = u_i^T" (σ(y) := ρ(y)^T gives σ(w) = ρ(w^R)^T, so this checks u_j = u_i^R), "u_j = u_i" and "u_j = adj(u_i) = u_i^{-1}" are genuine new O(1) primitives beyond S-machines. By T4 they cannot certify positivity (C08).

## 5. Result T5: Chornomaz–Wagner per input

Notation: T_M(u) is the least length of an accepting computation of M on u, and ∞ off L(M).

**Theorem T5.** For every multi-tape NTM M and every ε > 0 there are an S-machine 𝒮 = 𝒮_{M,ε} (in SBR's sense, via CW Thm `th-MG`), an input encoding u ↦ I(u) computable in linear time, and constants c_0, c_1, c_2 > 0 such that for every word u:

  c_1(T_M(u)+|u|) − c_0 ≤ d_𝒮(I(u), W_0) ≤ c_2(T_M(u)+|u|)^{1+ε}   if u ∈ L(M),
  d_𝒮(I(u), W_0) = ∞   if u ∉ L(M).

*Proof.*

*Machine.* Let M′ be the machine of CW Lemma `lem-TM-def` (SBR Lemma 3.1 plus normal form (e)). Let 𝒯 = 𝒯_{M′} be the symmetric Turing rewriting system of CW `lem-tm-system`. Its computations are in length-preserving bijection with those of M′ (proof l.4583–4586). Let wacc^ε be CW's weak acceptor of L_𝒯 (§`sec-final-proof`).

Apply the construction of CW `prop-machine-acc` (l.3218–3246) directly to the proper operation wacc^ε. That proof uses only that IO_{EXP(op)} = IO_op (`th-expansion-props`(g)) and `th-MG`(b). It yields an S-machine 𝒮 together with a length-preserving bijection between computations I(u) → W_0 of 𝒮 and computations of EXP(wacc^ε) realising (u,1) ∈ IO^{s,f}. By the definition of weak acceptor (l.3313–3314), such a computation exists iff u ∈ L_𝒯 = L(M). This gives the "∞ off L(M)" clause and finiteness on L(M).

*Upper bound.* Read prop-finale (l.5718–5829) with C a *shortest* accepting 𝒯-computation of u, of length m = T_𝒯(u). The construction uses only C:
- the sequential computations γ_j have time ≤ K_s n_j^{1+ε} + K_s with n_j = max(|w_0(i_j)|, |w_m(i_j)|, m), by `cor-ttape-eps`, applied per computation;
- the set and swap operations cost O(|u|^{1+ε}).

Hence d_𝒮 ≤ L_3(max(|u|, m))^{1+ε} + L_3. TimeFaithfulMachines Thm B(c) (SBR Lemma 3.1, l.1419–1436) gives m ≤ C(T_M(u)+|u|).

*Lower bound.* Let γ be a shortest 𝒮-computation I(u) → W_0. Transport it to a generic computation of wacc^ε. Each generic edge expands to at least one S-rule, so the generic length is ≤ d_𝒮.

The soundness half of prop-finale (l.5654–5716) cuts γ into 𝒯-edge computations. It then applies `lem-wacc-eps-prime-comp`, which turns each such segment into at most one 𝒯-step (or none). This gives an accepting 𝒯-computation of length ≤ d_𝒮, so d_𝒮 ≥ T_𝒯(u) = T_{M′}(u). By TimeFaithfulMachines Thm B(b), every accepting M♯-computation has space ≥ (T_M(u)+|u|)/2 − 1.

Each command changes the configuration length by ≤ K, and the accept configuration is empty. So time ≥ space/K, and

  T_{M′}(u) ≥ (T_M(u)+|u|)/(2K) − 1/K.

*Status.* **PROVED MODULO:**
- CW (arXiv 2304.07603, preprint, refereeing status unchecked): `th-MG`, `th-expansion-props`(g), `cor-ttape-eps` and the structure of prop-finale, read at l.5440–5829;
- TimeFaithfulMachines' reading of SBR Lemma 3.1, Thm B(b),(c);
- the identification of CW's `lem-TM-def` machine with SBR's M♯ up to the normal form (e). CW cite SBR for it, and I did not re-derive (e).

I checked the weak-acceptor level line by line. I did **not** re-check that CW's acceptor/checker wrappers preserve per-input bounds; T5 avoids them by applying prop-machine-acc's construction to wacc^ε directly. ∎

**Corollary T5-H (one smooth hypersurface).** Apply TimeFaithfulMachines Thm A (PROVED MODULO t:stacks) to 𝒮_{U,ε}, with U a fixed universal NTM. This gives a smooth H_ε/Q, a point o and marks v_u with, for every char-0 field Ω,

  c_1(T_U(u)+|u|) − c_0 ≤ d_{H_ε,Ω}(o,v_u) ≤ c_2(T_U(u)+|u|)^{1+ε}  on L(U),  ∞ off it.

The same holds for chains of degree-≤D rational curves. Compared with Thm B of TimeFaithfulMachines, the exponent drops from 3 to 1+ε on top and from 3 to 1 at the bottom.

**Corollary T5-B (fixed bilinear map).** By Theorem M-A of MachinesInBilinearMaps, which gives rook distance = 2⌈d_𝒮/2⌉ for an arbitrary S-machine, the same two-sided bound holds for rook distance in one fixed concise bilinear map over Z, with marks of polynomial bit length. Through R3, the bound passes to the fixed alternating map, the symmetric map and the class-2 nilpotent group, with the distance control of Theorem 4 of RealisationAndDoublings.

## 6. Result T6: the hierarchy on one fixed tensor

Let H be the hypersurface of T5-H (fixed ε), or of TimeFaithfulMachines Thm B (cubic). For f: N → N let

  CONN_f := { u : d_H(o, v_u) ≤ f(|u|) }.

Field: any characteristic-0 field (the answer is field-independent). Fixed: H and o. Input: the word u.

**Theorem T6.**
(a) *Membership.* For time-constructible f ≥ n, CONN_f ∈ NTIME(O(f(n)+n)).
(b) *Hardness.* For every L ∈ NTIME(t), t ≥ n time-constructible, there is a reduction x ↦ u_x with |u_x| = |x| + O(1), computable in linear time, such that x ∈ L ⟺ u_x ∈ CONN_{n^b} for every b with t(n)^{1+ε} = o(n^b). With TimeFaithfulMachines Thm B in place of T5, the condition is t(n)^3 = o(n^b).
(c) *Separation.* CONN_{n^b} ∉ NTIME(n^a) whenever b > (1+ε)a (and whenever b > 3a on the cubic hypersurface). In particular, the levels CONN_{n^{β(1+2ε)^j}}, j = 0, 1, 2, …, have pairwise different nondeterministic time complexity. For example, each lies in NTIME(n^{β(1+2ε)^j}) but not in NTIME(n^{β(1+2ε)^{j−1}}).

*Proof.*

(a) By TimeFaithfulMachines Thm A, d_H(o,v_u) = 2⌈d_𝒮(σ(c_u),W_0)/2⌉. A verifier computes σ(c_u) in linear time and guesses ≤ f(n) S-rules. It keeps each of the boundedly many sectors as a deque made of two stacks on separate tapes.
- A rule multiplies sectors at their ends by fixed words, with free reduction at the ends: O(1) stack operations.
- A rule may also check that an inner sector equals a fixed word u_0: both stacks must have total length ≤ |u_0|, which is checked by reading ≤ |u_0|+1 cells from the top.
- Rebalancing a deque when one stack empties costs O(length) and happens after Ω(length) operations, so each rule costs amortised O(1). This is the standard two-stack deque.

Hence time O(f(n)+n).

(b) Let M accept L in time t. Fix a universal multitape NTM U with linear overhead: T_U(⟨M⟩x) ≤ c_M(T_M(x)+|x|). This is standard: an NTM guesses M's run and verifies it tape by tape; see Book–Greibach 1970 and the robustness of NTIME under change of tape number. Put u_x = ⟨M⟩x.
- If x ∈ L, then by T5-H, d ≤ c_2(c_M t(|x|) + |x| + O(1))^{1+ε} ≤ (|x|+O(1))^b for all large |x|.
- If x ∉ L, then d = ∞.

Map the finitely many small x to fixed instances in and out of CONN_{n^b}. An out-instance is any rejected word. An in-instance is a padded word accepted by a trivial machine, which has d ≤ c_2(|u|+O(1))^{1+ε} ≤ |u|^b for |u| large.

(c) Choose c with a < c and c(1+ε) < b. By Žák's nondeterministic time hierarchy (TCS 26 (1983); Seiferas–Fischer–Meyer, JACM 1978), there is L ∈ NTIME(n^c) ∖ NTIME(n^a), since (n+1)^a = o(n^c). By (b), L reduces to CONN_{n^b} with length change O(1) and linear-time computation. So CONN_{n^b} ∈ NTIME(n^a) would put L in NTIME(n^a), a contradiction.

For the listed levels, apply (a) for membership and (c) with b/a = 1+2ε > 1+ε. ∎

Status: **PROVED MODULO** T5 (or TimeFaithfulMachines Thm B for the cubic version), Žák 1983, and the linear-overhead universal NTM.

**What a linear clock would add (CONDITIONAL on a linear clock).** Suppose c_1(T+n) ≤ d ≤ c_2(T+n)·polylog(T+n) on one fixed tensor. Then (b) holds for every b with t(n)polylog = o(n^b), and (c) becomes CONN_{n^b} ∉ NTIME(n^a) for **all** a < b.
- Each level CONN_{n^b} would sit between NTIME(n^b/polylog)-hardness (under linear-length reductions) and NTIME(n^b) membership, so it would characterise its nondeterministic time class up to polylog.
- With an exactly linear clock, CONN_{C t} would be NTIME(t)-hard and in NTIME(O(t)) for each time-constructible t.

The present unconditional versions lose the factor 1+ε (CW) or 3 (SBR) in the exponent.

## 7. Candidates examined

| id | candidate | verdict | rung | reason |
|---|---|---|---|---|
| C01 | CW quasilinear S-machines, per input | partial survivor (T5) | K4 | per computation upper bound (prop-finale), projection lower bound (lem-wacc-eps-prime-comp); exponent 1+ε, not linear |
| C02 | base-(k+1) integer stack on the linear gadget, pop by division | DEAD | K3 | wrong pop t then push s gives the integer N−t+s, a genuine-looking stack with corrupted top digit; integrality not closed (T1) |
| C03 | isogeny correspondences [k] on E^a for the same | DEAD | K1 | C04: division points over Q̄ and the same healing |
| C04 | exact window factors, far tape group-encoded, guess only at shift-in | DEAD | K3 | T3: realises free-group semantics; explicit M′ with L = ∅ accepting "ab"; T1: no bounded check of the guess |
| C05 | verify the guess when the symbol is shifted back out | DEAD | K3 | that verification is exactly the cancellation used in T3 |
| C06 | history symmetrisation with a linear erasing phase | DEAD as a route | K1 | M♯ is already linear per input; the cubic is SBR Prop 4.1's S^2 per step |
| C07 | non-invertible linear maps as one-way pushes | DEAD | K1 | T1(d): automorphisms on the span of genuine configurations |
| C08 | joint guards u_i = u_j, u_i = u_j^{-1}, u_i = u_j^R | DEAD for the bottleneck | K1 | real O(1) primitives, but positivity is never closed (T4) |
| C09 | op-log certified by one closed or bounded-time test | DEAD | K1 | T4 + T1(a) |
| C10 | time-stamped letters | DEAD | K3 | reading the stamp is an exact read (T1); undirected counters are retraced |
| C11 | superlinear lower bound for every gadget simulation | OPEN | — | T2 bounds isolated tests only; bulk verification escapes |
| C12 | blind symmetric group machines | known (Ganardi–Majumdar–Zetzsche, LICS 2022, for one-sided machines) | K0 | closed paths at a state give a subgroup H_p of the storage group, paths p→q a coset; distance = word length in that coset w.r.t. loop effects, so linear clocks = distortion (TimeFaithfulMachines Thm C is the F×F case) |

## 8. Open questions (ranked)

1. **Linear-time positivity check.** Is there a symmetric group machine with closed guards (either gadget) that accepts L_A^+ (positive words), or checks it, in per-input time O(|w|·polylog)? CW need n^{1+ε}, and T2 gives Ω(n) for P^1 encodings. Together with linear counters and tapes in CW's framework, this is the route to a linear clock.
2. **Lower bound for bulk verification.** Formulate an amortised version of T2: a simulation whose total time is o(T log T) would have to verify many reads with few moves. Is there a counting argument over the m^k closed sets reachable in k moves that applies to whole computations?
3. **Sparsity for SL_2(Z)-entry encodings.** For TimeFaithfulMachines' and MachinesInBilinearMaps' encodings: is the number of words of length ≤ h with ρ(w) on a fixed proper affine subspace of M_2 bounded by poly(h)? This would make T2 unconditional there.
4. **Push CW's ε to polylog.** In CW the positivity acceptor of recursion depth d has time exponent (d+2)/(d+1)+ε (l.4327), and the counters and tapes are built the same way. Can depth ≍ log log n be realised by one fixed machine, giving T·polylog? A fixed machine has fixed depth, so this needs a self-similar design. OPEN.
5. Re-check CW's checker/acceptor wrappers (prop-acc-ch-wacc) for per-input bounds, to put T5 on the CW acceptor itself rather than on the weak acceptor.

