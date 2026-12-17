# Optimal strategies for the Universal Engine

### Finite axioms, finite counterexamples and the limits of effective discovery

**Main result.** Suppose observations and answer validity are first-order formulas. If every complete observation record has a common correct answer, some finite decision tree works. For a finite answer set and finitely many affordable questions at each price, the optimum has two finite witnesses. One is a tree justified by finitely many axioms. The other is a set of worlds on which every cheaper tree fails. Both witnesses preserve the *exact* optimum. A dimension argument bounds the second witness by counting affordable **subsets** of questions, irrespective of the order in which they are asked.

The distinction between existence and discovery matters. Enumerating proofs eventually finds a correct strategy under the stated effectiveness assumptions. Finding a certified optimum requires additional information. We give sufficient conditions, explicit search bounds, and a sharp obstruction even when a working strategy is supplied.

## 1. The Engine contract

A world $x$ answers a question $q$ by a bit $r_q(x)$. The nonempty answer set is $A$, and $G_a(x)$ means that answer $a$ is valid. Several answers may work. A leaf returns one answer at price zero. An internal node asks $q$ and pays

$$
c_q+\max\{p(t_0),p(t_1)\},
$$

where $c_q$ is a natural number. Prices include both branches, even on impossible paths. Write $V(S)$ for the least price of a finite tree correct throughout $S$, with value $\infty$ if none exists. In particular $V(\varnothing)=0$.

This is the mathematical contract of **EngineCoverage**. Its **exactBudget** identifies $V(S)\le b$ with **Feasible** at budget $b$. Its **scan** realizes a fixed sufficient list at the sum of its prices. Its **indistinguishable** says that worlds agreeing on all questions reach the same leaf.

For the logical application take $S$ to be all models of a theory $T$, with assignments where needed. Use one fixed language, and formulas for every bit and every validity predicate. Entailment ranges over all such models. Restricting to finite structures or a single intended structure would require a separate compactness argument.

## 2. From full information to a finite strategy

Assume

$$
\forall x\in S\ \exists a\in A\ \forall y\in S,\qquad
(\forall q,\ r_q(x)=r_q(y))\ \Longrightarrow\ G_a(y).
\tag{1}
$$

The order of quantifiers is essential. Two worlds with the same record might individually admit answers yet have no answer in common.

**Theorem 1.** Condition (1) is equivalent to $V(S)<\infty$. Moreover there are finite sets of axioms, questions and answers supporting a strategy on every model of those axioms.

**Proof.** Necessity follows from indistinguishability. For sufficiency fix $x$ and a witnessing $a$. Take the signed question formulas true at $x$. Their union with $T$ and $\neg G_a$ is inconsistent. Logical compactness gives a finite conjunction $P_x$ of those literals and finite $B_x\subseteq T$ such that $B_x\models P_x\to G_a$.

The conjunctions cover $S$. Apply compactness again to $T$ together with their negations. Finitely many $P_1,\ldots,P_k$ cover all models of some finite $B_0\subseteq T$. Put $B=B_0\cup\bigcup_i B_i$. Ask the union $F$ of the questions appearing in these tests, and return the answer of the first matching test. Use an arbitrary default on uncovered records. This includes the case of inconsistent $T$. The Engine's scan gives

$$
V(S)\le V(\operatorname{Mod} B)\le U=\sum_{q\in F}c_q .
$$

This is the direct specialization of **finite_theory_panel** in LogicCompactness followed by **scan** and **exactBudget**. The argument above also shows how to retain the supporting axioms. $\square$

For any fixed correct tree, let $P_\ell$ be the conjunction of the signed bits on the path to leaf $\ell$. Each leaf satisfies $T\models P_\ell\to G_{a_\ell}$. First-order completeness supplies a finite deduction, including for unreachable leaves. The union of the axioms used across all leaves is finite. Applying this observation to a *minimum-price* tree gives a finite $B_*\subseteq T$ with

$$
V(\operatorname{Mod} B_*)=V(S).
\tag{2}
$$

Indeed the tree still works on the enlarged class, and enlarging a class cannot decrease its optimum. The first scan need not itself be optimal.

## 3. A finite witness against all cheaper strategies

For a budget $b$ suppose $Q_b=\{q:c_q\le b\}$ is finite, and $|A|=k<\infty$. Define

$$
\mathcal D_b=\{J\subseteq Q_b \mid \sum_{q\in J}c_q\le b\},
\qquad D_b=|\mathcal D_b|.
$$

