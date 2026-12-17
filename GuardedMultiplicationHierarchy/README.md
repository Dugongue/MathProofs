# Guarded multiplication beyond the full-totality threshold

Research note, December 2026. We revisit Remark 4.26(i) of [1] in its **nonuniform, one-sorted relational setting**. We give an independent proof using real probabilistic polynomials, classify implications between arbitrary one-sided length guards, and obtain a lower bound for adaptive product-equality tests. We also compare length and sparsity guards. These are written proofs for review. Priority and formal verification are open.

## 1. Main result

Use natural numbers with binary length $|0|=0$. The base language contains order, all nonuniform polynomial-output $\mathrm{FAC}^0$ functions, and the ternary relation $M(x,y,u)$ interpreted by $xy=u$. Let $T_M$ consist of all true universal sentences. For a standard function $h\colon\mathbb N\to\mathbb N$ write

$$T_h=T_M+\mathrm{Tot}_h,\qquad \mathrm{Tot}_h=\forall x,y,z\ (G_h(y,z)\to\exists u\ M(x,y,u)),$$

where $G_h$ is the named bit for $|y|\le h(|z|)$. It is available by hardwiring the length comparison table. No computability or monotonicity of $h$ is needed. This convention matters. A different formula with the same standard extension need not be provably equivalent here.

Define the capped envelope and logarithmic baseline by

$$H(n)=\min\{n,\max_{m\le n}h(m)\},\qquad L(n)=\lceil\log_2(n+2)\rceil.$$

Use $G(n)$ for the capped envelope of a second guard $g$.

**Theorem 1 (relative implication).** For arbitrary $h,g$,

$$T_h\vdash\mathrm{Tot}_g\quad\Longleftrightarrow\quad \exists k,d\ge1\ \forall n\gg 1\quad G(n)\le\big(L(n)+H((n+2)^k)\big)^d.\tag{1}$$

The quantifier over $n$ means all sufficiently large integers. Here $k,d$ are standard integers. Thus the comparison permits polynomial padding of the parameter, a logarithmic baseline, and a fixed power of the resulting short length. For example, a fixed power of a nondecreasing subpolynomial guard has the same strength as the guard. Section 5 gives a continuum of distinct strengths below the threshold.

**Normalization.** $T_h$ and $T_H$ have the same consequences. To use $\mathrm{Tot}_h$ on an $H$-guarded input at parameter length $n$, select a canonical string of a length $m\le n$ attaining the truncated maximum. In the reverse direction use parameter length $\max(|z|,|y|)$. The two required implications between guards are true universal sentences. All selections are nonuniform length lookups with polynomial output. The same argument applies to $g$. Consequently we may use the normalized guards in both proofs.

## 2. Upper bound by parallel addition in a single long product

We give the details because a circuit using polynomially many separate existential product witnesses would not by itself justify a fixed first-order proof.

**Basic addition fact.** Polynomially long binary words in a list of at most $(\log(n+2))^{O(1)}$ rows can be added in nonuniform constant depth and polynomial size in the total input bound, taken at least $n$. Here is a direct implementation. For large $n$ group the rows in batches of $b=\lfloor\log_2(n+2)\rfloor$ and count each column in each batch by a truth table on $b$ bits. Write $l=\lceil\log_2(b+1)\rceil$. Rewire bit $j$ of each count at column $i$ to column $i+j$ of a new row indexed by $j$ within that batch. The number of rows changes from $R$ to $\lceil R/b\rceil l$. While $R>b$ this decreases it by a factor at least $b/(2l)\ge\sqrt b$ eventually. A constant number of rounds leaves at most $b$ rows. One more round leaves at most $l$ rows.

To finish without using iteration of unbounded depth, for $s$ remaining rows use radix $B=2^{\lceil\log_2(s+1)\rceil}$. Tabulate each raw digit sum $Bq_i+r_i$ on $s\log_2 B=O(\log n)$ bits. The incoming carry satisfies $c_0=0$ and $c_i\le s-1$. Hence

$$c_{i+1}=q_i+e_i,\qquad e_i=[r_i+q_{i-1}+e_{i-1}\ge B],\qquad q_{-1}=e_{-1}=0.$$

