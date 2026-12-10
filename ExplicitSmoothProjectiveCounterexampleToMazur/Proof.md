# An explicit smooth projective counterexample to Mazur's conjecture on the topology of rational points

Status: written proof, not independently audited.

## 0. Conventions and the statements tested

A variety over Q is a separated reduced scheme of finite type over Q. For a variety X, write cl(X(Q)) for the closure of X(Q) in X(R) with the Euclidean topology.

- **Mazur, Conjecture 3** (Mazur 1992; Mazur, Astérisque 228 (1995); Cornelissen–Zahidi Conj. 2.1): for every variety X over Q, cl(X(Q)) has finitely many connected components. Call this the *variety form*.
- **Dense smooth projective form:** the same for smooth projective geometrically integral X with X(Q) Zariski dense.

A subset K of P^1(R) is called *admissible* if it is closed, countable and totally disconnected. Examples: Z ∪ {∞}, {1/n : n ≥ 1} ∪ {0}.

**Lemma 0.1 (components).** Let X be a proper variety over Q and f : X → P^1 a morphism. If f(X(Q)) is infinite and contained in an admissible K, then cl(X(Q)) has infinitely many connected components. If moreover the closure of f(X(Q)) in P^1(R) is uncountable, cl(X(Q)) has continuum many components.

*Proof.* X(R) is compact, so f(cl(X(Q))) is compact and equals the closure of f(X(Q)), which lies in K. A connected component of cl(X(Q)) maps to a connected subset of K, hence to a point. Every point of f(X(Q)) is hit, so the number of components is at least #f(X(Q)), respectively at least the cardinality of the closure of f(X(Q)). The upper bound continuum holds since X(R) has cardinality continuum. ∎

Input used throughout (proved in [BB], Theorem 1.1 and Corollary 1.2(2)): there are m ≥ 1 and Φ ∈ Z[q, w_1, …, w_m] of total degree at most 4 with

  Z = { q ∈ Q : Φ(q, w) = 0 for some w ∈ Q^m }.

## 1. How explicit is the polynomial of [BB]?

**Observation 1.1 (read at source).** [BB] does not write Φ down. Its Remark on the number of variables states that Φ uses at most r + 19 auxiliary variables, where r is the number of variables in a quadratic presentation of the set T_{C_0} ⊂ Q^3, and that r is not evaluated. T_{C_0} is shown Diophantine through the DPRM theorem applied to a decidable relation on indices of points of a rank-one elliptic curve over Q(√13). The constant C_0 must satisfy log C_0 > H + log 16, where H is the constant of the height bound of [BB, Prop. height], obtained from von Känel–Kret and height comparison, and is not evaluated.

Consequence: no explicit quartic is available, so "explicit X" can only mean explicit as a function of a given Diophantine definition Φ of Z (or of another admissible set). Every construction below is uniform in Φ. The dimension depends only on m, and the multidegrees depend only on deg Φ.

## 2. Killing boundary rational points with one Châtelet bundle

### 2.1 Pointless-at-one-fibre families

Let P_0(x) = (x^2 − 2)(3 − x^2). The Châtelet surface y^2 + z^2 = P_0(x) (smooth projective model as in [Poo09, §5]) has Q_v-points for every place v and no Q-point; this is proved in [Isk71], and the failure is explained by the Brauer–Manin obstruction ([Poo09, §5], [CTSSD87]).

**Theorem 2.1 (proved in [Vir09]).** Let P_∞(x) = 2x^4 + 3x^2 − 1 and let 𝒱 → P^1_{(u:v)} be the Châtelet surface bundle

  y^2 + z^2 = (6u^2 − v^2)^2 P_0(x) + (12v^2)^2 P_∞(x).

Then the image of 𝒱(Q) in P^1(Q) is exactly {v ≠ 0}(Q), and every fibre over P^1(Q) is a smooth projective geometrically integral Châtelet surface. For v ≠ 0 the quartic in x is irreducible over Q.

