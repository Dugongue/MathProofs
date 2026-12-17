# Sharp quantum implication factors with distinct elementary premises

An elementary CMI has the form $I(a;b\mid S)$ with $a,b$ distinct single parties outside $S$. For a finite **set** of such premises let $P$ be their sum, each counted once. Use a single unconditional mutual information $Y=I(y;y')$ for the conclusion. Suppose $P=0$ implies $Y=0$ on the whole closed quantum entropy cone.

**Theorem.** As the finite list of parties and premises varies, the least constant $c$ for $Y\le cP$ ranges over exactly the positive left-c.e. reals and $+\infty$. Finiteness is $\Sigma^0_2$-complete, and testing $c\le1$ is co-c.e. complete even with the promise $c\in\{1,2\}$. The reductions give the same sharp factors on all the models of [Images](Images.md). They have finite binary linear witnesses to every strict lower bound below the stated factor.

This transfers [Ruiyang Chen's classical and rank implication theorem, §7, Theorem 12](https://arxiv.org/pdf/2612.24922v1#page=23) to quantum inputs. We use his shared return construction and the [balanced simulation theorem](Transfer.md). The conversion to distinct elementary premises uses a separate conditioning party for each occurrence.

## 1. A sum of word weights

Let $B$ be a nonempty computably enumerable set of nonempty binary words. Write $a_m=\sum_{w\in B,\ |w|<m}2^{-|w|}$ and $a=\sup_m a_m$. Allow comparable words. The entry $J$ executes a deterministic machine accepting $B$ by halting, with two sources and one target at each step. Add one-sided load controls satisfying
$$
 4L_w=L_{w0}+L_{w1}+4J_w .
$$
Use the stationary sums and guarded shifts of [Images](Images.md). Add a return control. From entry or return at a nonempty word, pop the last bit into two copies of return at its parent. Denote the linear empty load and return forms by $Z,\Psi$.

By the simulation theorem and the entry estimate there is an effective integer $A$ such that
$$
 Z\le 2^{-m}F_*+a_m(\Psi+A\delta)+A\delta . \tag{1}
$$
Here are details for the changed loss. Bound each scalar load equation error at depth $n$ by $D(n+4)^2\delta$ where $D$ is $K$ times one plus the number of rule occurrences in the expanded equation. Rejected entries are at most $20K(n+4)^2\delta$ by discounted execution. For an accepted entry, iteration of the pop inequalities gives
$$
 J_w\le 2^n\left(\Psi+K\delta+K\delta\sum_{r=1}^n2^{-r}(r+4)^2\right).
$$
The load expansion weights each entry by $4^{-n}$ and has $2^n$ nodes at depth $n$. The depth-$m$ boundary contributes at most $2^{-m}F_*$. Including the empty comparison error, $A=(D+25K)(1+\sum_{n\ge0}2^{-n}(n+4)^2)$ suffices. In particular $\Psi=\delta=0$ implies $Z=0$ also for infinite $a$.

For a nonempty finite $S\subset B$ choose $c$ divisible by $4^{\max_{w\in S}|w|}$. Use $c2^{|w|}$ entry roots at each selected word, with doubling executions through the first halt. At each proper prefix $u$ of a selected word put $c2^{|u|}$ return roots, **once** even when several words use that prefix. A pop rule fixes the deleted bit, and the doubled slots suffice for its sources. The other bit and the other control use distinct rules. Solve the load equations backwards with zero counts below the maximum depth. A selected descendant contributes $4^{|u|-|w|}c2^{|w|}$ at a prefix $u$, an integer. The usual slot bijections implement the arithmetic. Chen's finite model lemma gives
$$
 \delta=0,\qquad \Psi=3c,\qquad Z=3c\sum_{w\in S}2^{-|w|}.
$$

## 2. One conclusion, no repeated premises

On the logical labels let $X$ be the three site-zero frames and $E$ their combined empty load evidence. Adjoin label $T$ with two physical copies $y,y'$ and include its fiber in $e$, tightening on the enlarged register set as in [Sections](Sections.md). Put
$$
 \delta'=\delta+I_f(T;E)+f(T\mid XE).
$$
Then
$$
 Y\le f(T)\le f(X\mid E)+\delta'\le Z+\delta'.
$$
The first inequality follows by monotonicity after tightening and modular cancellation. The next uses the chain rule, and the last conditions each frame on its own evidence only. In the finite models take $T$ to be the hidden load coordinates of all three frames. The evidence consists of complementary coordinate projections, so $\delta'=0$ and $Y=Z$.

Choose a positive rational $a_0\le a$ from the first enumerated word. Take an integer $k\ge A+(A+1)/a_0$. If $a$ is finite, letting $m$ tend to infinity in (1) gives $Y\le a(\Psi+k\delta')$. For either finite or infinite $a$, vanishing of this parenthesized cost forces $Y=0$ by (1). The finite models attain ratios arbitrarily close to $a$ or arbitrarily large.

Expand $\Psi+k\delta'$ as a multiset of ordinary CMIs by the chain rule for tightening in [Sections](Sections.md), splitting either mutual information argument into singletons by the chain rule. Ignore identically zero terms. Freeze this expression on the current register set. For **each occurrence** of $I(a;b\mid S)$ take a different new party $d$ and replace that occurrence by
$$
 I(a;d\mid S)+I(a;b\mid Sd)=I(a;bd\mid S)\ge I(a;b\mid S).
$$
The new parties were absent from the frozen expression. Hence all resulting premises are distinct even modulo exchange of the two tested parties. On an enlarged quantum state use the old bound on its marginal. For the lower examples set each new party constant, preserving the cost exactly. This proves sharpness and the zero-cost implication with unit weights.

## 3. Range and decision questions

Any increasing computable sequence of nonnegative dyadics with positive limit, possibly infinite, gives such a language. Split each increment into positive dyadic pieces at most one. For each piece $b$ choose a fresh larger length $n$ with $2^nb$ integral and enumerate that many distinct words at length $n$. Each piece contributes exactly its size. Every positive left-c.e. real admits such approximants by dyadic rounding. Conversely strict rational lower bounds on the factor are enumerable by the dense finite samples of [Images](Images.md). Common randomness on the two conclusion parties and constants elsewhere force a strictly positive factor under the promise.

Finiteness means that some positive integer bound has no strict violation, a $\Sigma^0_2$ condition. Use increasing approximants one plus the number of distinct elements yet seen in an enumeration to reduce finiteness of c.e. sets, as characterized in [Images, §3](Images.md). For the two-value problem start at one and add one just if a given machine halts. Nonvalidity at one is enumerable. These reductions always meet the promise, proving the asserted completeness statements.
