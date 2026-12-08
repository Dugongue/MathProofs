# Birch-type hypotheses force irreducibility: what the circle method can say about encoded circuits

Status: written proof, not independently audited. Informal mathematics only.

## 0. Setting

A circuit C on n Boolean inputs is encoded by a system F = (F_1, …, F_R) of polynomials in Z[x_1, …, x_n, w_1, …, w_m], N = n + m variables, degrees deg F_i = k_i ≥ 2, D = Σ k_i. Write F_i^top for the top-degree homogeneous part and X = {F = 0} ⊆ C^N for the complex affine variety. The encoding is *complete* if every accepted input b ∈ {0,1}^n is the x-part of at least one integer solution, and *parsimonious in a box* if inside a given height box the integer solutions are in bijection with the accepted inputs (ParsimoniousDiophantineRepresentationsOfNP).

**Birch's singular locus.** For forms of a common degree k, V* = {y ∈ C^N : rank (∂F_i^top/∂y_j)(y) < R}, an affine cone.

**The circle-method theorems used (KNOWN, restated).**

- Birch (1962): if F_1, …, F_R ∈ Z[y] are forms of degree k ≥ 2 with N − dim V* > R(R+1)(k−1)2^{k−1}, then for a fixed box 𝔅 ⊂ R^N, #{y ∈ Z^N ∩ P𝔅 : F(y) = 0} = 𝔖𝔍 P^{N−Rk} + O(P^{N−Rk−δ}) as P → ∞, with δ = δ(k, R) > 0 and an implied constant depending on F and 𝔅. The singular series 𝔖 = Π_p σ_p converges absolutely; 𝔖 > 0 if F has a nonsingular zero in every Z_p; 𝔍 > 0 if F has a nonsingular real zero in the interior of 𝔅. The version for non-homogeneous F, with the condition imposed on the top forms, is the standard extension (Schmidt 1985 treats it directly).
- Browning–Heath-Brown (J. Eur. Math. Soc. 2017): the same shape for forms of differing degrees, with N − dim V* above an explicit bound.
- Rydin Myerson (Invent. Math. 213, 2018): for systems of R quadratic forms defining a smooth complete intersection, the asymptotic holds once N ≥ 9R (and related bounds for cubic systems).
- Schmidt (Acta Math. 1985) and Cook–Magyar (2014): versions in which the hypothesis is that every nonzero rational combination of the forms has large h-invariant (Schmidt rank); Cook–Magyar's rank requirement grows tower-type in the degree.

In every one of these the number of variables strictly exceeds D. For Birch: R(R+1)(k−1)2^{k−1} ≥ Rk for k ≥ 2, R ≥ 1, so N > D. For Myerson: N ≥ 9R > 2R = D. Hence the main term 𝔖𝔍P^{N−D} grows as P → ∞ whenever 𝔖𝔍 > 0.

## 1. A codimension condition forces irreducibility

**Theorem 1 (PROVED).** Let F_1, …, F_R ∈ C[y_1, …, y_N] have common degree k ≥ 2 and suppose the top forms satisfy

  N − dim V* ≥ R + 2.

Then X = {F = 0} ⊆ C^N is nonempty, irreducible, of pure dimension N − R, and generically reduced. In particular this holds under Birch's hypothesis, which is much stronger.

*Proof.* Step 1 (the cone of top forms). Let W_aff = {F^top = 0} ⊆ C^N. Each component has dimension ≥ N − R by Krull. If a component Z had dimension > N − R, then at every point of Z the Jacobian of F^top has rank ≤ N − dim Z < R (rank R at a point would make the scheme smooth of dimension N − R there), so Z ⊆ V* and dim V* ≥ N − R + 1, contradicting the hypothesis. So W_aff is a complete intersection of pure dimension N − R, hence Cohen–Macaulay. Its singular points lie in V* ∩ W_aff, of dimension ≤ dim V* ≤ N − R − 2, so W_aff is regular in codimension 1. By Serre's criterion (R1 + S2) its coordinate ring A = C[y]/(F^top) is normal. A is positively graded with A_0 = C, so it has no nontrivial idempotents; a normal ring without nontrivial idempotents is a domain. So W_aff is integral, and its projectivisation W ⊆ P^{N−1} is integral of dimension N − R − 1 ≥ 1.

Step 2 (the closure at infinity). Homogenise with y_0 and let Y = V(F_1^h, …, F_R^h) ⊆ P^N, H_∞ = {y_0 = 0}. Setting y_0 = 0 in F_i^h gives F_i^top, so Y ∩ H_∞ = W as schemes. Every component Z of Y has dimension ≥ N − R. No component lies in H_∞ (it would lie in W, of dimension N − R − 1). Since dim Z ≥ 1, Z meets H_∞, in a set of dimension ≥ dim Z − 1 contained in W; hence dim Z ≤ N − R. So Y is pure of dimension N − R, X = Y ∖ H_∞ is dense in Y and nonempty, and for every component Z each component of Z ∩ H_∞ has dimension N − R − 1 = dim W, so equals W. Thus every component of Y contains the generic point η of W.

