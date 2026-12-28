# Exact counting classifications for one gate of a negation-limited circuit

## 1. The bit and its two promises

Use AND, OR, NOT and constants, positive input variables, one output and an explicit topological order. A NOT gate is counted once regardless of its fan-out. Let $M\ge8$ be a power of two, $n=2M-1$, $r=\log_2 M$, and $p_n=1^M0^{M-1}$. Use $n$ and $M$ as varying length parameters. The input includes a target $D$ and two candidate circuits $C_0,C_1$ on $n$ bits with at most $r$ negations each. The minimum possible number of negations for $D$ is promised to be $r$.

* Under the **full promise**, at least one candidate computes $D$.
* Under the **exclusive promise**, exactly one does.

The task is to output the first NOT gate's output at $p_n$ in some correct implementation with at most $r$ negations. Any correct implementation can witness validity, regardless of size. The output need not identify a candidate. We count the input positions in the description length.

**Theorem 1.** Each row of the table is an equivalence. The assertions concern existence of a uniform predictor on the full promise. A predictor need only meet its numerical specification on promised inputs except for the explicit global range requirement in the approximation row.

| Form of prediction | Equivalent condition |
|---|---|
| Deterministic polynomial time | $\mathsf P=\mathsf{NP}$ |
| Nonempty set of polynomially checkable certificates, each giving a valid bit | $\mathsf{NP}=\mathsf{coNP}$ |
| Exactly one such certificate, counting the bit as part of it | $\mathsf{NP}=\mathsf{coNP}=\mathsf{UP}$ |
| Exact ratio of two GapP functions with nonzero denominator | $\mathsf{NP}\subseteq\mathsf C_{=}\mathsf P$ |
| Exact GapP integer | $\mathsf{NP}\subseteq\mathsf{SPP}$ |
| Exact GapP numerator with a nonzero polynomial-time integer denominator depending only on input length | $\mathsf{NP}\subseteq\mathsf{LWPP}$ |
| Exact GapP residue in $\{0,1\}$ modulo a fixed $m\ge2$ | $\mathsf{NP}\subseteq\bigcap_{p\mid m,\ p\text{ prime}}\mathsf{Mod}_p\mathsf P$ |
| Globally bounded dyadic GapP estimate within $1/3$ of a valid bit | $\mathsf{NP}\subseteq\mathsf{AWPP}$ |

On the exclusive promise the deterministic, exact integer, length denominator, residue and bounded approximation rows remain equivalent to the same conditions. In contrast, nonempty polynomially checkable certificate sets and exact GapP ratios **always exist** under that promise. These results hold already on the checkpoint targets constructed below. They are classifications of the prediction problem, with no claimed resolution of the class equalities or inclusions.

