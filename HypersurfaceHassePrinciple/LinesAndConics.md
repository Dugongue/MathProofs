# Part 4: the hexagon:2612.00539 / hexagon:2612.00619 bridge, and a Darmon-point route

The target is a smooth projective hypersurface (fallback: a smooth complete intersection) over Q with X(A_Q)^{et,Br} nonempty and X(Q) empty.

**Verdict.** The bridge gives a neighbouring theorem about schemes of lines and conics. That theorem is already in hexagon:2612.00619. Nothing transfers to rational points of the hypersurface. The Darmon-point route is dead for a topological reason. Both routes end at the same obstruction: controlling rational points of a complete intersection off a subvariety embedded in it.

## Sources

**Read in full or at the cited statements.**
- hexagon:2612.00619 (hexagon:2612.00619): Theorems 1.1, 1.2, 2.1, 5.1 with proof, 6.1 with proof, Corollary 6.2, Theorems 7.1, 20.1 with proof, 26.1 with proof.
- hexagon:2612.00539 (hexagon:2612.00539): Section 8.1, the statement and constructions 8.1.1 to 8.1.3.
- Smeets, arXiv 1409.6706: Section 4 and the appendix (abc implies orbifold Mordell).
- Poonen–Voloch, "Random Diophantine equations", Remark 3.7.

**Cited without reading.**
- Darmon–Granville 1995: finiteness of primitive solutions of Ax^p + By^q = Cz^r when 1/p + 1/q + 1/r < 1. Cited from memory.
- Colliot-Thélène–Skorobogatov–Swinnerton-Dyer 1997, Proposition 1.1: two double fibres imply the variety is not simply connected. Read only as Smeets quotes it.
- Sarnak–Wang 1995: degree 1130 in P^4, conditional on Lang. Read only through Smeets and Poonen–Voloch.
- Poonen 2001, Progress in Mathematics 199: not obtained. Its content is unverified.

## 1. Target (a): lines and conics. A neighbouring theorem, already in hexagon:2612.00619

**Proposition A (unconditional).** Let V be a nice variety over Q (smooth, projective, geometrically integral) with V(A_Q)^{et,Br} nonempty and V(Q) empty. Examples: Poonen's threefold (Ann. Math. 2010) and the Harpaz–Skorobogatov surface (2014).
1. **Lines.** There are N ≥ 5 and, for every sufficiently large d, a smooth degree-d hypersurface H ⊂ P^N_Q such that:
   - F_1(H) ≅ V and the universal line is V × P^1;
   - K_H is ample, Pic of H over Q-bar is Z, and the geometric fundamental group is trivial.

   So the Fano scheme of lines of a smooth hypersurface can fail étale Brauer–Manin.
2. **Conics.** For every quadratic form Q on the coordinates there are smooth hypersurfaces H' ⊂ P^N_Q, with distinct rational points p and q, whose whole two-point degree-two evaluation fibre at (p, q) is isomorphic to V.

**Proof.**
1. hexagon:2612.00619, Theorem 2.1, with W = V and K = Q. The isomorphism F_1(H) ≅ V is an isomorphism of schemes over Q. The sets X(A)^{et,Br} and X(Q) depend only on the Q-scheme X. Hence F_1(H)(A)^{et,Br} is nonempty and F_1(H)(Q) is empty.
2. hexagon:2612.00619, Theorem 5.1, with W = V. ∎

**This is prior art in hexagon:2612.00619.**
- Corollary 6.2: smooth projective varieties with different Brauer obstructions occur as conic fibres.
- Theorem 20.1: a fixed hypersurface whose degree-two fibres have étale-BM adelic points, with a c.e.-complete rational-point test. This assumes the existence of a Diophantine definition of Z in Q (Bhargava–Burungale).
- Theorem 26.1: the scheme of lines has an étale-BM adelic point and a zero-cycle of degree one. Rational-line existence on smooth hypersurfaces is many-one equivalent to Hilbert's tenth problem over Q, so it is undecidable given Bhargava–Burungale.

hexagon:2612.00539 is not needed for (a).

**Proposition A' (the literal fusion).** Let Y and j : A → Y be as in hexagon:2612.00539, Section 8.1, where A is y^2 = x^3 − 2. Fix D ≥ 4. There is a smooth hypersurface H ⊂ P^N_Q containing Y with the following properties.
- K_H is ample, geometric Pic is Z, and the geometric fundamental group is trivial.
- For 4 ≤ e ≤ D and every pair x, y ∈ A(Q), the coarse two-point evaluation fibre of genus-zero degree-e stable maps to H over (j(x), j(y)) is isomorphic to the corresponding fibre for Y.
- Consequently each fibre has an adelic point surviving étale Brauer–Manin descent and a zero-cycle of degree one.
- Assuming Bhargava–Burungale, for the computable marks P_i: the fibre has a rational point if and only if i E j, a universal c.e. equivalence relation. Hence whether such a fibre has a rational point is undecidable.