The bit is generated at a sum $r_i+q_{i-1}\ge B$, propagated at equality to $B-1$, and killed otherwise. An OR over generators with every intervening position propagating computes each bit. Output $(r_i+c_i)\bmod B$ with high zero columns as needed. All word widths here and below include enough leading zeros for exact sums. The same final step for arbitrary $s$ costs polynomial size in the word bound times $\exp(O(s\log(s+1)))$ at constant depth. Finitely many small values of $n$ admit ordinary fixed-row addition even when the long operand is arbitrarily long.

**Packed batch.** To count a polynomial number of vectors of $b$ bits, use blocks of $2b$ base-$2^l$ digits. Put one vector in the low $b$ digits of each block, one bit per digit. Multiply the whole word by

$$D_b=\sum_{i=0}^{b-1}2^{il}.$$

The multiplier has length at most $bl$. Convolution coefficients are at most $b<2^l$ and the last possible offset is $2b-2$. Thus there is no carry or interference, and digit $b-1$ in each block gives the desired count. This uses **one** guarded product for the entire layer. It combines the packing of [1, Proposition 4.25] with the small-fan-in compression idea related to [2].

**Proof of sufficiency in (1).** Set $n=|z|$ and $t=H((n+2)^k)$. For the target guard, arrange the long operand shifted by each of the $G(n)$ possible bit positions of the short factor, zeroing inactive rows. When $t\le L(n)^2$, (1) permits only polylogarithmically many rows. Apply the basic fact.

Otherwise take $b=\lfloor\sqrt t\rfloor$. For all sufficiently large $n$, $bl\le t$. The parameter of length $(n+2)^k$ licenses the packed product under $\mathrm{Tot}_H$. Pack every batch and every column in that one product per round. Initially $R\le(2t)^d=b^{O(d)}$, so the decrease established above leaves at most $b$ rows in a bounded number of rounds. One further batch leaves $l=O(\log(n+2))$ rows, handled by the basic fact. This works with no restriction on the relative length of the long operand. The words have polynomial length in the full input, and the number of rounds is independent of it.

To see the proof inside the theory, pad the computation to that fixed number of rounds, using a zero short factor on inactive rounds. Each new pair of operands and each guard parameter is an $\mathrm{FAC}^0$ function of the original data and previous product witnesses. The implications from the target guard and preceding graph atoms to the next guard, and from all these atoms to correctness of the final extracted word, are true universal sentences. Apply totality successively. For exceptional small $n$, the normalized target allows a fixed number of rows. This completes the upper bound.

## 3. A parity lower bound with fresh adaptive tests

At each node of a binary decision tree on $m$ bits, a depth-at-most-$a$ AND/OR/NOT circuit of size at most $S\ge2$ produces Boolean outputs. Count output bits and wires in the bound. Test a polynomial of degree at most $b\ge1$ in these outputs for equality to zero. The coefficients may be arbitrary reals. In particular, a check $UV=W$ on three binary words has degree at most two, since the values of the words are linear in their bits. Each branch may choose a completely different circuit and polynomial. The depth of the decision tree is at most $r\ge1$. No bound on the total number of distinct circuits in the tree is imposed.

**Theorem 2 (adaptive average-case lower bound).** For $0<\eta<1/2$, the advantage over one half in predicting parity on a uniform input is at most

$$\eta+O\left(\frac{br}{\sqrt m} \left[C\log(2S)\log(2Sr/\eta)\right]^a\right).\tag{2}$$

Here $C$ is an absolute constant. The conclusion holds for randomized trees with independent coins. In particular for constant $a,b$, $S=\exp(m^{o(1)})$ and $r\le m^{1/2-\epsilon}$ with fixed $0<\epsilon<1/2$, the advantage tends to zero. This is an average-case statement. It complements the near-linear exact bound for a common bank in Section 6.

**Step 1. Pointwise probabilistic approximation.** We include a standard elementary version of the real probabilistic polynomial method [3]. For an OR of fan-in $k$ sample independent masks at inclusion probabilities $2^{-j}$ for $0\le j\le\lceil\log_2 k\rceil$. Use $O(\log(2Sr/\eta))$ masks per scale. If the input weight is $h>0$, the scale $j=\lceil\log_2 h\rceil$ selects exactly one true bit with probability bounded below by an absolute constant. For a mask $A$ let $s_A$ be its selected sum. The polynomial $1-\prod_A(1-s_A)$ is zero at weight zero and equals one whenever a mask isolates a true bit. Complement inputs and output for AND. A NOT gate uses $1-x$. Gate composition and a union bound on the true Boolean inputs of the gates give simultaneous correct outputs on each fixed input with failure at most $\eta/r$. The degree is at most

