# Real-analytic versus smooth functions of one complex variable: proofs

## 0. Setting

Identify C with R², z = x + iy. For a ring R of complex-valued functions on C containing C[z], a *system* is a finite set of polynomial equations in unknowns x_1, ..., x_n with coefficients in Q̄[z] (or in the plain language {0, 1, +, ·, z}). Sol(R) is the set of systems with a solution in R^n. Rings considered:

C[z] ⊂ O(C) ⊂ C^ω(C) ⊂ C^∞(C) ⊂ C(C, C),

with C^ω meaning real-analytic in (x, y) on all of R², C^∞ smooth on R², O(C) entire functions. Also C[z, z̄] = C[x, y] ⊂ C^ω. If R ⊆ R' then Sol(R) ⊆ Sol(R').

Previously known (earlier package `SmoothEntireFunctionsOneComplexVariable`): Sol(C[z]) ⊊ Sol(O(C)) ⊊ Sol(C^ω) ⊆ Sol(C^∞) ⊊ Sol(C(C, C)), with the middle inclusion left open. Theorem 1 closes it.

## 1. The bump system

Let B be the system in unknowns a, b, q, r, w:

    a · b = 0,
    a = 1 + z · q,
    w + 1 = z,
    b = 1 + w · r.

It is written in the plain language {0, 1, +, ·, z} (the third equation just names z − 1).

**Lemma 1.1.** In any ring R of functions C → C containing z, a solution of B satisfies a(0) = 1 and b(1) = 1.

*Proof.* Evaluate the second equation at 0: a(0) = 1 + 0 · q(0) = 1. The third gives w(1) = 0, and the fourth evaluated at 1 gives b(1) = 1. ∎

**Lemma 1.2.** B has a solution in C^∞(C).

*Proof.* Fix a smooth χ : R → [0, 1] with χ(t) = 1 for t ≤ 1/16 and χ(t) = 0 for t ≥ 1/9 (standard construction from exp(−1/t)). Put

    a(z) = χ(|z|²),   b(z) = χ(|z − 1|²),   w = z − 1.

Both a and b are smooth, being χ composed with polynomials in x, y. The support of a lies in the closed disc |z| ≤ 1/3 and that of b in |z − 1| ≤ 1/3; these discs are disjoint, so a · b = 0.

Define q(z) = (a(z) − 1)/z for z ≠ 0 and q(0) = 0. Since a − 1 vanishes identically on the open disc |z| < 1/4, q is identically 0 there, and on C \ {0} it is a quotient of smooth functions with nonvanishing denominator. The two descriptions agree on the overlap 0 < |z| < 1/4, so q ∈ C^∞(C) and a = 1 + z q everywhere. In the same way r(z) = (b(z) − 1)/(z − 1) (and r(1) = 0) is smooth, since b − 1 vanishes on |z − 1| < 1/4, and b = 1 + w r. ∎

**Lemma 1.3.** B has no solution in any ring R with C[z] ⊆ R ⊆ C(C, C) that is an integral domain. In particular B has no solution in C^ω(C), O(C), C[z, z̄] or C[z].

*Proof.* If R is a domain and a b = 0 then a = 0 or b = 0 as functions, contradicting a(0) = 1 or b(1) = 1 (Lemma 1.1). It remains to see that the listed rings are domains. C[z], C[z, z̄] = C[x, y] are polynomial rings over a field. For C^ω(C) (which contains O(C)): let f, g be real-analytic on R² with f g = 0 and f ≠ 0. Then f is nonzero at some point, hence on a nonempty open set U, so g vanishes on U. The zero set of a real-analytic function on a connected open set that contains a nonempty open set is everything (identity theorem: the set of points where all partial derivatives of g vanish is closed, and it is open because g equals its Taylor series near each point; it contains U and R² is connected). So g = 0. ∎

**Theorem 1.** B ∈ Sol(C^∞) \ Sol(C^ω). Hence

Sol(C[z]) ⊊ Sol(O(C)) ⊊ Sol(C^ω) ⊊ Sol(C^∞) ⊊ Sol(C(C, C)),

and moreover Sol(C^∞) ⊄ Sol(C[z, z̄]) (B again).

*Proof.* Lemmas 1.2 and 1.3; the other strict inclusions are from the earlier package (holomorphic unit system, Picard system, Hölder system a²b³ = z). ∎

**Remark 1.4 (generic fibre).** Over the field C(z) the solution set of B is the union of two lines, {a = 0, q = −1/z, b = 1 + w r} and {b = 0, r = −1/w, a = 1 + z q}; it is positive-dimensional, as every separating system must be (Remark A.2 of the earlier package). The smooth solution of Lemma 1.2 lies on the first line near z = 1, on the second near z = 0, and on both where a = b = 0: it *switches components*. Section 2 shows that this is exactly what integral domains forbid.