We give the circuit construction and all counting reductions. For background on the negation budget see [Kardeş, Lemma 5.1 and Theorem 6.3](https://arxiv.org/pdf/2612.00464#page=10). For counting conventions see [Fenner, Fortnow and Kurtz](https://doi.org/10.1016/S0022-0000%2805%2980024-8) and [Fenner, Fortnow, Kurtz and Li, Definition 6.1](https://lance.fortnow.com/papers/files/obt.pdf#page=25). A certificate set here may permit two different bits when both are valid. This distinction is related to the [refinement terminology for multivalued NP functions](https://cse.buffalo.edu/documents/selman/redNPpairs.pdf#page=5).

## 2. A split with an explicit first gate

Take two CNFs $A,B$ of clause width at most three. Give them a common even assignment length $b\ge2$ by ignoring extra bits. Choose the least power of two $M\ge 2b+4$. Split the coordinates into the first $M$ and the remaining $M-1$. Each block begins with $b$ pairs. In each block fill one coordinate of every pair in pair order, choosing the coordinate by a bit of an assignment. Then fill the complementary coordinates in pair order and the spare coordinates in order. Complete the first block before starting the second.

At every even weight $w$ let $F_w$ test whether the word is the corresponding stage of some schedule. This uses fixed literals and exactly-one constraints on the exposed pairs. At weight $b$ additionally test $A$ on the exposed left assignment, and at weight $M+b$ test $B$ on the right assignment. Each $F_w$ enforces the weight itself and is a width-three CNF. Their OR is $D$ and vanishes at every odd weight. For $t=b$ or $M+b$, delete the whole term $F_t$ to get a variant $D_t$. The variant is correct exactly when the corresponding formula is unsatisfiable.

Here is a direct construction of the two candidates for these particular variants. Define
$$
 R_t(x)=\#\{w\in\{0,2,\ldots,2M-2\}:w\ne t,\ w<|x|\}.
$$
Its range is $0,\ldots,M-1$ and every comparison with a constant is an ordinary weight threshold in the increasing direction, computable monotonically by keeping counts of the form “at least $j$ among the first $i$ inputs.” Compute the complemented digits of $R_t$ in order, most significant first, using one negation each. Given the complemented earlier digits, the next ordinary digit is the OR over earlier prefixes $u$ of the following conjunction. Require $R_t$ at least the number with digits $u1$ followed by zeros, and require a one in each previous complemented position where $u$ has a zero. A larger prefix fails the threshold and a smaller one fails the complemented test at the first difference. Negate the resulting ordinary digit. This takes polynomial size since $2^r=M$. Comparisons $[R_t<c]$ are monotone thresholds on the binary value of the complemented digits, readily formed by OR over the at most $M$ qualifying values of the conjunctions on their one positions.

For $w\ne t$ even, let $u_w$ be the rank at weight $w$. On the weight-$w$ layer replace every negative literal $\neg x_i$ in $F_w$ by $[\sum_{j\ne i}x_j\ge w]$. Call the resulting monotone formula with threshold subcircuits $F_w^+$. The candidate ORs
$$
 [|x|\ge w]\ \wedge\ F_w^+(x)\ \wedge\ [R_t(x)<u_w+1]
$$
over the remaining even weights. The rank jumps immediately above each such $w$, so the exterior tests select exactly its layer. This gives $D_t$ with precisely $r$ negations. At $p_n$ the two ranks are $M/2-1$ for deletion on the left and $M/2$ for deletion on the right. The first NOT values are respectively one and zero.

For an arbitrary implementation read its NOT outputs in topological order as a binary integer $Z$, first bit most significant. Along any increasing chain of input words $Z$ cannot increase. At the first changed NOT, its input is monotone in the original inputs with earlier NOT values fixed. Whenever the final output decreases, $Z$ must strictly decrease, since otherwise the entire list stays fixed and the output is monotone. Every schedule for $D$ has at least $M-2$ decreases, exceeding $2^{r-1}-1$. Hence fewer than $r$ negations cannot suffice. If $A$ is satisfiable there is a schedule to $p_n$ with $M/2$ decreases, forcing $Z(p_n)\le M/2-1$ in any implementation within budget. If $B$ is satisfiable a schedule from $p_n$ with $M/2$ decreases forces $Z(p_n)\ge M/2$.

Thus if exactly one formula is satisfiable, the exclusive promise holds and the required bit selects the satisfiable side, zero for $A$ and one for $B$. If neither is satisfiable the full promise holds and the displayed candidates witness both bit values. If both are satisfiable the input is outside either promise. This last case is essential for the counting argument.

## 3. Choosing paths by signed weights

A GapP integer is a sum of signs in $\{-1,0,1\}$ over polynomial-length strings, with polynomial-time sign test. Such integers are closed under subtraction, summation over polynomial-length indices and uniformly described products of polynomially many factors. For products guess the independent strings and multiply signs. All encodings and evaluation transcripts have unique padding. Polynomial-bit integers computed in polynomial time can be used as weights by taking that many copies with the appropriate sign.

Given a polynomial-time verifier $V(x,y)$ with witness length $s=s(|x|)$, the predicate that an accepting $y$ extends a supplied prefix can be expressed by a width-three CNF in polynomial time. Use a circuit for the verifier and a variable for each gate, forbidding the incorrect local truth-table assignments by clauses. Impose the prefix and demand a true output. At each prefix $u$ of length below $s$, apply Section 2 to the two extension predicates for $u0,u1$. Write $Q_u$ for this query, and call $u$ live if it has an accepting extension.

A deterministic bit algorithm follows its indicated branches and checks the leaf. When a node has one live child the choice is forced on the exclusive promise. Two live children allow either bit. With no live child the leaf check cannot accept. This proves necessity in the deterministic row. Conversely if $\mathsf P=\mathsf{NP}$ test whether the first candidate ever disagrees with $D$, using the NP witness given by a differing input. On disagreement take the second candidate and otherwise take the first. Evaluate the indicated NOT gate to get the bit.

For the counting versions work in a commutative ring with identity. Suppose $b_u$ equals the forced bit in this ring on every split with one live child. At the other splits it can be an arbitrary ring element. Then
$$
 \sum_{y:V(x,y)=1}\ \prod_{i=1}^{s}
 \begin{cases}
 b_{y_{<i}} & y_i=1,\\
 1-b_{y_{<i}} & y_i=0
 \end{cases}
 \ =\ [\exists y\ V(x,y)=1].
 \tag{1}
$$
Indeed the corresponding sum over suffixes of a dead node is zero. At a live node with a single live child its coefficient is one. With two live children the inductive value is one at each child and the two coefficients add to one. This proves (1) from leaves to root. No Boolean output on a split with two live children is assumed.

**Exact integers.** Applied over $\mathbb Z$ to the GapP predictor, (1) is a single GapP expression for the characteristic bit of any NP relation's nonemptiness. This is precisely $\mathsf{NP}\subseteq\mathsf{SPP}$. Conversely for $E=[C_0\ne D]$ as functions, an SPP bit for the NP disagreement problem gives the predictor
$$
 (1-E)c_0+E c_1,
 \tag{2}
$$
where $c_i$ is the first NOT output of $C_i$ at $p_n$. Use any fixed default if a circuit lacks a negation or is malformed. A correct candidate on a promised input always has a negation. This formula works on the full promise.

**Length denominators.** A language is in LWPP when a GapP function equals its bit multiplied by a nonzero integer $a(|x|)$ computable in polynomial time from unary length. Suppose the predictor is $F(Q)/a(|Q|)$. If all queries on inputs of length $n'$ have length at most $p(n')$, use the common denominator
$$
 B(n')=\prod_{j=0}^{p(n')} |a(j)|.
