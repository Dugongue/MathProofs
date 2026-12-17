# Missing arithmetic witnesses and the threshold for guarded multiplication

Research note, December 2026. These are mathematical arguments subject to review. The separation of P from NP remains open.

## Main results

* For the nonuniform relational theory of [1, §4.7.3], guarded multiplication has an exact threshold. Either polynomial padding supplies full multiplication, or complementary existential definitions of parity are impossible in the theory. This proves the subpolynomial case proposed in Remark 4.26(i) for the length guard specified below. Monotonicity is unnecessary.
* In the second case a single input in an elementary extension defeats every sound existential parity certificate in its generated substructure. We give a quantitative bound for simultaneous lists.
* For full polynomial time, the corresponding target can be one bounded quadratic formula. Its failure of upward preservation is equivalent to separation. It can be required to occur simultaneously across representations and repeatedly along a chain with cofinal solution extensions.

## 1. A threshold that allows irregular guards

Write $|x|$ for binary length, with $|0|=0$. Use the language of [1, Theorem 4.24] with all nonuniform polynomial-output constant-depth polynomial-size Boolean circuit functions (FAC⁰), order and the relation $M(x,y,u)$ meaning $xy=u$. Let $T_M$ consist of all true universal sentences in this language. Products in existential equations are represented by graph atoms and auxiliary variables. Use the MRDP scheme of [1, §4.7.3] for bounded arithmetic formulas.

Fix any standard function $h$ from natural numbers to natural numbers. The guard $G(y,z)$ says $|y|\le h(|z|)$. Its characteristic function belongs to FAC⁰ by nonuniform lookup of the two lengths. We use this function, or a guard provably equivalent to it. An arbitrary formula merely agreeing in the standard model need not work. Let $T_h$ add the universal closure of

$$G(y,z)\to\exists u\ M(x,y,u).$$

**Threshold theorem.** Put $H(N)=\max_{0\le m\le N}h(m)$. Consider the condition

$$\exists k\ge 1\quad H(n^k)\ge n\quad\text{for all sufficiently large }n.\tag{1}$$

If (1) holds, $T_h$ proves full multiplication totality and is equivalent to adding full totality to $T_M$. Thus the upper case has the MRDP criterion of [1, Proposition 4.25(2)]. Otherwise $T_h$ cannot prove existential definitions with quantifier-free matrices for both a formula defining odd Hamming weight in the standard model and its negation. In particular it cannot prove MRDP, using the bounded parity predicate of [1, Theorem 4.24].

**Upper case.** For each length $n$ hardwire a length $m\le n^k$ attaining the bound and output a canonical number of length $m$. Finitely many exceptional lengths can use a constant sufficiently large choice because $h$ is unbounded. This defines one FAC⁰ function $z(y)$ by length lookup. The universal guard assertion for it belongs to $T_M$. The converse follows immediately from full totality.

**Slow subsequence.** If (1) fails, choose strictly increasing $b_j\ge 2$ with $H(b_j^{j^2})<b_j$. At $n_j=b_j^j$ we have

$$H(n_j^j)<n_j^{1/j}.\tag{2}$$

Consequently every fixed polynomial length overhead sees only subpolynomial short factors along the same subsequence. This includes all $h(m)=m^{o(1)}$ for positive large $m$. For an irregular example take $h(m)=m$ on a sequence $m_{i+1}=m_i^{i+2}$ starting at $m_1=2$, and zero elsewhere. At $n=m_i+1$ each fixed padding power eventually misses the next spike, so (1) fails.

Expand by $f(x,y,z)=xy$ on the guard and zero elsewhere. Take all true universal sentences in this expansion. This theory implies $T_h$ since the guard implies $M(x,y,f(x,y,z))$. All terms have polynomial output length. Along (2), each fixed term on inputs of length at most $n=n_j$ has constant-depth circuits of size $\exp(n^{o(1)})$.

Here are details of the only additional gate. On polynomial-length inputs let $s=\max(1,H(n^C))$ for a fixed sufficiently large $C$. Gate the answer by the length guard and use the bottom $s$ bits of the short factor. Sum the resulting $s$ shifted rows in radix $B=2^{\lceil\log_2(s+1)\rceil}$. In column $i$, write the raw digit sum as $Bq_i+r_i$. Tabulate this on $s\log_2 B$ bits. With incoming carry $c_i$, we have $c_0=0$, $c_i\le s-1$ by induction, and

$$c_{i+1}=q_i+e_i,\qquad e_i=[r_i+q_{i-1}+e_{i-1}\ge B],$$

where $q_{-1}=e_{-1}=0$. A sum $r_i+q_{i-1}$ at least $B$ generates a bit, equality to $B-1$ propagates it, and smaller values kill it. An OR over generators followed by uninterrupted propagation computes each bit in constant depth. Tabulate the output digit $(r_i+c_i)\bmod B$ and allow enough high zero columns. The size is polynomial in $n$ times $\exp(O(s\log(s+1)))$. Equation (2) gives the claimed bound even after fixed compositions. Variable operand lengths can be handled by parallel length cases.