$$D=\left[C\log(2S)\log(2Sr/\eta)\right]^a.$$

Sample these polynomials independently for all nodes. For each fixed input only the original path matters, since agreement there reproduces it. A union bound over that path costs $\eta$, irrespective of the number of possible histories. Each sampled tree now queries real polynomials of degree at most $bD$.

**Step 2. From zero tests to a single sign polynomial.** Order the leaves in depth-first order with the nonzero branch first. For each leaf $j$, let $Q_j$ be the product of the tests along its path on which the nonzero branch was taken. On any input the first nonvanishing $Q_j$ belongs to its actual leaf. Every earlier leaf diverged by taking a nonzero branch at a test that vanished. If $s_j\in\{-1,1\}$ is its prediction, then

$$P=\sum_j s_j\delta^j Q_j^2$$

has the correct strict sign for all sufficiently small positive $\delta$, simultaneously on the finite cube. Its degree is at most $2rbD$. The coefficient sizes are irrelevant to this degree argument.

**Step 3. Parity agreement.** Use the dimension argument for voting polynomials [4]. If a strict sign polynomial of degree $d<m$ errs on fewer than $\sum_{i=0}^k\binom mi$ points for $k=\lfloor(m-d-1)/2\rfloor$, there is a nonzero multilinear polynomial $H$ of degree at most $k$ vanishing at every error. Then $PH^2$ has degree below $m$ but has strictly positive inner product with the parity sign, impossible by Fourier orthogonality. The central binomial bound gives advantage $O((d+1)/\sqrt m)$. For $d\ge m$ the claimed estimate is trivial. Average over the sampled polynomials, account for $\eta$, and fix then average the original random coins. This proves (2).

**Sharp exponent for the general test model.** With arbitrary linear zero tests, asking whether the Hamming weight equals each weight in a central interval of width $O(\sqrt m)$ predicts parity with constant advantage by guessing fairly outside. This follows from the variance $m/4$. This upper example uses the general linear tests. It does not establish sharpness for product graph tests alone.

## 4. Lower half of the relative theorem

Suppose (1) fails. Choose strictly increasing parameter lengths $n_j$ with

$$s_j=G(n_j)>\left(L(n_j)+H((n_j+2)^j)\right)^j.$$

Write $n=n_j$, $s=s_j$, $m=\lfloor s/(2\lceil\log_2(s+1)\rceil)\rfloor$. Then $m\to\infty$, $s=m^{1+o(1)}$, and both $\log(n+2)$ and $H((n+2)^c)$ are $m^{o(1)}$ in the sense of upper bounds for each fixed $c$. Here $m$ may be much smaller than $n$. Counting the ambient circuit size is essential.

**Universal expansion.** Add the function $f(x,y,z)$ equal to $xy$ on the normalized $H$ guard and zero elsewhere. Let $U_H$ be all true universal sentences in this expanded language. It implies $T_H$ by the graph axiom. If $T_h$ proved the target totality, then $U_H$ would prove $\mathrm{Tot}_G$. By Herbrand's theorem for a universal theory there would be a fixed finite list of terms $t_i(x,y,z)$ such that on every standard guarded input at least one $M(x,y,t_i)$ holds. Equivalently, failure of such finite coverage would give by compactness a tuple where all terms fail, and its generated substructure would contradict the universal theory's consequence.

**Term size on the chosen scales.** For inputs of length at most $n$, all intermediate lengths of the finite list are bounded by $(n+2)^c$ for some fixed $c$, by polynomial growth. For a guarded multiplication gate, mask by the guard and sum at most $\max(1,H((n+2)^c))$ shifted rows by the final radix construction in Section 2. At these scales the gate has constant depth and size $\exp(m^{o(1)})$. The same bound includes the polynomial-in-$n$ cost of ordinary gates, all output bits and parallel cases for variable argument lengths. It survives any fixed composition. No uniform circuit construction is assumed.

**Parity extraction.** Fix $|z|=n$ and $l=\lceil\log_2(m+1)\rceil$. For input bits $a_0,\ldots,a_{m-1}$ use

$$x=\sum_{i<m}a_i2^{il},\qquad y=\sum_{i<m}2^{il}.$$

