# Proofs

## Notation

We work in Y(1)^m = C^m with j-coordinates.

**Special subvarieties.** A special subvariety S is described as follows:
- the coordinates are partitioned into *free blocks* and *CM-constant* coordinates;
- the coordinates of each free block are linked pairwise by modular relations Φ_N(x_i, x_j) = 0, and the block contributes one dimension;
- each CM-constant coordinate equals a singular modulus.

So dim S = number of free blocks.

**Weakly special subvarieties.** These are the same, except that constant coordinates may take arbitrary values.

**Defect.** For irreducible Y, ⟨Y⟩ is the smallest special subvariety containing Y, and δ(Y) = dim⟨Y⟩ − dim Y.

**Optimal subvarieties.** Y ⊆ V is optimal in V if δ(Y') > δ(Y) for every irreducible Y' with Y ⊊ Y' ⊆ V. The earlier package UniformAndreOortCountsInModularProductsAndSchottkyLocus (Lemma 1) checked that, for the Lean datum sl_2(Z)^m, these notions agree with the Lean `Special`, `defect` and `Optimal`.

**Two decidable tests on algebraic numbers.**
- (T1) Whether b ∈ Q̄ is a singular modulus. If it is, its degree h(D) bounds |D| effectively (Goldfeld with Gross–Zagier: h(D) ≫ log|D|/loglog|D| with an effective constant), so there are finitely many candidates D to test.
- (T2) Whether b ∈ Isog_a, for a, b ∈ Q̄. By the Masser–Wüstholz isogeny theorem, if E_a and E_b are isogenous then they are isogenous by an isogeny of degree ≤ B(h(a), h(b), [Q(a,b):Q]), with B effective. Test Φ_N(a, b) = 0 for N ≤ B.

## 1. Lemma 1

Let a ∈ Q̄ be non-CM, X ⊂ C^n irreducible over Q̄ of dimension d, and V' = X × {a} ⊂ C^{n+1}.

**(i) Points have defect 1.** Let x ∈ Isog_a^n and p = (x, a). All coordinates of p are isogenous to a, so p lies on the special curve
{(j(g_1τ), …, j(g_nτ), j(τ))}, a single free block.
p is not a CM point, so ⟨p⟩ is that curve and δ(p) = 1.

**(ii) Every V' has defect ≥ 1.** Let S = ⟨V'⟩. The coordinate n + 1 is constant equal to a, which is not CM. So it lies in a free block B₀ of S.

Every coordinate in B₀ is linked to x_{n+1} by a modular relation. Such a coordinate therefore takes finitely many values on V', so it is constant on the irreducible V', and its value is isogenous to a.

Fixing x_{n+1} = a in S fixes the parameter of B₀ up to finitely many choices. So every component of S ∩ {x_{n+1} = a} has dimension (#blocks − 1). Since V' lies in one of them, d ≤ dim S − 1, that is, δ(V') ≥ 1.

**(iii) Defect exactly 1.** If δ(V') = 1, then V' is a whole component of S ∩ {x_{n+1} = a}. Such a component has the form S' × (constants on B₀), where:
- S' carries the remaining free blocks and the CM-constant coordinates of S;
- the B₀-constants lie in Isog_a.

So X is weakly special, and its constant coordinates are CM values or elements of Isog_a.

- If some constant coordinate is CM, then X ∩ Isog_a^n = ∅, because a non-CM curve is never isogenous to a CM curve.
- Otherwise X is Isog_a-special. Choosing one representative coordinate per free block in Isog_a, which is dense in C, shows that X ∩ Isog_a^n is Zariski dense in X. ∎

**Decidability of the dichotomy.** For an explicit X over Q̄:
- compute which coordinates are constant on X, and test their values with (T1) and (T2);
- for each pair of non-constant coordinates, decide whether X projects onto a curve Φ_N = 0. Only N ≤ deg of the projection needs testing, because Φ_N has degree ψ(N) ≥ N in each variable;
- X is Isog_a-special iff dim X equals the number of blocks formed by the relations found, and all its constants lie in Isog_a.

## 2. Theorem 2 (the algorithm)

**Input.** a ∈ Q̄ and X ⊂ C^n irreducible over Q̄.

**Case a CM.** Then Isog_a = CM_K is the set of singular moduli with CM by an order of K = End(E_a) ⊗ Q.

By André–Oort, (X ∩ CM^n)^Zar is the union of the maximal special subvarieties S ⊆ X. Each such S is optimal in X (δ = 0). By the announced `OptimalHeights`, the optimal subvarieties of X are cut out over Z[η] by equations of size ≤ c(b), with η algebraic of size ≤ c(b). That gives a finite, computable list of candidates. For each candidate, decide whether it is special and contained in X: the special test is the dichotomy above with (T1).

Keep those S whose constant coordinates all lie in CM_K, which is decidable by computing the CM field. In each kept S the free blocks contain a dense set of CM_K points, and any S with a constant outside CM_K contains no CM_K points. So the closure is the union of the kept S.

**Case a non-CM.** Recursion on d = dim X.

1. If X has a constant coordinate not in Isog_a, return ∅. This includes constant CM coordinates; test with (T1) and (T2).
2. If X is Isog_a-special, return X.
3. Otherwise δ(V') ≥ 2 by Lemma 1(iii).

   Let p = (x, a) with x ∈ X ∩ Isog_a^n. Among irreducible B with p ∈ B ⊆ V', choose one with δ(B) minimal and, among those, of maximal dimension. Then B is optimal in V', and δ(B) ≤ δ(p) = 1 < δ(V'), so B ≠ V'.

   Now enumerate the computable finite list of sets cut out over Z[η] with size ≤ c(b), with η algebraic of size ≤ c(b). Here b is the size of V' in the explicit model and c(b) = ackermannBound^[12](b + s) from `ModelHeights` / `AnyModelBounds`. For each set, take the irreducible components of its intersection with V' that are proper in V'. These have the form X_Y × {a} with dim X_Y < d, and they include every optimal B found above.

   Return ⋃ (closure for X_Y), computed recursively.

**Correctness.**
- The returned set contains every point of X ∩ Isog_a^n, because each such point lies in some proper optimal B, and B is a listed component.
- The returned set is contained in (X ∩ Isog_a^n)^Zar, because each X_Y ⊆ X.
- The recursion terminates because dimension drops. The base case d = 0 is a point, decided by steps 1–2.

**Model step (weakest).** `AnyModelBounds` takes an explicit ProjectiveModel θ of the level-M cover (3 | M) of size s. For sl_2(Z)^{n+1} we take a model by level-3 modular forms. In it, j is a rational function with integer coefficients of the model coordinates. A polynomial in the j_i with coefficients in Z[η] is then a polynomial in the model coordinates over Z[η] of computable size. Conversely, the candidates returned in the model are translated back to j-coordinates.

Both `Closed` and `Optimal` are taken with respect to the full group Γ, and the Lean `OptimalHeights` is stated with θ of level M but optimality for Γ. So the candidate list concerns Y(1)^{n+1}, as needed. We did not write out the explicit level-3 model. ∎

## 3. Corollary 3

**Scanlon's reduction.**
- Prop. 5.1: for every a, the structure induced on Isog_a from the ring structure is bi-definable with Isog_a^mod. Isog_a^mod has predicates for the weakly special varieties whose constants lie in Isog_a, with parameters from Isog_a.
- Prop. 5.3: Isog_a^mod has quantifier elimination and is strongly minimal.
- Cor. 5.4 (Casanovas–Ziegler, Thm A): (C, Isog_a) is stable.
- Casanovas–Ziegler Cor. 2.2: Th(C, Isog_a) is axiomatised by ACF₀ together with Th(Isog_a^ind).

**Decidability.** Exactly as in Scanlon's Prop. 4.7, we need a computable translation from ring formulas restricted to Isog_a to quantifier-free Isog_a^mod formulas. That proof turns a variety X into a presentation of the Zariski closure of X ∩ Isog_a^n, and Theorem 2 makes this computable.

Quantifier-free sentences of Isog_a^mod with parameters from Isog_a are decidable. Parameters are algebraic numbers with isogeny certificates, and membership in a weakly special variety is an algebraic identity.

So Th(Isog_a^ind) is decidable, and Th(C, Isog_a) is decidable: it is complete and computably axiomatised. ∎

## 4. Corollary 4 (several orbits and CM)

Group a_1, …, a_k into isogeny classes by (T2). CM a's merge into the CM predicate. Take representatives a_1, …, a_k that are pairwise non-isogenous and non-CM.

For a colouring c: {1..n} → {CM, 1..k}, we need the closure of X ∩ ∏_i P_{c(i)}. Put V' = X × {(a_1, …, a_k)}.

**Defect of points.** For a target point p, ⟨p⟩ consists of k special curves, one per class j linking a_j with the coordinates coloured j, times CM points. So δ(p) = k.

**Defect of V'.** As in Lemma 1(ii), the k constant coordinates a_j lie in k distinct free blocks of ⟨V'⟩, so δ(V') ≥ k.

**Equality case.** If δ(V') = k, then X is weakly special. Decide whether every constant has the colour c requires (CM, or isogenous to the right a_j) and whether every free block is monochromatic under c. If yes, X is the closure: each free block contains a dense set of points of the required colour, since CM points and each Isog_{a_j} are dense. Otherwise there are no target points with generic block parameters, and we recurse on the proper subvarieties where blocks degenerate.

The equality case is the one place where this sketch is less detailed than §2. A block that is not monochromatic forces target points into proper weakly special subvarieties. Those are cut out by the same bounded relations together with constant coordinates, which are again among the optimal candidates. So the recursion of §2 applies.

**Strict case.** If δ(V') > k, recurse over proper optimal subvarieties exactly as in §2.

Scanlon's remark after Cor. 5.4 gives stability for finitely many orbits together with CM, and the reduction to computability of these closures. For the language with one predicate per a ∈ Q̄, each sentence mentions finitely many a's. ∎ (sketch)

## 5. Self-check (refutation attempts)

- **Is δ(p) = 1 for every target point?** If some x_i were CM, it could not be isogenous to the non-CM a, so no. Coordinates linked by Hecke correspondences form one block, so ⟨p⟩ is a curve.
- **Could the optimal B through p be V' itself when δ(V') ≥ 2?** No: δ(B) ≤ 1 < δ(V').
- **Could a component of S ∩ {x_{n+1} = a} contain positive-dimensional pieces with non-constant B₀ coordinates?** No: B₀ coordinates are algebraic functions of x_{n+1}.
- **Consistency with Habegger–Pila.** For curves X in Y(1)^n with n ≥ 3 and X Hodge-generic, X ∩ Isog_a^n is finite (an atypical intersection). Our algorithm returns finitely many points in this case, since δ(V') = n + 1 − 1 ≥ 2 and the optimal subvarieties are points.
- **Consistency with Scanlon.** For a transcendental, the heights statement does not apply. Our theorem is only for a ∈ Q̄, which is exactly the case Scanlon left open.