## 2. Quantitative obstruction

Let $n$ be the number of free input bits, adjoining a leading one if needed. Suppose that on an infinite sequence of lengths, parity is a Boolean function of at most $n^\alpha$ tests for some fixed $0\le\alpha<1$. Each test is either a Boolean output or an equation $UV=W$ on unsigned binary words. All input bits to the tests come from a common constant-depth AND/OR/NOT circuit of size $\exp(n^{o(1)})$ with polynomial word lengths. The final Boolean function is unrestricted. Such a family is impossible.

**Proof.** Move negations to literals and layer the circuits to constant depth $d\ge1$. Choose $\epsilon>0$ with $\epsilon(d+1/2)<1-\alpha$. Set $p=n^{-\epsilon}$ and $w=\lceil n^{\epsilon/2}\rceil$. Apply $d$ independent rounds of restrictions, each leaving live bits free with probability $p$ and assigning fair independent bits otherwise.

At the first level gates are width-one CNFs or DNFs. After each round, express each resulting depth-at-most-$w$ decision tree as a width-$w$ CNF or DNF with outer connective matching its parent, then flatten. Conditional on success so far each original next gate is one width-at-most-$w$ formula. By the switching lemma [2], the union bound for failure is at most

$$dS(5pw)^w=o(1),$$

where $S$ counts gates after layering. The bound is independent of the size of the rewritten formulas. The unconditional number of live bits is binomial with mean $np^d$, so some successful restriction retains at least $np^d/2$ bits. Fix paths for the Boolean tests sequentially, costing at most $n^\alpha w$ more bits. There remain $m\ge np^d/2-n^\alpha w$ bits.

Each word is now a weighted sum of decision trees, hence a rational polynomial of degree at most $w$ by expanding accepting paths. The $r$ product residuals have degree at most $2w$. Choose an inclusion-minimal attained set of vanishing residuals. The product of the residuals outside that set is nonzero somewhere and supported only on that zero pattern, hence on one parity. Its degree is at most $2rw$. On the Boolean cube a nonzero function supported on one parity has degree at least $m/2$, since multiplication by the full parity character fixes it up to sign and exchanges complementary Fourier coefficients [1, Lemmas 4.22–4.23]. This contradicts $2rw=o(m)$.


**Completing the threshold proof.** Suppose the expanded universal theory proved $P(x)\leftrightarrow\exists u\,A(x,u)$ and $\neg P(x)\leftrightarrow\exists v\,B(x,v)$, with $P$ defining parity and $A,B$ open. It proves totality of the disjunction. Herbrand’s theorem gives finitely many tuples of terms whose corresponding disjunction is universally valid in the theory. In the standard model the disjunction of just the $A$ instances then decides parity. Apply Section 2 with a constant number of tests on $n_j-1$ free bits and a leading one. This proves the lower case. A single arbitrary equivalence would not justify that totality step.

**Full multiplication really fails below (1).** If the expanded universal theory proved totality, Herbrand would give finitely many candidate terms for each product. To decide parity on an input with $n$ bits $x_i$, choose $L=\lceil\log_2(n+1)\rceil$ and form the FAC⁰ words

$$U=\sum_{i<n}x_i2^{iL},\qquad V=\sum_{i<n}2^{iL}.$$

Here $n$ is the canonical input length, so length lookup suffices. The low bit of block $n-1$ of $UV$ is parity because every coefficient is at most $n<2^L$. OR over the candidates, requiring both the correct product graph atom and the indicated bit. For canonical inputs with a leading one this contradicts Section 2 along (2). Thus (1) is necessary and sufficient for provable full totality.

**A common input for all sound tests.** Let $N$ be the standard expanded structure. Call an open formula $A(x,u)$ sound if every standard success implies odd Hamming weight. There is an elementary extension $N^*$ with an element $a$ of odd weight (in the sense of a fixed defining formula) such that the term hull $D$ generated by $a$ contains no successful tuple for any standard sound $A$.

Indeed, for any finite collection of sound formulas instantiated by terms, their disjunction has no false positives. At every sufficiently large length in (2) it must miss some positive input by Section 2. Add the inequations or negated tests for all term tuples, the parity condition and arbitrarily large standard length bounds to the elementary diagram. Compactness gives the claim, since open tests are absolute between a substructure and its extension. This argument permits the full nonuniform language, even if uncountable. For any existential representation exact in the standard model, the witness exists upstairs by elementarity. No assertion about the truth of an arbitrary quantified parity definition inside $D$ is needed.

The hull is cofinal in the hull obtained by adjoining a polynomial-bit-length witness. Each term on the enlarged generators has a polynomial length bound, and FAC⁰ contains a function of the old generator producing a larger power of two. These standard inequalities transfer. The result also applies to any language admitting an FAC⁰ reduction from parity, by substituting the reduction in every sound test.

