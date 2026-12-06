# Randomized representative agreement in polynomially balanced classes

A total search relation is polynomial-time decidable, has polynomially bounded witnesses, and has at least one witness on every input. Call it \(b\)-ambiguous if it has at most \(b\) witnesses on every input. A randomized solver may report failure, but a reported solution must verify, and every input must have success probability at least \(2/3\) in worst-case polynomial time. This is the usual \(\mathrm{TFZPP}\) solvability condition. Checking solutions, amplifying success, and truncating an expected polynomial-time solver give the equivalent formulations.

A complete invariant \(f\) is a polynomial-time map whose fibres are the classes in question. Write \(z\sim x\) for \(f(z)=f(x)\). A sampler outputs an explicit word or reports failure. It may also be interpreted as failing when the output word does not verify. For \(i\in\{0,1\}\) put
\[
p_x(i)=\Pr[z\sim x,\ |z|\equiv i\bmod 2],\qquad
\Omega(x,x')=\sum_i\min(p_x(i),p_{x'}(i)).
\]
This is the overlap of the unconditioned valid parity masses. The probability that two independent runs produce valid outputs of equal parity is at most \(\Omega\), since \(ab\le\min(a,b)\) for probabilities. The same upper bound holds for agreement on the whole representative word with any coupling.

## 1. The threshold at a fixed length-balance exponent