The empty subset counts. Let $d_b$ be the dimension over the rationals of the span on $S$ of the functions $m_J(x)=\prod_{q\in J}r_q(x)$ for $J\in\mathcal D_b$. In particular $d_b\le D_b$. Logical dependencies among the bits can reduce the dimension.

**Theorem 2 (rank bound).** If $V(S)>b$, some $W\subseteq S$ satisfies

$$
V(W)>b,\qquad |W|\le 1+(k-1)d_b\le 1+(k-1)D_b .
\tag{3}
$$

The statement holds for arbitrary worlds, including zero-price questions under the finiteness assumption.

**Proof.** Repeated questions on a path can be removed by following the already known branch. This preserves every run and cannot increase price. There are finitely many reduced trees at budget $b$, since their depth is at most $|Q_b|$. Pick one failing world per tree and delete worlds until the obstruction $W$ is inclusion-minimal.

For each $w\in W$, choose a tree $t_w$ of price at most $b$ correct on $W\setminus\{w\}$. It must fail at $w$. Its error indicator restricted to $W$ is therefore the coordinate vector $e_w$.

Write $f_a(x)=1-G_a(x)$, identifying truth with one. For any reduced tree let $p_a$ indicate that it returns $a$. Each $p_a$ is a sum of leaf indicators, each a product of factors $r_q$ or $1-r_q$. Expansion uses only affordable subsets because prices are nonnegative. Thus each $p_a$ belongs to the span defining $d_b$.

Fix a reference answer $a_0$. Since the $p_a$ sum to one, every error function has the form

$$
f_{a_0}+\sum_{a\ne a_0}(f_a-f_{a_0})p_a .
$$

All errors therefore lie in a linear space of dimension at most $1+(k-1)d_b$. Restriction to $W$ cannot increase dimension. The $|W|$ coordinate vectors are independent, proving (3). $\square$

For $m$ unit-price questions, $D_b=\sum_{j=0}^{\min(m,b)}\binom mj$. For example, at depth two and two possible answers the bound is $2+m+\binom m2$. This counts neither tree shapes nor permutations of tests. The same proof permits replacing $k-1$ by the dimension of the span of the differences $f_a-f_{a_0}$ on $S$.

**Sharp leading term.** Fix a positive integer $b<m$. Allow only $m$ unit-price coordinate tests. The worlds are the all-ones vector, labelled one, and all vectors of weight exactly $b$, labelled zero. Along the all-ones path any tree of depth at most $b$ sees ones on at most $b$ coordinates. Some weight-$b$ vector contains those coordinates, so this tree fails. But remove any weight-$b$ vector of support $J$, and the conjunction of the $b$ coordinates in $J$ is correct on the remaining worlds. Remove the all-ones vector instead and the constant zero answer works.

Thus the entire set of $1+\binom mb$ worlds is a minimal obstruction. For fixed $b$ its size divided by the universal binary bound $1+\sum_{j=0}^b\binom mj$ tends to one as $m$ grows, because all lower binomial terms have smaller degree in $m$. The leading coefficient cannot be improved in general.

**Exact sandwich.** If (1) holds and $v=V(S)>0$, use (3) at $b=v-1$ and (2) to obtain

$$
W\subseteq S\subseteq\operatorname{Mod} B_*,
\qquad V(W)=V(S)=V(\operatorname{Mod} B_*)=v .
$$

For $v=0$ take $W=\varnothing$. The lower witness involves finitely many worlds, each of which may be infinite. A list of hypothetical bit patterns without evidence of realizability would not certify the lower bound.

**Relation to other Engine bounds.** The Engine's **finiteBudgetCompact** also yields a finite lower witness when the question and answer spaces are compact, bit fibers are open in the question, validity is closed in the answer, and positive integer prices have open superlevel sets. Its conclusion at $v-1$ suffices even for infinite menus. Formula (3) adds a size bound under different assumptions.

For comparison, suppose any family of worlds with no common answer has a subfamily of size at most $h$ with that property. Finite answers give $h\le k$ by choosing a counterexample per answer. On remaining menu $R$ a refinement of **adaptiveHelly** is

$$
H(R,b)=\max\left\{h,\sum_{q\in R,\ c_q\le b}
H(R\setminus\{q\},b-c_q)\right\}.
$$

If no question is affordable, use the common-answer obstruction. Otherwise, for each possible root at least one branch fails at its residual budget with that question removed. Take the union of one recursive obstruction per root. A constant answer would solve each such obstruction, so it too is excluded. This proves the bound by induction on $|R|$. Removing a used question also handles zero prices. Whenever both bounds apply, take the smaller.

## 4. Extracting an optimum with explicit bounds

