# Crossover theorems: hidden Bell nonlocality, border strength of determinants, constant-free read-two canonization, and lexicographic rank-two completion

**Status:** written informal proofs, self-checked, not independently audited. "Entry n" or "#n" refers to a working list of thirty results in this repository; every source file is named in the text.

Status summary. A1, B1, B2, C1, D1 and D2 are PROVED (written proofs, self-checked, not independently audited). D2 is corollary-level. Entry numbers refer to the top-30 crosswalk. Repository files are cited as `Package/File.md` in the MathProofs collection.

---

## A1. Undecidable hidden Bell nonlocality in one stationary qubit source (#17 x #30)

### Setting

Let \(\rho^{(u)}\) be the stationary qubit chain of #17 (`PortfolioCrossoverTheoremsIII/QubitStationaryEntanglement.md`, Theorem): one fixed primitive pure-ancilla source, a rational coin bias \(u\in[0,1]\), one visible qubit per site. For a finite window \(I\) of consecutive sites and a partition \(I=S_A\sqcup S_B\), write \(\rho_{I}\) for the marginal viewed as a bipartite state on \(A=S_A\), \(B=S_B\).

A *local filtering* (stochastic local operation without communication) is a map \(\rho\mapsto (\mathcal A\otimes\mathcal B)(\rho)/\operatorname{Tr}(\cdot)\) with \(\mathcal A,\mathcal B\) completely positive trace-non-increasing and nonzero output. A Bell functional \(\mathcal B\) (finitely many settings and outcomes, real coefficients) has classical bound \(\beta_C(\mathcal B)\). A bipartite state *has hidden \(\mathcal B\)-nonlocality* if some local filtering of it, followed by local measurements, gives a value above \(\beta_C(\mathcal B)\). This is the sequential (Popescu-type) notion: the filter is a first round with postselection on success.

For \(s\ge2\) let \(G_s\) be the graph of #30 (`HexagonGeometryAndProofs/ConstantRelativeBellGap.md`, "Exact degree diagram": \(K_{2s+1}\) with \(s(s+1)\) pendant triangles) and \(B_{L_s}=A^\top L_sB\) its Laplacian Bell form, with \(\beta_C=12s(s+1)\), \(\beta_Q=\beta_C+1+s(s+1)\), so \((\beta_Q-\beta_C)/\beta_C\ge1/12\).

### Statement

**Theorem A1.** For rational \(u\in[0,1]\) the following are equivalent.

1. \(u\) is in the affirmative set (1) of #17, i.e. some consecutive marginal is NPT across its first qubit.
2. Some window \(I\) and partition \(S_A\sqcup S_B\) give a marginal with hidden CHSH-nonlocality.
3. For every Bell functional \(\mathcal B\) whose quantum value on a maximally entangled qubit pair \(\Phi^+\) exceeds \(\beta_C(\mathcal B)\), and every \(\varepsilon>0\), some window and partition give a marginal that local filtering takes to a state whose \(\mathcal B\)-value is within \(\varepsilon\) of the \(\Phi^+\)-value. In particular, for every \(s\ge2\), relative violation \((\beta-\beta_C)/\beta_C\) arbitrarily close to \((\beta_Q-\beta_C)/\beta_C\ge1/12\) is achieved for #30's \(B_{L_s}\).

If they fail, then for every window, every partition and every \(k\), every local filtering of \(\rho_I^{\otimes k}\) is separable, so every Bell functional is satisfied, with any number of settings and outcomes. Consequently deciding (2) (or (3) for any fixed such \(\mathcal B\)) is c.e.-complete on rational \(u\), and the affirmative set is exactly (1) of #17.

### Entries and external inputs

- #17, Theorem parts 1–3 and the sections "Fixed renewal operations", "Binary token scheduling", "Exact recovery of a witnessing block" (read in full). Used: (a) conditional on a complete flagged block \(B\,w\,E\) the two endpoint qubits are in \(\tau(\lambda)=\lambda\Phi^++(1-\lambda)I/4\) with \(\lambda=1/3+\pi T_wh(u)/6\), NPT iff \(\lambda>1/3\); (b) interior payloads are maximally mixed and complete blocks factor across resets; (c) the flag record of a block is readable by computational-basis measurement of delimiter and code positions, which are disjoint from the payload positions, and the postselection event has positive probability; (d) if every score is nonpositive, every finite marginal is fully separable; (e) the affirmative set is (1) and is c.e.-complete on rationals.
- #30, "Laplacian Bell bounds" and "Exact degree diagram" (read in full). Used: \(\beta_Q(G_s)\) is attained on \(\Phi^+\) with real Pauli observables \(M(p)=p_1X+p_2Z\), one qubit per party.
- Horodecki, Horodecki, Horodecki, *Inseparable two spin-1/2 density matrices can be distilled to a singlet form*, PRL 78 (1997) 574: every entangled two-qubit state is distillable by a finite LOCC protocol (filtering followed by recurrence and hashing). Cited, not re-read.
- Masanes, *Asymptotic violation of Bell inequalities and distillability*, PRL 97 (2006) 050503, Result 4 (summary read): distillable iff some local filtering of \(\rho^{\otimes m}\) violates CHSH. The direction needed is reproved below.
- Werner (1989) / standard: separable states give local correlations for all measurements.

### Proof

