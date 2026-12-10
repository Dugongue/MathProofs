# The positive shadow law: what cancellation buys

Status: **informal, not independently audited.** Theorems 1–3, 5 and 6 are proved in full. Theorem 4 is proved in full except for the standard balanced-decomposition lemma for homogeneous circuits, which is cited. The completeness statement for the integer coefficient problem is cited with a caveat (§4). §5 on constraint satisfaction is an analogy supported by cited theorems, not a consequence of Theorem 1.

## The question

Subtraction is the most powerful single operation in algebraic complexity. The determinant has polynomial-size circuits, while every monotone circuit for the permanent, or for any polynomial with the same monomials, is exponential. Identity testing is trivial without subtraction and is a central open problem with it. Tropical circuits cannot solve the assignment problem in subexponential size, while the Hungarian algorithm, which subtracts, solves it in polynomial time. Local-consistency algorithms solve every tractable constraint language except those that encode linear equations over abelian groups.

This package gives one algebraic condition that controls all of these, and states exactly what is lost when the condition fails.

## Definitions

S is a commutative semiring with 0 ≠ 1. It is **zero-sum-free** if a + b = 0 implies a = b = 0, **entire** if ab = 0 implies a = 0 or b = 0, and **positive** if it is both. Examples of positive semirings are N, Q≥0, R≥0, 𝔹, the tropical semirings, max-times ([0,1], max, ·), N[G] for a torsion-free group G, and the truncated counting semirings {0, …, k} with truncated + and ·. Rings are never zero-sum-free. A semiring has **cancellation at 1** if 1 + u = 0 for some u.

𝔹[N^n] is the **support semiring**: finite sets of exponent vectors under union and Minkowski sum, with 0 = ∅ and 1 = {0}. The support of f ∈ S[x_1, …, x_n] is supp f = {e : coefficient of x^e is nonzero}.

An **S-circuit** is a directed acyclic graph with inputs x_i, constants from S, and gates + and ×. It computes a formal polynomial, and L_S(f) is the least size of an S-circuit computing f. A **support circuit** is a circuit over 𝔹[N^n] with inputs {e_i} and constants ∅ and {0}. L₊(E) is the least size of a support circuit computing E ⊆ N^n.

## The law

> **Positive shadow law.** Computation over S is governed by its shadow in 𝔹, namely by the support semiring, exactly when S is positive (Theorems 1–2). Then:
> 1. complexity is bounded below by support complexity, with equality over the best polynomial with given support, and this bound is the same for every positive semiring (Theorem 3);
> 2. zero tests are trivial, and coefficient tests are in NP (Theorems 5–6).
>
> Cancellation is precisely the failure of the shadow. What it buys is the whole gap between support complexity and true complexity: exponential for circuits (Theorem 4), from linear time to polynomial identity testing for identities, and from NP to coC=P for coefficient tests.

## §1 The shadow exists exactly without cancellation

**Theorem 1.** (a) The map s ↦ [s ≠ 0] is a semiring homomorphism S → 𝔹 if and only if S is positive. (b) If S has cancellation at 1 (in particular, if S is a ring), there is no semiring homomorphism S → 𝔹 at all.

*Proof.* (a) Additivity of the map is [a + b ≠ 0] = [a ≠ 0] ∨ [b ≠ 0]. Taking a, b ≠ 0 forces a + b ≠ 0 for all nonzero a, b, which with the trivial cases is exactly zero-sum-freeness. Multiplicativity is [ab ≠ 0] = [a ≠ 0] ∧ [b ≠ 0], which is exactly entireness. (b) If h is a homomorphism and 1 + u = 0, then 0 = h(0) = h(1) ∨ h(u) = 1 ∨ h(u) = 1, a contradiction. ∎

A homomorphism S → 𝔹 is the same thing as a strong prime ideal (the complement of its kernel is closed under + and ·), which is the retraction hypothesis of BooleanGadgetTransferLaw (5671756). Theorem 1(b) explains why that law's NP-hardness transfer can never start from a ring. Over Z, the repository needed a separate gadget (a primitive idempotent of the adjoint centre, FeasibleManinBilinearSystems, 0eaa0f3).

**Theorem 2 (support homomorphism).** supp : S[x] → 𝔹[N^n] is a semiring homomorphism if and only if S is positive.

*Proof.* If S is positive, the coefficient of x^e in f + g is f_e + g_e, which is nonzero iff f_e or g_e is nonzero (zero-sum-free), so supp(f + g) = supp f ∪ supp g. The coefficient of x^e in fg is Σ_{a+b=e} f_a g_b. Each summand is nonzero iff a ∈ supp f and b ∈ supp g (entire), and a sum with at least one nonzero summand is nonzero (zero-sum-free). So supp(fg) = supp f + supp g. Conversely, if a + b = 0 with a ≠ 0, then supp(a + b) = ∅ ≠ {0} = supp a ∪ supp b. If ab = 0 with a, b ≠ 0, then supp(ab) = ∅ ≠ {0} + {0}. ∎

