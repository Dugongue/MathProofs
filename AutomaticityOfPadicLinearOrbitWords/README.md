# Which bases can recognize a p-adic orbit word?

**Status.** The structural classification is elementary once an analytic description of the tail is available. The algorithm is unconditional for diagonalizable split matrices with one independent normalized unit, including p=2. For arbitrary algebraic linear recurrences at odd p it uses the effective truncated Vojta and full p-adic Schanuel statements specified in §3.

Fix one prime p. A word records finitely many p-adic semialgebraic tests on the values of finitely many algebraic linear recurrences over ℚ_p. This includes a rational matrix acting on a fixed algebraic point. The following are the **only** possible sets of integer bases k≥2 in which the word is automatic:

* every base, exactly in the ultimately periodic case;
* the powers p,p²,p³,…;
* no base.

In the stated algorithmic regimes one can decide which case occurs and construct an automaton whenever it exists. We use the usual notion of automaticity via a finite automaton with output reading the base-k digits of n. Equivalently the k-kernel, consisting of subsequences at k^j n+a for 0≤a<k^j, is finite.

## 1. Tail codes and essential boundary points

After splitting into a finite collection of progressions n=b+Lt, suppose the letters for sufficiently large integer t are given by a locally constant map F on ℤ_p outside a finite exceptional set Z. Assume the tail avoids Z. Near each z∈Z assume that on a punctured ball the value depends only on

    v_p(t−z) modulo h    and    (t−z)p^(−v_p(t−z)) modulo p^a

for some positive h,a. These properties hold for the orbit words in §3. Call z essential if no punctured neighbourhood of it has a constant value. Delete removable points by continuity.

Finite edits preserve automaticity. A word is k-automatic if and only if all its finitely many progression words for one common L are k-automatic. Indeed multiplication by a fixed integer, addition of a constant, and Euclidean division by L with remainder are finite-state relations on digit strings, implemented with bounded carries. Equivalently, closure under fixed arithmetic subsequences and finite interleaving gives the assertion. Thus we may work with one progression word.

The set B of essential points is intrinsic to the word: z∈B if and only if every ball about z contains arbitrarily late integer positions of two different colours. This follows from local constancy off the finite set and density of every integer tail in ℤ_p. For the kernel word t↦F(k^j t+a), disregarding finitely many letters, its essential set is

    { (z−a)/k^j : z∈B,   z−a∈k^jℤ_p }.

Indeed the affine map is a homeomorphism onto the indicated clopen ball. A finite kernel can therefore produce only finitely many essential points in total.

If B is empty, the code extends continuously to all of ℤ_p, so compactness makes it constant on residue classes of one fixed level. This gives ultimate periodicity. Conversely an ultimately periodic word has empty B: for a period h, two local neighbourhoods sufficiently close modulo p^{v_p(h)} admit arbitrarily late integer representatives congruent modulo h by CRT, so continuity off Z forces one colour there.

Now take z∈B and write k=p^e d with d coprime to p. For each j there are d^j choices 0≤a<k^j congruent to z modulo p^{ej}. They give d^j distinct points in the union of the essential sets of the kernel words. Thus k-automaticity forces d=1. For k=p^e the remaining points are the digit tails

    (z−(z mod p^{ej}))/p^{ej}.

Finiteness forces two tails to agree and hence z to be rational. This proves necessity without an appeal to Cobham's theorem.

Conversely suppose all essential points are rational. Around each take disjoint balls with the indicated punctured description. Elsewhere use finitely many constant residue balls by compactness. Each rational z in ℤ_p has eventually periodic base-p digits, read from the least significant end. Equivalently write z=A/B with p∤B and read the signed integer Bt−A using bounded carries. Its first nonzero digit gives the valuation by counting preceding zeros modulo h, and the next a digits including that one give the unit part after multiplication by B^{-1} modulo p^a. The case Bt=A is a singleton. This supplies a p-automaton, and grouping digits gives every power of p. One can use least-significant-first automata for the letter languages and reverse the regular languages for the opposite convention.

## 2. The unconditional one-unit regime