## 3. The target at full polynomial time

Use the standard structure with a symbol for each uniform polynomial-time function on binary naturals, including multiplication. Denote its true universal theory by $T_{FP}$. The distinction from a recursively axiomatized bounded arithmetic is essential. By [1, Theorem 4.19], provability of MRDP here is equivalent to actual P = NP.

Take $a=(\beta,\nu)$ and

$$R(a,x,z)\equiv x,z\le\nu\ \land\ x^2+\beta z=\nu,\qquad K(a)\equiv\exists x,z\ R(a,x,z).$$

We use the NP-completeness statement of [1, Theorem 3.23(2)]. The bounds lose no positive inputs, including when $\beta=0$, since then one can take $z=0$. The following are equivalent.

1. P differs from NP.
2. There is no polynomial equation whose existential closure in the auxiliary variables is provably equivalent in $T_{FP}$ to the single bounded formula $\neg K$.
3. In some elementary extension of the standard FP structure a positive pair $a$ has no solution in its FP term hull.
4. In such an extension the same positive pair can simultaneously defeat every standard polynomial-time verifier sound for $K$, on every tuple from its hull.

**Proof.** For (1) to (4), fix finitely many verifier and term combinations. Their disjunction is polynomial time and sound. If it missed only finitely many positives, hardwiring those would decide $K$. Compactness as above supplies the common pair. This includes all honest Diophantine representations, with signed coordinates encoded by naturals, regardless of any translation between their witnesses. For bounded representations include the length check in the verifier. The implication (4) to (3) uses $R$ itself.

For (3) to (2), the hull satisfies $T_{FP}$ and believes $\neg K(a)$. A witness for the proposed existential equation would persist in the larger model, contradicting $K(a)$. For (2) to (1), equality would give MRDP by [1, Theorem 4.19]. Alternatively the reverse of (3) under equality follows by polynomial-time prefix search for the bounded relation and transfer of the true universal implication from any solution to success of that selector.

The cofinality observation above applies to the extension by one solution. An initial segment could never work because all solutions under consideration are bounded by $\nu$. The required extension must fill a gap below an old element.

### A stronger simultaneous form

Assume separation. There is a sequence of pairs $a_i$ and solutions $b_i$ indexed by the rationals in one elementary extension, such that

$$D_i=\operatorname{Hull}_{FP}(a_i,(a_j,b_j)_{j<i})\subsetneq E_i=\operatorname{Hull}_{FP}(D_i,b_i)\subseteq D_k\quad(i<k).$$

Every sound verifier for $K$ misses $a_i$ throughout $D_i$, and $D_i$ is cofinal in $E_i$. The pairs $(a_i,b_i)$ can be order-indiscernible, meaning increasing tuples of equal finite length have the same parameter-free type.

For finite constraints first build an arbitrarily long standard sequence. At each step substitute every possible increasing selection of earlier pairs into the finitely many term patterns for the current input. This produces finitely many FP tests with fixed constants. Choose a missed positive input of arbitrarily large length and any bounded solution. Apply finite Ramsey successively by arity to the truth vectors for the finitely many indiscernibility formulas. All earlier-parameter avoidance conditions survive taking a subsequence. Compactness finishes the construction. Even a single gap gives back separation, so the strengthening costs no extra hypothesis.

## 4. Where a separation proof would have to advance

The weak theorem provides the required kind of missing witnesses unconditionally, but parity itself has an FP decision function. In the FP language that function gives a sound test with a dummy certificate that covers every positive parity input. The same failure occurs for any attempt that confines a hard input to an easily recognized positive subset of $K$.

More precisely, the common pair in (4) must avoid every standard P subset of $K$, since membership in such a subset is a sound verifier. Conversely the success set of any verifier on any fixed term tuple is such a subset. Thus to construct the pair it suffices and is necessary to show that no finite union of these subsets covers $K$. This is the unresolved uniform lower bound. The algebraic zero-pattern argument alone cannot do it once arbitrary FP bits are allowed.

A concrete intermediate experiment is to replace FAC⁰ in Section 1 by a specified larger class and prove a restriction bound on the bits actually fed to multiplication checks. Section 2 only needs a restriction leaving $m$ live bits with the Boolean tests fixed and the sum of the residual degrees below $m/2$. A class containing parity cannot meet that requirement for unrestricted parity tests. Any extension to FP therefore needs a new hard predicate and a reason that its complexity survives the restriction. No such FP bound is claimed here.

## References

1. [NP = D with polynomial witnesses, arXiv:2612.01309v1](https://arxiv.org/abs/2612.01309v1), especially Theorems 3.23, 4.19, 4.24, Proposition 4.25 and Remark 4.26. The threshold argument develops the switching-lemma suggestion there.
2. [Cornell CS 6810, lectures 13–15, Theorem 1.5](https://courses.cs.cornell.edu/cs6810/2023fa/lec13-15.pdf), Håstad’s switching lemma.
