# Isomorphism problems as dials: order parameters, Galois signatures and distances

**Summary.** Orbit problems for products of general linear groups split into three phases by one order parameter: the degree of the representation and, in degree 2, the balance of a signed "variance graph". Degree at most 2 with a balanced graph is module isomorphism (linear algebra, decided by one polynomial identity test). Degree 2 with an unbalanced graph is isometry of forms (a norm equation in a *-algebra). Degree 3 is the first bilinear structure and switches on tensor isomorphism (TI). The three phases carry three different Galois signatures: trivial, elementary abelian of exponent 2, and non-abelian. Several dials between graph isomorphism (GI) and TI are drawn with sharp boundaries, the defect-order law's parameterised-hardness clause is shown impossible for isomorphism problems, an invariant-degree ultrametric between isomorphism problems is defined and computed, and Holant indistinguishability is shown to have the same linear/bilinear wall by network arity.

**Status: Written proofs, not independently audited.** Literature marked (recall) was cited from memory and should be checked before use. Inputs marked "assuming" are informal results that have not been independently audited.

Notation. G = GL(V_1) x ... x GL(V_r) acts on a rational representation R. OE = orbit equality ("is y in G(k)x?"), OCI = orbit-closure intersection (characteristic 0). TOCI = the class of problems polynomial-time equivalent to tensor orbit-closure intersection. The degree of a summand is a+b when it is a subquotient of a tensor product of a copies of the V_i and b copies of their duals. Dimensions grow polynomially in the input size n; q = |k| for finite k.

---

## 1. The degree/variance trichotomy

**Variance graph.** For R with summands of degree at most 2, build a signed graph on the groups: V_i ⊗ V_j^* (including End V_i) is a negative edge; V_i ⊗ V_j or V_i^* ⊗ V_j^* (i ≠ j) is a positive edge; a summand of V_i ⊗ V_i or V_i^* ⊗ V_i^* is a positive loop. The graph is *balanced* if it has no positive loop and every cycle has an even number of positive edges, equivalently if some choice of dualisations makes every edge negative.

**Theorem 1 (PROVED, using cited algorithms; 85%).** Throughout, every summand of R is assumed to be a direct summand of a mixed tensor space ⊗_i V_i^{⊗a_i} ⊗ V_i^{*⊗b_i}. This is automatic in characteristic 0. It can fail in characteristic p > 2 when p divides dim V_i, because psl(V_i) is then only a subquotient of V_i ⊗ V_i^*.
1. *Linear phase.* Degree ≤ 2 and balanced: OE is isomorphism of modules over a path algebra with a one-dimensional frame vertex. It is in randomised polynomial time over every field and in deterministic polynomial time over finite fields and number fields (Chistov–Ivanyos–Karpinski 1997; Brooksbank–Luks 2008; recall). All stabilisers are connected rational varieties.
2. *Forms phase.* Degree ≤ 2 and unbalanced: OE is isometry of self-dual representations of a quiver with involution. For tuples of symmetric, or of skew-symmetric, forms over F_q with q odd (and over ℝ and ℂ) it is in randomized polynomial time (Ivanyos–Qiao, SIAM J. Comput. 2019, arXiv:1708.03495; isometry groups: Brooksbank–Wilson 2012). For mixed systems this is plausible by the same method. In characteristic 2 it is open.
3. *Bilinear phase.* If R has a summand of degree ≥ 3 of one of the standard types (V_1⊗V_2⊗V_3, V^{⊗3}, Sym^3 V with char ≠ 2,3, Λ^3 V, Sym^2 V ⊗ W, Λ^2 V ⊗ W, V⊗V⊗V^*), with dimensions ≥ n^ε, then OE is TI-hard (Grochow–Qiao; Futorny–Grochow–Sergeichuk; Grochow–Qiao–Tang; recall).
4. *Ceiling.* Every bounded-degree OE problem (under the standing hypothesis above, e.g. characteristic 0) reduces to TI (Grochow–Qiao; recall).