Both fit in $s$ bits, so $G$ permits the product. Its digit $m-1$ in base $2^l$ is the Hamming weight since $m<2^l$. Test the finitely many candidate graph atoms and read the low bit of that digit from a verified candidate. This gives exact parity with a constant number of Theorem 2 queries, impossible. This proves (1).

**Quantitative version.** On this packed input distribution, any list of $m^{1/2-\epsilon}$ proposed product words with individual constant-depth size $\exp(m^{o(1)})$ succeeds with probability $o(1)$, with the exponent and circuit bounds uniform across candidates. Checking each and guessing fairly on total failure gives advantage half the coverage. The argument allows proposals chosen from previous replies and randomized proposals. It applies to the specified preprocessing model, not to unconstrained circuits.

## 5. Consequences for arithmetic theories

### Full totality and the original remark

Full multiplication corresponds to $g(n)=n$ since one can choose the parameter as the second operand. Theorem 1 gives exactly

$$T_h\vdash\forall x,y\,\exists u\,M(x,y,u) \quad\Longleftrightarrow\quad \exists k\ \forall n\gg 1\quad H((n+2)^k)\ge n.\tag{3}$$

Indeed if $n\le(L(n)+H((n+2)^k))^d$, then eventually $H((n+2)^k)\ge n^{1/d}/2$. Substituting $(2n)^d$ and increasing the padding exponent gives (3). The capped and uncapped maxima give identical tests in (3). In the upper case the theory is equivalent to adding full totality, so the conditional MRDP characterization in [1, Proposition 4.25(2)] applies. Full totality alone is not claimed to imply MRDP.

If (3) fails, use Section 4 with $G(n)=n$. On its scales $\log(n+2)$ and $H((n+2)^c)$ are bounded above by $n^{o(1)}$. Suppose a formula defining odd Hamming weight and its negation both had provable existential definitions with quantifier-free matrices $A,B$ in $T_h$. Then $U_H$ proves totality of their disjunction. A fixed Herbrand list for that disjunction makes the OR of the instantiated $A$ tests decide parity in the standard structure. Each atom is either a product graph test or a Boolean comparison of terms. Section 3 rules this out, using a leading one and $n-1$ free bits if exact input length is desired. A single arbitrary definition would not justify the totality step.

For clarity a bounded arithmetic formula for odd Hamming weight can be given in the pure arithmetic language. Exclude $x=0$. A positive $d$ is a power of two iff it has no odd divisor greater than one, with divisor and quotient bounded by $d$. At such a position write $B(a,d)$ for the existence of $q,r\le a$ with $a=2dq+r$ and $d\le r<2d$. Choose a power $t\le x<2t$ and $w\le 2x$ encoding running parities. Require $B(w,1)\leftrightarrow B(x,1)$ and for all powers $d$ with $2d\le t$ require $B(w,2d)$ to equal the XOR of $B(w,d)$ and $B(x,2d)$. Require $B(w,t)$. The running word can be chosen below $2t$. These are bounded formulas. Use the compositional product-graph translation of [1, §4.7.3], so the negation gives the negated translated formula.

MRDP in that convention would supply both existential definitions. Therefore failure of (3) gives **unconditional MRDP nonprovability**. This proves the proposed case $h(n)=n^{o(1)}$ of Remark 4.26(i) with the stated guard convention. Even the theory adjoining all standard subpolynomial guards together fails MRDP. Each proof uses finitely many, and their pointwise maximum is still subpolynomial and implies each of them.

### Many degrees below full totality

For $0<\alpha<1$ take $h_\alpha(n)=\lfloor2^{(\log_2(n+2))^\alpha}\rfloor$. These guards form a strictly increasing continuum of theories. For $\alpha<\beta$ every fixed polynomial padding and fixed power of the smaller guard has logarithm $O((\log n)^\alpha)$, insufficient for $h_\beta$. All are subpolynomial.

There is also an order embedding of subsets of the naturals modulo finite differences, ordered by almost inclusion, into the subpolynomial guard degrees. Start with $m_1=16$, $m_{i+1}=m_i^{(i+2)^2}$, and for $A\subseteq\{1,2,\ldots\}$ put

$$h_A(m_i)=\lfloor2^{\sqrt{\log_2 m_i}}\rfloor\quad(i\in A),\qquad h_A(n)=0\text{ otherwise}.$$

