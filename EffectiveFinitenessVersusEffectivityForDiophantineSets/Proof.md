# Proofs

Informal, not independently audited.

## 0. Setting

𝒞 is a computable set of instances x. There is a countable set W with a computable enumeration and a computable height H: W → ℕ such that {w : H(w) ≤ B} is finite and computable from B (Northcott). For each x, S(x) ⊂ W is finite and the relation w ∈ S(x) is decidable. Problems:

- Ex(x): is S(x) ≠ ∅? List(x) = S(x). Count(x) = #S(x).
- E2: a computable b with H(w) ≤ b(x) for all w ∈ S(x). E1: a computable N with #S(x) ≤ N(x).
- Puncture-closed: a computable map (x, F) ↦ x_F, defined for finite F ⊂ S(x), with x_F ∈ 𝒞 and S(x_F) = S(x) ∖ F.

## 1. Theorem 1

(a) Count ≤_T List: count the list. List ≤_T Count: enumerate W, keep the elements of S(x), stop when Count(x) have been found. If List is computable, b(x) = max{H(w) : w ∈ List(x)} (0 if empty) is a computable height bound. Conversely given b, List(x) = S(x) ∩ {H ≤ b(x)} is a finite computable search.

(b) Ex ≤_T List trivially. On a puncture-closed class: given x, set F = ∅; loop: ask Ex(x_F); if no, output F; if yes, search W for w ∈ S(x_F) (it exists, so the search halts), add it to F. Each round enlarges F inside the finite set S(x), so the loop halts with F = S(x).

(c) Let L_s(x) be the set of elements of S(x) found among the first s elements of W. L_s(x) → S(x), and L_s changes only by adding an element, at most #S(x) ≤ N(x) times. ∎

## 2. Theorem 2

In each class an instance is a pair (X, F) with X a variety of the stated type over a number field K, given by equations, and F a finite set of K-points; S(X, F) = X(K) ∖ F (rational points), or 𝒳(O_{K,S}) ∖ F (integral points on an affine curve with a model 𝒳). W is the set of tuples of elements of K with the usual Weil height; Northcott holds, and membership is decidable by substitution. Puncturing: (X, F) ↦ (X, F ∪ F'). Equivalently, X ∖ (F ∪ F') is a quasi-projective variety over K, which an affine cover writes as finitely many affine varieties with the same K-points, so the punctured instance is again an existence problem of the same geometric kind. Finiteness of S: Faltings (curves of genus ≥ 2; subvarieties of abelian varieties containing no translate of a positive-dimensional abelian subvariety, Faltings's big theorem), Siegel (integral points on affine curves of genus ≥ 1, or genus 0 with at least three points at infinity). Theorem 1(b) applies. The algorithms take K as input, so the statement is uniform in K. ∎

Remark. Restricting Ex to projective curves only (no punctures) gives a problem that may be strictly easier; Theorem 2 is about the class that Hilbert's tenth problem over K actually contains, which includes quasi-projective varieties.

## 3. Theorem 3

Matiyasevich (1974) proved that every c.e. set A ⊂ ℕ has a single-fold exponential Diophantine representation: an exponential polynomial identity E_L(a, y) = E_R(a, y) such that a ∈ A iff there is y ∈ ℕ^m with E_L = E_R, and for each a there is at most one such y (register-machine proof: Jones–Matiyasevich 1984). Take A non-computable and let 𝒞 consist of the instances x = (a, F) with F a finite set of tuples, S(x) = {y : E_L(a, y) = E_R(a, y)} ∖ F. Then:

- W = ℕ^m with H = max; Northcott and decidable membership hold.
- #S(x) ≤ 1, so E1 holds with N ≡ 1.
- Puncture-closed: by definition (F ↦ F ∪ F'). It is also closed under punctures in the stronger sense of staying inside exponential Diophantine equations: y ≠ c is expressed by an extra unknown v with Σᵢ (yᵢ − cᵢ)² = v + 1, and v is determined by y, so single-foldness is preserved.
- Ex(a, ∅) ⟺ a ∈ A, not computable.

So E1 together with puncture closure and Northcott does not imply E0. Any proof of E2 (equivalently E0) for a class satisfying these hypotheses must therefore use further properties of that class. For rational points on curves of genus ≥ 2 the known E1 bounds (Bombieri–Vojta–Rémond, Dimitrov–Gao–Habegger–Kühne) use exactly these properties plus the geometry of the Mordell–Weil group, and Theorem 3 shows that the counting output alone cannot be upgraded.

Polynomial version: a puncture-closed class of polynomial Diophantine equations over ℕ with computable N and undecidable Ex is the same thing as a Diophantine representation of a non-computable c.e. set with a computably bounded number of solutions per instance (the instance class is {(a, F)} as above; conversely such a class restricted to F = ∅ is such a representation). Matiyasevich's single-fold conjecture (every c.e. set has a single-fold Diophantine representation) would give one; the question is open. ∎

## 4. Corollaries

**4.1 Effective Mordell ⟺ decision.** For each number field K, uniformly: computability of C ↦ C(K) on curves of genus ≥ 2 ⟺ decidability of K-points on punctured curves of genus ≥ 2 ⟺ computability of C ↦ #C(K). (Theorems 1(a), 1(b), 2.)

**4.2 Mind-change bound for Faltings sets.** Rémond's explicit form of the Vojta–Bombieri method bounds #C(K) by an explicit function of g, [K:ℚ], a height of Jac(C) and r = rank Jac(C)(K) [recalled: Rémond, "Inégalité de Vojta en dimension supérieure" and "Décompte dans une conjecture de Lang", 2000]. The bound is increasing in r, and r ≤ dim_{F₂} Sel⁽²⁾(Jac(C)/K), which is computable (H¹(K, J[2]) unramified outside a computable finite set of places is a finite computable group and the local conditions are computable) [standard, algorithmic in principle]. Substituting gives a computable N(C). Theorem 1(c): C ↦ C(K) is computable with at most N(C) mind changes.

**4.3 Abelian varieties.** For X ⊂ A as in Faltings's big theorem with X(K) finite, the same holds, with Rémond's explicit count, and deciding non-emptiness of punctured X(K) is equivalent to an effective height bound for X(K).

**4.4 Function fields.** Over ℂ(t) the class of non-isotrivial curves of genus ≥ 2 is at level E2 by Tan's height inequality (see `30ff991`, §2.1), so over ℂ(t) the three levels coincide on this class. The difference between number fields and function fields is exactly the presence of an explicit height inequality, not a counting result.

## 5. What is new

Theorem 1 is elementary and Theorem 3 is Matiyasevich's. New: the identification of effective Mordell (and effective Mordell–Lang, effective Siegel) with the decision problem for the puncture-closed class, uniformly over number fields; the unconditional computable mind-change bound for Faltings sets as a statement in the Ershov hierarchy; and the barrier formulation that Bombieri–Vojta–Rémond-type counting cannot by itself yield effective Mordell. We did not find these formulations in the literature (light search).
