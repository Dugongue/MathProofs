# The first ordinal that suffices

Use the [definitions and coding](Basis.md). A countable well-order is given by a domain in the natural numbers and a comparison table. Empty orders are allowed. We measure the amount of order needed to settle an entire sequence of binary questions without using information hidden in one particular presentation.

For a countable ordinal $\alpha$ let $\mathcal C_\alpha$ consist of the sets $A$ admitting two fixed analytic predicates $P_i(n,L)$, $i=0,1$, with the following properties on **all** well-orders $L$.

* Truth persists under order embeddings. The two answers are disjoint.
* For every presentation of length at least $\alpha$ and every $n$, the predicate for the correct bit holds.

This implies soundness even below the threshold. Any two countable well-orders embed into a common longer one. Mutual embeddability also gives invariance under change of presentation. Denote by $\kappa_X$ the supremum of the order types computably presented relative to $X$.

## Three laws

1. The union of the classes is exactly $\Delta^1_2$ on integers. More precisely, the **first** stage containing all those sets is
   $$
   \delta=\sup\{\operatorname{otp}(L):L\text{ has a }\Delta^1_2\text{ presentation}\}.
   $$
   This is countable and has no $\Delta^1_2$ presentation.
2. If $X\in\mathcal C_\beta$ and $\beta<\kappa_X$, then
   $$
   \mathcal C_\alpha=\Delta^1_1(X)\quad(\beta\le\alpha<\kappa_X),
   \qquad
   \mathcal C_{\kappa_X}=\Delta^1_1(H(X)).
   $$
   The jump is strict. The equality at the endpoint needs only $X\in\mathcal C_{\kappa_X}$.
3. At every countable $\alpha$ there is a dichotomy. Either some member computes a presentation of $\alpha$, in which case the class is $\Delta^1_1(X)$ for such a member $X$, or the class is closed under the hyperjump and cannot be $\Delta^1_1(Y)$ for any $Y$.

In particular the first threshold for the hyperjump of the computable sets is exactly the supremum of computably presentable order types. The same threshold conclusions for recovery of the digits of a probability follow by using $p_A$ from [Basis](Basis.md).

## Substitution and the endpoint

The class $\mathcal C_\alpha$ is closed under $\Delta^1_1$ substitution. If $X$ belongs, existentially guess its full bit table and all the analytic witnesses for the proposed answers at $L$. A false table cannot pass, and for long enough $L$ the true table does pass. Apply the two analytic descriptions relative to the guessed $X$. This retains monotonicity and disjointness. It includes ordinary Turing reductions.

Conversely, for $\alpha<\kappa_X$ fix one $X$-computable order of length at least $\alpha$. Substituting it shows $\mathcal C_\alpha\subseteq\Delta^1_1(X)$. Every smaller order type occurs as an initial segment, and adjoining a last element shows the supremum is never attained. These observations prove the interval assertion.

For a well-founded tree order its nodes with proper extensions first, using the usual numerical comparison at the first different digit otherwise. This is a well-order. An infinite decreasing sequence would eventually stabilize at its first digit, then at its second, and so on, producing an infinite branch. At each step the exact shorter prefix can occur only once. This order gives decreasing labels along tree edges.

If $X\in\mathcal C_\alpha$ and $\alpha\ge\kappa_X$, recover its table as above. To recognize a positive bit of $H(X)$ give a path. For a negative bit label all tree nodes by elements of $L$ decreasing strictly along each edge. The node order just constructed has an $X$-computable presentation on a well-founded instance. Thus all true negative answers have labels once $|L|\ge\kappa_X$. This proves $H(X)\in\mathcal C_\alpha$.