## 2. Domains cannot switch components

**Proposition 2.** Let R be an integral domain with C[z] ⊆ R ⊆ C(C, C). Let S be a system with coefficients in Q̄[z] and I ⊆ Q̄[z][x_1, ..., x_n] its ideal. Let P_1, ..., P_k be the minimal primes of I with P_i ∩ Q̄[z] = 0 ("horizontal" primes; they correspond to the irreducible components of the generic fibre over Q̄(z)). Then S is solvable in R iff for some i the system given by generators of P_i is solvable in R. The primes P_i are computable from S.

*Proof.* "If" is clear since P_i ⊇ I. Conversely let φ : C[z][x] → R be the C[z]-algebra map sending x_j to a solution. Its kernel K is prime (R is a domain) and contains I · C[z][x]. Also K ∩ C[z] = 0, since a nonzero polynomial in z is a nonzero function. Because Q̄ is algebraically closed, for every prime P of Q̄[z][x] the ring (Q̄[z][x]/P) ⊗_Q̄ C is a domain, so P · C[z][x] is prime; and the minimal primes of I · C[z][x] are exactly the P · C[z][x] for P a minimal prime of I (flat base change along the field extension Q̄ ⊂ C, plus the going-down/lying-over correspondence of minimal primes, which holds for extensions of the coefficient field of a finitely generated algebra over an algebraically closed field). Hence K contains P · C[z][x] for some minimal prime P of I, and P ∩ Q̄[z] ⊆ K ∩ C[z] = 0, so P is horizontal. Thus the solution solves the system of P. Computability: primary decomposition over Q̄[z][x] is effective (Gröbner bases over number fields; finitely many algebraic numbers suffice). ∎

So in O(C), C^ω, C[z, z̄] and every other domain in the interval, H10 reduces effectively to systems whose generic fibre is irreducible over Q̄(z) (equivalently over C(z)). Theorem 1 shows the reduction is false in C^∞ and C(C, C): there a solution may move between components across the locus where they meet.

## 3. Quasianalytic classes

**Proposition 3.** Let M = (M_k) be a log-convex sequence with M_0 = 1 and let C^M(R²) be the Denjoy–Carleman class of smooth functions with |∂^α f| ≤ C A^{|α|} M_{|α|} on compacts. Assume C^M contains z and is closed under division by functions in C^M that do not vanish on an open set (true for the classical cases below). Then:

(i) if C^M is quasianalytic (Σ M_{k−1}/M_k = ∞), B is not solvable in C^M;
(ii) if C^M is non-quasianalytic and contains compactly supported functions equal to 1 near a point (e.g. Gevrey classes G^s, s > 1), B is solvable in C^M.

*Proof.* (i) Quasianalytic classes are closed under products (log-convexity) and the restriction of f ∈ C^M(R²) to a line is in the one-variable class C^M (a k-th directional derivative is a combination of 2^k partials, which only changes A). By the Denjoy–Carleman theorem a one-variable C^M function vanishing on an interval vanishes on the line. If f g = 0 and f ≠ 0 on an open set U, then g = 0 on U, and g restricted to every line through a point of U vanishes on an interval, hence identically; such lines cover R², so g = 0. So C^M is a domain and Lemma 1.3 applies verbatim. (ii) Repeat Lemma 1.2 with χ taken in the class; the quotients q, r are 0 near the removed point and quotients by z, z − 1 elsewhere. ∎

Thus the bump system B detects quasianalyticity: it is solvable in every non-quasianalytic Gevrey class and in no quasianalytic class.

## 4. What remains open

- Decidability of H10 (constant z) over C^∞(C), C^ω(C), O(C). Proposition 2 reduces the domain cases to irreducible generic fibre; Theorem 1 shows that C^∞ inherits the component-switching freedom of continuous functions, which is the mechanism behind the decidability of C(C, C), but the Hölder-type rate obstructions (a²b³ = z) are not captured by any known local criterion.
- Strictness of Sol(C^∞) ⊆ Sol(C^k) for finite k. The Hölder systems only produce exponents ≤ 1/5; none of the arguments above gives a system whose continuous solutions are forced to have regularity strictly between C^k and C^∞.

## 5. Sources

- Identity theorem for real-analytic functions; Denjoy–Carleman theorem (Carleman 1926; see Hörmander, *The Analysis of Linear Partial Differential Operators I*, §1.3).
- Earlier packages of this repository: `SmoothEntireFunctionsOneComplexVariable`, `ContinuousComplexFunctionsOneVariable`.
- Effective primary decomposition: Gianni–Trager–Zacharias (1988).