## §2 Circuits: support complexity is universal over positive semirings

**Theorem 3.** Let S be positive. For every f ∈ S[x], L_S(f) ≥ L₊(supp f). For every finite E ⊆ N^n,

  min { L_S(f) : supp f = E } = L₊(E).

In particular the left side is the same number for all positive semirings.

*Proof.* Given an S-circuit for f, replace each constant c by supp c (∅ or {0}) and read the same graph over 𝔹[N^n]. By Theorem 2, each gate now computes the support of the polynomial it computed before, so the output is supp f. This gives the inequality. Conversely, given a support circuit for E, replace ∪ by +, Minkowski sum by ×, ∅ by 0 and {0} by 1, and read the graph over S. By Theorem 2 again, the support of the resulting polynomial f is E. ∎

**Theorem 4 (the cancellation gap for perfect matchings).** Let E_n ⊆ N^{n×n} be the set of exponent vectors of perfect matchings of K_{n,n}, that is the support of the permanent and of the determinant. Then L₊(E_n) ≥ 2^{Ω(n)}. Consequently, for every positive S, every S-circuit computing any polynomial with support E_n has size 2^{Ω(n)}. Over Z, the determinant, which has support E_n, has division-free circuits of size O(n⁴) (Berkowitz, Inform. Process. Lett. 18, 1984).

*Proof.* A support circuit for E_n can be made homogeneous with an O(n²) overhead: replace each gate by its homogeneous parts of degrees 0, …, n, which works in any graded semiring. In a homogeneous circuit of size s computing a homogeneous set of degree n, the balanced decomposition lemma (Hyafil 1979; Valiant 1980; see the survey of Shpilka and Yehudayoff, 2010) writes

  E_n = ⋃_{i ≤ s} (A_i + B_i),  with A_i + B_i ⊆ E_n,

where A_i is homogeneous of degree d_i ∈ [n/3, 2n/3] and B_i of degree n − d_i. The proof of that lemma is a formal identity about parse trees and uses no subtraction, so it holds in 𝔹[N^n].

Now fix a nonempty "rectangle" A + B ⊆ E_n with A of degree d. Every a ∈ A is a partial matching with d edges. If a, a' ∈ A covered different sets of vertices, any b ∈ B would have to cover exactly the complement of each, which is impossible. So all of A uses one fixed set of d rows and d columns, and B uses the complementary rows and columns. Hence |A + B| ≤ d!(n − d)!. Covering all n! perfect matchings requires

  s ≥ n! / max_{d ∈ [n/3, 2n/3]} d!(n − d)! = min_d C(n, d) ≥ C(n, ⌈n/3⌉) = 2^{Ω(n)}.

Dividing by the O(n²) homogenisation overhead keeps the bound 2^{Ω(n)}. The consequence for positive S is Theorem 3. ∎

The proof makes the role of cancellation visible. Over Z, the determinant's circuit computes intermediate polynomials whose supports are *not* inside E_n, and their extra monomials cancel. Theorem 2 forbids exactly this in every positive semiring.

**Idempotence on top of positivity.** For 𝔹 and the tropical semirings, a circuit computes a *function* rather than a formal polynomial, and absorption (x + xy = x) identifies sets with the same upward closure or the same lower envelope. Monotone Boolean and tropical complexity is therefore at most L₊, and lower bounds need more than Theorem 3 (Razborov's approximation method; Jerrum and Snir's separate tropical argument). This is the idempotence law of IdempotenceCapsOnlyThroughClosure acting on circuits: absorption can only make things cheaper, never harder.

## §3 Identity and zero tests

**Theorem 5.** (a) Let S be positive with computable operations. Whether an S-circuit computes the zero polynomial is decidable in linear time. (b) Equality of two N-circuits is polynomial-time equivalent to polynomial identity testing for Z-circuits.

*Proof.* (a) Evaluation at the all-ones point, E ↦ [E ≠ ∅], is a homomorphism 𝔹[N^n] → 𝔹. Composing with Theorem 2, f = 0 iff the Boolean image of the circuit, with every input set to 1 and every nonzero constant set to 1, outputs 0. (b) An N-circuit is a Z-circuit, and Φ ≡ Ψ iff Φ − Ψ ≡ 0. Conversely, split each gate of a Z-circuit into a pair (p⁺, p⁻) of N-circuits computing p = p⁺ − p⁻. For sums, (p + q)^± = p^± + q^±. For products, (pq)⁺ = p⁺q⁺ + p⁻q⁻ and (pq)⁻ = p⁺q⁻ + p⁻q⁺. A constant c becomes (max(c, 0), max(−c, 0)). The size grows by a constant factor, and Φ ≡ 0 iff Φ⁺ ≡ Φ⁻. ∎

