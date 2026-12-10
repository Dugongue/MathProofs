# Functional universality for bounded equations

Status: **informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

## The question

NoDichotomyForBoundedExistentialProblems (4bd2f9a) showed that bounded existential problems over infinite structures with a polynomially coded bounding device realise every conjunction-closed degree, so a P / NP-complete dichotomy for them is equivalent to P = NP. Its construction used a unary *predicate*. The CSP dichotomy (Bulatov, arXiv 1703.03021; Zhuk, arXiv 1704.01914) and its algebraic form for equation solving (Larose–Zádori, systems of polynomial equations SysPol) suggest that *algebras* behave better than relational structures. Open question 1 of 4bd2f9a: does universality survive in a purely functional language, for unary algebras or semigroups? The obvious attempt, replacing the predicate by a characteristic operation χ, fails: χ(w) = ⊥ is itself an equation, so complements of A leak into the problem.

## Answer: yes, with one unary operation, and for nilpotent semigroups of class 3

The fix is to encode membership by **preimages** rather than values. "w has a preimage under g" is a positive existential statement; "w has no preimage" is not expressible by any system of equations.

Setting as in 4bd2f9a: a device is an increasing chain of finite subsets M_N with union M, elements coded by strings of length polynomial in N, membership and operations polynomial time (relative to A where stated). BEX(M, D): given a finite system of term equations with constants and N in unary, is there a solution in M_N? A^∧ is the set of finite tuples of members of A.

| # | Statement | Status |
|---|---|---|
| F1 | **One unary operation.** For every language A there is a mono-unary algebra G_A = (M; g) with g(g(x)) = g(g(y)) for all x, y, and a device by finite *subalgebras*, such that BEX(G_A) ≡_m A^∧. If A ∈ NP the universe, the device and g are polynomial time outright (no oracle) | PROVED |
| F2 | **Nilpotent semigroups.** For every language A there is a semigroup S_A with S_A·S_A·S_A = {0} (nilpotent of class 3, hence locally finite) and a device by finite *subsemigroups* such that BEX(S_A) ≡_m A^∧; polynomial time outright if A ∈ NP | PROVED |
| F3 | **Dichotomy ⟺ P = NP**, already inside each of the two classes: mono-unary algebras satisfying g∘g = constant with subalgebra devices; 3-nilpotent semigroups with subsemigroup devices. If P ≠ NP both classes contain members whose bounded problem is in NP, not in P and not NP-complete, and one with a graph-isomorphism-complete bounded problem | PROVED (Ladner, Turing form, as in 4bd2f9a) |
| F4 | **Local tractability does not globalise.** Every finite slice of G_A and of S_A has a polynomial-time system-solving problem (one uniform algorithm with a lookup table), and the union realises an arbitrary degree | PROVED |
| F5 | **The identity element is the dividing line for semigroups.** Adjoining an identity to S_A gives a locally finite monoid whose bounded problem is NP-hard for every A (NP-complete when A ∈ NP) with a device by submonoids (CliffordMonoidsAreTheTractableMonoids, 3318a50, via Klíma–Tesson–Thérien / Tesson). So locally finite monoids obey a P / NP-complete dichotomy while locally finite semigroups without identity realise every conjunction-closed NP degree | PROVED (hard side cited) |

## Why this matters outside logic

Equation solving over semigroups is studied for its own sake (Klíma, Tesson and Thérien, "Dichotomies in the complexity of solving systems of equations over finite semigroups", Theory Comput. Syst. 40, 2007). For finite semigroups the dichotomy holds (finite algebra, so Larose–Zádori plus Bulatov–Zhuk). F2 and F4 show that it cannot be extended to locally finite semigroups, even nilpotent ones of class 3, by any slice-wise algebraic invariant, while F5 shows that it does extend to locally finite monoids. For the general "algebra decides complexity" programme the lesson is that restricting from relational structures to algebras buys nothing; what buys a dichotomy is an algebraic *variety* condition (congruence modularity, f909488; identity element plus semigroup law, 3318a50), not functionality of the language.

## Corollary table

| Prior result | Relation |
|---|---|
| NoDichotomyForBoundedExistentialProblems, 4bd2f9a, Theorem A (predicate U) and open question 1 | F1 and F2 answer question 1 positively for unary algebras (one operation) and semigroups; the predicate is replaced by a preimage condition |
| Bodirsky–Grohe, ICALP 2008 (every problem is the CSP of an infinite relational structure) | F1 / F2: a bounded, algebraic analogue with a finite functional signature |
| Larose–Zádori, IJAC 16 (2006): SysPol of a finite algebra is P or NP-complete | F4: true slice by slice, false for the union |
| Klíma–Tesson–Thérien (2007), Tesson: finite monoids are tractable iff commutative unions of groups | F5: lifts to locally finite monoids (3318a50) but fails for semigroups without identity |
| LocallyFiniteCongruenceModularDichotomy, f909488: device-independent dichotomy for locally finite CM algebras | semigroups and mono-unary algebras are not congruence modular; F2 shows the CM hypothesis there cannot be dropped |
| CompactnessIsCertificateLength, 1949efd | consistent: all problems here are in NP via certificate length when A ∈ NP |
| **New** | a locally finite semigroup (class-3 nilpotent) with graph-isomorphism-complete bounded equation problem; the identity element as the exact switch between dichotomy and universality |

## Open questions

1. **Finitely generated versions.** Finitely generated nilpotent semigroups are finite, so F2 cannot be made finitely generated as it stands. For finitely generated unary algebras with letter-appending operations the natural construction yields the conjunctive closure of a *suffix-completion* language {(w, s) : ∃c R(w, cs)} instead of A; this equals the degree of A for self-reducible witness relations (enough for F3), but not obviously in general. Is every conjunction-closed NP degree the bounded problem of a finitely generated semigroup?
2. **Commutative semigroups.** In the commutative version of S_A the solver must decide which factor of a product plays the role of g, and the resulting Boolean layer mixes parity constraints with long NAND chains. Is there a commutative 3-nilpotent semigroup with NP-intermediate bounded problem (assuming P ≠ NP)? Commutative Clifford monoids are tractable (3318a50); commutative nilpotent semigroups are the natural next class.
3. For which semigroup varieties V does every locally finite member satisfy the dichotomy under subsemigroup devices? F5 says monoids do; F2 says 3-nilpotent semigroups do not.

## Credits

M. Bodirsky and M. Grohe (infinite-template non-dichotomy); R. E. Ladner (intermediate degrees); B. Larose and L. Zádori (SysPol); O. Klíma, P. Tesson and D. Thérien (equations over finite semigroups and monoids); A. A. Bulatov and D. Zhuk (CSP dichotomy).
