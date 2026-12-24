# Two graphs with known code sizes suffice for the uniform question

Here all graphs are finite, simple and nonempty. We write $`G^n`$ for strong power, $`G^0=K_1`$, $`\sqcup`$ for disjoint union, $`\vee`$ for join and $`E_m`$ for the edgeless graph of order $`m`$. A code is an independent set. Shannon capacity is $`\Theta(G)=\sup_{n\ge1}\alpha(G^n)^{1/n}`$, also the limit by concatenation.

Fix **any** total computable positive integer function $`F`$ and **any** total computable integer function $`W\ge 2`$ with $`\log W(N)=o(\log N)`$. No effective rate in the little-oh assumption is required.

Consider two connected graphs $`A,B`$ of diameter two with the same order $`N`$. In each, a specified independent set of the same size $`M`$ is given, where $`M`$ is a power of two. Call these sets the baselines. For a code $`C`$ on any sequence of the two graphs let $`j(x)`$ count the coordinates of $`x`$ outside their baselines. Say the code satisfies the bound if, with $`n`$ the length,

```math
\sum_{x\in C} W(N)^{j(x)}\le M^n. \tag{1}
```

This bound concerns **all** codes, with no restriction on which letters they use. It implies the unique maximum code is the product of the baselines. One word with $`j`$ departures already costs at least $`W(N)^j-1`$ words relative to the maximum.

## Theorem

The following uniform tasks are equivalent in the sense that an oracle for either gives a procedure for the other.

* Approximate ordinary Shannon capacity of arbitrary graphs to prescribed absolute precision.
* On pairs as above for which (1) holds separately in all powers of each graph and for all mixed products of length at most $`F(N)`$, distinguish the following two cases.

**Case I.** Bound (1) holds in all mixed products of every length.

**Case II.** Both of the following inequalities hold.

```math
\Theta(A\boxtimes B)\ge W(N)^2 M^2,\qquad
\Theta(A\sqcup B)\ge 2W(N)M. \tag{2}
```

In Case I the two capacities equal $`M^2`$ and $`2M`$. Indeed the first statement follows by taking equal counts, and the second by expanding powers as disjoint unions of mixed products. Thus either capacity alone separates the cases with a gap. An oracle may answer arbitrarily outside the promise. The converse reduction will even work with partial procedures, as detailed below.

For example $`F`$ may be an arbitrary tower of exponentials in the order, and $`W`$ can be unbounded. The theorem makes no assertion that Case II actually occurs for every choice of $`F`$. Excluding that case for even one such pair of functions would give a uniform approximation theorem.

## Partial words

Let $`L,R`$ be graphs and let $`s,t\ge1`$ be real numbers satisfying

```math
\alpha(L^i\boxtimes R^j)\le s^i t^j\qquad(i,j\ge0). \tag{3}
```

A partial word in prescribed $`L,R`$ positions may leave arbitrary blanks. Suppose every two distinct words are distinguished at a position occupied in both. If $`i(x),j(x)`$ count the occupied positions of each kind, then

```math
\sum_x s^{-i(x)}t^{-j(x)}\le1. \tag{4}
```

To see this directly, first take a family with fixed counts $`i,j`$ in $`u,v`$ slots. Write $`P(a,b)=L^a\boxtimes R^b`$. For any positive integer $`h`$, concatenating $`h`$ independent partial choices and filling the blanks by a code on $`P(h(u-i),h(v-j))`$ gives

```math
|C|^h\alpha(P(h(u-i),h(v-j)))\le \alpha(P(hu,hv)).
```

By itself this compares rates in different directions. To keep the direction fixed, add enough blank slots to bring the slot totals to $`di,dj`$ for one integer $`d\ge2`$. Delete all slots of a kind with zero occupancy first. If both counts vanish the family has size at most one. Otherwise taking roots with these new totals gives

```math
|C|\,\Theta(P(i,j))^{d-1}\le\Theta(P(i,j))^d.
```

