# One extra tensor term can eliminate communication

Alice and Bob each control one entry of a three-tensor. They must supply matching lists of left and right vectors whose outer products span its matrix slices integrally. Third-mode coefficients are free. This is a search problem. Every individual instance has the same minimum rank.

## Main result

There are a fixed format, a number $r$ and a public integer parameter $e$ for which the following occurs. Take $k$ independent input pairs with each private label chosen from $N$ possibilities, and group corresponding tensor modes.

| Budget | Communication for joint success |
|---|---|
| $r^k$ terms, positive branch | Zero bits, with separated polynomial factors |
| $r^k$ terms, negative branch | At least $2k\log_2 N-k\log_2 r$ bits for exact deterministic protocols |
| $r^k+1$ terms, either branch | Zero bits, with separated polynomial factors |
| $r^k$ terms after inverting any prime | Zero bits, with separated polynomial factors |

Which branch occurs can encode **any computably enumerable set** of public inputs. On the negative branch even randomized protocols using $c$ bits succeed on a uniform pair of input lists with probability at most $2^{c/2}(r/N)^k$. The exact rank at every integral specialization is $r^k$ in both branches.

The proof uses one distinguished nonzero pivot in every minimum certificate. Its index permits each party to read the other party's entire label list. A protocol with too little communication would have to place too many successful pairs in too few transcript rectangles. One additional term permits a separated construction in which no exchange is needed.

## Reading order

1. [Exchange theorem](Exchange.md) gives the protocol, recovery argument and direct product bound.
2. [Sparse construction](Construction.md) proves the required arithmetic and tensor identities. The switch, paths and parity method build on [Undecidable integral tensor rank with one variable entry](https://hexagonmath.org/pdf/2612.02756v1).
3. [One extra term at all powers](Powers.md) preserves private dependence through the basis changes. The upper bound is simultaneous in every label.
4. [Finite sampling](Sampling.md) bounds the number of successful points for bounded-degree factors, even with no degree restriction on the third mode. It also proves an exact polynomial rank gap with polynomially small individual witnesses.

## Other consequences

* [Rank-three completion](Matrix.md) realizes the full exchange bound with a smooth scheme of completions. Inner dimension four suffices without communication.
* [Arbitrary bilinear maps](Smooth.md) implements the exchange predicate in every nonzero integral bilinear map, with a smooth schematic closure and localized affine sections.
* [Rank amplification](Amplification.md) gives an ordered inequality for matrix-valued label tests. [Robust readouts](Robust.md) proves a randomized lower bound even allowing arbitrary signs and factor-two errors in one output.
* [Brauer classes and communication](Brauer.md) computes linear message dimensions for every cut of a noncommutative product. Optimizing a scalar observation over the rationals can cost arbitrarily more than optimizing over each completion.
* [Advice and noise](Advice.md) identifies the exact zero-error channel requirements for batches of global decisions, distinguishing partial and total computable decoders.

## Motivation and scope

Scott Duke Kominers's [discussion of communication complexity and the pigeonhole principle](https://x.com/skominers/status/2134479832952037459) points to OpenAI's December 19, 2026 manuscript *The Tate conjecture for divisors in positive characteristic*. Its proof sketch turns a putative arithmetic obstruction into a communication procedure and amplifies rank differences by tensor products. We use that strategy here in a different arithmetic setting. No conclusion of the proposed Tate proof is assumed.

Ordinary communicated bits, dimension of a linear message, and symbols supplied by an informed adviser are distinct resources. Each bound is stated in its own model. These are informal mathematical proofs with no assertion of priority or formal certification.