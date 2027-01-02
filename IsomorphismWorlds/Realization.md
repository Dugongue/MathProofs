# Simultaneous realization of the abstract diagrams

The oracle below tests which deductions use only the listed complexity properties. It extends the [two-problem construction](../TensorUnambiguityWorlds/Oracles.md) by separating three reduction strengths, signed degrees, certificate cuts and time bounds simultaneously.

## 1. The constraints

Take any [degree diagram](Degrees.md) with $k$ distinct many-one levels. Let $p,q,u,v,c$ be the last indices in P, deterministic quasipolynomial time (QP), UP, coUP and coNP respectively. Use zero for absence. Require all levels in NP. The conditions are

$$
\begin{gathered}
 0\le p\le1,\quad p\le q\le k,\quad p\le u\le k,\quad p\le v\le c\le k,\\
 h_u\le v,\quad h_v\le u,\quad h_k\le c,\quad
 p=1\ \Longrightarrow\ h_1=1,\\
 p,\ q,\ \min(u,v),\ c\quad
 \text{are zero or endpoints of adaptive blocks}.
\end{gathered}
$$

Here $h_0=0$. Necessity follows from signed reductions and closure of P, QP, $\mathsf{UP}\cap\mathsf{coUP}$ and $\mathsf{NP}\cap\mathsf{coNP}$ under polynomial-time Turing reductions. For the last two guess each answer with its certificate. A wrong answer kills a transcript and in the unambiguous case every true answer has one proof. A nontrivial P language can flip its answer by mapping to two constants.

**Theorem.** One recursive oracle realizes every finite choice satisfying these conditions by a chain of nontrivial equivalence problems in NP, each with a unique highest-scoring witness on positives and no witnesses on negatives. Scores have polynomial range. One may further impose $q\ge1$ and $v>0\Rightarrow u>0$ to reproduce the numerical restrictions used for graphs.

Relativize every class and reduction to the common oracle. In a truth-table reduction the program may query the common oracle freely before and after its one parallel batch to the target language.

## 2. Languages

Use disjoint tags for diagrams, levels and bit families. Parameters $n\ge1$ occur in unary. Each hidden bit of type $W$ has two oracle sections of positions, one per value. Exactly one position in their union is marked, in the section for the true value. For an adaptive block ending at or before $q$ the number of positions per section is $2^{\lceil\log_2(n+2)\rceil^2}$. In later blocks it is $2^n$. Both dominate every polynomial, and the former is enumerable in QP. Use self-delimiting addresses of polynomial length at least $n$. Other types below use the same sizes.

A language query names **one** predicate instance with a permitted sign. Always allow constants. At level $j$ allow positive names introduced at levels $i\le j$ and negative names of those introduced at $i\le h_j$. Reject malformed requests. The following disjoint $W$ families control degrees.

* At the start of each adaptive block outside P introduce a fresh simple bit for each $n$. Also introduce all the raw bits required in this block by the following rules. A P block uses constants alone.
* At each subsequent start of a truth-table block within that adaptive block introduce an independent addressed bit. Its $n$ raw address bits specify a string of length $n$. Its value is the raw data bit indexed by that string out of $2^n$ data bits. Raw names include their indices.
* At each remaining many-one level introduce the AND of two fresh raw bits. Its inputs were made available at the start of the adaptive block. No families share inputs.

An AND uses two parallel calls, an addressed bit uses adaptive access to raw bits and a sign change flips the answer. At the start of a new truth-table block its addressed bit is directly named. Thus all later levels within that truth-table block reduce back in parallel. Additional predicates below either start at an adaptive boundary or expose the opposite of a predicate already available. Whenever $i\le h_j$, complementing the predicate names at level $i$ is legal at $j$, including sending invalid inputs to the true constant.

## 3. Certificates

Use a tag $U$ with exactly one positive mark if true and one or two negative marks if false. The unused section is empty. Use a tag $V$ with true and false interchanged. On both tags each polarity has a unique maximum test by guessing a nonempty sorted list of distinct marks of the required sign and scoring by list length. The singleton side is in UP. Both answers for the $W$ predicates are in UP by reading their unique marks in fixed order, including all address bits and the needed data bit.

