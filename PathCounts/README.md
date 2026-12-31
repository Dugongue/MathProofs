# Accepting paths, signed quartics and tensor powers

These are informal mathematical proofs. Results using recent preprints take the cited statements as hypotheses. The constructions below do not require a general rank oracle.

Fix a polynomial-time nondeterministic multitape machine $M$ on binary natural numbers, with time bound $T\ge n$ and accepting-path count $P(x)$. The same integer has the following realizations.

| Realization | Exact value |
| --- | --- |
| [One smooth quartic](Signed.md) over the original input, all auxiliary integers in one centered dyadic cube | $P(x)$ |
| [One varying tensor entry](Integral.md), with an optimal integral decomposition supplied | $P(x)$ normalized bounded rank-one matrices with the flag set |
| [Symmetric slice space](Sections.md), degree $2d\ge N$ for a circuit with $N$ wire values | $h(d)=P(x)$ |
| [Grouped powers](Sections.md) of a second family with a supplied basis and one-copy rank $r$ | $h(d)=(r+P(x))^a$ and rank $r^a$ at every power $a\ge1$ in a common degree range |

The signed construction uses [D. Ganz, Theorem 3.6](https://hexagonmath.org/pdf/2612.01309v1#page=14) for natural-number witnesses. It answers the bounded signed question of Remark 3.18 under that hypothesis. It leaves the unrestricted single-fold problem open. The Hilbert product identity and the circuit proof are independent of that hypothesis.

## Transferring the space bound

For fixed cutoff $T$, encode one transition by a constant number of bits and reserve the all-zero code for deterministic steps and for every step after halting. Reject invalid codes. A Boolean circuit for the resulting verifier has one input per code bit. It can be built by unrolling the tape contents, head indicators and finite control for the cutoff, updating each tape position and collecting the scanned symbols at each step. A constant number of tapes and an $O(T)$ window give $O(T^2)$ gates with binary fan-in. All accepting paths then have exactly one encoding. The compatible-assignment graph in the second construction uses this same circuit.

By [M. Cheraghchi and J. Lyu, Corollary 5](https://hexagonmath.org/pdf/2612.12960v1#page=10), each requested bit of $P(x)$ costs deterministic work space

$$
O\left(T/\log(2+T)\right).
$$

The linked Hexagon endpoint is labeled v1. The PDF served there during review carries v2 on its title page. The cited statements are identified by number and content. Here the cutoff is supplied in binary and covers all paths. For an unknown worst-case bound the sequential-output version of the corollary applies. Its distinction between path counts and probabilities is essential. If all fresh-bit strings are desired instead, use their Theorem 4 and a verifier that really branches on every supplied bit, including unused bits. In the signed construction this latter verifier must have a polynomial-time computable horizon or receive it as part of its input.

The algorithm for the displayed equal counts is to use the original machine. The possibly much slower certificate-selection machine in the signed proof is never simulated for this purpose. These space claims concern the representations specified by the fixed machine and input, with the cutoff where needed. They give no such bound in terms of the bit length of an arbitrary tensor or polynomial.

For $a$ polynomially bounded in $T$, requested bits of $P(x)^a$ and $(r+P(x))^a$ have the same space order. The explicit circuit layout above can be indexed by time, tape, position and gate type, with logarithmic-size counters. Its gate constraints have constant arity. Scanning their pairs counts the compatibility edges and hence computes $r$ in logarithmic space. The base sum uses one carry. A balanced product tree for $a$ copies has $O(\log T)$ levels and polynomial bit lengths. Scan columns up to the requested bit with a logarithmic-size carry and regenerate each child bit in turn. This adds $O(\log^2 T)$ live bits to a single path-bit call. Consequently large grouped powers need never be materialized.

## Two quantitative results

* [Average neighborhood growth](Space.md) gives an improved bound for a structured class of networks. If the average radius-$s$ ball size is at most $2^{O(\sqrt s)}$ uniformly on the segment records, the bound becomes $O(T/\log^{3/2}(2+T))$ using the preprint's Proposition 55. The growth assumption is additional.
* [Exact integer comparisons](Comparison.md) turn a scalar maximum inequality into restrictions by selection of direct summands with explicit polynomial overhead for fixed lists. The number of factors replaced by padding is the affine dimension of the right supports and is worst-case sharp for coefficientwise selection.

These results give no improvement for unrestricted nondeterministic time. They make no inference from arithmetic undecidability to contraction complexity or from local equivalence of matrix product states to the minimal width of a computation.
