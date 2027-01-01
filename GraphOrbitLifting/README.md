# Orbit transport, 2-closures and unambiguous graph comparison

These are informal proofs for independent review. The results below distinguish recognition on arbitrary inputs from comparison under a promise. None establishes unrestricted graph isomorphism in $\mathsf{UP}\cap\mathsf{coUP}$. No priority claim or formal verification is intended.

An invariant coloring here is a fixed polynomial-time rule on ordered tuples whose color names are preserved by every graph isomorphism. A bound of $b$ means **at most $b$ true automorphism orbits per color**, with no bound on the size of those orbits. The verifier is given neither the true partition nor its cardinality.

## Unambiguous results without supplied groups

For a class $\mathcal C$, the three ordinary languages in this table are membership in $\mathcal C$, isomorphic pairs with both graphs in $\mathcal C$, and nonisomorphic pairs with both graphs in $\mathcal C$. In particular a pair outside the domain belongs to neither of the last two languages. On the domain, both answers have unambiguous verifiers and the entire group and comparison coset can be recovered unambiguously.

| Full group condition | Arity of the invariant coloring | Conclusion and proof |
| --- | --- | --- |
| Supersolvable | $2b$ | All three languages in $\mathsf{UP}$ by [Pairs, Theorem 9](Pairs.md) |
| Solvable | $3b$ | All three in $\mathsf{UP}$ by [Pairs, Theorem 9](Pairs.md). Arity $2b$ suffices for the promise version by [Variable, Corollary 5](Variable.md) |
| Solvable radical of index at most $e$ | $3eb$ | All three in $\mathsf{UP}$ by [Pairs, Theorem 9](Pairs.md) |
| Every nonabelian composition factor embeds in $S_a$ | $\max(608,4b)$ | All three in $\mathsf{UP}$ by [Variable, Corollary 4](Variable.md). Arity $\max(608,2b)$ suffices for the promise version |
| Nilpotent | $2$ | Promise $\mathsf{UP}\cap\mathsf{coUP}$ with **growing** bound $t$ by [Coprime, Theorem 3](Coprime.md) |

Here $a,b,e$ are fixed, and $\log^2(t+2)=O(\log(n+2))$. The last line permits arbitrary Sylow primes. [Coprime, Corollary 4](Coprime.md) combines such induced pieces along an invariant tree, allowing arbitrary cross edges and at most $t$ children of each color per parent. Its ordinary-language version uses the fixed bound at the leaves. There is no nilpotence assumption on the whole graph in that corollary.

## Why the certificates work

A canonical subgroup table alone need not certify the full group. Two mechanisms force equality.

* [Pairs, Lemmas 6–7](Pairs.md) turn bounded splitting on long tuples into an index bound and a polynomial list containing the normal core of the guessed subgroup. Computing the graph normalizers of the entries and taking their join then recovers the true group. This even works with a supplied $r$-closed subgroup that need not be normal, under the precise color hypotheses of [Pairs, Theorem 8](Pairs.md) or [Variable, Theorem 3](Variable.md).
* Inside a nilpotent full group, no proper subgroup equals its normalizer. [Coprime](Coprime.md) computes the relevant normalizer from pair labels. The cost bound uses a reduction of string transport with a normal nilpotent kernel to bounded composition width. The number of recursive calls at a given depth on a transitive domain is bounded by its degree, even with many different large primes.

On a rigid graph every tuple orbit is a singleton. The color guarantees then require separating actual tuples into small classes. The proofs give no such general coloring and do not certify arbitrary rigid nonisomorphism.

## Other consequences and dependencies

* [Affine](Affine.md) and [Recovery](Recovery.md) cover primitive overgroups by polynomial lists. [Closure](Closure.md) uses one list choice per level of a block chain and merges the answers across point orbits. This computes the 2-closure in polynomial time if the **output** has all nonabelian composition factors embedding in a fixed symmetric group. The question for every solvable **input** in [Ponomarenko and Vasil'ev](https://arxiv.org/abs/2612.38479) has a different hypothesis.
* [Pairs](Pairs.md) computes all conjugators of solvable groups with a variable correspondence on pair and point orbits. [Variable](Variable.md) handles arbitrary groups at arity $608$ and reduces the number of additional pins in [Kaled's nonadaptive GI search reduction](https://hexagonmath.org/2612.12758v1) to at most $610$ per query beyond a prescribed prefix. That reduction still uses ordinary GI decision queries.
* [Comparison](Comparison.md) realizes an exact quotient of comparison maps by a product of nonabelian simple groups. Given full groups it removes nonabelian socle layers to arbitrary depth in polynomial total size. The terminal socle is abelian. Groups with only nonabelian composition factors lead to rigid graphs.
* [Rank](Rank.md) realizes a Fitting quotient under a projected base bound. It gives a smart reduction to rigid graph isomorphism when elementary abelian subgroup ranks are bounded separately on each independent packet of point orbits. All queries satisfy the rigidity promise, even in domain recognition. A negative unambiguous verifier for the rigid problem would still be needed for the corresponding general two-sided conclusion by this argument.

The growing-parameter bounds use the preprint string algorithm of [Ye, Chu and Zhang](https://xuda-ye-math.github.io/Graph-Isomorphism-Exclude/Paper/main.pdf) and [Ye](https://xuda-ye-math.github.io/Graph-Canonical-Labeling/Paper/main.pdf). The arbitrary-group lifting argument uses [Kaled's normal subgroup lemma](https://hexagonmath.org/pdf/2612.12758v1). These are external mathematical inputs. Each note identifies the results it imports. The fixed-parameter group notation $\Gamma_d$ allows cyclic factors of any prime order, whereas $\widehat\Gamma_t$ bounds all composition factors.
