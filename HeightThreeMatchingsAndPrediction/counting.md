# From nonnegative one-bit prediction to unambiguous satisfiability

## 1. What changes when cancellation is forbidden?

Suppose two formulas are compared, with a forced choice only when exactly one is satisfiable. A nondeterministic algorithm must have **exactly one accepting path** if the right formula alone is satisfiable and **no accepting path** if the left formula alone is satisfiable. It may have arbitrarily many paths on all other pairs. In particular, no bound is imposed when both formulas are unsatisfiable. Can such a procedure be converted to unambiguous recognition of SAT?

We give a conversion using advice. When the comparison procedure is uniform, the additional advice on inputs of length $n$ consists of at most $n+1$ negative examples of that length. The key step uses the original comparison procedure again on a new NP predicate, in order to remove ambiguity without accepting any false positive. We also show why fixed recognizable stocks of contradictions need not give the required advice.

A #P function counts polynomial-length certificates tested in deterministic polynomial time, with a unique encoding including all padding. Equivalently it counts accepting paths. UP is the class with a #P characteristic function. By a #P function with advice we mean a fixed machine with a polynomial-length binary advice string for each input length. We distinguish two conventions for unambiguous recognition with advice.

* In the **circuit convention** a polynomial-size Boolean circuit $C_n(x,w)$ has exactly one accepting witness $w$ for each positive input $x$ of length $n$, and none on negative inputs. Equivalently a polynomial-time verifier is unambiguous when given the chosen advice string. Other advice strings need not work.
* In the **all-advice convention** one polynomial-time verifier is unambiguous on every pair $(x,a)$, including incorrect advice strings $a$. There must still be polynomial-length advice making the verifier correct at each length. This is the convention obtained by starting with a language in UP on pairs.