Step 3 (multiplicity one). Let O = O_{Y,η}. Every component of Y through η has dimension N − R and the closure of η has dimension N − R − 1, so dim O = 1. Let t be a local equation of H_∞ at η. Then O/tO = O_{W,η} is the function field of W, of length 1; so t is a parameter. By Serre's inequality for parameter ideals, e(t; O) ≤ ℓ(O/tO) = 1. By the associativity formula, e(t; O) = Σ_P ℓ(O_P)·e(t; O/P), summed over the minimal primes P with dim O/P = 1, which are all the minimal primes (by purity), and each term is ≥ 1. So O has exactly one minimal prime, and ℓ(O_P) = 1. Exactly one component of Y passes through η; since all of them do, Y is irreducible and generically reduced, and so is its dense open subset X. ∎

Remarks. (a) For forms of differing degrees the same proof works for any hypothesis that makes W_aff a complete intersection with singular locus of codimension ≥ 2 in it; we state the theorem only for common degree. (b) Rydin Myerson's hypothesis (smooth complete intersection of positive dimension) implies irreducibility directly, by connectedness. (c) The hypothesis concerns only the complex variety and the top forms. It is invariant under invertible linear recombination of equations of the same degree, since the Jacobian is multiplied by an invertible matrix.

## 2. Consequence for circuit encodings

**Corollary 2 (PROVED).** Let F be any system satisfying the hypothesis of Theorem 1, in variables (x, w). Suppose there are polynomials φ_1, …, φ_n ∈ C[x, w] ("bit read-outs") each taking only finitely many values on X(C). Then φ = (φ_1, …, φ_n) is constant on X(C). Consequently, if F is a complete encoding of C whose read-out is φ (the accepted input attached to an integer solution s is φ(s)), then C has at most one accepted input.

*Proof.* φ_i(X) is the image of an irreducible variety, hence an irreducible constructible set; being finite, it is one point. If b ≠ b' were both accepted, completeness would give points of X with φ = b and φ = b'. ∎

This covers every encoding in which Booleanness follows from the equations over C: x_i² − x_i in the ideal (the Boolean-closed encodings), x_i(x_i − 1)(x_i − 2)⋯ in the ideal, gate variables determined triangularly, and all re-encodings of these that keep the same complex variety: random invertible combinations, additional free variables, change of generators. For such an encoding the Birch-type hypothesis fails for every circuit with two or more accepted inputs, whatever the rank of the individual equations. When x_i² − x_i is literally one of the equations this is immediate (that form alone puts a hyperplane into V*); the corollary is the statement that no re-encoding with the same complex solution set can repair it. It also explains, from the other side, why an encoding with nonsingular top form (as in the companion package RankOfDiophantineCircuitEncodings, a single quadratic equation obtained by super-increasing aggregation) must enforce Booleanness through the integers or the box and not through the complex variety.

The local-density form of the same phenomenon (for a Boolean-closed encoding and every large prime p, σ_p equals the number of accepted inputs, so Π_p σ_p diverges as soon as there are two) is proved independently in a companion package in this repository; Theorem 1 says that in that situation the hypotheses of the circle method already fail.

## 3. Bounded counts kill the main term

**Proposition 3 (PROVED, elementary).** Let F be fixed and satisfy the hypotheses of any theorem giving #{y ∈ Z^N ∩ P𝔅 : F(y) = 0} = 𝔖𝔍P^{N−D} + o(P^{N−D}) as P → ∞ with N > D (all theorems listed in §0). If the number of integer zeros of F is finite, then 𝔖𝔍 = 0. If moreover F has a nonsingular integer zero and Birch's hypothesis holds, then 𝔖 > 0 and therefore 𝔍 = 0: the real place carries the vanishing.

*Proof.* The count is eventually constant, so the main term must be o(P^{N−D}) with N − D ≥ 1, forcing 𝔖𝔍 = 0. A nonsingular integer zero gives nonsingular zeros in every Z_p by Hensel's lemma, so 𝔖 > 0 by Birch's positivity statement. ∎

So a globally parsimonious encoding (finitely many integer solutions, the "D₁^glob" situation) receives the main term 0 for every circuit, satisfiable or not, in every regime where a circle-method theorem applies. For encodings that are parsimonious only inside a height box B₀, the quantity wanted is the count at one fixed scale B₀, while the theorems describe P → ∞ with implied constants depending on F. Reading off the count at B₀ would require an error bound effective in the coefficients and in B₀; we did not find any such bound in the literature that is strong enough for systems whose coefficients have polynomially many bits. This is left open.

## 4. Fixed boxes: the main term cannot count the Boolean cube

The seed "the circle method says nothing for B = 2" is correct. Here is an exact form for the Booleanness equation alone.

**Proposition 4 (PROVED).** Let F_N(y) = Σ_{i=1}^N y_i(y_i − 1) and Ω = [a, b]^N with −1 < a ≤ 0 and 1 ≤ b < 2, so that Z^N ∩ Ω = {0,1}^N and every one of these 2^N points is a zero of F_N. Let 𝔍_Ω(F_N) = lim_{ε→0} (2ε)^{−1} vol{y ∈ Ω : |F_N(y)| < ε} be the real density of the full polynomial on Ω (the scale-1 main term), and let 𝔖(F_N) be its singular series. Then, as N → ∞, 𝔖(F_N)𝔍_Ω(F_N)/2^N tends to 0 or to ∞. It never approaches 1: the main term misses the count by a factor that tends to 0 or ∞.

