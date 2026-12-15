# Computing sufficient budgets from finite mixed codes

This gives explicit constants for the [hierarchical matching theorem](Separation.md), applies it to both [rational constructions](Arith.md), and gives a finite search that also works with imperfect codes. All rates and charges are in bits. Write $q$ for the order of the graph and $L=\max(1,\lceil\log_2 q\rceil)$.

## 1. A quantitative rule

Use the components, blocks and probabilities of the matching theorem. Let $r=\sum_j d_j$ be the total number of roles. A **sufficient budget** for log-rate error $\epsilon$ means a bound on total tree charge divided by length allowing reward per letter within $\epsilon$ of $\log_2\Theta(G)$. In the entropy case one budget works for every positive error. For rational $0<\epsilon\le1$ take

$$
 B_{\rm ent}=64rL,\qquad
 n=\text{least power of two at least }(8rL/\epsilon)^2 .
$$

For each dyadic $t<n$ put

$$
 u_t=\min\{t,\lceil 2r\sqrt{t\lceil\log_2(8rn)\rceil}\rceil\},\qquad
 B_{\rm rank}=\sum_{t=1,2,4,\ldots,n/2}
 \frac{\min\{Lt,\ r\lceil\log_2(t+1)\rceil+Lu_t\}}{t}.
$$

These bounds use just integers and rationals, including integer square root with rounding up. The rank rule works over any field.

**Proof.** Let $N_a$ count role $a$ in a size-$t$ subtree, with mean $m_a$. In a block of $d$ roles the unused count is at most $2d\max_a|N_a-m_a|$, with the maximum inside that block. For a uniform bound using only the total role count, use instead

$$
 U_t\le 2r\max_a |N_a-m_a| .
$$

Consequently $\mathbb E U_t\le 2r\sqrt t$ since the expected sum of squared deviations is at most $t$ (the multinomial variances sum to at most $t$). All probabilities here include the random role maps until we fix them.

For entropy, the expected transcript entropy is at most $r\log_2(t+1)+2rL\sqrt t$. The first term is bounded by $2r\sqrt t$ for $t\ge1$. Summing after division by $t$ over dyadic sizes gives less than $14rL$ since $\sum_{k\ge0}2^{-k/2}<3.5$. Use Markov's inequality on this average charge and the expected root leftovers to choose maps with charge per letter at most $56rL$ and expected root leftovers at most $8r\sqrt n$. The reward loss per letter is then at most $8rL/\sqrt n$. The same budget works for the [classical information model](Comb.md) since measured mutual information across each cut is at most the pure-state cut entropy, and the rewards agree on code laws.


For rank, let $a=\lceil\log_2(8rn)\rceil$. Hoeffding's inequality for each count gives

$$
 \Pr\{U_t>u_t\}\le 2r\exp(-2a)\le 2r/(8rn)^2.
$$

Require every nonroot subtree to pass its threshold, and require $U_n\le4r\sqrt n$ at the root. By a union bound over fewer than $2n$ subtrees and Markov at the root, the joint passing probability exceeds $1/4$. Fix maps with passing probability at least $1/4$. For a component string $s$ that passes, its payload size is at least

$$
 2^{-4rL\sqrt n}\prod_{\ell=1}^n\lambda_{s_\ell}
 =2^{-4rL\sqrt n}\Lambda^n\Pr\{s\}.
$$

Thus the retained support has log rate at least $\log_2\Lambda-4rL/\sqrt n-2/n$. Counting the possible lists gives at most $(t+1)^r q^{u_t}$ transcripts per cut. The unrestricted row count is at most $q^t$. The rank formula follows, and splitting the dyadic sum at $t=4r^2a$ gives $O_{r,L}(1+\log\log(4/\epsilon))$.

To return rational approximations at the scale of [problem 275](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json), use $\epsilon=2^{-s}/(2q)$ for requested absolute error $2^{-s}$ on capacity. Indeed $2^x$ has derivative at most $q$ up to $\log_2 q$. This leaves half the tolerance for rounding the exponential of the achieved log rate. In the exact mixed setting one may simply approximate $\Lambda$ directly. If an actual code is wanted, finite enumeration over maps, matches and strings suffices given algebraic input data. Alternatively enumerate codes of length $n$ and test the rate and budget. For the entropy construction the choice can be made with slack in the budget and by increasing $n$ for strict rate slack.

## 2. Computing the certificate in the two constructions

