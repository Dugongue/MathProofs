# Unique maxima, tournament winners and total path counts

The range of a score matters. With polynomially many **bits** the one-sided condition below gives all of NP. With polynomially bounded **values** the total condition admits a parallel-query characterization and an exact encoding by a positive power of two in TotP. The latter encoding gives an approximation criterion for two-sided unambiguity of graph isomorphism.

## 1. Two score conventions and the winner problem

Witnesses have a fixed polynomial length with unique padding. A polynomial-time validity test and a polynomial-time nonnegative integer score define two conditions.

* In the one-sided condition, negative instances have no valid witnesses, and positive instances have a unique highest-scoring valid witness.
* In the total condition there is always a unique highest-scoring valid witness. A polynomial-time bit of it decides the input.

Write $M_{\rm bit},T_{\rm bit}$ for these conditions with polynomial bit length, and $M,T$ for scores in $0,\ldots,s(n)$ with a known polynomial bound. Adjoining an always valid sentinel below every ordinary valid witness turns each one-sided verifier into its total version. Invalid strings are excluded throughout.

**Proposition 1.** With polynomial bit length,

$$
M_{\rm bit}=\mathsf{NP},\qquad T_{\rm bit}=\mathsf P^{\mathsf{NP}}.
$$

Indeed, the ordinary witness test suffices for NP in the first direction, and the binary value of the witness breaks all ties in the other. A total optimum can be found with NP queries, first maximizing the score by threshold queries and then recovering a witness by prefix queries. Conversely, guess an answer transcript of a deterministic polynomial-time NP-oracle computation. Require a valid certificate for each purported yes answer. Put the answer bits first in the score, with yes larger than no, and the complete witness second, breaking ties. Pad after termination by compulsory zeroes. The earliest wrong bit in any feasible wrong transcript can only change a true yes to a no. Thus the maximum yields the true computation and has a unique encoding.

### The standard tournament definitions