Let $l=\min(u,v)$. If $l<k$, proceed as follows.

* If $u>v$, introduce a positive $U$ name at $l+1$. If $u<k$, introduce a separate name for its opposite at $u+1$.
* If $v>u$, introduce a positive $V$ name at $l+1$. If $v<k$, introduce a separate name for its opposite at $v+1$.
* If $u=v$, introduce independent $U$ and $V$ names at $l+1$.

The rule for $h$ cannot introduce the missing opposite earlier than allowed by $h_u\le v$ or $h_v\le u$. A separately named opposite is treated as a new predicate in the sign rule. Original tags begin at adaptive boundaries.

If $c<k$, introduce at $c+1$ a predicate $Y$ given by a single section containing zero or one mark. It is true exactly when marked and has a UP test. Its negation is never directly available since $h_k\le c$.

Every valid input specifies its predicate. Thus the upper bounds hold also for their tagged unions. All predicates up to $q$ can be decided by enumerating polynomially many sections of quasipolynomial size. Repeated many-one levels in the original chain simply repeat the same language.

## 4. Lower bounds

Use a fresh parameter $n$ and keep unrelated tables fixed. On a deterministic polynomial-time path answer direct oracle probes to fresh hidden sections by zero and later place the required marks outside those probes. This permits arbitrary values of the bits. The same holds against a fixed quasipolynomial clock in the exponential sections.

**Ordinary degrees.** At an adaptive boundary the new simple bit defeats every reduction to the preceding level, which knows none of its family. It also defeats a P decider or, beyond $q$, a QP decider. At a truth-table boundary within an adaptive block a parallel batch to the preceding level can mention only polynomially many raw data locations of the new family. Choose the address outside that list, fix the address bits and queried data values, then finish the deterministic computation with direct oracle marks hidden. The addressed bit can still take either value. At a remaining boundary a many-one map outputs one name in the preceding language. Its answer depends on at most one of the two bits of the new AND. It cannot equal the AND on all four settings. Adjacent separations suffice by composition.

**Signed degrees.** To refute $\bar X_i\le_m X_j$ with $i\le j$ and $h_j<i$, use the new $W$ predicate of level $i$. Such a level is outside P. For a simple bit its only direct name at $j$ is positive and it occurs in no composite. For an AND the target can name its positive value or at most one input, possibly negated. Neither realizes the negated AND. For an addressed bit the target can name the positive bit or one raw bit of that family with either allowed sign. One raw bit cannot determine the complement of the addressed value. Choose a setting contradicting the output name with marks outside the reducing computation. Other families and parameters are independent.

**Missing polarities.** Against a UP machine for the negative of a $U$ tag try every singleton negative position $x$. Unless one defeats the machine there is exactly one accepting path for each. The path must query $x$, since otherwise switching to an unseen singleton positive mark preserves a false acceptance. Draw an arrow from $x$ to every other negative position queried on that path. Outdegree is bounded by the clock. For sufficiently many positions two have no arrow in either direction by counting edges. Mark both. Both paths survive and are distinct because each reads its own position and avoids the other. Reverse signs for the positive side of $V$. To defeat an NP machine for the negative of $Y$, start with the empty section and preserve an accepting path while inserting an unseen singleton if needed. Single-name reductions propagate these failures.

**One oracle.** Interleave all finite diagrams and all clocked requirements, including clocks $2^{O(\log^d(n+2))}$ for all fixed positive integers $d$ where QP separation is required. At each stage choose a fresh parameter above all previously committed lengths and large enough for the inequalities. Complete unrelated sections with default legal choices and keep these fixed through the trials. Settle all raw blocks underlying possible target names within the clock bound. Each uses a unary parameter and finitely many computably indexed sections. Freeze whole sections whenever touched and commit all oracle addresses through an increasing bound including the clock. The finite choices can be made in lexical order, giving a recursive oracle.

