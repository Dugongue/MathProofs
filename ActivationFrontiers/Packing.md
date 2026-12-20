# One quadratic equation at every level

Work in $\mathbb B[\mathbb N]$, the semiring of finite subsets of the naturals with union and sumset, with finite constants. Write $0$ for the empty set, $1$ for $\{0\}$, $t^a$ for $\{a\}$, juxtaposition for sumset and $\vee$ for union. Degree counts unknown factors in a monomial. Constant shifts have degree zero.

**Theorem.** A single equality of degree at most two suffices for computably enumerable completeness. With $k$ alternating blocks ending existentially one such equality attains the corresponding arithmetical level. One variable suffices in each nonfinal block. At each fixed level the equation template can be fixed with a single input parameter in its constants. Unbounded prefixes have the degree of true arithmetic. In contrast the entire first-order theory with arbitrary degree-one tests is decidable.

The last assertion follows from the [weak monadic second-order theory of one successor](https://www.mi.fu-berlin.de/inf/groups/ag-tech/intern/19548-V-Model-Checking/handout.pdf#page=88). Membership of a position in a linear expression is a finite disjunction of constant tests and membership at a fixed predecessor offset. Equality is agreement at every position. Finite-set quantification is exactly the weak monadic convention.

## Arithmetic before packing

Here are the details supplying a fixed conjunction for an arbitrary recursive terminal relation. Inclusions abbreviate union equalities. A support $X$ is nonempty iff some finite $P$ satisfies $1\subseteq P$, $tP\subseteq P\vee tX$, by exit at its maximum and conversely by choosing a prefix.

Use the power grammar of [Jeż, Example 1 in Jeż and Okhotin](https://ii.uni.wroc.pl/~aje/prace/CSR2009.pdf#page=3). Require $P_i\subseteq tY_i$ for positivity and impose both bounds in each row:

| Set | First upper bound | Second upper bound |
|---|---|---|
| $P_1$ | $t\vee P_2^2$ | $t\vee P_1P_3$ |
| $P_2$ | $t^2\vee P_6P_2$ | $t^2\vee P_1^2$ |
| $P_3$ | $t^3\vee P_6^2$ | $t^3\vee P_1P_2$ |
| $P_6$ | $P_3^2$ | $P_1P_2$ |

Then $P_i$ contains only $i4^j$, $j\ge0$. Strong induction applies because all splits are positive. Unequal powers in the first column of row one give two base-four digits 2, impossible in the second. For rows two, three and six unequal powers in the first column give digit sums 5, 6 and 6, exceeding the other bounds 2, 3 and 3. Equal powers give the required forms. Common finite truncations by exponent work by splitting $4,8,12,6$ respectively as $2+2,6+2,6+6,3+3$ and $1+3,4+4,4+8,4+2$, then multiplying by powers of four.

A nonempty $Q\subseteq P_1$ with $Q^2\subseteq P_2$ must therefore be a singleton power of four. Every such power is attainable. The test $XY=Q$ now defines arbitrary singletons $X$ by existential witnesses, since both factors must be singletons and powers are unbounded.

Represent natural numbers by singletons. Addition is sumset and order uses an additive slack. An exact progression $C$ from zero to $b$ of positive step $s$ is given by $1\subseteq C$, $t^s C\subseteq C\vee t^{b+s}$ and $C\subseteq1\vee t^s C$. Its maximum is $b$ and all members descend to zero. Variable exponents here stand for singleton registers. Use the [window method of Ganz, Lemma 12.6](https://hexagonmath.org/pdf/2612.00860v1#page=166). Choose $a\ge1,x,y,z$, $m>2a$ and a progression of step $m$ ending at $b$. Add the interval $[0,a]$ to this progression. Require the result to contain progressions of steps $m+1,m+y$ ending at $b+x,b+z$ respectively. For step $m+h$, the $j$th residue is $jh\le a$ by induction since before reduction the next residue is at most $2a<m$. Thus the endpoint quotients force $b=xm$ and $z=xy$. Conversely choose $b=xm$ when $z=xy$.

DPRM now implements the recursive terminal predicate of a complete natural-number game using a conjunction of inclusions. Code each block by a single natural using a computable tuple coding. Nonfinal existential moves must be singleton registers, with the tests deferred to the last existential block. A universal natural will be represented by a raw support $U_i$ with a proxy singleton $N_i$ chosen in the last block. Include its singleton test in the arithmetic conjunction. The packing below ensures that the universal player can force any value and that all other challenges can be handled.

## What has to be packed

Introduce an existential switch $e\subseteq1$. Multiply both sides of each arithmetic inclusion by $e$. Implement the resulting expressions by gates with fresh existential outputs, imposing definitions in both directions. This produces inclusions of degree at most two. At $e=0$ the arithmetic tests become vacuous, and all gate definitions are still solvable by evaluation. No raw universal occurs in these expressions.

Add the following ungated constraints for each universal:
$$
\delta_i\subseteq1,\qquad \delta_i U_i\subseteq0,\qquad N_i\subseteq U_i\vee\delta_i.
$$
An empty challenge can thus be read as zero. Add a fresh existential $K$ and its ungated nonemptiness certificate. Finally require
$$
K\subseteq Ke.
$$
Call this last inclusion special. All other inclusions, including the switch bound, are ordinary. Write $m$ for their number. All auxiliaries are in the last existential block. We will pack the tests so the special inclusion can be bypassed only when a universal support has an exponent outside the coding lattice.

## Residues

Choose $q=11(50000+4m)+1$ and $d=11q$. Identify residues modulo $d$ by their two coordinates modulo $11,q$. Use least nonnegative representatives.

* The special tag is $(0,0)$, and ordinary tags are $(0,m+j)$ for $1\le j\le m$. Denote all these tags by $T$.
* Let $H=\{1,3,4,5,9\}$ modulo 11. For each first coordinate in $H$ select four tags, two in $A$ and two in $B$. Give these twenty tags distinct second coordinates $1000i+i^2$, $1\le i\le20$, in any fixed order. All other residues with first coordinate in $H$ are holes.
* Let $E$ consist of all remaining residues, excluding holes and the three sets $A,B,T$.

Two elementary properties suffice.

1. For any nonzero shift $r$, each of $A+r,B+r$ hits a hole. Indeed $H-H$ is the whole group, so pick a first coordinate staying in $H$. If the second shift is zero, the first changes and neither of the two tags at that coordinate can land on a guard tag, by distinctness. Otherwise at most one can land there. The twenty numbers have distinct ordered nonzero differences modulo $q$. They have this property over the integers since the difference determines $i-j$ by rounding after division by 1000 and then determines $i+j$. The chosen modulus prevents wraparound collisions.
2. For any nonzero $r$, either $-r$ or $-2r$ is in $E$. For nonzero first coordinate this follows from $H\cap 2H=\varnothing$. Otherwise a nonzero tag with first coordinate zero and second coordinate between $m+1$ and $2m$ doubles outside $T$.

## The equation

Dilate every fixed exponent in the ordinary and special tests by $d$, leaving variables unchanged. Thus the intended encodings are finite subsets of $d\mathbb N$. Write $U=\bigvee_i U_i$ and use a fresh existential $Z$. Write $R$ for the union of all existential variables except $Z$, including a fresh padding variable. Form one inclusion by taking the union of all left entries below and the union of all right entries. For each tag $s$, use its integer representative.

| Tags | Left | Right |
|---|---|---|
| $s\in A$ | $t^s R$ | $t^s(1\vee t^d R)$ |
| $s\in B$ | $t^s Z$ | $t^s U^2$ |
| $s\in T$ | $t^{d+s}$ times the corresponding left side | $t^{d+s}$ times the corresponding right side |
| $s\in E$ | $0$ | $t^{d+s}R(U\vee Z)$ |

An inclusion $L\subseteq D$ is the single equality $L\vee D=D$. Nothing in the table has degree above two.

**Soundness on forcing challenges.** Let every universal move be a singleton with exponent divisible by $d$. If any member of $R$ or $Z$ is off lattice, take the smallest such exponent $n$. For its guard family $A$ or $B$, some $n+s$ has a hole residue by property 1. It occurs on the left. Every contribution on the right from an ordinary, special or escape tag to this position uses only exponents smaller than $n$, because the offset is at least $d>s$. These exponents are aligned. The first guard row uses only constants or entries below $n$ because of the extra $d$, and the second uses aligned universal entries. Hence no right side can hit a hole, a contradiction.

All tags therefore separate. The special test forces $e=1$ and the nonempty universal challenges force $\delta_i=0$. Each proxy is exactly its challenged singleton. Divide all exponents by $d$ to recover the arithmetic tests. Earlier existential moves have already fixed their encoded values, so restricting universal play to these challenges extracts a winning natural strategy.

**Completeness on all challenges.** Until the first off-lattice universal entry appears, decode each nonempty challenge by its least exponent divided by $d$, and empty challenges as zero. Play the natural strategy using aligned singleton moves. If every challenge stays aligned, choose the corresponding proxies, set $\delta_i=1$ for empty inputs and zero otherwise, and use $e=1$. Choose $Z=0$. Fill $R$ by padding with a sufficiently long finite $d$-spaced prefix starting at zero. All tests hold.

If any off-lattice exponent $r$ appears in $U$, keep prior existential moves and use aligned moves thereafter. Set $e=0$, every $\delta_i=N_i=0$, and $Z=U^2$. Evaluate the arithmetic gates on these aligned existential inputs. The ordinary constraints hold. Choose $K$ to be one sufficiently large multiple $k$ of $d$ as a singleton and supply its nonempty certificate. The only uncovered demand is now $d+k$ from the special test. Choose $j=1$ or $2$ with $s=-jr\bmod d$ in $E$ by property 2. Then $k-s-jr$ is a nonnegative multiple of $d$ for large $k$. Include it in the padding prefix. Since $jr\in U\vee Z$, the escape row covers $d+k$. The second guard is valid by construction, and $Z$ is excluded from $R$. No choices in an earlier block have been changed.

This proves both strategy implications, including a universal first block. All shapes and tags are fixed for a fixed complete predicate whose input is supplied by a singleton constant in the arithmetic tests. Effective coding gives the corresponding upper bounds. For unrestricted truth reduce prenex arithmetic sentences with a final existential block, and conversely encode all finite-set operations in arithmetic.