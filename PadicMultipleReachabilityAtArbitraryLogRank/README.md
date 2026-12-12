# Arbitrary logarithmic rank for p-adic multiple reachability

**Status.** Conditional written proof. The analytic decision input is [Mariaule's Theorem 4.3](https://arxiv.org/abs/1408.0900) under p-adic Schanuel. The arithmetic input for finite visits is effective truncated Vojta. We use the statements of the December 12 OpenAI manuscripts without certifying their proofs.

## 1. The problem and result

Fix a finite nonempty set of odd primes. At each p take rational matrices diagonalizable over ℚ_p with all eigenvalues p-adic units. Each local condition is an arbitrary semialgebraic formula over ℚ_p in the entries of finitely many powers M^n, with algebraic parameters specified by polynomials and isolating balls. One may use different matrices at different primes. The same nonnegative integer time variables occur across primes and satisfy an arbitrary Presburger constraint.

**Finite visits.** It is decidable whether some choice of times satisfies all the conditions, assuming both inputs below. There is **no bound on the rational rank of the p-adic logarithms**. The matrices need not commute. Thus we may ask about products of powers in a fixed order, about visits from a common unknown starting point, or about matching schedules at several primes.

**Infinite visits.** At each p take one such matrix M_p and semialgebraic source S_p and target T_p. Under the analytic input alone it is decidable whether some fixed tuple of local starting points y_p in S_p satisfies M_p^n y_p ∈ T_p for infinitely many simultaneous n. In every positive instance the simultaneous visit times contain an infinite arithmetic progression.

These assertions extend the rank-one results of the MathProofs package *PadicMultipleReachabilityMeetsFourExponentials*. At one prime the finite statement includes ordered visits by writing

    ∃ y ∈ S   ⋀_i M^(n_i) y ∈ T_i,       n_1 < ⋯ < n_m.

The initial points at distinct places are independent. We do not decide whether they can be required to come from one global rational point.

### Inputs

* [Full p-adic Schanuel, OpenAI family 382](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/build/main.tex), main theorem, gives the transcendence-degree lower bound for the exponential on v_p(z)>1/(p−1) in ℂ_p. Together with Mariaule this supplies decidability of (ℤ_p,+,·,0,1,x↦exp(px)) at each fixed odd p. We use the full statement. Independence of logarithms of algebraic numbers alone would not justify invoking it.
* [Effective truncated Vojta, OpenAI family 383](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex), Theorem A, including its option to prescribe any integral additive constant in positive dimension. We use only degree-one points over number fields.

## 2. Arithmetic equality tests from Theorem A

**Lemma.** Given nonzero algebraic numbers defining a group map φ from ℤ^r to a split torus T and a closed algebraic subset V of T over the algebraic numbers, one can compute φ⁻¹(V) as a finite union of cosets of subgroups of ℤ^r.

Work over a number field enlarged whenever necessary. Decompose V into geometric irreducible components and argue by dimension. For a point, membership and the inverse coset are computed by multiplicative relations among algebraic numbers. One implementation factors principal ideals and works in a finitely generated S-unit group with torsion, using effective number-field unit algorithms and Smith normal form.

For an irreducible component Y let B be its connected translation stabilizer. This subtorus is effective. Quantifier elimination in algebraically closed fields computes the subgroup defined by tY=Y. Decompose into components and take the one containing 1. One can enumerate integer character lattices until their common kernel equals B, testing equality by elimination. Use a monomial coordinate change to write T=B×T′. Then Y=B×Y′ for closed Y′ in T′, with finite stabilizer. If B is positive-dimensional, recurse on Y′ with the projected map. Thus assume Y positive-dimensional with finite stabilizer.

Take a smooth projective resolution X of a compactification of Y in a product of projective lines. Make the reduced inverse image D of the toric boundary a normal-crossing divisor. Keep exceptional divisors over the interior out of D. These constructions are effective in characteristic zero. Alternatively search for projective equations, a morphism and inverse on dense opens, checking smoothness, the boundary and normal crossings algebraically. By [Abramovich's theorem on subvarieties of semiabelian varieties](https://www.numdam.org/item/CM_1994__90_1_37_0/), L=K_X+D is big.

Choose a number field K for the data and S including all infinite places, primes supporting coordinates of the generators of φ, and bad primes of the fixed models and morphism. The morphism to the product of projective lines and the containment of the boundary image in the toric boundary spread out after inverting finitely many computable primes by clearing denominators in the equations and ideal containments. Hence any lift of a point of the image of φ, on the open where the resolution is an isomorphism, has truncated boundary count zero outside S.

There is a computable nonzero section s of L. Wedge the logarithmic differentials of a transcendence basis chosen from the torus coordinates. Their divisors of zeros and poles as functions are supported on D, so the differentials have at most logarithmic poles. The wedge is generically nonzero in characteristic zero. Choose a sufficiently positive bundle H so H and H+L are globally generated. Choose generators of H+L including the products of s with all the chosen generators of H. With these two presentations, h_L=h_{H+L}−h_H is nonnegative off the zero locus of s, since each local coordinate maximum is at least the corresponding maximum multiplied by the local size of s, and these factors cancel by the product formula.

Apply Theorem A with A=L, the same height presentation, ε=1/2, degree bound 1 and an integer C<−log|disc K|/[K:ℚ]. Outside its computable proper exceptional set, such a lift would satisfy

    0 ≤ h_L/2 ≤ log|disc K|/[K:ℚ] + C < 0.

Therefore all desired points lie in a computable proper closed subset of Y. Take the images of the exceptional set and the zero locus of s under the proper resolution map and add the complement of the isomorphism open, restricting back to Y. Dimension has dropped. Recursion proves the lemma. No enumeration of an unspecified finite set of exceptional integral points is used.

## 3. Separate equations from open conditions

First treat every matrix entry of every indicated power as a free variable. At each p apply Macintyre quantifier elimination for p-adically closed fields. In particular, eliminate any common source variables before substituting the times. Split into finitely many branches, each a conjunction of polynomial equalities and open conditions. Indeed a nonzero m-th-power class is open in ℚ_p^×, its complement there is open, and vanishing of the tested polynomial is a separate branch. Boolean combinations are handled by splitting successively at each zero test.

Each entry of M^n is a linear combination of λ^n over algebraic numbers in ℚ_p, by the split diagonalization hypothesis. Every equality is therefore a polynomial condition on a list of algebraic powers. These are values of group maps out of the common ℤ^r. Apply §2 separately for each local equality, respecting its chosen embedding. Intersect the resulting cosets and the original Presburger constraint. Standard effective semilinearity writes the allowed tuples as a finite union of sets

    a + v_1 ℕ + ⋯ + v_d ℕ

with nonnegative integer coordinates. There is no need for the displayed parametrization to be injective. Every choice of its coefficients now satisfies every equality.

## 4. Open tests and simultaneous times

For one such set, split its d free coefficients into residue classes modulo a common multiple L of all p−1. Every powered scalar then has the form

    c · ∏_j u_j^(t_j),     t_j ∈ ℕ,     u_j ∈ 1+pℤ_p.

All constants are algebraic. This map extends continuously to ℤ_p^d and is definable in the exponential structure. Indeed solve exp(pz_j)=u_j for the unique z_j in ℤ_p and use exp(pz_j t_j). The fraction field is interpretable, and algebraic parameters are definable by isolating balls. Thus Mariaule's theorem decides whether the local open tests have a common solution in ℤ_p^d at that prime.

If this holds for every prime, the product of local solution sets is open and nonempty. The diagonal image of ℕ^d is dense in that product space by the Chinese remainder theorem, so some common integer tuple works. The reverse implication is immediate. Zero free coefficients give a direct truth test. This completes finite visits.

## 5. Infinitely many visits

Split n=s+Lt with L as above. For fixed y_p the local condition in t ∈ ℤ_p is now a semialgebraic test on analytic coordinate functions, definable using the same exponential. After semialgebraic elimination each tested polynomial becomes a restricted power series on ℤ_p. An identically zero series has fixed truth values in the atomic tests. Each remaining series has only finitely many zeros by Strassmann's theorem. Away from these zeros all tests are locally constant. Hence an infinite local time set contains a ball.

If infinitely many integers work at all primes, some residue s works infinitely often, so every local time set has interior at those same source points. Conversely, for one common s, if at each prime some source point works throughout a ball, CRT gives a progression of simultaneous times for those fixed points. The local requirement is first-order: there exist a source, a centre in ℤ_p and a nonzero radius parameter b in ℤ_p such that every t in the coset centre+bℤ_p works. Decide each by Mariaule and try the finitely many s. No Vojta input enters this argument.
