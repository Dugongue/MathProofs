# Restricted counts with many competing choices

Use [Targets, §§1–3](../IsomorphismAndRestrictedCounts/Targets.md) and [Intersection](../IsomorphismAndRestrictedCounts/Intersection.md). A count is the number of successful binary words of a polynomial-time test. A supported unit gap for a predicate is a difference of two counts equal to its indicator, with **both** counts zero where the predicate is false. All constructions below are uniform. Every displayed bound on word length is polynomial in the input length.

## 1. Only the number of best choices is bounded

Let $y$ range over words of polynomial length for an input $x$. A polynomial-time rule assigns each word a score in $\{0,\ldots,r\}$, with $r$ polynomially bounded. Write $P(x,y)$ for eligibility. We ask whether any eligible word exists. Whenever the answer is yes, assume there are at most $b$ eligible words at the highest eligible score, for a known polynomial bound $b\ge 1$. There is no bound on how many words qualify at lower scores.

**Theorem.**

1. If $P$ belongs to $\mathrm{EP}\cap\mathrm{MNP}$, so does this existential language.
2. Suppose $P$ has the following data on $(x,y)$ as in [Targets, §1](../IsomorphismAndRestrictedCounts/Targets.md). There are polynomially many rows of counts. All are empty on negatives. On positives the highest occupied row $j$ has a positive, polynomial-time computable mass $D(x,y)$, and there are supported gaps for the individual events that the true highest row is $j$, supported on eligibility. Then the existential language belongs to $\mathrm{RC}_T$ for **every** $T$ satisfying the printing condition of [Targets](../IsomorphismAndRestrictedCounts/Targets.md). No common multiple of the masses across different choices is needed.

Here $\mathrm{RC}_T$ requires zero accepting words on negatives and a member of $T$ on positives. The printing condition asks that given unary $u,v>0$ one can print in polynomial time $u$ members with first binary length at least $v$ and successive length differences at least $v$. The first assertion concerns powers of two and positive Mersenne numbers. The second includes prime-exponent Mersenne numbers and factorials.

**Reduction to one best choice.** Replace a word by an increasing tuple of $k$ distinct words, $1\le k\le b$, all of one common score, requiring eligibility of every entry. Rank first by that score and then by $k$. The greatest eligible tuple in this ranking is unique, comprising all original winners. The new rank range is still polynomial. Use canonical padding and reject invalid tuples.

In assertion 1, multiply the EP counts and separately multiply the supported unit gaps supplied by [Intersection](../IsomorphismAndRestrictedCounts/Intersection.md). The first product is a power of two on positives, the second is a supported unit gap, which suffices by the same result. In assertion 2, take independent row words, adding the row indices. The highest mass is the product of the individual masses. For each sum of indices add the products of the corresponding signed selectors over tuples of indices giving that sum. These are supported selectors since a false entry has no terms of either sign. These constructions involve polynomially many factors per word. We henceforth assume a unique best choice, writing $i$ for its possible ranks and $y$ for the new candidates.

## 2. Reserving part of an unsigned count

Fix one candidate. Write $\chi=p-q$ for its supported unit gap. In assertion 2 take the sum of the row selectors. We need an unsigned count $A$ for this candidate with a specified block of $H p$ successful words, for $H=2^h$. This means a disjoint, recognizable part of its test is precisely an accepting word for $p$ together with an arbitrary $h$-bit word. The number $h$ will be the previous test's word length.

Here is a common identity. Let $f$ be an unsigned count zero on negatives and let $z$ be a gap with $fz=K$ on positives, for a positive known integer $K$. Suppose $a_+-a_-$ is a supported gap whose positive test contains the desired block. Write $za_-=u-v$ by multiplying signed tests. For $C$ covering the full word domain of $u$, the unsigned count

$$
A_0=a_++(K-1)a_-+f(C-u+v)
$$

contains the block, vanishes on negatives, and equals $Cf+a_+-a_-$ on positives. Indeed $C-u$ rejects precisely successful words of $u$ in a domain of size $C$. All integer weights here and below use one index below the weight.

**For assertion 1**, take the candidate's EP count $f$ with word length $m$. Put $W=\{2^a:0\le a\le m\}$, $K=\prod_{w\in W}w$, and take