This makes [Poo09, Prop. 7.2] explicit over Q. The proof in [Vir09] uses two rank-zero computations for genus-one curves done by machine. We also give a family that uses no machine computation, at the cost of one extra parameter.

**Proposition 2.2 (a computer-free family).** Let P̃(x) = x^4 + 5x^2 + 5x + 2 and, for λ ∈ P^1, let E_λ be the Châtelet surface

  y^2 + z^2 = P_λ(x) := P̃(x) + λ^2 P_0(x),

with E_∞ given by y^2 + z^2 = P_0(x). Let E → P^1_λ be the diagonal conic bundle over P^1_λ × P^1_x with s_0 = 1, s_1 = 1, s_2 = −(λ_0^2 P̃^h + λ_1^2 P_0^h), where λ = λ_1/λ_0. Then:

(a) E_∞(Q) = ∅.
(b) For every λ ∈ Q, E_λ has a Q_v-point for every place v.
(c) If λ ∈ Q and v_5(λ) ≥ 1, then P_λ is irreducible and separable of degree 4, E_λ is smooth, and E_λ(Q) is nonempty and Zariski dense.

*Proof.* (a) is [Isk71].

(b) For a place v we need x ∈ P^1(Q_v) such that c = P_λ(x) is a sum of two squares in Q_v, that is (−1, c)_v = 1. If c ≠ 0, a solution (y, z) ≠ (0, 0) is then a smooth point of the affine surface. For v(λ) < 0 put μ = 1/λ. Over Q_v, E_λ is isomorphic to y^2 + z^2 = μ^2 P̃(x) + P_0(x), by scaling y and z by λ. Useful values: P_0(0) = −6, P_0(±1) = −2, P̃(0) = 2, P̃(1) = 13, P̃(−1) = 3.

- *v real.* At x = 8/5 both P̃ and P_0 are positive (P_0(8/5) = (14/25)(11/25)), so P_λ(8/5) > 0 for all real λ.
- *p ≡ 1 mod 4.* Here −1 is a square in Q_p, so every c is a sum of two squares.
- *p ≡ 3 mod 4, p ≥ 7.* Units are norms from the unramified extension Q_p(i). If λ ∈ Z_p, the reduction of P_λ has x-coefficient 5 ≠ 0, so it is a nonzero polynomial of degree at most 4 < p. It has a non-root x̄ ∈ F_p, and any lift x gives a unit value. If v(λ) < 0, the reduction of μ^2 P̃ + P_0 is P_0 mod p, which is nonzero (leading coefficient −1), and the same argument applies.
- *p = 3.* If λ ∈ Z_3, take x = 0: P_λ(0) = 2 − 6λ^2 ≡ 2 mod 3 is a unit. If v(λ) < 0, take x = 1: 13μ^2 − 2 ≡ −2 mod 9 is a unit.
- *p = 2.* A unit c is a sum of two 2-adic squares iff c ≡ 1 mod 4, and 2c is one iff c is.
  - λ even: x = 1 gives P_λ(1) = 13 − 2λ^2 ≡ 5 mod 8.
  - λ odd: x = −1 gives 3 − 2λ^2 ≡ 1 mod 16, since λ^2 ≡ 1 mod 8.
  - v(λ) < 0: x = 0 gives 2μ^2 − 6 with 2μ^2 ∈ 8Z_2. This equals 2(−3 + 4k), whose odd part is ≡ 1 mod 4.

