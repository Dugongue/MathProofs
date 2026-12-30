# Linear witness bounds for adaptive graph isomorphism queries

AI-assisted informal proofs. The results use shared random bits or length-dependent advice. They leave uniform UP and coUP membership open.

## Theorem

Fix any deterministic polynomial-time computation with adaptive graph isomorphism queries. There is a polynomial-time verifier taking an $n$-bit input, a polynomial-length shared random string and a witness. For every $n$, with probability at least $1-2^{-n}$ over the shared string, the following hold **simultaneously on all inputs of length $n$**.

* There are between one and $64(n+1)$ accepting witnesses on each input.
* Every accepting witness recovers the same correct transcript and output. This includes the answers to every query, and generators of the full group of a graph encoding the transcript queries.

In particular for every language in $\mathsf P^{\mathrm{GI}}$ there are polynomial-size nondeterministic circuits for the language and its complement with at most $64(n+1)$ accepting assignments per input. The constant is independent of the polynomial bound on the number of queries. Filter the accepted transcript by the required answer bit and fix one good shared string at each length. The statement applies to GI, graph nonisomorphism, square automorphism order and every polynomial-time predicate of the computed automorphism groups.

This is a circuit claim. No promise of low ambiguity is made for arbitrary strings in the advice slot. Thus we do not invoke an advice-class convention requiring a total [FewP](https://www.uni-ulm.de/fileadmin/website_uni_ulm/iui.inst.190/Mitarbeiter/toran/few.pdf) language on all pairs of input and advice. For context on the distinction see [Nishimura and Yamakami](https://arxiv.org/abs/quant-ph/0305100).

## Proof map

1. [Hashing](Hashing.md) gives a polynomial-size random test for one orbit. A proper subgroup causes an exponentially small chance of *any* surviving image tuple. At the exact subgroup the number of surviving tuples is positive and at most linear except with exponentially small probability.
2. [Transcripts](Transcripts.md) encodes every comparison in one graph and normalizes witnesses so that auxiliary permutations do not multiply the count. Only one orbit test is used per transcript, even for adaptive computations.
3. [Selectors](Selectors.md) gives a formulation with a single hit, a query lower bound for converting even two possible hit counts to one, and a distinction between knowing an exact count and knowing an interval.

The method uses set-size hashing as in [Goldwasser and Sipser](https://www.cs.toronto.edu/tss/files/papers/goldwasser-Sipser.pdf). The verifier does not estimate an accepting-path expectation on bad random strings. A rare bad string can have extremely many witnesses.