**Proof.**
1. Apply hexagon:2612.00619, Theorem 7.1, to S = Y in the projective embedding hexagon:2612.00539 uses, with n = 2 marks.
2. This gives an isomorphism of stacks M_{0,2}(Y,e) → M_{0,2}(H,e), compatible with the evaluation maps to P^N × P^N.
3. Isomorphic Deligne–Mumford stacks have isomorphic coarse spaces (Keel–Mori). The evaluation maps descend uniquely, because the target is a scheme.
4. Y × Y → H × H → P^N × P^N are closed immersions, hence monomorphisms. So the fibre over a point of Y × Y is the same scheme whether it is computed over Y × Y, over H × H or over P^N × P^N.
5. The remaining properties are hexagon:2612.00539, Section 8.1(2)–(3). ∎

**Limits of the fusion.**
- The degree range is 4..D, with D fixed before d. It is not "every degree ≥ 4": Theorem 7.1 fixes D first.
- Manin R-equivalence (hexagon:2612.00539, Section 8.1(1)) does not transfer. It uses rational curves of every degree, and hexagon:2612.00619, Section 6 states explicitly that curves of unbounded degree are not controlled.
- The fibres need not be smooth or irreducible, so the étale-BM statement is the one for proper schemes (hexagon:2612.00619, proof of Theorem 20.1). Proposition A gives a nice variety, which is cleaner.

## 2. Target (b): rational points of the hypersurface. Dead; the obstruction

**Conic version.** The marks p and q are rational points of H (hexagon:2612.00619, Theorems 1.1 and 5.1). So H(Q) is nonempty by construction. Dead immediately.

**Line version.** H contains S = V × P^1. So H(A_Q) is nonempty, and S(Q) is empty because V(Q) is empty. Whether H(Q) is empty is entirely a question about rational points of H outside S.

**Lemma B (what the embedding does give).** Let C ⊂ P^N_Q be closed with C(A_Q) nonempty and C(Q) empty. Let H ⊇ C be a smooth hypersurface with dim H ≥ 3. Then:
- H(A_Q)^{et,Br} = H(A_Q), which is nonempty;
- H fails the Hasse principle if and only if H(Q) contains no point outside C.

**Proof.**
1. C(A_Q) ⊆ H(A_Q), so H(A_Q) is nonempty.
2. The equality H(A_Q)^{et,Br} = H(A_Q) is the Lefschetz reduction: Poonen, *Rational Points on Varieties*, Theorem 8.6.12, as logged by Part 1.
3. H(Q) ∩ C = C(Q) = ∅. ∎

So the embedding supplies **uniform local solvability** for every member of the linear system |I_C(d)|, and nothing else. C may be as small as a Selmer cubic curve, which may be useful to Part 3.

**Why the hexagon:2612.00619 machinery cannot control H(Q) outside C.**
1. **Theorem 7.1 is a statement about curves.** It identifies M_{0,n}(H,e) only for e ≥ 1. The degree-zero stack is M_{0,n}(H,0) = H × M̄_{0,n} for n ≥ 3, and equality there would force H = S. A smooth hypersurface is never the given S unless S is itself one, in which case nothing is gained. Rational points of a variety of general type need not lie on any rational curve. So no statement about stable maps of positive degree constrains H(Q).
2. **The choice of H gives no control over rational points.** H is a general rational member of the affine space H_0 + H^0(I_T(d)), with T the union of S and the fat points (hexagon:2612.00619, Sections 5 and 6). The members through a rational point x ∉ S form an affine hyperplane Λ_x, which is proper because I_T(d) is globally generated off T for large d.

   The requirement H(Q) ⊆ S is: choose a rational parameter outside the countable union of all Λ_x, x ∈ P^N(Q) \ S. Over Q a countable union of hyperplanes can contain every rational point, so neither Baire category nor a dimension count says anything. Hilbert irreducibility does not apply either: the universal hypersurface over the parameter space has fibres of dimension N − 1, not finite fibres.

   hexagon:2612.00619, Theorem 6.1(2) removes geometric rational curves of degree ≤ D outside S. That controls curves, not points.
3. **Conjecturally the statement is true but out of reach.** Poonen–Voloch (Remark 3.7) predict Hasse failures among hypersurfaces with d > n + 1, and say no unconditional example is known for any such (d, n) with n ≥ 3. The most one could get conditionally:
   - Bombieri–Lang plus making Exc(H) ⊆ S would give H(Q) \ S finite.
   - Even then a finite set depending on H would remain. Removing it needs a uniformity statement, of Sarnak–Wang or Caporaso–Harris–Mazur type.

   The route is therefore at least as hard as Sarnak–Wang's and uses Lang just as they do.

**Obstruction, in one paragraph.** hexagon:2612.00619 prescribes the functor of genus-zero stable maps of positive degree on a smooth hypersurface H containing a chosen S. Rational points of H are degree-zero data, invisible to that functor. The only point-level conclusion is H(Q) ⊇ S(Q) together with local solvability inherited from S. The members of the linear system are parametrized by an affine space over Q. Excluding the rational points of H outside S amounts to finding a rational parameter outside a countable union of hyperplanes, and no method over a number field does that. Doing so is exactly the problem of producing a hypersurface Hasse failure inside the locally soluble family |I_S(d)|. The bridge reduces the target to itself, plus free local solvability.