We spell out the conventions rather than relying on an interpretation of $\mathsf{UP/poly}$. For background on the advice method for selectors see [Hemaspaandra and Torenvliet, *Optimal advice*](https://doi.org/10.1016/0304-3975%2895%2900076-3). Their result concerns deterministic selectors. Here the comparison itself is a path count, and negative answers lack an immediate existential certificate.

Fix an encoding of Boolean formulas with malformed strings interpreted as unsatisfiable. A *split count* $M(u,v)$ is a #P function satisfying
$$
 M(u,v)=
 \begin{cases}
 1 & u\text{ unsatisfiable},\ v\text{ satisfiable},\\
 0 & u\text{ satisfiable},\ v\text{ unsatisfiable}.
 \end{cases}
 \tag{1}
$$
It has no requirements on the two remaining cases. Pairs can have different lengths. Width-three CNFs suffice throughout, by encoding circuit gates with clauses forbidding the incorrect truth-table assignments and requiring the output true.

**Theorem 1.** The following are equivalent.

1. A split count exists with polynomial advice.
2. Every language in NP has unambiguous recognition with polynomial advice in the circuit convention.
3. The first-negation prediction problem defined in Section 3 has a #P predictor with polynomial advice.

For statement 3 either the full or exclusive promise gives the same equivalence. It suffices in the forward reduction from prediction to use the explicit two-checkpoint descriptions in Section 3. If one requires the machines in statements 1 and 3 to have at most one accepting path on **every input with every advice string**, the equivalence holds with the all-advice convention in statement 2.

**Uniform consequence.** If (1) holds for a uniform #P function, then every NP language on $n$-bit inputs has unambiguous recognition using at most $n(n+1)+O(\log(n+2))$ advice bits in the circuit convention. This is advice for the original language, independent of the length increase in converting its verifier to formulas. An everywhere-unambiguous uniform split procedure gives the same bound in the all-advice convention.

## 2. Covering negative examples and making the count exact

Let $L$ be any NP language and $\phi_x$ a polynomial-time constructed width-three CNF satisfiable exactly when $x\in L$. Put
$$
 m(x,y)=M(\phi_x,\phi_y),\qquad U_n=\{x\in\{0,1\}^n:x\notin L\}.
$$
At first use the correct advice for the comparison procedure, if needed. For $u,v\in U_n$, say that $v$ covers $u$ when
$$
 m(v,u)=0\qquad\text{or}\qquad m(u,v)>0 .
 \tag{2}
$$
This definition uses no upper bound on either integer. Every vertex covers itself. For any distinct $u,v$, either $v$ covers $u$ or $u$ covers $v$, possibly both. Indeed failure of the first requires $m(v,u)>0$ and $m(u,v)=0$.

In a remaining set of $s$ vertices the sum of their coverage counts within that set is at least $s+\binom s2$. Some member covers at least $(s+1)/2$ of the remaining vertices. Repeatedly choose such a member and remove what it covers. After at most $n+1$ choices no vertex remains. Let $V$ be this list of negative examples, allowing the empty list when $U_n$ is empty. Its purpose is to prove existence of advice, so the reduction need not construct it efficiently.

Consider
$$
 A(x)=\prod_{v\in V}m(v,x),\qquad
 B(x)=[\exists v\in V\text{ with }m(x,v)>0] .
$$
The empty product is one. For $x\in L$ every factor in $A$ equals one and $B$ is false. For $x\notin L$ we know only that $A$ is zero or $B$ is true, by (2). The statement $B(x)$ has an NP verifier with $V$ and the inner advice as parameters. Guess an index and an accepting computation. In particular we need no negated comparison inside this verifier.

Let $\psi_x$ encode this verifier for $B(x)$ as a Boolean formula. Define
$$
 C(x)=A(x)\,M(\psi_x,\phi_x).
 \tag{3}
$$
This is a nonnegative path count, by concatenation of independent, uniquely padded witnesses. Importantly the construction of $\psi_x$ uses the **description** of the inner verifier. It does not evaluate $B(x)$.

* When $x\in L$, the pair $(\psi_x,\phi_x)$ has only its right member satisfiable. All factors of (3) are one.
* When $x\notin L$ and $A(x)=0$, (3) is zero regardless of the outer comparison, even if it is being asked an unpromised question.
* When $x\notin L$ and $A(x)>0$, the covering property makes $\psi_x$ satisfiable while $\phi_x$ is unsatisfiable. The outer comparison is forced to zero.

Thus $C$ is precisely the characteristic function of $L$. The second comparison in (3) matters because different witnesses to $B$ could otherwise create uncontrolled multiplicities.

For an advised split count the first advice table contains correct strings for every possible inner query length up to a polynomial bound. With this table fixed, the length of $\psi_x$ is polynomially bounded. Provide a second table covering every possible outer query length up to this new polynomial bound. There is no need to put the outer table inside $\psi_x$. Length checks and canonical parsing reject malformed advice. In the stronger convention every factor in (3) has at most one accepting path on every advice string, so this remains true of the product even when the purported negative examples or advice tables are incorrect. If $M$ is uniform the only advice needed is the list $V$ with its length. This proves the uniform consequence and the implication from 1 to 2.

Conversely apply statement 2 to SAT on the second input alone, ignoring the first input. This already gives a split count. If query lengths vary, the advice for a pair contains the polynomial-size table for all lengths up to the pair length. The all-advice version follows by deterministic parsing and selection of the relevant entry.

## 3. Realizing the comparison by one gate

Use AND, OR, NOT, constants and positive input variables, counting each NOT once with arbitrary fan-out. An instance has arity $N=2P-1$ for a power of two $P=2^r\ge8$. The description includes a target $D$ and two candidate circuits with at most $r$ NOT gates and explicit topological orders. The minimum number of negations of $D$ is promised to be $r$. At least one candidate computes $D$ under the full promise, and exactly one does under the exclusive promise. A valid answer is the first NOT output at $p=1^P0^{P-1}$ in some correct implementation within budget. A #P predictor counts exactly zero or one path on a promised description, with the count a valid answer. We charge the input positions in measuring description length.

Under statement 2 of Theorem 1, if the two candidates have the same first bit simply output it. Otherwise identify the candidate giving zero and count unambiguously the bit for whether that candidate disagrees somewhere with $D$. This is an NP question, and a positive answer implies that the candidate giving one is correct. The first bit of a missing NOT can be assigned a fixed default since such a candidate cannot be correct. The procedure is unambiguous on arbitrary advice as well when using the stronger hypothesis, by applying the advised verifier to a total language of descriptions with a deterministic parsing convention.

For the converse we give the two-checkpoint realization. Take two width-three formulas $u,v$ with a common even assignment length $a\ge2$ by padding, and choose $P$ the least power of two at least $2a+4$. Split the coordinates into the first $P$ and the remaining $P-1$. Start each block with $a$ pairs. Fill the left block and then the right. Within a block first fill one bit in each pair in order, encoding an assignment. Then fill the remaining bit of each pair in order, then all spare positions in order.

For each even weight $w$, $F_w$ describes the possible words at that stage of the schedule by fixed literals and exactly-one constraints on exposed pairs. At weight $a$ additionally require $u$ on the exposed left assignment, and at weight $P+a$ require $v$ on the exposed right assignment. The target ORs these even stages and is zero on every odd word. Each candidate deletes the term at one of the two checkpoints. It is correct exactly when the corresponding formula is unsatisfiable.

For clarity the candidates can be constructed with the stated budget. For the deletion at even weight $t$, set
$$
 R_t(x)=\#\{w\in\{0,2,\ldots,2P-2\}: w\ne t,\ w<|x|\}.
$$
The range is $0,\ldots,P-1$ and every increasing threshold of the rank is a monotone weight threshold. Such thresholds use polynomial-size monotone circuits by the recursion for at least $j$ ones among the first $i$ positions. Compute the complemented digits of the rank from most significant to least, one negation each. To compute the next ordinary digit, OR over all possible earlier prefixes $b$. Require the rank at least the binary number $b1$ followed by zeros to length $r$, and a complemented one at each earlier position where $b$ has a zero. A prefix larger than the actual prefix fails the threshold, while a smaller one fails the complemented test. Negate the ordinary digit so obtained. All tests $[R_t<c]$ are now increasing thresholds in the complemented binary integer. They can be written by OR over the at most $P$ qualifying values of conjunctions at their one positions.

For each undeleted weight $w$, require $|x|\ge w$ and $R_t(x)<R_t(x_w)+1$ for a fixed weight-$w$ word $x_w$. These conditions select precisely that weight because the rank jumps just after $w$. On it replace every negative literal $\neg x_i$ of $F_w$ by the monotone threshold $[\sum_{j\ne i}x_j\ge w]$. OR all the resulting layer tests. The size and construction time are polynomial.

Along any increasing chain the binary integer formed by the NOT outputs in topological order, first bit most significant, cannot increase. At the first differing negation the earlier outputs agree, so its input cannot decrease. The integer drops strictly whenever the output drops, since with identical negation outputs the final gate function is monotone. With $r-1$ negations there can be at most $P/2-1$ drops. Every ordinary schedule for $D$ gives at least $P-2$ drops. Hence if either candidate is correct, the minimum is exactly $r$.

If only $u$ is satisfiable, a chain from bottom to $p$ has $P/2$ drops, forcing the integer there below $P/2$ in every correct budget implementation. If only $v$ is satisfiable, a chain from $p$ to top has $P/2$ drops, forcing it at least $P/2$. Thus a predictor even on the exclusive promise realizes (1). Composition with the reduction needs only the advice table for polynomially bounded description lengths, and deterministic substitution preserves the stronger convention of unambiguity on all advice strings. This proves Theorem 1. $\square$

Only the behavior on the two forced cases was needed. Thus the same proof applies to any alternative realization with that split property, including a more restrictive target syntax whenever such a realization is available.

## 4. What holds uniformly

The same assumptions give three uniform deductions without constructing the advice.

**Disjoint pairs.** If a uniform #P predictor works on the full promise, every disjoint NP pair is separable by a language in UP. For two disjoint languages with NP verification, form the two checkpoint formulas from the same input. The query is always promised, including when neither side holds. Thus the predictor has at most one path everywhere and accepts precisely as required on the two sides. Under just the exclusive promise we still get
$$
 \mathsf{NP}\cap\mathsf{coNP}=\mathsf{UP}\cap\mathsf{coUP}.
$$
Indeed each language on the left can be paired with its complement, in either order, so every query is exclusively promised. In particular if $\mathsf{NP}=\mathsf{coNP}$, uniform #P prediction under either promise is equivalent to $\mathsf{NP}=\mathsf{UP}$. The reverse implication uses the zero-candidate rule in Section 3.

**Signed counting.** A uniform split count implies $\mathsf{NP}\subseteq\mathsf{SPP}$. Here SPP means that a language's characteristic function is a GapP function, a difference of two #P functions. At each prefix $z$ of an NP witness, form two formulas for accepting extensions by the next bit zero and one. Let $b_z$ be the split count on that pair. Give the left edge weight $1-b_z$ and the right edge weight $b_z$. Sum the path-weight products over all accepting leaves. The sum is a GapP integer by guessing the leaf and the independent signed paths in each factor. Every dead subtree contributes zero. A live node with one live child routes weight one to that child. If both children are live their inductive values are both one and the two weights sum to one, even for large $b_z$. Thus a live root contributes one. See [Fenner, Fortnow and Kurtz](https://doi.org/10.1016/S0022-0000%2805%2980024-8) for the signed path framework. This argument alone gives no unambiguous accepting path because the weights can be negative.

**Effective negative examples.** If one can construct in deterministic polynomial time a covering list $V$ of polynomial size for the induced split count on SAT at every length, (3) gives $\mathsf{NP}=\mathsf{UP}$. Conversely if $\mathsf{NP}=\mathsf{UP}$, a split count ignoring the first input and recognizing the second unambiguously allows any single unsatisfiable example to cover all negative inputs of its length. Under a fixed encoding with a distinguished malformed negative word at every length, such lists are trivial to construct for this particular split count.

## 5. Why the covering list cannot be chosen from shape alone

### A fixed family of contradictions

Let $T$ be any deterministic polynomial-time recognizable set of negative inputs, leaving at least one negative input outside it at a given length. Starting from any split count, apply the following override.

* If the left input is in $T$ and the right is not, return one.
* If the right input is in $T$ and the left is not, return zero.
* Otherwise retain the split count.

This preserves (1) and even preserves unambiguity wherever it was required on ties. Yet every negative $u$ outside $T$ has $m(v,u)=1$ and $m(u,v)=0$ for every $v\in T$. No such $v$ covers it. In the checkpoint realization both bits are legitimate on two unsatisfiable formulas, witnessed by the two deletion ranks at $p$. Thus such behavior on ties is indeed consistent with that prediction task. In particular a predetermined polynomial-time list of syntactically obvious contradictions does not work for every split count. The argument does not prevent a list depending on the algorithm.

### This method can require linearly many examples

We strengthen the purely combinatorial obstruction. On an $n$-bit domain in which every string is a negative example, there exist polynomial-size Boolean circuits for the tie table such that **no list of $\lfloor n/4\rfloor$ examples covers the domain** under (2), for all sufficiently large $n$. The example addresses the coverage argument alone. The language in this example is trivial.

Write $N=2^n$, $d=\lfloor n/4\rfloor$. Orient each unordered pair of distinct words by a bit, and put $m(v,u)=0$ and $m(u,v)=1$ if the edge points from $v$ to $u$. Put $m(u,u)=0$. Then a chosen vertex covers itself and exactly its outgoing neighbors. We need only $2nd$-wise independent unbiased orientation bits.

For completeness, use a field of order $2^{2n}$, identifying its elements with strings of length $2n$. Encode each unordered pair by concatenating its two labels in increasing order. Evaluate a random polynomial of degree less than $2nd$ with independent uniform coefficients at each such point, and take the first coordinate of the result as the orientation bit. Interpolation gives the required independence. A fixed coefficient list and a fixed field basis with multiplication table over $\mathbb F_2$ use polynomially many bits. Evaluating a single orientation, including sorting its two endpoints, therefore has polynomial-size Boolean circuits.

Fix a candidate list $S$ of $d$ distinct words. For $u\notin S$ let $X_u$ indicate that all its edges to $S$ point out of $u$. These indicators are $2n$-wise independent, because distinct outside vertices use disjoint sets of $d$ bits. Their common mean is $\rho=2^{-d}$. Write $X=\sum_{u\notin S}X_u$ and $\mu=(N-d)\rho$. A cover requires $X=0$.

In the expansion of $\mathbb E[(X-\mu)^{2n}]$ any tuple of indices with an index occurring just once contributes zero. For $j$ distinct indices, each occurring at least twice, independence and $|X_u-\rho|\le1$ bound the absolute contribution by $\rho^j$, using $\mathbb E[(X_u-\rho)^2]\le\rho$. There are at most $(N-d)^j j^{2n}$ such tuples and $j\le n$. Thus for $\mu\ge1$,
$$
 \Pr[X=0]\le
 \frac{\mathbb E[(X-\mu)^{2n}]}{\mu^{2n}}
 \le n^{2n+1}\mu^{-n}.
$$
There are at most $2^{nd}$ candidate lists and $\mu\ge2^{n-d-1}$. The union bound is at most
$$
 n^{2n+1}\,2^{nd-n(n-d-1)}<1
$$
for sufficiently large $n$. Fix a successful coefficient list. A shorter cover could be extended to size $d$, so none exists. This proves the claim even with efficient nonuniform access to individual tie values. It gives no lower bound on advice for general unambiguous algorithms.

## 6. Comparison with ordinary isolation

With polynomial advice, exact **signed** decision of every NP language already follows unconditionally from the isolation idea of [Valiant and Vazirani](https://ics.uci.edu/~vazirani/ValVaz.pdf). We include the argument to distinguish the content of Theorem 1.

Fix an NP verifier with $s$ witness bits at length $n$. For a nonempty set $W$ of accepted witnesses, choose $j$ with $2|W|\le 2^j<4|W|$. A random affine map from $\mathbb F_2^s$ to $\mathbb F_2^j$ with independent uniform matrix and offset sends any two distinct inputs to independent uniform outputs. Given that a specified witness maps to zero, the probability that some other witness also does is at most $(|W|-1)2^{-j}<1/2$. Summing the disjoint unique-survivor events gives isolation probability at least $1/8$. Try all $j$ from one to $s+1$, each with $8(n+1)$ independent maps. The probability of missing isolation on any one input with witnesses is at most $(7/8)^{8(n+1)}<2^{-n}$. A union bound gives a polynomial-size fixed advice list good for every input at this length.

Write $a_i(x)$ for the number of accepting witnesses sent to zero by map $i$. Then
$$
 1-\prod_i(1-a_i(x))
$$
is a GapP formula with advice for the characteristic bit. On a negative input all $a_i$ vanish. On a positive input at least one factor in the product vanishes. The remaining counts can be very large, and the formula uses subtraction. Theorem 1 instead obtains a single verifier with exactly one accepting path on each positive input, assuming the nonnegative comparison procedure.

## 7. Scope

The implication from nonnegative comparison to unambiguous satisfiability uses a positive count to verify the predicate $B$ and a second comparison to absorb all multiplicities of that verification. A signed predictor alone need not admit that step. A uniform nonnegative predictor gives the signed and advice consequences above, but we have not obtained the required negative examples uniformly in general. None of these arguments resolves P versus NP.