Hence $`|C|\le s^it^j`$ by (3) along multiples. For general counts, concatenate $`h`$ choices and group by their two totals. The sum in (4) raised to $`h`$ is at most $`(hu+1)(hv+1)`$ by the fixed-count result. Taking roots proves (4). This is a weighted use of the blank-filling method in [Ganz, Section 8.1](https://hexagonmath.org/pdf/2612.03090v1#page=29).

Apply (4) to the graphs $`E_M\vee L`$ and $`E_M\vee R`$. Fix a uniformly random baseline string, keep the words of a code that agree with it wherever they use baseline letters, and erase these baseline positions in each retained word. A distinguishing position must use two nonbaseline letters, so (4) applies. Taking expectation and multiplying by $`M^n`$ gives

```math
\sum_{x\in C} (M/s)^{i(x)}(M/t)^{j(x)}\le M^n, \tag{5}
```

where now the two counts record nonbaseline use separately in the two graphs. In particular the one-graph version holds with $`s=\Theta(L)`$.

## Supporting upper bounds for a pair

Put $`P=\Theta(L\boxtimes R)`$. There exist $`s_*,t_*\ge1`$ satisfying (3) with $`s_*t_*=P`$. Here is an elementary proof.

On nonnegative integer pairs the function $`f(i,j)=\log\Theta(L^i\boxtimes R^j)`$ is superadditive and homogeneous under positive integer scaling. Adding a factor can never decrease capacity, and it increases the logarithm by at most the log of its order by partitioning codes according to its projected word. Extend by homogeneity to rational pairs and then by this Lipschitz bound to the nonnegative quadrant. This gives a concave positively homogeneous function. A supporting line to $`x\mapsto f(x,1-x)`$ at $`1/2`$ exists by the one-sided slope inequalities for concave functions. Write it as $`x\log s_*+(1-x)\log t_*`$. The endpoints dominate $`\log\Theta(L)`$ and $`\log\Theta(R)`$. Homogeneity proves (3), with equality for the capacity at $`(1,1)`$.

## Recovering a product from its two individual values

Suppose the individual values $`\Theta(L),\Theta(R)`$ are available to arbitrary precision. We show how to approximate $`P`$ using the second task. It is sufficient to recognize strictly loose rational upper bounds $`z>P`$ by a procedure that never accepts $`z<P`$. Strict lower bounds are already recognizable from finite powers.

Range over rational numbers $`s>\Theta(L),t>\Theta(R)`$ with $`st<z`$. These strict comparisons can be certified by progressively finer individual approximations. For each such choice and sufficiently large integer $`r`$, set

```math
M=2^{cr},\qquad a=\lfloor M/s^r\rfloor,\qquad b=\lfloor M/t^r\rfloor,
```

with an integer $`c`$ chosen so $`2^c>2\max(s,t)`$. Use

```math
A=E_M\vee(E_a\boxtimes L^r),\qquad
B=E_M\vee(E_b\boxtimes R^r).
```

Equalize orders by duplicating nonbaseline vertices into cliques of true twins in the smaller graph. Projection of a duplicate to its original preserves distinction and baseline membership. It is injective on codes in every product, and the original graphs embed back, so all assertions about (1) and capacity are preserved. The common order $`N`$ tends to infinity with $`\log N=O(r)`$ for fixed $`L,R,s,t,c`$. Both graphs have diameter two by the joins and independent baselines.

Only use tests for which the following three strict inequalities have been certified.

```math
W(N)a\Theta(L)^r<M,\qquad W(N)b\Theta(R)^r<M,\qquad
abz^r>W(N)^2 M^2. \tag{6}
```

For fixed $`s,t`$ all three hold eventually, since $`\log W(N)=o(r)`$ and each floor retains at least half its argument. By (5) the individual promises are now guaranteed. Also require (1) through $`F(N)`$ on all mixed products, a finite predicate. Discard failed tests. On the remaining pairs accept $`z`$ upon a Case I response.

**Soundness.** If $`P\ge z`$, then using both nonbaseline parts gives

```math
\Theta(A\boxtimes B)\ge abP^r>W(N)^2 M^2.
```

Expanding $`(A\sqcup B)^{2n}`$ gives at least $`\binom{2n}{n}`$ disjoint copies of $`(A\boxtimes B)^n`$. Taking roots gives the other inequality of (2). Every query made in this situation is therefore in Case II. No answer on a pair outside the promise can cause an erroneous acceptance.

**Completeness.** If $`P<z`$, take $`s>s_*,t>t_*`$ rational with $`st<z`$ using the supporting bounds. Before padding, the two nonbaseline graphs satisfy (3) with the parameters $`a s_*^r,b t_*^r`$ because the edgeless factors only count disjoint copies. Both parameters are below $`M/W(N)`$ eventually. By (5), (1) then holds at every length, even after padding. These tests pass every finite check, and eventually (6) holds. They give a Case I response. Running the searches in parallel thus recognizes every strict upper bound. Together with lower bounds this approximates $`P`$.

This reasoning needs only a partial acceptance test that accepts every Case I input, never accepts a Case II input with the preliminary promises, and may behave arbitrarily otherwise. Dovetail the tests so that a divergent one cannot block another. All searches here describe implications between computability statements.

## Removing the assumption of known individual values

Apply [the simultaneous activation theorem](Activation.md) with $`t=1`$. For any graph $`G`$ and desired precision it gives a finite list of graphs $`Y_i`$ whose individual capacities are explicit integers. Its comparison (1) bounds the capacity of their product between

```math
U^{k-1}\Theta(G)^{rk}\quad\text{and}\quad U^k\Theta(G)^{rk}.
```

After normalization and roots the ratio is $`U^{1/(rk)}<(2^{1/r}g^2)^{1/k}`$ for $`g\ge\max(2,|V(G)|)`$. Choose $`k`$ and then $`r`$ to make the resulting interval arbitrarily narrow, using $`\Theta(G)\le g`$. Evaluate the product recursively in a binary tree. The leaves have known capacities. At every internal node the preceding reduction applies to the two children, giving arbitrary precision for that node. This finite induction yields arbitrary precision for $`G`$. No product-capacity multiplicativity assumption enters the induction.

## Equivalent cutoff formulation

Uniform approximation of ordinary capacity is also equivalent to the following assertion for the same fixed $`F,W`$. There is a total computable function $`D(N)`$ such that every Case II pair with the preliminary promises has some

```math
1\le n\le D(N),\qquad
\alpha((A\boxtimes B)^n)>M^{2n}.
```

Indeed this cutoff separates the cases by finite inspection. Conversely with uniform approximation, for each $`N`$ consider all pairs of graphs of that order and $`1\le M\le N`$. For each triple search in parallel for either a finite strict gain or a certificate that $`\Theta(A\boxtimes B)<W(N)^2 M^2`$ using approximations. At least one exists since $`W(N)>1`$. Taking the largest length used by a successful finite gain test, or one if none, gives a total cutoff. No promise needs to be decided to obtain it.

Consequently, if uniform approximation fails, then for every computable delay $`F`$ and subpower gap $`W`$ as above there are pairs with arbitrarily large orders that pass all the finite tests and still exhibit (2), with first gains exceeding any further prescribed computable bound on an unbounded set of orders. Otherwise a finite correction would give the forbidden cutoff.

The theorem concerns uniform approximation. The pairs can change with the requested precision, and no fixed graph of noncomputable capacity follows from the reduction.
