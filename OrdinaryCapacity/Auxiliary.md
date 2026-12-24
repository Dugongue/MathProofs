# One edge with simultaneous auxiliary channels

The existence of a single finite graph of noncomputable ordinary capacity is equivalent to existence even under the restrictions below. The equivalence preserves the **individual Turing degree**, with no precision-dependent replacement of the graph used to read that degree.

For a finite nonempty graph $`B`$ set
```math
 \rho(B)=\max_{\varnothing\ne W\subseteq V(B)}
 \frac{\kappa_f(B[W])}{\alpha(B[W])},
```
where $`\kappa_f`$ is the minimum total nonnegative weight of cliques covering each vertex to weight at least one. Thus $`\rho(B)\le |V(B)|`$, and $`\rho(B)=1`$ whenever every induced subgraph can be covered by as many cliques as its independence number. Disjoint unions of cliques of arbitrary size have this property. We use the hereditary ratio since conditioning on some codewords can remove an arbitrary set of auxiliary letters.

Fix any nondecreasing positive integer functions $`s(N),u(N)`$ which are effectively subpower. This means they are computable and, for each positive integer $`h`$, a threshold is effectively available beyond which both are at most $`N^{1/h}`$. They may for example grow faster than every power of the logarithm.

**Theorem 1.** Suppose some finite graph has noncomputable Shannon capacity of degree $`\mathbf d`$. There are arbitrarily large pairs $`H,H-e`$ on the same $`N`$ vertices of diameter two with a common independent set $`I`$ of size $`T`$, such that
```math
 \Theta(H)=T,\qquad T<\Theta(H-e)<T+1,\qquad
 \deg_T(\Theta(H-e))=\mathbf d .
```
There are lengths $`L=N^{1-o(1)}`$ along these pairs with the following simultaneous property. For every auxiliary graph $`B`$ with $`\rho(B)\le s(N)`$ and every mixed strong product of $`1\le n\le L`$ of the two graphs in any order, followed by $`B`$, the maximum code size is $`T^n\alpha(B)`$. The entire list of codes of size at least
```math
 T^n\alpha(B)-u(N)
```
consists of exactly the independent sets of that size or larger on $`I^n\times V(B)`$. This includes every auxiliary graph on at most $`s(N)`$ vertices and permits unbounded orders.

More generally fix any nonconstant monotone Boolean function on a positive finite number of variables. There is one specified edge per variable. After deleting any subset, the capacity is the same integer $`T`$ on false inputs and the same number of degree $`\mathbf d`$ in $`(T,T+1)`$ on true inputs. The code-list statement holds simultaneously for mixed products of **all** resulting graphs.

The converse follows by taking one true input. The premise is unresolved, and this theorem does not assume that a noncomputable graph can already be supplied. A separate uniform approximation result below is unconditional.

## Estimates with a side graph