$$
It has polynomial bit length and is computable from unary $n'$. Rescale each numerator by $B(n')/a(|Q|)$, use (1) over the rationals and clear $B(n')^{s(n')}$. The resulting GapP value is this length-dependent weight times the NP bit. Conversely insert an LWPP numerator and denominator for disagreement into (2), with disagreement defined as a total language on full descriptions. Length dependence is important. An arbitrary denominator evaluated separately on exponentially many prefixes need not admit this polynomial-bit common multiple.

**Fixed moduli.** Use the convention that $\mathsf{Mod}_p\mathsf P$ tests nonzero path count modulo a prime $p$. Signed counts give the same class by replacing a negative contribution with $p-1$ positive copies. An exact predictor modulo $m$ gives exact NP bits modulo $m$ by (1), hence membership in $\mathsf{Mod}_p\mathsf P$ for all prime divisors. Conversely for each prime power $p^e$ exactly dividing $m$, let $a_p$ be a path count nonzero modulo $p$ precisely on disagreement. Choose a fixed positive multiple $u$ of $\varphi(p^e)$ at least $e$. Then $a_p^u$ is one modulo $p^e$ on disagreement and zero otherwise. A fixed Chinese remainder linear combination gives an exact disagreement bit modulo $m$. Use (2). In particular modulus two gives the exact parity classification.

**Bounded approximation.** A dyadic GapP estimate is $F(Q)/2^{p(|Q|)}$ with $F$ in GapP and $p$ a nonnegative integer-valued polynomial. Require range $[0,1]$ on all strings and distance at most $1/3$ from a valid bit on the promise. The same bounded-error definition for language bits is AWPP. One can amplify by replacing $b$ with the probability of majority one among an odd number $t$ of independent formal Bernoulli trials of parameter $b$. This polynomial in $b,1-b$ preserves $[0,1]$. At $b\le1/3$ or $b\ge2/3$ the error is at most $(2\sqrt{2}/3)^t$ by bounding the binomial tail by $2^t(b(1-b))^{t/2}$. Its scaled numerator is GapP by the same product rules. Amplification also gives the convention of exponentially small error in AWPP.

