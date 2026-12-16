# One tensor beyond a given proof system

*Conditional deductions from the simultaneous realization theorem in One variable entry and the geometry of optimal tensor witnesses. The proofs below are mathematical arguments for review.*

## The input used

Use the fixed effective enumeration of programs from the simultaneous theorem. Let $A_j=T(2j)$, and write $A_j^{[a]}$ for the grouped power, with corresponding tensor modes combined. For every program index $j$ and positive integer $a$, the pencil theorem gives

$$
R_{\mathbb Z}(A_j^{[a]})=r^a
\quad\Longleftrightarrow\quad
\text{program }j\text{ halts on input }j.
$$

Every rank is at least the indicated bound. For one copy the only possibilities are $r,r+1$. Over any subring of the rationals strictly containing the integers the rank is $r^a$. An integral decomposition of a given length is a finite certificate checked by multiplying and adding integers.

## 1. One input and all powers

**Proposition.** Let $F$ be a fixed formal theory whose theorems can be enumerated effectively and which can express the rank comparisons below. Suppose its theorems of the indicated arithmetic forms are true in the standard integers. There is a single index $j$ such that for every standard $a\ge1$ the sentence

$$
R_{\mathbb Z}(A_j^{[a]})>r^a
$$

is true and neither it nor its negation is provable in $F$. In particular the one-copy rank is $r+1$. The pencil is the same for every theory. The input index can depend on the theory.

**Proof.** Fix a computable syntax for the comparison with concrete integer data. Form the program which, on input $x$, enumerates theorems of $F$ and searches in parallel through all $a\ge1$ for a proof of the displayed strict inequality with $j$ replaced by $x$. Equivalently, enumerate theorem strings and comparison strings and halt at the first exact match. Let $j$ be the index of this program. It takes its prospective index as input, so its definition requires no prior knowledge of $j$.

If the program halts on $j$, it found a theorem asserting strict inequality at some positive power. Halting forces equality at every power, contrary to soundness. Thus it never halts on $j$. Every strict inequality is consequently true, and the search would have halted if even one had been proved. Soundness rules out proofs of their negations. This argument takes place outside $F$ and assumes the pencil theorem. It requires no internal proof of the pencil theorem or of soundness in $F$.

**Consequence.** One can have a proof of the asymptotic value in a surrounding theory while exact attainment at each finite power is independent of the chosen system. The numerical convergence itself has an explicit bound, obtained by coefficient extraction in Section 6 of the pencil proof,

$$
r \le R_{\mathbb Z}(A_j^{[a]})^{1/a}
\le r\binom{2a+2}{2}^{1/a}.
$$

If the chosen system can formalize that uniform bound and the elementary limit, it too can certify the asymptotic value. The independence assertion alone makes no assumption about its ability to do so.

## 2. Exact uniform approximation threshold

**Proposition.** For numerical estimates of the one-copy integral ranks on the even branch, the smallest achievable worst-case additive error is exactly $1/2$. For the symmetric multiplicative convention $R/c\le y\le cR$, the smallest achievable factor is $\sqrt{(r+1)/r}$, allowing exact algebraic estimates.

**Proof.** Output $r+1/2$ or $\sqrt{r(r+1)}$, respectively. Any strictly smaller uniform error or factor separates the two possible cases at that same midpoint, deciding self-halting. The argument also works for computable real outputs because comparison with the midpoint terminates when equality is excluded. These are value estimates. A feasible decomposition must have integral length, and the explicit length-$r+1$ decomposition has worst-case approximation factor $(r+1)/r$, optimal for a total algorithm producing actual decompositions by the same decision argument.

## 3. Arbitrarily close inputs with a persistent difference

**Proposition.** There are arbitrarily large adjacent nonnegative integer parameters $m,m+1$ whose one-copy integral ranks differ by one and whose grouped powers differ in attainment at every positive order. After normalizing both arrays by the same integer $m+1$, their entrywise maximum distance is $1/(m+1)$. This last sentence measures input distance only and makes no assertion about integral rank after division.

**Proof.** Take $m=2j$ for arbitrarily large indices of programs that do not halt on their own input. There must be infinitely many such indices because the halting set is undecidable. The odd branch always has an output. Thus the exact rank switches from $r+1$ to $r$. The arrays differ in just one entry by one. Their local and asymptotic ranks agree.

## 4. Universal statements and counterexamples

Given any effectively testable predicate $B(n)$ on the natural numbers, let $j$ index a program ignoring its input and searching for an $n$ with $B(n)$ false. The universal assertion $\forall n\, B(n)$ is equivalent to $R_{\mathbb Z}(A_j)=r+1$. A counterexample is equivalent to rank $r$.

There is also a version in which the rank is known. On the odd branch choose a program printing the admissible pair $(1,n+1)$ for every counterexample $n$. The default pair is $(0,1)$. Every positive score in an optimal decomposition yields a counterexample by taking its reciprocal and subtracting one. Conversely each counterexample produces a positive score. These equivalences do not decide the universal assertion. They give concrete targets for lower bounds and for extracting witnesses.

For example, the predicate that the even integer $2n+4$ is a sum of two primes is decidable by finite search. The construction converts its universal assertion to one rank comparison. No numerical array or solution of that conjecture is claimed here.

[Overview and companion proofs](README.md)