*Step 1 (many heralded pairs in one window, filter on Bob only).* Assume (1); fix a word \(w\) with \(\lambda:=1/3+\pi T_wh(u)/6>1/3\). Fix \(k\ge1\). Consider the event that, starting from a ready/idle phase, the source emits \(k\) consecutive complete blocks \(B\,w\,E\) with no spacers and uncomplemented suffixes (#17, "Exact recovery"). Each required scheduler choice, letter, opening and closing has positive probability, and after each \(E\) the memory is idle again (the stored qubit is emitted and the memory is replaced by idle), so the event has positive probability. Its token positions are fixed functions of \(k\) and \(|w|\). Let \(I\) be the window covering these tokens. Put in \(S_A\) the \(k\) opening payload positions and in \(S_B\) all other positions of \(I\) (closing payloads, interior payloads, delimiters, flag codes).

Bob measures all delimiter and flag-code positions in the computational basis and postselects on the record of the event, exactly as in #17's recovery, then discards everything except his \(k\) closing payloads. This is a local filter on \(B\) and does not touch \(A\). By (a), (b) and the factorization across resets, the resulting state is
\[
\sigma_k=\tau(\lambda)^{\otimes k}
\]
with pair \(i\) consisting of Alice's \(i\)-th opening payload and Bob's \(i\)-th closing payload.

*Step 2 (distillation branch is a product filter).* \(\tau(\lambda)\) is an entangled two-qubit state (NPT), hence distillable (Horodecki 1997). So for each \(\delta>0\) there are \(k\) and a finite LOCC protocol \(\Lambda\) with \(\langle\Phi^+|\Lambda(\tau^{\otimes k})|\Phi^+\rangle\ge1-\delta\), where the output is one qubit pair (keep the first output pair and trace the rest locally). A finite-round LOCC protocol with finitely many messages is a finite sum \(\Lambda(\rho)=\sum_iK_i\rho K_i^*\) with product Kraus operators \(K_i=A_i\otimes B_i\) (one term per transcript and local outcome). Writing \(p_i\sigma^{(i)}=K_i\tau^{\otimes k}K_i^*\), we get \(\sum_ip_i\langle\Phi^+|\sigma^{(i)}|\Phi^+\rangle\ge1-\delta\) with \(\sum p_i=1\), so some branch has fidelity at least \(1-\delta\). That branch is a local filtering. Composing it with Bob's flag filter from Step 1 (a composition of local filters is a local filter) gives a local filtering \(\Omega\) of \(\rho_I\) with \(F(\Omega(\rho_I),\Phi^+)\ge1-\delta\), hence \(\|\Omega(\rho_I)-\Phi^+\|_1\le2\sqrt\delta\).

*Step 3 (any functional that \(\Phi^+\) violates).* Fix \(\mathcal B\) and measurements achieving value \(v>\beta_C(\mathcal B)\) on \(\Phi^+\). The value is \(\operatorname{Tr}(W\omega)\) for a fixed Bell operator \(W\), so \(|\operatorname{Tr}W\Omega(\rho_I)-v|\le\|W\|_\infty\,2\sqrt\delta\), which is below any \(\varepsilon\). This gives (3). CHSH on \(\Phi^+\) gives \(2\sqrt2>2\), so (3) implies (2). For #30, the strategy \(M(p_u)\), \(M(p_v)^{T}\) with planar optimal vectors gives \(\beta_Q(G_s)\) on \(\Phi^+\) (#30, "Laplacian Bell bounds", last paragraph of "Exact degree diagram"), which gives the stated relative violation.

*Step 4 (negative case).* If (1) fails, every finite marginal of \(\rho^{(u)}\) is fully separable (d), so \(\rho_I\) is separable across every partition, and so is \(\rho_I^{\otimes k}\). Local CP maps send separable operators to separable operators, so every filtered state is separable, and separable states admit a local hidden-variable model for all measurements. Hence (2) fails, and so does (3). Thus (1)⇔(2)⇔(3).

*Step 5 (complexity).* By the equivalence, the set of rational \(u\) satisfying (2) is the affirmative set of #17, which is c.e.-complete (e). \(\square\)

### Self-audit

- *Alice's side untouched.* Opening payloads are payload positions; #17's recovery measures only delimiter and code positions and "leaves the opening and closing payloads untouched". Bob's filter is genuinely one-sided.
- *Why \(k>1\) and filtering are both needed.* The heralded pair has \(\lambda\le1/2\) by construction (\(\lambda_j\in[1/6,1/2]\)), and isotropic two-qubit states with \(\lambda\le1/2\) are local for projective measurements; one copy cannot be expected to violate. Without filtering, Bob's flag record sits on one side only, which is the asymmetric detection loophole with efficiency of order the block probability (this is why the plain bipartite question, raised in `Top30InformalProofs/12/resources.md` §1, stays open).
- *Smallest case.* \(u=1/(t+1)\) with \(t\) halting gives score \(u^2/16>0\) on the witnessing count vector, so \(\lambda>1/3\) and the argument runs; for non-halting \(t\) all marginals are separable.
- *Finite LOCC.* The Horodecki protocol for a fixed number of copies is finite (local filtering, a fixed number of recurrence rounds, hashing on a fixed block), so the product-Kraus decomposition is finite.

**Why new.** Clone search for "hidden nonlocality", "Masanes", "asymptotic violation": the only hit, `Top30InformalProofs/12/resources.md`, proves an event-ready tripartite CHSH result for a different fixed-bulk family and records the bipartite question as open; it mentions hidden nonlocality only as a comparison. No file treats filtered or many-copy Bell nonlocality of a stationary source, or #30's functionals in this setting.

**Weakest step.** Step 2 uses Horodecki distillability of all entangled two-qubit states as a black box (classical, not re-read). The plain (unfiltered) bipartite version remains open.

---

## B1. Weak monotonicity of border strength for determinants, and composite sizes (#10 x #29)

### Statement

Work over an algebraically closed field \(k\) in which #10's prime-size statement holds (#10 states its results over an arbitrary field). Let \(\underline{\operatorname{str}}\) denote homogeneous border strength: the least \(r\) such that the form lies in the Zariski closure of \(\{\sum_{j=1}^rF_jG_j :\deg F_j,\deg G_j\ge1\}\). Write \(b_n=\underline{\operatorname{str}}(\det_n)\).

**Theorem B1.**
(a) For \(1\le k<n\): \(b_n\ge\min\bigl(n-k+1,\ \lceil b_{n-k}/(k+1)\rceil\bigr)\).
(b) If \(p\) is the largest prime \(\le n\), then \(b_n\ge\lceil p/(n-p+1)\rceil\). In particular \(b_{p+1}\ge\lceil p/2\rceil\) for every prime \(p\).
(c) \(b_n\ge(1-o(1))\,n^{0.475}\).
(d) Explicit values: \(b_6\ge3\), \(b_8\ge4\), \(b_{12}\ge6\), \(b_{14}\ge7\), \(b_{15}\ge5\), \(b_{16}\ge4\), \(b_{18}\ge9\), \(b_{20}\ge10\). Together with #10's border partition rank, \(b_n\le n-1\) for even \(n\ge4\) and \(b_n\le n\) for odd \(n\).

### Entries and inputs

- #10 (`HeadlineResearchProofs/DeterminantBorderRank.md`, read in full): (i) "Prime-size homogeneous border strength": \(b_p=p\) for primes \(p\); (ii) "From border membership to a discrete valuation ring": border membership for a fixed layout (here: a fixed tuple of factor degrees) yields a DVR \(R\) with residue field \(k\), fraction field \(L\), a family \(f_R\) specializing to the given form, and a decomposition of \(f_L\) with that layout over \(L\); (iii) the main theorem \(\underline{\operatorname{prk}}(\det_n)=n-1\) (even \(n\ge4\)), \(n\) (odd), which bounds border strength from above because each partition-rank term is a product of two positive-degree forms.
- #29 (`GrochowUniverseSecondRound/ExactQuinticStrength.md`, determinant section): the strength / partition-rank framework and its citation of Chen–Zhao, *Lower bounds on the strength of the determinant*, arXiv 2607.21015, whose abstract states \(\operatorname{str}(\det_p)=p\) and an ordinary-strength bound \((1-o(1))n^{0.475}\) by "weak monotonicity" plus prime gaps. I read only the abstract; the argument below is self-contained and is the border version.
- Baker–Harman–Pintz, *The difference between consecutive primes II*, Proc. LMS 83 (2001): \([x-x^{0.525},x]\) contains a prime for large \(x\).
- Standard facts: the variety \(\mathcal R_j\subset\mathbb P^{N}=\mathbb P(\mathrm{Mat}_n)\) of matrices of rank \(\le j\) is irreducible of dimension \(j(2n-j)-1\) in every characteristic; the projective dimension theorem; Smith normal form over a DVR; special fibres of flat projective families over a DVR with integral generic fibre have a component of the generic dimension.

### Proof

*(a)* Let \(r=b_n\) and suppose \(r\le n-k\); we show \(b_{n-k}\le(k+1)r\). Put \(m=n-k\). Take the DVR \((R,L)\) of #10(ii) with \(f_L=\sum_{j=1}^rF_jG_j\) over \(L\), \(f_R\) specializing to \(\det_n\).

*A rank-\(k\) point killing all factors.* Over \(\bar L\), the \(2r\) forms \(F_j,G_j\) cut \(\mathcal R_k\) in a set all of whose components have dimension at least \(k(2n-k)-1-2r\). Using \(r\le n-k\),
\[
k(2n-k)-1-2r\ \ge\ k(2n-k)-1-2(n-k)\ =\ (k-1)(2n-k+1)\ =\ \dim\mathcal R_{k-1}+1 ,
\]
which is \(\ge0\), so the intersection is nonempty and no component lies in \(\mathcal R_{k-1}\). Fix a component \(W\) (defined over a finite extension, which we absorb into \(L\) after normalizing \(R\) in it). Its closure \(W_R\) in \(\mathbb P^N_R\) is integral and flat, its special fibre has a component of dimension \(\dim W>\dim\mathcal R_{k-1}\) and lies in \(\mathcal R_k\) (closed condition). So it contains a closed point \(x\) of rank exactly \(k\). As in #10(ii), an integral curve in \(W_R\) through \(x\) dominating \(\operatorname{Spec}R\), normalized and localized above \(x\), gives a DVR \(R'\supseteq R\) with residue field \(k\) and a point \(E'\in W(L')\), \(E'\in\mathrm{Mat}_n(R')\) with reduction of rank \(k\). The decomposition of \(f\) persists over \(L'\), and \(F_j(E')=G_j(E')=0\) for all \(j\).

*Normal form.* \(E'\) has rank \(\le k\) over \(L'\) and its reduction has rank \(k\), so by Smith normal form over \(R'\), \(E'=P\,\mathrm{diag}(0_m,I_k)\,Q\) with \(P,Q\in GL_n(R')\).

*Substitution.* Define the linear map \(\mathcal L(X,t)=P\,\mathrm{diag}(X,tI_k)\,Q\) on \(\mathrm{Mat}_m\oplus k\). Then \(\det_n\circ\mathcal L=c\,t^k\det_m(X)\), with \(c=\det P\det Q\in R'^\times\), and \(\mathcal L(0,1)=E'\). Over \(L'\),
\[
f\circ\mathcal L=\sum_j (F_j\circ\mathcal L)(G_j\circ\mathcal L).
\]
Each \(F_j\circ\mathcal L\) is homogeneous of degree \(\deg F_j\) in \((X,t)\); write \([\,\cdot\,]_a\) for its \(t^a\)-coefficient, a form in \(X\) of degree \(\deg F_j-a\). The coefficient \([F_j\circ\mathcal L]_{\deg F_j}\) is the constant \(F_j(E')=0\), and likewise for \(G_j\). Taking \(t^k\)-coefficients,
\[
[f\circ\mathcal L]_k=\sum_j\ \sum_{a+b=k}[F_j\circ\mathcal L]_a\,[G_j\circ\mathcal L]_b ,
\]
where every nonzero term has \(a\le\deg F_j-1\) and \(b\le\deg G_j-1\), so both factors have positive \(X\)-degree. There are at most \(k+1\) pairs \((a,b)\) per \(j\). Hence the generic fibre of the \(R'\)-family \([f_{R'}\circ\mathcal L]_k\) has strength \(\le(k+1)r\), and its special fibre is \([c\,t^k\det_m]_k=c\det_m\). Since the strength-\(\le s\) locus is constructible and defined over the prime field, the specialization lies in its closure: \(b_m\le(k+1)r\). So either \(r\ge n-k+1\) or \(r\ge b_m/(k+1)\).

*(b)* If \(n=p\) this is #10(i). Otherwise apply (a) with \(k=n-p\) and \(b_p=p\): \(b_n\ge\min(p+1,\lceil p/(n-p+1)\rceil)=\lceil p/(n-p+1)\rceil\).

*(c)* By Baker–Harman–Pintz, \(n-p\le n^{0.525}\) for large \(n\), so \(b_n\ge(n-n^{0.525})/(n^{0.525}+1)=(1-o(1))n^{0.475}\).

*(d)* (b) with \((n,p)=(6,5),(8,7),(12,11),(14,13),(15,13),(16,13),(18,17),(20,19)\). Upper bounds from #10(iii). \(\square\)

### Self-audit

- *Factors becoming constant.* The only way the \(t^k\)-extraction could produce a term that is not a product of two positive-degree forms is a pure power of \(t\) in some factor; its coefficient is the factor's value at \(E'\), which is zero by the choice of \(E'\). This is why the rank-\(k\) point must kill all \(2r\) factors, and it is where \(r\le n-k\) is used.
- *Generic decomposition need not extend over \(R'\).* It is not needed: only the generic fibre's strength and the special fibre are used.
- *Tiny case.* \(n=4,k=1\): \(b_4=3\le3\), so (a) predicts \(b_3\le6\); true (\(b_3=3\)). \(n=3,k=1\): gives \(b_3\ge\min(3,\lceil b_2/2\rceil)=1\); consistent.
- *Characteristic.* Smith normal form, irreducibility of \(\mathcal R_j\) and the dimension theorem are characteristic-free; the only input that depends on the field is #10(i).

**Why new.** #10 gives \(b_p=p\) and \(b_4=3\) and leaves composite sizes open; Chen–Zhao treat ordinary strength. Clone search for "border strength", "weak monotonicity", "0.475" found only #10 and #29's citation. No border bound for composite \(n\) beyond \(n=4\) appears.

**Weakest step.** The flat-closure step producing a rank-exactly-\(k\) point on the special fibre (standard, but I wrote it out rather than citing a reference).

---

## B2. A universal lower bound 3, and a barrier for Chow obstructions at composite sizes (#10 x #29)

### Statement

**Theorem B2.** Over an algebraically closed field of any characteristic:
(a) \(\underline{\operatorname{str}}(\det_n)\ge3\) for every \(n\ge3\).
(b) Let \(n\) be composite. For every \(r\ge2\) there are degrees \(d_1,\dots,d_r\in[1,n-1]\) with \(c_r\bigl(\bigoplus_j\mathcal O(d_j)\bigr)=0\) in \(\operatorname{CH}^r(\mathbb P(\mathrm{Mat}_n)\setminus V(\det))\). So #10's criterion (1), applied to homogeneous strength on the single projective space, cannot exclude any \(r\ge2\) when \(n\) is composite. By contrast, #10's multigraded (column-layout) version excludes \(r\le n-2\) for every \(n\).

### Proof

*(a)* Suppose \(b_n\le2\). By #10's DVR lemma, \(f_L=F_1G_1+F_2G_2\) over \(L\) (a single product if \(r=1\); add a zero term), with \(f_R\) specializing to \(\det_n\). The four factors have a common zero set in \(\mathbb P^N_{\bar L}\), \(N=n^2-1\ge8\), with a component \(Z\) of dimension \(\ge N-4\). By the product rule every first partial of \(f_L\) vanishes on \(Z\). Its closure \(Z_R\) is flat with a special-fibre component \(Z_0\) of dimension \(\ge N-4\), and the partials of \(f_R\) vanish on \(Z_R\), so the partials of \(\det_n\) vanish on \(Z_0\). The common zero set of the partials of \(\det_n\) (the cofactors) is \(\mathcal R_{n-2}\), irreducible of dimension \(N-4\). Hence \(Z_0=\mathcal R_{n-2}\) as sets. One of \(F_1,G_1\), say \(F_1\), has degree \(\le n/2\). Scale it by a power of the uniformizer so that it has coefficients in \(R\) and nonzero reduction \(\bar F_1\). \(F_1\) vanishes on \(Z\), so \(\bar F_1\) vanishes on \(\mathcal R_{n-2}\). The ideal of \(\mathcal R_{n-2}\) is generated by the \((n-1)\)-minors (it is prime in every characteristic: Hochster–Eagon; De Concini–Eisenbud–Procesi), so it has no nonzero element of degree \(<n-1\). Since \(n/2<n-1\) for \(n\ge3\), this is a contradiction. This is #10's quartic argument ("The quartic determinant and the permanent") run at \(r=2\) for every \(n\).

*(b)* \(V=V(\det)\) has degree \(n\), so \(nh=[V]\) restricts to zero in \(\operatorname{CH}^1\) of the complement. Write \(n=pm\) with \(2\le p\le m<n\), and take \(d_1=p\), \(d_2=m\), \(d_j=1\) for \(j\ge3\). Then \(c_r(\bigoplus\mathcal O(d_j))=\prod_jd_j\,h^r=(nh)\,h^{r-1}=0\). For the multigraded version, #10's computation in the flag ring \(\mathbb Z[x_1,\dots,x_n]/(e_1,\dots,e_n)\) applies for all \(n\). \(\square\)

**Why new.** (a) extends #10's \(n=4\) argument to all \(n\); for \(n\in\{10\}\) and other sizes where B1(b) gives less than 3, it is the best bound recorded. (b) explains why #10's prime-size method stops at composite \(n\) and why B1 needs a different (specialization-and-restriction) argument.

**Weakest step.** None of substance; (a) uses the classical primality of determinantal ideals.

---

## C1. Arbitrary canonical forms for read-two families without forced constants (#3 x #9)

### Setting

A *library* \(\mathcal L\), *family*, *label* and *label realizability* are as in #9 (`ComplementaryDeltaMatroids/README.md`) and in the read-two canonization theorem of the companion crossover collection (Theorem T1, which we use as stated): a family lists, for each length, predicates of \(\mathcal L\) on scopes of distinct positions, each position in at most two scopes. Let \(\Gamma\) be the set of all nonempty output fibres of predicates of \(\mathcal L\). \(\mathcal L\) is in the *hard regime* if none of coordinatewise AND, OR, ternary majority, ternary xor preserves all fibres, and some fibre fails delta-matroid exchange (#9, README, the two tests).

An **EQ\(_3\) gadget** is a finite list of tests (predicates of \(\mathcal L\) with required outputs) on positions, with three distinguished *ports* each read exactly once in the gadget and every other position read at most twice, such that the port assignments extendable to all positions satisfying all tests are exactly \(\{000,111\}\). Example: any predicate with a fibre whose projection to some three coordinates is \(\{000,111\}\) (the other coordinates read once and left free), such as \(\mathrm{NAE}_k\) for every \(k\ge3\).

### Statement

**Theorem C1.** Let \(\mathcal L\) be in the hard regime and admit an EQ\(_3\) gadget. Then there is a fixed logspace-uniform read-two family over \(\mathcal L\) whose label relation has a polynomial-time canonical form of any kind iff P = NP; a Las Vegas one iff NP = ZPP; a bounded-error one iff NP = RP. In each case the canonical form can be taken to be shortlex. Consequently the dichotomy "every family has a polynomial-time shortlex function, or some family has no polynomial-time canonical form unless P = NP" holds for every library that is canalizing-containing or EQ\(_3\)-generating.

### Entries used

- #3 (`CanonicalFormsAndPNP/PROOF.md`): anchor-and-witness technique, transported to families as the doubling lemma: *for every family \(F\) there is a read-two family \(F^{(2)}\) over the same library such that a polynomial-time (Las Vegas; bounded-error) canonical form for \(F^{(2)}\) puts label realizability for \(F\) in P (ZPP; RP)* (companion collection, Theorem T1(a), proof read in full).
- #9 (`ComplementaryDeltaMatroids/README.md`): the two tractability tests, and the converse (under P = NP, prefix-and-length search computes shortlex).
- Schaefer, *The complexity of satisfiability problems*, STOC 1978: without constants, CSP(\(\Gamma\)) is NP-complete unless \(\Gamma\) is 0-valid, 1-valid, Horn, dual-Horn, bijunctive or affine.
- Post's lattice: every idempotent Boolean clone other than the projections contains \(\wedge\), \(\vee\), majority or \(x\oplus y\oplus z\) (these generate the minimal idempotent clones). With the Galois connection Pol–Inv, a constraint language whose idempotent polymorphisms are projections pp-defines, together with the constants, every Boolean relation.

### Proof

*Step 1 (fanout).* Chain EQ\(_3\) gadgets \(G(s_1,o_1,s_2),G(s_2,o_2,s_3),\dots\): every port value is equal, each \(s_j\) is read twice, each \(o_j\) once (one read left). So any number of copies of a variable, each with one free read, is available. A primitive-positive formula \(\exists\bar y\bigwedge\) (atoms from \(\Gamma\), equalities) compiles into a read-two gadget: give every occurrence of every variable its own copy from that variable's chain, and every atom becomes one test. Quantified variables are positions not exposed as ports.

*Step 2 (constants or disequality).* \(\Gamma\) contains, for each predicate, a fibre missing \(0^r\) and a fibre missing \(1^r\), so it is neither 0-valid nor 1-valid. Take \(R\in\Gamma\) not 0-valid. (i) If \(1^r\in R\), then \(R(x,\dots,x)\) defines \(\{1\}\). Take \(R'\in\Gamma\) not 1-valid. If \(0^{r'}\in R'\), then \(R'(x,\dots,x)\) defines \(\{0\}\). Otherwise identify the variables of \(R'\) according to the values of some \(t'\in R'\). This gives a binary \(S'\subseteq\{01,10\}\) containing \(01\), and \(S'(x,1)\) defines \(\{0\}\). (ii) If \(1^r\notin R\), identify according to some \(t\in R\). This gives \(S\subseteq\{01,10\}\) containing \(01\). Either \(S=\{01\}\), which gives both constants, or \(S\) is \(\ne\). So \(\Gamma\) gadget-defines both constants or \(\ne\). If \(\Gamma\) is complement-closed, case (i) is impossible, \(S\) is complement-closed, and \(\ne\) is obtained. If \(\Gamma\) is not complement-closed, pick \(Q\in\Gamma\) and \(t\in Q\) with \(\bar t\notin Q\); then \(\exists x'\,(Q(x\text{ at }t=1,\ x'\text{ at }t=0)\wedge x'\ne x)\) defines \(\{1\}\), and \(x\ne1\) gives \(\{0\}\). So: **if \(\Gamma\) is not complement-closed, both constants are gadget-definable; if it is complement-closed, \(\ne\) is.**

*Step 3 (every relation).* The hard regime says no operation among \(\wedge,\vee\), majority, ternary xor preserves all of \(\Gamma\). The polymorphisms of \(\Gamma\cup\{\{0\},\{1\}\}\) are the idempotent polymorphisms of \(\Gamma\), so by Post's lattice they are projections, and \(\Gamma\) with constants pp-defines every Boolean relation, in particular the graphs of AND, NOT and the constant 1.

*Step 4 (label-controlled wires).* Pick a nonconstant \(P\in\mathcal L\) of arity \(r\), a point \(c\) and a coordinate \(i\) with \(P(c)\ne P(c\oplus e_i)\). A test of \(P\) whose coordinates \(j\ne i\) are copies of the constants \(c_j\) and whose coordinate \(i\) is a wire \(w\) forces \(w=c_i\) when its required output is \(P(c)\) and \(w=1-c_i\) otherwise. Both outputs are attainable.

*Step 5 (universal family, non-complement-closed case).* For \(m\) variables, let \(E_m(\phi,x)\) be the fixed Boolean circuit that, given the indicator vector \(\phi\) of a set of 3-clauses on \(x_1,\dots,x_m\) (one bit per possible clause), outputs 1 iff \(x\) satisfies every present clause. Compile \(E_m\) gate by gate with the gadgets of Step 3 and fanout of Step 1, force the output wire to 1, and make each \(\phi\)-bit a label-controlled wire (Step 4). The resulting family \(F\) at length \(\ell(m)\) is fixed and logspace-uniform. The label \(\lambda(\phi)\) sets the control tests and fixes all other required outputs, and every coordinate of \(\lambda(\phi)\) is individually attainable. \(\lambda(\phi)\) is realizable iff \(\phi\) is satisfiable.

*Step 6 (complement-closed case).* Replace each constant 0 by a copy of a reference variable \(z_0\) and each constant 1 by a copy of \(z_1\), with \(z_1\ne z_0\) imposed by the disequality gadget. Every test is a fibre of \(\Gamma\), hence complement-closed, so the solution set of the compiled instance is closed under global complement. Its solutions with \(z_0=0\) are exactly the solutions of the constant version. So realizability is again equivalent to satisfiability of \(\phi\).

*Step 7.* Apply the doubling lemma to \(F\): a polynomial-time (Las Vegas; bounded-error) canonical form for \(F^{(2)}\) decides 3SAT in P (ZPP; RP). Conversely P = NP (NP = ZPP; NP = RP) gives shortlex by #9's prefix-and-length search, as in the companion theorem. The dichotomy combines this with the canalizing case of the companion theorem and #9's polynomial side. \(\square\)

### Self-audit

- *Read bound.* Each copy is read by its chain gadget and once by its atom; gadget internals respect the bound by definition.
- *Where constants are really used.* Only through Steps 2 and 4. In the complement-closed case no constant ever appears, so the argument is genuinely constant-free.
- *Tiny case.* \(\mathcal L=\{\mathrm{NAE}_3\}\): \(\Gamma=\{\mathrm{EQ}_3,\text{NAE-fibre}\}\), complement-closed, EQ\(_3\) is a fibre, hard regime (companion theorem, part (c)). C1 reproduces that case.

**Why new.** The companion theorem proves the canalizing case and \(\{\mathrm{NAE}_3\}\) only, and lists the general non-canalizing case as open. C1 isolates the single missing ingredient, a constant-free EQ\(_3\) gadget, and covers every hard library that has one.

**Weakest step.** The remaining case, hard libraries with neither a canalizing predicate nor an EQ\(_3\) gadget, is equivalent to the constant-free fanout question for Boolean edge CSPs. Feder's fanout theorem and the Kazda–Kolmogorov–Rolínek algorithm both assume constants, and this question is open.

---

## D1. Lexicographically first rank-two completion is FP^NP-complete over every finite field (#18 x #9)

### Statement

Fix a finite field \(\mathbb F_q\) (any \(q\)) and any total order on \(\mathbb F_q\). Input: a partial matrix over \(\mathbb F_q\). Output: the lexicographically first completion of rank \(\le2\), with blanks read in row-major order, or "none".

**Theorem D1.** This problem is FP\(^{\rm NP}\)-complete under polynomial-time metric reductions, already for partial matrices whose observed entries are all 0 or 1. Hardness persists when one completion is supplied with the input. With the logspace algorithm for rank one (`FourLogspaceResults/Matrices.md`, for orders beginning 0, 1), and symmetric rank three (companion crossover collection), this gives the sharp threshold: rank one is in deterministic logspace and rank two is FP\(^{\rm NP}\)-complete. Padding by an observed identity block with observed zero borders extends hardness to every rank \(r\ge2\).

### Entries and inputs

- #18 (`ManinAIFrontiers/completion/BinaryEncodedLabels.md`) and its rank-two colouring presentation (`RankTwoAndRingUniversality/RankTwoCompletion.md`; `LeftToSolveCrossovers/RankTwoChromaticSchemes.md`; `CookLevinCrossovers/CompletionAndQuivers.md` §2): rank-two completions are pairs of row vectors and column functionals in \(\mathbb F_q^2\), and zero and one pairings act as projective colouring constraints. The decision and counting versions over every \(\mathbb F_q\) are already there; only the lexicographic statement is new.
- #9: the transferred phenomenon (shortlex in an FP\(^{\rm NP}\)-complete regime, hard even with a fibre member supplied).
- Krentel, *The complexity of optimization problems*, JCSS 36 (1988): the lexicographically maximum (equivalently, by renaming variables, minimum) satisfying assignment of a CNF is FP\(^{\rm NP}\)-complete under metric reductions. Cited, not re-read.
- Garey–Johnson–Stockmeyer, *Some simplified NP-complete graph problems*, TCS 1 (1976): 3SAT to 3-colouring. The gadget is re-verified below.

### Proof

*Membership.* Prefix search: for each blank in order and each field value in order, ask the NP oracle whether a completion extends the prefix (certificate: the remaining entries; check: Gaussian elimination).

*Graph.* Let \(\phi\) be a 3-CNF on \(x_1,\dots,x_m\). Build \(H_\phi\): a triangle \(T,F,B\); for each variable a triangle \(X_i,\bar X_i,B\); for each clause \((a\vee b\vee c)\) on literal vertices \(a,b,c\), vertices \(u_1,\dots,u_6\) with triangles \(u_1u_2u_3\) and \(u_4u_5u_6\) and edges \(u_1a,u_2b,u_4u_3,u_5c,u_6F,u_6B\). Finally add a clique \(W\) of \(q-2\) new vertices adjacent to every other vertex (empty for \(q=2\)).

*Gadget check.* In a proper \((q+1)\)-colouring, \(W\) uses \(q-2\) colours and the rest of the graph uses the other three, and \(T,F,B\) use all three. Name colours by \(T,F,B\). Literal vertices get colour \(T\) or \(F\), complementary, and \(u_6\) gets colour \(T\). If \(a,b,c\) all have colour \(F\), then \(\{u_1,u_2\}=\{T,B\}\), so \(u_3=F\), so \(\{u_4,u_5\}=\{T,B\}\), forcing \(u_6=F\), a contradiction. If \(c\) has colour \(T\), choose \(u_4\in\{F,B\}\setminus\{u_3\}\) and \(u_5\) the other one. If \(c\) has colour \(F\), then \(u_5=B\) and \(u_4=F\), and \(u_3\ne F\) can be arranged unless \(a=b=F\): for \(a=T\), take \((u_1,u_2,u_3)=(F,T,B)\) if \(b=F\) and \((F,B,T)\) if \(b=T\); \(b=T\) is symmetric. The first triangle is always colourable. So \(H_\phi\) is \((q+1)\)-colourable iff \(\phi\) is satisfiable. A colouring is computable from a satisfying assignment, with \(X_i\) coloured like \(T\) iff \(x_i\) is true.

*Matrix.* Rows: \(r_v\) for \(v\in V(H_\phi)\). Columns: \(d_v\) for each \(v\); \(e_{uv}\) for each edge with an arbitrary orientation \(u\to v\); \(p_i\) for each variable. Observed entries: \((r_v,d_v)=1\); \((r_v,e_{uv})=0\), \((r_u,e_{uv})=1\); \((r_{X_i},p_i)=0\), \((r_B,p_i)=1\). All other entries are blank. Order rows with \(r_T\) first, and columns with \(p_1,\dots,p_m\) first. Then the first \(m\) blanks in row-major order are \((r_T,p_i)\), which are blank because \(T\ne X_i,B\).

A rank-\(\le2\) completion is a matrix \(UV\) with \(U\) of size \(|{\rm rows}|\times2\) and \(V\) of size \(2\times|{\rm cols}|\); write \(r\cdot c\) for the pairings. With \([a,b]=a_1b_2-a_2b_1\):

- \((r_v,d_v)=1\) forces \(r_v\ne0\); put \(\kappa(v)=[r_v]\in\mathbb P^1(\mathbb F_q)\), a set of \(q+1\) colours.
- \(e_{uv}\) satisfies \(r_v\cdot e=0\), so it lies on the line \(r_v^\perp\). Then \(r_u\cdot e=1\) is solvable iff \(r_u\notin\mathrm{span}(r_v)\), and \(e\) is then unique. So the edge constraints say exactly that \(\kappa\) is a proper colouring.
- Similarly \(p_i\) is unique: \(p_i=-J r_{X_i}/[r_B,r_{X_i}]\) with \(J(s_1,s_2)=(-s_2,s_1)\). The probe entry is
\[
(r_T,p_i)=\frac{[r_T,r_{X_i}]}{[r_B,r_{X_i}]}=\begin{cases}0,&\kappa(X_i)=\kappa(T),\\ \rho:=[r_T,r_F]/[r_B,r_F],&\kappa(X_i)=\kappa(F).\end{cases}
\]
Here \(\rho\ne0\), and \(\rho\) does not depend on \(i\) or on the scale of \(r_{X_i}\).

Conversely, every proper colouring yields completions: choose \(r_v\) on the line \(\kappa(v)\), any \(d_v\) with \(r_v\cdot d_v=1\), then the forced \(e\) and \(p\). Rescaling \(r_T\) by \(\mu\in\mathbb F_q^\times\) keeps every observed entry valid and multiplies \(\rho\) by \(\mu\). Hence the set of attainable prefixes \(((r_T,p_i))_{i\le m}\) is exactly
\[
\{(\rho\cdot[x_i\text{ false}])_{i\le m}:\ x\models\phi,\ \rho\in\mathbb F_q^\times\}.
\]

*Lexicographic reading.* Let \(\rho^*\) be the least element of \(\mathbb F_q^\times\) in the given order. If \(0<\rho^*\), the lex-first prefix puts 0 wherever possible, so it reads off the lexicographically maximum satisfying assignment (true \(>\) false). If \(\rho^*<0\), the first false position fixes \(\rho=\rho^*\), and the lex-first prefix reads off the lexicographically minimum satisfying assignment. Both problems are FP\(^{\rm NP}\)-complete (Krentel). Since the ordering case is a fixed property of \((\mathbb F_q,<)\), the reduction knows which one it is solving. To make every instance feasible and supply a completion, use \(\phi'=\bigwedge_j(y\vee C_j)\) in the lexmin case or \(\phi''=\bigwedge_j(\neg y\vee C_j)\) in the lexmax case, with \(y\) placed first. The optimal assignment then reveals satisfiability of \(\phi\) and the optimum for \(\phi\). The always-satisfying assignment (\(y\) set to make every clause true, all \(x_i\) false) gives an explicit colouring and hence an explicit completion. The answer is decoded from the first \(m+1\) entries.

*Padding.* For rank \(r\), append an observed \((r-2)\times(r-2)\) identity block in new rows and columns, with all cross entries observed 0, placed after everything else. The rank adds, so completions correspond and the lexicographic prefix is unchanged. \(\square\)

### Self-audit

- *Rank exactly two.* Since \(\kappa(T)\ne\kappa(F)\) and two edges with distinct head colours give independent columns, every completion has rank exactly 2. Rank \(\le2\) and \(=2\) therefore agree.
- *\(q=2\).* \(\mathbb P^1(\mathbb F_2)\) has three points and \(W=\varnothing\); \(\rho=1\), and the order on \(\mathbb F_2\) decides lexmax versus lexmin. Check: \(\phi=(x_1)\) with order \(0<1\) gives prefix \(0\), i.e. \(x_1\) true. Correct.
- *Hidden constraint on \(r_T\).* \(r_T\) appears only in its private \(d_T\), in edge columns where its scale is absorbed by \(e\), and in the blank probe entries. So rescaling \(r_T\) is free, as claimed.

**Why new.** Earlier work proved symmetric rank three FP\(^{\rm NP}\)-complete and recorded rank two as open. `FourLogspaceResults/Matrices.md` puts rank one in logspace. Repository rank-two files cover decision and counting (`RankTwoCompletion.md`, `RankTwoChromaticSchemes.md`, `CountingRankTwoCompletions.md`). Clone search for "lexicograph" together with "completion" finds rank one only.

**Weakest step.** Krentel's theorem cited from memory; the reduction type (metric) is inherited from it.

---

## D2. Lexicographically first bounded integral rank-two completion (#18 x #9; corollary level)

### Statement

**Theorem D2.** There are fixed integers \(M,B\) such that the following is FP\(^{\rm NP}\)-complete under metric reductions: given a partial integer matrix whose observed entries are 0 and \(M\), output the lexicographically first (usual order on \(\mathbb Z\), row-major) completion of rank \(\le2\) with all entries in \([-B,B]\), or "none". Hardness holds on instances all of whose integral completions lie in \([-B,B]\), and with one completion supplied.

### Proof

Use the first construction of #18's companion count (`CohenLenstraTensorAndCurveCrossovers/CountingRankTwoCompletions.md`, "Integer completions with fixed entry bounds", together with `ClassGroupCurvesAndCompletion.md`, "Exact binary rank-two completion counts", and `RankTwoGeometricUniversality/PROOF.md` §§2–3, all read). For a Boolean circuit with AND/NOT gates, each wire \(x\) carries the unit label \(x^+=x+1\in\{1,2\}\). The anchored chart \(\begin{pmatrix}I_2&B\\A&D\end{pmatrix}\) is scheme-isomorphic over \(\mathbb Z[1/210]\) to the Boolean solution scheme. Each accepted input has exactly one rational completion, every entry has denominator dividing \(J^2\) (\(J=420\)) and absolute value \(\le98\), and scaling by \(M=J^2\) gives integer completions in \([-B,B]\), \(B=98M\), with no other integral completions.

*Copy columns.* For each input wire \(x_i\), the unit-scalar gadget of \(x_i^+\) supplies a row \(P=((x_i^+)^{-1},0)\). Add a fresh column \(C_i=(c_1,c_2)\) with observed \((2,C_i)=0\) (so \(c_2=0\)) and observed pairing \(P\cdot C_i=1\) (so \(c_1=x_i^+\)). This adds no freedom, since the new coordinates are forced, and it keeps the scheme isomorphism. The new entries are \(a_{\cdot1}x_i^+\), whose denominators still divide \(J\) and whose absolute values are \(\le49\), so the bounds survive scaling. Place \(C_1,\dots,C_m\) as columns \(3,\dots,m+2\). Row 1 is the anchor row \(e_1\), so the first blanks in row-major order are \((1,C_i)=Mx_i^+\in\{M,2M\}\).

*Reading.* Completions correspond bijectively to accepted inputs, and the lex-first one minimizes \((x_1,\dots,x_m)\) lexicographically. Take the circuit to check \(\phi'=\bigwedge_j(y\vee C_j)\) with \(y\) first; Krentel's lexmin theorem gives hardness, and \(y=1,x=0\) gives a supplied completion. Membership: prefix search over the finite range \([-B,B]\) with an NP oracle. \(\square\)

**Weakest step.** The bound and denominator bookkeeping are inherited from `CountingRankTwoCompletions.md`; the only new entries (copy columns) were re-checked above.

---

## Near-misses and open edges

1. **Plain bipartite Bell nonlocality for #17** (no filtering). Every contiguous cut is crossed by at most one renewal block, and only one side can read the word, so the heralding is an asymmetric detection loophole. A1 settles the filtered (sequential) version. The unfiltered version stays open.
2. **Hard read-two libraries with neither a canalizing predicate nor an EQ\(_3\) gadget.** This is exactly the constant-free fanout question for Boolean edge CSPs (C1, weakest step).
3. **Exact border strength of \(\det_n\) for composite \(n\).** B1 and B2 give \(\lceil p/(n-p+1)\rceil\) and 3 from below, and \(n-1\) (even \(n\)) from above. B2(b) shows that line-bundle Chern classes cannot close the gap. A K-theoretic Euler class \(\prod_j(1-L^{-d_j})\) on \(PU(n)\) is the natural next obstruction.
4. **Symmetric rank-two lexicographic completion over \(\mathbb F_q\).** Not settled. Symmetric rank-two forms split into several isometry types, which blocks the probe construction of D1.
