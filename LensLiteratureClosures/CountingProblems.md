# Counting problems from the literature: group homomorphisms and topological invariants

**Status:** Written proofs, not independently audited.

## Summary

- **Rowell's conjecture.** E. Rowell conjectured that the number of homomorphisms from a link group to a fixed finite solvable group can be computed exactly in polynomial time. This fails for every nonabelian nilpotent group of class 2, for example the dihedral group of order 8, unless FP = #P.
- **Samperton and Weiß.** The same result answers their class-2 question for compact 3-manifolds with torus boundary. Their closed case remains open.
- **Counting surjections.** Counting surjections from finitely presented groups to G is #P-hard exactly when G is nonabelian. This is one of the cases they list as open.
- **Smaller partial answers.**
  - Existence of a nontrivial homomorphism.
  - The perfect-group conjecture of Kuperberg and Samperton.
  - Higher-dimensional untwisted finite-homotopy TQFTs.

## 1. Link groups and class-2 nilpotent targets

**Source.** E. Rowell, *Two paradigms for topological quantum computation*, arXiv:0803.1258, Conjecture 3.2(b): "Suppose G is solvable. Then there is a polynomial algorithm for exact computation of H_L(G)", where H_L(G) = |Hom(π₁(S³∖L), G)|. It is restated as open by Kuperberg and Samperton (arXiv:1707.03811, §5.3), who were "much less confident" in it. Samperton and Weiß (arXiv:2602.02885) ask whether M ↦ #Hom(π₁M, G) is #P-hard for class-2 nilpotent G on 3-manifolds, D8 in particular.

**Status check.** Arxiv listing of the authors through 2026, and the citing discussion in Samperton–Weiß (v2, April 2026). No resolution found. The check was shallow.

**Theorem A.** Let G be a finite nilpotent group of class exactly 2. Computing |Hom(π₁(S³∖L), G)| from a link diagram L is #P-hard under polynomial-time Turing reductions.

**Proof.**
1. By Milnor, π/π₃ = ⟨x₁,…,x_n | [x_i, λ_i], F₃⟩ with λ_i ≡ ∏_j x_j^{lk_ij} modulo F₂. Every homomorphism to a class-2 group factors through π/π₃.
2. Write Z = Z(G), V = G/Z and C = [G,G], with commutator pairing β: V × V → C. Then |Hom(π, G)| = |Z|^n · N_L, where N_L = #{p ∈ V^n : ∏_j β(p_i,p_j)^{lk_ij} = 1 for all i}.
3. Expanding the constraints in characters of C gives N_L = |C|^{−n} Z_M(Γ). Here Γ is the graph with adjacency matrix (lk_ij) ∈ {0,1}, and M_{(p,χ),(q,ψ)} = (χψ̄)(β(p,q)) on V × Ĉ.
4. A direct computation gives (M²)_{(p,χ),(q,ψ)} = |C| · |(p+q)^⊥| · [χψ̄ is trivial on β(p,(p+q)^⊥)], which is nonnegative.
5. Replace each edge uv of a loopless multigraph H by two paths u–w–v. This gives a simple graph H′ with Z_M(H′) = Z_W(H), where W = (M²)^{∘2}.
6. W is connected and non-bipartite. Take x = (0,1) and y = (p,1) with p^⊥ ≠ V. The principal minor at x, y is |C|⁴(|V|²|(2p)^⊥|² − |p^⊥|⁴) > 0, and W_{xy} > 0. So Z_W is #P-hard by the theorem of Bulatov and Grohe.
7. Every simple graph is the linking graph of a polynomial-size link: unknots with one clasp per edge. ∎

**Sanity checks.**
- Hopf link: 40 = 8·5, the number of commuting pairs in D8.
- Knots: |G|, as Eisermann's theorem requires.
- Unlink: 8^n.
- Machine check: a brute-force check of the Milnor-relation count against 2^n·N_L on random linking matrices agrees.

**Rating.** Counterexample to Rowell's Conjecture 3.2(b), assuming FP ≠ #P. Confidence 85%.

For Samperton–Weiß this is a partial answer: it covers compact 3-manifolds with torus boundary. |H²(M; Z(G))| = |Z(G)|^{n−1} is unbounded, as their Theorem 2 says it must be.

**Credits.** Milnor (link groups modulo the lower central series), Bulatov–Grohe (nonnegative partition functions), Goldberg–Grohe–Jerrum–Thurley (the thickening and stretching device).

## 2. Counting surjections

**Source.** Samperton–Weiß §1.6: after their Theorem 1, "similar dichotomy results for the other three flavors of problems are wide open". Flavour (4) is counting surjections.

**Theorem B.** For finitely presented Γ, counting surjections Γ → G is in FP if G is abelian and #P-hard otherwise. The hardness half also holds for right-angled Artin groups and for torsion-free C(1/6) groups. More generally, on any input class closed under free product with ℤ, #Hom(−,G) reduces to #Surj(−,G) with constantly many queries. Such classes include closed 3-manifolds (connected sum with S¹×S²) and links (split union with an unknot).