So positivity makes the *zero* test trivial, and equality is hard exactly because comparing two positive objects reintroduces one subtraction. Polynomial identity testing is in coRP (Schwartz 1980; Zippel 1979), and derandomising it implies circuit lower bounds (Kabanets and Impagliazzo, Comput. Complexity 13, 2004).

## §4 Coefficient tests

MON_S: given an S-circuit Φ and a monomial x^m with m in unary, decide whether the coefficient of x^m in Φ is nonzero.

**Theorem 6.** (a) For every positive S with computable operations, MON_S is NP-complete. (b) MON_Z is NP-hard and lies in coC=P. If MON_Z were in NP, then C=P = coNP and the polynomial hierarchy would collapse to its second level.

*Proof.* (a) *Membership.* First replace every gate that computes the zero polynomial by the constant 0, using Theorem 5(a). In a positive semiring the coefficient of x^m is a finite sum, over the parse trees of Φ that produce x^m, of products of nonzero constants. Each product is nonzero (entire), so the sum is nonzero iff at least one such parse tree exists (zero-sum-free). A parse tree for a monomial of degree D has at most D variable leaves. Its "skeleton", the nodes with a variable below them, has at most D leaves and paths of length at most |Φ|, so size O(D|Φ|). Each constant-only subtree hanging off the skeleton can be replaced by the claim "this gate has a nonzero constant term". That claim is checked in polynomial time by evaluating the Boolean image at the all-zeros point, since E ↦ [0 ∈ E] is a homomorphism 𝔹[N^n] → 𝔹. The skeleton together with these claims is a polynomial-size certificate.

*Hardness*, from exact cover by 3-sets. Given a family 𝒯 of 3-subsets of a universe of size 3q, let Φ compute (Σ_{T ∈ 𝒯} x^T)^q, of size O(|𝒯| + q). The coefficient of x_1 ⋯ x_{3q} is q! times the number of exact covers, read as a sum of that many 1's in S. Since S is zero-sum-free with 1 ≠ 0, it is nonzero iff an exact cover exists.

(b) The same reduction works over Z, because all of its coefficients are positive. The coefficient of a fixed monomial of a polynomial-size, polynomial-degree Z-circuit is a GapP function, so MON_Z ∈ coC=P. (It is coC=P-complete if the integer permanent, which is the coefficient of x_1 ⋯ x_n in ∏_i Σ_j a_ij x_j, is GapP-complete under many-one reductions, as is standard after Valiant 1979 and Fenner, Fortnow and Kurtz 1994; we did not re-derive that the reduction is many-one.) If MON_Z ∈ NP, then coC=P ⊆ NP, so C=P ⊆ coNP; since coNP ⊆ C=P always, C=P = coNP. By Torán (J. ACM 38, 1991), NP^{PP} = NP^{C=P}, which then equals NP^{coNP} = Σ₂. By Toda's theorem, PH ⊆ P^{PP} ⊆ Σ₂. ∎

Positivity turns "is this monomial present" into the search for one derivation. Cancellation turns it into an exact count, because derivations may cancel.

## §5 The same line in constraint satisfaction (analogy)

Datalog, the language of local-consistency algorithms, is a least fixed point of positive existential formulas. It is the relational counterpart of a monotone circuit. For finite templates:

- a core template is solved by local consistency (has bounded width) if and only if it cannot express linear equations over a finite abelian group, that is, iff its algebra omits the unary and affine types (Barto and Kozik, J. ACM 61, 2014, confirming a conjecture of Feder and Vardi, and of Larose and Zádori);
- linear equations over Z_p are not definable even in fixed-point logic with counting (Atserias, Bulatov and Dawar, Theoret. Comput. Sci. 410, 2009). They need rank operators, which is linear algebra, which is cancellation.

So in constraint satisfaction, too, the single thing that positive (monotone) algorithms cannot do is cancel. We record this as an analogy. Theorem 1 does not imply it, since the templates are relational and not semirings.

## §6 Instance table

