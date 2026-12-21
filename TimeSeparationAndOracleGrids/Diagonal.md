# Uniform separation on prescribed resource regions

Write $\mathrm E=\bigcup_{b\ge1}\mathrm{DTIME}(2^{bn})$. A single language in $\mathrm E$ can be switched on and off using a polynomial-time test on the length and a resource bound. The resulting failures of polynomial-time decidability realize **every** upward $\Pi^0_2$ diagram, simultaneously over finite and unrestricted resource bounds. Every successful cut can have finite support. At every failed cut even short descriptions selected separately for each length have near-zero correlation on large domains throughout arbitrarily long intervals of lengths.

We first prove the underlying separation directly. The classical time hierarchy is due to [Hartmanis and Stearns](https://doi.org/10.2307/1994208). We use an elementary finite balancing argument in the tradition of [Raghavan's conditional probability method](https://doi.org/10.1016/0022-0000%2888%2990003-7). For distinct work on almost-everywhere hierarchies with advice see [Fortnow and Santhanam](https://lance.fortnow.com/papers/files/promise.pdf). The point here is the simultaneous representation with length intervals and selective prediction. No hierarchy separation is needed as an input.

## 1. A finite geometric certificate

Let $v_1,\ldots,v_M\in\{-1,0,1\}^N$ be given explicitly, $M\ge1$. A nonzero entry predicts a sign and zero means abstention. Write $m_i=|\operatorname{supp}v_i|$ and $b=\lceil\log_2(4M)\rceil$. In deterministic time polynomial in $MN$ one can find $h\in\{-1,1\}^N$ satisfying

$$
 |\langle v_i,h\rangle|\le\sqrt{2b m_i}\qquad(1\le i\le M). \tag{1}
$$

For independent fair signs the scalar product on row $i$ is a sum of $m_i$ independent signs. Its moment generating function is $(\cosh t)^{m_i}\le\exp(m_it^2/2)$ by comparing power series. For $m_i>0$, Markov's inequality applied with $t=\sqrt{2b/m_i}$ to both signs bounds the probability of a violation by $2e^{-b}\le1/(2M)$. Empty rows never violate. Thus the expected number of violations is at most $1/2$.

Assign signs in order, choosing the child of smaller conditional expectation and breaking ties toward $+1$. The expectation never increases and the final count is an integer. Computations are exact. Given partial sum $u$ and $r$ unassigned supported positions, the row contributes

$$
 2^{-r}\sum_{\substack{0\le j\le r\\(u+2j-r)^2>2bm_i}}\binom{r}{j}.
$$

All terms have a common denominator dividing $2^N$. Binomial coefficients have at most $N+1$ bits. Summing by ordinary integer operations for every position and row takes polynomial time. This proves (1).

The inequality is preserved by absolute convex combinations after dividing each nonempty row by $\sqrt{m_i}$. Indeed the triangle inequality gives

$$
 \left|\left\langle\sum_i\alpha_i v_i/\sqrt{m_i},h\right\rangle\right|
 \le \sqrt{2b}\sum_i|\alpha_i|.
$$

Consequently any exact real expansion $h=\sum_i a_i v_i$ has $\sum_i|a_i|\sqrt{m_i}\ge N/\sqrt{2b}$. This permits cancellation and arbitrary real coefficients. It bounds the indicated linear representation cost only.

## 2. Building the language

Fix a positive integer $c$. Use one conventional machine encoding for deterministic multitape programs with a separate advice tape. On length $n\ge1$ enumerate every binary description of a program and advice of total encoded length at most $cn$. Use self-delimiting program codes followed by the raw advice. Each string, including invalid codes, gives one row indexed by the $N=2^n$ binary inputs in lexicographic order. On each input simulate the described machine for $2^n$ steps, returning its sign or zero for invalid descriptions, abstentions or timeouts. The simulation can be done in polynomial time in $2^n+cn$ per entry by explicit tape and transition scans. The number of rows is $M=2^{cn+1}-1$.

Apply (1) deterministically and accept just the positive coordinates of $h$. Call the resulting language $H_c$ and reject the empty string. Recomputing the entire table on demand is within $2^{O_c(n)}$ time. Every enumerated predictor giving $m>0$ answers gets fraction correct at most

$$
 \frac12+\sqrt{\frac{cn+3}{2m}}. \tag{2}
$$

For any fixed polynomial-time decider its code eventually fits and its time is eventually below $2^n$. It must answer at all $2^n$ inputs. Inequality (2) excludes a correct decider at every sufficiently large length. Hence

$$
 \mathrm P\subsetneq\mathrm E\subseteq\mathrm{EXPTIME}.
$$

Inclusion follows directly from the bounds. Thus the strict inclusion of P in EXPTIME follows by construction. For every fixed $\delta>0$ with $\delta<c$, advice of length at most $(c-\delta)n$ still leaves enough room for any fixed program. For one language simultaneously covering **all** constant linear rates, replace $cn$ by $n\lceil\log_2(n+2)\rceil$. The time then becomes $2^{O(n\log n)}$ and the numerator in (2) changes accordingly. Neither estimate covers arbitrary polynomial advice.

A predictor may select its own domain in the time budget. For example if $m\ge n^3$ then (2) is $1/2+O_c(1/n)$. Even a predictor restricted to a large simple subset cannot escape by abstaining everywhere else. If an algorithm for $H_c$ is always correct when it answers, its answered set within the clock has size at most $2(cn+3)$ once its description fits. This last assertion follows by putting accuracy one in (2).

## 3. Precise realization of arbitrary monotone diagrams

For fixed $d\ge1$ put $D=(\mathbb N\cup\{\infty\})^d$, ordered coordinatewise. Represent the additional value by a distinguished symbol. Let $e\in\mathbb N$ be an input parameter. A family $F_e\subseteq D$ is uniformly $\Pi^0_2$ when

$$
 a\in F_e\iff \forall u\,\exists v\ R(e,a,u,v)
$$

for a computable relation $R$. Upward closure is assumed separately. No effectiveness of the minimal points is assumed.

**Theorem.** Fix any $c\ge1$. There exists a polynomial-time map on $(e,1^n)$ outputting either a finite vector $q_e(n)\in\mathbb N^d$ or a symbol $\bot$ for inactivity, with the following properties. Define a language for each cut by

$$
 L_{e,a}=\{x\in H_c:q_e(|x|)\ne\bot,\ q_e(|x|)\le a\}.
$$

* If $a\notin F_e$, the language is finite.
* If $a\in F_e$, for each positive integer $k$ there are arbitrarily large $N$ such that $L_{e,a}$ agrees with $H_c$ at every length in $[N,N^k]$. All estimates of Section 2 hold there simultaneously. In particular $L_{e,a}\notin\mathrm P$.

Conversely the non-P region of any uniformly decidable family is uniformly $\Pi^0_2$. It is upward when restriction from a larger cut to a smaller one is possible in polynomial time, as in this construction. Thus this is an exact description of the possible diagrams under that restriction convention.

**Proof.** Effectively enumerate all cuts as $a_0,a_1,\ldots$ without repetitions. We describe an ordinary deterministic event generator with parameter $e$. For each pair $(i,t)$ with $0\le i\le t$ run a separate search. Require

$$
 \forall j\le i\ \text{with }a_i\le a_j,\quad
 \forall u\le t\quad\exists v\ R(e,a_j,u,v).
$$

There are only finitely many existential searches per pair. When all succeed emit exactly one event, the vector obtained from $a_i$ by replacing every $\infty$ by $t$. Dovetail all pairs, serializing emissions so each completed event occupies a distinct positive computation step. For instance, dovetail the searches with a queue of their completed answers and spend alternate steps writing the next waiting answer to an output stream with a delimiter. A completed finite answer is eventually emitted. This uses no noncomputable information.

If $a_i$ is in $F_e$, all its upper bounds belong as well. Hence every pair $(i,t)$ with $t\ge i$ emits an event below or equal to $a_i$. If $a_j$ is outside $F_e$, fix a failed test $u$ there. We show that only finitely many events are below or equal to $a_j$.

* If $a_i\not\le a_j$, a finite-coordinate violation survives replacement. A violation at an infinite coordinate can disappear only for $t$ at most a finite coordinate of $a_j$. Since $i\le t$, only finitely many such pairs can contribute.
* For $a_i\le a_j$ with $i\ge j$, the test at $j$ forbids every $t\ge u$.
* For the finitely many $i<j$ with $a_i\le a_j$, downward closure of success gives a failed test at $i$ itself. That test forbids all sufficiently large $t$ for this $i$.

The second item is needed even if every lower finite box is easy. Infinitely many separate finite lists of exceptional lengths might otherwise accumulate in the larger box.

For $n\ge2$, find the unique $s\ge1$ with

$$
 2^{s!}\le n<2^{(s+1)!}.
$$

Simulate exactly the first $s$ steps of the generator and output the event completed at step $s$, or $\bot$ if there was none. Set earlier lengths inactive. Computing $s$ by capped factorials and simulating the first $s$ steps are polynomial time in $|e|+n$, even if the underlying predicate takes enormous time. For every $k\le s$ this event persists throughout $[N,N^k]$ with $N=2^{s!}$. The assertions now follow. On inputs of length $n$, a smaller cut can first apply its polynomial-time filter and on success query the larger cut on the same input.

For the converse, enumerate all polynomially clocked deciders including their exponents and coefficients. Membership in P means that some such decider agrees on every input with the given total evaluator. This is $\Sigma^0_2$ uniformly, proving the converse. $\square$

## 4. Transfer to arbitrary decidable languages outside P

Fix any decidable $H$ outside P. Use the [interval construction](Blocks.md) for $H$. Its finite intervals $I_0,I_1,\ldots$ allow polynomial-time index recovery on unary lengths by replay. At a length in $I_s$ use the event at generator step $s$ from Section 3, counting step zero as inactive. Reject in gaps. For cut $a$, write $K_a$ for this filtered part of $H$.

Good cuts qualify for finitely many events only, giving finite languages. At a bad cut infinitely many entire intervals qualify. Hence $H\setminus K_a$ vanishes on infinitely many intervals and cannot serve as a polynomial-time oracle for deciding $H$ by the interval theorem. In particular $K_a$ lies outside P, since otherwise taking its union with one oracle answer would decide $H$. This realizes every diagram by polynomial-time length filters of a single $H$.

Thus $\mathrm P\ne\mathrm{PSPACE}$ is equivalent to existence of a uniformly polynomial-space decidable family with a $\Sigma^0_2$-complete P-membership test. In the forward direction choose $H$ in PSPACE outside P and a diagram constant in the cut with failure given by a $\Pi^0_2$-complete parameter predicate. Conversely if the classes coincide the test is constant. This does not establish the open separation. Sections 1–3 use no interval theorem, and their truth-table method only gives an exponential space guarantee.

## 5. Exact cost of the minimal boundary

For a uniformly decidable family with upward non-P regions on $D$, all minimal failures form a finite set. Each infinite sequence in $D$ admits an infinite nondecreasing subsequence by taking such subsequences one coordinate at a time. This excludes infinite antichains and infinite strict descents. A proposed incomparable list is correct if every listed element fails and no failure lies outside its upward closure. Existence of an outside failure is $\Sigma^0_3$, since point failure is $\Pi^0_2$. Thus the third Turing jump computes the list by enumeration, also when attention is restricted to finite cuts.

This is optimal for one family from Section 3 in dimension one. Take a $\Pi^0_2$ predicate $Q(e,k)$ such that $\exists k\,Q(e,k)$ is $\Sigma^0_3$-complete. Put $\infty$ in every failure region and include finite $a$ precisely if some $k\le a$ satisfies $Q(e,k)$. This is an upward uniformly $\Pi^0_2$ diagram by closure under bounded quantification. Its minimal failure is finite exactly when the existential predicate holds. The same argument works for the list of finite failures alone. For arithmetic hierarchy and jump facts see [Marks, *Computability theory*](https://math.berkeley.edu/~marks/notes/computability_notes_v1.pdf).

A simple diagram consists of the sole failure $\infty$. Every finite cut then has a finite language, yet dropping the bound recovers a language outside P. The essential change is the requirement of a single polynomial time bound over an unbounded set of lengths.


## 6. Why the discrepancy certificate cannot exclude polynomial-size circuits

For the fixed linear description rate in Section 2, consider the property of a truth table that it passes every inequality (1). It is decidable in time polynomial in the truth-table length and has density at least one half by Section 1. Yet it contains a family in $\mathrm P/\mathrm{poly}$, as can be proved directly even at the stated numerical threshold.

Put $b=\lceil\log_2(4M)\rceil$. Choose signs which are $2b$-wise independent, with fair marginals. For a row with $m>0$ entries the moment of order $2b$ of its correlation sum is at most $(2b-1)!!\,m^b$, by pairing the occurrences of each index in every surviving term. By the arithmetic-geometric mean inequality the product of the odd numbers from $1$ to $2b-1$ is at most $b^b$. Thus the probability of exceeding $\sqrt{2bm}$ is at most $2^{-b}$. A union bound gives a passing table.

For sufficiently large $n$, evaluate a uniform random polynomial of degree below $2b$ over the field of $2^n$ elements at the $n$-bit column index as a field element, and use one fixed basis bit of the answer for the sign. Vandermonde interpolation gives the requisite independence. Some choice of coefficients passes. Hardwire those coefficients and a defining field polynomial separately at each length. As $b=O(n)$, elementary field arithmetic gives polynomial-size circuits. Small lengths can be hardwired separately.

In the terminology of [natural proofs](https://mathweb.ucsd.edu/~sbuss/ResearchWeb/marktoberdorf95/root.pdf), the property has constructivity and largeness but fails usefulness against general polynomial-size circuits. This does not identify the particular deterministically selected table of Section 2 with the small-circuit witness.