The oracle $H(X)$ computes a presentation of $\kappa_X$. It decides which programs present $X$-computable well-orders, since failure is analytic in $X$. Sum the valid orders in program order. Each finite partial sum is an $X$-computable order type and these sums are cofinal. The hyperjump also computes $X$ by applying its path test to single bits. Consequently $\kappa_X<\kappa_{H(X)}$. Applying the interval argument at the endpoint proves the second equality. Strictness follows by the analytic diagonal argument in [Basis](Basis.md). If there is no member computing a presentation of $\alpha$, every member has $\kappa_X\le\alpha$, proving the other side of the dichotomy.

## Simultaneous certification

For $A\in\mathcal C_\alpha$ the assertion that bit $n$ is $i$ is equivalent to

$$
\exists L\quad [ L\text{ is a well-order and }P_i(n,L)] .
$$

Well-foundedness is coanalytic, so both answers are $\Sigma^1_2$. Conversely let $A$ have two such definitions. One real $x$ can give the entire proposed bit table with the existential witnesses for its answers. The remaining condition is coanalytic, since one real can challenge any entry. Write this condition as well-foundedness of a tree $T(x)$ with continuous effective node tests, using [Basis](Basis.md). A good $x$ exists and all good $x$ have the same bit table.

For a given order guess $x$ and a labeling of $T(x)$ strictly decreasing along edges. Read the relevant bit. This is analytic in the order. It has all the required properties, with one sufficient ordinal given by the node order of any good $x$. The remaining issue is to bound that ordinal by $\delta$.

### Choosing a witness of controlled complexity

Here is a proof of the coanalytic singleton selection needed for that bound. Give every tree a root. In a well-founded tree the rank of a node is the supremum of the successor ranks of its children, zero at leaves. Give absent nodes rank zero. Among good $x$ minimize lexicographically the list

$$
\text{root rank},\ x(0),\ \text{rank at }s_0,\ x(1),\
\text{rank at }s_1,\ \ldots
$$

where $s_j$ lists the nonroot nodes of the ambient tree. Minimize each coordinate among witnesses attaining the earlier finite segment. The chosen digits define a limit $x_*$. Node membership is continuous. On any edge of $T(x_*)$ the selected ranks strictly decrease, since both ranks and membership hold together for sufficiently long finite choices. Thus the tree is well founded and its actual ranks are at most the selected ranks by induction. A first strict decrease would contradict the minimization. This proves existence and uniqueness.

The selected singleton is coanalytic. For well-founded rooted trees $S,T$, the inequality of their root ranks in that order is witnessed by a root-preserving map sending children to children, with identifications allowed. A child of $S$ has rank strictly below the rank of $T$, so there is a child of $T$ of sufficient rank. Iterate. Conversely such a map into a well-founded tree forces well-foundedness and the inequality by induction. Strict comparison is witnessed by mapping into a child subtree. Use a leaf for an absent node. Given a good candidate, a smaller competitor is therefore witnessed analytically by the first differing coordinate, maps both ways for preceding rank equalities and the indicated strict comparison when needed. Root comparison already forces the competitor to be good. Goodness and absence of such a competitor form a coanalytic predicate.

Each digit of $x_*$ thus has a $\Delta^1_2$ graph, by existentially presenting the unique good minimum for either answer. Arithmetic operations in this real still give $\Delta^1_2$ predicates, using the same certificate. Its tree node order has a $\Delta^1_2$ presentation, so the earlier labeling proof works below $\delta$. In fact the real $x_*$ itself belongs to a class strictly before $\kappa_{x_*}$ by applying the labeling proof to the coanalytic singleton predicate.

### Minimality

There are only countably many descriptions. Appending a last element preserves $\Delta^1_2$ presentability, so $\delta$ is countable and unattained. For $\alpha<\delta$ take a $\Delta^1_2$ code $X$ of a longer order. Every member of $\mathcal C_\alpha$ is $\Delta^1_1(X)$, whereas $H(X)$ is not. Yet $H(X)$ is $\Delta^1_2$. Indeed certify the full table for $X$ as above. For each bit of $H(X)$ either give a path or demand that no path exists, both permitted within the existential-universal prefix. Hence no smaller stage suffices.