Finally turn each language $L$ into equivalence of pairs $(z,b)$ with a bit, requiring equality of the strings and either equality of the bits or $z\in L$. Classes have size at most two. Testing $(z,0)$ against $(z,1)$ recovers the language and the reverse transformation uses $z$ or a constant. The degree and certificate conclusions survive. These examples concern abstract equivalence problems. Further restrictions may arise from actual group actions.

## 5. Two further independent cuts inside coNP

We can prescribe two more last indices simultaneously. Put $A=\mathrm{EP}\cap\mathrm{MNP}$. Let $a$ be the last level whose **complement** belongs to $A$, and $e$ the last whose complement belongs to EP. Every positive side already lies in $A$ by the unique maximum test. Indeed, for a score row with count $c_i$, start at zero and replace the old count $F$ by $F+c_i(B_i-F)$, where $B_i$ is a power of two or a Mersenne number covering the old domain. Use one copy of that domain and one interval per possible row word, testing the word and rejecting the old successes within its interval. The domain width grows by the row witness length plus a constant per row. A unique highest word sets the final count to its $B_i$. This relativizes.

**Refinement theorem.** Add precisely the following constraints to Section 1.

$$
 \max(v,h_k)\le a\le e\le c,\qquad
 a,e\text{ are zero or endpoints of adaptive blocks}.
$$

Necessity follows from UP inclusion, signed reductions, and the [adaptive transcript equivalences](Acceptance.md). In particular the blocks for the new cuts are adaptive even though neither individual positive class is being assumed closed under arbitrary Turing reductions.

For sufficiency keep the entire construction. When $a<e$, add a fresh predicate at $a+1$. When $e<c$, add another at $e+1$. Neither can ever be exposed with negative sign since $h_k\le a$. Each has disjoint positive and negative sections of size $N$ as in Section 2. A true instance has just a singleton positive mark. A false instance has only negative marks. For the first predicate their number is $t$, a power of two tending to infinity faster than any polynomial with $2t-1\le N$ at large lengths, for instance the largest power of two at most $\sqrt N$. For the second it can be any number from 1 through $N$. Thus both positive predicates are in UP, both complements are in NP, and the first complement is in EP. For the original $U,V,W$ names and opposites, both answers have the unique maximum property. Hence they satisfy all required upper bounds for the new cuts. The $Y$ tag is beyond both cuts. All additional predicates remain decidable within the required QP bounds.

For either new predicate, challenge a verifier for its complement at a fresh parameter. Hold unrelated sections fixed. With **both** sections empty the verifier must have no accepting path, or inserting an unseen positive mark preserves an erroneous acceptance on a legal true instance. Thus, with the positive section held empty, the number of accepting paths is a multilinear polynomial $F$ in the negative section bits with zero constant term. Expand the oracle decision tree separately for each word, multiplying literals on each path. The degree is at most the polynomial clock.

* For the first predicate defeat every MNP verifier. If all weight-$t$ settings have odd count, restrict to $2t-1$ locations and sum modulo two over that slice. Every monomial of degree $1\le j<t$ occurs $\binom{2t-1-j}{t-j}$ times, even by the binary carry criterion. Yet $\binom{2t-1}{t}$ is odd. This is impossible for large lengths.
* For the second defeat every EP verifier. With $m$ witness bits the polynomial
  $$
    \prod_{j=0}^m(2^j-F)
  $$
  would vanish on every nonzero Boolean input and be nonzero at zero. Its multilinear reduction has polynomial degree. But the unique multilinear representation of such a function is a nonzero multiple of $\prod_{i=1}^N(1-x_i)$, of degree $N$. Uniqueness follows by restricting one variable at a time to zero and one.

Interleave these requirements with Section 4. The new sections are independent of every bit used for degree separation. This proves sufficiency, including equality of any adjacent cuts. In particular EP and the intersection with MNP can give genuinely different boundaries on the **negative** side in these relativized chains, while all positive sides retain every fixed-base power test.
