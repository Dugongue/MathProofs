# A weighted boundary test for sparse implication systems

Let $\mathcal C$ be the family of models of implications $B_i\Rightarrow h_i$ on a finite ground set $V$, where $h_i\notin B_i$. A set is a model if it contains $h_i$ whenever it contains $B_i$. The complements of models form a union-closed family $\mathcal F$. This setting includes every union-closed family containing the empty set, by imposing all implications true in its intersection-closed complement family. Indeed the smallest model forced above a set is the intersection of all closed supersets. We work on the actual union of $\mathcal F$.

**Theorem 1.** Suppose there is a nonempty presentation with each scope $S_i=B_i\cup\{h_i\}$ of size $k\ge3$. Suppose distinct intersecting scopes have intersection size at most $b$ (including pairs of distinct rules with coincident scopes), and each scope intersects at most $D$ others. If
$$
 D\le 2^{k-b}/4,\qquad 1\le b\le k,
$$
then the mean size in $\mathcal F$ is strictly greater than $|V|/2$. In particular some element occurs strictly more than half the time. Neither the number of rules nor the number of coordinates is bounded.

More generally, the following criterion permits mixed widths, selected coordinates, and dense overlap whenever the forbidden assignments disagree. It uses only a chosen implication presentation.

## 1. Boundary accounting

For a nonmodel $Z$ let $J(Z)$ index its violated rules. Put $T(Z)=\bigcap_{i\in J(Z)} B_i$. Write $w(U)=\sum_{u\in U}w_u$ for nonnegative weights. Define $R(Z)$ as the elements of $T(Z)$ which are not heads of any rule with body contained in $Z$. Let $A(Z)$ be the elements $x\notin Z$ with $Z\cup\{x\}$ a model. This last set is empty unless all violated rules have the same head, in which case it is contained in that singleton. Then
$$
 \sum_{F\in\mathcal F}(2w(F)-w(V))
 =\sum_{Z\notin\mathcal C}\big(w(R(Z))-w(A(Z))\big).
$$
Indeed cube edges internal to the models cancel in the left sum. Deleting a point from a nonmodel must destroy every violated body and must avoid creating a new violation at the deleted point. These are exactly the tests for $R(Z)$. The other direction gives $A(Z)$.

In the presentation by all valid implications one has $R(Z)=T(Z)$. If $y\in T(Z)$ were forced by $D\subseteq Z\setminus\{y\}$, then for a violated rule $B\Rightarrow h$ the valid rule with body $D\cup(B\setminus\{y\})$ and head $h$ would be violated while omitting $y$. Consequently a negative unweighted contribution requires a nonmodel with a single missing closure point and no common element in its violated bodies. This last description concerns the saturated presentation. The estimates below apply directly to sparse presentations.

## 2. A local quantitative criterion

Write $E_i$ for the event that a uniformly random subset violates rule $i$. It prescribes a pattern of ones on $B_i$ and zero on $h_i$. Let $\Gamma(i)$ index the other scopes meeting $S_i$. Suppose numbers $0<x_i<1$ satisfy
$$
 2^{-|S_i|}\le x_i\prod_{j\in\Gamma(i)}(1-x_j).
 \tag{1}
$$
Let $L_i$ be the event of avoiding all violations with scopes disjoint from $S_i$. Define $a_i=2^{-|S_i|}\Pr(L_i)$. For $y\in B_i$, consider the pattern $P_{iy}$ on $S_i$ obtained by changing the bit of $y$ in $E_i$ to zero. Put
$$
 q_{iy}=\sum_{\substack{j\in\Gamma(i)\\
 E_j\text{ agrees with }P_{iy}\text{ on }S_i\cap S_j}}
 2^{-|S_j\setminus S_i|}
 \prod_{\substack{\ell\in\Gamma(j)\\ S_\ell\cap S_i=\varnothing}}
 (1-x_\ell)^{-1}.
 \tag{2}
$$
Here agreement refers to the prescribed bits, independently of all other rules.

**Theorem 2.** With $s_i(y)=|\{j:y\in B_j\}|$, one has
$$
 2^{-|V|}\sum_{F\in\mathcal F}(2w(F)-w(V))
 \ \ge\ \sum_i a_i
 \left(\sum_{y\in B_i}
 \frac{w_y}{s_i(y)}(1-q_{iy})_+-w_{h_i}\right).
 \tag{3}
$$
One may replace $s_i(y)$ by any upper bound on the number of rules simultaneously violated at a set with $y$ in their bodies, **including rule $i$ among the violations**. In particular one may use one if such simultaneous violations are impossible.

*Proof.* The elementary conditional estimate behind (1) is
$\Pr(E_j\mid\bigcap_{\ell\in U}\overline E_\ell)\le x_j$ for $j\notin U$. Induct on $|U|$, first conditioning on the nonneighbors of $j$ in $U$, which leaves $E_j$ independent, then bounding the probability of avoiding the remaining neighbors below by the product of their $1-x_\ell$ using the induction hypothesis. This also proves positivity of all conditioning events.

The negative boundary from a violated rule $i$ repaired by adding its head has probability at most $a_i$, since all disjoint scopes must be satisfied. For the positive boundary fix $E_i$ and $L_i$, an event of probability $a_i$. Delete $y\in B_i$. The new assignment satisfies $i$ and all disjoint rules. For a neighbor $j$ agreeing with the resulting pattern, its remaining prescribed bits have probability $2^{-|S_j\setminus S_i|}$ before conditioning on $L_i$. To condition on $L_i$, first impose its exclusions disjoint from $S_j$, which do not affect those bits, then divide by the lower bound on the conditional probability of the remaining exclusions from (1). All exclusions in $L_i$ ignore the bits on $S_i$. This proves (2) as a union bound for failure. Successful repairs can be counted under several violated rules, and division by the stated multiplicity counts each edge at most once. This proves (3). $\square$

## 3. Removing the multiplicity loss

For each $i$ let
$$
 Q_i=\sum_{j\in\Gamma(i)}
 2^{-|S_j\setminus S_i|}
 \prod_{\substack{\ell\in\Gamma(j)\\ S_\ell\cap S_i=\varnothing}}
 (1-x_\ell)^{-1}.
$$
Under $E_i,L_i$ require that **no** neighbor $j$ has its forbidden bits realized on $S_j\setminus S_i$. This one event, of conditional probability at least $(1-Q_i)_+$ by the preceding argument, simultaneously guarantees that only $i$ is violated and that every body deletion repairs it. The witnesses for distinct $i$ are disjoint. Hence the right side of (3) may alternatively be replaced by
$$
 \sum_i a_i\big((1-Q_i)_+w(B_i)-w_{h_i}\big).
 \tag{4}
$$
In particular if every bracket is nonnegative and one is positive then some positive-weight point is strictly abundant. A weighted average of the coordinates gives this conclusion directly.

For Theorem 1 use $x_i=2^{1-k}$. Then
$$
 (1-x_i)^D\ge1-Dx_i\ge 1-2^{-b-1}\ge3/4.
$$
Thus (1) holds and $Q_i\le (4/3)D2^{b-k}\le1/3$. For unit weights every bracket in (4) is at least $2(k-1)/3-1>0$. This proves the theorem.

These criteria do not control arbitrary high overlap. For example, many distinct bodies of size $k-1$ sharing $k-2$ fixed elements and having a common head defeat the bound on $Q_i$ even though every violated body then contains the same fixed elements. The exact boundary identity and the sparse estimates exploit different features of a presentation.
