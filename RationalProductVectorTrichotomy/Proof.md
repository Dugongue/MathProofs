# Rational product vectors in rational subspaces: proofs

Status: written proof, not independently audited.

## 0. Setting

For integers a, b ≥ 1, an instance of **PROD(a,b)** is a finite list of bilinear forms β_1, …, β_r on Q^a × Q^b with rational coefficients. Equivalently it is the rational subspace

  L = { T ∈ Q^a ⊗ Q^b : λ_k(T) = 0 for k = 1..r },

where λ_k is the linear functional on Q^a ⊗ Q^b with λ_k(u ⊗ v) = β_k(u, v). (A subspace given by a spanning set is converted to this form by linear algebra.) The question is

  does L contain a nonzero product vector u ⊗ v with u ∈ Q^a, v ∈ Q^b?

that is, are there u ≠ 0, v ≠ 0 rational with β_k(u, v) = 0 for all k. Scaling shows that rational and integral product vectors give the same problem. In quantum-information language: is the rational subspace L "completely entangled over Q"? Over R and over C the problem is decidable (Tarski; Nullstellensatz), so all difficulty below is arithmetic.

Write M(u) for the r × b matrix with (k, j) entry β_k(u, e_j). Its entries are linear forms in u, and β_k(u, v) = (M(u) v)_k. So

  (∗) a nonzero rational v exists for a given rational u ≠ 0  iff  rank M(u) < b,

because the kernel of a rational matrix has a rational basis. The problem is therefore: is the rank-drop locus Z_L = { [u] ∈ P^{a−1} : rank M(u) < b } nonempty in rational points? It is the zero set of the b × b minors of M(u), forms of degree b in u (and Z_L = P^{a−1} when r < b).

The roles of a and b are symmetric (transpose the β_k), so PROD(a,b) and PROD(b,a) are the same problem.

**PLANE** denotes the problem: given a ternary form F ∈ Q[x,y,z] of degree ≥ 1, does F have a nontrivial rational zero?

## 1. Theorem A: min(a,b) ≤ 2 is decidable

**Theorem A.** PROD(a,b) is decidable whenever min(a,b) ≤ 2.

*Proof.* By symmetry let a ≤ 2. If a = 1 every vector of L is a product vector, so the answer is yes iff L ≠ 0, i.e. iff the joint kernel of the λ_k on Q^b is nonzero: linear algebra.

Let a = 2. Points of P^1(Q) are [0:1] and [1:s], s ∈ Q.
- For u = (0,1) compute rank M(0,1) over Q directly.
- For u = (1, s) put M(s) = M_0 + s M_1 ∈ Q[s]^{r×b}. Compute the rank ρ of M(s) over the field Q(s). If ρ < b, then rank M(σ) ≤ ρ < b for every σ ∈ Q, and the answer is yes. If ρ = b, let d(s) ∈ Q[s] be the gcd of the b × b minors of M(s); it is nonzero and equals, up to a unit, the product of the invariant factors of M(s) (its last determinantal divisor), so it is computable from a Hermite or Smith normal form of M(s) over the Euclidean ring Q[s]. For σ ∈ Q: rank M(σ) < b iff every b × b minor vanishes at σ iff d(σ) = 0. (If d(σ) = 0 then every minor, a multiple of d, vanishes at σ. Conversely the minors generate the same ideal of Q[s] as d, since Q[s] is a PID and d is their gcd; so d is a Q[s]-combination of the minors and vanishes at σ when they all do.)
- So the answer is yes iff rank M(0,1) < b, or ρ < b, or d has a rational root. Rational roots of a univariate rational polynomial are computable (rational root theorem). By (∗) every rational u found this way gives a rational v. ∎

*Remark.* Hermite normal form over Q[s] and factorisation over Q are polynomial time (Kannan 1985; Lenstra–Lenstra–Lovász 1982), so PROD(a,b) with min(a,b) ≤ 2 is in P. This is not used later.

## 2. The Veronese lemma