| # | Known result | Clause | How it is the special case |
|---|---|---|---|
| 1 | Negation can be exponentially powerful: a positive-coefficient family with polynomial circuits using subtraction (via Pfaffians) needs exponential monotone circuits (Valiant, TCS 12, 1980) | circuits, gap | Theorems 3–4: monotone means positive S = R≥0; the lower bound is a support bound |
| 2 | Monotone arithmetic and tropical circuits for the permanent need exponential size (Jerrum and Snir, J. ACM 29, 1982; Schnorr 1976) | circuits, lower bound | the argument uses only the monomial set, so it is a bound on L₊(E_n) (Theorem 4 gives a self-contained version) |
| 3 | Division-free polynomial-size circuits for the determinant (Berkowitz 1984) | circuits, cancellation side | same support E_n over a ring, where Theorem 2 fails |
| 4 | Monotone Boolean complexity of perfect matching is n^{Ω(log n)} (Razborov 1985), and it is in P (Edmonds 1965); exponential monotone versus polynomial gap (Tardos, Combinatorica 8, 1988, via the Lovász theta function) | circuits, positive and idempotent | 𝔹 is positive; the algorithms that escape the bound use cancellation (determinants, semidefinite programming) |
| 5 | Assignment: exponential tropical circuits (Jerrum–Snir) but polynomial time by the Hungarian algorithm (Kuhn 1955) | circuits, tropical | the Hungarian algorithm's reduced costs subtract dual potentials; tropical circuits are positive |
| 6 | Polynomial identity testing in coRP, derandomisation open (Schwartz–Zippel; Kabanets–Impagliazzo 2004) | identity tests | Theorem 5: positive zero test trivial, positive equality equals PIT |
| 7 | Bounded width ⟺ no affine behaviour (Barto–Kozik 2014); not in FPC (Atserias–Bulatov–Dawar 2009) | CSP analogy | §5 |
| 8 | BooleanGadgetTransferLaw (5671756): NP-hardness transfers along a retraction onto 𝔹, which exists iff there is a strong prime ideal | shadow existence | Theorem 1: rings never have one, hence the separate gadget over Z (0eaa0f3) |
| 9 | Binomial H10 over Z: the support semilattice supplies the NP upper bound (MonoidSchemeShadowOfManinsTheorem, 9038dd0) | shadow as certificate | binomial systems have controlled supports; the support map gives the certificate, as in Theorem 6(a) |
| 10 | Monotone VP ≠ monotone VNP (Yehudayoff 2019; Srinivasan 2020) and exponential separations of monotone and general circuits | circuits, lower bound | rectangle and support arguments, i.e. bounds on L₊ |

## §7 New cases

1. **Universality (proved, Theorem 3).** The least circuit size of a polynomial with prescribed support is the same over every positive semiring. Special cases over N, R≥0 and the tropical semiring are classical. The equality over all positive semirings, for example the truncated counting semirings {0, …, k}, N[Z^k], max-times, and formal polynomials over 𝔹, is stated here. It may be folklore; we found no explicit statement.
2. **Coefficient tests (proved, Theorem 6).** MON_S is NP-complete for every positive S, against coC=P for Z. Unless the hierarchy collapses, cancellation strictly raises the complexity of "is this monomial present".
3. **Prediction (conjecture).** Zero divisors are a weak form of cancellation. In a zero-sum-free semiring with zero divisors (such as N[ε]/(ε²) with nonnegative coefficients, or the Łukasiewicz semiring), Theorem 2 fails only through products. We conjecture that Theorem 3's lower bound still holds for every such S whose zero divisors are nilpotent, with the support replaced by the support modulo the nilradical. Evidence: with ε² = 0, a product of n factors (a_i + ε b_i) expands to ∏ a_i + ε Σ_i b_i ∏_{j≠i} a_j, which is a derivative computation. Derivatives of monotone circuits are themselves computed by monotone circuits of linear size (the Baur–Strassen construction uses no subtraction), so no gain is visible.

## Open questions

1. Prove or refute the nilpotent conjecture in §7.3. Is there any zero-sum-free S, with zero divisors, over which some polynomial with support E_n has subexponential circuits?
2. Is there a single algebraic statement that implies both §2 and §5, for example in terms of the Mal'tsev term x − y + z as the shared source of the circuit and CSP gaps?
3. For idempotent positive semirings, exactly how much does absorption lower L₊ (the gap between formal and functional complexity)?

## Credits

Classical results are due to Valiant; Jerrum and Snir; Schnorr; Berkowitz; Razborov; Tardos; Edmonds; Kuhn; Schwartz; Zippel; Kabanets and Impagliazzo; Toda; Torán; Fenner, Fortnow and Kurtz; Hyafil; Shpilka and Yehudayoff; Barto and Kozik; Feder and Vardi; Larose and Zádori; Atserias, Bulatov and Dawar; Yehudayoff; and Srinivasan, as cited. Repository packages are cited by name and commit. New here: the formulation of positivity as the existence of the shadow (Theorems 1–2) unifying these gaps, Theorem 3's universality, Theorem 6, and the conjecture in §7.3.
