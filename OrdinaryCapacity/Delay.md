# Single-edge laws for ordinary Shannon capacity

Write $`E_t`$ for $`t`$ isolated vertices, $`\sqcup`$ for disjoint union and $`\vee`$ for the join, which adds all edges across the parts. All powers and products are strong. Two letters are confusable if they are equal or adjacent. A code consists of words any two of which have nonconfusable letters in some common position. Write $`\alpha`$ for the maximum code size and
```math
 \Theta(G)=\lim_{n\to\infty}\alpha(G^n)^{1/n}
          =\sup_{n\ge1}\alpha(G^n)^{1/n}.
```
The limit follows by concatenation. No constraint is imposed on the codes.

We prove two results.

* Up to a common integer baseline, the **real algebraic** capacity tables obtainable by deleting one specified edge per variable are exactly the monotone tables with increments at most one. For edits in disjoint batches the sharp number of edges per batch is the ceiling of its largest marginal. This part uses a preprint construction of Ganz.
* Starting with **any** graph, one can transfer its capacity through an explicit piecewise affine formula, with no assumption of algebraicity or effective approximation. In particular the change caused by one edge can have the same Turing degree as a given noncomputable capacity, if one exists. Uniform capacity approximation is equivalent to a promise problem about zero versus unit change under a single edge deletion.

In both results the initial code lists, including near maximizers, can stay unchanged through arbitrarily many powers and mixed products. The second result has a self-contained proof independent of the preprint. Neither result supplies a first noncomputable graph.

## Product bounds