Assume a known feasible upper bound $U$, a complete finite list $Q_U$ of all questions costing at most $U$, and a finite nonempty answer list. Let $m=|Q_U|$. Assume we can decide for each signed partial record $p$ and answer $a$ whether

$$
T\models P_p\to G_a.
\tag{4}
$$

This is a decision about a whole branch. A single model satisfying the implication does not suffice. The bounds below count such decisions separately from the cost of making them.

A state $p$ assigns bits on a subset $J$ of the menu with $c(J)=\sum_{q\in J}c_q\le U$. Its remaining allowance is $u=U-c(J)$. Let $L(p)$ consist of the answers passing (4). Define the truncated value $C(p)$ by

$$
C(p)=
\begin{cases}
0 & L(p)\ne\varnothing,\\
\displaystyle\min_{\substack{q\in Q_U\setminus J\\ c_q\le u}}
\left(c_q+\max_{i\in\{0,1\}} C(p\cup\{q=i\})\right)
& L(p)=\varnothing .
\end{cases}
\tag{5}
$$

An empty minimum is infinity. An inconsistent record accepts every answer.

**Theorem 3.** The root value is $V(S)$. Selecting a passing answer in the first case and a minimizing question in the second, recursively on both branches, extracts an optimal strategy.

**Proof.** At each state the value is the least additional price of a correct continuation within its allowance, or infinity if none exists. Induct on the number of unused questions. A common answer gives a zero-price continuation. Otherwise a reduced continuation must ask an unused affordable question and solve both children within their allowances. Conversely the two child witnesses at any finite candidate glue into a legal tree. Removing repeated tests justifies restriction to unused questions even when some tests are free. The root loses no optimum because a strategy of price at most $U$ exists. $\square$

**Explicit bounds.** Each signed state depends only on the assigned subset and its bits. Let

$$
N_U=\sum_{J\in\mathcal D_U}2^{|J|},\qquad
E_U=\sum_{J\in\mathcal D_U}2^{|J|}
\left|\{q\in Q_U\setminus J:c(J)+c_q\le U\}\right|.
$$

Sharing identical states uses at most $N_U\le 3^m$ values, $kN_U$ branch decisions and $E_U$ candidate-root comparisons up to a constant factor. For $m>0$, $E_U\le m3^{m-1}$ by fixing the next question and leaving it unassigned. For unit prices,

$$
N_U=\sum_{j=0}^{\min(m,U)}2^j\binom mj .
$$

For any known upper bound on the cost of (4), multiplying it by $kN_U$ bounds the logical decision work. These counts exclude representation and indexing costs. The extracted policy can store one chosen move per state. Unfolding it has at most $2^{d+1}-1$ nodes, where $d=\max_{J\in\mathcal D_U}|J|$. If every price is at least $\delta>0$, then $d\le\lfloor U/\delta\rfloor$.

**A certificate that can omit unused states.** For a positive claimed optimum $v$, give a correct tree at $v$ with its leaf deductions. To refute $v-1$, supply realized worlds as in (3). On this finite set record a counterexample to each constant answer and, for each affordable unused question, one bit whose child is recursively refuted at the residual budget. A refusal at a child concerns only the worlds with that bit. Induction proves that no root succeeds. Identical signed records can share a refutation. The number of distinct lower states is bounded by $N_{v-1}$, with the menu restricted accordingly. This yields a checkable certificate whenever the realizability evidence is checkable. A full optimality table is unnecessary.

## 5. Exactly what can be discovered

**Positive discovery.** Suppose $T$ is computably enumerable, questions and answers have effective enumerations, their formulas are given effectively, and prices are computable natural numbers. For each candidate finite tree consider finite deductions of all its leaf implications. A use of an enumerated axiom can carry its enumeration stage. Interleave the searches so that every finite certificate is eventually examined. Soundness validates every success. Completeness and Theorem 1 guarantee success exactly under (1).

For a fixed effective presentation with checkable axiom-stage witnesses, the first success supplies $U$ and finite supporting axioms. Continuing to retain the least price proved so far eventually gives the optimum, since a proof for an optimum occurs at a finite stage. After the first success there are at most $U$ strict price improvements. This bounds the number of improvements, not the waiting time until the last one.

**Recognizable optimality.** For finite answers, effectively listable complete finite price sublevels, and decidable (4), Theorem 3 terminates after the first success. An alternative sufficient hypothesis is effective enumeration of sound realizable finite world records covering every realized pattern on any given finite menu and all the validity bits. Indeed a failure of (4) is then witnessed by such a record, while success is witnessed by a deduction. Running the two searches fairly decides (4). Equivalently one can search directly for a matching tree and finite lower certificate. Neither approach presupposes a decision procedure for arbitrary sentences outside this fragment.