## 3. Second target: Darmon points instead of Campana points. Dead; what is missing

**Proposition C (topological kill).** Let X be smooth, projective and geometrically connected over a number field, with X-bar simply connected. Let f : X → P^1 be surjective with geometrically connected generic fibre. Let m_i be the classical multiplicity (the gcd of component multiplicities) of the fibre over P_i.

Then the orbifold fundamental group of (P^1; (P_i, m_i)) is trivial. Equivalently, at most two m_i exceed 1, and those are coprime. So the Darmon orbifold base is spherical, never hyperbolic, and its Darmon points are not finite.

**Proof sketch** (Smeets Section 4, citing Colliot-Thélène–Skorobogatov–Swinnerton-Dyer Proposition 1.1, for the double-fibre case).
1. Suppose the orbifold group is nontrivial. Then the orbifold is good (not P^1 with one cone point, nor with two unequal ones). So there is a connected Galois cover C → P^1 over Q-bar of degree > 1, ramified over P_i with index exactly m_i (a compactified orbifold universal or Galois cover).
2. Near a component of the fibre over P_i with multiplicity n and m_i | n, the normalization of X ×_{P^1} C is étale over X. This is Abhyankar's lemma: locally s^{m_i} = u t^n with u a unit.
3. Connectedness of the generic fibre of f makes this cover connected. So it is a nontrivial finite étale cover of X-bar, a contradiction. ∎

**The point.** This very cover is the mechanism of Darmon–Granville: Chevalley–Weil twists of C have genus ≥ 2, and Faltings applies to them. So finiteness of Darmon points and geometric simple connectivity exclude each other. Part 3 reached the same kill independently (Part 3, T2).

**Proposition D (no fibration at all on the target class).** Let X be a smooth complete intersection of dimension ≥ 3 in P^N over a field. Then X admits no nonconstant morphism to a curve.

**Proof.**
1. By Lefschetz (Grothendieck, SGA 2), Pic X = Z·H.
2. Let f : X → B be nonconstant to a curve B, and let L be ample on B. Then f^*L is nonzero and effective, so f^*L = kH with k > 0, which is ample.
3. f^*L is trivial on every fibre, and the fibres have dimension ≥ 2 > 0. An ample bundle cannot be trivial on a positive-dimensional subvariety, a contradiction. ∎

Rational maps (pencils with base locus) remain possible. Part 3's T1 excludes those to curves of genus ≥ 1.

**Illustration: a pencil gives Campana, not Darmon.** Take F = G^p + K^q + J^r with deg pG = deg qK = deg rJ.
- It defines a rational map X ⇢ P^1, t = G^p / J^r.
- A rational point x gives a solution (G(x), K(x), J(x)) of a^p + b^q + c^r = 0 that need not be primitive. Common factors are allowed, and non-primitive solutions are infinite by scaling. So Darmon–Granville says nothing.
- After blowing up the base locus {G = K = J = 0}, the exceptional divisors are multiplicity-one components of the special fibres. The gcd becomes 1 while the minimum multiplicity stays > 1. This is precisely Campana's notion.
- F is also singular along the base locus when N ≥ 3 (Part 3).

**What exactly is missing.**
1. **The arithmetic input.** Finiteness of Campana orbifold points on a Campana-hyperbolic orbifold (P^1, Δ) over a number field. Smeets uses Δ = Σ (1/2)P_i with at least five points: values of the fibration that are squarefull at the relevant primes.
   - Over number fields this is open (to my knowledge).
   - It follows from abc (Smeets, appendix, after Elkies).
   - It is proved over function fields (Kebekus–Pereira–Smeets, arXiv 1905.02795; see Part 1).
   - Darmon finiteness cannot replace it, by Proposition C.
2. **The geometric step.** Even with orbifold Mordell, Smeets' and Kebekus–Pereira–Smeets' output is a fourfold fibred over P^1, a fibre product with a Châtelet family. By Proposition D it is not a complete intersection of dimension ≥ 3. Making it one means embedding it, and that is target (b) again: control of rational points off an embedded subvariety.

So the hypersurface target needs a Lang-type input even granting abc.

## What is proved, what is not

**Proved here, given the cited theorems.** Propositions A, A', C and D, and Lemma B. A and A' are corollaries of hexagon:2612.00619 (and hexagon:2612.00539), and A is stated there in substance. C is classical. D is elementary.

**Not proved.** Any hypersurface or complete-intersection Hasse failure. That stays open, as Poonen–Voloch Remark 3.7 and Poonen's book state.

**Weakest step.** The claim that no unconditional finiteness of Campana points on a hyperbolic (P^1, Δ) over Q is known: a literature check from memory, not a sourced search. Second weakest: the content of Poonen 2001 (Progress in Mathematics 199), which was not obtained.