$$
z=Z(f),\qquad Z(t)=\frac{K-\prod_{w\in W}(w-t)}{t}.
$$

This is an integer polynomial of polynomial degree and coefficient bit length, so $z$ is a gap by signed sums of products. It gives $fz=K$ on positives. Set $a_+=a_-=Hp$ and take $C$ a power of two covering the domain of $u$. Then $A=A_0$ is an EP count containing the block. Its word length is at most $h+P(n)$ for a fixed polynomial $P$ in $n=|x|$. Indeed only one $h$-bit tag is needed in $u$ or $v$, so $\log_2 C$ can be taken at most $h$ plus a polynomial independent of $h$. Each summand has at most one such large factor.

**For assertion 2**, pad to common local row range $0,\ldots,s$ and row word length $m$. Use the prescribed-count construction of [Targets, §2](../IsomorphismAndRestrictedCounts/Targets.md). We give the changes and the length control explicitly. Put

$$
Q=D^{s+1},\qquad f_j=Q2^{(m+1)j},\qquad K=f_s .
$$

The first recurrence there realizes $f=f_j$ on positives with highest row $j$. Weighting the signed selectors by $K/f_j$ gives $z$. For any desired local targets $t_0,\ldots,t_s$, weight the selectors by $r_j=t_j\bmod K$ to form a gap $b_+-b_-$. Use

$$
a_+=b_++Hp,\qquad a_-=b_-+Hp.
$$

The extra blocks cancel in the gap. Since residue tags have length bounded in terms of $K$, the word domains of $u,v$ fit in $H2^{P_1(n)}$ for a fixed polynomial $P_1$ independent of the targets and $h$. Choose $C$ a positive multiple of $K$ covering the domain of $u$ with $C\le H2^{P_1(n)}+K$. Thus $A_0$ gives $Cf_j+r_j$ on positives.

Require $t_0\ge 2(K+CK)$ and $t_{j+1}\ge 2^{m+2}t_j$. For $w_j=t_j-Cf_j-r_j$ we have $t_j/2\le w_j\le t_j$, $Q\mid w_j$, and $w_{j+1}\ge2^{m+1}w_j$. Add the unsigned count realizing $w_j$ by the same first recurrence. This gives $A=t_j$ on positives, with the reserved block intact.

For clarity, in that recurrence the successive domain sizes before processing local row $j$ are $w_j/D^{s+1-j}$. The last step needs at most $(D+2^m)w_s/D$ indices. Each step calls its predecessor only once on a specified index. Thus for some fixed polynomial $P$, it suffices that the first target has bit length at least $h+P(n)$ and successive bit lengths increase by at least $P(n)$. The resulting test has length at most $L+P(n)$, where $L$ is the last target's bit length. These estimates include the other summands in $A_0$ and follow by taking common upper bounds on all candidate descriptions. Computing a residue from a long target does not require guessing any bits of that target.

## 3. Selecting the best occupied rank

Start with a test having zero successes. Process the ranks in increasing order. Suppose the old count is $F$ with domain size $H=2^h$. For each candidate $y$ of the current rank $i$, let $A_y$ be the test in §2 with the indicated reserve. The new count is

$$
F'=F+\sum_{\mathrm{rank}(y)=i}
       \bigl(A_y-p_y F+q_y F\bigr).
$$

This is an unsigned test. In the reserved block of $A_y$ accept only if the old test rejects the $h$-bit tag. This removes exactly $p_y F$. The term $q_y F$ uses the old test positively. The separate copy of $F$ uses it unchanged. Guess the candidate only on the summation branches. Each new word invokes the old test at most once. Disjoint sums and varying word lengths use canonical padding throughout.

If no candidate is eligible at this rank then $F'=F$. If exactly one candidate $y$ is eligible then $F'=A_y$, since $p_y-q_y=1$. At a rank with many eligible candidates the unsigned test still exists. Its value is immaterial below the winning rank. Starting with zero therefore gives zero on negatives and the winning candidate's prescribed count on positives.

For assertion 1 the new length is at most $h$ plus a fixed polynomial including the candidate tag, by §2. Over polynomially many ranks the resulting length stays polynomial. To get a supported unit gap as well, put

