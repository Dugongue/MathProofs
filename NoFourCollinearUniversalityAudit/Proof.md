# What three-point-line universality does and does not settle — proofs

Status: informal, not independently audited.

## 0. The statement examined

The statement examined: dualising the point-degree-3 theorem "immediately proves that point-line configurations where every line contains at most 3 points (meaning no 4 points are ever collinear) are ∃K-complete", and this "instantly breaks dozens of open problems in discrete geometry where 'no 4 points collinear' was previously assumed to make the problem easier".

We separate four notions for a finite set of labelled points with a family D of declared 3-subsets (a linear 3-uniform hypergraph):

- **faithful** realisation: the points of each declared triple are collinear on a line ℓ_t, no other point lies on ℓ_t, distinct points and distinct lines (source package, §0). Undeclared collinearities are allowed.
- **4-free faithful** realisation: faithful, and in addition no four of the points are collinear.
- **exact** realisation: the collinear triples of the point set are exactly D (realisation of the simple rank-3 matroid whose nontrivial lines are the members of D).
- **no-four-in-line sets** in the extremal sense: point sets, usually in a grid or in general, with no four collinear, studied for their maximum size or other extremal quantities.

Exact ⇒ 4-free faithful ⇒ faithful. Neither converse holds in general.

## 1. Theorem A is not a no-four-collinear statement

**Proposition 1.1.** Let F be a polynomial system for which the construction S_F of BoundedDegreeConcurrenceUniversality contains at least one wire (every system with at least one variable does). Then every faithful realisation of T_F over every field has four collinear points. So the instances that make Theorem A hard have no 4-free faithful realisation at all.

*Proof.* A wire of S_F has 4 declared points. In T_F it is a virtual line (source, Cor. 1.3 and §2), and in every faithful realisation of T_F its 4 points are distinct and collinear (source, Cor. 1.3). ∎

The hard instances are therefore *empty* as instances of the no-four-collinear problem: they are all "no". Theorem A says nothing about which configurations admit a realisation with at most three points on every line.

**Proposition 1.2 (what the no-four-collinear question really is).** A configuration (P, D) has a 4-free faithful realisation over K iff there is a linear 3-uniform hypergraph D′ ⊇ D on P such that the simple rank-3 matroid on P whose nontrivial lines are the members of D′ has an exact realisation over K.

*Proof.* Given a 4-free faithful realisation (points distinct), let D′ be the set of collinear triples. Two distinct members share ≤ 1 point, since two collinear triples sharing two points would give four collinear points. So D′ is linear, contains D, and the realisation is an exact realisation of D′. Conversely, in an exact realisation of D′ the points are distinct, no four are collinear (four collinear points would give two members of D′ sharing two points), and the line of t ∈ D carries exactly the three points of t; distinct members of D span distinct lines. So it is a 4-free faithful realisation of (P, D). ∎

So 4-free faithful realisability of (P, D) is the existence of an exactly realisable linear extension. Its complexity is the *exactness* problem, which neither the source nor any package cited here settles.

## 2. Oriented data: no belief to break

**Proposition 2.1.** Realisability of order types (chirotopes of rank 3) with no four points collinear is ∃ℝ-complete, and has been since 1988–1991.

*Proof.* The class contains the uniform order types (no three collinear), whose realisability is ∃ℝ-complete by Mnëv's universality theorem and Shor's paper (compendium arXiv 2407.18006, entry CG1, opened; it attributes uniform-case completeness to Mnëv and Shor). Membership in ∃ℝ is the standard sign-condition encoding. ∎

Dually, stretchability of arrangements with only double points (simple arrangements) is ∃ℝ-complete (compendium CG9), so for oriented data "only triple points" or "no 4 concurrent" was never a tractable case.

## 3. Collinearity logic with collinear groups of size three

The compendium (entry L9, opened) defines collinearity logic: conjunctions of atoms COL(x, y, z) and ¬COL(x, y, z) over point variables; the question is satisfiability in the plane. Among its open questions: "Does the problem remain ∃ℝ-complete if each group of collinear points has fixed size?", with the guess that size 6 or 7 should follow from a careful analysis.

