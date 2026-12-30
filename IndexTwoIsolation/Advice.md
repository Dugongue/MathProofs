# Selectors with auxiliary proofs

Assume a polynomial-size circuit family takes the promised instance, a normalized candidate and proof bits, and accepts exactly one candidate-proof pair. No condition is needed off the promise.

For the two-root comparison, choose a uniform relabeling of the self-instance as in [the uniform proof](Uniform.md). At index one the known normalized candidate has a unique proof on every relabeling. At index two it has a proof on exactly half of the relabelings. For each input length $N$ use $N+2$ independent relabelings per possible vertex count, shared across the inputs. For any one index-two input, the probability that every candidate tested has a proof is $2^{-(N+2)}$. A union bound over at most $2^N$ input strings yields a fixed list working on all promised inputs of that length.

For index one require the ordered tuple of all proofs on this list. It is unique. For index two one may instead certify an isomorphism between the two original pieces, requiring the least map in its coset using the supplied exact group. The two verifiers cannot accept conflicting answers on the promise.

Use the [two-pin procedure](README.md) with one advice list per possible query length. All lengths are polynomial in the original input length. Guess each answer with its certificate and use canonical encodings and zero padding. The first wrong answer would fail its on-promise verifier. All correct answers together have exactly one proof transcript. Filtering the final bit gives the claimed circuits for both languages.

Conversely suppose both GI and its complement have polynomial-size circuits with exactly one accepting witness on members and none elsewhere. Construct the lexicographically least isomorphism by successive feasibility tests of pinned graph pairs. Certify the entire deterministic test transcript using both circuit families. There is a unique transcript on promised inputs, and the resulting map is normalized for any allowed $H$. This gives the selector, including on the broader index-two promise.

## Where uniformity enters

Even for a uniform selector the union bound above supplies advice. It gives no uniform construction of the relabelings. The [matching criterion](Matchings.md) gives a sufficient and necessary condition for a uniform version by restricting how a selector depends on relabelings.
