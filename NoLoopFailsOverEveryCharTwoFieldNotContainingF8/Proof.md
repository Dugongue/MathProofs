# No loop fails over every field of characteristic two not containing F_8 — proof

**Input (named).** Hexagon 2612.01270 (Q. Tang), Theorem 1.1: there is a finite-dimensional F_2-algebra A with gl.dim A = d < ∞ and a simple right A-module L with dim_{F_2} L = 3, End_A(L) ≅ F_8 and Ext¹_A(L, L) ≠ 0. We use only this statement. Tang's §6 also records that the Wedderburn block of A/J at L is M_1(F_8) = F_8. This fact also follows from the statement, because a simple module over M_q(F_8) has F_2-dimension 3q and dim L = 3.

**Theorem.** Let K be a field of characteristic 2 that does not contain F_8, i.e. x³ + x + 1 has no root in K. Then A_K = A ⊗_{F_2} K is a finite-dimensional K-algebra with gl.dim A_K = gl.dim A < ∞, and L_K = L ⊗_{F_2} K is a simple A_K-module with End(L_K) ≅ F_8 ⊗ K (a cubic field extension of K) and Ext¹_{A_K}(L_K, L_K) ≠ 0. So the no loop and strong no loop conjectures fail over K.

In particular they fail over F_{2^m} for every m with 3 ∤ m, over F_2(t), F_2((t)), and over every function field of characteristic 2 that does not contain F_8.

*Proof.* Write J = rad A.

1. *Radical.* A/J is a finite product of matrix algebras M_q(F_{2^r}). Since F_{2^r}/F_2 is separable, F_{2^r} ⊗ K is a finite product of fields, so (A/J) ⊗ K is semisimple. J ⊗ K is a nilpotent ideal of A_K with semisimple quotient, hence rad A_K = J ⊗ K.

2. *Global dimension.* K is flat over F_2. A projective resolution P_• → S of length pd_A S therefore gives a projective resolution P_• ⊗ K → S ⊗ K, and Ext^i_{A_K}(M ⊗ K, N ⊗ K) ≅ Ext^i_A(M, N) ⊗ K for finitely generated M, N, since each P_i is finitely generated. By step 1 every simple A_K-module is a direct summand of (A/J) ⊗ K, hence a summand of some S ⊗ K with S a simple A-module, so its projective dimension is at most pd_A S ≤ d. The global dimension of a finite-dimensional algebra is the maximum of the projective dimensions of its simples, so gl.dim A_K ≤ d. Equality holds by the Ext formula: Ext^d_A(S, S′) ≠ 0 base-changes to a nonzero group.

3. *Simplicity.* The block of A/J acting on L is F_8, and L is F_8 viewed as a module over this block. So L_K is the ring F_8 ⊗ K viewed as a module over the block F_8 ⊗ K of (A/J) ⊗ K, and A_K acts on it through A_K → (A/J) ⊗ K. The polynomial x³ + x + 1 is irreducible over F_2 of degree 3. If it had a factor of degree 1 or 2 over K, it would have a root in K, and since F_8/F_2 is Galois that root generates F_8 ⊆ K. By hypothesis this does not happen, so F_8 ⊗ K ≅ K[x]/(x³ + x + 1) is a field, L_K is simple, and End_{A_K}(L_K) = End_A(L) ⊗ K ≅ F_8 ⊗ K.

4. *Self-extension.* Ext¹_{A_K}(L_K, L_K) ≅ Ext¹_A(L, L) ⊗ K ≠ 0.

So (A_K, L_K) satisfies gl.dim < ∞, pd L_K < ∞ and Ext¹(L_K, L_K) ≠ 0. ∎

**Remark (complement).** If F_8 ⊆ K, then F_8 ⊗ K ≅ K³, and L_K splits into three pairwise non-isomorphic simple modules joined by a 3-cycle of extensions (Tang §6), so base change produces no loop. Over F̄_2, and over every algebraically closed field, strong no loop holds (Igusa–Liu–Paquette 2011). Whether no loop fails over F_{2^{3j}}, or over any field of characteristic 2 containing F_8, is open. By restriction of scalars, a counterexample over a finite extension K′/K is a counterexample over K, so the question only gets harder for larger fields.