At each split amplify to error at most $1/(6(s+1))$ on a uniquely live split. Use the sum in (1) with these approximate weights. The result lies in $[0,1]$ and vanishes on dead roots. At a live root the chance of leaving the live nodes during $s$ steps is at most $s/(6(s+1))$, because a step to a dead node is possible only at a uniquely live split. Thus the sum is at least $5/6$ there. All individual denominators divide a power of two of polynomial exponent depending only on the original input length, so the scaled sum has the required GapP form. Conversely a globally bounded AWPP estimate for disagreement in (2) gives a globally bounded estimate for a valid bit. This proof uses the range condition at the unpromised splits. The exact identity (1) did not need one.

## 4. Proving nonexistence by a rejecting leaf

A different argument uses the promise at splits with **no** live child. Suppose a polynomial-time predicate checks certificates of output bits, at least one accepted pair of bit and certificate exists on each promised query, and each accepted pair there gives a valid bit. It need not certify that the query is promised.

On an instance with no accepting witness, every prefix has two dead children. Guess a full path and one certificate of the chosen bit at each split. Require every certificate to pass and the final leaf to reject. A path of this kind exists, since every query is on the full promise. In contrast, from a live root any path with passing certificates stays live. At a uniquely live split validity forces the correct choice and at a doubly live split either choice keeps the path live. Even a split with no passing certificates outside the promise cannot create a spurious rejecting path. Thus nonexistence has an NP certificate, giving $\mathsf{NP}=\mathsf{coNP}$. Conversely under this equality the assertion that a chosen candidate is correct has an NP certificate, which suffices.

If there is exactly one accepted pair on every promised query, a dead root gives exactly one certified rejecting path. Thus $\mathsf{coNP}\subseteq\mathsf{UP}$, where UP denotes polynomial-time nondeterministic recognition with at most one accepting path on every input. Since $\mathsf{UP}\subseteq\mathsf{NP}$, complementation gives the claimed triple equality. Conversely under that equality use disjoint unambiguous certificates for first-candidate agreement and disagreement, and return the associated bit as in (2). Requiring just a unique output value while allowing many certificates is different. Under $\mathsf{NP}=\mathsf{coNP}$ the same agreement priority rule has a unique output value without any need for unique certificates.

For the ratio row write $F(Q)/G(Q)$ for a GapP quotient exact on the full promise with $G(Q)\ne0$ there. For bit one take weight $F(Q)$ and for zero take weight $G(Q)-F(Q)$. Guess a rejecting leaf, multiply its path weights, square that product using two independent sign strings with the same path, and sum over all rejecting leaves. This is GapP. The result is nonzero exactly at dead roots. Indeed at a dead split there is a nonzero weight available, and from a live root every rejecting path must take a zero weight when it first enters a dead child. The square prevents cancellation between paths. Hence the language of live roots is in $\mathsf C_{=}\mathsf P$, defined by equality of a GapP function to zero.

Conversely if $\mathsf{NP}\subseteq\mathsf C_{=}\mathsf P$, choose a gap $H$ that vanishes exactly when the first candidate disagrees with $D$. Let $a_0$ count witnesses of such disagreement. Exactly one of $H^2,a_0$ is nonzero, so
$$
 \frac{H^2 c_0+a_0 c_1}{H^2+a_0}
$$
gives a valid bit on the full promise. This finishes the full-promise rows.

**A consequence for nonnegative gaps.** Suppose $\mathsf{NP}\subseteq\mathsf C_{=}\mathsf P$ but $\mathsf{NP}\ne\mathsf{coNP}$. For every exact full-promise GapP ratio $F/G$ at least one of the two globally nonnegative gaps
$$
 F^2,\qquad (G-F)^2
$$
has no NP test for its nonzero support, even allowing the test arbitrary behavior off the promise. Otherwise the two tests would give precisely the nonempty certificate sets of Section 4, by using the first support for bit one and the second for bit zero. This also gives a single nonnegative gap outside #P under the same assumptions by tagging the two squares with an input bit. The conclusion uses only support, so it applies even to a proposed replacement of each square by any positive multiplicity on its nonzero inputs.

## 5. Why ties change the answer for certificates

Write $a_i$ for the number of assignments on which $C_i$ and $D$ differ. On the exclusive promise, guessing a disagreement for one candidate certifies the other candidate's bit. In particular
$$
 \frac{a_1c_0+a_0c_1}{a_0+a_1}
$$
is an exact ratio of nonnegative path counts, with nonzero denominator on the exclusive promise. It fails to be defined when both candidates are correct. This completes Theorem 1.

