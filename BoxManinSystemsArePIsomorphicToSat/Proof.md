# Proofs

## 0. Definitions and inputs

Fix a nonzero bilinear map B: ℤ^m × ℤ^n → ℤ^p. A *B-system* is a finite ordered list of equations Σ_{(i,j) ∈ T} a_ij B(u_i, v_j) = c, with a_ij ∈ ℤ, c ∈ ℤ^p, unknowns u_i ∈ ℤ^m, v_j ∈ ℤ^n indexed by positive integers; it is encoded as a string in a fixed prefix-free format, and strings not of this format are *malformed*. For N ≥ 0, BOX_N(B) is the set of encodings of B-systems that have a solution with all coordinates in [−N, N]. B-SYS(ℤ) is the set of B-systems with an integer solution.

Inputs (all proved):
- (I1) FeasibleManinBilinearSystems (0eaa0f3), Thm 2.1 and 2.1(a): there is N_B and a polynomial-time map φ ↦ S_φ from 3-CNF to B-systems with φ satisfiable ⟺ S_φ ∈ B-SYS(ℤ) ⟺ S_φ ∈ BOX_{N_B}(B). Hence for every N ≥ N_B, S_φ ∈ BOX_N(B) ⟺ φ ∈ SAT, and BOX_N(B) is NP-complete (membership: guess the box solution).
- (I2) Manin 7.2 (D. Ganz, Hexagon 2612.00484): for every nonzero B, B-SYS(ℤ) is c.e. and m-complete for c.e. sets.
- (I3) Berman–Hartmanis (SIAM J. Comput. 6 (1977)): if A and A′ are paddable and A ≡^p_m A′, then A ≅_p A′. SAT is paddable.
- (I4) Myhill (1955): every m-complete c.e. set is creative, every creative set is 1-complete, and 1-equivalent sets are computably isomorphic.
- (I5) ETH is false in the following proved form: for fixed k, #k-SAT on n variables and m clauses is solvable deterministically in time (n + m)^{O_k(1)} · 2^{O_k(n log log n/√log n)} (algorithm announced 2026-10-25; used as in arXiv 2611.02650).

A *padding function* for A is a polynomial-time injective pad: Σ* × Σ* → Σ* with pad(x, y) ∈ A ⟺ x ∈ A, such that a polynomial-time procedure decides whether z lies in the range and, if so, recovers (x, y).

## 1. Paddability (Result 1)

Let x be a string and y = y_1 ⋯ y_ℓ ∈ {0,1}*.

- If x is malformed: pad(x, y) = "!"·⟨x, y⟩ for a fixed pairing ⟨·,·⟩, where "!" is a symbol that never begins a well-formed system. It is malformed, so not in BOX_N(B), like x.
- If x is a system with equations E_1, …, E_r and largest unknown index r_0 (r_0 = 0 if there are no unknowns): pad(x, y) is the system
  E_1, …, E_r, P_1, …, P_ℓ, Q, where
  P_t : (1 + y_t) · B(u_{r_0+t}, v_{r_0+t}) = 0  (t = 1, …, ℓ),
  Q : (ℓ + 3) · B(u_{r_0+ℓ+1}, v_{r_0+ℓ+1}) = 0.

*Membership.* The added equations involve only the fresh unknowns u_{r_0+t}, v_{r_0+t} (t ≤ ℓ + 1), each in exactly one equation, and are satisfied by setting these to 0, which lies in every box. So pad(x, y) ∈ BOX_N(B) ⟺ x ∈ BOX_N(B).

*Decoding.* Given z: if z begins with "!", decode the pair. If z is malformed otherwise, it is not in the range. If z is a system, read its last equation; it must be single-term, a · B(u_s, v_s) = 0 with a ≥ 3 and u, v sharing the index s. Put ℓ = a − 3 and require at least ℓ + 1 equations. The ℓ equations before the last must be single-term (1 + y_t) · B(u_{s−ℓ−1+t}, v_{s−ℓ−1+t}) = 0 with 1 + y_t ∈ {1, 2}; this reads off y. The remaining prefix is x. Require that the largest unknown index in x is s − ℓ − 1; otherwise z is not in the range. Then pad(x, y) = z by construction, and each step is a linear scan.

*Injectivity.* The decoding recovers (x, y) from pad(x, y), and the images of malformed and well-formed x are disjoint. ∎

The same construction pads the variant in which N is part of the input (in unary or binary): the pair (system, N) is padded in its system component.

## 2. p-isomorphism (Result 2)

By (I1), BOX_N(B) ≡^p_m SAT for N ≥ N_B. Both are paddable (§1 and (I3)). By (I3), BOX_N(B) ≅_p SAT. Since ≅_p is an equivalence relation, BOX_N(B) ≅_p BOX_{N′}(B′).

*World independence.* The proof uses no hypothesis. In the H_BH-world the result is an instance of H_BH. In the ¬H_BH-world, where some NP-complete set is not p-isomorphic to SAT, the box Manin problems still all lie in the SAT class: they can never serve as the counterexample. ∎