If $A\setminus B$ is finite, the finitely many exceptional values are absorbed by the logarithmic baseline, so $T_{h_B}\vdash\mathrm{Tot}_{h_A}$. Otherwise take $n=m_i$ for arbitrarily large $i\in A\setminus B$. Any fixed polynomial padding misses $m_{i+1}$. The logarithm of the right-hand side of (1) is at most a constant times $\log\log n+\sqrt{\log_2 m_{i-1}}=o(\sqrt{\log_2 n})$. Hence implication fails. Distinct infinite binary sequences give almost disjoint sets by coding all their finite prefixes as integers. This yields an uncountable antichain. This cardinality statement uses the full nonuniform language.

### Length versus sparsity

Replace the length guard by an existential certificate covering the one-bit positions of $y$ with at most $h(|z|)$ indices. A concrete open predicate $\mathrm{Cover}(y,z,q)$ checks a sentinel and exactly $\min(|y|,h(|z|))$ fixed-width slots. Each slot names a position or is blank. Check by parallel equality and OR gates that every set bit has a matching slot. Duplicates are permitted. The empty list handles zero. The predicate is in nonuniform $\mathrm{AC}^0$. Let sparse totality assert that such coverage implies existence of $xy$.

**Corollary 2.** This sparse totality axiom and $\mathrm{Tot}_h$ imply each other over $T_M$. The forward implication uses the canonical list of all positions when the length guard holds. In reverse take $n=\max(|y|,|z|)$. There are at most $H(n)$ slots. Use one shifted copy of $x$ per slot naming a set bit, keeping only the earliest copy of any repeated index. All wiring uses $\mathrm{FAC}^0$ comparisons and selection. Apply the upper proof with $G=H$ to these rows, padding by zeros as needed. The proof uses the list as an input parameter and the open cover predicate as a hypothesis. It never has to find the list. This extends the entire comparison theorem to a guard allowing arbitrarily long sparse operands.

### Arbitrary joint length masks

Let a named guard accept any prescribed triples $(|x|,|y|,|z|)$ in a set $E$. Put $J(N)=\max(\{\min(i,j):(i,j,k)\in E,\ i,j,k\le N\}\cup\{0\})$. The full-totality criterion (3) holds with $J$ in place of $H$. For sufficiency choose an allowed triple of polynomially bounded lengths with $i,j\ge2n+1$ for operands of at most $n$ bits. Pad them to $2^{i-1}+x$ and $2^{j-1}+y$. The low $2n$ bits of the product give $xy$. The parameters, padding, and truncation are nonuniform $\mathrm{FAC}^0$ operations. For necessity, failure gives the same slow scales by the rescaling in (3), since $J$ is nondecreasing. Either orientation of the guarded product has a short factor on those scales, and the proof of MRDP nonprovability and failure of totality applies. We do not assert the relative comparison (1) for arbitrary joint masks, since batching uses the unrestricted long operand.

## 6. Audit of the original switching proof

**Theorem 3.** Fix $\alpha<1$ and a constant degree bound. On $n$ input bits, suppose a common bank of constant-depth AND/OR/NOT circuits has total size $\exp(n^{o(1)})$. At each node allow an arbitrary polynomial zero test of the bounded degree in the bank outputs. An adaptive tree of depth at most $n^\alpha$ cannot compute parity exactly for sufficiently large $n$. The polynomial at a node may depend on the path without any bound on the number of polynomials.

To verify the switching step, layer the bank to fixed depth $a\ge1$ with negations on literals. Put $p=n^{-\gamma}$ and $w=\lceil n^{\gamma/2}\rceil$, where $\gamma>0$ and $\gamma(a+1/2)<1-\alpha$. Apply $a$ successive random restrictions, independently leaving each still live bit free with probability $p$ and otherwise setting a fair bit. The first level consists of width-one DNFs or CNFs. Once a gate has a decision tree of depth at most $w$, rewrite it as a width-$w$ DNF or CNF matching the parent's outer connective and flatten. Conditional on previous success, the next original gate is one width-at-most-$w$ formula. The switching lemma [6] bounds the probability of any failure by $aS(5pw)^w=o(1)$ for bank size $S$ after layering. No union bound over the size of the rewritten formulas is used. Unconditionally the live count is binomial with mean $np^a$. Thus some successful restriction keeps $m\ge np^a/2$ variables.