(c) Write P_λ = (1 − λ^2)x^4 + … . Since λ ≡ 0 mod 5, P_λ ≡ P̃ ≡ x^4 + 2 mod 5 with leading coefficient a 5-adic unit. Now x^4 + 2 is irreducible over F_5. Indeed, x^4 ∈ {0, 1} gives no root, and a factorisation (x^2 + bx + c)(x^2 − bx + e) forces either b = 0 and c^2 = 3, or e = c and c^2 = 2, impossible since the squares in F_5 are 0, 1, 4. Hence P_λ is irreducible over Q_5, and so over Q. It is separable because it is irreducible over the perfect field F_5 after reduction. So E_λ is a smooth Châtelet surface with irreducible quartic. By [CTSSD87, Theorem B] (see [Poo09, proof of Prop. 7.2]) it satisfies the Hasse principle, and with (b) E_λ(Q) ≠ ∅. Zariski density holds by weak approximation [CTSSD87, Theorem B] for irreducible P, and alternatively because a Châtelet surface with a rational point is unirational [KM17]. ∎

### 2.2 The anisotropic pull-back

Let N(s_0, …, s_n) = s_0^2 + … + s_n^2. N has no nontrivial real zero. Let g = N/s_0^2, a rational function on P^n with polar divisor {s_0 = 0}. Its indeterminacy locus I = {s_0 = 0 = N} has no real points, hence no Q-points. For any Châtelet bundle given by y^2 + z^2 = a^2 A(x) + b^2 B(x) over P^1_{(a:b)}, substitute (a : b) = (polynomials in s) to obtain a conic bundle over P^n × P^1_x. It is defined everywhere: over I the coefficient vanishes identically and the conic degenerates to y^2 + z^2 = 0, which is still a conic. At a Q-point s, where N(s) ≠ 0, its fibre is the fibre of the original bundle over g(s).

**Definition 2.3.** For a closed subvariety Y ⊆ P^1_q × P^n_s, put:

- 𝒲(Y): the conic bundle over Y × P^1_x given by

  y_0^2 + y_1^2 = [ (6N^2 − s_0^4)^2 P_0^h(x) + (12 s_0^4)^2 P_∞^h(x) ] y_2^2,

  which is Theorem 2.1 with (u : v) = (N : s_0^2). The coefficient has degree 16 in s and 4 in x.
- ℰ(Y): over Y × P^1_t, the bundle of Proposition 2.2 with λ = g(s)(1 + t^2). Concretely, (λ_0 : λ_1) = (s_0^2 t_0^2 : N(s)(t_0^2 + t_1^2)), and t_0^2 + t_1^2 also has no real zero.

**Lemma 2.4 (rational points of the pull-backs).** Let Y° = Y ∩ {s_0 ≠ 0}.

(i) Every Q-point of 𝒲(Y) or ℰ(Y) lies over a point of Y°(Q) (and, for ℰ, also t ≠ ∞).
(ii) Every point y ∈ Y°(Q) is the image of a Q-point of 𝒲(Y) lying on a smooth fibre.
(iii) Every point y ∈ Y°(Q) is the image of Q-points of ℰ(Y) over a Zariski-dense set of t ∈ Q, each lying on a smooth fibre whose Q-points are Zariski dense.

*Proof.* (i) Take a Q-point over a Q-point (y, …). Then N(s) ≠ 0 and t_0^2 + t_1^2 ≠ 0. If s_0 = 0 (or t_0 = 0), the coefficient is a nonzero rational square times P_0, so the fibre is isomorphic to the Iskovskikh surface and has no Q-point.

(ii) Over y ∈ Y°(Q) the fibre is Viray's fibre over (g(y) : 1). By Theorem 2.1 it is smooth with a Q-point.

(iii) Write g(y) = 5^{−k}a with k ≥ 0 and a a 5-adic unit or zero. If g(y) = 0, every t works; otherwise choose t ∈ Z with t^2 ≡ −1 mod 5^{k+1}. Such t exist by Hensel, since −1 is a square mod 5, and form a union of residue classes, which is Zariski dense in P^1. Then v_5(g(y)(1 + t^2)) ≥ 1 and Proposition 2.2(c) applies. ∎

