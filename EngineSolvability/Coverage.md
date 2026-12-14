# When can the available observations solve a problem?

## 1. The problem as an object

Use a set $X$ of possible worlds, a predicate $S$ selecting admissible worlds, a set $Q$ of binary questions, a readout $b_q(x)$, a nonnegative integer price $c_q$, and a nonempty answer set $A$. The contract is a relation $G(x,a)$ specifying which answers are acceptable in each world. The mathematical content of a problem lives in this relation. Proving a Boolean assertion, producing an admissible object and selecting a method that works uniformly are different contracts.

A solution is a finite binary tree. A node asks a question and follows the edge labeled by the observed bit. A leaf gives one answer. The price is the largest sum of question prices down any branch of the tree. A tree is correct if its returned answer is acceptable in every admissible world. For an empty branch we can always choose a single leaf.

**Coverage theorem.** If $Q$ has a finite listing, a tree exists at some finite price exactly when
$$
 \forall x\in S\quad \bigcap_{\substack{y\in S\\ b_q(y)=b_q(x)\ \forall q\in Q}}
 \{a\in A\mid G(y,a)\}\ne\varnothing .
$$
In words, all worlds with the same observable attributes must admit a common answer. Necessity follows by following identical paths. For sufficiency ask every listed question and choose one common answer in each nonempty class. Empty classes can use any answer. The world set itself need not be finite. Existence of a common output in an abstract infinite class does not automatically compute that output. The implementation below uses explicit finite classes and answer sets.

**Budget theorem.** At a state $S$ put $D(S)=0$ if some answer is good throughout $S$. Otherwise set
$$
 D(S)=\min_{q}\big(c_q+\max(D(S_{q,0}),D(S_{q,1}))\big),
 \qquad S_{q,i}=\{x\in S\mid b_q(x)=i\}.
$$
Use only questions splitting $S$ into two nonempty states. An empty minimum is infinity. Each such question strictly decreases the number of undetermined bits. A redundant question can be removed in favor of the sole reachable branch. Every remaining first question incurs its price and both subproblems must be solved. Conversely the two chosen subtrees can be joined under that question. Thus $D(S)$ is exactly the minimum worst-case price, with infinity precisely for failure of the coverage theorem.

The Lean results `EngineCoverage.coverage` and `EngineCoverage.exactBudget` prove the common-answer criterion and the equivalence between the inductive budget rules and a correct tree of bounded price. The two rules are to return a common answer immediately or pay for one question and solve both restricted problems within the remaining budget. The recurrence above computes those rules by removing redundant questions. The Lean proofs concern the abstract model. The algorithms, arithmetic and geometric translations have separate written arguments.

## 2. How to improve a failing problem

For finite $A$, call a collection of possible worlds incompatible if its sets of acceptable answers have empty intersection. Every incompatible collection contains one of size at most $|A|$. For each answer choose a world rejecting it. For each such small incompatible collection $B$ form an edge $E_B$ of all questions whose bits are nonconstant on $B$.

**Exact repair law.** A fixed set of questions suffices if and only if it meets every edge. Otherwise one incompatible collection survives in one indistinguishable class. Conversely a bad class supplies an incompatible collection of the bounded size. After accounting for currently supported questions, discard hit edges and retain only inclusion-minimal edges. The minimal extensions are exactly the minimal covers of the remaining family. An empty edge means the contract itself fails somewhere, even with full information. For a genuine partial task exclude such worlds through a justified domain restriction before applying the theorem.

Pair tests alone can be insufficient. Three worlds can have acceptable sets $\{a,b\}$, $\{a,c\}$ and $\{b,c\}$. Every pair has a choice, but the intersection of all three is empty. For single-valued decisions, pairs suffice. For any nonconstant finite repair law the [strategy construction](Strategies.md) realizes it with one hidden integer, and the [algebra construction](Graphs.md) realizes its minimum fixed information cost exponentially as a catalyst dimension.

**Transfer law.** Suppose $f$ takes original admissible worlds into model worlds. Each requested model bit must be computable by a correct tree on original worlds of price at most $p_q$. Suppose each acceptable model answer has a uniform decoder giving an acceptable original answer, with the decoder allowed the transcript it is given. Then substituting the bit trees into a correct model tree and decoding at the leaves gives a correct original solution. Its query price is at most the model price computed with $p_q$, plus any separately charged decoding cost. This follows by induction down the tree. If an answer decoder needs inaccessible data, or a reduction only preserves positive instances, this rule does not certify both answers. A one-way implication can instead justify one leaf while the other still needs a return argument.

## 3. What the executable rating measures

A portfolio supplies named Boolean problems and a Boolean expression for each acceptable answer. A decision goal produces the two complementary answers automatically. The Engine treats distinct normalized problem objects as independent unknown bits. Identical objects share a bit, including when referenced by different names. It does not infer arbitrary mathematical equivalences or assume correlations from a training set. Every actual assignment is among the modeled possibilities. Thus a successful plan is sound, while an uncovered cell may be impossible for deeper mathematical reasons. Recognizing a new equivalence can remove a conflict.

Only questions with a sufficient decision theorem recognized by the corresponding module are available to the guaranteed plan. For an opaque question the application supplies its meaning and the calculus leaves both truth values possible. A diagnosis of missing coverage does not assert undecidability. It gives a concrete counterexample to the claimed uniform guarantee under these observations. The procedure also computes all minimal sets of missing questions that would suffice if they became available. Those hypothetical questions are never used to assert a checked result.

The price is an abstract price per requested answer. By default each question costs one unit. Structural analysis is outside the charge and can itself reveal outcomes, particularly in geometric rank tests. Optimality is relative to the specified observation game. It gives no lower bound for arbitrary mathematical algorithms. A proof of termination in this model allows unbounded time, space and exact integer size. Runtime limits, unsupported inputs, exceptions and interrupted searches confer no mathematical conclusion.

For $n$ distinct questions there are $2^n$ Boolean worlds and at most $3^n$ states obtained by fixing any subset of bits. The reference planner uses bit masks, checks every returned branch, and caps explicit portfolios at 12 questions. A single question may itself contain thousands of graph variables or arbitrarily many integer quantifiers. The replay procedure uses only the queried evidence and checks that every compatible completion accepts the reported answer. No optimality computation is needed to check that answer.

For example, the goal `if C then L else R` with independent question prices $1,4,4$ has worst-case cost five. Asking $C$ first suffices. One must distinguish completions differing on the selected expensive bit, and asking an expensive bit first risks having to ask both. A fixed nonadaptive set must contain all three questions and costs nine. The minimum fixed extension and minimum adaptive price are different quantities.