*Proof.* (i) The singular series. Over Z_p with p odd, completing the square gives F_N = Σ(y_i − 1/2)² − N/4, a nondegenerate diagonal form in N variables, so σ_p = 1 + O(p^{1−N/2}) by the standard Gauss-sum evaluation, uniformly in the constant term. At p = 2, F_N = 2Σ T(y_i) with T(y) = y(y−1)/2 integer-valued, which gives σ_2 = 2(1 + O(2^{−cN})). Hence 𝔖(F_N) → 2 for N ≥ 5; all that is used below is 1 ≤ 𝔖 ≤ 3 for large N.

(ii) The real density. Put z_i = y_i − 1/2 ∈ I = [a − 1/2, b − 1/2], an interval with [−1/2, 1/2] ⊆ I ⊂ (−3/2, 3/2), and g(z) = z² − 1/4, so F_N = Σ g(z_i). For λ ∈ R let f(λ) = ∫_I e^{λg(z)} dz. Since e^{λΣg(z_i)} = 1 on {F_N = 0}, the tilting identity gives

  𝔍_Ω(F_N) = f(λ)^N · p_N^{(λ)}(0),

where p_N^{(λ)} is the density at 0 of the sum of N independent copies of g(Z), with Z distributed on I with density e^{λg}/f(λ).

Case I = [−1/2, 1/2]. Then g ≤ 0 on I with equality only at the endpoints, so F_N ≤ 0 on the box and vanishes only at the 2^N corners. Near a corner, vol{−ε < F_N ≤ 0} = O(ε^N), so 𝔍 = 0 for N ≥ 2. The main term is 0 against the count 2^N.

Case I ⊋ [−1/2, 1/2]. Then g > 0 on a subset of I of positive measure and g < 0 on (−1/2, 1/2), so f is strictly convex (f'' = ∫ g²e^{λg} > 0) and tends to ∞ as λ → ±∞. Let λ* be its unique minimiser. Then the tilted variable g(Z) has mean 0 and variance σ² ∈ (0, ∞). Its density is bounded except for a singularity of order u^{−1/2} at u = −1/4 (from z near 0), and ∫_0^t u^{−1/2}(t − u)^{−1/2} du = π, so the twofold convolution has a bounded density. By Gnedenko's local limit theorem for densities, p_N^{(λ*)}(0) = (1 + o(1))/(σ√(2πN)). Hence 𝔍 = (1 + o(1)) f(λ*)^N/(σ√(2πN)). If f(λ*) < 2 or f(λ*) = 2, then 𝔍/2^N → 0; if f(λ*) > 2, then 𝔍/2^N → ∞. Combined with (i) this gives the claim. ∎

With the top-form convention (𝔍 computed from Σ y_i², which is definite) the main term is 0 outright; the companion package RankOfDiophantineCircuitEncodings computes the representation-number version and finds an exponential overshoot. Proposition 4 shows that no choice of box rescues the scale-1 main term. Both the zero and the infinite outcomes occur: for a symmetric box with half-width √3/2 around 1/2 one has λ* = 0 and f(λ*) = √3 < 2, while wide boxes give f(λ*) > 2.

## 5. Where Booleanness can live: the four options

| Booleanness imposed by | What happens to the circle method | Status |
|---|---|---|
| equations (x_i² = x_i in the ideal, or any finite-valued read-out) | Birch-type hypothesis fails for every circuit with ≥ 2 accepted inputs, for every re-encoding with the same complex variety (Cor. 2); local densities at good primes equal #SAT (companion package) | PROVED |
| a box of side 2 (or any fixed side) | no asymptotic applies; the scale-1 main term misses even the full cube by a factor → 0 or ∞ (Prop. 4) | PROVED |
| the integers through height (aggregation, super-increasing weights, nonsingular top form) | Birch's hypothesis can hold (complex variety irreducible, Thm 1), but if the encoding has finitely many integer zeros the main term is 0 (Prop. 3); if not, the wanted count is at one scale B₀ and needs coefficient-effective error terms | PROVED / OPEN |
| residue classes (bit = u_i mod 2) | congruence conditions modulo 2 change only the 2-adic factor, so the main term of the class b is a fixed multiple of σ_2^{(b)}: the circuit must be evaluated inside 2-adic densities, and the total is a sum of 2^n such densities | standard bookkeeping for congruence-restricted circle methods, not written out here; no algorithmic content |

**Verdict for the Diophantine (B → ∞) form of the programme.** In every regime where a circle-method theorem applies, the main term of an encoding is either 0 for all circuits (bounded counts) or carries the whole count inside one local factor, and the hypotheses of those theorems are incompatible with Booleanness being visible on the complex variety. The step that fails is step 3 of the programme (the main term as a cheap estimator), before rank or regularity enters.