The point of Lemma 2.4 is that one Châtelet bundle of relative dimension 2 kills the rational points of the whole boundary {s_0 = 0} of P^n. Poonen's Lemma 8.1 [Poo09] uses n copies, of relative dimension 2n.

## 3. Explicit smooth projective counterexample (variety form)

Fix Φ as in §0, of degree d in m auxiliary variables.

**Construction 3.1.** Put W' = {(q, z, w) ∈ A^{m+2} : z^3 + z = Φ(q, w)^2}. Let Y_Φ be its closure in P^1_q × P^{m+1}_{(s_0 : z : w_1 : … : w_m)}, with the affine chart s_0 = 1. Let 𝒵_Φ be the closure of the preimage of W' in 𝒲(Y_Φ). Let π : X_Φ → 𝒵_Φ be a resolution of singularities that is an isomorphism over the smooth locus; such resolutions are produced by the algorithms of [Hir64], [Vil89] and [BM97]. Let f : X_Φ → P^1 be the composite with the q-coordinate.

**Lemma 3.2.**

(a) W' is geometrically integral, and smooth at every real point.
(b) W'(Q) = {(q, 0, w) : Φ(q, w) = 0}.

*Proof.* (a) ∂/∂z of z^3 + z − Φ^2 is 3z^2 + 1, which is nonzero at real points. The polynomial is monic in z. A root r ∈ Q̄(q, w) would make (r, Φ) a Q̄(q, w)-point of the elliptic curve y^2 = z^3 + z, that is, a rational map from affine space to an elliptic curve. Such a map is constant, since its restriction to every line is a map P^1 → elliptic curve. Then Φ would be constant, which it is not. So the cubic is irreducible over Q̄(q, w).

(b) The curve y^2 = z^3 + z has only the affine rational point (0, 0). If z = a/b > 0 in lowest terms, then a, b, a^2 + b^2 are pairwise coprime with square product, so a = A^2, b = B^2 and A^4 + B^4 is a square, which contradicts Fermat's descent. If z < 0, then z^3 + z < 0. ∎

**Theorem 3.3 (explicit smooth projective counterexample to the variety form).** X_Φ is a smooth projective geometrically integral variety of dimension m + 3, and

  Z ⊆ f(X_Φ(Q)) ⊆ Z ∪ {∞}.

Hence cl(X_Φ(Q)) has infinitely many connected components, and each fibre f^{-1}(n), n ∈ Z, contains at least one of them. 𝒵_Φ is given by explicit equations: the multihomogenised z^3 + z − Φ^2, of multidegree (2d, ≤ 2d) in (q, s), and one conic-bundle equation of degree 16 in s and 4 in x. X(Q) is not Zariski dense: it lies in the preimage of {z = 0}.

*Proof.* Dimension: Y_Φ has dimension m + 1 and the conic bundle adds 2.

Upper bound. Let ζ ∈ X_Φ(Q). Then π(ζ) ∈ 𝒵_Φ(Q) lies over (q, s) ∈ Y_Φ(Q) with s_0 ≠ 0, by Lemma 2.4(i). If q ≠ ∞, the point lies in the affine chart, and the affine part of Y_Φ is W' because W' is closed in A^{m+2}. So z^3 + z = Φ(q, w)^2, and Lemma 3.2(b) gives Φ(q, w) = 0 and q ∈ Z.

Lower bound. Let n ∈ Z with witness w. Then (n, 0, w) ∈ W'(Q). By Lemma 2.4(ii) there is a Q-point ζ' of 𝒲(Y_Φ) over it, on a smooth Châtelet fibre. The morphism 𝒲(Y_Φ) → Y_Φ is flat (a relative conic in a P^2-bundle, never identically zero since y_0^2 + y_1^2 ≠ 0), and smooth at ζ'. Y_Φ is smooth at (n, 0, w) by Lemma 3.2(a). Hence 𝒵_Φ is smooth at ζ', and ζ' lifts to X_Φ.