*Proof.* (1) Dualise so that every degree-2 summand is Hom(V_j, V_i), an arrow of a quiver Q. Add a one-dimensional frame vertex f with arrows for the degree-1 summands. An isomorphism φ of framed modules has φ_f = c ≠ 0, and c^{-1}φ is an isomorphism that is the identity on f, so OE is module isomorphism. The space H = Hom(M_x, M_y) is computed by linear algebra, and M_x ≅ M_y iff the determinant restricted to H is not identically zero. Over a small field, pass to an extension; by the Noether–Deuring theorem (recall), isomorphism over the extension implies isomorphism over the base. Schwartz–Zippel finishes it. The stabiliser {u ∈ End(M_x)^* : u_f = 1} is a non-empty open subset of the affine space 1 + I, I = ker(End(M_x) → k), hence connected.
(2) Put N = ⊕(V_i ⊕ V_i^*) with its canonical duality. The data become maps of a self-dual representation, and G is exactly the group of automorphisms of N commuting with the duality. Its automorphism group is the unitary group of the endomorphism *-algebra, and the cited algorithms solve the norm equation.
(3) For a summand W, x ~ y in W iff (x,0) ~ (y,0) in R. (4) is cited. ∎

**No-go: wildness is not the order parameter.** Pairs of matrices under simultaneous conjugation, and 3-Kronecker modules, are wild in the sense of representation theory, yet they lie in the linear phase and are in P. The complexity wall sits one degree above the tame/wild wall. This observation is well known: module isomorphism for wild quivers has long been known to be in P (Chistov–Ivanyos–Karpinski; Brooksbank–Luks).

## 2. The degree-2 wall is a frustration (Galois) wall

**Theorem 2 ((a), (b) PROVED; 90%).** Degree ≤ 2, char ≠ 2.
(a) Balanced: all stabilisers are connected; over F_q each rational geometric orbit is a single F_q-orbit; and equivalence over an extension field implies equivalence over the base field.
(b) A positive loop of type Sym^2 or V⊗V, or a cycle with an odd number of positive edges: for every q there are instances that are equivalent over F_{q^2} but not over F_q, and some stabiliser is disconnected.
(c) Loops of type Λ^2 (alternating forms) behave differently. A single alternating form has a connected stabiliser, but Λ^2 loops can still split in combination with other summands.
- *Example, any odd q.* Let V = W ⊗ U with dim W = dim U = 2, R = Λ^2V^* ⊕ End V ⊕ End V, and x = (J⊗I, E_12⊗I, E_21⊗I). Then Stab_x = 1 ⊗ O(U) ≅ O_2, which is disconnected. With ν a non-square, x′ = (J⊗diag(1,ν), E_12⊗I, E_21⊗I) is equivalent to x over F_{q^2} but not over F_q, since an equivalence would need det(h)^2 = ν.
- *Pure alternating systems behave the same way.* Let a_1, a_2, a_3 be generic alternating forms on F_q^8, whose adjoint algebra is the scalars. Then (a_i ⊗ I_2)_{i ≤ 3} has stabiliser O_2 and splits in the same way.
- Both examples were checked by computer over F_3.
- Which graphs whose only obstruction is Λ^2 loops split is open.

