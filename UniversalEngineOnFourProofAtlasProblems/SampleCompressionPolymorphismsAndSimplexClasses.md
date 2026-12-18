# Sample compression through polymorphisms and linear classes: a dichotomy, and a 15-point class with no proper unlabeled scheme

**Status of the ProofAtlas problem (rank 213, Sample Compression Conjecture): open.** We do not solve it. We prove the results below.

## Results

| # | Statement | Status | Inputs |
|---|---|---|---|
| 1 | Polymorphism dichotomy. A class closed under coordinatewise AND, OR or majority has an unlabeled compression scheme of size equal to its VC dimension d. A class closed under minority (x⊕y⊕z) has a proper labeled scheme of size d. Every other Boolean class has only essentially unary polymorphisms, and the conjecture for that remaining family is equivalent to the full conjecture, with d replaced by d+1. | PROVED. The AND and OR cases are KNOWN (Helmbold–Sloan–Warmuth). | Post's classification of minimal Boolean clones |
| 2 | For every k ≥ 4, the simplex class H_k has **no proper unlabeled sample compression scheme of any size**. H_k is the class of all 2^k linear functionals on the 2^k − 1 nonzero vectors of F_2^k, and its VC dimension is k. The obstruction uses only samples on one or two points. The same holds for every class with a restriction isomorphic to H_4 (15 points, 16 concepts, VC dimension 4). | PROVED | none (linear algebra over F_2) |
| 3 | Let k be a natural number. H_k has a proper unlabeled scheme of some size if and only if it has one of size k. Both conditions are equivalent to the existence of a "non-clashing map" on independent sets. | PROVED | none |
| 4 | For k ≤ 3, H_k has a proper unlabeled scheme of size k. For k = 3 the scheme is explicit: the compressed set W is decoded as v ↦ Tr(v/ΣW) over GF(8). Consequently every affine class (a coset of a binary linear code) of VC dimension at most 3 has a proper unlabeled scheme of size equal to its VC dimension. | PROVED | the inversion symmetry of GF(8) |
| 5 | Exact threshold. Proper unlabeled compression of H_k is possible if and only if k ≤ 3, and when possible it has size exactly k. | PROVED (combination of 2, 3 and 4) | |

All proofs are by hand. The C++ programs beside this file are sanity checks only (see "Enumeration-only data").

---

## 0. Definitions

**Classes and samples.** A *concept class* C on a domain X is a set of functions X → {0,1}. A *C-realizable sample* is a pair (Y, s) with Y ⊆ X finite and s = c|_Y for some c ∈ C. C *shatters* Y if C|_Y = {0,1}^Y. The *VC dimension* VC(C) is the largest size of a shattered set.

**Compression schemes.**
- A *labeled scheme of size k* consists of a compressor κ and a reconstructor ρ. The compressor κ sends each realizable sample (Y, s) to a labeled subsample (T, s|_T), with T ⊆ Y and |T| ≤ k. The reconstructor ρ sends a labeled subsample to a function X → {0,1}. The requirement is ρ(κ(Y,s))|_Y = s.
- An *unlabeled scheme of size k* is the same, except that κ(Y,s) = T ⊆ Y is a bare set and ρ(T) depends on T alone.

  This is the compressor/reconstructor definition of Ben-David–Litman and of Chalopin–Chepoi–Moran–Warmuth (arXiv 1812.02099). It is weaker than Kuzmin–Warmuth "representation maps" (injective maps from C to sets), so a nonexistence result for it is stronger.
- A scheme is *proper* if every reconstructed hypothesis ρ(T) lies in C.

**Polymorphisms.** An operation g: {0,1}^m → {0,1} is a *polymorphism* of C if C is closed under applying g coordinatewise to any m members of C. The operations used below are:
- AND (∧) and OR (∨);
- maj(x,y,z), the majority of three bits;
- min(x,y,z) = x⊕y⊕z, minority;
- the two constants.

An operation is *essentially unary* if it depends on at most one argument.