For the Petersen pair, the component weights are $5/2,4$. Use the two-role diagonal code and a one-role Petersen independent set with block weights $10/13,3/13$. The component probabilities are exactly $5/13,8/13$. Thus $r=3$ and $L=5$ suffice. In particular an average entropy budget of 960 bits suffices at every precision even though no finite power attains capacity. This bound is deliberately generous.

For the complementary 63-vertex pair write $K=P(G,H)$, with one component per copy of a monomial $G^iH^j$. Use weights $\lambda=\tau^i(63/\tau)^j$ from [formula (2)](Arith.md). For any component string, equality in the mixed bound holds precisely when the sum of its differences $i-j$ is zero, or is nonnegative at $\tau=7$, or nonpositive at $\tau=9$. This follows from formula (1) there.

To construct blocks, give a component with difference $d$ and probability $p$ a mass $p|d|$ to pair with opposite signs. Greedily exhaust the smaller total against the larger. For a transfer $z$ between differences $d>0$ and $-e<0$, use a block consisting of $e$ copies of the positive component and $d$ of the negative. Its block weight is $z(1/d+1/e)$, contributing frequencies $z/d$ and $z/e$ respectively. A leftover mass corresponds to singleton blocks with the remaining component probabilities. These are attaining since the derivative condition allows an excess only of the favorable sign at an endpoint. Zero differences use singleton blocks as well. All the blocks are tight, the weights sum to one and the required frequencies hold. All choices and comparisons are computable by algebraic arithmetic.

If both signs occur then at least one component has $\lambda>\Theta(G^iH^j)$ by formula (1), which gives multiplicative independence numbers for powers of that component. The rank lower bound in the matching theorem therefore applies for **every** polynomial with both signs. With just one sign or only zero differences, one letter already suffices. For instance, $9G+7H$ has capacity 126 at $\tau=7$, strictly misses it at every finite length, and requires unbounded average rank budget even though its capacity is integral.

The same conclusions hold after adding universal vertices. For the upper bounds ignore the additional letters. Conversely replace each added letter by a fixed original letter. The map is injective on the code, preserves separation and is a product of local linear maps on basis vectors, so flattening ranks cannot increase. This transfers the rank lower bound.

## 3. What can be searched for without knowing capacity?

For a disjoint union of arbitrary graphs choose any finite collection of mixed codes on role blocks. Let $M_j$ be their positive sizes and let $w$ be any probability vector on these blocks. Define $p$ by their weighted component frequencies and put

$$
 R(w)=H(p)+\sum_j (w_j/d_j)\log_2 M_j .
$$

Then $\log_2\Theta(G)\ge R(w)$. In fact the entropy rule in Section 1 attains $R(w)$ as a supremum with the same bound $64rL$. No mixed upper bound is needed. To see this, assign the value $(\log_2 M_j)/d_j$ to each role of block $j$. The expected total assigned value over maps and components is $n\sum_j(w_j/d_j)\log_2 M_j$. Only leftover values are lost. Fixing maps needs a little care since assigned values may now depend on the maps. Their conditional expectation given the maps is a sum of independent random variables, one per leaf, bounded in $[0,L]$. Its expected absolute deviation is at most $L\sqrt n$. Apply Markov with factor four to this deviation, the expected leftovers and the charge together. This gives fixed maps with reward per letter at least $R(w)-(8r+4)L/\sqrt n$ and the asserted charge. Incompatible components of probability zero can be omitted.

There is a finite optimization that avoids listing maps. Given the block types, maximize $R(w)$ on the simplex, using the largest mixed code sizes found by exhaustive search. Equivalently minimize

$$
 \log_2\sum_i x_i
 \quad\text{subject to}\quad
 x_i>0,\qquad\prod_i x_i^{a_{ij}}\ge M_j ,
$$

where $a_{ij}$ counts roles of component $i$ in block $j$. Include singleton blocks for every component. For any feasible $x$, the inequality follows by averaging the log constraints and applying nonnegativity of relative entropy to $p$ and $x/\sum x_i$. Conversely take an optimal $w$. Every $p_i$ is positive since mixing in a missing singleton increases entropy with infinite right derivative. The directional derivative toward block $j$ is

$$
 \frac{\log_2 M_j}{d_j}
 -\sum_i\frac{a_{ij}}{d_j}\log_2 p_i - R(w)\le0.
$$

Thus $x_i=2^{R(w)}p_i$ is feasible and gives equality. The minimum sum is algebraic by real quantifier elimination (singleton constraints bound $x_i$ below and one feasible sum gives a compact search box). At most as many blocks as components are needed in an optimizer, by maximizing the linear part at fixed $p$ at an extreme point.