For split diagonalizable algebraic matrices, assume the unit parts λ p^(−v_p(λ)) of the nonzero eigenvalues generate rank at most one modulo torsion. Different valuations are allowed. After elimination, progression splitting and removal of the smaller p-adic terms as in *Nonunit eigenvalues in the p-adic semialgebraic orbit problem*, §§2–3, the code is semialgebraic in u=w^t on a principal-unit ball. Here w is algebraic and nontorsion, with v_p(w−1)≥1 at odd p and ≥2 at 2. The tail threshold uses only [Yu's logarithmic-form bound](https://doi.org/10.1515/FORUM.2007.009) applied after univariate factorization. At rank zero the word is already ultimately periodic.

Nonconstant behaviour can accumulate only at roots β of the finitely many tested nonzero Laurent polynomials in that ball. These are algebraic and the essential ones are determined by semialgebraic tests on punctured balls in u. The logarithmic homeomorphism transfers each β to a unique z∈ℤ_p with w^z=β. This z is rational exactly when β^B=w^A for integers A,B with p∤B and B≠0. The converse follows by taking logarithms on the principal-unit ball. This is a computable multiplicative-relation test over a number field.

Near a rational z, a tested factor with a root of multiplicity m at β is a nonzero constant times (t−z)^m times an analytic unit tending to 1. Indeed w^t−β has derivative β log_p w≠0 there. The same local shape holds for irrational z. Power classes of units are locally constant at 1, giving the required valuation and angular data. For effectiveness at rational centres one can avoid logarithm constants in the language. Replace t−z by its image ratio w^{t−z}−1. For s=t−z sufficiently small,

    (w^s−1) / (s log_p w) → 1.

The convergent exponential series gives an effective radius on which the quotient is 1 modulo any prescribed power of p. Hence any fixed finite angular precision on u−β translates effectively to a valuation shift and multiplication by a computable unit modulo p^a on t−z. The semialgebraic data on u are found by factorization and Hensel's lemma, or by enumerating finite candidate ball and shell descriptions and verifying them by elimination. Away from these balls their residue descriptions pull back under the scaled isometry t↦w^t by finite residue arithmetic.

## 3. Arbitrary recurrences

Use the companion proof *Decidable monadic second-order theory of p-adic linear orbit words*, §§2–4, at one odd prime. Its inputs are [OpenAI family 383, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex) and [OpenAI family 382, full p-adic Schanuel](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-p-adic-Schanuel-conjecture-December-11-2026/build/main.tex). The resulting effective progression codes test vanishing and power classes of finitely many nonzero restricted analytic functions

    f(t)=Σ_i P_i(t) u_i^t,

with algebraic coefficients, principal-unit algebraic bases, and no quotient of distinct bases a root of unity. Their union of zero sets Z in ℤ_p is finite by Strassmann and avoids the known integer tail. At each zero, analytic factorization into a power of t−z times a function tending to a nonzero constant proves the local description in §1.

We explain how to decide whether all essential points are rational. For each f compute all its rational zeros in ℤ_p. At a rational t, if all P_i(t) vanish this is an ordinary polynomial test. Otherwise take a minimal vanishing subsum on nonzero terms. Its size is at least two. Apply [Bilu–Luca–Nieuwveld–Ouaknine–Worrell, Proposition 4.5](https://arxiv.org/abs/2401.06537) to each such sublist. This gives a computable bound on the denominator of a primitive twisted rational zero over the number field of the data. The Kummer exponents of the base ratios are computable from their exponents modulo torsion in an S-unit group containing them: any root up to torsion is still an S-unit. The analytic choice u_i^t satisfies the algebraic root equation and is among the choices covered by that proposition.

For each candidate positive denominator B coprime to p, the principal branch u_i^{1/B} is the unique B-th root in the same sufficiently small principal-unit group, computable algebraically. Substituting t=a/B gives an ordinary nondegenerate exponential polynomial in the integer a. The effective escape lemma in §2 of the monadic-theory proof computes a bound on its positive integer zeros by expressing the bases in a multiplicative basis after killing torsion on progressions. The Laurent polynomial is nonzero since distinct bases still have nontorsion quotients. Apply the same procedure to −a and check zero separately. For one surviving base the polynomial test alone suffices.

We now have the finite list Q of all rational members of Z. The existence of z∈Z outside Q with two colours arbitrarily near it off Z is a first-order condition on the code. Decide it by [Mariaule's Theorem 4.3](https://arxiv.org/abs/1408.0900), including the extension decomposition functions in the nonsplit case. Likewise decide essentiality for each member of Q. If all essential points are rational, enumerate the finite shell and ball descriptions of §1 with these centres and test their agreement on ℤ_p outside Z by the same decision theorem. The local description guarantees termination. Finally correct the known finite prefix.