**Universal Engine notions used.** These come from the public repository Dugongue/MathProofs, folders `UniversalEngineTransfer` and `UniversalEngineDiscovery`.
- A *quantified transfer* is a statement of the form "for every profile there is a choice". Here the profile is a sample and the choice is a compressed set. The Transfer package treats such statements by exact matching: a forced bijection between choices and outcomes.
- From the Discovery package we use *counting of affordable subsets*. When the number of affordable subsets of questions equals the number of possible answers, every strategy is forced to be a bijection. A small *finite counterexample witness* then certifies that no strategy exists.

Theorem 2 is an instance of both. On each 2-point sample the four subsets must match the four labelings bijectively. A global count of "arcs" then forces a rigid structure, and linear algebra refutes it. The refuting witness is the set of samples of size at most 2.

---

## 1. Polymorphism dichotomy (PROVED; the AND/OR part is KNOWN)

**Theorem 1.** Let C be a nonempty class on X with VC(C) = d < ∞.

(a) *(KNOWN: Helmbold, Sloan, Warmuth, "Learning nested differences of intersection-closed concept classes", Machine Learning 1990; Floyd–Warmuth 1995.)* If ∧ is a polymorphism, C has an unlabeled scheme of size d. It is proper when X is finite. By complementation the same holds for ∨.

(b) If maj is a polymorphism, C has an unlabeled scheme of size d. It is proper when X is finite.

(c) If minority is a polymorphism, C has a proper labeled scheme of size d.

(d) Suppose none of ∧, ∨, maj, minority and the constants is a polymorphism. Then every polymorphism of C is essentially unary (KNOWN, Post 1941: every Boolean clone either contains one of these six operations or consists of essentially unary operations; see e.g. Barto–Krokhin–Willard, "Polymorphisms, and how to use them", 2017).

(e) Universality of the remaining case. Let R = {100, 010, 001} on three new points, and let C × R be the class on X ⊔ {1,2,3} of functions equal to c on X and to r on the new points. Then C × R has only essentially unary polymorphisms and VC(C × R) = d + 1. A (proper, labeled or unlabeled) scheme of size k for C × R restricts to one of size k for C.

Constant polymorphisms only say that the all-0 or all-1 function lies in C. They give nothing, so the method covers exactly cases (a)–(c).

*Proof.*

(a) Write concepts as subsets. Fix a realizable sample (Y, s) with positive set P = s^{-1}(1).

1. C|_Y is a finite class on the finite set Y and is closed under ∩. Let cl_Y(A) be the intersection of all members of C|_Y containing A. This is a member of C|_Y, nonempty because s is realizable.
2. Choose a minimal T ⊆ P with cl_Y(T) = cl_Y(P), and set κ(s) = T.
3. *T is shattered.* For t ∈ T, minimality gives t ∉ cl_Y(T∖{t}). Hence for T' ⊆ T we get cl_Y(T') ∩ T = T', so C|_Y shatters T and |T| ≤ d.
4. *Reconstruction.* Let ρ(T) be the intersection of all c ∈ C with T ⊆ c (X itself if there are none).
5. *Positives are kept.* If c ⊇ T then c|_Y ⊇ cl_Y(T) ⊇ P.
6. *Negatives are excluded.* The concept c* realizing s contains P ⊇ T, so ρ(T) ⊆ c* and every negative point of Y is excluded.
7. If X is finite, ρ(T) is a finite intersection, so it lies in C.

(b) Fix c0 ∈ C and set C' = {c ⊕ c0 : c ∈ C}.
1. For a, b ∈ C we have maj(a, b, c0) ⊕ c0 = (a⊕c0) ∧ (b⊕c0). Check coordinatewise: where c0 = 0 both sides equal a∧b; where c0 = 1 both sides equal ¬a∧¬b.
2. So C' is ∧-closed. XOR with c0 relabels values coordinatewise, so VC(C') = d.
3. Apply (a) to the sample s ⊕ c0|_Y and output its set T.
4. The reconstructor knows c0 and outputs ρ'(T) ⊕ c0. This is still unlabeled, because T consists of the points where s differs from c0.