Fix an integer \(D\ge2\), rational \(r>0\), rational \(\beta\ge r\), and an integer \(b\ge1\). Consider polynomial-time invariants \(f\) with polynomial-time decidable image and a known polynomial-time computable shortest-representative length \(\ell(y)\) on that image. Require \(\ell(y)\le\operatorname{poly}(|y|+1)\), at most \(b\) representatives of length \(\ell(y)\), and the length-balance condition
\[
\max(|x|,|x'|)+2\le(\min(|x|,|x'|)+2)^D\qquad(x\sim x').
\]
Write \(M=\max(2,|x|,|x'|)\). On failure take the output-length cost to be zero. The allowed output moment is
\[
\mathbb E[(|Z_x|+1)^r]\le C(|x|+1)^\beta
\tag{1}
\]
for a constant \(C\) independent of the input.

**Theorem 1.** For any fixed \(0\le\alpha<r-\beta/D\), the following are equivalent.

1. Every \(b\)-ambiguous total search relation belongs to \(\mathrm{TFZPP}\).
2. Every invariant in the preceding class admits a worst-case polynomial-time sampler with (1) and \(\Omega(x,x')\ge cM^{-\alpha}\) for every equivalent pair, for some \(c>0\) that may depend on the sampler.

The implication from 2 to 1 uses invariants with at most \(b+1\) elements per fibre, and only requires agreement on pairs of different lengths. The implication from 1 to 2 produces a valid representative of length at most \(|x|\) on every run, with independent whole-word agreement probability at least \(4/(9b)\) on all equivalent inputs. For the particular invariant constructed from a verifier, a subcritical sampler exists precisely when that verifier's search relation has a randomized polynomial-time solver.

For any \(b\)-ambiguous total search relation, the explicit invariants used in the reduction admit unconditional samplers satisfying (1) and agreement at every \(\alpha\ge\max(0,r-\beta/D)\). The unconditional sampler always returns a valid word and attains the same rate for independent agreement on the whole length. For \(b=1\), it attains that rate on entire representative words. This endpoint assertion concerns the displayed reduction family.

### Sampling from a known minimum length

Given \(y\) in the image of \(f\), ask for any \(z\) with \(|z|=\ell(y)\) and \(f(z)=y\). Off the image use the empty word as the only witness. The image test, \(\ell\) and \(f\) make this a \(b\)-ambiguous total search relation. Its witness bound is polynomial in \(|y|+1\) by hypothesis. Under assertion 1, run a verified sampler for it on \(y=f(x)\). Return the sampled shortest member on success and \(x\) on failure. On any equivalent inputs the successful output subdistribution is the same and has total mass at least \(2/3\), on at most \(b\) possible words. If its masses are \(\pi_i\), independent samples agree on a word with probability at least \(\sum_i\pi_i^2\ge4/(9b)\). Every output has length at most \(|x|\), proving (1).

### A balanced invariant for a total verifier

Take a verifier \(V(x,w)\) for a \(b\)-ambiguous total search relation. For \(n=|x|\), choose a polynomial integer bound \(m(n)\ge1\) on witness length. Encode every witness injectively in a fixed width by recording its length in \(\lceil\log_2(m(n)+1)\rceil\) bits and padding its data field to \(m(n)\) with zeros. Put \(h(x)=1^n0x\). Choose a fixed polynomially growing odd length \(S=S(n)\) that fits one tag, the header and the encoded witness, with \(S\ge3\) and \(S\ge n+2\). Let \(L=L(n)\) be the smallest even integer at least \(S^D\). Give the label \(0h(x)\) to one anchor of length \(L\) consisting of \(0h(x)\) followed by zeros, and to one short word of length \(S\) consisting of \(1h(x)\), an accepted encoded witness and zero padding for each \(w\) accepted by \(V(x,w)\). Give every other word \(u\) its private label \(1u\).

Checking either format is deterministic polynomial time. The image test accepts every well-formed label \(0h(x)\) and accepts \(1u\) exactly when \(u\) has neither valid format. Totality of the verifier makes \(S(n)\) the known shortest length in every designated class. The singleton label \(1u\) has known shortest length \(|u|\). All fibres have at most \(b+1\) elements. They have the prescribed length balance because \(L+2\le S^D+3\le(S+2)^D\). If desired in the unrelativized case, the invariant and image test can be implemented in deterministic logspace. Include in each short word a uniquely determined, fixed-clock verifier computation history and check the history by rescanning local transition windows. This increases the required polynomial \(S\) and adds no multiplicity.

### Extracting a verified witness

Put \(\alpha_*=r-\beta/D\). On a short member \(v\), an even valid output in its fibre has length \(L\). By (1) its probability is at most
\[
p_v(0)\le C(S+1)^\beta/(L+1)^r=O(L^{-\alpha_*}).
\]
A short member exists for every \(x\). On the known long anchor \(a_x\), the overlap with any such \(v\) implies
\[
p_{a_x}(1)\ge\Omega(a_x,v)-p_v(0).
\]
For \(\alpha<\alpha_*\) the right-hand side is at least \((c/2)L^{-\alpha}\) for all sufficiently large \(n\). Thus polynomially many independent calls on the anchor, each checking the odd output and decoding its witness, find a verified solution with probability at least \(2/3\). The anchor length is polynomial in \(n\) with \(D\) fixed. Finite exceptional input lengths can be handled by exhaustive verification. This proves assertion 1 without needing to know a short member of any input class.

### The exact endpoint within the reduction family

On a short valid word \(v\), output the known anchor \(a_x\) with dyadic probability
\[
p=2^{-\max(0,\lceil (Dr-\beta)\lfloor\log_2 S\rfloor\rceil)}
\]
and otherwise return \(v\). On every other input return the input itself. All outputs are valid. Put \(\alpha_0=\max(0,r-\beta/D)\). Since \(L\) lies between \(S^D\) and \(S^D+1\), the probability \(p\) is \(\Theta(L^{-\alpha_0})\). The expected \(r\)-th output-length moment on short \(v\) is \(O(S^r+pL^r)=O(S^\beta)\). If \(Dr\le\beta\), this also holds with \(p=1\). Every branch takes polynomial time since \(D\) is fixed. For a short input and its anchor, independent agreement on the entire output word has probability \(p\). For two short inputs, their output lengths agree independently with probability \(p^2+(1-p)^2\ge1/2\). In the case \(b=1\) the only same-length pairs are repeated inputs, so this last bound also holds on the entire word. This proves the endpoint.

### Running-time moments

In Theorem 1, replace (1) by \(\mathbb E[T_x^r]\le C(|x|+1)^\beta\) on a fixed multitape sequential model. Witness extraction still holds with a positive polynomial running-time moment in place of a worst-case polynomial running-time bound. Indeed output length is bounded by \(T_x\) up to a fixed additive constant. On the long input truncate at \(L^K\) with integer \(K\) satisfying \(Kr>\beta+\alpha\). The probability lost is \(O(L^{\beta-Kr})=o(L^{-\alpha})\). Verification and repetitions give the same witness solver.

For the unconditional endpoint examples the running-time bound also holds, if \(S(n)\) is padded enough to absorb the original verifier's polynomial running time. On an arbitrary input scan the length and check the short format before invoking the verifier. The short payload is polynomial in \(n\) and its verification costs \(O(S)\) with the chosen padding. A length scan and zero padding can be done in linear time using least-significant-bit-first binary counters with amortized constant bit work per increment or decrement. Arithmetic in the binary length counters costs a polynomial in the logarithm of the input length. Thus the short-time branch costs \(O(S)\), the long-writing branch costs \(O(L)\), and all other inputs cost \(O(|x|+1)\). This gives the asserted \(r\)-th time moment by the same estimate as for output length. The exact equivalence in Theorem 1 uses the output moment. Its converse for a fixed verifier encoding also gives the stated time moment when the power in \(S\) is allowed to absorb the cost of the verified search solver.

## 2. Unbounded polynomial stretch and its moment threshold

A polynomial-time invariant is honest if some polynomial \(q\) bounds the length of at least one preimage of each image point \(y\) by \(q(|y|+1)\). Assume the image is polynomial-time decidable and the number of preimages of length at most this \(q(|y|+1)\) is at most \(b\) for a known \(q\). Fix rational \(r>0\) and \(0\le\alpha<r\).

**Theorem 2.** All such invariants admit explicit-output samplers with per-input \(r\)-th running-time moment polynomial in the input length and parity overlap at least \(cM^{-\alpha}\) if and only if every \(b\)-ambiguous total search relation is in \(\mathrm{TFZPP}\). The lower reduction can use fibres of size at most \(b+1\). Each invariant in the reduction family has an unconditional sampler at \(\alpha=r\) and above, with whole-word agreement there on every pair of different lengths, and on all pairs when \(b=1\).

For the upper implication from total search, use the same label sampler as before but look for any preimage of length at most \(q(|y|+1)\). This time there may be expansion relative to \(|x|\). Both \(|y|\) and the output bound are polynomial in \(|x|\), so the sampler has worst-case polynomial running time and independent whole-word agreement at least \(4/(9b)\).

For the lower implication, make one invariant with designated labels \(0h(x)1^d0\) for \(3\le d\le n+3\). Include the same header after each member's tag. Put \(N=n+5\) and take \(S=S(n)\) as the smallest odd integer at least \(N^k\) for a fixed integer \(k\) large enough to fit the longest header and every fixed-width witness field. Take \(L=L(n,d)\) as the smallest even integer at least \(S^d\). There is one anchor per designated label, one short member per witness and one private label per malformed word. Use \(q(t)=2t^k\). For a designated label \(y\), one has \(N\le |y|+1\le3N\). Thus \(S\le q(|y|+1)\le2(3N)^k<N^{3k}\le L\), so the preimages covered by the honesty bound are exactly the witnesses. Each singleton is covered by the same bound. Validating the anchor requires arithmetic on a binary integer of bit length \(O(d\log S)\), polynomial in the explicit input length. The same arithmetic is polynomial in \(S\) on a short input, even when the value of \(L\) exceeds every fixed polynomial along a sequence of such lengths.

For any competing sampler its moment bound on short inputs is at most \(C(S+1)^\beta\) for fixed \(C,\beta\). Fix a designated exponent \(d\) large enough that \(d(r-\alpha)>\beta\). On this slice \(S^\beta/L^r=o(L^{-\alpha})\), and the extraction and truncation arguments from Theorem 1 apply. For the endpoint, on a short word return its known anchor with probability \(2^{-\lfloor r\lfloor\log_2 L\rfloor\rfloor}=\Theta(L^{-r})\) and otherwise return that word. On all other words return the input. At short inputs the binary length calculation costs polynomial time in \(S\), and the rare long-output branch costs at most \(L\operatorname{poly}(S)\). Thus the \(r\)-th running-time moment is polynomial in the input length. Agreement follows from the same cases as before.

## 3. Other ambiguity bounds and unique total search

Both equivalences also hold with a polynomial bound on the number of short preimages as a function of the label length, or with no ambiguity bound on either side. In the converse the samples from the label still have the same successful output subdistribution, so the valid parity overlap is at least \(2/3\). Independent valid parity agreement is at least \(2/9\) by applying the squared-mass bound to the two parity values. The lower reductions and the unconditional length-parity constructions are independent of the number of witnesses.

For \(b=1\), the common search-side condition in the two theorems is exactly
\[
\mathrm{UP}\cap\mathrm{coUP}\ \subseteq\ \mathrm{ZPP}.
\]
Every language in \(\mathrm{UP}\cap\mathrm{coUP}\) has one uniquely certified accept or reject outcome on each input. Tag the two verifiers' witnesses accordingly to give one total unambiguous witness relation. A verified randomized search solver gives a zero-error randomized decision algorithm by repeating until it succeeds.

Conversely, for a total unique verifier, encode its witness at a known polynomial width. The test that a given string is a prefix of that witness belongs to both \(\mathrm{UP}\) and \(\mathrm{coUP}\). In either case guess the unique witness and check the appropriate prefix predicate. Assuming the inclusion, these prefix tests can be run in zero-error expected polynomial time or as amplified one-sided bounded-time computations. Recover the witness bit by bit. With bounded-time tests, the error of each adaptive query can be set below \(1/(3q)\) for a polynomial query bound \(q\), and a final witness check converts failure to an explicit rejection. This proves the search inclusion. The same argument and reductions hold relative to an arbitrary oracle with the corresponding relative decision, verification and image-test classes.

## Prior results and verification

Megiddo and Papadimitriou introduced TFNP and discuss total unambiguous examples. Fleming, Grosser, Jain, Li, Ren, Shirley and Yuan treat the randomized subclass \(\mathrm{TFZPP}\) and the equivalence of bounded-time verifiable success with expected polynomial-time zero-error search. Fortnow and Grochow define polynomially bounded equivalence classes and give collapse results for stronger canonization requirements. Here the balance exponent is fixed in advance, the allowed output expansion is quantified by a moment, and the reduction reads an actual solution from a sampled short member. [Megiddo–Papadimitriou](https://theory.stanford.edu/~megiddo/pdf/papadimX.pdf) · [Fleming et al., ITCS 2026](https://doi.org/10.4230/LIPIcs.ITCS.2026.60) · [Fortnow–Grochow, §§2.2 and 4.1](https://arxiv.org/html/0907.4775v2)

The prior project notes prove deterministic canonization equivalences for honest invariants and the moment threshold for parity agreement on an unbounded-stretch SAT invariant. The fixed balance exponent and verifiable total search both enter the new threshold \(\alpha_*=r-\beta/D\). These are written proofs. [Honest invariants](../CanonizationExtensions/total-search.md) · [Prior parity overlap result](../CanonizationExtensions/agreement.md)