There is a sharp distinction even for the full promise between always-correct output after conditioning and exponentially small conditional error. A polynomial-time randomized procedure may label a random tape as discarded, output zero or output one. Require positive probability of a nondiscarded tape on each promised input. Zero conditional error is exactly the certificate-set condition in Section 4, by viewing a nondiscarded tape as a certificate and conversely guessing a certificate uniformly with fixed padding.

For any nonnegative integer-valued polynomial $p$ and description length $L$, give candidate zero weight $1+2^{p(L)}a_1$ and candidate one weight $1+2^{p(L)}a_0$. These are nonnegative path counts and are realized by nondiscarded tapes, using zero padding on any unused tape suffix. Output the corresponding $c_i$. If both candidates are correct all these outputs are valid. Otherwise the incorrect candidate has weight one and the correct candidate has weight at least $1+2^{p(L)}$. Thus conditional error is at most $2^{-p(L)}$ unconditionally, for every prescribed nonnegative integer-valued polynomial $p$. The nondiscard probability may be exponentially small. Zero error with positive nondiscard probability on the full promise would give the equality $\mathsf{NP}=\mathsf{coNP}$ just proved.

## 6. A restricted problem equivalent to deterministic unique-solution decision

Let $W=\{x:D(x)\ne C_0(x)\}$. Supply polynomially many polynomial-size Boolean filters $T_i$ and a positive unary bound $b$. The extra promise is
$$
 W\ne\varnothing\quad\Longrightarrow\quad
 1\le |W\cap T_i^{-1}(1)|\le b\quad\text{for at least one }i .
$$
Nothing is required of the remaining filtered counts or of the disagreement set of $C_1$. The useful index is unknown.

**Theorem 2.** Under this extra promise there is an exact GapP predictor. Deterministic polynomial-time prediction is equivalent to deterministic polynomial-time decision of SAT under the promise of at most one solution. Both assertions apply to either candidate promise. The necessity direction for deterministic prediction uses only one filter and $b=1$.

**Proof.** Write $a_i=|W\cap T_i^{-1}(1)|$ and
$$
 E=1-\prod_i\left(1-\sum_{j=1}^b(-1)^{j-1}\binom{a_i}{j}\right).
$$
Each binomial coefficient counts increasing tuples of $j$ distinct filtered disagreements, and the complete expression is GapP. On $W=\varnothing$ it equals zero. Otherwise one inner sum equals one by the binomial theorem. Regardless of other counts, $E=1$. Use (2).

Suppose there is a deterministic polynomial-time algorithm for the unique-solution decision promise. For each filter and $j=b,b-1,\ldots,1$, form the circuit recognizing strictly increasing $j$-tuples of filtered disagreements. Try to find one by the unique-solution decision procedure, first testing existence and then extending prefixes. Use a unique-extension circuit encoding and check the resulting tuple directly. If the filter count lies in $[1,b]$, at $j$ equal to that count there is exactly one tuple, and its prefix queries have at most one solution. Other attempts may output arbitrary strings, but verification precludes a false positive. Thus one detects precisely whether $W$ is nonempty and can choose a correct candidate.

Conversely run the deterministic split search of Section 3 on a formula having at most one solution, using unique extensions at every circuit conversion. In the query at a prefix take $C_0=D_b$, the left deletion in Section 2, where the subscript now denotes that construction's checkpoint weight. Require the ignored padding bits in the checkpoint formulas to be zero by unit clauses. Each satisfying left assignment produces exactly one disagreement, since at the checkpoint the word is determined by that assignment and the other coordinates are fixed. Thus the all-accepting filter with sparsity bound one works. At a live prefix the exclusive promise holds and the bit is forced. At a dead prefix either bit is safe because we verify the final leaf. $\square$

