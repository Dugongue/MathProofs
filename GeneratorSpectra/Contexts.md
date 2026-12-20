# Observable quotient, tensor tests and replacement

## The object being classified

Fix a finite set of named input symbols, named finite-arity operations and a root acceptance test. A term is a tree of these symbols. The observed language consists of the terms passing the test. A one-hole context plugs a term into a larger term exactly once. A succinct input names the nodes of a polynomial-depth tree by an address circuit, as in [Spectrum](Spectrum.md). Explicit tree size can be exponential in the description.

Restrict the carrier to states reachable by constant terms. Two states are equivalent if every one-hole context gives the same final bit on them. This is the familiar context congruence of finite tree automata, see [Tree Automata Techniques and Applications, chapter 1](https://www.eecs.harvard.edu/shieber/Projects/Transducers/Papers/comon-tata.pdf#page=29). We spell out the computational consequences needed here.

**Proposition.** The quotient by this relation is the unique smallest reachable deterministic realization of the observed language up to isomorphism on the same signature. It preserves succinct evaluation with at most polynomial overhead in either direction, including when quotient states are made available as named constants.

**Proof.** Replacing arguments one at a time inside a context shows compatibility with every table. Thus operations and the test descend. Alternatively identify two ground terms when no context distinguishes them. Sending each reached state to the class of any term reaching it gives a well-defined surjection from every deterministic realization. The same term quotient is therefore a lower bound and a realization. Equality of sizes makes the surjection an isomorphism. For each new constant choose one fixed representative ground term and replace each use by that term. An address scan handles this bounded expansion. No expensive search depends on the input tree.

The equivalence can also be recovered by starting with the partition by root answer and repeatedly refining by inverse images under every elementary unary map obtained by pinning other ports. Each strict refinement increases the number of blocks. Stability is agreement on all finite compositions, and hence on all contexts. A pair of distinct final blocks has a distinguishing context of length at most the number of states. This is independent of the names and ambient dimension of the original states.

This quotient is complete for equality of observations in all term contexts under a common signature. It is not a complete invariant for arbitrary polynomial-time reductions. When deleting operations, recompute reachability and context equivalence. Removing an observer may merge states previously distinguished.

## An exact preservation test even outside the complete cases

For every observable predicate $c=b\circ m$ with $m$ a one-hole context and every table $f$, form the Boolean tensor $T=c\circ f$. Consider four possible properties of this entire family:

1. Each tensor depends on at most one port.
2. Each tensor is a disjunction of predicates on individual ports, allowing constants.
3. Each is a conjunction of such predicates.
4. Each is an XOR of individual predicates and a constant.

**Theorem.** Each property separately holds exactly when every observed term with independent leaf positions has the corresponding decomposition over its leaves. The four properties give respective upper bounds P, NP, coNP and parity polynomial time for succinct evaluation.

**Proof.** Necessity follows by exposing $f$ inside its observing context and pinning the other leaves. For sufficiency, each unary predicate required by a decomposition can be obtained as a section, up to constants in the XOR case. For disjunction choose a falsifying tuple and vary each port there. For conjunction choose a satisfying tuple. For XOR use the base-point formula of [Recovery](Recovery.md). Sections are again observable through one-hole contexts. Induct down the tree. In the unary case follow one address. In the disjunction case guess a successful address, in the conjunction case guess a failure, and in the XOR case count the derivation paths modulo two. All local data are finite and fixed.

The tests are exact tensor identities. For disjunction the zero fiber is a Cartesian box, since it is the product of the unary zero sets. Conversely a box defines those predicates, including the empty case. For conjunction use the one fiber. For XOR every two-port face has even sum modulo two, and the base-point expansion proves the converse. For unary dependence inspect which ports have changing sections. These are support and field-dependent tests, not ordinary real tensor rank.

Failure has a small structural witness. A nonbox contains two points whose coordinate splice is absent, since closure under replacing one coordinate at a time yields the full product of projections. A failure of the parity test has an odd square. Failure of unary dependence needs two changing ports. But converting a witness to a reusable gate requires the routing argument of [Recovery](Recovery.md) or a separate compiler.

## Exact substitution at a specified interface

For two finite algebras, fix an injective encoding of the source states in the target, with matching readout there. For each source operation of arity $r$, start with the coordinate projections and target constants on the finite input set of encoded $r$-tuples. Close these tables under pointwise application of the target operations. An encoded table is present if and only if a term implements it on all encoded inputs. Induction on terms and on closure stages proves both directions. Intermediate values may leave the encoded subset. Storing the least height gives an optimal depth for this fixed port contract. Enumerating injections gives the optimum over such encodings.

A more general contract represents each state by a disjoint nonempty set of target states. Require correct output membership on every combination of representatives. The same closure on the product of these sets tests this requirement. Contracts compose by taking unions of representative sets along the two encodings. Each fixed macro has constant height and an address can be traced through it to a source argument, even if another branch contains the same argument. The translation of a polynomial-depth succinct tree therefore remains polynomial. This tests a particular simulation relation and makes no converse claim for arbitrary reductions.

Resource provenance can be kept exactly: combine arguments by union of their supporting primitive sets, add the root gate, and retain only minimal supports at each intermediate table. The universe is finite. Induction on height and monotonicity of union prove that saturation finds all minimal supports. A deletion blocks every implementation precisely when it meets each surviving support. To remove a compiler involving several gates, first take the minimal joint unions across the required tables and the allowed encodings. An upper-bound test on the reduced library is still needed before asserting a complexity classification.