**Lemma V (Veronese linearisation).** Let n ≥ 1, d ≥ 1, and let F_1, …, F_s ∈ Q[x_0..x_n] be forms of degree d. Let N = C(n+d−1, n), the number of monomials of degree d−1 in n+1 variables, and index the coordinates of Q^N by these monomials m. Let L ⊆ Q^{n+1} ⊗ Q^N be cut out by the following bilinear forms in (u, v), u ∈ Q^{n+1}, v ∈ Q^N:
1. (*Veronese relations*) u_i v_m − u_j v_{m'} for all i, j and all m, m' with x_i m = x_j m';
2. (*equations*) for each t = 1..s, with F_t = Σ_μ c_{t,μ} x^μ over monomials μ of degree d, and for each μ a fixed choice i(μ) with x_{i(μ)} | μ: the form Σ_μ c_{t,μ} u_{i(μ)} v_{μ / x_{i(μ)}}.

Then L contains a nonzero rational product vector iff F_1 = … = F_s = 0 has a nontrivial rational zero. More precisely, for rational u ≠ 0, the rational v with u ⊗ v ∈ L are exactly v = λ ν(u), λ ∈ Q, where ν(u) = (u^m)_m is the degree-(d−1) Veronese vector, when F_t(u) = 0 for all t, and v = 0 otherwise.

*Proof.* Fix rational u ≠ 0 and choose k with u_k ≠ 0.

Step 1: the rational solutions v of the Veronese relations are exactly λ ν(u). The vector ν(u) satisfies them, since u_i u^m = u^{x_i m} = u^{x_j m'} = u_j u^{m'}. Conversely let v satisfy them, and put λ = v_{x_k^{d−1}} / u_k^{d−1}. We show v_m = λ u^m by induction on δ(m) = d − 1 − (exponent of x_k in m). If δ(m) = 0 then m = x_k^{d−1} and this is the definition of λ. If δ(m) > 0, pick j ≠ k with x_j | m and put m' = m x_k / x_j, so δ(m') = δ(m) − 1 and x_k m = x_j m'. The relation gives u_k v_m = u_j v_{m'} = u_j λ u^{m'} = λ u^{m} u_k, using u_j u^{m'} = u^{x_j m'} = u^{x_k m} = u_k u^m. Divide by u_k ≠ 0.

Step 2: on v = λ ν(u) the t-th equation form takes the value Σ_μ c_{t,μ} u_{i(μ)} λ u^{μ/x_{i(μ)}} = λ F_t(u).

Since ν(u) has the entry u_k^{d−1} ≠ 0, v = λ ν(u) is nonzero iff λ ≠ 0. Hence a nonzero v with u ⊗ v ∈ L exists iff F_t(u) = 0 for all t. ∎

For n = 2 the lemma gives, for every ternary form F of degree d, a subspace L_F ⊆ Q^3 ⊗ Q^{d(d+1)/2}, computable from F, with: L_F contains a rational product vector iff F has a nontrivial rational zero.

## 3. Theorem B: min(a,b) = 3 is exactly PLANE

**Theorem B.** PROD(3,·) := ⋃_b PROD(3,b) and PLANE are many-one equivalent:
(i) PLANE ≤_m PROD(3,·): a form F of degree d goes to L_F ⊆ Q^3 ⊗ Q^{d(d+1)/2} (Lemma V).
(ii) PROD(3,b) ≤_m PLANE, via ternary forms of degree ≤ b.

*Proof of (ii).* Given β_1..β_r on Q^3 × Q^b, form M(u) (r × b, entries linear in u ∈ Q^3).
- If r < b, or the rank of M(u) over Q(u_0,u_1,u_2) is < b, then rank M(u) < b for every u, and the instance is a yes-instance. Output a fixed yes-instance of PLANE (say F = x).
- Otherwise the b × b minors D_1, …, D_p are ternary forms of degree b, not all zero. Let g be their gcd in Q[u_0,u_1,u_2] and E_i = D_i / g. Then Z_L = V(g) ∪ V(E_1, …, E_p) (a point outside V(g) at which all D_i vanish makes all E_i vanish, and V(g) ⊆ V(D_1..D_p)).
- The E_i have gcd 1, so V(E_1..E_p) is finite: take a nonzero E_1 with prime factors π_1..π_q; for each π_l some E_i is not divisible by π_l, so a Q-linear combination E' = Σ c_i E_i avoiding the finitely many linear conditions "π_l | E'" exists and is computable; E_1 and E' are coprime ternary forms, and coprime plane curves meet in finitely many points, which contain V(E_1..E_p).
- The finitely many points of V(E_1..E_p) are computable as algebraic points (resultants), so whether one of them is rational is decidable. If so, output F = x. If not, output F = g if deg g ≥ 1, and the no-instance F = x² + y² + z² if g is a constant.

Correctness: Z_L(Q) ≠ ∅ iff V(g)(Q) ≠ ∅ or V(E)(Q) ≠ ∅, and by (∗) Z_L(Q) ≠ ∅ iff the instance is a yes-instance. The degree of g is ≤ b. ∎

**Corollary B1 (what PROD(3,·) knows).**
(a) PROD(3,6) decides, uniformly, whether a plane cubic over Q has a rational point. In particular an algorithm for PROD(3,6) would decide the existence of rational points on genus-one curves given as plane cubics, such as Selmer's 3x³ + 4y³ + 5z³ = 0. No such algorithm is known: the standard one assumes finiteness of the Tate–Shafarevich group.
(b) PROD(3,b) for b ≤ 2 is decidable by Theorem A and symmetry, consistent with (ii): forms of degree ≤ 2 are lines and conics, decided by the Hasse–Minkowski theorem.

**Proposition B2 (conditional decidability).** Assume (1) Sha(E/Q) is finite for every elliptic curve E/Q, and (2) Stoll's conjecture (Stoll, *Finite descent obstructions and rational points on curves*, Algebra & Number Theory 1 (2007), arXiv math/0606465): for every smooth projective curve C/Q of genus ≥ 2, finite abelian descent cuts out exactly C(Q). Then PLANE, and hence PROD(3,·), is decidable.

*Proof sketch, with named inputs.* Given F, factor F over Q. A Q-irreducible factor that is geometrically reducible has its rational points among the finitely many intersection points of its conjugate components, which can be checked. For a geometrically irreducible factor, first check the finitely many singular points for rationality. If none is rational, every rational point is smooth and lifts to the normalisation C̃, a smooth projective curve computable from F; conversely every rational point of C̃ maps to a rational point. So it suffices to decide C̃(Q) ≠ ∅.
- Genus 0: Hasse–Minkowski for the anticanonical conic.
- Genus ≥ 1: run a point search in parallel with a search for a finite level of abelian descent (n-coverings) at which the adelic descent set is empty. Under (1) for genus 1 (Manin: finite Sha implies that the Brauer–Manin obstruction is the only one for torsors under E) and (2) for genus ≥ 2, together with Stoll's theorem that on curves the Brauer set equals the finite abelian descent set, C̃(Q) = ∅ implies that the descent set is empty. Compactness of C̃(A_Q) then gives emptiness at some finite level. Computability of each finite level is a named input (Stoll 2007 discusses the computation of n-covering information). ∎

So the decidability of PROD(3,·) is expected but is open. Its undecidability would refute (1) or (2).

## 4. Theorem C: undecidability at a fixed format

**Theorem C.** There are fixed a_0, b_0 with PROD(a_0, b_0) undecidable (indeed Σ⁰₁-complete). When a and b are part of the input, PROD is Σ⁰₁-complete. Both statements use, as an input, Bhargava–Burungale (arXiv 2611.16130): ℤ is Diophantine in ℚ.

The uniform statement is known in other words. The rank-≤1 case of the minimum-rank problem over Q is equivalent to H10(Q) (Buss–Frandsen–Shallit, JCSS 1999, for affine matrix spaces), and the projective form also appears in our earlier packages. It is included for completeness. The new point is the fixed format.

*Proof.*
1. *Fixed affine universal family.* Let K ⊆ N be a fixed Σ⁰₁-complete set. By the Matiyasevich–Robinson–Davis–Putnam theorem with a fixed number of unknowns, there is P ∈ Z[t, z_1..z_9] with t ∈ K ⇔ ∃ z ∈ N⁹ P(t,z) = 0. By Bhargava–Burungale, Z = {x ∈ Q : ∃ w ∈ Q^e φ(x,w) = 0} for a fixed φ; with Lagrange's four squares, N is Diophantine over Q with a fixed number of unknowns. Substituting gives a fixed polynomial system G(t; x) over Z, in a fixed number m_0 of rational unknowns and of fixed degree, in which t enters only through the coefficients, such that the affine variety X_t = {G(t; ·) = 0} ⊆ A^{m_0} has X_t(Q) ≠ ∅ iff t ∈ K.
2. *Removing points at infinity (Poonen).* Poonen (JEMS 11 (2009), arXiv 0712.1782) constructs an explicit projective family V → P¹ over Q of Châtelet surfaces with V_τ(Q) ≠ ∅ for every τ ∈ P¹(Q) except exactly one, which we move to τ_∞ = [0:1]. (This is a named input; we use only this property.) Let X̄_t ⊆ P^{m_0} be cut out by the naive homogenisations G_j^h(t; y_0, …, y_{m_0}) of the equations of X_t (not the true closure, so that degrees and number of equations do not depend on t). Its points with y_0 ≠ 0 are exactly the points of X_t, and its points at infinity have y_0 = 0. Take V ⊆ P¹ × P^M closed, with π the first projection, and let q = y_0² + … + y_{m_0}², a form with no nontrivial rational zero. Define
   Y_t = { (y, w, p) ∈ X̄_t × P¹ × V : w_0 q(y) − w_1 y_0² = 0, π(p) = w }.
   For rational y the pair (y_0², q(y)) is nonzero, so w = [y_0² : q(y)] is determined, and w = [0:1] = τ_∞ iff y_0 = 0. Hence Y_t(Q) ≠ ∅ iff some y ∈ X̄_t(Q) with y_0 ≠ 0 exists, i.e. iff X_t(Q) ≠ ∅. Y_t is a closed subscheme of a fixed product of projective spaces, cut out by equations whose degrees and number do not depend on t. A Segre embedding followed by padding (replace each equation H of degree e < D by all H·x^α with |α| = D − e, which has the same zero set) puts Y_t in a fixed P^{n_0}, cut out by forms of one fixed degree D, with coefficients computable from t.
3. *Linearise.* Lemma V turns Y_t into a subspace L_t ⊆ Q^{n_0+1} ⊗ Q^{N_0}, N_0 = C(n_0+D−1, n_0), with a rational product vector iff Y_t(Q) ≠ ∅ iff t ∈ K. So PROD(n_0+1, N_0) is Σ⁰₁-hard. It is in Σ⁰₁ (search for u, v). ∎

The values a_0 = n_0 + 1 and b_0 = N_0 are explicit in principle. They depend on the size of the Bhargava–Burungale definition and of Poonen's family, and have not been computed.

## 5. Summary of the threshold

| min(a,b) | PROD(a,b) | status |
|---|---|---|
| 1 | linear algebra | PROVED |
| 2 | decidable, polynomial time (binary forms) | PROVED |
| 3 | ≡_m rational points on plane curves (PLANE); contains Selmer-type cubics | PROVED (equivalence); decidable CONDITIONAL on finiteness of Sha and Stoll's conjecture; unconditional status OPEN |
| ≥ a_0 (fixed) | Σ⁰₁-complete | PROVED, using Bhargava–Burungale and Poonen 2009 as inputs |

The first undecidable value of min(a,b) is unknown. It is ≥ 4 if Stoll's conjecture and Sha-finiteness hold.
