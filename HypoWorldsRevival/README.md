# HypoWorlds revived

**December 4, 2026.** In the focal world, **P = BQP for total languages is fixed true**. The implications below hold in that world once their displayed mathematical premises hold. The public-evidence world leaves the equality unresolved. A search of the public primary record turned up no proof of the unrelativized equality. The promise, sampling, and relativized variants each have their own coordinates. [Quantum evidence and proofs](QuantumWorlds.md)

## The earlier work that now applies in the focal world

| Earlier result | Consequence with P = BQP fixed true |
| --- | --- |
| November 20 atlas C02–C04 | P = BPP = RP = ZPP. The same class inclusions give P = coRP = EQP. |
| November 26 Q1, December 3 W1 U1 and W2 E, December 4 W2 U+ | A polynomial-length canonical output produced with bounded error on every input becomes deterministic polynomial-time computable. This gives full integer factorization and standard canonical discrete logarithms. It also applies to the earlier exact multiplicity algorithms on their polynomial-ratio regimes. |
| November 23 R7 W3 HW3-5 and the earlier finite-field factorization branch | Complete finite-field polynomial factorization becomes deterministic polynomial time. The inherited reduction gives deterministic r-th nonresidues in time polynomial in r and log q, for prime r dividing q−1. December 4 W7 Proposition P covers quadratic nonresidues in time polynomial in log p. |
| December 3 W1 T1, W3 Theorem C, and December 4 W7 | In the explicit formats in these reports, rational conic points and lens-space homotopy multipliers can be computed deterministically in polynomial time. The normalized modular roots supplied by W7 remove the earlier GRH input in those constructions. This also activates the HW-18 quadratic norm transporter. |
| December 3 W1 T2 and December 4 W1plus | The rational semisimple multiplication-isotope decision transfer applies with its normalization and algebraic hypotheses. The audited conic-bundle normal form has polynomial-time local solvability and a fixed-parameter Brauer–Manin nonemptiness algorithm in Brauer rank. |
| November 28 commuting-network compiler and December 3 W4 | The entanglement classifier becomes classical polynomial time for each fixed uniform total gap-respecting generator. The universal promise parser has its own stronger premise. |

The prior register tracks the exact theorem labels, the later audits, the statements that require extra inputs, and the novelty corrections. [Prior-result register](PriorResults.md)

## A combined sufficient theorem for the tensor and graph branches

Let **H** denote the deterministic polynomial-time many-one reduction from signed ternary tensor isomorphism to ordinary ternary tensor isomorphism in the prior atlas. Let **HR** be its one-output bounded-error randomized counterpart and **BP** be polynomial-time ordinary tensor isomorphism.

1. **P = BQP is sufficient for the randomized language collapses, deterministic formal PIT, finite-field polynomial factorization, and the scoped nonresidue algorithms.** Finite-field factorization illustrates why the total-language qualification matters. Sort the irreducible monic factors and multiplicities to obtain a unique output. Each bit is a total BPP predicate after validating the field encoding and giving malformed inputs a fixed answer. Run the resulting polynomial-time deterministic algorithm on each bit.
2. **P = BQP and HR and BP are sufficient for H.** Compose the randomized reduction with the ordinary P decider. This gives signed tensor isomorphism in BPP, hence in P. A P decider gives a many-one reduction by selecting fixed yes and no instances of ordinary tensor isomorphism. In the branch with H false, each of HR and BP therefore rules out the other. The inherited C05, C09 and C10 reductions in that same branch rule out P = NP, polynomial-time MCSP and polynomial-time MKTP, respectively.
3. **P = BQP and a quantum polynomial-time algorithm for either prior monophonic-position colouring problem are sufficient for P = NP.** These two diameter-two graph problems are Θ₂^P-complete by the prior construction. Their inclusion in BQP puts NP in BQP by reduction. Conversely if P = NP then Θ₂^P = P and both graph problems are in P. More generally their inclusion in NP is equivalent to NP = coNP. Use NP certificates for both answers to each parallel query for the forward algorithm, and reduce coSAT for the converse. [Graph proof and original scope](OtherConjectures.md)

The Lean theorem `HypoWorldsRevival.trustedWorldPortfolio` checks the constructive propositional composition above with the precise implication inputs. Both it and the comparison against a fresh frozen statement passed the independent kernel check with an empty axiom list. The complexity and arithmetic premises have the mathematical justifications referenced here. [Lean composition](LeanProof.md)

