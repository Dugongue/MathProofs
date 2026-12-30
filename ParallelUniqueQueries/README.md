# Recovering all witnesses by parallel unambiguous queries

AI-assisted informal proofs. Write $n$ for input bit length. A query gives a polynomial-size Boolean verifier and asks whether it has an accepting proof. It is **smart** if the verifier has at most one accepting proof. Each batch may depend on all earlier answers. Within a batch all queries must be fixed before any answers are received. Only the actual computation must be smart.

## Results

1. Let a polynomial-time relation on $n$-bit inputs have at most $n^{O(1)}$ witnesses per input, each of polynomial length. With polynomial advice, there is a polynomial-time procedure recovering **the entire witness list** in $O(\sqrt{n/\log n})$ batches of polynomially many smart queries. The relation itself may be a circuit family. In either case the extra advice can be sampled so it works simultaneously for all inputs of length $n$ with probability at least $1-2^{-n}$ for large $n$.
2. Consequently every deterministic polynomial-time computation with adaptive GI queries admits such a procedure with this batch bound. It recovers the correct transcript, including all GI answers. This uses the [shared orbit hash](../OrbitHitTranscripts/README.md) first, then the [recovery procedure](Recovery.md). The two independent advice choices succeed jointly with probability at least $1-2^{1-n}$ for large $n$.
3. In the general witness-table model the batch bound is tight up to constants. There exists an oracle relative to which a language in FewP and coFewP, with between $n$ and $2n$ total witnesses all giving its correct bit, cannot even have that bit recovered in $o(\sqrt{n/\log n})$ smart batches with polynomial-size circuits and advice. See [the lower bound](LowerBound.md).

For item 2 fix a successful first tape. At most $64(n+1)$ witnesses exist per input and all yield the same correct answer and transcript. The second tape works with the stated conditional probability for every such first tape. Recover the list and use its first member. For ordinary parallel FewP queries, one may likewise collect the tagged witnesses of all queries into a single polynomially bounded relation.

These are nonuniform upper bounds. There is no guarantee for a bad tape. Recovering a list with a sequence of unambiguous oracle questions does not give an unambiguous proof of the list's completeness. The lower bound applies to arbitrary witness tables. It gives no lower bound for GI on explicit graphs.

## Context

[Crâsmaru et al., Theorem 2](https://cse.buffalo.edu/~regan/papers/pdf/CGRS04.pdf) discuss the smart reduction of GI to unique satisfiability following Arvind and Kurur. [Spakowski and Tripathi, Theorem 4.10](https://arxiv.org/pdf/cs/0702047#page=21) give oracle separations for bounds on total smart queries. Here the resource is the number of parallel batches with polynomially many questions allowed in each. No priority claim is made.
