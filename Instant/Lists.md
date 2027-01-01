# Recovering counts and polynomial-space answers from unverified lists

Only the two correct descriptions are tested. On either one the processor may print a list containing arbitrary errors. It may behave arbitrarily on every incorrect description. There is no test for a correct label.

We prove two exact thresholds for this promise problem. For one mean reading the threshold is bounded-error recovery of strict counting comparisons. For a path in an observation fiber it is bounded-error recovery of polynomial-space decisions. Both hold with an arbitrary processing oracle. The second survives allowing lists of **any coordinates along the path** and gives a sharp approximation boundary for unit vectors.

The argument combines tournaments, polynomial list recovery on a line, and independent samples reserved for distinguishing the correct polynomial. Integer counts are recovered using many such constructions over distinct prime fields.

## 1. Two correct descriptions

A record $r$ has a correct answer $c(r)$ of prescribed polynomial length. A key is an ordered pair of records. Its two correct descriptions are

$$
(0,c(r_0)),\qquad(1,c(r_1)),
$$

each including the full key. Pad both answers uniquely to the same width. A processor receives just one correct description at a time. All processors have worst-case polynomial clocks and may use an arbitrary decision oracle $B$.

Consider three requirements.

1. Return a fixed common choice of one of the two correct descriptions with probability at least $2/3$ on each input.
2. Return explicit lists which with inverse polynomial probability have a correct description in common.
3. For at least one direction, on receiving the correct answer on that side, list the correct answer on the opposite side with inverse polynomial probability.

The probability bound is uniform in description length. In requirement 2 arbitrary couplings preserving both marginals are permitted. Requirement 1 implies 2 by the union bound. A common correct entry forces an opposite-side hit on at least one side, so 2 implies 3 with at most a factor two loss. Lists may include arbitrary junk. In 3 the direction can depend on the key and is never supplied to the reconstruction algorithm.

**Theorem 1.** All three requirements have the same exact criterion in each row.

| Records | Criterion |
| --- | --- |
| Ordinary Boolean circuits with answer the exact number of accepting inputs | $\mathsf{PP}\subseteq\mathsf{BPP}^B$ |
| Polynomial-space transducers with unary space and output bounds | $\mathsf{PSPACE}\subseteq\mathsf{BPP}^B$ |

In the second row use a universal deterministic simulation with a configuration clock, recording output within the space bound. Pad shorter outputs injectively and return a default at the clock or on a malformed simulation. Any fixed polynomial-space function of polynomial output length has such records by including its machine and a polynomial unary bound.

The first row uses the finite preparations of [Choosing between two counts, §2](../Clockless/Choice.md). For two circuits with input lengths $q_i$ set $\ell=1+\max_i q_i$ and give the candidate $w$ exactly $\ell$ bits. If the prefix-free key has length $a$ and value $j$, use probability

$$
2^{-a}\left(j+\frac{1}{2}+
\frac{(c(r_i)-w)(2^{2\ell+1}+i2^\ell+w)}{2^{3\ell+3}}\right).
$$

This uses polynomially many fair bits and the supplied circuits, by the signed-indicator construction there. The two correct descriptions share a mean vertical velocity at one time. Every incorrect candidate is a singleton, by taking the quotient and remainder of the absolute numerator of the last fraction by $2^{2\ell+1}$. For any fixed $m\ge2$ the first $m-1$ moments agree throughout by using the same two parity laws. Alternatively the timestamp-free observation of [Removing every timestamp, §5](../Clockless/Arcs.md) identifies this mixture parameter. The second row will be realized by a path in §§6–7. We make no computational assumption about inversion of real data.

Sufficiency holds for requirement 1. In the first row use strict threshold comparisons and binary search to compute the first count. Such comparisons belong to $\mathsf{PP}$ by adding a branch with a prescribed number of accepting inputs. In the second row each bit of the first answer belongs to $\mathsf{PSPACE}$. Amplify the individual decisions to have total failure at most $1/3$. It remains to derive the inclusions from requirement 3.

## 2. Recovering a polynomial on one line

**Lemma 2.** At each $t\in\mathbb F_p$ let there be a list $S_t$ of at most $L$ field values, with $L,d\ge1$ and $p>1000dL$ prime. In time polynomial in $p$ one can list all polynomials $g$ of degree at most $d$ satisfying $g(t)\in S_t$ on at least $p/2$ positions. There are at most $8L$ such polynomials.

