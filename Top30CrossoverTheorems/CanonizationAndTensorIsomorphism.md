# Crossovers from the complexity, canonization and tensor-isomorphism entries

Sources read in full for this file: `CanonicalFormsAndPNP/PROOF.md` (#3), `PortfolioCrossoverTheorems/ResidualCanonization.md` (#3), `Problem18/README.md` (#5), unpublished working notes (#5 extension), `ComplementaryDeltaMatroids/README.md` and unpublished working notes (#9), `LogspaceMinimumGeneration/Proof.md` and `MinimumGeneratorNumber.md` (#25), `PortfolioCrossoverTheoremsIII/LocalRingCounting.md` and `StrictDiagramCounting.md` (#26), `HigherOrderUniversality/RingUniversality.md` (#28), `GrochowUniverseSecondRound/ExactQuinticStrength.md` (#29), `CountableChannelInversion/CountableChannelInversion.md` (#19). Fortnow–Grochow, arXiv 0907.4775v2, Definition 1.1, Section 2.2 and Theorem 5.5 were read in the HTML source.

Summary of status: T1, T2, T3, T4 and T5 are PROVED (written proofs, self-checked, not independently audited). T4 and T5 share their entries (#5 x #26). Section 6 covers the rest of the ledger.

---

## T1. Read-two canonization: arbitrary canonical forms, not just shortlex (#3 x #9)

### Statement

Fix a finite Boolean predicate library \(\mathcal L\). A *family* is as in #9: a deterministic logspace transducer that, given \(1^n\), lists predicates of \(\mathcal L\) with scopes of distinct positions in \([n]\), with every position in at most two scopes. The *label* of a word \(x\in\{0,1\}^n\) is its vector of predicate outputs. Words are equivalent when they have equal labels; their lengths may differ. The label map is a polynomial-time complete invariant, so every such relation lies in \(\mathrm{Ker}(\mathrm{FP})\).

A predicate \(P\) is *canalizing* if it is nonconstant and some coordinate value forces its output: there exist \(i,c,b\) with \(x_i=c\Rightarrow P(x)=b\).

**Theorem T1.**
(a) *Doubling lemma.* For every family \(F\) there is a family \(F^{(2)}\), using the same library and still read-two, with this property. If \(F^{(2)}\) has a polynomial-time canonical form of **any** kind, then label realizability for \(F\) is in P. Label realizability means: given \(1^n\) and a vector \(\lambda\) that every test of \(F\) at length \(n\) attains individually, decide whether some word of length \(n\) has label \(\lambda\). The same holds with ZPP (Las Vegas canonical form) and with RP (worst-case polynomial time, correct canonical output with probability at least 2/3), provided realizability has an efficiently checkable witness, which here is a word.
(b) Suppose \(\mathcal L\) fails both tractability tests of #9, so no common operation from AND, OR, majority, xor, and some fibre fails delta-matroid exchange. Suppose also that \(\mathcal L\) contains a canalizing predicate. Then there is a fixed logspace-uniform read-two family whose label relation has a polynomial-time canonical form of any kind iff P = NP. It has a Las Vegas canonical form iff NP = ZPP, and a bounded-error one iff NP = RP. In each case the canonical form can be taken to be the shortlex function.
(c) The conclusion of (b) also holds for the non-canalizing library \(\{\mathrm{NAE}_3\}\). That library is in the hard regime of #9, and its complement symmetry makes forced constants impossible.
(d) Consequently, for every library with a canalizing predicate, and for \(\{\mathrm{NAE}_3\}\), there is a dichotomy. Either every family has a polynomial-time shortlex function (#9 tractable side), or some family has no polynomial-time canonical form at all unless P = NP.
(e) *Barrier for one-length fibres.* Relative to the Fortnow–Grochow oracle \(B\) of their Theorem 5.5(2), every family whose fibres stay at one length has an \(\mathrm{FP}^B\) canonical form, even though \(\mathrm P^B\ne\mathrm{NP}^B\). Hence no relativizing argument can prove (b) for a family whose fibres stay at one length. In particular it cannot for the #9 hard families themselves, whose fibres #9 confines to one length. The two-length structure in (a) is therefore necessary for relativizing proofs.

### Entries used

- #3 (`CanonicalFormsAndPNP/PROOF.md`, sections "Canonization yields a decision algorithm" and "Randomized per-input variants"). The anchor and witness technique: choose the padding exponent \(d\) *after* the canonizer's clock is fixed, so that the canonical output on a short witness cannot be the long anchor.
- #9 (`ComplementaryDeltaMatroids/README.md`, dichotomy statement and polynomial side; unpublished working notes, full hardness construction). Used: (i) the gadget construction (pins, signed binary clauses, distributors, switchable clauses, fixed wiring over all signed triples). Its key property is that a logical assignment has a physical extension with the pinned prefix exactly when it satisfies the active clauses. (ii) The fact that the polynomial side applies to every family, including families whose fibres span several lengths, since it scans every length up to \(|x|\). (iii) The converse: under P = NP, prefix-and-length search gives shortlex.
- Fortnow–Grochow Definition 1.1, §2.2 (the subscript \(p\) denotes polynomially bounded relations) and Theorem 5.5(2): *there is an oracle \(B\) relative to which \(\mathrm P\ne\mathrm{NP}\) and \(\mathrm{CF}(\mathrm{FP}^B)_p=\mathrm{Ker}(\mathrm{FP}^B)_p\).*

### Proof

**(a) Doubling.** Let \(F\) list \(M_n\) tests at length \(n\), with predicate sequence \(P_1,\dots,P_{M_n}\), and let \(r_{\max}\) be the maximum arity in \(\mathcal L\). Put \(\mu(n)=1+\max_{n'\le n}M_{n'}\), which is nondecreasing, polynomial, and logspace computable by running the transducer of \(F\) on each \(1^{n'}\). Put \(\rho(n)=n+\mu(n)\), which is strictly increasing with \(\rho(n)\ge M_n\). The target label length is
\[
\Lambda(n,d)=2^{d}\,(2\rho(n)+1),
\]
which is injective in \((n,d)\): the 2-adic valuation gives \(d\), and the odd part gives \(\rho(n)\) and hence \(n\). It is polynomial in \(n\) for fixed \(d\). Use \(D(n,d)=\Lambda(n,d)-M_n\ge1\) dummy tests, each a private copy of one fixed nonconstant library predicate. Define two code lengths:
\[
 s(n,d)=2(r_{\max}+1)\Lambda(n,d)+1\ \ (\text{odd}),\qquad
 \ell(n,d)=2^{a}\,(2s(n,d)+1),\quad a=d\lceil\log_2(s(n,d)+2)\rceil+1\ \ (\text{even}).
\]
Both are injective in \((n,d)\), and the odd lengths are disjoint from the even ones. The odd part of \(\ell\) gives \(s\), and \(s\) gives \(\Lambda\) and hence \((n,d)\). So a logspace transducer can recognise and decode both kinds of length from \(1^L\), using \(O(\log L)\)-bit arithmetic. Also \(\ell(n,d)\ge(s(n,d)+2)^d\).

\(F^{(2)}\) at length \(s(n,d)\) lists the tests of \(F\) at length \(n\) on the first \(n\) positions, followed by the \(D(n,d)\) dummies on fresh positions. This fits, since \(n+r_{\max}D\le s\). The remaining positions are unread. At length \(\ell(n,d)\) it lists the same predicate sequence (the tests of \(F\) followed by the dummies), but every test gets its own fresh disjoint scope. This fits, since \(r_{\max}\Lambda\le s\le\ell\). At all other lengths it lists nothing. The code is read-two: the short part inherits the read bound of \(F\), and every long position is read once.

Labels at different lengths can coincide only if their test counts agree. Label length \(\Lambda(n,d)\) occurs exactly at the two lengths \(s(n,d)\) and \(\ell(n,d)\); all other lengths have the empty label. So the class of a label vector \(\mu\) of length \(\Lambda(n,d)\) consists of the words of length \(s(n,d)\) with label \(\mu\) and the words of length \(\ell(n,d)\) with label \(\mu\). The long words with label \(\mu\) exist iff each coordinate of \(\mu\) is attainable by its own predicate, because the scopes are disjoint.

Let \(c\) be a canonical form with \(|c(w)|\le C(|w|+1)^k\). Fix \(d>k+\log_3 C\). Then \(C(s+1)^k<(s+2)^d\le\ell(n,d)\) for all \(n\). Given \((1^n,\lambda)\) with every coordinate attainable, extend \(\lambda\) by the dummy outputs of one fixed tuple. Build the lexicographically least long word with this label: test by test, write the least tuple attaining the required output. This takes time polynomial in \(\ell(n,d)\), hence polynomial in \(n\), since \(d\) is fixed. Compute \(c\) on that long word and accept iff the output has length \(s(n,d)\). If \(\lambda\) is realizable at length \(n\), the class contains a short word \(w\). The canonical value of the class equals \(c(w)\), which has length below \(\ell(n,d)\), so it is short. If \(\lambda\) is not realizable, the class has only long words, and the output is long. Correctness holds in both cases. The output word also restricts to a realizing word on the first \(n\) positions.

*Randomized versions.* A Las Vegas canonical form writes the fixed value \(c(w)\) on every terminating run. Its expected time \(T\) on \(w\) bounds \(|c(w)|\), since some run halts within time \(T\). The same \(d\) then works, and the decision has zero error, so realizability is in ZPP. A bounded-error algorithm with worst-case time \(T\) has \(|c(w)|\le T\) for the correct value. Accept only when the output is short and its first \(n\) bits realize \(\lambda\), which can be checked. There are no false positives, and acceptance has probability at least 2/3 when \(\lambda\) is realizable, so realizability is in RP. This is the argument of #3's "Randomized per-input variants" moved into the family setting.

**(b) Forced constants from a canalizing predicate.** Let \(P\) be canalizing with \(x_i=c\Rightarrow P(x)=b\). The fibre \(P^{-1}(1-b)\) is nonempty (since \(P\) is nonconstant) and lies in \(\{x_i=1-c\}\). A test of \(P\) whose required output is \(1-b\), with its other positions private (read once), forces position \(i\) to equal \(1-c\). It leaves position \(i\) one further read and is satisfiable. If \(1-c=0\), this is a forced zero. If \(1-c=1\), it is a forced one, and forced zeros follow by the dual of #9's fresh-ones construction. Take the nonconstant \(P\) and an inclusion-minimal set \(S\) of coordinates whose simultaneous change from the all-ones tuple changes \(P\)'s value. Pin the other coordinates by forced ones and require the changed value. If some coordinate of \(S\) stayed 1, a proper subset of \(S\) would already change the value, contradicting minimality. So every coordinate of \(S\) is forced to zero, with one read left. Every forced-one position is read twice: by its forcing test and by this test.

Now take #9's hardness construction for \(m\) logical variables (`Hardness.md`, "Fixed wiring and shortlex hardness"). Every private pin coordinate of every gadget, which #9 only *assumes* to be zero (it keeps them zero via shortlex), is now a forced zero or forced one from a private forcing gadget. Each pin coordinate is read once inside its gadget, as in #9, plus once by its forcing gadget. Padding to the test count proceeds as in #9. Call the resulting family \(F_{\mathcal L}\). Its label \(\lambda(\phi)\) for a 3-CNF \(\phi\) on \(m\) variables is computable in polynomial time: activate exactly the switchable clauses of \(\phi\), and fix all other gadget outputs. #9's soundness and completeness say a logical assignment extends physically with pinned prefix iff it satisfies the active clauses. Since the pins are now forced, this gives: \(\lambda(\phi)\) is realizable at the short length iff \(\phi\) is satisfiable. Every coordinate of \(\lambda(\phi)\) is attainable individually, because each required gadget output is a nonempty fibre. Apply (a) to \(F=F_{\mathcal L}\). A polynomial-time canonical form for \(F_{\mathcal L}^{(2)}\) decides 3SAT, so P = NP, and the Las Vegas and bounded-error cases give NP = ZPP and NP = RP. Conversely, if P = NP, shortlex is computable for every family with polynomial-time labels. Find the least length at most \(|x|\) that has a word with the same label and extends the current prefix, then fix bits one at a time; each step is an NP query (#9 converse, #3 converse). NP = ZPP or NP = RP give the randomized shortlex functions in the same way (#3, randomized converses).

**(c) The NAE library.** The fibres of \(\mathrm{NAE}_3\) are \(N=\{0,1\}^3\setminus\{000,111\}\) (output 1) and \(Q=\{000,111\}\) (output 0). *Hard regime:* \(N\) is not closed under AND (\(100\wedge010=000\)), OR (dually), majority (\(\mathrm{maj}(100,010,001)=000\)) or xor (\(100\oplus010\oplus001=111\)). \(Q\) fails exchange at \(x=000,y=111,i=1\), because \(100,110,101\notin Q\). *Not canalizing:* each coordinate value occurs in both fibres. The whole library is complement-invariant, so no position can ever be forced.

A family realizing monotone NAE-3SAT (Garey–Johnson LO3, NP-complete with no negated literals) works as follows. For each variable \(v\), build a chain of tests \(\mathrm{NAE}(s_j,o_j,s_{j+1})\), all with required output 0 (the \(Q\) fibre). These force all \(s_j,o_j\) equal, and give one copy \(o_j\) of \(v\) per use; each \(s_j\) is read at most twice, and each \(o_j\) once. For each unordered triple \(t=\{u,v,w\}\) of distinct variables, add a clause test \(\mathrm{NAE}(p_t^1,p_t^2,p_t^3)\) on private ports. Each port is linked to its own copy \(o\) of the corresponding variable by a link test \(\mathrm{NAE}(p,o,z)\), with \(z\) private. With link output 0 the link forces \(p=o\). With link output 1 it allows every pair \((p,o)\): choose \(z\) to break equality when \(p=o\). Activate triple \(t\) by link outputs 0 and clause output 1, and deactivate it by link outputs 1 and clause output 0. An inactive clause on free ports is satisfiable by equal ports. Every position is read at most twice: chain positions as stated, copies by chain and link, ports by link and clause, \(z\) once. The wiring depends only on \(m\), and the label encodes the instance. A label is realizable iff the instance is NAE-satisfiable. Every coordinate is individually attainable. Apply (a), and the converse as in (b).

**(d)** combines (b) and (c) with #9's polynomial side, which covers every family in the tractable regime, whatever lengths its fibres span.

**(e)** A family whose fibres stay at one length is polynomially bounded. Its label map is an oracle-free polynomial-time complete invariant, so it lies in \(\mathrm{Ker}(\mathrm{FP}^B)_p\) for every \(B\). By Fortnow–Grochow Theorem 5.5(2) it then lies in \(\mathrm{CF}(\mathrm{FP}^B)_p\), while \(\mathrm P^B\ne\mathrm{NP}^B\). So the implication "\(\mathrm P\ne\mathrm{NP}\Rightarrow\) this family has no polynomial-time canonical form" fails relative to \(B\). Any proof of it must therefore be non-relativizing.

### Self-audit

- *Label definition.* `LocalToGlobal.md` (polynomial side) discards "a candidate length on mismatched output length", so the label is the output vector alone. The proof also works if the label included predicate types, because the long length uses the same predicate sequence.
- *Smallest case.* \(m=1\): \(\phi=(x)\) versus \(\phi=(x)\wedge(\bar x)\). For the latter the short length is unrealizable; the long anchor exists, is a singleton at short length and outputs a long word. Correct.
- *Hidden use of lex preference in #9.* This is the step that blocked a naive transfer: #9's pins are kept zero by shortlex minimality, not by constraints. Arbitrary canonical forms do not respect lexicographic preference. The canalizing hypothesis (or the NAE construction) is exactly what replaces this. Without it the claim is open: see near-miss N1.
- *Read bound.* Checked gadget by gadget above. Forcing gadgets add exactly one read to positions that #9 reads once.

**Weakest step.** Re-use of #9's gadget soundness with forced rather than lex-preferred pins. I checked that every soundness statement in `Hardness.md` is phrased "verified on a prefix of private zero coordinates". It therefore holds for any assignment in which those coordinates are zero, which forcing guarantees.

**Why new.** I grepped this repository and unpublished working notes for read-two and shortlex files (`ComplementaryDeltaMatroids`, `ShortlexPredicateBoundary`, `MixedTernaryShortlex`, `LocalExchangeCoverProof`, `PvsNPProofResearch/LocalCanonization.md`, unpublished working notes) and for "anchor" and "canonical form". The only hit, `pnp-deep-20261205/root/ShortlexTwoComplementClasses.md`, is about shortlex with a known member. No file proves hardness for arbitrary canonical forms of read-two families, and none gives the barrier (e).

---

## T2. Complete invariant without continuous canonical form for the countable channel (#3 x #19)

### Statement

Let \(K\) be the channel of #19 (any fixed \(\delta\)), acting on the space \(\Delta\) of probability laws on its countable input alphabet with the \(\ell^1\) metric. Put \(p\sim p'\) iff \(Kp=Kp'\).

**Theorem T2.**
(a) \(K\) is a computable, 1-Lipschitz complete invariant for \(\sim\).
(b) No continuous map \(c :\Delta\to\Delta\) is a canonical form for \(\sim\), meaning \(Kc(p)=Kp\) and \(c(p)=c(p')\) whenever \(p\sim p'\). So there is no canonical form computable relative to any oracle. Indeed there is a compact countable set \(S\subseteq\Delta\) such that no continuous \(c:S\to S\) canonizes \(\sim|_S\).
(c) For every channel on a **finite** input alphabet, the restriction of the same relation to the full prior simplex has a continuous canonical form, Hölder of exponent \(1/2\): the minimum Euclidean-norm compatible prior.

This is the topological counterpart of #3's \(\mathrm{Ker}\neq\mathrm{CF}\). It holds unconditionally, relative to every oracle, and its sharp boundary is the finite-versus-countable alphabet, in parallel with #19's own "infinite input alphabet" section.

### Entries used

- #19 (`CountableChannelInversion.md`, "Proof of the fibre theorem"). For a tree \(T\), the fibre over \(y_T\) is exactly \(\{p_\nu^T :\nu\in P([T])\}\), where \(x_s=a2^{-|s|}\nu([s])\), \(s_s=\epsilon_s(\mathbf 1_T(s)-x_s)\), \(p(*)=1-\sum_s(x_s+s_s)\) and \(\epsilon_s=2^{-e(s)-4}\). Also used: \(K\) is computable and stochastic.
- #3: the notions of complete invariant and canonical form (Definition 1.1 of Fortnow–Grochow, as used in #3).

### Proof

(a) \(K\) is a stochastic operator, so \(\|Kp-Kp'\|_1\le\|p-p'\|_1\), and #19 proves it computable. By definition \(Kp=Kp'\) iff \(p\sim p'\).

(b) Let \(\alpha=0^\infty\), \(\alpha'=1^\infty\), and let \(T=\{0^k\}\cup\{1^k\}\), so \([T]=\{\alpha,\alpha'\}\). For \(n\ge1\) let \(T_n=\{0^k:k\ge0\}\cup\{1^k:k\le n\}\) and \(T'_n=\{1^k\}\cup\{0^k:k\le n\}\). Then \([T_n]=\{\alpha\}\) and \([T'_n]=\{\alpha'\}\), so the fibre over \(y_{T_n}\) is the single point \(p_n=p^{T_n}_{\delta_\alpha}\), and likewise \(p'_n=p^{T'_n}_{\delta_{\alpha'}}\). Compare \(p_n\) with \(p=p^T_{\delta_\alpha}\). The \(x\)-coordinates agree. The slack coordinates differ only at the nodes \(1^k\) with \(k>n\), where \(x=0\), and the difference there is \(\epsilon_{1^k}\). The spare coordinate differs by the same total. Hence \(\|p_n-p\|_1\le2\sum_{k>n}\epsilon_{1^k}\to0\). Likewise \(p'_n\to p'=p^T_{\delta_{\alpha'}}\).

Suppose \(c\) is a continuous canonical form. The class of \(p_n\) is \(\{p_n\}\), so \(c(p_n)=p_n\), and by continuity \(c(p)=p\). Likewise \(c(p')=p'\). But \(p,p'\) lie in the same fibre (over \(y_T\)), so \(c(p)=c(p')\), giving \(p=p'\). This contradicts \(\delta_\alpha\ne\delta_{\alpha'}\), since the correspondence of #19 is a bijection. With \(S=\{p_n,p'_n:n\ge1\}\cup\{p,p'\}\), which is compact (two convergent sequences together with their limits), the same argument applies to \(c:S\to S\): the class of \(p_n\) within \(S\) is still \(\{p_n\}\). A function computable relative to an oracle on represented points is continuous, so no oracle computes a canonical form.

(c) Let the input alphabet be \(\{1,\dots,h\}\). Then \(K\) maps \(\Delta_h\) linearly into the finite-dimensional span of its \(h\) columns, where all norms are equivalent. Let \(\Phi(y)=\{q\in\Delta_h:Kq=y\}\) for \(y\in K(\Delta_h)\). By Hoffman's error bound for the linear system \(Kq=y,\ q\ge0,\ \mathbf 1^{\mathsf T}q=1\), there is a constant \(\kappa\) depending only on \(K\) such that \(\operatorname{dist}(q,\Phi(y'))\le\kappa\|Kq-y'\|\) whenever \(\Phi(y')\neq\varnothing\) (A. J. Hoffman, *On approximate solutions of systems of linear inequalities*, J. Res. NBS 49 (1952); not re-read, standard). Hence \(d_H(\Phi(y),\Phi(y'))\le\kappa\|y-y'\|\). Let \(c(p)\) be the Euclidean projection of \(0\) onto \(\Phi(Kp)\). It depends only on \(Kp\) and lies in the fibre. For compact convex \(C,D\) in the unit ball with \(d_H(C,D)\le\varepsilon\), write \(u=\pi_C(0)\), \(v=\pi_D(0)\), and pick \(v'\in C\), \(u'\in D\) within \(\varepsilon\) of \(v,u\). The projection inequality \(|x|^2\ge|u|^2+|x-u|^2\) for \(x\in C\), and its analogue for \(D\), give
\[|v'-u|^2+|u'-v|^2\le |v'|^2-|v|^2+|u'|^2-|u|^2\le 2\varepsilon(|u|+|v|)+2\varepsilon^2\le4\varepsilon+2\varepsilon^2.\]
So \(|u-v|\le\sqrt{4\varepsilon+2\varepsilon^2}+\varepsilon\), and \(c\) is continuous, Hölder of exponent 1/2 with respect to \(\|Kp-Kp'\|\le\|p-p'\|\).

**Self-audit.** Is the class of \(p_n\) really a singleton? #19 says the fibre is the *entire* set of compatible input laws and is affinely homeomorphic to \(P([T_n])=\{\delta_\alpha\}\), so yes. Is the slack formula valid for \(T_n\)? Yes, because \(x_s=0\) off the branch. Does (c) contradict (b)'s compact \(S\)? No: (c) concerns the full polyhedral simplex, while (b)'s \(S\) is a non-convex compact subset. The phenomenon in (b) needs fibres to change discontinuously, which polyhedral finite-dimensional fibres cannot do.

**Weakest step.** Citing Hoffman's bound from memory. It is classical (Hoffman 1952; also Walkup–Wets 1969, *A Lipschitzian characterization of convex polyhedra*). (b), the main claim, uses only #19's explicit formulas.

**Why new.** #19 proves that *selecting* a prior is Weihrauch-equivalent to closed choice, which is a multivalued problem. #3 and Fortnow–Grochow are about polynomial-time classes. Grep in this repository for "canonical form" together with channel, prior or Weihrauch, and over `CountableChannelInversion`, found no such statement.

---

## T3. Minimum-length canonical generating lists in logspace (#3 x #25)

### Statement

Inputs are pairs \((G,S)\): a Cayley table on \([N]\) and a list \(S\) of elements, with labels in fixed width \(\lceil\log_2(N+1)\rceil\). Put \((G,S)\approx(G',S')\) iff \(G=G'\) and \(\langle S\rangle=\langle S'\rangle\). Invalid strings are singletons.

**Theorem T3.**
(i) \(\approx\) has a deterministic logspace canonical form whose output is always a **shortest** member of the class: a list of exactly \(d(\langle S\rangle)\) labels, in increasing order. The same holds for the coarser relation "same table and conjugate subgroups".
(ii) On the classes with \(\langle S\rangle\) solvable, the **shortlex-first** member is computable in deterministic polynomial time.

This contrasts with #3. There, for general \(\mathrm{Ker}\) relations, even shortest (least-length) canonical representatives are as hard as P = NP: an anchor's shortest equivalent is a witness. Group generation is a natural kernel relation where least-length canonization is in L.

### Entries used

- #25 (`LogspaceMinimumGeneration/Proof.md`, Theorem). A deterministic logspace transducer outputs a smallest generating set of the group given by a Cayley table. Also used, from `MinimumGeneratorNumber.md` §1: subgroup membership via Reingold reachability, and logspace composition of transducers.
- #3: notions; the contrast with the least-length hardness in the anchor proof.
- For (ii) only: `PortfolioCrossoverTheoremsII/GeneratorFibers.md` (repository result, not top-30), which counts generating tuples of a solvable Cayley-table group with prescribed entries at chosen positions in logspace.

### Proof

(i) The complete invariant is \((G,\chi_H)\) with \(H=\langle S\rangle\) and \(\chi_H\) its indicator bit-vector. Each bit is undirected reachability from the identity in the Cayley graph of \(S\cup S^{-1}\) (Reingold), so it is computable in logspace. Validity of the table (associativity, identity, inverses) is a logspace scan.

The canonical form proceeds as follows. Let \(\mathrm{Tab}(H)\) be the Cayley table of \(H\) with elements renamed \(1..|H|\) by rank in the increasing label order of \(G\). An entry is computed by unranking both arguments (scan and count members), multiplying in \(G\), and ranking the result. This is a logspace transducer whose output depends only on \((G,H)\). Run #25's deterministic transducer on \(\mathrm{Tab}(H)\), composed via on-demand recomputation. Map its output ranks back to labels of \(G\). Then output these \(d(H)\) labels in increasing order: repeatedly recompute the whole output stream and select the next larger label, keeping only the current threshold. Each step is a fixed composition of logspace transducers, hence in logspace.

The output depends only on the class, because \(\mathrm{Tab}(H)\) does and #25 is deterministic. It generates \(H\), so it lies in the class. It has \(d(H)\) entries, the minimum length of any generating list, so it is shortest in fixed-width encoding. For conjugacy, first replace \(H\) by the conjugate \(gHg^{-1}\) whose indicator vector is lexicographically least. Find it by scanning \(g\) and comparing candidate vectors bit by bit by recomputation, keeping only the best \(g\); this is logspace and depends only on the conjugacy class. Then proceed as before.

(ii) The shortlex-first member is the lexicographically least \(d(H)\)-tuple generating \(H\), since lex order on concatenated fixed-width labels equals lex order on tuples. For \(j=1..d\), choose the least \(g\) such that some generating \(d\)-tuple of \(H\) has prefix \((g_1,\dots,g_{j-1},g)\). This is decided by a positive count from `GeneratorFibers.md`, applied with kernel \(N=H\) and trivial quotient, with positions \(1..j\) prescribed. Solvability of \(H\) is checkable in logspace (all chief factors abelian, by the chief-series scan of `MinimumGeneratorNumber.md`). There are \(d\cdot|H|\) logspace calls, so the procedure is polynomial time. The prefix of \(d\log N\) bits is why only polynomial time is claimed.

**Self-audit.** Trivial \(H\): \(d=0\), the output is the empty list, and the class is all lists of identities and the empty list, so the empty list is shortest. Correct. \(H\) cyclic of order 6 inside \(S_3\times C_2\): \(d=1\), one canonical generator. Correct. Does #25's output depend on table labels? Yes, but those are fixed by \(H\)'s ranks in \(G\), so canonicity holds.

**Weakest step.** Composition of #25 with the virtual subgroup table. #25's interface is an explicit table; on-demand computation of the table is standard logspace composition, which #25 itself uses internally.

**Why new.** Grep for "same subgroup", "canonical generating" and "minimum generating set" turned up #25's own files, `ResidualCanonization.md` (which uses #25 only as a technique source) and unrelated hits. `CanonizationConsequences/` treats logspace canonization abstractly. No file states canonization of the subgroup relation by minimum generating sets.

---

## T4. Exact orthogonal and unitary transporter counts on the singleton-leg recognized class (#5 x #26)

### Setting (from #5 / TISL-Rank3Determinants)

\(K=\mathbb F_q\) with \(q\) odd and the dot-product orthogonal groups, or \(K=\mathbb F_{q^2}\) with the standard Hermitian unitary groups. Write \(G(n)\) for the group in dimension \(n\) and \(G_1=\{\lambda:\bar\lambda\lambda=1\}\), which has order 2 or \(q+1\). Format \(1\times b\times c\) with \(b\le c\), flattening \(A\in K^{c\times b}\). The action is \((\lambda,Q,R)\cdot A=\lambda RAQ^{\mathsf T}\). The recognized singleton-leg class: \(T_A=A^*A\) is invertible with squarefree characteristic polynomial \(m\). The ordinary decision is deterministic polynomial time by #5.

### Statement

**Theorem T4.** For \(A\) in this class, the number of transporters from \(A\) to \(B\) is \(0\) or \(|\mathrm{Stab}(A)|\). In deterministic polynomial bit time one can compute
\[
|\mathrm{Stab}(A)|=|G_1|\cdot Z(A)\cdot |G(W^\perp)|,\qquad W=\operatorname{im}A,\ \dim W^\perp=c-b,
\]
where:
- *orthogonal:* \(Z=2^{r}\), with \(r\) the number of irreducible factors of \(m\). \(|G(W^\perp)|\) is \(|O_{c-b}^{\varepsilon}(q)|\), where for even \(c-b=2k\) the type \(\varepsilon=+\) iff \((-1)^k\det T_A\) is a square in \(\mathbb F_q\).
- *unitary:* \(m\in\mathbb F_q[t]\), and with \(n_e\) the number of its irreducible factors of degree \(e\) over \(\mathbb F_q\),
\[
Z=\prod_{e\ \mathrm{odd}}(q^e+1)^{n_e}\prod_{e\ \mathrm{even}}(q^e-1)^{n_e},\qquad |G(W^\perp)|=|U_{c-b}(q)|=q^{\binom{c-b}{2}}\prod_{i=1}^{c-b}(q^i-(-1)^i).
\]

With prescribed determinants \((\delta_1,\delta_2,\delta_3)\), the count is \(0\) or \(|\mathrm{Stab}(A)|/|H|\), where \(|H|=|G_1|\cdot|D|\cdot|N|\). Here \(N=\det G(W^\perp)\): \(\{\pm1\}\) or \(G_1\) if \(c>b\), and \(\{1\}\) if \(c=b\). \(D=\{\pm1\}\) if \(m\) has an irreducible factor of odd degree and \(\{1\}\) otherwise in the orthogonal case; \(D=G_1\) in the unitary case. Feasibility is decided by TISL-Rank3Determinants.

### Entries used

- #5: `Problem18/README.md` (the recognizer, the groups, and the scope: odd \(q\) or Hermitian, excluding the characteristic-2 orthogonal case). `TISL-Rank3Determinants.md`, section "Singleton leg and squarefree Gram operator": the reduction to the centralizer \(E=K[t]/m\) of \(T_A\), the isometry equation for its units, and the image of unitary units under the determinant.
- #26 (`StrictDiagramCounting.md` §3 and `LocalRingCounting.md` §5). Transporter sets are torsors under the stabilizer, so the count equals \(|\mathrm{Stab}|\). With determinant targets, the count is \(|\mathrm{Stab}|/|\det(\mathrm{Stab})|\) on feasible targets, the fibres of a homomorphism onto its image having equal size. #26 also supplies the method of reading unit-group orders from a degree census of the semisimple quotient without factoring.

### Proof

Stabilizer: \(\lambda RAQ^{\mathsf T}=A\). Put \(U=(Q^{\mathsf T})^{-1}\). This is a bijection of \(G(b)\) onto itself, since \(Q^{\mathsf T}\) is orthogonal or unitary whenever \(Q\) is. The condition becomes \(RA=\lambda^{-1}AU\). Taking Gram matrices gives \(T_A=\bar\lambda^{-1}\lambda^{-1}U^*T_AU=U^{-1}T_AU\), so \(U\) commutes with \(T_A\). Conversely, given \(\lambda\in G_1\) and \(U\in G(b)\) commuting with \(T_A\), the map \(f:Av\mapsto\lambda^{-1}AUv\) on \(W\) is well defined (since \(A\) is injective) and isometric, because \(\langle\lambda^{-1}AUv,\lambda^{-1}AUw\rangle=v^*U^*T_AUw=v^*T_Aw\). \(W\) is nondegenerate because its Gram matrix \(T_A\) is invertible, so \(V=W\perp W^\perp\). The isometries \(R\) restricting to \(f\) are \(f\oplus g\) with \(g\in G(W^\perp)\). So \(|\mathrm{Stab}|=|G_1|\cdot|C_{G(b)}(T_A)|\cdot|G(W^\perp)|\).

Since \(m\) is squarefree, \(T_A\) is cyclic and its centralizer in \(M_b(K)\) is \(K[T_A]\cong E=K[t]/(m)\). Then \(h(T_A)^*=h^\sigma(T_A)\), with \(\sigma\) the coefficient involution (trivial in the orthogonal case), so \(Z=\#\{h\in E:h^\sigma h=1\}\).

*Orthogonal:* \(E=\prod L_i\) with \(L_i\) fields of odd characteristic, and \(h_i^2=1\) has two solutions in each, so \(Z=2^r\).

*Unitary:* \(T_A^*=T_A\) gives \(\overline{T_A}=T_A^{\mathsf T}\), so \(\overline m=m\) and \(m\in\mathbb F_q[t]\). For each irreducible \(g\mid m\) over \(\mathbb F_q\) of degree \(e\), the component \(C_g=\mathbb F_{q^2}\otimes_{\mathbb F_q}\mathbb F_q[t]/(g)\) is a quadratic étale algebra over \(F_g=\mathbb F_{q^e}\), with \(\sigma\) its nontrivial automorphism over \(F_g\). If \(e\) is odd, \(C_g=\mathbb F_{q^{2e}}\), and the kernel of the norm to \(\mathbb F_{q^e}^\times\) has order \(q^e+1\). If \(e\) is even, \(\mathbb F_{q^2}\subseteq F_g\), so \(C_g\cong F_g\times F_g\) with \(\sigma\) swapping the factors, and the norm-one group \(\{(x,x^{-1})\}\) has order \(q^e-1\). Multiplying over components gives \(Z\).

*Computation:* \(T_A\) and \(m\) by linear algebra. Distinct-degree factorization \(m_e=\gcd(m',t^{q^e}-t)\), where \(m'\) is \(m\) with the lower-degree parts removed, uses repeated squaring modulo \(m\) and is deterministic polynomial time, with \(n_e=\deg m_e/e\). \(\det T_A\) and Euler's criterion give \(\varepsilon\). The group orders are standard: \(|O_{2k+1}(q)|=2q^{k^2}\prod_{i\le k}(q^{2i}-1)\), \(|O^\varepsilon_{2k}(q)|=2q^{k(k-1)}(q^k-\varepsilon)\prod_{i<k}(q^{2i}-1)\), and \(|U_n(q)|\) as displayed (e.g. R. A. Wilson, *The Finite Simple Groups*, §3.5, 3.7–3.8; not re-read). The discriminant of \(W^\perp\) is \(\det(I)/\det T_A\equiv\det T_A\) modulo squares.

*Determinants:* \(R\) preserves \(W\) and \(W^\perp\). Via \(A\), \(R|_W\) corresponds to \(\lambda^{-1}U\), so \(\det R=\lambda^{-b}\det U\cdot\nu\) with \(\nu\in N\). Also \(\det Q=\det U^{-1}\). The map \((\lambda,\det U,\nu)\mapsto(\lambda,\det U^{-1},\lambda^{-b}\det U\,\nu)\) is injective, so \(|H|=|G_1||D||N|\), with \(D=\det(\text{norm-one units of }E)\). In the orthogonal case \(\det h(T_A)=\prod_i N_{L_i/K}(\pm1)=\prod(\pm1)^{\deg}\), so \(D\) is as stated. In the unitary case TISL-Rank3Determinants proves \(D=G_1\). The count is then \(|\mathrm{Stab}|/|H|\) on feasible targets (#26 §5 argument).

**Self-audit (smallest cases).** \(b=c=1\), \(A=[a]\), orthogonal: the formula gives \(2\cdot2\cdot1=4\); directly, \((\lambda,R,Q)\in\{\pm1\}^3\) with \(\lambda RQ=1\) gives 4. Unitary: \((q+1)^2\cdot1\), matching \(\lambda RQ=1\) in \(G_1^3\). \(b=1\), \(c=2\), \(A=e_1\), orthogonal: \(2\cdot2\cdot|O_1|=8\); directly, \(\lambda,Q\in\{\pm1\}\) and \(R=\mathrm{diag}(\lambda Q,\pm1)\), giving 8. All match.

**Weakest step.** The unitary split-factor case. It reduces to the standard fact that a quadratic étale algebra over \(F\) which is not a field is \(F\times F\) with the swap, whose norm-one group is \(F^\times\).

**Why new.** Problem18 and TISL-Rank3 give decisions and constructions only. `TensorAndAlgebraOpenQuestions/Finite-Field-Orthogonal-TI.md` uses the orthogonal centralizer order \(2^r\) for density counts of symmetric matrices, not for transporter counts. Neither the unitary centralizer count \(\prod(q^e\pm1)^{n_e}\) nor the transporter formula appears. `ExactTensorTransporters` treats codes, graphs and groups.

---

## T5. Exact counts on the full-matrix-algebra recognized branch (#5 x #26)

### Statement

**Theorem T5.** Same groups and characteristic restrictions as T4. Let \(A\) be accepted on the "two full matrix algebras" branch of the #5 recognizer, and let \(W\subseteq K^c\) be the image of its \(c\times ab\) flattening. Write \(W_0=W\cap W^\perp\), with \(e=\dim W_0\), choose a complement \(W_1\) of \(W_0\) in \(W\) (nondegenerate, of dimension \(w_1\)), and set \(n'=c-w_1\). Then the count of transporters from \(A\) to \(B\) is \(0\) or
\[
|\mathrm{Stab}(A)|=|G_1|^2\cdot q^{\beta}\cdot|G(V_0)|,\qquad
\beta=\begin{cases}e(n'-2e)+\binom e2&\text{orthogonal}\\ 2e(n'-2e)+e^2&\text{unitary,}\end{cases}
\]
where \(V_0\) is nondegenerate of dimension \(n'-2e\). In the orthogonal case its discriminant is \((-1)^e\det\mathrm{Gram}(W_1)\) modulo squares. All of this is computable in deterministic polynomial bit time.

### Entries used

- #5 (`TISL-Rank3Determinants.md`, "Full matrix algebra case", citing the Lean-checked recognizer). On this branch every isometric transporter from \(A\) to \(B\) has \(P=zY\) and \(Q=wX\) for scalars \(z,w\), where \(X,Y\) come from the two intertwiner solves.
- #26: the torsor-count principle (as in T4).

### Proof

For \(B=A\), the triple \((I,I,I)\) is a transporter, so the line \(KY\) contains \(I\): every stabilizer element has \(P=zI\) and \(Q=wI\). Isometry forces \(z,w\in G_1\). Then \(RA(zI\otimes wI)^{\mathsf T}=zw\,RA=A\), so \(R|_W=t\cdot\mathrm{id}_W\) with \(t=(zw)^{-1}\in G_1\), which is an isometry of \(W\). By Witt's extension theorem (odd-characteristic quadratic and Hermitian forms), every isometry between subspaces of the nondegenerate \(V\) extends. The extensions of \(t\cdot\mathrm{id}_W\) form a coset of the pointwise stabilizer \(G_W\). Distinct \(z\) give distinct \(P\), so \(|\mathrm{Stab}|=|G_1|^2|G_W|\).

*Order of \(G_W\).* \(G_W\) fixes \(W_1\) pointwise, so it preserves \(V'=W_1^\perp\), which is nondegenerate of dimension \(n'\), and \(G_W\) equals the pointwise stabilizer in \(I(V')\) of the totally isotropic \(W_0\subseteq V'\). For a totally isotropic \(U\) of dimension \(e\), the setwise stabilizer is the parabolic \(P_U=Q_U\rtimes(\mathrm{GL}(U)\times I(V_0))\), with \(V_0\cong U^\perp/U\). Its pointwise stabilizer is the kernel of \(P_U\to\mathrm{GL}(U)\), namely \(Q_U\rtimes I(V_0)\). (Fixing \(U\) pointwise also fixes \(V'/U^\perp\cong U^*\).) \(Q_U\) consists of pairs \((B,C)\) with \(B\in\mathrm{Hom}(V_0,U)\) and \(C\in\mathrm{Hom}(U^*,U)\) subject to \(C+C^*=-BB^*\). This is an affine space over the skew-symmetric (respectively skew-Hermitian) \(e\times e\) matrices, giving \(|Q_U|=q^\beta\). Writing \(V'\cong H^e\perp V_0\) with \(\operatorname{disc}H=-1\) gives the discriminant of \(V_0\).

*Checks of \(|G_W|\).* \(O_3\), \(e=1\): \(2q\), which equals \(|O_3|/((q+1)(q-1))=2q(q^2-1)/((q+1)(q-1))\). \(O_4^+\), \(e=2\): \(q\), which equals \(|O_4^+|/(2(q+1)|\mathrm{GL}_2(q)|)\). \(U_2\), \(e=1\): \(q\), which equals \(|U_2|/((q+1)(q^2-1))\). Hyperbolic plane, \(e=1\): \(1\). All match.

**Weakest step.** The structural lemma of #5 that transporters lie on the intertwiner lines is used as given (it is Lean-checked upstream, and was not re-derived here). The unipotent-radical order is standard but was verified here only on the four small cases.

**Why new.** As for T4.

---

## 6. Near-misses and open items

- **N1 (best near-miss, T1 scope).** Is label realizability NP-hard for some family over *every* library in #9's hard regime, without forced constants? If so, T1(b) holds with no canalizing hypothesis. It is open for non-canalizing, non-complement-closed hard libraries. The NAE proof uses equality fanout, which a general library may lack.
- **N2 (#3 x #16).** Law equivalence of rational stationary HMMs is in \(\mathrm{Ker}(\mathrm{FP})\), via the canonical reduced linear representation (greedy Hankel basis). But that representation is not an HMM, so it is not a canonical *form*. Minimum-state canonical forms run into the gap between rational and real minimal realization, so #16's \(\exists\mathbb R\)-completeness does not transfer directly. Status of a canonical HMM form: open.
- **N3 (#3 x #5).** A Las Vegas canonical form on the singleton-leg recognized class seems feasible: orbits correspond to orthogonal conjugacy classes of \(T_A\) (by the Witt argument in T4), and factoring and square roots are Las Vegas with a fixed choice of output. SKETCH only, not proved.