We give the extra estimates needed to apply [the switch construction](Delay.md). We use its notation, including $`E_t`$ for an independent alphabet, and implicit strong powers. Related auxiliary-channel tests and reductions appear in [Shannon capacity and the limits of finite product tests](https://itsdavis.com/solved-conjectures/results/shannon-capacity/initial-powers/). The objective here is to preserve an individual degree under one edge deletion and control whole near-optimal lists.

For any nonempty induced subgraph $`C`$ of $`B`$ and any graph $`V`$,
```math
 \alpha(V\boxtimes C)\le \alpha(V)\kappa_f(C)
 \le \rho(B)\alpha(V)\alpha(C).
```
Indeed above a clique of $`C`$, projection to $`V`$ gives an independent set of the same size. Weight and sum over a fractional cover.

Let $`U`$ have at most $`M`$ vertices. Take integers $`a<t\le M\le R`$ with $`a\ge\rho(B)\alpha(U)`$, and set $`\delta=t-a`$, $`m=R-t`$. We claim that any code in
```math
 \big(E_R\vee(E_m\sqcup U)\big)^n\boxtimes B,
 \qquad 1\le n\le \frac{\delta R}{32M^2},
```
using a letter outside $`E_R`$ in the first $`n`$ positions loses at least $`\delta/9`$ from $`R^n\alpha(B)`$.

First consider the partial codes used in the proof of (4) in [the delay lemma](Delay.md), now with one extra, always occupied factor $`C`$. Here the partial alphabet is $`E_m\sqcup U`$ and an all-blank primary word is excluded. Write $`j(w)`$ for its number of occupied primary positions. Then
```math
 \left(1+\frac{\delta}{8R}\right)\sum_w R^{-j(w)}\le\alpha(C).
```
Use exactly the probabilities of that proof with $`R`$ in place of its $`T`$. The scalar estimates used only $`a<t\le M`$. The bound for each fixed designation of positions now has right side $`\alpha(C)`$. Indeed with zero or at least two designated $`U`$ positions, fill the corresponding cylinders over alphabets of sizes $`m`$ and $`M`$. At any completion all compatible words have pairwise distinguishable auxiliary letters. With one designated $`U`$ position, first fix a completion of the $`E_m`$ positions. If $`l`$ compatible words are blank at the remaining position, their auxiliary letters form an independent set. Other compatible words have auxiliary letters in the induced graph $`C'`$ left after removing the closed neighborhoods of those $`l`$ letters. They number at most $`a\alpha(C')\le a(\alpha(C)-l)`$ by the fractional cover bound, with zero allowed when empty. Charging each such word $`1/a`$ proves the bound in this case too. Averaging gives the claim for partial codes.

Now charge each full word equally over its completions in $`E_R^n`$, retaining its auxiliary letter. At a completion the pure words give $`l`$ independent auxiliary letters. Outside contributors must use the induced graph $`C`$ left after deleting their closed neighborhoods in $`B`$. Their projected partial words, with the outside letters occupied and with the auxiliary coordinate retained, form a partial code. Their total charge is at most $`\alpha(C)/(1+\delta/(8R))`$. If there is an outside contributor, $`\alpha(C)\ge1`$ and $`l+\alpha(C)\le\alpha(B)`$. Thus the loss there is at least $`\delta/(8R+\delta)`$. One outside word touches at least $`R`$ completions, proving the claimed loss.

The transfer through (3) of [the switch construction](Delay.md) still holds. If there is a data letter, partition as there by all positions and values of the $`2d`$ separate labels, leaving the auxiliary graph in each part. The pure bounds now sum to $`(R+2d)^n\alpha(B)`$ and some part loses the full stated amount. If there is no data letter, use the target $`E_T\vee E_{2d}`$ with $`T=R+2d`$. At any pure completion use the same removal of the closed neighborhoods of its pure auxiliary letters. For the remaining graph $`C`$, disjoint completion counting in the $`2d`$ labels bounds the outside charge by $`(2d/T)\alpha(C)`$ since at least one position is outside. More explicitly the charge using $`(2d)^{-j(w)}`$ is at most $`\alpha(C)`$ by filling all blanks uniformly, and changing to $`T^{-j(w)}`$ gives the factor. One outside word touches at least $`T`$ completions and therefore loses at least $`R`$ overall. All maps used here preserve distinctions with the auxiliary factor untouched.

## Proof of Theorem 1

Let $`G`$ have order $`g`$, noncomputable capacity $`\lambda`$, and put
```math
 U=G^r,\qquad M=g^r,\qquad A_r=\alpha(G^r).
```
We have $`2\le\alpha(G)\le\lambda<g`$, since the complete case and the value $`g`$ are computable. Every positive integer power of $`\lambda`$ has its same degree. In particular it is irrational.

For the rule on $`d`$ variables, fix an integer $`c>4+2^{d+2}+4d`$. Choose $`R_r=2^{r h(r)}`$ where the positive integer $`h(r)`$ tends effectively to infinity sufficiently slowly that
```math
 S_r=s(cR_r),\qquad V_r=u(cR_r)
 \qquad\text{satisfy}\qquad
 S_r^{1/r},V_r^{1/r}\longrightarrow1
```
effectively. For example take the largest $`j\le r`$ whose threshold for exponent $`1/j^2`$ is at most $`2^r`$, using one provisionally if none qualifies. Then eventually $`h(r)=j`$ gives both roots at most $`2^{(j+(\log_2 c)/r)/j^2}`$.

For infinitely many $`r`$,
```math
 \lambda^r>4 S_r A_r.
 \tag{1}
```
Otherwise, beyond a fixed finite cutoff the computable lower bounds $`A_r^{1/r}`$ are within a factor $`(4S_r)^{1/r}`$ of $`\lambda`$. The cutoff could be hard-coded, so this would make the individual real computable. This argument uses no uniform way of finding good indices in (1).

At such an index put $`k=\lfloor\lambda^r\rfloor`$. Use formula (5) of [the switch construction](Delay.md) with underlying graph $`U`$, one copy in each branch, common threshold $`k`$, baseline parameter $`R=R_r`$, and branch set the minimal true inputs of the given rule on $`d`$ variables. Thus all data graphs are $`E_{R-k}\sqcup U`$. For a deletion set $`S`$ the capacity is
```math
 T+\max\big(0,\max_{A\ {\rm minimal\ true}}\{\lambda^r-k-|A\setminus S|\}\big).
```
The fractional part of $`\lambda^r`$ lies strictly between zero and one. Hence the requested values result. Recovering $`\lambda`$ from the larger one requires only fixed integers and a positive root. Taking one variable gives the pair.

The graph has $`T`$ pure letters, $`2d`$ switch letters and at most $`2^d`$ parts each of order at most $`R+M+d`$. Thus $`R\le N\le cR`$ eventually.

Apply the side estimates with $`a=S_r A_r`$ and $`t=k`$. Multiple copies of the same branch in the join map to a single copy by forgetting the branch name, preserving distinctions and whether a word uses a branch. We have $`\delta=k-a\ge 2^r`$ eventually by (1) and $`A_r\ge2^r`$. This gives strict loss greater than $`u(N)`$ for large $`r`$ and length at least
```math
 L_r=\left\lfloor\frac{R_r}{32g^{2r}}\right\rfloor.
```
Since $`\log N=r h(r)+O(1)`$, $`\log L_r/\log N`$ tends to one. This proves the theorem.

## A uniform equivalence with a one-edge question

**Theorem 2.** Fix the same functions $`s,u`$ and any rational $`0<\epsilon<1`$. Uniform approximation of ordinary Shannon capacity is equivalent to the following decision task. On a graph with designated edge and independent set, distinguish change zero from change one upon edge deletion. Require a binary answer, arbitrary for intermediate changes. Both graphs have diameter two. They satisfy the code-list promise of Theorem 1 through length $`\lfloor N^{1-\epsilon}\rfloor`$ for all side graphs of order at most $`s(N)`$. One may instead promise the full hereditary ratio condition of that theorem. We require termination only on promised inputs, including the intermediate changes.

Approximations of the two capacities to error below $`1/5`$ separate the endpoints. Conversely, given $`G`$, handle complete graphs directly. Use the preceding construction with $`d=1`$, including the choice of $`c`$ and $`S_r,V_r`$, for any sufficiently large $`r`$. No noncomputability assumption or selection by (1) is used here. Put $`a=S_r A_r`$. Query all integer thresholds
```math
 2a\le k\le M.
```
This range may be empty. For every query $`\delta=k-a\ge2^r`$, so the promise holds as soon as $`2^r/9>V_r`$, $`R_r>M`$, $`N\le cR_r`$, and $`L_r\ge(cR_r)^{1-\epsilon}`$. These conditions hold effectively for all large $`r`$ by the growth estimates. The change is $`\min(1,\max(0,\lambda^r-k))`$.

Take $`z`$ to be the maximum of $`A_r`$ and the thresholds receiving answer one. Then
```math
 z\le\lambda^r\le \max(2a+1,z+2)\le (2S_r+2)z .
```
Indeed any threshold at most $`\lambda^r-1`$ in range must be answered one, and an affirmative answer requires $`k<\lambda^r`$. If none in range is forced affirmative, then $`\lambda^r<2a+1`$ or the range is empty with $`\lambda^r\le M<2a`$. Taking roots bounds the absolute error by $`g((2S_r+2)^{1/r}-1)`$, tending effectively to zero. Thus a finite batch of queries at an index fixed in advance suffices.

Theorems 1 and 2 have different quantifiers. In Theorem 1 one edge in a fixed pair carries an entire real degree, contingent only on that degree already occurring. In Theorem 2 the queries may change with precision. Neither asserts existence of the first noncomputable graph.