## Independent changes to the world

| Input | What the source establishes |
| --- | --- |
| Fixed-width exact SAT counting in deterministic subexponential time | The corresponding ETH, SETH, Gap-ETH, NSETH and exact counting hypotheses fall. Weak ETH and its counting analogue still have live branches. |
| The all-fields algebraic circuit hierarchy | Exact VF ⊊ VBP ⊊ VP ⊊ VNP over each field, with a separately scoped degree-component border lower bound. This is a statement about arithmetic circuits. |
| Riemann Hypothesis and all-character Dirichlet GRH | Independently checked Lean statements cover zeta and the critical-strip zeros of Dirichlet L-functions. The full Dedekind and Hecke hypotheses used in other branches require their own scope. |
| The uniform Dedekind zero-free strip | The new 31/32 theorem supplies the analytic input called for by R7 HW3-6. The public informal Chebotarev assembly then gives the stated Nullstellensatz placement in AM and the corresponding rationally encoded complex TI and orbit-closure applications. |
| Aaronson–Ambainis and the December 3 stronger simulator | The newer preprint gives polynomial classical **query** cost with logarithmic dependence on the exceptional fraction, and a QROM impossibility in its specified key model. The same preprint characterizes almost-sure random-oracle promise equality using unrelativized randomized promise equality. |

Each statement above is scoped to the inputs, quantifiers and strength of its actual source. [Computational and arithmetic evidence](OtherConjectures.md) [Quantum evidence](QuantumWorlds.md)

## Alternative focal worlds

| Pair of premises | Closed consequences or remaining branches |
| --- | --- |
| P = BQP and P = NP | PH = P and both diameter-two colouring problems have polynomial-time algorithms. Promise collapse has separate premises. |
| P = BQP and P ≠ NP | BQP is strictly contained in NP. Neither Θ₂^P-complete colouring problem is in BQP. |
| P = BQP and Weak ETH | P ≠ NP and NP ⊄ BQP. A polynomial-time quantum SAT algorithm in this world would violate Weak ETH. |
| PromiseP = PromiseBQP | PromiseQCMA = PromiseNP, corresponding finite classical-quantifier verifier levels collapse, and deterministic PromiseBPP simulation yields the stated Boolean circuit lower bound. |
| P = PP | Exact #P counting, exact circuit acceptance probabilities in the Hadamard–Toffoli model, efficient classical approximate sampling, and the PromiseQMA collapse follow. |
| P = BQP and H false | Polynomial-time signed TI and the specified MCSP/MKTP algorithms are excluded. Either HR or BP individually is compatible with the retained logical constraints, while their conjunction is inconsistent. |

The strongest oracle examples distinguish the branches even when several collapses are stipulated together. There are classical oracles with total P = BQP and a quantum promise separation, with deterministic quantum promise collapse and a sampling or relational separation, and with deterministic quantum promise collapse plus P = NP while QMA exceeds P. These are exact claims about those separate constructions. [Oracle statements and proofs](QuantumWorlds.md)

## Finite atlas snapshot

The revived model has **116 propositions and 100 named implication rules**, including the preserved November atlas. It propagates signed assumptions, gives reasons for consequences, and counts assignments through the clause system. It replays the two historical case totals and cross-checks two 14-variable projections against exhaustive enumeration.

| Fixed premises in the supported-evidence world | Assignments with the focal branch true | Assignments with it false |
| --- | ---: | ---: |
| P = BQP, branch on H | 38,863,208,448 | 541,707,264 |
| P = BQP, branch on P = NP | 255,098,880 | 39,149,816,832 |
| P = BQP, branch on PromiseP = PromiseBQP | 1,883,446,272 | 37,521,469,440 |
| P = BQP, branch on classical approximate quantum sampling | 12,198,901,248 | 27,206,014,464 |
| P = BQP, branch on Weak ETH | 19,574,908,416 | 19,830,007,296 |

These counts enumerate Boolean assignments compatible with the included implications and source-labelled inputs, including separately labelled informal results. Changing that vocabulary or those inputs changes the counts. A retained assignment supplies evidence about the finite implication system. A mathematical model, consistency theorem, or probability for a conjecture needs additional evidence.