**A finite observational quotient.** If there are $n\ge1$ full observation records on $S$, condition (1) gives a further bound. Whenever two records remain, some question distinguishes them. Both children then contain fewer records. Induction gives depth at most $n-1$ and at most $n$ leaves. If every needed split can be made at cost at most $C$, the price is at most $C(n-1)$. If every surviving set of $s>1$ records permits a split with both sides of size at most $\lceil s/2\rceil$, the depth drops to $\lceil\log_2 n\rceil$. Conversely $n$ worlds with pairwise disjoint valid answer sets require $n$ different leaves, hence that much depth. Distinct records alone do not force different answers.

**Why the global assumptions matter.** Optimizing only the questions used by the first proof can miss a cheaper question elsewhere. Even one expensive question and one cheap question expressing the same bit demonstrate this. A finite list of questions is sufficient for exact optimization only with a reason that omitted questions cannot improve the optimum.

## 6. Three barriers to stronger discovery claims

These are mathematical reductions. They require no experimental search.

**Existence can encode halting.** Fix a machine $e$ on blank input. Use independent propositional atoms $P,R_0,R_1,\ldots$ as nullary relations. Include the axiom $R_n\land P$ exactly if $e$ first halts at step $n$. Axiom membership is uniformly decidable by bounded simulation, and the theory is consistent. With no questions and one answer valid exactly when $P$ holds, a correct strategy exists exactly if $e$ halts. Thus positive discovery is as hard as the halting problem, even here. Axiom membership and consequence decision are different requirements.

**Even a known bound does not make optimality recognizable.** Add an independent bit $B$ as a unit-price question and two answers valid under $P\lor B$ and $P\lor\neg B$. Asking $B$ always works. The optimum is zero if $e$ halts and one otherwise. A uniform extractor of an optimal tree on these promised-solvable instances would decide halting.

The gap persists for positive optima. Require the answer also to predict an independent bit $C$ accessible at price one, and price $B$ at an integer $M$. When $P$ is forced the optimum is one. Otherwise restrict to worlds with $P$ false. Both independent bits must be determined, forcing price $1+M$, which querying both attains. Choosing $1+M$ above any proposed fixed approximation factor rules out a uniform guaranteed approximation of that factor under these general assumptions.

**No computable a priori price bound from the presentation alone.** Use atoms $Z,B_0,B_1,\ldots$, questions $B_n$ of price $n+1$, and two answers predicting $Z$. Include $Z\leftrightarrow B_n$ exactly if $e$ first halts at step $n$. If it halts then the optimum is $n+1$. All cheaper observations together leave two worlds agreeing on them and disagreeing on $Z$. If it never halts there is no solution. A total computable upper bound valid on all solvable presentations would bound the halting time of every halting machine from its description and hence decide halting. Here the price sublevels themselves are effectively finite.

## 7. An exact separation between scanning and adapting

Let $d\ge1$. A world contains $d$ address bits and $2^d$ independent data bits. The desired answer is the data bit at the given address. Questions read individual bits at unit cost.

A fixed scan must include every data bit, since an omitted bit can be selected by the address. It must include every address bit, since two addresses differing only there can hold opposite data. Its optimum is $d+2^d$.

An adaptive tree reads the address and then the indicated bit, at price $d+1$. To prove optimality, write the target as the multilinear polynomial

$$
\sum_{z\in\{0,1\}^d} y_z
\prod_{i:z_i=1} x_i
\prod_{i:z_i=0}(1-x_i).
$$

The coefficient of $y_{(1,\ldots,1)}x_1\cdots x_d$ is one. Multilinear representation on the Boolean cube is unique, as follows by restricting one variable successively to zero and one and inducting. A tree of depth $t$ gives degree at most $t$ by expanding its accepting paths. Hence depth at least $d+1$ is necessary. The same path expansion powered the lower-witness bound in Theorem 2.

This example explains why the finite panel is a starting point. The passage to adaptive strategies can save exponentially many observations even when the panel is already the smallest possible fixed scan.

## Mathematical provenance

The logical ingredients are compactness and completeness as developed in [aiju's EFOC proof](https://gist.github.com/aiju/ae2fff70177953ce036aaeaac15880ef/5177706d7f1b32b01b830a5f1cd8e341600eff38). The Engine interface comes from EngineCoverage and the compactness, budget and Helly results of the UEGeo1216 series. LogicCompactness supplies the finite theory and observation reduction. The arguments here are mathematical proofs with no formal verification claim.