This gives a computable increasing sequence of lower bounds by using all blocks through length $b$. Its limit is capacity. Indeed expand a length-$b$ code by component string, count the strings of each type by at most $2^{bH(p)}$ for their empirical distribution $p$, and bound the payload per string by the corresponding mixed maximum. Each such type alone is an allowed block. There are at most $(b+1)^k$ types for $k$ components, so the optimized rate is at least

$$
 \frac{\log_2\alpha(G^b)-k\log_2(b+1)}b.
$$

A matching upper bound on **all** mixed powers at the optimizing weights certifies exactness and a constant sufficient entropy budget. Finite optimization alone does not supply that upper bound. For a single component it recovers precisely the best finite rate through length $b$. This is where a uniform stopping rule for arbitrary input graphs is still missing.

## 4. A 13-bit sufficient budget on the 20-vertex graph

Here is a sharper construction for the Petersen example. Sample the component string independently with probabilities $5/13$ for $U$ and $8/13$ for $V$. Scan from left to right. Push each $U$ position onto a stack. Each $V$ removes the last pending $U$ if possible, forming a diagonal pair with ten choices. Otherwise the $V$ carries a four-choice independent letter. At the end give each pending $U$ a fixed letter. Use independent uniform choices conditional on the component string. As before this is a code.

Let $K_j$ count pending positions after $j$ steps. The reflected random walk starting at zero is stochastically dominated at every time by its stationary geometric law

$$
 \pi_k=(1-\rho)\rho^k,\qquad \rho=5/8,\quad k\ge0 .
$$

Indeed adjacent flows balance, and the update with common inputs preserves ordering. In particular $\mathbb E K_j\le5/3$. Compared with the ideal log weight of the component string, only the final $K_n$ pending positions lose weight. Hence the reward satisfies

$$
 R\ge n\log_2(13/2)-(5/3)\log_2(5/2).
$$

Across any prefix cut the ordered stack of **letters** together with its length is a transcript. The inside word determines it, since tags determine all stack operations. The outside can complete matches using just these letters and can check all final fillers, with no need for the original positions. The probability amplitudes factor as in the matching theorem. Charge is bounded by transcript entropy, at most

$$
 H(K_j)+\mathbb E K_j\log_2 10
 \le \log_2(8/3)+(5/3)\log_2 16 .
$$

For the last inequality bound entropy by cross entropy with $\pi$. Take the full binary tree recursively joining each prefix to the next leaf. There are $n$ leaf edges costing at most $\log_2 20$ each and $n-2$ internal prefix edges for $n\ge2$. Thus average cut entropy is less than 13 bits. In particular for ordinary absolute tolerance $2^{-s}$ it suffices to take $n=100\cdot 2^s$, with room to round the achieved exponential rate to a rational. This constant-budget construction needs neither the value of $\Theta(U)$ nor attainment at any finite length.

## 5. A uniform promise using just the input graph and precision

Suppose a graph of order $q$ admits an exact mixed certificate as in the matching theorem with every block of length at most $b$. The partition into components and the attaining codes need not be supplied. Enumerate every partition of the vertex set with no edges between parts, using the induced graphs as components. For each partition use all mixed maxima through length $b$ in Section 3. The largest optimized sum is at most capacity and equals it for the promised partition. Its algebraic value can therefore be rounded to the required rational accuracy. The optimizer can be taken to have at most $q$ active blocks. For the promised partition the original bounds are still valid, and each active block is tight since equality in the relative entropy argument forces zero slack on every such block. Thus $r\le qb$ suffices in Section 1. The formulas there are nondecreasing in the role bound (the length only changes by powers of two).

For example the union of the two families in Section 2 admits $b=2\max(1,\lceil\log_2 q\rceil)$ since $|i-j|\le\log_{63} q$ in every monomial. This gives rules depending just on $q$ and precision over this promise. Added universal vertices can be handled separately by removing them while the graph has more than one vertex, or by trying all such removals and retaining the largest lower bound.

For completely general input the missing assertion can be stated quite narrowly. It would suffice to bound the error of the largest optimized sum in terms of $q,b$ by a function tending effectively to zero in $b$. Conversely any algorithm as in problem 275 would give a computable sufficient $b(q,s)$ by strict comparison against certified upper approximations on the finitely many graphs of order $q$. The convergence proof in Section 3 does not give that comparison by itself.