(c) Fix c0 ∈ C and let V = C ⊕ c0.
1. min(a, b, c0) ⊕ c0 = (a⊕c0) ⊕ (b⊕c0). So V is closed under ⊕ and contains 0; it is an F_2-linear space of functions.
2. For a realizable (Y, s), the space V|_Y has some dimension r. It has an information set B ⊆ Y with |B| = r: restriction to B is a bijection V|_Y → {0,1}^B. So B is shattered and r ≤ d.
3. Store (B, (s⊕c0)|_B). Reconstruct some fixed v ∈ V with v|_B equal to the stored labels, and output v ⊕ c0 ∈ C.
4. Because B is an information set of V|_Y, every such v agrees with s ⊕ c0 on Y.

(d) This is Post's classification, quoted.

(e) Polymorphisms.
1. Each of ∧, ∨, maj, minority and the constants leads out of R:
   - ∧(100, 010) = 000 and ∨(100, 010) = 110;
   - maj(100, 010, 001) = 000 and min(100, 010, 001) = 111;
   - the constants give 000 and 111.
   None of these lies in R.
2. A polymorphism of C × R, applied to concepts and read on the new points, is a polymorphism of R. So none of the six is a polymorphism of C × R, and (d) applies.

VC dimension.
1. VC(R) = 1: R shatters each singleton, but on any pair it misses 11.
2. If S ⊆ X ⊔ {1,2,3} is shattered by C × R, then S ∩ X is shattered by C and S ∩ {1,2,3} by R. Conversely the union of a C-shattered set and an R-shattered set is shattered.
3. Hence VC(C × R) = d + 1.

Restriction.
1. Fix r0 ∈ R. A C-realizable sample on Y ⊆ X is C×R-realizable.
2. Compress it with the scheme for C × R, and restrict the reconstructed hypothesis to X.
3. Properness is preserved, because (C × R)|_X = C. ∎

**Consequence.** Polymorphisms settle compression completely for the four tractable Schaefer types, and are powerless beyond them. The residual family "essentially unary polymorphisms" is already as hard as the whole conjecture.

Theorems 2–5 show that the minority case (c) is genuinely different from (a) and (b). There a proper unlabeled scheme exists for VC dimension ≤ 3 and fails at every size for VC dimension 4.

---

## 2. The simplex class has no proper unlabeled scheme for k ≥ 4 (PROVED)

**Definition.**
- For k ≥ 1 let P_k = F_2^k ∖ {0}, with n = |P_k| = 2^k − 1. For a ∈ F_2^k let f_a(x) = ⟨a, x⟩ = Σ a_i x_i (mod 2).
- The *simplex class* is H_k = {f_a : a ∈ F_2^k} on the domain P_k, with |H_k| = 2^k. Its members, as words of length n, are the codewords of the binary simplex code.
- VC(H_k) = k. A basis is shattered, and no k+1 points are shattered because |H_k| = 2^k.
- Any two distinct points p, q ∈ P_k are linearly independent, so every pair is shattered.

**Theorem 2.** For k ≥ 4, H_k has no proper unlabeled sample compression scheme, of any size.

*Proof.* Suppose (κ, ρ) is a proper unlabeled scheme for H_k.

*Step 0 (normalisation).*
1. Let c0 = ρ(∅) ∈ H_k. H_k is closed under ⊕ c0, and realizable samples on Y correspond bijectively under s ↦ s ⊕ c0|_Y.
2. So κ'(Y, s) = κ(Y, s ⊕ c0|_Y) and ρ'(T) = ρ(T) ⊕ c0 is again a proper unlabeled scheme, and ρ'(∅) = 0.
3. Rename it (κ, ρ).

*Step 1 (singletons).*
1. Let p ∈ P_k. The sample on Y = {p} with label 1 is realizable, so κ returns ∅ or {p}.
2. ρ(∅) = 0 has value 0 at p, so κ returns {p}, and ρ({p}) = f_{a_p} with ⟨a_p, p⟩ = 1.
3. In particular a_p ≠ 0, so f_{a_p} takes the value 1 at exactly 2^{k−1} points of P_k, one of which is p.