In [Gilboa, Goldberg, Koutsoupias and Nisan, Sections 3 and 4](https://arxiv.org/pdf/2510.19084), PTW asks whether a succinct weak tournament has a vertex strictly beating all distinct opponents. Ties may obstruct a win. PCW uses majority margins from polynomially many circuit scores, with ties contributing zero. Both are existence problems. A linear order with an output bit on its always-existing maximum requires a conversion.

For a total score verifier form two copies of each candidate. A valid candidate with output zero gives two equally ranked copies. For output one give only its first copy the preferred rank, putting the other below every preferred copy. Use a single voter with lexicographic keys given by preferred status, then score. Both copies of a valid zero-output candidate have preferred status. Invalid encodings receive bottom rank. If necessary enlarge the input width to fit the numerical key, requiring all padding bits to be zero for a preferred copy. The global maximum has one copy at the top precisely on positive inputs. In reverse a single voter can be handled with NP queries to find its maximum and test for two distinct occurrences. Consequently

$$
T_{\rm bit}=\mathsf{PCW}[1]\subseteq\mathsf{PCW}
\subseteq\mathsf{PTW}\subseteq U\Sigma_2^P\cap S_2^P .
$$

For the last step, a strict winner is unique. To see symmetric alternation, let a row name a candidate and a column list opponents. Give the row value one if it beats every distinct listed opponent. In a set of $r$ remaining candidates there is a vertex beaten by at most $(r-1)/2$ of them, by averaging. Append it and keep only its strict beaters among the remaining candidates. This eliminates all but possibly the selected vertices in at most $m+1$ rounds on $m$-bit candidates. With no winner, append for each selected vertex a distinct opponent it fails to beat. This one column defeats every row. Lists can be padded by repetition.

For a tournament promised always to have a strict winner, either value of a bit on that winner has a unique existential witness with a universal check. In particular $T_{\rm bit}$ also lies in $\mathrm{co}U\Sigma_2^P$. This argument gives no such conclusion for the entire standard PTW class. In particular, a no instance of the existence problem need not have a winner at all.

GI and ordinary and special-linear tensor isomorphism over explicit finite fields have polynomial witness tests for the comparing permutations or matrices, so the single-voter placement already applies by NP membership. It does not yield EP or SPP for all of $M_{\rm bit}$. Separate tensor counting arguments appear in [Exact signed counting for tensor isomorphism over finite fields](https://hexagonmath.org/2612.09926v1) and [Power-of-two witnesses for graph and tensor isomorphism](https://hexagonmath.org/2612.11552v1). The application to those arguments in Section 6 states the additional inputs explicitly.

## 2. Polynomially bounded scores

**Theorem 2.** Let $\mathsf P_{\parallel}^M$ mean deterministic polynomial time with one parallel batch to some fixed language in $M$. Then

$$
T=\mathsf P_{\parallel}^M=\mathsf P^{M[O(\log n)]}
\subseteq \mathsf{SPP}\cap \mathsf P^{\mathsf{NP}[O(\log n)]}.
$$

Furthermore $M$ is closed under polynomial-size positive truth-table reductions, and $M\subseteq \mathsf{EP}\cap\mathsf{SPP}$. Here a positive reduction uses a Boolean function monotone in its answer bits. These conclusions allow polynomially many ties for the top score provided all top witnesses give the same required output and a polynomial upper bound on their number is specified.

**Proof.** First remove the allowed ties. A new witness is a nonempty strictly sorted list of distinct valid witnesses, of length at most the given bound, all with one score. Maximize that score first and length second. The full top list wins uniquely. All ranks are still polynomially bounded.

For a total verifier with output bit $b$ replace the score $s$ by $2s+b$. The threshold language asking for a valid witness of modified score at least $k$ is in $M$. Whenever the threshold is reached, the original unique optimum survives. The maximum can be found by parallel queries or logarithmically many adaptive queries. Conversely a logarithmic-depth binary query tree can be expanded in polynomial time and all its queries asked together.

Given a parallel batch to an $M$ language, guess for each question either a dummy or a valid witness. Give the dummy score zero and a real witness its original score plus one. Maximize the sum. The unique best tuple simultaneously exhibits the best witness at every positive position and a dummy at every negative one. Read the reduction on its occupancy bits. For a monotone reduction require in addition that those bits make the reduction accept. Every feasible bit vector is bounded coordinatewise by the true one. Thus on negatives all tuples disappear, and on positives the unique best tuple remains. This proves the one-sided closure assertion.

For SPP, write $c_i$ for the number of valid witnesses of score $i$, and $d_i$ for the number of these with output one. Then

$$
\sum_{i=0}^{s(n)} d_i\prod_{j>i}(1-c_j)
$$

is exactly the decision bit. All terms below the top vanish, and the top count is one. For a one-sided test take output one on every valid witness and the empty sum of contributions gives zero on negatives. The formula is a GapP function by guessing one summand and multiplying signed counts by independent guesses with signs multiplied.

For EP, which requires zero accepting words on negatives and a power of two on positives, start with an always rejecting predicate on zero bits. Given a predicate on $t$ bits accepting $F$ strings, use a branch bit, a fresh $m$-bit candidate and the old word. On branch zero require the candidate to be all zeroes and the old predicate to accept. On branch one require a valid score-$i$ candidate and the old predicate to reject. This gives

$$
F'=F+c_i(2^t-F),\qquad t'=t+m+1 .
$$

Process rows upwards. Empty rows preserve the count and the unique top makes it exactly a power of two. Each step on a given string evaluates the old predicate only once. This last construction is the unsigned recurrence of [the power-of-two witness argument](https://hexagonmath.org/2612.11552v1). $\square$

## 3. A single positive total-path count encoding the optimum

For a polynomial-time nondeterministic machine with $N(x)$ leaves on input $x$, the function $N(x)-1$ is in $\mathsf{TotP}$. Arbitrary nonnegative polynomial-bit FP values $a$ belong to TotP by making $a+1$ leaves. An exact positive number $r$ of leaves can be implemented by splitting a range of length $r$ into nearly equal halves until singleton ranges are reached.

**Theorem 3.** Let $w_*$ be the unique winner of a total polynomial-value score verifier, of score $h$. For every polynomial-time positive integer weight $H(x,w)$ of polynomial bit length there are known polynomially bounded integers $D,L$ and a positive function $A\in\mathsf{TotP}$ satisfying

$$
A(x)=2^{D+Lh} H(x,w_*).
$$

One may choose the same $D,L$ for polynomially many weights and impose any larger polynomial lower bound on $L$. In particular the whole winning word, interpreted as a binary integer, can be recovered as the quotient of two positive TotP functions minus one, with denominator a power of two.

**Proof.** Write $m$ for the candidate width and choose $r$ with $1\le H\le 2^r$. Start with one accepting word of length zero. At row $i$ keep all old accepting words with a fixed all-zero extension. In a disjoint branch take a valid score-$i$ witness $w$, a copy index $0\le a<H(x,w)$ on $r$ bits and any old word. Exclude just the combinations in which $a=0$ and the old word accepts. Pad this step uniquely to add exactly $L\ge 1+m+r$ bits. The new count obeys

$$
F'=F+\sum_{w : \,s(w)=i,\ w\text{ valid}}(2^t H(x,w)-F),
$$

where $t=iL$ is the old width. The predicate is evaluated once per row. The final count is $F=2^{Lh}H(x,w_*)$, and the all-zero word is always accepted. Let $D=(s(n)+1)L$ be the final width.

Branch over all $D$-bit strings, obtaining $2^D$ baseline leaves. For each accepting string other than the known zero word, add exactly $2^D$ leaves by replacing its leaf with $2^D+1$ leaves. The new total is $2^D F$. Add one separate leaf at the root for the minus-one convention. Taking the weights $1+\operatorname{value}(w)$ and $1$ proves the quotient claim. $\square$

**Corollary 4.** Fix any nonnegative polynomial integer bound $p(n)$. Each language in $T$ is decided by a single factor-$2^{p(n)}$ approximation, in either direction, to a strictly positive TotP function whose values are all powers of two.

Take $K=2p(n)+1$, $L\ge 2K$ and $H=2^{Kb(x,w)}$. The possible logarithms $D+Li+Kb$ are spaced by at least $K$. Given a positive rational approximation within the stated factor, compare it to the disjoint closed dyadic intervals of radius $p(n)$ in the exponent. This recovers both $h$ and $b$ without real arithmetic. The constructed function may depend on $p$. The corollary supplies a reduction and assumes no approximation algorithm.

## 4. Total paths, signed counts and unambiguity

**Proposition 5.** Unrestricted differences of TotP functions are exactly GapP. Differences obtained by splitting just the accepting leaves of a common machine in two are exactly #P.

The first assertion is [Bakali, Chalki, Kanellopoulos, Pagourtzis and Zachos, Proposition 4](https://arxiv.org/pdf/2306.11614). Here is the argument. A machine can count all leaves except its leftmost one, so TotP lies in #P. Splitting an accepting leaf adds one leaf, proving the second assertion. To subtract two such differences, group the two positive total leaf counts together and the two negative ones together by a binary choice at the root on each side. The two minus-one offsets cancel.

Consequently a characteristic function has an unrestricted such difference exactly for SPP, and a split-leaf difference exactly for UP. Polynomially bounded split-leaf differences with positivity defining the language give FewP. The machines are existentially quantified. There is no assertion that a particular given pair can be coupled.

**The witness quantifier.** A language is in UP if and only if it admits some total score presentation with a polynomial-time predicate testing precisely the positive winning pairs $(x,w_*)$. In one direction guess the winner and test. In the other put the unique accepting UP witness above a permanent sentinel. Equivalently one may use the one-voter existence instance in Section 1 and test its strict winner. This gives the three-way equivalence with split-leaf differences.

For a *specified* presentation the converse argument cannot replace the verifier. Take the language of all strings. Give a valid fallback score zero, and give satisfying assignments of the input formula distinct positive scores by their binary rank plus one. All valid candidates have output one. Testing whether the fallback wins decides unsatisfiability. Thus even for this fixed polynomial-bit presentation of a trivial language, a polynomial-time winner predicate would imply $\mathsf P=\mathsf{NP}$. Conversely that collapse would permit testing every such winner by checking validity, output and absence of a rival of at least equal score.

**Small thresholds.** For $f\in\mathsf{TotP}$ and every polynomially bounded nonnegative FP function $k$, the value $\min(f,k)$ is computable in polynomial time. Traverse the tree depth first up to the first $k+1$ leaves or exhaustion. The work between consecutive leaves is bounded by twice the polynomial depth up to polynomial transition cost. Hence for any action with tractable encodings,

$$
\#\mathrm{Iso}_G\in\mathsf{TotP}\ \Longrightarrow\ \mathrm{Iso}_G\in\mathsf P.
$$

Likewise membership of $|\operatorname{Aut}_G(X)|/|Z|-1$ in TotP, for a prescribed subgroup $Z$ fixing every object, permits deciding if the stabilizer properly contains $Z$. If the quotient order is polynomially bounded, it even gives the whole quotient order in FP.

## 5. Exact graph equivalences with a fixed verifier

Use a fixed vertex order on each graph. For a permutation subgroup $H\le S_n$ write $H_i$ for its pointwise stabilizer of $1,\ldots,i-1$. The canonical table of $H$ records for each $i,j$ the lexicographically least element of $H_i$ taking $i$ to $j$, or a blank when none exists. Lexicographic order refers to the list of images. These entries generate $H$, since multiplying by the inverse of the appropriate entry successively fixes one more point. Put

$$
\mathrm{AutMax}=\{(X,C): C\text{ is the canonical table of }\operatorname{Aut}(X)\}.
$$

We use the standard deterministic polynomial-time permutation group algorithms for orbits, point stabilizers and order from generators, as in [Arvind and Kurur](https://doi.org/10.1016/j.ic.2006.02.002). A coset $gH$ can be minimized greedily. With the first $i-1$ images fixed, the remaining set has form $uH_i$. Its possible next images are $u(H_i i)$. Choose the smallest and update $u$ using an orbit transporter. This also computes each table entry starting with the indicated point constraint.

For a pair $(X,Y)$, a valid witness consists of the canonical table of a subgroup $H\le\operatorname{Aut}(X)$ and an isomorphism $g:X\to Y$ minimal in $gH$. Verify by generating the subgroup from the given entries, checking those generators on $X$, recomputing its table and checking the coset minimum. Score by $1+\lfloor\log_2|H|\rfloor$. A proper subgroup has index at least two, so the full group strictly wins. All isomorphisms form a single coset $g\operatorname{Aut}(X)$. Thus GI lies in $M$ with this specific representation. Write $W$ for the language of its positive winning input-witness pairs. Add a sentinel of score zero to obtain a total presentation with output bit one on ordinary witnesses. On malformed inputs or incompatible sizes allow only the sentinel.

**Theorem 6.** Fix any nonnegative polynomial integer bound $p(n)$ on inputs of length $n$. Let $A_p$ be the particular positive power-of-two TotP function of Corollary 4 for this total graph presentation. The following are equivalent, with FUP meaning a transducer with exactly one accepting computation on every input where a total output is required.

1. $\mathrm{GI}\in\mathsf{UP}\cap\mathrm{coUP}$.
2. $\mathrm{AutMax}\in\mathsf{UP}$.
3. The fixed winner language $W$ belongs to $\mathsf{UP}$.
4. The exact order $|\operatorname{Aut}(X)|$ belongs to total FUP.
5. The exact count $\#\mathrm{Iso}(X,Y)$ belongs to total FUP.
6. $A_p$ belongs to total FUP.
7. A total FUP function approximates $A_p$ within factor $2^{p(n)}$ in either direction.

In the deterministic setting,

$$
\mathrm{GI}\in\mathsf P
\iff \#\mathrm{Iso}\in\mathsf{TotP}
\iff \#\mathrm{Iso}\in\mathsf{FP}
\iff A_p\text{ has such an FP approximation}.
$$

In fact, under either decision hypothesis, deterministic polynomial-time adaptive computations with a GI oracle can be simulated in the corresponding function class.

**Proof.** Under item 1 each oracle query has exactly one certified answer, obtained by guessing the bit and running its UP or coUP machine. There is exactly one successful transcript, by induction on the number of adaptive calls. This proves the simulation claim. In particular a total FUP output can be tested for any deterministic polynomial-time property in UP and in coUP by checking the two possible outcomes separately.

A GI oracle computes the canonical table. Constraints on images of distinct specified vertices reduce to matching individual colors, rejecting repeated images. For an explicit reduction of colored comparison to ordinary GI on equal positive order $n$, number the joint colors $1,2,\ldots$ and attach $(n+1)c$ private leaves to each vertex of color $c$. Original vertices have degree at least two and their degree intervals for distinct colors are disjoint. Recover the required lexicographic maps by successive feasibility tests for the next image. Empty graphs are handled directly. The product of the row orbit sizes gives the group order by orbit-stabilizer. A single further decision query gives the isomorphism count, either zero or that order. This computes the winning score and bit, hence also $A_p$ by its explicit exponent. It gives items 2 through 6 from item 1, as well as the forward deterministic implications.

Item 2 gives item 4 by guessing the canonical table, verifying it unambiguously and reading the order. Item 3 gives item 2 by testing the witness $(C,\mathrm{id})$ on $(X,X)$, since the identity is least among all permutations. For item 4, reduce to equal-size connected graphs $X,Y$ by first handling incompatible sizes, empty graphs and differing connectedness, and complementing both if disconnected. Then

$$
\frac{|\operatorname{Aut}(X\sqcup Y)|}{|\operatorname{Aut}(X)|\,|\operatorname{Aut}(Y)|}
=\begin{cases}2& X\cong Y,\\1& X\not\cong Y.\end{cases}
$$

Indeed a component exchange exists exactly in the first case and doubles the component-preserving subgroup. The three uniquely computed orders decide both answers, giving item 1. If a table or order hypothesis is restricted to connected graphs, use the complement of the disconnected union, which has the very same automorphisms. Item 5 implies item 1 by positivity, item 6 implies item 7, and item 7 implies item 1 by interval decoding. The deterministic reverse implications use the same decoding, Section 4 for TotP positivity, and the fact that nonnegative FP values lie in TotP. $\square$

**Further consequence.** Without any unambiguity assumption, the exact graph isomorphism count plus one is a quotient of two positive TotP functions, with a power of two as denominator. Use Theorem 3 with weight one on the sentinel and $1+|H|$ on an ordinary valid witness. The same method encodes any nonnegative polynomial-bit statistic computable from the full canonical table and minimum transporter on positives, with a prescribed efficiently computable value on negatives. It also applies to polynomially many simultaneous graph comparisons via the maximizing tuple in Theorem 2. These are separate counting representations. They do not put the unshifted isomorphism count itself in TotP or settle GI in UP.

## 6. Equal multiplicities and removal of the known factor

Uniqueness can be weakened for the counting construction. Here is a transfer result that separates a purely unsigned hypothesis from a further signed one.

**Theorem 7.** Consider a total polynomial-value presentation with exactly $d=d(x)\ge1$ witnesses at the highest score $h$, where $d$ is a known positive polynomial-bit FP integer. All top witnesses must agree on the positive polynomial-bit weight $H_*$. We require $H(x,w)$ to be computable in polynomial time on each witness. No restriction applies to the multiplicities of lower rows. If the rows run from zero through $s$, put $Q=d^{s+1}$. Then for any sufficiently large polynomial step width $L$ there is a known polynomial shift $D$ such that

$$
2^D Q\,2^{Lh}H_*\in\mathsf{TotP}.
$$

If $g=2^{Lh}H_*$ additionally belongs to GapP, the factor $Q$ can be omitted with a possibly larger known polynomial shift. Existence of the unsigned count needs no signed hypothesis.

**Proof.** Start with one accepted word. Use exact domains of cardinality $U_i=d^i2^{Li}$ before processing row $i$, encoded canonically. If the previous count is $F$, keep $d$ copies of each previous accepting word and add one branch for each valid row witness as in Theorem 3. This gives

$$
F'=dF+\sum_{w : \,s(w)=i,\ w\text{ valid}}(U_i H(x,w)-F).
$$

Implement the first branch by a fresh index in $[0,d)$ with all other new bits zero, and the second by a distinguishing bit, an index fixed to zero and the witness and copy bits of Theorem 3. Check every old index for validity before complementing its acceptance. The zero string always survives. At the top the count becomes $d U_h H_*$, and every later row multiplies by $d$. We have therefore represented $Qg$ by an unsigned predicate with a known accepting word. Padding to a fixed polynomial binary width and applying the last step of Theorem 3 proves the first assertion.

For the second, write $g=u-v$ with $u,v$ unsigned counts and let $v$ use $a$ bits. Set $2^T=CQ+r$ with $0\le r<Q$, taking $T$ polynomially large enough that $C>Q2^a$ for every allowed input of that length. The identity

$$
2^T g=C(Qg)+ru-rv
$$

has an unsigned implementation. Give every accepting word of the $Qg$ predicate $C$ copies. At its known accepting word only, exclude $r$ copies for each accepting word of $v$. This is a check on a given index by reserving $r$ disjoint blocks of size $2^a$ and testing the corresponding $a$ bits. At least the last copy survives. Add $r$ copies of each accepting word of $u$ in a disjoint branch. Thus the new predicate still has a known accepting word. Applying Theorem 3's final conversion supplies the promised TotP value. $\square$

A sufficient signed condition is a signed row family with no words above $h$, total signed mass one at $h$, and weight $H_*$ on its top words. Use the formula of Theorem 2 with signed row sums $c_i$ and signed weighted sums $d_i$ incorporating the factor $2^{Li}$. No decision procedure for recognizing the top row is involved.

**Parallel composition.** For a one-sided system with known top multiplicity $d$ on positive inputs, add $d$ indexed copies of the sentinel below its real scores. This makes the multiplicity $d$ on every input. For polynomially many such queries take tuples and sum scores. The optimal multiplicity is the product of the specified multiplicities, including those of negative positions, and all optimal tuples agree on the true answer vector. Choose $H=2^{Kb}$ for any Boolean function $b$ of that vector computable in polynomial time. Even without the signed hypothesis, dividing an approximation to the resulting single count by the known factor $Q$ permits the interval decoding of Corollary 4. More generally any polynomial-time computable nonnegative polynomial-bit statistic common to all top tuples, increased by one, is a quotient of positive TotP counts. Use the same width and shift for the statistic and the constant weight.

This formulation isolates which inputs from [the finite-field counting argument](https://hexagonmath.org/2612.11552v1) would suffice. Its unsigned row assertion uses an ambient order $N>1$, its bit length $s_0$, multiplicity $d=N^{2s_0}$ and highest real score $\Omega(|H|)$ for source stabilizer $H$, with $\Omega$ counting prime factors with multiplicity. With that assertion alone the shifted top score for a comparison is zero on negatives and $1+\Omega(|H|)$ on positives. If the decision bit and every polynomial-time statistic of the source order and its sorted prime decomposition also have exact signed counts, the further signed hypothesis holds for Boolean combinations of polynomially many comparisons. Indeed, one may guess the entire vector of order bits, factorization bits and decision bits, multiply the signed characteristic functions for the guessed values (use $1-f$ for a zero bit), and weight by the desired $2^{Lh+Kb}$ on that vector. Use polynomial bounds on every guessed field, with out-of-range records weighted zero. Only the true vector contributes. This last application is conditional on those separate structural assertions. Theorem 7 does not supply them.

## 7. Application to common extensions

**Theorem 8.** Consider explicitly given permutation groups $P,Q\le S_n$ and a permutation $\mu$. Put $J=P\cap Q$ and $B=\mu P\cap Q$. The language $B\ne\varnothing$ belongs to $M$, as does the common extension existence problem on explicitly listed local permutation cosets. All their polynomial-size positive truth-table closures therefore belong to EP and SPP. For boundary coset intersection the following conditions are equivalent.

* Nonemptiness belongs to $\mathsf{UP}\cap\mathsf{coUP}$.
* Testing the canonical table of $J$ belongs to UP.
* Testing the fixed positive winner described below belongs to UP.
* $|J|$ belongs to total FUP, even if this is required only when $Q$ is the full group preserving a fixed perfect matching.
* $|B|$ belongs to total FUP.
* The corresponding power-of-two count of Corollary 4 has a total FUP approximation within the prescribed factor.

Also $|B|\in\mathsf{TotP}$ if and only if nonemptiness belongs to P.

**Proof.** Test a canonical table of $H\le J$ by membership on generators, and a minimum representative $g$ of $gH$ with $g\in B$. As before use score $1+\lfloor\log_2|H|\rfloor$. If $B$ contains $g$ then $B=gJ$, so the full group and the least solution win. For several local constraints use the same verification on the full domain, identifying the target with it by a fixed bijection. Test a solution by all its restrictions, and check each subgroup generator by requiring it to preserve each source window and to restrict to the prescribed source subgroup there. A quotient of any two solutions obeys these homogeneous constraints, and composing a solution with any homogeneous element gives a solution. The same proof therefore works with no promises on overlaps. Verifying tables, membership and coset minima only uses the permutation operations of Section 5.

An oracle for nonemptiness of $B$ allows us to impose a list of point images. Impose it separately on $\mu P$ and $Q$ by successive orbit tests, reject an empty side and write surviving cosets as $\alpha P'$ and $\beta Q'$. Now ask the oracle on $(\beta^{-1}\alpha)P'\cap Q'$. Thus the oracle finds the least solution and the canonical table of $J$ by greedy choices on the original and homogeneous instances. As in Theorem 6 this gives the other conditions from the first. Conversely the fixed winner test applied at $\mu=1$ with representative the identity gives the table test. A UP table test gives the full intersection order in total FUP. The count $|B|$ decides nonemptiness by positivity and the approximation does so by interval decoding.

It remains to explain why even the restricted order test suffices. Take two blocks, each consisting of a left and a right copy of the $n$ points. In each block let $R=P\times Q$ act separately on the two sides. Use the identity matching from left to right in block one and the matching $i\mapsto\mu(i)$ in block two. Compare $R^2$ and $R^2\rtimes S_2$ after intersecting both with the full group preserving this common perfect matching. A relabeling puts the matching in standard position. The second intersection has twice the first order exactly when some element exchanges the blocks. Such an exchange exists precisely when some $(p,q)\in R$ sends the first matching to the second, since the inverse can then be used in the other block. This means $qp^{-1}=\mu$, or $q\in B$. The empty-degree case is immediate. This proves the remaining implication and the deterministic assertion follows from the same oracle recovery and TotP positivity. $\square$

In particular a polynomially computable approximation to every such positive power-of-two TotP count would decide general permutation coset intersection, even though all those counts have trivial positivity tests. The deterministic and unambiguous implications here concern the specific counts in the proof.

## 8. Numerical one-voter characterizations

The polynomial-value conditions have exact formulations using the ordinary existence question for a single voter. All circuits here are produced uniformly in polynomial time from the input. Their integer values are polynomially bounded in the original input length. The bounds on ties below concern only the highest value.

**Theorem 9.** The following three conditions on a language are equivalent.

1. It belongs to $T$.
2. It reduces to the single-voter existence problem by a map whose outputs always have at most two top candidates.
3. It has such a reduction allowing any fixed polynomial bound on the number of top candidates.

Requiring two specified candidates tied with each other on every input, both maximal on every negative input, and a unique maximum on positives characterizes $M$ instead.

**Proof.** The duplicated candidates in Section 1 give item 2 from item 1. The voter's value can be the old value plus one for preferred copies and zero for all others. Item 2 implies item 3. In item 3 let the bound be $a$. Guess from one to $a$ distinct candidates in strictly increasing order with a common voter value $v$. Score a list of length $k$ by $(a+1)v+k$. Exactly one maximum list exists, the sorted list of all top candidates. Its length being one decides the input. This proves item 1.

For the final assertion take the sentinel construction for an $M$ verifier with two copies of the sentinel at value one, valid ordinary witnesses at their score plus two and all remaining strings at zero. Conversely, given the two specified tied candidates, use as ordinary witnesses the strings scoring strictly above their common value. There are none on negatives. On positives a unique maximum must outrank a tied pair, and therefore remains a unique maximum of the ordinary witnesses. $\square$

Consequently testing existence of a unique maximum with polynomially bounded values and polynomially bounded top multiplicity, under the stated uniform reduction convention, has exactly the power of logarithmically many adaptive queries to a one-sided polynomial-score language. Requiring at most two candidates at the top already suffices. No restriction is placed on how many candidates occupy a lower value.

## 9. A simultaneous entropy promise for all local constraints

Suppose the two ground sets have been identified, have the same positive degree $n$, and there are $m\ge1$ local cosets. Extend each local constraint to a coset $\tau_i H_i$ on the full set by acting freely on the complement. Put

$$
a=\left|\bigcap_i H_i\right|,\qquad
b=\left|\bigcap_i \tau_i H_i\tau_i^{-1}\right|,\qquad
d=\mathbf1\left[\bigcap_i\tau_i H_i\ne\varnothing\right].
$$

**Theorem 10.** If an interval containing $W=2^d ab$ is supplied with ratio of endpoints at most $2^{1-2\delta}$, where $\delta>0$ is at least inverse polynomial, the common extension problem and its complement both belong to UP and NISZK on that promise. This uses one interval for the entire instance and does not require estimates at intermediate overlaps. The parameter $W$ is itself a single intersection order with a fixed matching group of degree $4mn$.

**Proof.** Let $R=S_n\times\prod_i H_i$ act on tuples $(f_i)$ of permutations by

$$
(\sigma,(h_i))\cdot(f_i)=(\sigma f_i h_i^{-1}).
$$

The orbit question from the identity tuple to $(\tau_i)$ is exactly common extension. The two stabilizers project bijectively onto the intersections defining $a,b$ by the first coordinate. The group acts faithfully on disjoint sets of polynomial total size, has known order and permits uniform sampling by independent choices of transversal entries in its stabilizer chain. The normal form is unique since every stage fixes one more image. Uniform index choices use binary rejection, with arbitrarily small inverse-polynomial error after polynomial caps. Canonical subgroup tables and least coset elements from Section 5 apply on this permutation representation, with subgroup membership in $R$ and stabilization of a tuple both checkable directly on generators. The two claims now follow from the [entropy and subgroup certificate arguments](Entropy.md).

For the order realization, use $m$ left and $m$ right sets of size $n$, with $R$ acting on the right sets by the common $\sigma$ and on the left sets separately by $h_i$. This is faithful and the matching of left to right specified by $(f_i)$ transforms exactly as displayed. Make two such blocks carrying the respective identity and target matchings. Intersect $R^2\rtimes S_2$ with the group preserving their combined matching. The subgroup fixing the two blocks has order $ab$, and an exchange is available exactly when $d=1$. This proves the formula after relabeling the matching to a standard one. $\square$

**Coarser promise on a larger matching.** Repeat the preceding block construction independently $k$ times with no permutations between repetitions. Its intersection order is $W^k$ at degree $N=4mnk$. A single supplied rational estimate of this particular intersection order within a factor $2^{CN^{1-\varepsilon}}$ in either direction suffices for the same promise conclusions, for fixed $C>0$ and $0<\varepsilon<1$ and sufficiently large polynomial $k$. Indeed, dividing its binary logarithm by $k$ gives error at most $C(4mnk)^{1-\varepsilon}/k$, below $1/8$ for such $k$. Use an upper and lower margin of $1/8$ in the exponent and round the endpoints outward with additional error below $1/8$ in log coordinates, as in the entropy argument. The resulting ratio is below $2^{1/2}$. This is a promise on one supplied estimate. No procedure for approximating arbitrary intersections is assumed.