Integrality. 𝒲(Y_Φ) → Y_Φ is flat, and its generic fibre is a Châtelet surface over the function field (g is nonconstant on Y_Φ), which is geometrically integral. So the closure of the preimage of W' is geometrically integral. The resolution X_Φ is integral and smooth with a rational point, hence geometrically integral [Poo09, Lemma 10.1].

The components statement is Lemma 0.1 with K = Z ∪ {∞}. ∎

**Corollary 3.4 (continuum many components, explicit).** Fix a computable list of distinct rationals a_w, one for each finite binary word w of length n ≥ 1, with |a_w − Σ_{j≤n} 2w_j 3^{−j}| < 2^{−n}. Put S = {a_w}. Then the closure of S in R is S ∪ C', where C' is the ternary Cantor set. C' ⊆ closure since every point of C' is a limit of the a_w along its digits. The reverse inclusion holds since limits of distinct a_w are limits of ternary truncations. So the closure of S is uncountable, closed and totally disconnected: it is contained in a countable set plus a nowhere dense set, so it contains no interval.

S is computably enumerable, hence Diophantine over Q by [BB, Cor. 1.2(1)], with some Φ_S. Then X_{Φ_S} (Construction 3.1 with Z replaced by S) is smooth projective geometrically integral, f(X(Q)) ∈ {S, S ∪ {∞}}, and cl(X(Q)) has exactly continuum many components (Lemma 0.1).

Since X(R) has finitely many connected components C_1, …, C_r, the closure of S is the union of the closures of f(X(Q) ∩ C_i), together possibly with ∞. One of these closures is uncountable, so cl(X(Q) ∩ C_i) has continuum many components for that i. The variety is explicit relative to Φ_S; which C_i works is not determined.

**Remark 3.5 (computer-free version).** Replacing 𝒲 by ℰ (Proposition 2.2) gives the same theorem with dimension m + 4. Its proof uses only [Isk71], [CTSSD87] and the hand computations of §2.1.

## 4. Dense smooth projective counterexamples from dense affine ones

**Theorem 4.1 (transfer).** Let V ⊂ A^1_q × A^N be a geometrically integral affine variety with V(Q) Zariski dense, such that q(V(Q)) is infinite and contained in an admissible K. Let V̄ be its closure in P^1_q × P^N. Let X be a resolution, isomorphic over the smooth locus, of the closure of the preimage of V in 𝒲(V̄). Then X is smooth projective geometrically integral of dimension dim V + 2, X(Q) is Zariski dense, f(X(Q)) ⊆ K ∪ {∞} is infinite, and cl(X(Q)) has infinitely many components. With ℰ in place of 𝒲 the same holds with dimension dim V + 3.

*Proof.* Image: as in Theorem 3.3, every Q-point lies over V(Q) or over q = ∞.

Density. V^{sm}(Q) is dense in V, since V^{sm} is open dense and V(Q) is dense. Over each v ∈ V^{sm}(Q), the fibre of 𝒲(V̄) is a smooth Châtelet surface with irreducible quartic (Theorem 2.1) and a Q-point. By weak approximation [CTSSD87, Thm B] its Q-points are Zariski dense in it, and they are smooth points of the total space. 𝒲(V̄) → V̄ is flat, hence open, and its fibres over V^{sm}(Q) are irreducible. So the union of these fibres is dense, and its Q-points are dense in it. They lift to X, so X(Q) is dense.

q(V^{sm}(Q)) is Zariski dense in the q-line, because q is nonconstant on V (its image is infinite), so it is infinite. Geometric integrality and the last claim follow as in Theorem 3.3 and Lemma 0.1. For ℰ, Lemma 2.4(iii) supplies the Q-points over a dense set of t. ∎