*Step 2 (pairs: a forced matching).*
1. Let p ≠ q and Y = {p, q}. All four labelings of Y are realizable.
2. Since ρ(κ(s))|_Y = s, the map s ↦ κ(s) is injective from these four samples into the four subsets of Y. It is therefore a bijection.
3. Hence the four patterns ρ(T)|_Y, for T ⊆ Y, are pairwise distinct.
4. In particular ρ({p})|_Y = (1, ⟨a_p, q⟩) differs from ρ({q})|_Y = (⟨a_q, p⟩, 1). This says ⟨a_p, q⟩ and ⟨a_q, p⟩ are not both 1.

*Step 3 (counting: the matching is a tournament).*
1. Count ordered pairs (p, q) with p ≠ q and ⟨a_p, q⟩ = 1. By Step 1 there are n(2^{k−1} − 1) = n(n−1)/2 of them.
2. By Step 2 each of the n(n−1)/2 unordered pairs contributes at most one.
3. Hence each contributes exactly one:

   ⟨a_p, q⟩ + ⟨a_q, p⟩ = 1  for all p ≠ q in P_k,  and  ⟨a_p, p⟩ = 1.  (∗)

*Step 4 (linear algebra).* Let L = {u, v, u+v} be the three nonzero points of a 2-dimensional subspace, and put σ = a_u + a_v + a_{u+v}.
- For p ∈ P_k ∖ L, (∗) gives ⟨σ, p⟩ = Σ_{x∈L} (1 + ⟨a_p, x⟩) = 3 + ⟨a_p, u + v + (u+v)⟩ = 1.
- For p = u, (∗) gives ⟨σ, u⟩ = 1 + (1 + ⟨a_u, v⟩) + (1 + ⟨a_u, u+v⟩) = 1 + ⟨a_u, u⟩ = 0. The same holds for v and u+v by symmetry.

So the nonzero zeros of the linear form ⟨σ, ·⟩ on F_2^k are exactly the three points of L.
1. Since k ≥ 3, some point of P_k lies outside L, so σ ≠ 0.
2. A nonzero linear form has exactly 2^{k−1} − 1 nonzero zeros. Hence 2^{k−1} − 1 = 3, so k = 3.
3. This contradicts k ≥ 4. ∎

**Corollary 2.1.** Let C be any class with C|_Y isomorphic to H_k (k ≥ 4) for some Y ⊆ X, up to renaming points. Then C has no proper unlabeled scheme. In particular, for every k' ≥ 4, H_{k'} contains such a restriction: take Y to be the nonzero points of a 4-dimensional subspace.