$$
U_i=\sum_{\mathrm{rank}(y)=i}\chi_y,\qquad
G=\sum_i U_i\prod_{k>i}(1-U_k).
$$

On a positive input the highest occupied rank has $U_i=1$, annihilating all lower terms, and all higher sums are zero. On negatives the leading factor of each summand has neither sign of words. Thus $G$ is a supported unit gap. Apply [Intersection](../IsomorphismAndRestrictedCounts/Intersection.md).

For assertion 2 print one list of targets indexed lexicographically by $(i,j)$, outer rank first and local row second. All candidates at rank $i$ use the same block of $s+1$ targets. After that rank one may pad the new word length to the final bit length of that block plus a fixed polynomial, absorbing the candidate tags and $q_y F$. Choose the initial length and all separations larger than the sum of this overhead and the polynomial required in §2, allowing for the initial empty test. The next block then has sufficient initial length for the new reserve. There are polynomially many targets and their lengths are polynomial by the printing hypothesis. In either construction each branch performs only polynomial work per rank and descends at most once to the preceding rank. This proves both assertions.

## 4. Adaptive comparisons of triples

For a polynomial-time branching procedure, take an outer string of choices and a proposed transcript of oracle answers. Once these are specified, the actual queries along that branch are known. Require the procedure to accept on this transcript and require every asserted yes comparison to be true. Leave the asserted no answers unchecked. These requirements form the eligibility predicate.

Suppose the following conditions hold.

* If any transcript qualifies, some outer string accepts with truthful answers. Conversely every truthful acceptance qualifies.
* There is a polynomial-range, polynomial-time score for which only polynomially many qualifying pairs of outer string and transcript attain the best score on positive inputs.

Then assertion 2 applies to any mixture of the comparisons in [Targets, §3](../IsomorphismAndRestrictedCounts/Targets.md). Indeed each fixed transcript only requires a conjunction, with summed local row scores and product mass as in §1. An empty conjunction has one word of score zero. Query formats, fields and even the questions asked may vary across transcripts.

This includes comparisons of quadratic completions given by axes and unit triples. In the linear case use the graph reduction of [Equivalence](../SupportThree/Equivalence.md). With repeated pairs use the reduction to tensor isomorphism in [Cycle](../SupportThree/Cycle.md), including the instances of [Paths](../SupportThree/Paths.md) where pairs of high multiplicity lie along disjoint paths. No enumeration of the completed points is required.

**A sufficient adaptive rule.** Fix a polynomial number of rounds, with canonical padding. For each outer string and round, assume the truth value of the query chosen at that round is monotone in the preceding proposed bits, ordered coordinatewise. Assume the final acceptance predicate is also monotone in those bits and the last answer. Then every qualifying transcript is coordinatewise bounded by the truthful transcript for its string. Inductively, a proposed one must be true at its proposed prefix, and therefore true at the larger truthful prefix. A proposed zero needs no check. This proves soundness. Scoring by the number of proposed ones gives a unique best transcript for each accepting string. More generally one can give first priority to a polynomial-range score on outer strings. It suffices that only polynomially many truthfully accepting strings tie at the best outer score. In particular the deterministic version needs no ambiguity hypothesis.

For example a round may use the number of earlier ones to choose a threshold for how many comparisons in a new list must hold, with that threshold nonincreasing in the number of earlier ones. The list can depend on the outer string. These queries have the required local rows by [Targets, §4](../IsomorphismAndRestrictedCounts/Targets.md). A different example starts with two graphs and a list of prescribed vertex matches. Each earlier one releases its corresponding match. A round asks for an isomorphism respecting all remaining matches. More releases only enlarge the set of witnesses. Inconsistent prescriptions give an immediate no, and consistent ones use matching singleton colors on the two graphs and a common color elsewhere. This permits a different colored instance for each of exponentially many release patterns. Each resulting GI query can equally be presented by linear unit triples via [Equivalence](../SupportThree/Equivalence.md).

The conclusion controls auxiliary accepting counts. It places no bound on the number of actual projective or tensor witnesses and does not assert closure for unrestricted adaptive oracle access.