**Corollary 4.2 (dense smooth projective counterexample; existence).** Let W = {Φ = 0} ⊂ A^{1+m}, with Φ as in §0. Some irreducible component V of the Zariski closure of W(Q) has q(V(Q)) infinite, since the components are finitely many and their rational points cover W(Q). V is geometrically integral, since it is irreducible with a dense set of smooth rational points. Theorem 4.1 gives a smooth projective geometrically integral X of dimension ≤ m + 2 with X(Q) Zariski dense and cl(X(Q)) having infinitely many components. Using Corollary 3.4's set S gives continuum many components, and some real component C of X carrying continuum many.

The only non-explicit step left is the choice of V. This replaces the usual route (Poonen's theorem, then Zariski closures and resolutions inductively over strata) by a single closure. Everything after V is explicit.

## 5. Dimension

**Proposition 5.1 (curves on a counterexample).** Let X be proper over Q and f : X → P^1 with f(X(Q)) ⊆ K admissible. If C ⊆ X is an integral curve with C(Q) infinite, then f is constant on C.

*Proof.* C(Q) infinite forces the normalisation C̃ to have genus ≤ 1 [Faltings], with C̃(Q) infinite, apart from finitely many singular points. The closure of C̃(Q) in C̃(R) contains a nondegenerate arc:

- genus 0: C̃ ≅ P^1 and C̃(Q) is dense in C̃(R);
- genus 1: C̃(Q) is an infinite subgroup, so its closure contains the identity component of C̃(R).

If f were nonconstant on C, the image of this arc would be a nondegenerate interval inside the closure of f(X(Q)) ⊆ K, contradicting total disconnectedness. ∎

**Proposition 5.2 (lower bounds).**

(a) A smooth projective variety violating the variety form has dimension ≥ 3.
(b) One violating the dense form has dimension ≥ 2.
(c) On a surface X with f : X → P^1, f(X(Q)) infinite and contained in an admissible K, X(Q) is automatically Zariski dense.

*Proof.* (b) For a curve, cl(X(Q)) has finitely many components: genus ≥ 2 gives a finite set; genus ≤ 1 gives finitely many circles or a finite set, as in 5.1.

(a) If X is a surface and X(Q) is not dense, X(Q) lies in finitely many curves and points, each contributing finitely many components by (b).

(c) If the Zariski closure is proper, it is a finite union of curves and points. By 5.1 each curve with infinitely many rational points is vertical, so f(X(Q)) is finite, a contradiction. ∎

**Summary of dimensions.**

| form | lower bound | explicit upper bound | existence upper bound |
|---|---|---|---|
| variety form, smooth projective geom. integral | 3 | m + 3 (Thm 3.3; m + 4 computer-free) | m + 3 |
| dense smooth projective | 2 | — (needs an explicit dense V) | m + 2 (Cor. 4.2) |

Here m is the number of auxiliary variables of any Diophantine definition of Z (or of any infinite subset of an admissible K) over Q. For [BB], m ≤ r + 19 with r unevaluated.

## 6. A by-product: Poonen's dimension question

[Poo09, §12, Question (i)] asks whether deciding rational points on regular projective geometrically integral (n+2)-folds suffices for n-folds. The construction of §2.2 answers this positively.

**Theorem 6.1.** Let k be a number field, X ⊆ P^n projective, and U = X ∩ {s_0 ≠ 0}. There is a projective variety Y_0 with a morphism Y_0 → X of relative dimension 2, such that the image of Y_0(k) is U(k) and Y_0 is smooth over the smooth k-points of U. Consequently [Poo09, Thm 1.3] holds with dim Y ≤ dim X + 2. If there is an algorithm deciding k-points on regular projective geometrically integral varieties of dimension ≤ n + 2, then there is one for all k-varieties of dimension ≤ n, and one computing X(k) when it is finite and dim X ≤ n.

*Proof.* Let L/k have degree n + 1, and let N be the norm form of L/k in a basis. It has no nontrivial zero over k. Over Q one may take N = Σ s_i^2. Put g = N/s_0^{n+1}. Its indeterminacy locus {s_0 = 0 = N} has no k-points. Let Γ ⊆ X × P^1 be the closure of the graph of g|_X. Γ → X is an isomorphism away from that locus, so the k-points of Γ are the pairs (P, g(P)) with P ∈ X(k), and g(P) = ∞ iff P ∉ U.

Let W → P^1 be Poonen's bundle [Poo09, Prop. 7.2] (over Q one may use Theorem 2.1): W is smooth over P^1(k) and the image of W(k) is A^1(k). Put Y_0 = Γ ×_{P^1} W. Its k-points lie over P ∈ U(k), and over each such P the fibre W_{g(P)} has a k-point. If U is smooth at P, then Γ ≅ X is smooth at P and W → P^1 is smooth over g(P), so Y_0 is smooth there.

Now run the proof of [Poo09, Thm 1.3]: strong induction over the singular strata, and reduction to U = X ∩ A^n with Lemma 8.1 replaced by the above. Resolve Y_0, which is an isomorphism at its smooth k-points. All pieces have dimension ≤ dim X + 2. The decision statements follow as in [Poo09, §10]: connected components are computable, and a connected regular variety with a k-point is geometrically integral [Poo09, Lemma 10.1]. ∎

Poonen's Lemma 8.1 gives relative dimension 2n, where n is the embedding dimension. His Remark 8.2 gives 2 only for curves.

## 7. Open questions

1. **An explicit dense affine counterexample.** Is there an explicitly given geometrically integral V over Q with V(Q) Zariski dense and a regular function taking infinitely many values on V(Q), all in an admissible set (for example in Z)? By Theorem 4.1 this is exactly what an explicit dense smooth projective counterexample needs, at dimension dim V + 2.
2. **Low dimension.** Is there a smooth projective counterexample of dimension 2 (dense form) or 3 (variety form)? By 5.2 these are the only remaining small cases. Conditional restrictions on the surface type are in the companion package "WhereMazurConjectureSurvives".
3. **One instead of two.** Can the boundary be killed with relative dimension 1? Conic bundles cannot do it: a conic over Q_v that is insoluble at ∞ remains insoluble nearby. Genus-one fibrations are open.
4. **Is Theorem 6.1 already in the literature?** A short search found nothing.

## References

- [BB] M. Bhargava, A. Burungale, Z is Diophantine in Q, arXiv:2611.16130.
- [BM97] E. Bierstone, P. Milman, Canonical desingularization in characteristic zero, Invent. Math. 128 (1997).
- [CTSSD87] J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, Intersections of two quadrics and Châtelet surfaces I, II, J. reine angew. Math. 373, 374 (1987).
- [CZ00] G. Cornelissen, K. Zahidi, Topology of Diophantine sets: remarks on Mazur's conjectures, Contemp. Math. 270 (2000).
- [Hir64] H. Hironaka, Resolution of singularities of an algebraic variety over a field of characteristic zero, Ann. of Math. 79 (1964).
- [Isk71] V. A. Iskovskikh, A counterexample to the Hasse principle for systems of two quadratic forms in five variables, Mat. Zametki 10 (1971).
- [KM17] J. Kollár, M. Mella, Quadratic families of elliptic curves and unirationality of conic bundles, Amer. J. Math. 139 (2017).
- [Maz92] B. Mazur, The topology of rational points, Experiment. Math. 1 (1992); Speculations about the topology of rational points, Astérisque 228 (1995).
- [Poo09] B. Poonen, Existence of rational points on smooth projective varieties, J. Eur. Math. Soc. 11 (2009), arXiv:0712.1782.
- [Vil89] O. Villamayor, Constructiveness of Hironaka's resolution, Ann. Sci. ÉNS 22 (1989).
- [Vir09] B. Viray, A family of varieties with exactly one pointless rational fiber, arXiv:0908.4440.