*Proof.* A proper unlabeled scheme for C, applied to samples on subsets of Y, with reconstructions restricted to Y, is a proper unlabeled scheme for C|_Y. For H_{k'}, restricting the functionals to a 4-dimensional subspace U gives all functionals on U. ∎

**Remarks.**
1. The contrast is total. H_4 has a proper *labeled* scheme of size 4 (Theorem 1(c)), and every finite class trivially has an improper labeled one. Yet no proper *unlabeled* scheme exists at any size, and the failure is visible on samples of at most two points.
2. Previously recorded failures of proper unlabeled compression concerned size exactly d. An example is positive halfspaces in the plane (VC dimension 2) at size 2, as reported in Chepoi–Knauer–Philippe, "Labeled sample compression schemes for complexes of oriented matroids", arXiv 2110.15168.
3. Step 3 is an exact-count argument and Step 2 a forced bijection: the "count affordable subsets / forced matching" pattern of the Universal Engine.

---

## 3. Reduction to a non-clashing map (PROVED)

Call W ⊆ P_k *independent* if it is linearly independent over F_2; then |W| ≤ k. A *non-clashing map* for H_k assigns to each independent W a vector ψ(W) ∈ F_2^k with ψ(∅) = 0, such that:

for every independent B, the map W ↦ (⟨ψ(W), b⟩)_{b∈B} on subsets W ⊆ B is a bijection 2^B → {0,1}^B.  (NC)

Since both sides have 2^{|B|} elements, (NC) is equivalent to the condition below:

for all W ≠ W' with W ∪ W' independent, f_{ψ(W)} and f_{ψ(W')} differ somewhere on W ∪ W'.

**Theorem 3.** For each k ≥ 1 the following are equivalent:
- (i) H_k has a proper unlabeled scheme (of some size);
- (ii) H_k has a proper unlabeled scheme of size k;
- (iii) a non-clashing map exists.

*Proof.*

(ii) ⇒ (i) is trivial.

(i) ⇒ (iii).
1. Normalise ρ(∅) = 0 as in Step 0, and set ψ(W) = the vector a with ρ(W) = f_a.
2. Let B be independent. Then B is shattered, so all 2^{|B|} labelings of B are realizable.
3. As in Step 2, κ maps them injectively, hence bijectively, onto the subsets of B, and ρ(κ(s))|_B = s. This is (NC).

(iii) ⇒ (ii).
1. Let (Y, s) be realizable, s = f_φ|_Y.
2. Choose a basis B ⊆ Y of span(Y) (for instance greedily). Then |B| ≤ k.
3. By (NC) there is a unique W ⊆ B with f_{ψ(W)}|_B = f_φ|_B. Set κ(Y, s) = W.
4. Let ρ(W) = f_{ψ(W)} for independent W, and ρ(T) = 0 otherwise.
5. Two linear forms that agree on B agree on span(B) ⊇ Y. So ρ(W)|_Y = s, ρ is proper, and |W| ≤ k.

If the scheme normalised in Step 0 used a nonzero ρ(∅), undo the shift with ⊕ c0. ∎

The same proof shows that (NC) restricted to |B| ≤ 2 is exactly Steps 1–2 above. Theorem 2 is therefore the statement that (NC) already fails on sets of size at most 2 when k ≥ 4.

---

## 4. Explicit proper unlabeled schemes for k ≤ 3 (PROVED)

By Theorem 3 it suffices to exhibit non-clashing maps.

**k = 1.** ψ(∅) = 0 and ψ({1}) = 1.

**k = 2.** Write the points as e1, e2, e3 = e1 + e2, and give a functional as its values on (e1, e2, e3). Set

| W | ∅ | {e1} | {e2} | {e3} | {e1,e2} | {e1,e3} | {e2,e3} |
|---|---|---|---|---|---|---|---|
| ψ(W) as values on (e1,e2,e3) | 000 | 110 | 011 | 101 | 101 | 011 | 110 |

Every independent B is a singleton or a pair, and each case is checked by inspection.
- *Singletons.* Each ψ({p}) is 1 at p.
- *The pair {e1,e2}.* On (e1,e2), the sets ∅, {e1}, {e2}, {e1,e2} give 00, 11, 01, 10. These are distinct.
- *The pair {e1,e3}.* On (e1,e3), the sets ∅, {e1}, {e3}, {e1,e3} give 00, 10, 11, 01. These are distinct.
- *The pair {e2,e3}.* On (e2,e3), the sets ∅, {e2}, {e3}, {e2,e3} give 00, 11, 01, 10. These are distinct.

**k = 3.** Identify F_2^3 with GF(8) and let Tr(t) = t + t^2 + t^4 ∈ {0,1}. Every functional is v ↦ Tr(cv) for a unique c, and c ≠ c' gives different functionals. For independent W ≠ ∅, write σ(W) = Σ_{w∈W} w. This is nonzero by independence. Define

ψ(∅) = 0,  f_{ψ(W)}(v) = Tr(v / σ(W))  (W ≠ ∅).

*Fact (K).* Tr(t) + Tr(1/t) = 1 for every t ∈ GF(8) ∖ GF(2).

*Proof of (K).*
1. The six elements of GF(8) ∖ GF(2) are the roots of the two irreducible cubics x^3 + x + 1 and x^3 + x^2 + 1.
2. The trace of a root is the coefficient of x^2, so the first cubic's roots have trace 0 and the second's have trace 1.
3. If t is a root of p(x), then 1/t is a root of the reciprocal polynomial x^3 p(1/x).
4. The two cubics are reciprocal to each other, so inversion swaps the two triples. ∎

*Verification of (NC).*
- *|B| = 1, B = {a}.* ∅ gives 0, and {a} gives Tr(a/a) = Tr(1) = 1.
- *|B| = 3 (a basis).*
  1. The seven nonempty W ⊆ B have pairwise distinct sums σ(W), which are all seven nonzero elements.
  2. So the seven functionals Tr(·/σ(W)) are distinct and nonzero, and together with 0 they are all eight functionals.
  3. Since B spans, distinct functionals differ on B.
- *|B| = 2, B = {a, b}.* Put t = b/a ∉ GF(2). The patterns on (a, b) are:
  - ∅ gives (0, 0);
  - {a} gives (1, Tr t);
  - {b} gives (Tr(1/t), 1);
  - {a,b} gives (u, Tr(t/(1+t))), where u = Tr(1/(1+t)).

  Simplify the last pattern:
  1. t/(1+t) = 1 + 1/(1+t), so Tr(t/(1+t)) = 1 + u.
  2. Apply (K) to 1+t ∉ GF(2): u = 1 + Tr(1+t) = 1 + 1 + Tr t = Tr t.
  3. With (K) for t itself, the four patterns are (0,0), (1, τ), (1+τ, 1) and (τ, 1+τ), where τ = Tr t.

  For τ = 0 these are 00, 10, 11, 01, and for τ = 1 they are 00, 11, 01, 10. Both lists are distinct. ∎

The same construction must fail for k ≥ 4 by Theorem 2. Indeed (K) is false in GF(16), where for example Tr(t) = Tr(1/t) = 1 for t of multiplicative order 5 (roots of x^4+x^3+x^2+x+1). For k = 2 the formula also fails, since Tr(ω) = Tr(ω^2) = 1 in GF(4), which is why k = 2 has its own table.

**Corollary 4.1 (affine classes of small VC dimension).** Every class C closed under minority with VC(C) = d ≤ 3 has a proper unlabeled scheme of size d.

*Proof.*
1. As in Theorem 1(c), C = c0 ⊕ V with V a linear space of functions. Its dimension equals VC(V) = d. A space of dimension m > d would have, on some finite set, an information set of size m, and that set would be shattered.
2. Fix a basis v_1, …, v_d of V and the *type* τ(x) = (v_1(x), …, v_d(x)) ∈ F_2^d. The element Σ λ_i v_i of V is x ↦ ⟨λ, τ(x)⟩, so V consists of the functionals of H_d composed with τ (points of type 0 are always 0).
3. Let ψ be the non-clashing map for H_d.
4. Compressor: for a realizable (Y, s), first replace s by s ⊕ c0|_Y. Pick points B ⊆ Y whose types are distinct and form a basis of span τ(Y). Choose W ⊆ τ(B) by (NC), and output the points of B whose types lie in W.
5. Reconstructor: given T on which τ is injective with independent image, output x ↦ ⟨ψ(τ(T)), τ(x)⟩ ⊕ c0(x). Otherwise output c0.
6. Agreement on τ(B) gives agreement on span τ(B) ⊇ τ(Y), exactly as in Theorem 3. ∎

**Theorem 5 (threshold).** H_k has a proper unlabeled scheme if and only if k ≤ 3. In that case the minimum size is exactly k: size k is attained, and nothing smaller works, because on a shattered basis B all 2^k subsets of B are needed.

*Proof.* Theorems 2, 3 and 4. ∎

---

## Enumeration-only data

The following C++ programs are sanity checks. None of them is used in any proof.

- `tournament_check.cpp` counts exhaustively the vector choices (a_p) satisfying (∗). Results: 2 for k = 2, 8 for k = 3, and 0 for k = 4. The k = 4 count agrees with Theorem 2.
- `additive_search.cpp` looks for non-clashing maps of the additive form ψ(W) = Σ_{w∈W} h(w). One exists for k = 2 (it is the table above). None exists for k = 3, so the trace construction is not additive.
- `proper_search.cpp`, `mrv_search.cpp` and `singer_search.cpp` are backtracking searches for (NC).
  - For k = 3 all of them find solutions, each fully verified over the 57 independent sets (counting ∅).
  - One Singer-cycle-equivariant solution is in `psi_k3_singer_s1.txt`. It coincides with the trace map of Section 4, which is how the formula was found.
  - For k = 4 the complete search terminates with no solution, consistent with Theorem 2.
- `verify_trace.cpp` checks (K) in GF(8), the trace map of Section 4 on all 56 nonempty independent sets of GF(8)^*, and the k = 2 table. All pass.

---

## Open questions

1. *Improper unlabeled compression of H_k.* Does H_k (k ≥ 4) have an unlabeled scheme, with arbitrary reconstructions, of size k, or of size O(k)? Theorem 2 forbids only proper ones. A negative answer would give a new family of classes beyond Pálvölgyi–Tardos.
2. *Ample hulls of codes.* Is H_k contained in an ample (extremal) class of VC dimension O(k) on the same 2^k − 1 points? By Chalopin–Chepoi–Moran–Warmuth this would give an improper unlabeled scheme of size O(k).
   - H_k has no edges in its one-inclusion graph: any two codewords differ in 2^{k−1} places.
   - It is not contained in any Hamming ball of radius k. Its codewords have average distance (2^k − 1)/2 from any point, which is larger than k for k ≥ 3, so the standard maximum class {x : |x ⊕ z| ≤ k} cannot be the hull.
3. *Sub-simplex codes.* For which point sets S ⊆ P_k, k ≥ 4, does the restriction H_k|_S have a proper unlabeled scheme? The counting of Step 3 uses S = P_k. For general S the forced structure is an oriented graph, not a tournament.
4. *Non-Boolean polymorphisms.* Is there an analogue of Theorem 1 for multiclass concept classes, where Taylor or near-unanimity polymorphisms replace Post's four?

## Relation to earlier work

Intersection-closed classes have the classical closure scheme of size d (Helmbold–Sloan–Warmuth 1990), which stores only positive examples. The paper "Unlabelled sample compression schemes for intersection-closed classes and extremal classes" (arXiv 2210.05455) gives representation-map schemes of size 11d for such classes; that is a stronger notion than the unlabeled schemes used here.

Unlabeled schemes of size d are known for the following:
- maximum classes (Kuzmin–Warmuth 2007; Chalopin–Chepoi–Moran–Warmuth, arXiv 1812.02099);
- ample classes (the same Chalopin–Chepoi–Moran–Warmuth paper);
- topes of oriented matroids (arXiv 2203.11535).

Pálvölgyi and Tardos (Discrete Applied Mathematics 276, 2020) gave VC-2 classes with no unlabeled scheme of size 2. Proper unlabeled schemes of size 2 fail for planar positive halfspaces (cited in arXiv 2110.15168).

The best general labeled bounds are exponential in d: Moran–Yehudayoff 2016, and Chernikov (arXiv 2611.40502, proper).

To our knowledge the following are new:
- the reduction of the majority case to the intersection-closed case;
- the polymorphism dichotomy with its universality statement;
- the proper labeled and proper unlabeled schemes for affine classes;
- the trace construction for GF(8);
- Theorem 2, a 15-point, 16-concept class of VC dimension 4 with no proper unlabeled scheme of any size, refuted by samples of at most two points.

Theorem 2 is a sharp obstruction for every approach producing proper unlabeled schemes. Kuzmin–Warmuth style representation maps output members of the class, and so do the corner-peeling and ample-class constructions. None of them can extend to all classes, even with unbounded size, and the barrier already appears at VC dimension 4 inside the most structured (linear) classes.