## 3. Computable isomorphism (Result 3)

By (I2), B-SYS(ℤ) is m-complete c.e.; by (I4) it is computably isomorphic to K. The same holds for B′ and for H10(ℤ) (MRDP). ∎

## 4. Box heights (Result 4)

On the compiled family, S_φ is solvable iff it is solvable in [−N_B, N_B] (I1), so h(S_φ) ≤ N_B.

Suppose H_B(n) ≤ f(n) for all n ≥ n_0 with f computable. Then S ∈ B-SYS(ℤ) iff S ∈ BOX_{f'(|S|)}(B), where f'(n) = max(f(n), max_{n' < n_0} H_B(n')) is computable (finitely many values hard-coded). That is a decidable test, contradicting (I2). So H_B > f infinitely often. ∎

Remark. In the world P ≠ NP the compiled family is already hard at constant height; in every world the universal family has uncomputable height. The hardness of BOX_N(B) therefore sits in the system and not in the height, consistent with the trivial fact that for a fixed system S the set {N : S ∈ BOX_N(B)} is an up-set.

## 5. ETH-false fallout (Result 5)

Fix B and N. Let x be a B-system of bit size s. We build a 3-CNF F with O(s) variables and clauses and a bijection between box-N solutions of x and satisfying assignments of F.

1. *Unknown coordinates.* Each coordinate w ∈ [−N, N] is stored as w + N in b = ⌈log₂(2N + 1)⌉ bits, with O(1) clauses forbidding codes ≥ 2N + 1. Each unknown has m or n coordinates; constants depend only on B and N. There are at most s unknowns.
2. *Bilinear values.* For each term (i, j) and each output coordinate q, t = B(u_i, v_j)_q ∈ [−C, C] with C = C(B, N). Shift it to t′ = t + C ∈ [0, 2C]; it is computed from O(1) input bits by a fixed circuit. Tseitin variables for this circuit: O(1) per term.
3. *Signs.* In coordinate q, move terms with a_ij < 0 to the right as |a_ij| · (2C − t′) = |a_ij| · t″ with t″ = 2C − t′ ∈ [0, 2C]. The equation becomes Σ_k α_k τ_k = γ, with all α_k > 0 given in binary, τ_k ∈ [0, 2C] computed by constant circuits, and γ = c_q + C Σ_{a>0} a − C Σ_{a<0} |a| + 2C Σ_{a<0} |a| an integer computable in polynomial time. If γ < 0, output a fixed unsatisfiable F.
4. *Products.* α_k τ_k = Σ_{e < O(1)} bit_e(τ_k) · 2^e α_k: O(1) shifted copies of α_k gated by input bits, giving O(|α_k|) AND-gates.
5. *Column addition.* Write all gated copies as rows of bits. Column c contains n_c bits, and Σ_c n_c = O(Σ_k |α_k|) = O(s). Add column by column with carries: carry_{c+1} = ⌊(Σ column c + carry_c − bit_c(γ))/2⌋, after checking parity. The carry into column c is at most Σ_{d<c} n_d 2^{d−c}, so its width is O(log(1 + Σ_{d<c} n_d 2^{d−c})) ≤ O(1 + Σ_{d<c} n_d 2^{d−c}). Summed over c this is O(#columns + Σ_d n_d) = O(s). A column of n_c bits plus a carry of width w is summed by a linear-size full-adder tree, O(n_c + w) gates. Finally the last carry must be 0, and γ must have no bits beyond the last column.
6. *Tseitin.* Every auxiliary variable is a function of the input bits, so satisfying assignments of F correspond bijectively to box-N solutions. F has O(s) variables and clauses.

By (I5) with k = 3, #SAT(F), and hence the number of box-N solutions of x, is computed in time poly(s) · 2^{O(s log log s/√log s)}. Deciding is the special case count > 0. ∎

## 6. The disagreement target (Result 6)

A system with k unknowns can have up to Θ(k²) terms in one equation, so s can be quadratic in k and §5 gives only 2^{o(k²)}. Brute force over the box gives (2N + 1)^{(m+n)k}. A bound 2^{o(k)} would follow from a k-SAT-type algorithm only through a reduction with O(k) Boolean variables, which needs to verify a dense equation with a circuit of size Θ(k²). That is a Circuit-SAT instance, for which no 2^{o(n)} algorithm follows from (I5). So "Manin-ETH in unknowns" is consistent with all proved inputs and open. ∎

## 7. Killed
- "No box Manin problem is m-reducible to a sparse set unless P = NP": Mahaney (J. Comput. System Sci. 25 (1982)) applies to every NP-complete set; nothing specific to B.
- "Under P ≠ NP, BOX_N(B) has an infinite polynomial complexity core": Lynch (J. ACM 22 (1975)) applies to every recursive set outside P.

## Rules used
(I1) proved in 0eaa0f3; (I2) proved in D. Ganz, Hexagon 2612.00484; (I3) proved, Berman–Hartmanis 1977; (I4) proved, Myhill 1955; (I5) proved #k-SAT algorithm (2026), the refutation of ETH.