By [Valiant and Vazirani's isolation theorem](https://ics.uci.edu/~vazirani/ValVaz.pdf), a deterministic solver even on this restriction would imply $\mathsf{NP}=\mathsf{RP}$. A random isolation argument alone supplies no deterministic list of filters uniformly short and successful for every input.

There is a useful nonuniform distinction. There exist polynomial-size circuits for this restricted predictor if and only if $\mathsf{NP}\subseteq\mathsf{P/poly}$. The forward implication first gives circuits for the unique-solution promise by the same split search. Repeat the randomized isolation reduction independently enough times that for each fixed satisfiable formula of encoding length $L$ the probability of missing every unique instance is less than $2^{-L-1}$. By a union bound some common random tape works for all formulas of that length. With this tape as advice, use unique-solution prefix search followed by verification on each instance. The isolation constraints can be retained when verifying, and the original assignment must satisfy the original formula. No failed isolation can cause false acceptance. This gives SAT circuits, hence the claimed containment. Polynomially many query lengths up to a polynomial bound use only polynomial total advice. Conversely under the containment the NP disagreement question has polynomial-size circuits.

## 7. A sharp obstruction when only checkpoint membership is visible

Consider an information model with two unknown $N$-bit strings $A,B$ specifying which assignments pass the two checkpoints. The predictor sees no formula descriptions, only queries to individual entries. Its task is zero on $A\ne0,B=0$ and one on $A=0,B\ne0$. With both strings zero allow either bit on the full promise and impose no requirement on the exclusive promise. There is never a requirement when both are nonzero. This is the selection condition proved in Section 2. We now bound the number of queries on **one** path, allowing arbitrary finite sums over paths.

**Theorem 3.** Exact signed prediction over the integers or modulo any $m\ge2$ needs at least $N$ queries on some path even on the exclusive task, where resource bounds are imposed on all executions. This bound is tight. For exact quotients of signed sums with a nonzero denominator on the full promise, at least one of the numerator and denominator also needs $N$ queries on some path. On the exclusive task an exact quotient needs only one query per path. For a real signed sum bounded globally in $[0,1]$ with error at most $1/3$ on the forced cases, some path needs at least $\sqrt{N/24}$ queries.

**Proof.** A signed sum making at most $q$ queries on each path agrees on Boolean inputs with a multilinear polynomial of degree at most $q$. Expand the adaptive query transcripts in products of queried bits and their complements, sum and multilinearize. This works over all the stated rings. A function on one $N$-bit axis supported just at its origin has unique multilinear polynomial $c\prod_i(1-X_i)$, where $c$ is its value there. Uniqueness follows by induction on the variables over any ring. If its degree is less than $N$, $c=0$.

For a putative lower-degree predictor $P$, $P(A,0)$ is supported at the origin and so is $P(0,B)-1$. Their respective vanishing at the origin is contradictory. The polynomial $1-\prod_i(1-B_i)$ attains the bound by reading the whole second axis. Taking denominator one also gives the matching upper bound for the quotient on the full promise. For a ratio $F/G$ the same reasoning on $F(A,0)$ and $F(0,B)-G(0,B)$ forces $G(0,0)=0$, forbidden on the full promise. The exclusive task admits the ratio $|B|/(|A|+|B|)$ where bars denote Hamming weight.

For the approximation statement average over inputs of each weight on a single axis. This gives a univariate polynomial $p$ of degree at most $q$, since a monomial on $j$ coordinates has average $\binom wj/\binom Nj$ at weight $w$. Choose the axis on which the difference between the values at zero and one is at least $1/6$. Such an axis exists because the two weight-one averages are at most $1/3$ and at least $2/3$, respectively. The common value at zero can lie anywhere in $[0,1]$.

Let $H=\max_{[0,N]}|p|$. By [Markov's polynomial inequality as used by Nisan and Szegedy](https://web.vu.lt/mif/s.jukna/boolean/Nisan-Szegedy.pdf#page=8), $\max |p'|\le 2q^2H/N$. Every point is within $1/2$ of an integer, so $H\le 1+q^2H/N$. Either $q^2\ge N/2$ or $H\le2$. In the latter case the mean value theorem gives $1/6\le 4q^2/N$. This proves the bound. $\square$

The difference between the two quotient bounds comes from exactly one input, the common origin. In the circuit construction this is the case where both candidates are correct and exhibit opposite bits. In particular, exponentially accurate conditional prediction does not automatically extend to an exact quotient defined there.

For a checkpoint on $b$ Boolean assignment bits, $N=2^b$. These query bounds rule out polynomial-in-$b$ paths in the indicated black-box models. An explicit formula or circuit exposes much more than membership. The classifications above leave the deterministic prediction problem for explicit descriptions, and therefore P versus NP, open.