Every bank output has degree at most $w$ by expanding decision-tree paths. If test degree was at most $b$, each resulting polynomial has degree at most $bw$. Start at the root with $Q=1$, maintaining that its nonempty support lies inside the current node. For a test $E$, if $QE$ is nonzero somewhere on the cube take the nonzero branch and replace $Q$ by $QE$. Otherwise take the zero branch and keep $Q$. At a correct leaf $Q$ is supported on one parity. Then $Q^2$ has nonzero correlation with parity, implying $2\deg Q\ge m$. Yet $\deg Q\le n^\alpha bw=o(m)$. This proves the claim and extends the nonadaptive common-bank argument of the earlier note.

The quantifiers are important. Section 3 allows fresh preprocessing at every adaptive node. Here the preprocessing outputs must come from a bank of the specified total size. Standard Boolean combinations of a sublinear power of product checks are covered. We make no claim about arbitrary polynomially many product checks in the sense of [1, Remark 4.26(iv)].

## 7. Literature comparison and scope

* **Already in the source.** Theorem 4.24, Proposition 4.25 and Remark 4.26 of [1] give the relational obstruction, the polylogarithmic and fixed-power cases, and the proposed subpolynomial extension via switching. The direction of that extension and the proposed method belong to [1]. The earlier threshold note supplied the irregular full-totality criterion. Here (1) compares every pair of length guards.
* **Existing circuit techniques.** Allender and Koucký [2] already establish downward self-reducibility of majority. The packed product in [1] implements parallel counts. Probabilistic approximation of shallow circuits and the dimension bound for parity have substantial precedents [3,4]. The specific use here is to combine boundedly many packed rounds with an obstruction on rescaled lengths, and to allow a fresh shallow circuit at each adaptive zero test. Kumar [7] studies a different intermediate model with gates constrained on high-weight inputs.
* **Other arithmetic theories.** Pollett [5] proves MRDP nonprovability for a different weak system. Jeřábek [8] proves totality of iterated multiplication in two-sorted threshold arithmetic. Neither comparison by itself transfers a theorem to this true universal relational theory. We do not settle the uniform version, the corresponding two-sorted question, MRDP for bounded induction, or P versus NP.

Targeted searches for the source title and remark, relational multiplication totality, bounded arithmetic and MRDP, small-fan-in majority, and adaptive parity tests did not locate an earlier statement of (1) or the precise adaptive estimate in Section 3. This is a limited literature check. It does not establish originality. The strongest candidate for a distinct contribution is the relative implication theorem and its consequences for the order of subpolynomial guards.

## Finite verification

Run [guard_checks.py](guard_checks.py) with Python 3.11 or later and assertions enabled. It checks every single-column bit pattern for batch sizes 2 through 9, 140 seeded three-round word batches, the carry recurrence, low-bit extraction for all operand pairs of widths 1 through 6 with sampled padding, and 80 depth-four test trees on all 32 five-bit inputs. The tree tests compare the first surviving leaf and the sign polynomial with direct traversal. These checks address finite arithmetic and decision-tree identities. They do not verify the asymptotic or first-order arguments.

## References

1. [NP = D with polynomial witnesses, arXiv:2612.01309v1](https://arxiv.org/abs/2612.01309v1), §4.7.3, especially Remark 4.26(i).
2. E. Allender and M. Koucký, [Amplifying lower bounds by means of self-reducibility](https://iuuk.mff.cuni.cz/~koucky/papers/gap.pdf#page=5), Proposition 7.
3. P. Harsha and S. Srinivasan, [On Polynomial Approximations to AC⁰](https://eccc.weizmann.ac.il/report/2016/068/revision/1/download/), including the earlier results of Tarui and Beigel, Reingold and Spielman.
4. J. Aspnes, R. Beigel, M. Furst and S. Rudich, [The Expressive Power of Voting Polynomials](https://www.cis.temple.edu/~beigel/papers/abfr-polynomials-combinatorica.html).
5. C. Pollett, [On the bounded version of Hilbert's tenth problem](https://www.cs.sjsu.edu/faculty/pollett/papers/hilbert10.pdf).
6. [Cornell CS 6810, lectures 13–15](https://courses.cs.cornell.edu/cs6810/2023fa/lec13-15.pdf), Theorem 1.5, Håstad's switching lemma.
7. V. M. Kumar, [Tight Correlation Bounds for Circuits Between AC⁰ and TC⁰](https://doi.org/10.4230/LIPIcs.CCC.2023.18).
8. E. Jeřábek, [Iterated multiplication in VTC⁰](https://arxiv.org/abs/2011.03095).