*Proof of (b).* Loop: for x(a) = a e_1⊗e_1, any g with g x(a) = x(a') fixes the line of e_1 (a rank-one tensor determines its factors up to scalars), so a' = λ²a and a mod squares is invariant. Odd cycle: place one entry a_e on each cycle edge using e_1 and e_1^*, zero elsewhere. As above, any equivalence acts on each e_1-line by a scalar λ_i, consistently on the dual line. A positive edge scales by λ_iλ_j and a negative one by λ_iλ_j^{-1}. The signed product of the a_e around the cycle then scales by λ_v^2 for a single vertex v, so it is an invariant mod squares that takes both values. ∎

The wall between linear and forms is the balance of a signed graph: a frustrated ±1 plaquette. Λ^2 loops are the exception: they may or may not split, see (c).

## 3. Galois signatures of the three phases

Over F_q, with smooth stabilisers, the F_q-orbits in the rational points of one geometric orbit are in bijection with H^1(F_q, π_0 Stab) (Lang; recall).

**Theorem 3 (PROVED for finite fields and for the linear phase over Q; 80%).**
1. *Linear phase:* π_0 = 1, one F_q-form. Over Q, H^1(Q, Stab) = 1 by Hilbert 90 for units of algebras, so the Hasse principle holds and every genus has one class.
2. *Forms phase:* π_0 is an elementary abelian 2-group (products of O, Sp and GL factors, times a unipotent part; recall). With degree-1 summands, the frame condition removes one exchange-type GL_1 factor, which splits off the semisimple quotient, so the conclusion is unchanged. Rank n is attained whenever n ≤ q: for (I, diag(λ_1,...,λ_n)) with distinct λ_i ∈ F_q the stabiliser is {diag(±1)} = (Z/2)^n, and there are 2^n F_q-forms.
3. *Bilinear phase:* π_0 can be non-abelian. For the unit tensor ⟨n⟩ = Σ e_i⊗e_i⊗e_i, the component group of its GL^3-stabiliser is S_n, acting diagonally; the identity component is the torus {D_1D_2D_3 = 1} (recall). So there are exactly p(n) F_q-forms: the structure tensors of the étale algebras F_{q^{l_1}} × ... × F_{q^{l_s}}, for l a partition of n.
4. Over Q, TI fails the Hasse principle (a norm torus with non-trivial Sha^1 occurs as a stabiliser; assuming the informal norm-torus construction for Q(√13, √17)). In the forms phase H^1 ≠ 1, but Sha^1 = 1 whenever the adjoint algebra is commutative or split (Hasse–Minkowski, Landherr). That the forms phase satisfies the Hasse principle in general is plausible, not proved.

*Proof of 3.* H^1(F_q, S_n) with trivial Frobenius action is the set of conjugacy classes, i.e. partitions. Twisting ⟨n⟩ by a permutation of cycle type l gives the multiplication tensor of the product of the F_{q^{l_j}}, which becomes ⟨n⟩ over the algebraic closure. *Proof of 1 over Q.* The sequence 1 → Stab → E^* → k^* → 1 is split by scalars, and H^1(k, E^*) = 1. *Proof of the example in 2.* g^Tg = I and g^TDg = D force g to commute with D, so g is diagonal with entries ±1. ∎

**Consequences.**
- The number of forms is not the order parameter: 2^n in the forms phase exceeds p(n) in the bilinear phase. The invariant is the *group*: trivial, abelian of exponent 2, or non-abelian.
- *Heuristic.* This suggests why "extend scalars and test a polynomial identity" stops exactly at TI. Extending scalars loses nothing in the linear phase. In the forms phase it loses finitely many square classes. In the bilinear phase it loses a non-abelian invariant.

## 4. The class dial for groups (Lazard)

**Theorem 4 (PROVED, using cited results; 85%).** Take finite groups of exponent p (p odd) given by consistent power-commutator presentations.
- Class 1: isomorphism is trivial (the group is determined by its order).
- Every fixed class c with 2 ≤ c < p: isomorphism of groups of class exactly c is TI-complete.
- Class c ≥ p: open (TI-hard wherever an exponent-p group of class exactly c exists).

*Proof.* Hardness at c = 2 is the Baer correspondence plus TI-completeness of alternating bilinear map pseudo-isometry (Grochow–Qiao; recall). To pad to class exactly c, use F_c = F_p[x]/(x−1)^c ⋊ ⟨g⟩, with g acting as multiplication by x. It has class c and exponent p for c ≤ p−1, since (v,g)^p = ((x−1)^{p−1}v, 1) = (0, 1). The map G ↦ G × F_c preserves non-isomorphism by Krull–Remak–Schmidt cancellation (recall).
For membership when c < p: the Lazard correspondence, computable in polynomial time for fixed class (Cicalò–de Graaf–Vaughan-Lee; recall), turns the problem into isomorphism of nilpotent Lie algebras given by structure constants, which reduces to TI (Grochow–Qiao; recall). ∎

So the class dial is a step function. The first quadratic term (the commutator, an alternating bilinear map) is the TI switch. Higher class adds no phase inside the Lazard range. The line c = p bounds what is known.

## 5. The block-monomial dial from GI to TI

Let G_k = GL_k(F_q) ≀ S_{n/k}, the group of block-monomial matrices with k × k blocks. TI_{G_k} asks for equivalence of 3-tensors under G_k^3.

**Theorem 5 (PROVED, using Babai's string isomorphism theorem; 85%).**
1. GI ≤ TI_{G_k} for every k ≥ 1 and every q.
2. TI_{G_k} is decidable in time exp(O((log n + k log q)^c)) for an absolute constant c. It is therefore quasi-polynomial whenever k log q ≤ polylog n.
3. For k ≥ n^ε, TI_{G_k} is TI-complete.
4. Suppose TI_{G_{k(n)}} were quasi-polynomial for some k(n) = (log n)^{ω(1)}. Then TI in dimension m would be solvable in time 2^{m^{o(1)}}.

Hence, assuming TI needs time 2^{m^{Ω(1)}}, the boundary between the GI-type phase and the TI phase lies exactly at k log q = polylog n.

*Proof.*
(1) Let A be the vertex–edge incidence matrix of a graph without isolated vertices; graphs are isomorphic iff their incidence matrices are equivalent under row and column permutations. Set T_A = Σ_{A_{uv}=1} e_{u,1} ⊗ e_{v,1} ⊗ e_{1,1}, writing e_{u,j} for position j of block u.
- A block-monomial g_1 sends the block-u slice to the block-π_1(u) slice.
- Rank-one slices determine their factors up to scalars. So g_3 fixes the line of e_{1,1}, and g_2 maps Σ_{v∈N(u)} e_{v,1} to a multiple of Σ_{w∈N'(π_1 u)} e_{w,1}.
- Since g_2 is block-monomial, this gives π_2(N(u)) = N'(π_1(u)).
(2) G_k acts faithfully on the set Ω of nonzero vectors supported in one block, |Ω| = (n/k)(q^k − 1). A tensor is determined by its values on Ω^3, and these transform like the tensor. So TI_{G_k} is string isomorphism for G_k^3 acting on Ω^3, which Babai's theorem solves in time exp((log |Ω|)^{O(1)}) (recall).
(3) Pad by zeros: a nonzero tensor in block 1 of every mode can only be moved to block 1 by an equivalence that fixes it. Restricting to block 1 then gives a GL_k^3-equivalence.
(4) Take the least n with k(n) ≥ m. Then n ≤ 2^{m^{o(1)}}; pad and apply (3). ∎

*Reading.* TI is string isomorphism over the exponentially large domain on which GL_n(F_q) acts by permutations. The defect in this dial is the logarithm of the local state count, k log q. This is the isomorphism form of the "states per defect" law.

*Open cell.* k = 1 with log q = n^ε, i.e. monomial tensor isomorphism over huge fields. The torus part alone is polynomial (a multiplicative linear system, solved with the Smith normal form and power-residue tests).

## 6. The slice-dimension dial

**Theorem 6 (PROVED, using cited algorithms; 90%).** Let TI_{n,n,m} be tensor isomorphism for F^n ⊗ F^n ⊗ F^m.
- Over F_q it is solvable in time q^{m^2} poly(n, log q): enumerate GL_m(F_q), then test isomorphism of m-Kronecker modules (Brooksbank–Luks; recall). This bound is already stated in Grochow–Qiao, arXiv:1907.00309, §3.1.
- m = 1 is the rank and m = 2 is pencils, both in P (randomised over F_q for m = 2).
- m ≥ n^ε gives TI-completeness, by zero-padding.
- Exchange rate: a polynomial-time reduction from TI_m to slice dimension m′ over a fixed F_q forces m′ ≥ (log_q T_TI(m) − O(log m))^{1/2}, where T_TI is the true complexity of TI. In particular TI reduces to bounded slice dimension only if TI over a fixed field is in P.

This dial approaches TI from P, never passing through GI-hardness at m ≤ 2. Section 5 approaches it from GI.

*Open cell:* fixed m ≥ 3 with q given in binary.

## 7. No parameterised-hardness clause for isomorphism

**Theorem 7 (PROVED; 95%).** Let {Π_δ} be orbit problems that lie in NP ∩ coAM uniformly, with δ part of the input. This holds for every orbit problem of a finite group G(F_q) whose order is computable in polynomial time and whose membership is testable in polynomial time (for example products of classical groups over F_q, and TI_G for such G), through the Goldwasser–Sipser lower bound on {(z, h) : z ∈ Gx ∪ Gy, h ∈ Stab z}. If p-Clique fpt-reduces to {Π_δ} with polynomial parameter dependence, then PH = Σ_2^p.

*Proof.* The reduction becomes a polynomial-time reduction from Clique, so NP ⊆ coAM. Then Boppana–Håstad–Zachos gives the collapse (recall). ∎

**Consequences.**
- The "W[1]-hard in the defect number" clause of the defect-order law cannot hold for isomorphism dials in NP ∩ coAM *with polynomially bounded parameter dependence*, unless PH collapses. This argument does not exclude W[1]-hardness under general fpt reductions, where f may be super-polynomial.
- Isomorphism diagrams whose problems lie in NP ∩ coAM have no NP-hard phase unless PH collapses. Over finite fields their ceiling is TI. With polynomial parameter dependence, defect costs can be certified only by fine-grained or algebraic (degree) arguments.

## 8. An invariant-degree ultrametric between isomorphism problems

For H ≤ GL_n, let Fix_d(H) be the set of H-fixed vectors in all subquotients of tensor spaces of degree ≤ d, and let H^{(d)} be the subgroup fixing them all. Then H ⊆ H^{(d+1)} ⊆ H^{(d)}.

**Lemma (PROVED).** Fix_d(H) = Fix_d(H^{(d+1)}). Hence agreement at level d+1 implies agreement at level d. So u(H, K) = 2^{−sup{d : H^{(d)} = K^{(d)}}} is an ultrametric.

Two invariants come out of this:
- the *invisibility depth* m(H) = sup{d : H^{(d)} = GL_n};
- the *cut degree* d_cut(H) = min{d : H^{(d)} = H}.

**Theorem 8 (PROVED; 90%).**
1. Over an algebraically closed field of characteristic 0 or not dividing n: m(SL_n) = n−1 and d_cut(SL_n) = n.
2. Over F_q with q = p^e, e ≥ 2: GL_n(F_p) has m ≥ p−2 and d_cut ≤ p+1.
3. Suppose the TI_H phase were constant on u-balls of some fixed radius, as the Siggers arity gives for CSPs. Then TI_SL ≡ TI.

*Proof of 1.* The centre μ_n acts on a degree-(a,b) piece by ζ^{a−b}. So below degree n, SL_n-fixed vectors live in pieces with a = b, which GL_n also fixes. The volume form in Λ^n V cuts out SL_n.

*Proof of 2.* Let w be fixed by GL_n(F_p) in a piece of degree a+b ≤ p−2.
- For a root element u(t) = 1 + tE_{ij}, the map t ↦ u(t)w − w has degree ≤ a+b in t and vanishes on the p points of F_p, so it is zero. Hence w is fixed by SL_n(F_q).
- The weights of diag(1,…,1,s) on w lie in [−b, a]. Being fixed for all s in F_p^* (cyclic of order p−1) forces weight 0, so w is fixed by GL_n(F_q).
- Cut: ι(e_j) = e_j^p in Hom(V, Sym^p V) is fixed exactly by matrices with all entries satisfying g^p = g, i.e. by GL_n(F_p).

*Proof of 3.* u(SL_n, GL_n) = 2^{−(n−1)} → 0. ∎

*Reading.*
- Two isomorphism problems are close when low-degree markers cannot separate them.
- Unlike for CSPs, closeness is not known to force equal phase. The cost of the known reductions grows like n^{O(depth)}: n^{O(p)} across fields, and marker degree n for SL.

## 9. Holographic symmetry: Holant indistinguishability

Fix a domain [n] and V = k^n. Signatures are tensors with ordered legs, and E ∈ V^* ⊗ V^* is the edge function. A network's value is its full contraction. HI_E(F, F′) asks whether all networks give equal values for the signature tuples F and F′.

**Dictionary.** The values are invariant exactly under Isom(E), so the choice of edge function determines the residual symmetry:
- E the equality "=_2" gives O_n;
- E symplectic gives Sp_n;
- bipartite F | G with the canonical pairing gives GL_n.

This is the domain-n form of holographic GL_2 symmetry breaking.

**Theorem 9.**
1. *(PROVED; 90%.)* If every signature has arity ≤ 2, HI_E is in deterministic polynomial time over Q, over number fields and over finite fields, for every edge function E.
2. *(KNOWN; 90%.)* In characteristic 0, with E as in the dictionary, HI_E holds iff the Isom(E)-orbit closures meet. This uses the first fundamental theorems for O_n, Sp_n and GL_n, and the fact that invariants separate closed orbits (recall). For real signatures and E = "=_2", it is equivalence under the real orthogonal group (Young 2025; Kempf–Ness; recall). This is Cai–Young, arXiv:2509.10991 (Theorem 3.5 for the bipartite GL case; Proposition 2.1 for "=_2"). The real case is Young, arXiv:2409.06911.
3. *(PROVED, using Lysikov–Walter; 90%.)* Work in characteristic 0 with bounded arity, and allow arity-3 signatures (two of them, or one of arity 7). If E is "=_2" or symplectic, HI_E is TOCI-complete.
   - By item 2, HI_E is OCI for O(V) or Sp(V) on the signature tuple.
   - OCI((V^{⊗3})^{⊕2}; O(V)) and OCI((V^{⊗3})^{⊕2}; Sp(V)) are TOCI-complete, and TOCI_O = TOCI_Sp = TOCI (Lysikov–Walter, arXiv:2411.04639, Corollary I.3).
   - In particular HI_E is TOCI-complete on rational, hence real, signatures with E = "=_2".
   - Cai–Young (Corollary 6.7) already give a TOCI-complete Holant indistinguishability problem.
   - With a single arity-3 signature, hardness assumes the informal result that OCI(W^{⊗3}; O(W)) is TOCI-complete.
4. *(PROVED, assuming the informal closure barrier.)* No continuous kernel reduction maps TI to HI_E. The argument works for every edge function, since HI_E is the fibre relation of the continuous map sending a tuple to all its network values.

*Proof of 1.* A network of maximum degree 2 is a disjoint union of cycles and paths, and its value is the product of the component values.
- A cycle contributes tr(w) for a word w in the matrices A, A^T (one pair per arity-2 signature) interleaved with E or E^T.
- A path between unary signatures u and v contributes u^T w v.
- The two series Σ_w tr(w)·w and Σ_w (u^T w v)·w are recognised by weighted automata of dimension n^2 and n.
- Equality of the values on all networks is therefore equivalence of weighted automata, which linear algebra decides in polynomial time (Schützenberger; Tzeng 1992; recall). ∎

*Proof of 3.* Setting every other signature to zero restricts HI_E to OCI((W^{⊗3})^{⊕2}; O or Sp). Then apply Lysikov–Walter. ∎

*Reading.*
- The order parameter is the maximum degree of the network. Degree 2 means transfer matrices (the linear phase); degree 3 is the first branching contraction (the bilinear phase).
- The easy side of the wall holds for every edge function.
- The hard side is proved only for nondegenerate symmetric or alternating E, and for the bipartite GL setting with a binary signature (Cai–Young).
- For degenerate E the wall moves. If E = u⊗u has rank one, every network value is ∏_v f_v(u,…,u), so HI_E is in P at every arity.

*Open:*
- the bipartite GL case with one signature in V^{⊗3} and one in V^{*⊗3};
- symmetric signatures, i.e. Sym^3 W under O(W).

(A single arity-3 signature on one side of a bipartite GL Holant is trivial: scalars act by t^3, so every orbit closure contains 0.)

## 10. The group axis is a dial; marker stabilisers give a restriction axis

**Theorem 10 (PROVED; 95%).**
(a) Along the chain 1 < S_n < GL_n^3 < GL(F^n ⊗ F^n ⊗ F^n), the orbit problems on 3-tensors over F_q are:
- equality, which is in P;
- a GI-type problem;
- TI;
- "both zero or both nonzero", which is in P.

So unless TI ∈ P, the hard phase is a band in the subgroup lattice, and convexity fails along this chain. Group inclusion is a problem dial, not a restriction axis.

(b) If H = Stab_G(m) for a polynomial-size marker m, then OE(H, R) ≤ OE(G, R ⊕ ⟨m⟩) via x ↦ (x, m). So "is a marker stabiliser in" is a monotone order, and the convexity and Lipschitz laws apply along it. ∎

## 11. Symmetry-type sheets merge above the degree

**Theorem 11 (PROVED for merging; 80%).** Suppose char k = 0 or char k > d. Then Sym^d V and Λ^d V are equivariant direct summands of V^{⊗d}, using the averaging projection, and they carry the same phase as V^{⊗d}:
- d = 2: the linear or forms phase;
- d = 3: TI-complete, where completeness is known.

Splitting is possible only when char ≤ d. Two such places:
- In characteristic 2 at d = 2, quadratic forms differ from symmetric bilinear forms. This is the open characteristic-2 isometry cell.
- In characteristic 3 at d = 3, the Frobenius-additive cubics Σ a_i x_i^3 form a degenerate locus.

Characteristic is the dial that splits or merges symmetry types, as it is for the q-permanent.

## 12. Counting no-gos

1. **The Cohen–Lenstra mass is blind to phase (PROVED).** Σ_orbits 1/|Stab| = |R(F_q)|/|G(F_q)| by orbit–stabiliser. This is a rational function of q in every phase. Only the unweighted counts see the phase: they are polynomial in the linear phase (Kac; recall), while counts related to class-2 groups behave non-uniformly (du Sautoy–Vaughan-Lee; recall).
2. **Automorphism counts of single instances fail PORC already in the linear phase (PROVED).** Let M be the one-loop module given by the companion matrix of x^3 − 2. Its endomorphism algebra is F_p[x]/(x^3 − 2), with unit count (p−1)^3, (p−1)(p^2−1) or p^3−1 according to how x^3 − 2 factors mod p. That is a non-abelian (S_3) Chebotarev condition, not a congruence condition.
3. **SL-isomorphism adds only abelian data (PROVED).** The SL^3(F_q)-orbits inside one GL^3(F_q)-orbit are the cosets of det(Stab_x) in (F_q^*)^3. So the step TI → TI_SL adds an abelian charge, while TI itself already has a non-abelian Galois signature.

## Dependencies

- *Algorithms:*
  - module isomorphism (Chistov–Ivanyos–Karpinski; Brooksbank–Luks);
  - *-algebra isometry in odd characteristic (Ivanyos–Qiao; Brooksbank–Wilson);
  - Babai's quasi-polynomial string isomorphism;
  - equivalence of weighted automata (Schützenberger; Tzeng).
- *Completeness results:* TI-completeness results of Grochow–Qiao, Futorny–Grochow–Sergeichuk and Grochow–Qiao–Tang.
- *Algebra and number theory:*
  - Lang's theorem and the Noether–Deuring theorem;
  - Hilbert 90 for units of algebras;
  - Krull–Remak–Schmidt cancellation;
  - the Lazard correspondence and its algorithmic version (Cicalò–de Graaf–Vaughan-Lee).
- *Invariant theory:* the first fundamental theorems for O_n, Sp_n and GL_n.
- *Complexity:*
  - Goldwasser–Sipser; Boppana–Håstad–Zachos;
  - Lysikov–Walter (TOCI; arXiv:2411.04639);
  - Cai–Young (arXiv:2509.10991);
  - Young (arXiv:2409.06911);
  - Grochow–Qiao (arXiv:1907.00309).
- *Informal inputs assumed:*
  - TOCI-completeness of OCI(W^{⊗3}; O(W)) for a single 3-tensor (needed only for the one-signature refinement in Section 9);
  - the closure barrier against continuous reductions from TI;
  - the norm-torus Hasse failure for TI over Q;
  - the n^{O(p)} reductions between TI over F_p and over F_q.

## No-gos

- Group inclusion as a restriction axis (Section 10).
- Tame/wild as the complexity boundary (Section 1).
- The W[1] clause of the defect-order law for isomorphism, with polynomial parameter dependence (Section 7).
- The number of forms as an order parameter (Section 3).
- Per-instance PORC automorphism counts (Section 12).
- Cohen–Lenstra-weighted counts as a phase detector (Section 12).
- A Siggers-type gap in the invariant-degree ultrametric, unless TI_SL ≡ TI (Section 8).

## Open questions

1. Is every degree-3 irreducible representation of a product of GL's with growing dimensions TI-hard? S_{(2,1)}V and the traceless parts of V⊗V⊗V^* are the first unknown cases. A positive answer would make Theorem 1 an exact trichotomy.
2. Does characteristic-2 isometry of tuples of forms have the complexity of the forms phase?
3. Is monomial tensor isomorphism over fields of size 2^{n^ε} quasi-polynomial?
4. What is the complexity of TI_{n,n,3} over F_q with q given in binary?
5. What is the complexity of OCI for V^{⊗3} ⊕ V^{*⊗3} under GL(V), i.e. the bipartite arity-3 Holant cell? Compare the three cases that Lysikov–Walter leave open (single balanced mixed tensors such as V^{⊗3} ⊗ V^{*⊗3}).
6. Is the TI_H phase locally constant in the invariant-degree ultrametric at any radius?
7. Above the Lazard line, does isomorphism of exponent-p groups of class c ≥ p reduce to TI?
8. In the forms phase over Q, can skew-hermitian quaternionic components make Sha^1 non-trivial?

## Audit notes

An independent check of Sections 1, 2, 3, 7 and 9 led to these changes:
- **Section 2(c).** The earlier claim that Λ^2 loops alone never split was false. It is replaced by explicit counterexamples, checked by computer over F_3.
- **Section 1.**
  - The forms-phase algorithm is randomized and covers tuples of symmetric or skew-symmetric forms, as stated in the cited paper.
  - A standing hypothesis (summands are direct summands of tensor spaces) was added, because "characteristic larger than the degree" is not enough for mixed variance.
- **Section 7.** The conclusion is now limited to fpt reductions with polynomial parameter dependence, and to groups whose order and membership are efficiently computable.
- **Section 9.**
  - Items 2 and 3 are now credited to Cai–Young and Lysikov–Walter. This removes an informal assumption from item 3.
  - The claim that the wall is independent of the edge function was corrected: degenerate edge functions can make every arity easy.
- **Minor.**
  - Section 3: the range of n for the 2^n example was stated, and the consequence bullet is now marked as a heuristic.
  - Section 6: the q^{m^2} bound is credited to Grochow–Qiao.
