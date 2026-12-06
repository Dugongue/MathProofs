# From complete invariants to canonical forms

The unrestricted passage from efficient complete invariants to efficient canonical representatives is equivalent to \(P=NP\), relative to every oracle. Classes of size at most two already give the exact threshold \(P=UP\). For honest invariants with efficiently decidable images, universal canonization is equivalent to solving total NP search. A one-bit length gap separates ordinary and nonexpanding canonization. Allowing grammar-compressed output also preserves the \(P=NP\) threshold for a suitable fixed invariant. Finally, for randomized explicit outputs, we determine the sharp relation between a running-time moment and the overlap of possible output parities.

## The unrestricted equivalence

**Theorem.** For every oracle $A$, the following are equivalent.

1. $\mathsf P^A=\mathsf{NP}^A$.
2. Every polynomial-time equivalence relation relative to $A$ has a polynomial-time shortlex-first representative relative to $A$.
3. $\mathsf{CF}^A=\mathsf{Ker}^A$ for equivalence relations on all finite binary strings.

Here $\mathsf{Ker}^A$ consists of the relations with a polynomial-time complete invariant. A function $c$ is a canonical form for $R$ if $x\,R\,c(x)$ for every $x$, and $c(x)=c(y)$ whenever $x\,R\,y$. This gives an affirmative answer to the first clause of Fortnow–Grochow Open Question 5.10 and negative answers to both of its oracle questions. These are the unrestricted classes in their Definition 1.1. [Fortnow–Grochow, Definition 1.1 and Open Question 5.10](https://arxiv.org/html/0907.4775v2#S5)

### An equivalence relation for a witness verifier

Fix $A$ and a language $L\in\mathsf{NP}^A$. Let $V^A(x,w)$ be a deterministic polynomial-time witness verifier for $L$, with witnesses of length at most $(|x|+2)^e$ for a fixed integer $e\ge1$. Include the length bound as a condition of acceptance. Let $\gamma(x)=1^{|x|}0x$ be a self-delimiting encoding of $x$. For $n=|x|$ and an arbitrary integer $d\ge1$, use these two kinds of strings:

- The **anchor** for $(x,d)$ is $a(x,d)=0\gamma(x)1^d0\,0^{(n+2)^d}$.
- A **witness string** for $(x,d)$ is $b(x,d,w)=1\gamma(x)1^d0w$ with $V^A(x,w)=1$.

The class indexed by $(x,d)$ consists of its anchor and all its witness strings. Every remaining binary string is a singleton. The initial tag separates the two kinds, and the prefix encodings uniquely determine $x,d$. Hence these classes are well-defined and finite.

Compute a complete invariant by returning $0\gamma(x)1^d0$ on an anchor or witness string of type $(x,d)$ and $1z$ on every other input $z$. The witness check uses $V^A$ and the stated length bound. To check an anchor, parse its header, check that the remaining symbols are zero, and compute $(n+2)^d$ with values capped at $|z|+1$. Both the unary exponent and the capped arithmetic fit a polynomial-time computation in $|z|$. Thus this single relation belongs to $\mathsf{Ker}^A$. In particular, checking whether the anchor is valid does not require deciding $x\in L$.

### Canonization yields a decision algorithm

Assume $\mathsf{CF}^A=\mathsf{Ker}^A$ and let $c^A$ be a canonical form for this relation. There are fixed integers $k\ge1$ and $C\ge1$ such that it writes at most $C(m+1)^k$ output bits on every input of length $m$. In particular this bound holds on each witness string. Choose a fixed integer $d>ek$ large enough that

$$
2^{d-ek}>C(d+10)^k.
$$

This is possible because the left side is exponential and the right side is polynomial in $d$. Whenever $w$ is accepted for $x$, the encoding gives $|b(x,d,w)|+1\le(d+10)(n+2)^e$. Thus

$$
|c^A(b(x,d,w))|
\le C(d+10)^k(n+2)^{ek}
<(n+2)^d
\le |a(x,d)|.
$$

The canonical form of a witness string must be in its class, so it is another valid witness string. It is also the canonical form of the anchor. If $x\notin L$, the anchor is a singleton and its canonical form equals itself. Consequently, on input $x$, construct $a(x,d)$, compute $c^A(a(x,d))$, and accept exactly when the result starts with $1$. The anchor has polynomial length in $n$ because this decision machine uses one fixed $d$. The exponent is chosen *after* the clock of $c^A$ is fixed, which is possible because the relation already includes every $d$. The procedure is polynomial-time relative to $A$. This proves $\mathsf P^A=\mathsf{NP}^A$.

The same argument actually recovers an accepting witness when one exists. Thus a specific choice of verifier, such as the standard Boolean satisfiability verifier in the unrelativized setting, suffices to construct one fixed relation with a polynomial-time complete invariant whose polynomial-time canonization would give a polynomial-time witness search algorithm for that verifier.

### Converse and exact scope

Assume $\mathsf P^A=\mathsf{NP}^A$. For a polynomial-time equivalence relation $R$ relative to $A$, the shortlex-first member of the class of $x$ has length at most $|x|$. The predicate that there is a member of a specified length at most $|x|$ and with a specified prefix is in $\mathsf{NP}^A$, by guessing that member and checking the relation. First find the least feasible length and then choose the bits of the least member from left to right. There are polynomially many deterministic polynomial-time oracle calls under the assumption. This proves the shortlex-first conclusion. A canonical form is always a complete invariant, so the inclusions $\mathsf{CF}^A\subseteq\mathsf{Ker}^A\subseteq\mathsf{PEq}^A$ give the remaining equivalences. In particular $\mathsf{CF}^A=\mathsf{Ker}^A=\mathsf{PEq}^A$ holds exactly when $\mathsf P^A=\mathsf{NP}^A$. Fortnow and Grochow already give the shortlex-first argument for this direction. [Fortnow–Grochow, §3](https://arxiv.org/html/0907.4775v2#S3)

The forward construction uses classes whose relative member lengths have no common polynomial bound. Indeed, fix a yes-input and one witness and increase $d$. Its witness strings have length linear in $d$, whereas the corresponding anchors have length exponential in $d$. This distinction is essential for comparing the theorem with Fortnow–Grochow Theorem 5.5, which permits $\mathsf{CF}_p^A=\mathsf{Ker}_p^A$ with $\mathsf P^A\ne\mathsf{NP}^A$ for the polynomially balanced subclasses. [Fortnow–Grochow, Theorem 5.5 and Lemma 5.9](https://arxiv.org/html/0907.4775v2#S5)

## Canonization with bounded equivalence class size

**Theorem.** Fix an oracle \(A\) and an integer \(b\ge1\). Let \(\mathrm{UP}_{\le b}^A\) denote languages recognized by polynomial-time oracle machines with at most \(b\) accepting branches on every input. The following are equivalent.

1. \(P^A=\mathrm{UP}_{\le b}^A\).
2. Every equivalence relation on finite binary strings in \(P^A\) whose classes have at most \(b+1\) elements has a polynomial-time shortlex-first representative function relative to \(A\).
3. Every equivalence relation of that class size with a polynomial-time complete invariant relative to \(A\) has a polynomial-time canonical representative function relative to \(A\).

The analogous equivalence holds with \(\mathrm{FewP}^A\) when class cardinality is bounded by a polynomial in the length of the shortest member. In the unrelativized versions the implication from (3) to (1) already holds for deterministic logspace complete invariants. In particular classes of size at most two give exactly the collapse \(P^A=UP^A\). For any fixed finite \(b\), the decision collapse \(P^A=\mathrm{UP}_{\le b}^A\) is equivalent to \(P^A=UP^A\). Under the latter collapse, first decide the inputs with exactly \(b\) accepting witnesses by guessing their unique increasing list. Suppress acceptance on those inputs and induct down from \(b-1\).

### From arbitrary canonical forms to bounded-ambiguity decision

Take a verifier \(V^A(x,w)\) with at most \(b\) accepted witnesses per input. Use one unique encoding of each accepting branch, with fixed polynomial padding so that distinct accepted encodings correspond to distinct branches. Set \(n=|x|\), let \(d\ge1\), and set \(\gamma(x)=1^n0x\). Form the class for \((x,d)\) from a unique anchor \(0\gamma(x)1^d0\,0^{(n+2)^d}\) and the strings \(1\gamma(x)1^d0w\) with accepted witnesses. Treat every other string as a singleton.

The complete invariant is the tagged header of a valid anchor or witness, or a distinct tag followed by the input for a singleton. This takes polynomial time relative to \(A\). In the unrelativized variant, use as \(w\) the accepting branch and the full deterministic verifier transcript for it. A logspace machine can check fixed-width rows and verify every cell transition by repeated scans, using counters for row and column indices. Pin the running time to one fixed polynomial by making a halting configuration persist. The unique transcript per accepting branch preserves the bound on class size. Check anchor length in logarithmic space by multiplying \(d\) times with a cap one above the available length. The tagged header and singleton copy can be streamed in logspace after validation.

If the canonical representative of an input of length \(m\) has length at most \(C(m+1)^k\), fix \(d\) so large that every witness in a class with this \(d\) has polynomial output capacity strictly below the length of the corresponding anchor. Explicitly, if witness length plus one is at most \((d+c)(n+2)^e\) for fixed \(c,e\), take \(d>ek\) with \(2^{d-ek}>C(d+c)^k\). Whenever the class contains a witness its canonical representative must be a witness, as one can run the canonizer on the short member. On an input \(x\), build its anchor using the fixed \(d\) and read which tag the canonizer returns. This decides \(V^A\) language membership and recovers a witness on yes-instances.

For a FewP verifier with at most \(p(n)\) accepting witnesses on inputs of length \(n\), every member of the constructed class has length at least \(n\). Thus a single increasing polynomial in the shortest member length bounds its cardinality. The same argument applies.

### From bounded-ambiguity decision to shortlex canonization

Given an input \(z\), search for a **strictly shortlex-smaller** equivalent word. For a prescribed length \(\ell\le|z|\) and prefix \(u\), guess the remaining \(\ell-|u|\) bits, check equivalence to \(z\), and require that the guessed word be strictly shortlex-smaller than \(z\). The number of accepting paths is at most \(b\). There is one path per guessed word and \(z\) is excluded. Hence these existence queries are in \(\mathrm{UP}_{\le b}^A\). For polynomially bounded classes the number of successful guesses is at most a polynomial in \(|z|\), so the query is in \(\mathrm{FewP}^A\).

Use the assumed collapse to run these tests deterministically in polynomial time. If there is no smaller word, return \(z\). Otherwise find the minimum feasible length and use prefix tests to construct the lexicographically first word of that length. The result is the shortlex minimum of the whole class.

The use of strictly smaller words is what gives an exact one-for-one ambiguity bound. Blass and Gurevich already use pairs of equal-length strings in a black-box oracle separation. The result here concerns a class-size threshold for a uniform collapse and uses efficiently computable invariants. The length padding for the hard direction is the one used in the project's full \(P\)-versus-\(NP\) result. [Blass–Gurevich, Theorem 2](https://web.eecs.umich.edu/~gurevich/Opera/55.pdf#page=6) · [Fortnow–Grochow](https://arxiv.org/html/0907.4775v2)

### Two consequences

**Slow growth and small cardinality can hold together.** Restrict \(d\) to \(1\le d\le g(n)\) for a nondecreasing unbounded \(g\) with a logspace-decidable comparison \(d\le g(n)\) on unary inputs. Whichever fixed \(d\) exceeds the canonizer's clock is admitted for all sufficiently large \(n\). Decide the finitely many shorter lengths by hardcoding their answers. The finite-cardinality equivalences and the logspace invariant survive this restriction. In particular all two-element classes in the \(UP\) theorem can have their long member bounded by a power of their short member with arbitrarily slowly growing exponent.

**Exactly two elements with polynomial length balance.** For polynomial-time equivalence relations in which each class is a pair and each mate has polynomial length in the supplied member, universal polynomial-time **shortlex** canonization is equivalent to polynomial-time solvability of every total unambiguous polynomially bounded search problem. This statement concerns the specified shortlex output. Given a pair relation of the stated kind, finding a distinct equivalent word is itself such a search problem, and comparing it with the input gives the shortlex minimum. Conversely, encode a total unique search verifier \(V(x,w)\) by making a pair from an anchor encoding \(x\) and the unique verified witness encoding \((x,w)\). Give each payload two copies with a suffix bit. For valid payloads pair anchor and witness with the same suffix. For all other payloads pair the two copies of the same literal payload. Use tags and pad the anchor to a fixed polynomial exceeding all witness lengths, so that the witness is the shortlex minimum. Both lengths are polynomially related, and tagged headers give a polynomial-time complete invariant. This defines the relation on nonempty strings by regarding the last bit as the suffix. To use the entire binary language, first map the nonempty strings bijectively onto \(\{0,1\}^*\setminus\{\epsilon,0\}\) by increasing their shortlex index by one, and pair \(\epsilon\) with \(0\). This mapping and its inverse are polynomial-time and preserve shortlex order. Reading the shortlex form of the anchor now solves the search problem.

## Honest complete invariants and total search

Use total NP search in the sense of [Megiddo and Papadimitriou](https://theory.stanford.edu/~megiddo/pdf/papadimX.pdf). Call a polynomial-time function \(f\) honest if a fixed polynomial \(q\) bounds the length of at least one preimage of every \(y\) in its image by \(q(|y|)\). Its fibres are the equivalence classes of \(f(x)=f(x')\). A canonical representative function must return an element of the fibre and be constant on that fibre.

**Theorem.** For every oracle \(A\), the following are equivalent.

- Every total search problem with a polynomially bounded, polynomial-time verifiable witness relative to \(A\) has a deterministic polynomial-time solver relative to \(A\).
- Every honest polynomial-time invariant relative to \(A\) whose image is decidable in \(P^A\) has a deterministic polynomial-time canonical representative function relative to \(A\).

The equivalence persists for total search with at most \(b\) verified witnesses per input, if the invariant is required to have a single known polynomial \(q\) such that each image point has between one and \(b\) preimages of length at most \(q(|y|)\). The hard instances can in addition have fibres of size at most \(b+1\), all finite, and, without an oracle, a deterministic logspace invariant and logspace image test.

### Solving a total search problem canonizes the invariant

On an image point \(y\), accept precisely the strings \(w\) for which \(f(w)=y\) and \(|w|\le q(|y|)\). On a nonimage point accept only the empty string. The image test makes this a total polynomially bounded search relation. Its witness bound is at most \(b\) under the refined hypothesis. Run a deterministic total-search solver on \(y=f(x)\). The resulting preimage is a canonical representative because the solver depends only on \(y\). An independent polynomial bound applies to the output length in this construction.

### Canonizing the invariant solves an arbitrary total search problem

Let \(V^A(x,w)\) be a verifier for the total search problem, with a polynomial witness-length bound. If desired in the unrelativized case, append a uniquely determined verifier computation history to each accepted witness to make verification logspace; this preserves ambiguity and a polynomial length bound. For \(n=|x|\), let \(\gamma(x)=1^n0x\), and let \(d\ge D\), for a fixed constant \(D\) to be chosen. Use the fibre with label \(y=0\gamma(x)1^d0\) containing one anchor \(y0^{(n+2)^d}\) and the witnesses \(1\gamma(x)1^d0w\). Map every other string \(z\) to \(1z\).

The structured labels are recognizable and all occur. To recognize an image point of the form \(1z\), test whether \(z\) is neither a valid anchor nor a valid witness. This is polynomial time relative to \(A\), and logspace in the computation-history variant. For the latter, check the padding power using logarithmic-space capped multiplication and verify the transcript by repeated scans. All operations follow the same algorithms as in the bounded-cardinality proof. Totality guarantees a witness preimage of length at most a fixed polynomial \(q(|y|)\), with \(q\) also chosen to cover every singleton. Choose \(D\) large enough that the padding length exceeds \(q(|y|)\) for all \(n\ge0\) and \(d\ge D\). Indeed, \(|y|=2n+d+3\), and \(q(|y|)\le C((n+2)(d+4))^e\) for fixed \(C,e\), whereas \((n+2)^d/((n+2)^e)\ge2^{d-e}\). The \(q\)-short preimages of structured labels are exactly the accepted witnesses, so the refinement applies.

Assume a polynomial-time canonizer for this single invariant. Fix one \(d\ge D\) large enough that its polynomial output capacity on any witness input is strictly less than the length of the anchor in its fibre. Such a fixed \(d\) exists by the same exponential-in-\(d\) inequality. On a given \(x\) build its anchor at this \(d\). Canonizing it must return an accepted witness because the output agrees with canonical output on a witness input. The cost of forming the anchor and canonizing it is polynomial for the chosen fixed \(d\).

The length hypothesis here is on the shortest representative measured against the invariant value. A polynomial ratio between the longest and shortest members of a class is a different requirement. The range test is used to turn inversion on the image into a total search on arbitrary input labels. The construction proves the equivalence even though the usual decision reduction from anchor canonization would be vacuous for a total verifier.

## Canonization with grammar-compressed output

**Theorem.** There is a fixed equivalence relation on explicit binary strings, with finite classes and a deterministic logspace complete invariant, for which polynomial-time canonization with grammar-compressed output exists exactly when \(P=NP\). A canonizer may output any binary straight-line grammar whose expanded word belongs to the fibre. Canonicity requires the expanded word to agree throughout the fibre, with no equality requirement on the grammars themselves.

### A family of anchors resistant to grammar compression

For \(m\ge2\), let \(B_m\) concatenate all \(2^m\) binary words of length \(m\), in lexicographic order. Its length is \(m2^m\). Any binary straight-line grammar generating a word that contains \(B_m\) must have at least \(2^m/(m-1)\) concatenation rules. To see this, expand its start variable as a derivation tree. The least subtree containing an occurrence of a length-\(m\) substring must straddle a concatenation boundary. A fixed rule \(X\to YZ\) gives at most \(m-1\) different substrings straddling its boundary, one for each possible number of symbols taken from \(Y\). Every occurrence of \(X\) has the same expansion. All \(2^m\) length-\(m\) words occur in \(B_m\), so counting distinct words gives the bound. This is the usual distinct-substring lower bound for grammar size. [Charikar et al., The Smallest Grammar Problem](https://www.cs.ucla.edu/~sahai/work/web/2005%20Publications/TransOnInfoTheory2005.pdf)

Let \(V(x,w)\) be a logspace verifier for CNF satisfiability with witnesses of length \(|x|\). Write \(\gamma(x)=1^{|x|}0x\). For each \((x,m)\) use a class containing the anchor \(0\gamma(x)1^m0B_m\) and all witnesses \(1\gamma(x)1^m0w\) accepted by \(V\). All remaining strings are singleton classes. The tagged header or tagged literal input is a complete invariant. It is computable in logspace. First check anchor length with capped arithmetic. If the length is correct, \(2^m\) fits within the input length and a logarithmic-space counter can enumerate all \(m\)-bit blocks, checking them against the suffix. The same invariant construction applies to any verifier with a polynomial length bound. One may append a unique computation transcript if a logspace verification check is required.

### The collapse

Suppose a polynomial-time compressed-output canonizer exists. For an input of length \(s\), its written description has length at most \(C(s+1)^k\), so it lists at most that many concatenation rules. On a formula of length \(n\), use \(m=d\lceil\log_2(n+2)\rceil\) with a sufficiently large fixed integer \(d>k\). The witness input length is \(O_d(n+1)\), whereas the grammar cost of the anchor is \(\Omega((n+2)^d/\log(n+2))\). For every sufficiently large \(n\), a run on a witness input cannot write any grammar expanding to the anchor. Since the expanded canonical word is constant throughout the class, a run on the anchor expands to a witness whenever one exists, and otherwise to the singleton anchor.

The anchor itself has polynomial length for fixed \(d\) and can be produced explicitly. One can read the first symbol of a grammar expansion in polynomial time by following the left child of each nonempty concatenation from the start symbol. The two first-symbol tags decide satisfiability. The finitely many small input lengths can be decided by exhaustive search. The converse follows from the polynomial-time shortlex construction under \(P=NP\), emitting a grammar describing the computed word literally.

This theorem changes the anchor construction. With unary zero padding, an explicit witness can produce a short grammar for the anchor by repeated doubling, and taking the anchor is then an unconditional compressed-output canonical choice.

## One-bit length gaps and randomized agreement

Use \(\gamma(x)=1^{|x|}0x\) and a fixed logspace CNF satisfaction verifier accepting witnesses of length exactly \(n=|x|\). Count the time to write each output explicitly. Every construction below uses a polynomial-time complete invariant. It can be computed in deterministic logspace.

### One extra bit suffices

Make a class for each \(x\) containing its anchor \(0\gamma(x)0^{n+1}\) and all accepted words \(1\gamma(x)w\). All other words are singleton classes. Use the tagged \(x\) as the invariant on designated classes and a different tag followed by the input otherwise.

The two possible lengths in a class differ by one. Ordinary canonization is in FP by choosing the anchor on every designated class. On any satisfiable input, a nonexpanding canonizer cannot output the anchor when run on a witness. Its output on the anchor must therefore be a witness as well. Running it on the explicit anchor decides SAT. Conversely \(P=NP\) gives shortlex canonization by prefix tests. Thus for one fixed invariant with class length spread at most one, nonexpanding canonization is in FP exactly when \(P=NP\), while arbitrary canonization is in FP unconditionally. With spread zero, any existing canonizer is nonexpanding.

The same proof works for polynomial-time nonempty lists of valid representatives, all of length at most the input length, whose outputs on equivalent inputs intersect pairwise. A short input's list contains only witnesses, so the list on the anchor contains a witness by intersection, and scanning the list decides SAT. Under \(P=NP\) a shortlex representative suffices as a singleton list.

### A sharp running-time moment threshold

Now index classes by \((x,d)\) with \(1\le d\le n+1\). Give every member the common self-delimiting header \(\gamma(x)1^d0\) after its type bit. Extend the zero-padded anchor to the next even length after padding by \((n+2)^d\) zeros. Extend the witness consisting of the header and the accepted \(n\)-bit \(w\) by at most one zero to give odd length. The exact padding is determined by \(n,d\), so validity checks are unambiguous and remain logspace. Call the lengths \(L\) and \(S\), respectively. They satisfy \(S=O(n+1)\) uniformly, \(L\ge(n+2)^d\), and \(L\) is polynomial in \(n+2\) for each fixed \(d\). The well-defined length cutoffs include \(L>S\). Each malformed word is a singleton. The invariant returns a tagged \((x,d)\) on a designated class and the tagged literal otherwise.

For a randomized procedure let \(p_z(i)\) be the probability of returning a valid equivalent word of parity \(i\) on input \(z\). Invalid outputs contribute no mass. For two equivalent inputs \(z,z'\) use the overlap \(\Omega(z,z')=\sum_{i=0}^1\min(p_z(i),p_{z'}(i))\), and put \(M=\max(2,|z|,|z'|)\).

**Theorem.** Fix a positive rational \(r\) and a nonnegative real \(\alpha\). For this fixed invariant a randomized output procedure with polynomial per-input \(r\)-th running-time moment and overlap at least \(cM^{-\alpha}\) on all equivalent pairs, for a constant \(c>0\), exists if and only if \(NP=RP\) when \(\alpha<r\). When \(\alpha\ge r\), such a procedure exists unconditionally.

Let \(B\) be a polynomial bound on the \(r\)-th moment. For a satisfiable \(x\), choose a short equivalent word \(z'\). An even valid output from \(z'\) requires writing the \(L\)-bit anchor, so \(p_{z'}(0)\le B(S)/L^r\). For \(\alpha<r\) choose \(d\) a sufficiently large fixed integer so this term is at most \((c/4)L^{-\alpha}\) beyond some constant \(n\). Then the long anchor input returns an odd valid output with probability at least \((3c/4)L^{-\alpha}\). Truncate each long run at \(L^K\), with a fixed \(K\) large enough that the lost probability is at most \((c/4)L^{-\alpha}\), again by the moment bound. Independently repeat polynomially many times and verify any odd output. On satisfiable inputs the procedure accepts with probability at least \(1/2\). On unsatisfiable inputs no such output exists. The chosen \(d\) is admissible beyond finitely many lengths, which can be decided directly. This yields an RP algorithm. The reverse implication uses amplified RP feasibility tests in shortlex search. With probability at least \(7/8\) on each input it returns the true shortlex member. A failed output can be replaced by the input after verification. This gives constant overlap and a worst-case polynomial clock.

For the unconditional endpoint, return the anchor on every anchor input and the literal word on a singleton. On a witness input output its anchor with probability \(2^{-j}\) for \(j=\lfloor r\lfloor\log_2 L\rfloor\rfloor\), and otherwise return the input. Sampling uses polynomial time in the short input size since \(L\) has \(O(n\log(n+2))\) bits in its binary description. Expanding the anchor costs at most \(L\operatorname{poly}(S)\). As \(L^{-r}\le 2^{-j}\le 2^{r+1}L^{-r}\), the expansion's contribution to the moment is polynomial in \(S\). Two short inputs have identical parity distributions, and a long-short pair has overlap \(2^{-j}\ge M^{-r}\).

### Possible parities on nondeterministic branches

For the second invariant, suppose a nondeterministic polynomial-time output procedure has at least one successful branch per input. Each successful branch must return a valid representative. Requiring identical sets of possible parities of successful outputs at equivalent inputs is equivalent to \(NP=coNP\).

For the hard direction fix \(d\) so large that no short branch can print \(L\) bits. In a satisfiable class all successful branches on the short input output odd words, so the support at the anchor also contains only odd parity. For an unsatisfiable class at least one successful branch exists and every successful branch on the anchor returns an even word. Guessing an even successful branch therefore certifies unsatisfiability. Conversely, if \(NP=coNP\), provide nondeterministic certificates both for the feasibility and infeasibility of each prefix query in the deterministic shortlex algorithm. A successful branch validates all answers before printing the word. At least one branch succeeds, and all successful branches produce the same shortlex output. Mere pairwise intersection of possible output words always holds without a collapse: guess and verify any equivalent word of length at most the input length. The shortlex minimum is in the support at every input.

These are written proofs. For earlier distinctions between arbitrary and first representatives, see [Blass–Gurevich](https://web.eecs.umich.edu/~gurevich/Opera/55.pdf) and [Fortnow–Grochow](https://arxiv.org/html/0907.4775v2).