**Proposition 3.1.** Let CL₃ be the fragment in which the positive atoms COL(x, y, z) range over a linear family of 3-sets (two positive atoms share at most one variable, so every group of points asserted collinear has size exactly 3). For every infinite field K, satisfiability of CL₃ in K² is many-one equivalent in polynomial time to Th_∃⁰(K), uniformly in K. Over ℝ it is ∃ℝ-complete; over ℚ it is Σ⁰₁-complete.

*Proof.* Upper bound: COL is a determinant equation and ¬COL a determinant inequation.

Lower bound. Take T_F (source, §2): every declared line has 3 points, the declared lines form a linear family, every point is on at least two declared lines, and every declared line misses some point. Let Φ_F be the conjunction of
- COL(a, b, c) for every declared line {a, b, c};
- ¬COL(u, v, p) for every declared line t, every two points u, v ∈ t, and every point p ∉ t.

If T_F is faithfully realised (affinely, using a line at infinity avoiding the finitely many points), Φ_F holds. Conversely let an assignment satisfy Φ_F. For a declared line t = {a, b, c} and any p ∉ t, ¬COL(a, b, p) forces a ≠ b; similarly all three points of t are distinct, so t spans a line ℓ_t, and ¬COL forces every p ∉ t off ℓ_t. Two declared lines t ≠ t′ give distinct lines, since some point of t′ is not in t. Two point labels p ≠ q get distinct points: choose a declared line t ∋ p; if q ∈ t, use ¬COL(p, q, s) for some s ∉ t; if q ∉ t, use ¬COL(p, u, q) with u ∈ t ∖ {p}. So the assignment is a faithful realisation of T_F. Theorem A of the source finishes the proof; the ℚ case is its Corollary 1. ∎

**Credit.** Over ℝ this answer is already implicit in Theorem 2 of Dobler–Kobourov–Mondal–Nöllenburg (arXiv 2411.13985, opened): their rank-3 line representations translate in the same way (their 2-element hyperedges give only negative atoms). What is new here is the explicit link to L9 and the field-uniform form. The first question of L9, universality, has an algebraic answer for faithful realisation spaces at point-degree 3 (MurphysLawAtPointDegreeThree); Mnëv-type semialgebraic universality for CL₃ remains open.

## 4. Point visibility graphs of no-four-collinear sets

**Proposition 4.1.** Let X be a finite point set in K² (K ordered) with no four collinear, and G its visibility graph (compendium CG35). Then {a, c} is a non-edge of G iff there is b ∈ X with a, b, c collinear and b strictly between a and c, and this b is unique. Hence G determines, and is determined by, the set of collinear triples of X together with the middle point of each.

*Proof.* A pair is a non-edge iff the open segment contains a point of X; such a point is collinear with a and c, and two of them would give four collinear points. Each collinear triple {a, b, c} with middle b contributes exactly the non-edge {a, c}. ∎

So recognising visibility graphs of no-four-collinear sets is an *exact* realisation problem for linear 3-uniform hypergraphs with prescribed betweenness. Faithful universality (Theorem A) does not touch it, since the hard faithful instances carry long collinear runs (Proposition 1.1). Its complexity is open as far as we found; Cardinal and Hoffmann's ∃ℝ-completeness for general point visibility graphs (compendium CG35) is not known to survive the restriction.

## 5. Extremal problems are out of reach of any completeness theorem

**Remark 5.1.** The extremal quantities in this area — the maximum number of 3-point lines for n points (orchard problem), the largest no-four-in-line subset of an n × n grid, the largest subset in general position guaranteed in an n-point set with no four collinear, Erdős–Szekeres numbers, the least number of ordinary lines — are for each n a single integer. For each fixed n it is determined by finitely many instances of the first-order theory of ℝ (or by a finite search on the grid), hence decidable by Tarski's theorem. A theorem that a decision problem over all configurations is ∃ℝ-complete or Σ⁰₁-complete says nothing about any one of these integers or about their asymptotics. In particular none of these problems changes status.

## 6. The duality step

**Remark 6.1.** The step "dualise the point-degree-3 theorem to get lines of at most 3 points" is correct but is the content of Theorems A and B of the source package, which are proved in that order (A first, B by duality). Over ℝ the same duality step, for unbounded line size, is Corollary 1 of arXiv 2411.13985 (2024), derived there from its Theorem 2 by point-line duality.