**Proof.** #Surj(Γ,G) = Σ_{H≤G} μ(H,G) #Hom(Γ,H), and #Hom(Γ * F_k, H) = |H|^k #Hom(Γ,H). Querying Γ * F_k for k = 0,…,d and inverting a Vandermonde matrix in the distinct subgroup orders isolates the term of order |G|. That term is #Hom(Γ,G), which is #P-hard by Samperton–Weiß Theorem 1 and Corollary 1.1.1. For abelian G, Möbius inversion over the subgroup lattice together with Smith normal form gives FP. ∎

This is the separation of mixtures in [../ProblemClassesOverACommonDomain](../ProblemClassesOverACommonDomain). **Rating:** closed, 92%.

## 3. Existence of a nontrivial homomorphism (partial)

**Source.** Samperton–Weiß §1.6, flavour (1).

**Proposition.** If G is solvable, deciding whether Γ has a nontrivial homomorphism to G is in P whenever H₁(Γ) is computable, for example for finite presentations.

**Proof.** A nontrivial solvable image has a nontrivial abelian quotient, so Γ maps onto ℤ/p for some prime p dividing |G|. By Cauchy's theorem ℤ/p ≤ G, so the converse also holds. Smith normal form decides it. ∎

Together with Kuperberg–Samperton (NP-complete for nonabelian simple G), the open case is nonsolvable G that is not simple. **Rating:** partial, 95%.

## 4. Perfect targets on homology spheres (partial)

**Source.** Samperton, thesis arXiv:1805.09275 §7.3: "we conjecture that Theorem 1 holds for Q(M,G) when G is finite and perfect".

**Proposition.** Let M be an integer homology 3-sphere and P = G_per.
1. H(M,G) = H(M, P/Z(P)).
2. Surjections onto P correspond bijectively to surjections onto P/Z(P).
3. Hence the conjecture holds, in its parsimonious form, for every quasisimple G.
4. If P/Z(P) ≅ S^k with S simple, then #H(M,G) = #H(M,S)^k is #P-hard.

**Proof.** For central A, H¹(π₁M; A) = 0 and H²(π₁M; A) ↪ H²(M; A) = 0, so every homomorphism to P/A lifts uniquely. A lift of a surjection is a surjection because P is perfect. By Grün's lemma, P/Z(P) has trivial centre. ∎

**Rating:** partial, 90%. Centreless perfect groups with non-central chief factors remain open.

## 5. Higher-dimensional untwisted finite-homotopy TQFTs (partial, sketch)

**Source.** Bridges–Samperton, arXiv:2503.02945 §3.2: similar dichotomies "should be possible for … Dijkgraaf–Witten theories in arbitrary dimension".

**Claim.** Let Y be π-finite with homotopy below degree D. On closed triangulated manifolds of a fixed dimension d ≥ 2D+3, M ↦ h Map(M,Y) is in FP if every component of Y is an H-space, and #P-hard otherwise.

**Sketch.**
- Probes X of dimension k ≤ D+1 embed in the boundary of a (k+1)-neighbourly cyclic polytope.
- Take the double of a regular neighbourhood. Its relative cells lie in dimensions ≥ D+1, so the mapping-space cardinality is unchanged.
- Apply the counting dichotomy for finite homotopy types ([../ProblemClassesOverACommonDomain](../ProblemClassesOverACommonDomain)), which is itself unaudited.

For finite groups and d ≥ 4 the statement reduces to Samperton–Weiß Theorem 1. Twisted theories are not covered. **Rating:** partial, 70%.

## 6. Minor remark

When Γ is given by a multiplication table, #Hom(Γ,G) is in FP for every fixed finite G with no cohomological hypothesis. Γ has a generating set of at most log₂|Γ| elements, so there are at most |Γ|^{log₂|G|} candidate images, each checked in polynomial time. This is folklore and is recorded because Samperton–Weiß §1.4 states a bounded-H² version.

## No-gos and open questions

- The Faben–Jerrum conjecture is resolved (Bulatov–Kazeminia, STOC 2022).
- Closed 3-manifolds with class-2 targets remain open. For torsion-free H₁ the D8 count is 2^b times the number of pairs (a,b) with T(·,a,b) = 0, for the triple cup-product form T. Equivalently, it counts pairwise orthogonal triples of an alternating map. Its hardness is open.
- Rowell's conjecture for class ≥ 3 nilpotent or non-nilpotent solvable G (for example S₃) on links remains open.
- The exact complexity of Dyer and Richerby's Strong Balance was not resolved.
- Rowell's Conjecture 3.2(a), an FPRAS for every G, already fails unless NP = RP, by Kuperberg–Samperton's knot results for simple groups.