**Proof.** Set $D=\lfloor p/3\rfloor$. Use monomials $X^aY^b$ with $a+db\le D$. Even the rectangle $a\le D/2$, $b\le D/(2d)$ gives more than $pL$ monomials. Solve the homogeneous linear equations to get a nonzero polynomial $Q$ vanishing at every $(t,y)$ with $y\in S_t$. For every desired $g$ the degree of $Q(X,g(X))$ is at most $D$, so it vanishes identically.

To recover polynomial roots remove any common power of $X$ from $Q$. Each possible constant coefficient $a_0$ must be a root of the nonzero polynomial $Q(0,Y)$. For each root substitute $Y=a_0+XY'$ and again remove the largest common power of $X$. Continue through $d+1$ coefficients, finding field roots by enumeration and checking the resulting candidates. If a root has multiplicity $m$, the new polynomial at $X=0$ has degree at most $m$ in $Y'$. Indeed the coefficient of $(Y-a_0)^m$ is nonzero at $X=0$ before substitution, so the removed power has exponent at most $m$, and every power $(Y')^j$ carries at least $X^j$. Thus the sum of branching multiplicities never increases. The degrees in $X$ grow by at most the original $Y$ degree per step. This takes polynomial time.

If $k>0$ distinct answers are retained, count incidences of their graphs with the listed points. The total $I$ lies between $kp/2$ and $kp$. Two different graphs agree at most $d$ times. Cauchy–Schwarz on the at most $pL$ listed points gives

$$
k^2p^2/4\le I^2\le pL\big(kp+k^2d\big),
$$

which implies $k\le8L$. $\square$

## 3. Exact answers from imperfect transfers

Consider a grid $V=\mathbb F_p^r$. Each vertex $z$ supplies a record $r_z$ with true answer $a_z$. From $z$ and $a_z$ we can extract the value $P(z)$ of a polynomial of total degree at most $d$. The records and extraction rules are efficiently specified. Apply extraction to arbitrary list entries too, discarding malformed ones. Use $d\ge1$ even for constants.

For the moment suppose there is a deterministic list operation. From a true answer at $x$ and the target $z$ it produces a list of candidates for $a_z$. For every two vertices at least one direction contains the true target answer. Equal records can transfer by copying. This tournament with possible extra reverse edges is used only in the proof. We cannot test which edges are present.

### Building local lists

Select $R$ independent groups of 128 uniform vertices, with their true answers. For each target $z$ take the union of the lists sent to it by these vertices, extracting candidates for $P(z)$. Write $S(z)$ for this list and $L$ for a uniform bound on its length.

With probability at least $1-2^{-R}$, at most a fraction $1/32$ of the grid miss $P(z)$. Indeed, for one group and a further uniform draw, among the 129 positions at most one is unreached from all the others, by the tournament property. This includes repeated vertices since copies reach one another. Exchangeability gives an expected missed fraction at most $1/129$. Markov's inequality and independence of the groups give the claim.

### Reserved points and a line through the target

Fix any such good table of lists and assume $p>1000dL$. Draw a uniform point $a$ independently with its true answer, **kept out of the construction of the lists**. To recover $P(z)$, if $a=z$ use its value. Otherwise restrict the table to the affine line through $z,a$ and use Lemma 2. Choose the parameter deterministically from $z$ and the unoriented line, for example by making the first nonzero component of the direction one and taking $z$ at parameter zero. Keep the candidates agreeing with $P(a)$ at the reserved point. Use the value at $z$ if exactly one remains, and a default on failure.

For every fixed target, conditional on $a\ne z$, the line is uniform among lines through $z$. Conditional on this line the point $a$ is uniform among its $p-1$ other points. A uniform noncentral point on the random line is uniform off $z$. Thus the expected missed fraction along the line is at most $1/p+2/32$, counting the center as a possible miss. With probability greater than $3/4$ the true restriction meets at least half the lists. Conditional on the line, all candidate polynomials are already determined. A false candidate agrees with the true polynomial at at most $d$ positions. The chance that any false candidate passes is at most $8Ld/(p-1)$. The answer is correct with probability at least $2/3$. Dimension zero is immediate by copying.

With $S$ independent reserved points take a majority for each target. Except with probability $|V|\exp(-S/18)$ this answers **every** point correctly, by the bounded independent coin tail bound and a union bound. Reuse the reserved points for all targets. The table needs actual answers at only $128R+S$ random vertices. Each requested evaluation takes polynomial work in the sample and record lengths and $p$, with no need to recognize true answers.

### Making the operation deterministic

Under requirement 3 fix the sorted order of each pair of records. Run the processor on the correct source description and extract all proposed opposite answers. If one direction succeeds with probability at least $\eta$, repeating $T$ times and taking the union misses it with probability at most $\exp(-\eta T)$. Fix independent random tapes for these repetitions and reuse the same tapes for all inputs, padded as necessary. A union bound over all pairs of records of the required lengths makes the tournament property simultaneous with high probability. There are only exponentially many pairs in the polynomial length bound. This freezing is done by random sampling during the algorithm. No advice is used.

## 4. Integer counts by simultaneous prime grids

Let $n$ be the input length of an ordinary counting circuit. As in [Choosing between two counts, Lemma 2](../Clockless/Choice.md), express its accepting assignments by clauses giving a unique extension to the gate variables. Replace literals by $x_j$ or $1-x_j$, disjunctions by one minus the product of complemented literals, and conjunction by multiplication. The resulting integer polynomial $P$ in $h$ variables has total degree bounded by a polynomial $d\ge1$, for instance one plus the number of literal occurrences. Its Boolean sum is the desired count. For $h\ge i\ge0$ put

$$
f_i(z)=\sum_{y\in\{0,1\}^{h-i}}P(z,y).
$$

Use a collection of distinct polynomial-size primes. At level $i$ take a separate grid $\mathbb F_p^i$ for every prime. At $z$ represent the integer $f_i(\widehat z)$, where the hat means least nonnegative lifts. This can be done by an ordinary count record. With $p_{\max}$ the largest prime, choose a power of two $U>(2p_{\max})^{2d}$ with polynomial bit length. Each summand has absolute value below $U$ by the clause formula. Count pairs $(y,v)$ with $0\le v<2U$ and

$$
v<U+P(\widehat z,y).
$$

Subtracting the known offset $2^{h-i}U$ from the correct count gives $f_i(\widehat z)$, and reduction modulo $p$ gives the desired grid polynomial of degree at most $d$. Signed arithmetic and comparison have polynomial-size uniform Boolean circuits.

Take enough primes that their product exceeds $2^{h+1}U$. Begin at level $h$, where exact record answers at sampled vertices are directly evaluable. Given true sampled answers for a level, §3 gives tables evaluating all its polynomials on all prime grids. From these tables one can construct **exact** answers at the next level. For a requested integer tuple $z$ of length $i-1$ in the prescribed lift range, compute for every prime $p$

$$
f_i(z\bmod p,0)+f_i(z\bmod p,1)\pmod p.
$$

This is the residue of the same integer $f_{i-1}(z)$ for every prime, since the polynomials have integer coefficients. Chinese remaindering and the bound $|f_{i-1}(z)|<2^hU$ recover it uniquely. In particular we can supply all the sampled record answers for **each** grid at level $i-1$, including the offset. Continue down to the desired sum $f_0$. The samples in a table contain actual integers. Hence no evaluation of a table has to invoke earlier tables recursively.

## 5. Polynomial space and the common parameter bounds

For polynomial space take a closed quantified Boolean formula in prenex form, using the standard completeness of quantified Boolean truth for $\mathsf{PSPACE}$. Use one prime. Arithmetize the matrix over $\mathbb F_p$ by the Boolean rules in §4, or use $uv$ for conjunction, $1-(1-u)(1-v)$ for disjunction and $1-u$ for negation throughout a formula. Its degree is bounded by the formula size.

Replace each variable in turn by multilinear interpolation in that variable. For variable $j$ the new value at $z$ is

$$
(1-z_j)P(z_{j\leftarrow0})+z_jP(z_{j\leftarrow1}).
$$

This preserves all Boolean values, leaves other individual degree bounds unchanged and makes the degree in $j$ at most one. With $P$ now multilinear, remove the innermost quantified variable by taking $u=P(z,0)$, $v=P(z,1)$ and forming $uv$ for a universal quantifier or $1-(1-u)(1-v)$ for an existential quantifier. Individual degrees are now at most two. Multilinearize again before the next quantifier. This gives polynomially many levels of total degree bounded by a polynomial $d$, ending with the truth value. Each new evaluation needs at most two preceding evaluations.

A record at a grid point asks for that level's field value. The universal transducer can evaluate it in polynomial space by descending the level recursion with a stack, storing field elements and point coordinates in binary. The answer encodes just the residue with known padding. Start with direct matrix evaluations and construct the tables by §3, obtaining the actual values at the sample points of the next level from the preceding table. At the end read the truth value.

### Size, independence and error

Here are common choices for both constructions, including the dependence of the field size on the list bound.

* First permit prime bit lengths up to $n$, with $n$ the initial problem length. Use $U=2^{2d(n+2)}$ in §4. All individual record lengths are then bounded by a fixed polynomial in $n$, independently of how many primes are used. The integer record uses just the point and the common $U$, with no table of primes.
* With these lengths, both the processor's list length and $\eta^{-1}$ have polynomial bounds. Choose $T$ polynomial so that the probability of any missing orientation on any record pair in the length bound is at most $2^{-n}$, as in §3. Set $R=n$. The raw union length $L$ is bounded by $128RT$ times a polynomial in $n$ including allowance for copying. Choose a polynomial number $S$ of reserved samples large enough that $|V|\exp(-S/18)\le2^{-n}$ even with the largest allowed bit lengths and dimensions. These samples do not enter $L$.
* Now take a sufficiently large fixed exponent $C$ and primes between $n^C$ and $n^{C+2}$. For large $n$ these fit the bit bound and exceed $1000dL$. There are enough for the product in §4. Indeed each prime contributes a factor at most $2m$ to $\binom{2m}{m}$ by the factorial valuation formula, since each power contributes at most one to its exponent. As $\binom{2m}{m}\ge 2^{2m}/(2m+1)$ this gives $\Omega(m/\log m)$ primes up to $2m$. Subtract at most $n^C$ small primes and choose $C$ large enough also to have more than $h+1+\log_2 U$ remaining. Trial division suffices within polynomial time.

For the analysis use independent samples in each table and give them their mathematical true answers. Conditional on good processor tapes, the probability that any such ideal table fails anywhere is bounded by a polynomial times $2^{-n}$ by §3. On the complementary event, induction shows that every table actually built has exactly those sample answers. This avoids conditioning the line estimates on previous successful adaptive queries. The number of operations is polynomial because each table supplies values from stored samples and the processor, and all table constructions call only the preceding level. Use defaults on malformed data and explicit polynomial length bounds throughout. Uniform residues can be sampled by rejection from the next power of two, allowing $n$ attempts per sample coordinate with total timeout probability at most a polynomial times $2^{-n}$. Handle finitely many small sizes directly.

We have obtained bounded-error procedures for exact circuit counts and quantified Boolean truth respectively. Strict majority on the random tapes of a polynomial-time machine reduces to the former, proving both necessary inclusions in Theorem 1. $\square$

## 6. A path joining exactly the two correct endpoints

We realize the second row of Theorem 1 by observations of unforced incompressible Navier–Stokes flow with small horizontal initial data. Write $v_x(t)$ for vertical velocity at the origin from coefficient vector $x$. A real unit vector is admissible if $v_x(t)=O(t^{-2})$ at infinity. A path must be norm continuous through admissible real unit vectors whose readings differ from the initial endpoint's by a quantity tending to zero as $t\downarrow 0$.

We use the finite graph realization of [Canonization and finite cancellation, §1](../ObservationFibers/Cancellation.md). Put a finite bipartite graph without isolated vertices in each block of a countable orthogonal sum. Use one field per vertex. The short-time comparison is equality of the squared masses of the blocks, and the long-time condition imposes $x_u x_v=0$ for distinct nonadjacent vertices in each block. These are the quadratic systems allowed by that realization. Thus at mass one on a single block the admissible vectors are signed coordinate vertices and the circles on edges. Paths correspond precisely to graph components. In particular every vector in a component is supported on its vertices. The fields and equations are fixed once and for all.

For each ordered pair of polynomial-space records use a separate finite graph. Give each side a distinguished endpoint for every candidate word of the common padded length. We build the graph with three properties.

* The two correct endpoints are in one component, containing no other distinguished endpoint. All other distinguished endpoints are mutually disconnected.
* Every vertex in that component reveals, by its name, the correct candidate on one specified side.
* Endpoints have equal length, and all vertex names in the block have polynomial length in the key. All adjacency and syntactic tests take polynomial time.

For each pair of proposed words $(u,v)$ have a polynomial-space machine test whether both are correct. Use two disjoint copies of a reversible computation for this test, one per side. Keep the two proposed words visible and unchanged in every vertex name of the copies.

Specifically, use a configuration of $m$ bits with stationary halting states, a known bound of $2^m$ steps, and total single-step map $F$. As in [the reversible sequence, §3](../ObservationFibers/Cancellation.md), toggle a target register by $F^{2^j}$ of a source register. At $j=0$ use exclusive-or of $F$ of the source. At $j>0$ compute the half iterate into a fresh zero register, use it as source for a second half iterate toggling the target, and undo the first half. This uses $3^j$ operations with polynomial workspace for $j\le m$, each accessible by its binary position by descent through the three parts. Compute the final configuration, toggle a separate bit by acceptance and undo the computation. With clean registers, including the loaded input and zero target bit, the registers return clean except for the acceptance bit. Each operation permutes all register strings even with arbitrary scratch contents.

Use all prefix positions of this sequence and all current register strings as vertices, joining consecutive positions by the indicated permutation. Each copy consists of disjoint paths since every update is bijective. Connect the clean start on the left to the endpoint labeled $u$, and that on the right to the endpoint labeled $v$. Join the two designated accepting terminal configurations by a single edge. These terminals have the clean restored registers and acceptance bit one.

The terminal in either copy is reached from the clean start exactly when both candidates are correct. For a false pair the path reaching the designated terminal on either side has no attached endpoint. Thus a crossing from a distinguished endpoint is possible precisely through the uniquely correct pair. For a true endpoint, even a path going out along a wrong guess of its partner retains the true word on its own side. In particular every vertex in the joined component identifies one true answer, including the endpoints themselves. Prefix parity colors each copy, with opposite colors for the two sides at equal positions. Give endpoints the color opposite their attached starts. The graph has no isolated vertices. Use fixed register lengths within each key by padding to a common polynomial bound, giving the stated length and local tests.

**Corollary 3.** On just the two correct singleton inputs of each key, returning explicit lists with inverse polynomial probability of any common vertex of the true component is possible exactly when $\mathsf{PSPACE}\subseteq\mathsf{BPP}^B$.

Indeed the common vertex has a side, so one of the two lists has reached an opposite-side vertex whose name supplies its true answer. Extract all such proposed answers without testing reachability and apply Theorem 1. Conversely recover the first correct endpoint with bounded error on each input. This proof even allows arbitrary junk and arbitrary coupling of the two lists.

## 7. Approximate agreement on the promised endpoints

For a true endpoint $s$ let $D_s$ denote its real path component. For explicitly supported unit vectors put

$$
F(y,s)=\max_{z\in D_s}|\langle y,z\rangle|^2,
\qquad G(y,y')=|\langle y,y'\rangle|.
$$

Use the scores of [Two sharp approximation thresholds](../ObservationFibers/Phase.md), now testing only the correct endpoints. Outputs may use arbitrary coordinates and need not be admissible. Coefficients may for example be real algebraic numbers represented exactly, with square roots of fixed nonnegative rationals sufficient for the upper bounds.

**Theorem 4.** Fix rational $0\le f,g<1$. Require expected fidelity at least $f$ at each correct endpoint and expected agreement at least $g$ across the two correct endpoints, using independent runs.

* If $f+g\le1$, a deterministic polynomial-time procedure always exists.
* If $f+g>1$, a randomized polynomial-time procedure with $B$ exists exactly when $\mathsf{PSPACE}\subseteq\mathsf{BPP}^B$.

The necessity argument permits arbitrary coupling, and even an inverse polynomial excess above one.

**Proof.** Add a spare two-vertex block disjoint from all input blocks with a fixed vertex $w$. Below or at the boundary use $\sqrt f\,e_s+\sqrt{1-f}\,e_w$ on endpoint $s$, where $e_s$ denotes the coordinate unit vector. Above the boundary, under the inclusion, return the first endpoint with error probability $\epsilon$ sufficiently small that $1-\epsilon\ge f$ and $1-2\epsilon\ge g$, using the input as a fallback for malformed outputs.

For necessity let $U,V$ be the coordinate spans of the left and right vertices of the joined component, and let $W$ be their joint orthogonal complement in the whole coefficient space. Let $X,Y$ be outputs on the left and right endpoints, respectively. Since the component lies in $U\oplus V$, each expected squared norm in $W$ is at most $1-f$. Decomposing the inner product, using unit norms and applying Cauchy–Schwarz gives

$$
g\le
\Pr(P_V X\ne0)+\Pr(P_U Y\ne0)+1-f .
$$

One of the support lists therefore hits the opposite side of the true component with probability at least $(f+g-1)/2$. The side and the corresponding proposed answer can be read from each reported position, with no need to test whether a position is in this component. These unverified proposals satisfy requirement 3 of Theorem 1, proving necessity. $\square$

The two constructions concern ordinary sampling circuits and ordinary polynomial-space machines. The oracle $B$ is available to the processor only. In the path problem all hypotheses concern a single pair of equally long, correctly labeled singleton inputs per key. Even the other singleton inputs of that key carry no correctness obligation.
