# Graph and tensor isomorphism recovery

## What the winner argument proves

Graph isomorphism and ordinary and special-linear tensor isomorphism over explicitly presented finite fields all belong to PCW and PTW. This is an immediate application of the inclusions

$$
\mathsf{NP}\subseteq\Delta_2^P=\mathsf P^{\mathsf{NP}}
\subseteq\mathsf{PCW}\subseteq\mathsf{PTW}
$$

in [Gilboa, Goldberg, Koutsoupias and Nisan, Theorems 4.2 and 4.3 of the first version](https://arxiv.org/pdf/2510.19084v1#page=8), [posted October 21, 2025](https://arxiv.org/abs/2510.19084). A permutation or a triple of invertible matrices, with determinant checks where required, gives the NP witness. For a direct proof use one circuit voter. Rank valid witnesses by binary value above two tied defaults, with every invalid string below the defaults. Use tags and require zero padding for distinguished encodings. There is a strict winner precisely when a valid witness exists.

Checking a proposed winner still requires excluding every better rival. Verifying an isomorphism alone leaves all isomorphisms available as witnesses. The statements below isolate other sufficient conditions for unique certificates. None establishes unrestricted GI or tensor isomorphism in UP.

## Main results

* [Subgroup scores and recovery](Recovery.md) gives a polynomial-time strictly increasing subgroup score attaining the minimum range on the subgroup lattice of the symmetric group. Its use in unambiguous group recovery takes $\log_2 n+O(1)$ preliminary NP threshold queries. If the question is asked after guessing, one final negative GI answer suffices to preserve the accepting paths of an entire adaptive GI-oracle computation. A fixed residue of the exponent of any fixed prime in the automorphism order is complete for polynomial time with logarithmically many GI queries. The chapter also separates finite score levels relative to one recursive oracle.
* [Restricted graphs and local extensions](Graphs.md) characterizes one-sided unambiguous GI by a marked set orbit test and two-sided unambiguous GI by a comparison of widely separated automorphism orders. The latter needs only dense regular modular-prime graphs of diameter two differing by disjoint switches. An exact formula for overlapping windows accounts for uncovered edges and for permutations of windows.
* [A graph in a cube of side n + 2](Encoding.md) proves an exact transporter formula over every field. The tensors are absolutely indecomposable and have full slice rank in every power. A padded construction gives exactly one special-linear lift per graph isomorphism. Decoding works after arbitrary basis changes. For each fixed finite field, a promise UP test comparing sufficiently separated stabilizer orders on two encoded tensors differing in **one specified coefficient** is equivalent to $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$. The pair can even have the same degeneration to the diagonal tensor.
* [Determinants and random symmetry](Rigidity.md) gives the scalar determinant quotient in arbitrary formats and a one-query reduction of ordinary to special-linear equivalence with concise cubic targets. For uniform cubes it identifies the leading symmetry probabilities both with and without concision. On a source promise of density $1-O(q^{-3n^2+12n})$ it gives exact stabilizer orders and unambiguous isomorphism witnesses for both actions.
* [Group actions and frames](Actions.md) treats canonization through a normal subgroup, deterministic reductions of specified monomial actions to GI over large fields, a permutation degree bound on actual indecomposable tensor stabilizers, and exact transfer of stabilizer orders to symplectic spaces.

## Scope

These are mathematical proofs with no claim of priority. A promise algorithm need only satisfy its conclusion on the stated domain. In particular, typical rigidity gives no worst-case comparison procedure. The determinant quotient tests a given transporter under an explicit stabilizer hypothesis. It does not supply a reduction of general special-linear decision to ordinary decision. A bound for faithful permutation representations does not preclude a decision reduction that discards symmetries. The oracle separation concerns general classes of verifiers and does not separate GI from UP.

The [earlier results on isomorphism and orders](../IsomorphismOrdersAndOrbitCharacters/README.md) supply the decomposition, permutation group, entropy and character arguments used here. FUP denotes unambiguous polynomial-time function computation, with exactly one accepting path on every input for a total function.
