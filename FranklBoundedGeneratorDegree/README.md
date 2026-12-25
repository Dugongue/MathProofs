# Frankl's conjecture when the generators overlap in few places

**Status:** written proof, by hand, not independently audited. **Frankl's union-closed sets conjecture remains open.**

Let F be the family of all unions of k distinct nonempty sets (the generators), including the empty union, and let m be its size. The degree of an element is the number of generators containing it. The generators are linear if any two share at most one element.

| # | Statement | Status |
|---|---|---|
| Thm 1 | A weighted sufficient criterion: compare, generator by generator, the part already covered with the number of other generators that cover all the rest. | proved |
| Thm 2 | All degrees at most 2: some element lies in at least half of the members. | **known** (Knill 1994; second proof by Llano et al. 2008); a short proof is included |
| Thm 2 | Averaging form: once elements with equal incidence are merged and one-element generators excluded, a random element of a random generator has expected frequency at least 1/2. | proved |
| Thm 3 | Linear generators, all degrees at most 3: Frankl's conjecture holds if every generator consisting of exactly three degree-3 elements meets only generators with at least 5 elements. In particular it holds if there is no such generator. | proved |
| Thm 4 | Linear generators, all degrees at most d (d ≥ 3), every generator with at least 1 + 2^d ln d elements: Frankl's conjecture holds. | proved |
| Cor 5 | Frankl's conjecture holds if m ≥ 2^(k−2). It holds for m ≥ 2^(k−3) under the hypothesis of Thm 3 on the generators. | proved (the first part uses only Knill's theorem and a one-line count) |

**Idea.** For a random member S, look at the generators not contained in S. A generator s can be added to S without absorbing another one, unless some other generator t is missing only elements of s. This bounds the probability that s is not contained in S by one half plus half the probability of the exceptional event. The exceptional events are then paid for by the elements of t that S already contains.

See [Proof.md](Proof.md) for proofs, credits, and the limits of the literature search.

## Open
- Linear generators and all degrees at most 3, without the condition in Theorem 3.
- All degrees at most 3 without linearity. This would give the conjecture for m ≥ 2^(k−3).