We recall a useful argument from [Ganz, Lemmas 2.3 and 6.2](https://hexagonmath.org/pdf/2612.02558v1). Suppose a finite list of nonempty graphs has positive prices $`p_i=\Theta(G_i)`$ such that every product, with repetitions allowed, has independence number at most the product of its prices. A partial code in such a product may leave positions blank. Distinction still requires two actual letters at the same position. Then
```math
 \sum_w \prod_{j\text{ occupied in }w} p_{i_j}^{-1}\le1 .
```
Indeed concatenate $`m`$ copies of the partial code. Complete each partial word independently by using a maximum code in the blanks grouped by graph. The resulting families are mutually distinguishable. For $`0<x_i<p_i`$ there are constants $`c_i>0`$ with $`\alpha(G_i^s)\ge c_i x_i^s`$ for every $`s\ge0`$. Thus the product bound on the completed code gives
```math
 \Big(\prod_i c_i\Big)
 \left(\sum_w\prod_{j\text{ blank in }w}x_{i_j}\right)^m
 \le\left(\prod_j p_{i_j}\right)^m.
```
Take roots and let each $`x_i`$ increase to $`p_i`$.

Consequently product bounds extend to joins at the maximum price. Split a join position into one position for each alternative, leaving all but the chosen one blank. Distinctions survive. Replacing each occupied price there by the maximum gives the bound. For disjoint unions, partition by the chosen alternative in each position and add bounds, giving the sum price. Strong products group positions and multiply prices. These prices are exact capacities, by restricting to a largest join alternative, using products of codes, or expanding powers of disjoint unions and using the same lower estimates $`c_i x_i^s`$ and the binomial theorem. Repeating these steps gives the rules for all expressions in the list. One nonempty graph alone always satisfies the hypothesis, and the one-vertex graph at price one may always be added.

A map preserving nonconfusable pairs takes codes injectively to codes, including in products with other such maps. We use these maps to establish upper bounds.

## Sharing one edge across many alternatives

Let $`D=\{1,\ldots,d\}`$ with $`d\ge1`$. For some nonempty collection of subsets $`A\subseteq D`$, take nonempty graphs $`X_A`$ satisfying the product bounds above. Fix a positive integer $`R`$, put $`T=R+2d`$, and write $`p_A=\Theta(X_A)`$.

Make $`d`$ disjoint edges $`x_i y_i`$. Make one part
```math
 U_A=X_A\sqcup E_{d-|A|}
```
per chosen subset, omitting an empty summand. Join different parts completely. The only edges between the pairs and the parts join $`y_i`$ to all of $`U_A`$ when $`i\notin A`$. Finally join the result to a common independent set $`I`$ of size $`T`$. Denote by $`H_S`$ the graph after deleting exactly the edges $`x_i y_i`$ for $`i\in S`$. Each graph is connected of diameter two.

**Switch formula.** The capacities are
```math
 \Theta(H_S)=T+\max\left(0,\max_A\{p_A-R-|A\setminus S|\}\right).
 \tag{1}
```
Moreover these numbers bound all products, so all strong products and disjoint unions of these graphs evaluate exactly on their capacities.

For the lower bound take $`I`$, or take the induced disjoint union of $`U_A`$, all $`x_i`$, and those $`y_i`$ with $`i\in S\cap A`$. Its capacity is $`p_A+2d-|A\setminus S|`$.

For the upper bound, map each remaining edge to its $`x_i`$ endpoint. Keep the labels of all $`x_i`$ and surviving separate $`y_i`$ with $`i\in S`$. In each part $`U_A`$ map $`|S\setminus A|`$ distinct private isolated vertices onto the respective $`y_i`$ labels for $`i\in S\setminus A`$. This is possible because $`|S\setminus A|\le d-|A|`$. For a given label all vertices mapped to it are pairwise confusable, by construction. The resulting target outside $`I`$ is
```math
 E_{d+|S|}\sqcup
 \bigvee_A\left(X_A\sqcup E_{d-|A|-|S\setminus A|}\right).
 \tag{2}
```
Use the identity on all remaining vertices and join the target to $`I`$. Every original distinction survives. In particular the only complete joins among residual parts were already present. Applying the product rules to the target proves (1) and the simultaneous claim.

### Keeping the initial codes unchanged

Suppose the graph
```math
 J=E_R\vee\bigvee_A X_A
```
has the following property through length $`L`$. Any code in $`J^n`$ using even one letter outside $`E_R`$ has size at most $`R^n-u`$, with $`u>0`$.

Then in **every** product of $`n\le L`$ of the graphs $`H_S`$, every code with any letter outside $`I`$ has size at most
```math
 T^n-\min(u,R).
 \tag{3}
```

Indeed (2) maps, preserving distinctions, to $`E_{2d}\sqcup\bigvee_A X_A`$, retaining all data vertices in $`X_A`$. One uses the first $`d+|S|`$ labels as given and injects the remaining private labels in each part into the last $`d-|S|`$ labels, reusing those labels across different parts. Map $`I`$ bijectively to the $`2d+R`$ independent letters of $`E_{2d}\sqcup J`$. This gives the required map on the whole graph since the join to $`I`$ imposed no distinguishing pairs. Partition a product of these targets by the positions and values of the $`E_{2d}`$ entries. The remaining positions use powers of $`J`$. Their pure bounds sum to $`T^n`$ by the binomial theorem. If a data letter occurs, one part loses at least $`u`$.

If there is no data letter, outside $`I`$ only the $`2d`$ labels are needed. We can retain the join to $`I`$ and use the target $`E_T\vee E_{2d}`$. For a word with $`r`$ outside positions charge $`T^{-r}`$ to each completion in $`I^n`$ agreeing off these positions. At any fixed completion the contributing outside patterns are a partial code on $`E_{2d}`$. If any outside word contributes, no pure word contributes and the total charge is at most $`2d/T`$ by disjoint completion sets on the $`2d`$ labels. Else it is at most one. An outside word touches at least $`T`$ completions, so the total loss is at least $`T-2d=R`$. This proves (3).

## Exact algebraic tables and optimal batch sizes

**Theorem 1.** Let $`h`$ be a nonnegative real algebraic valued function of subsets of $`D`$, nondecreasing for inclusion. Assume
```math
 h(S\cup\{i\})-h(S)\le1.
```
For every integer $`L\ge1`$ one can realize $`\Theta(H_S)=T+h(S)`$ with one edge deletion per variable. Here $`T`$ and the graph order are $`O_h(L)`$. In all mixed products up to length $`L`$ the codes of size greater than $`T^n-c_hL`$ are precisely all subsets of $`I^n`$ of those sizes, for some $`c_h>0`$. The capacities evaluate exactly under all strong products and disjoint sums.

We specify the external input. Use the construction in [Ganz, Theorem 6.1, proof around (6.3), before the edge additions and final padding](https://hexagonmath.org/pdf/2612.02558v1#page=25) with the decreasing table $`f(A)=h(D\setminus A)`$. Relabel its branches by complementation. It gives the following simultaneous facts.

* The individual branch graphs $`X_A`$ have prices $`R+h(A)`$ equal to their capacities. The common endpoint bounds interpolated at the same point in that proof bound all mixed products of the branches.
* The unedited graph there is precisely $`J`$ above. With the common parameter $`q=q_0L`$ the pure code estimate gives a loss of at least $`\kappa R`$ whenever a branch letter occurs through length $`L`$. Here $`\kappa>0`$, $`R`$ is of order $`L`$, and the combined branch order is $`O_h(L)`$.

Only this unedited construction is needed. In contrast to its bounded batches of edits we now share **one edge** among all branches for each variable. Formula (1) gives the answer since
```math
 h(S)=\max_A\big(h(A)-|A\setminus S|\big).
```
Indeed monotonicity gives $`h(A)\le h(A\cup S)`$ and the unit increments give the upper bound, with equality at $`A=S`$. Estimate (3) gives the claimed code lists. This theorem uses the cited preprint for the algebraic realization and delay input.

The unit bound is necessary. If $`F'`$ is obtained by deleting $`xy`$ in $`F`$, then $`F'`$ maps preserving distinctions to $`F\sqcup E_1`$ by sending $`x`$ to the extra vertex. Thus $`0\le\Theta(F')-\Theta(F)\le1`$.

For a general monotone nonnegative algebraic table with no increment restriction, the minimum number of edges for operation $`i`$, simultaneously for all $`i`$, is
```math
 c_i=\left\lceil\max_{S\not\ni i}\big(h(S\cup\{i\})-h(S)\big)\right\rceil.
```
Necessity follows from the single-edge bound. Take disjoint batches of $`c_i`$ variables and denote their union for $`i\in A`$ by $`B_A`$. Use on arbitrary partial edits $`U`$ the table
```math
 \widehat h(U)=\max_A\big(h(A)-|B_A\setminus U|\big).
```
It is nonnegative by the empty choice, monotone and has unit increments. At $`U=B_S`$ it equals $`h(S)`$ by the same telescoping argument. Theorem 1 applies, and if every batch is empty one may add and ignore one dummy variable. The same sharp counts hold for additions and decreasing tables by reversing the direction of all edits.

## Delaying an arbitrary unknown capacity

Here we give a separate elementary argument. It applies even if the input capacity is noncomputable.

**Lemma.** Let $`U`$ be a graph with independence number $`a`$ and at most $`M`$ vertices. Take positive integers $`t,T`$ with $`a<t\le M\le T`$, write $`\delta=t-a`$ and $`m=T-t`$. For
```math
 1\le n\le\frac{\delta T}{32M^2},
```
every code in
```math
 \big(E_T\vee(E_m\sqcup U)\big)^n
```
using any letter outside $`E_T`$ has size at most $`T^n-\delta/9`$.

First consider a partial code of length $`n`$ on $`E_m\sqcup U`$ with no all-blank word. If $`s(w)`$ counts occupied positions, we claim
```math
 \left(1+\frac{\delta}{8T}\right)\sum_w T^{-s(w)}\le1 .
 \tag{4}
```
Set $`c=1+\delta/(8T)`$. Randomly designate a subset $`B`$ of positions for $`U`$, the rest for $`E_m`$. Give each singleton probability $`ca/T`$ and each subset of size $`j\ge2`$ probability
```math
 c(M/T)^j(m/T)^{n-j}.
```
Give the remaining mass to the empty set. For each position the total weight of sets containing it is
```math
 c\left[\frac aT+
 \frac MT\left(\left(\frac{m+M}T\right)^{n-1}
             -\left(\frac mT\right)^{n-1}\right)\right]
 \le c\left[\frac aT+\frac{2nM^2}{T^2}\right]
 \le \frac{a+\delta/2}{T}.
```
The first inequality uses $`nM/T\le1/32`$ and the power difference estimate. The second uses $`nM^2/T\le\delta/32`$ and $`a\le T`$. Summing over positions gives a number below one, so this is a probability distribution. The length condition also implies $`m>0`$.

Retain words compatible with the designations at their occupied positions. Charge the product of inverse prices on occupied positions, pricing each $`E_m`$ position at $`m`$ and each $`U`$ position at $`M`$, except that a single designated $`U`$ position is priced at $`a`$. For any fixed designation the sum of charges is at most one. With at least two $`U`$ positions one may give every vertex of $`U`$ a distinct label in an $`M`$-set and count disjoint completion cylinders. With exactly one, fix a completion on all $`E_m`$ positions. The remaining compatible words either consist of just one word blank at that position, form a code of size at most $`a`$ there, or are absent. Averaging proves the bound. With no $`U`$ position it is just disjointness of cylinders.

A word using $`j\ge2`$ letters of $`U`$ and $`r`$ letters of $`E_m`$ has expected charge
```math
 cT^{-j-r}\left(\frac{m+M}T\right)^{n-j-r}\ge cT^{-j-r}.
```
For $`j=1`$ the matching singleton alone contributes $`cT^{-1}m^{-r}`$. For $`j=0`$ we have $`r\ge1`$, and the probability of retention is at least
```math
 1-r(a+\delta/2)/T\ \ge\ c(m/T)^r.
```
Indeed $`c(1-t/T)^r\le1-rt/T+(rt/T)^2/2+\delta/(8T)`$, and $`rt^2/T\le\delta/32`$. Thus each expected charge is at least $`cT^{-s(w)}`$, proving (4).

Finally charge each full codeword with $`s`$ outside positions equally to its $`T^s`$ completions over the pure alphabet $`E_T`$. At any completion hit by an outside word, all contributing words project to a partial code of the kind just considered. No pure word can also contribute. Their total charge is at most $`1/c`$. Everywhere else it is at most one. At least $`T`$ completions are hit if there is any outside word. The loss is at least $`T(1-1/c)\ge\delta/9`$.

## Exact transfer and the single-edge problem

Write $`\lambda=\Theta(G)`$ for an arbitrary nonempty finite graph and $`a_0=\alpha(G)`$. For each selected subset $`A`$ take a positive integer $`b_A`$ and an integer $`k_A`$. Choose $`R>\max_A k_A`$ and set
```math
 X_A=E_{R-k_A}\sqcup b_A G,
```
where $`b_A G`$ denotes a disjoint union of copies. These branches satisfy all product bounds by the single-graph rules. Formula (1) gives
```math
 \Theta(H_S)=T+\max\left(0,\max_A\{b_A\lambda-k_A-|A\setminus S|\}\right),
 \qquad T=R+2d.
 \tag{5}
```
For the delay let $`b=\max_A b_A`$, $`t=\min_A k_A`$ and suppose $`\delta=t-ba_0>0`$. The join of the branches maps preserving distinctions to $`E_{R-t}\sqcup bG`$, by using the same target labels in different branches. Put $`M=\max(t,b|V(G)|)`$ and choose $`R\ge M`$. The lemma with baseline $`R`$ and then (3) give the same pure near-optimal lists within loss strictly less than $`\delta/9`$ through length $`\lfloor\delta R/(32M^2)\rfloor`$. The precise formula (5) holds regardless of the delay assumption.

**Single-edge case.** Use $`d=1`$ and only the subset $`A=\{1\}`$. The change in capacity upon deleting the edge is
```math
 \min(1,\max(0,b\lambda-k)).
 \tag{6}
```
For example, if $`\lambda`$ is noncomputable, then $`\lambda>a_0`$ and $`\lambda`$ is irrational. Given any desired length $`L`$ and allowed additive loss $`u>0`$, choose $`b`$ so large that $`k=\lfloor b\lambda\rfloor`$ satisfies $`k-ba_0>9u`$. Increase $`R`$ for length $`L`$. Before deletion the capacity is the integer $`T`$. After deletion it is $`T+\{b\lambda\}`$, of exactly the degree of $`\lambda`$. This is an existence argument with fixed integer parameters. It does not assume that the floor can be calculated uniformly.

More generally let $`\mathcal U`$ be any upward-closed family of subsets of $`D`$, with at least one member. Use just its minimal members as branches with these same $`b,k`$. The capacity is $`T+\{b\lambda\}`$ on $`\mathcal U`$ and $`T`$ off it. Thus any noncomputable degree occurring in an ordinary graph can be switched according to any monotone Boolean rule, with one edge per variable, without affecting the short near-optimal codes.

**Uniform version.** Fix any integers $`L\ge1,u\ge0`$. Uniform approximation of ordinary Shannon capacity is equivalent to the following decision task on diameter-two graphs. The input is a graph and a specified edge, with a common designated independent set $`I`$ of size $`T`$ before and after deletion. In every mixed product of length $`1\le n\le L`$ the codes of size at least $`T^n-u`$ are exactly the subsets of $`I^n`$ of those sizes. Distinguish capacity change zero from capacity change one, with arbitrary answers in the open interval between. One can require the exact code-list promise also when the change is intermediate. We require a total binary answer on that class, or equivalently allow a total separator on all finite inputs since this finite promise is decidable.

Approximation decides the two endpoints by estimating both capacities to error less than $`1/5`$ and comparing the difference with $`1/2`$. Conversely choose $`\delta=9u+1`$ and $`b`$ so large that $`(\delta+2)/b`$ is below the desired accuracy. Use (6) for all integers
```math
 ba_0+\delta\le k\le b|V(G)|
```
with a common sufficiently large $`R`$ from the lemma. These parameters require no information about $`\lambda`$. Every answer of one implies $`b\lambda>k`$, and every answer of zero implies $`b\lambda<k+1`$. Therefore the maximum of $`ba_0`$ and the indices answered one is at most $`b\lambda`$ and within $`\delta+2`$ of it. This also covers an empty query range. Dividing by $`b`$ gives the approximation.

The same reduction works with a growing promise, for example both length and allowed loss equal to $`\lfloor N^{1/3}\rfloor`$ on graphs of order $`N`$. For a fixed $`G`$ take $`b`$ arbitrarily large, set $`\delta=\lceil b^{3/4}\rceil`$ and $`R=b^2`$. Then $`M\le b|V(G)|`$ for all queries, $`N=O_G(b^2)`$, and both guaranteed length and guaranteed loss grow at least on the order of $`b^{3/4}`$. All finite inequalities can be checked in choosing $`b`$, while $`(\delta+2)/b`$ tends to zero.

## Relation to earlier results

[Alon and Lubetzky](https://arxiv.org/abs/cs/0608021) and [Chen et al.](https://arxiv.org/abs/2612.24294) study the limited predictive power of short block sizes. [Ganz](https://hexagonmath.org/pdf/2612.02558v1) also gives exact algebraic excesses and agreement of near-optimal codes across mixed products. Theorem 1 uses that input to optimize the number of edge edits, including the individual-edge case. A [finite-product reduction](https://itsdavis.com/solved-conjectures/results/shannon-capacity/initial-powers/) treats auxiliary factors and multiplicative promise gaps. The [discussion of local superadditivity](https://www.gokhanmergen.com/agentic-information-theory/problems/shannon-capacity-computability.html) considers a different quantity on one-edge pairs. Here (6) concerns the capacity difference itself, and the arbitrary-input proof retains the exact affine dependence even for unknown capacities.
