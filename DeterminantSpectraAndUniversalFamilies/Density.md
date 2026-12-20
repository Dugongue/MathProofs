# Densities and degrees of alphabet sizes attaining rate four

Let $G$ be a finite directed single-unicast index-coding graph. Receiver $i$ wants message $i$ and knows the messages at its out-neighbors. Let $\ell_b(G,t)$ be the smallest broadcast length for messages of width $t$, all over a $b$-letter alphabet, with arbitrary zero-error encoding and decoding functions. Suppose the largest induced acyclic set has size four, written $\operatorname{MAIS}(G)=4$. Define
$$
 S_G=\{1\}\cup\{b\ge2:\exists t\ge1,\ \ell_b(G,t)=4t\}.
$$
We measure density among **all positive integers**. A completely multiplicative indicator satisfies $1_S(ab)=1_S(a)1_S(b)$ for every $a,b$, including noncoprime pairs.

A set is computably enumerable (c.e.) if some program enumerates it. A real is right-c.e. in $A$ if it is the limit of a nonincreasing rational sequence computable with oracle $A$. A truth-table reduction makes a computably prescribed finite list of oracle queries and evaluates a computably prescribed Boolean function of their answers. We allow the Boolean constants. A positive truth-table reduction uses only conjunction, disjunction and constants.

**Theorem 1.** Among graphs as above with completely multiplicative indicators, the pairs consisting of the Turing degree of $S_G$ and its natural density are precisely

* $(\mathbf a,D)$ with $\mathbf a$ any c.e. degree and $0\le D<1$ right-c.e. in $\mathbf a$,
* the computable degree paired with $1$.

The same classification holds for truth-table degrees, interpreting the oracle condition using any representative of that degree. More precisely, for each c.e. set $A$ and $D<1$ right-c.e. in $A$, the graph can be chosen so that $A$ reduces injectively to the successful primes, while membership in $S_G$ reduces by a positive truth table to $A$. One may confine all unsuccessful primes to a computable set of relative prime density zero beyond any prescribed finite initial segment. In all these realizations, for every $b\ge2$ and $t\ge1$ the broadcast length belongs to $\{4t,4t+1\}$.

**Theorem 2.** The upper densities of $S_G$ over all graphs with $\operatorname{MAIS}(G)=4$ are exactly the reals in $[0,1]$ right-c.e. in the halting problem $0'$. Every value is realized with a natural density and all the multiplicative, sparsity and length properties above. For every rational $\alpha$ in the indicated ranges the following tests on graphs are complete under computable many-one reductions.

| Test on upper density $d^*(S_G)$ | Range | Complexity |
|---|---|---|
| $\le\alpha$ | $0\le\alpha<1$ | $\Pi^0_3$-complete |
| $=\alpha$ | $0\le\alpha<1$ | $\Pi^0_3$-complete |
| $<\alpha$ | $0<\alpha\le1$ | $\Sigma^0_2$-complete |
| $=1$ | | $\Pi^0_2$-complete |

The hardness reductions have the same extra properties. For $\alpha<1$ they can even give a fixed truth-table degree, that of $0'$, in every output. Comparing the upper densities of two graphs for equality or for weak order is $\Pi^0_3$-complete.

[Downey, Jockusch and Schupp, Theorems 5.6 and 5.13](https://arxiv.org/abs/1307.0040) characterize upper densities and densities for unrestricted c.e. sets. We prove the coding, degree control and complexity assertions below. The graph construction used as input is [*Finite attainment and prime spectra in index coding*, Theorem 1.1](https://hexagonmath.org/pdf/2612.03101v1).

## 1. Passing between primes and alphabets

For a set $E$ of primes write
$$
 S(E)=\{b\ge1:\ p\nmid b\text{ for all }p\in E\}.
$$
These are exactly the sets with completely multiplicative indicator containing $1$. Each has natural density
$$
 d(S(E))=\prod_{p\in E}(1-1/p). \tag{1}
$$
Indeed the result for a finite list follows by periodicity and the Chinese remainder theorem. Finite partial products bound the upper density from above, proving the assertion if the product vanishes. Otherwise $\sum_{p\in E}1/p$ converges by $-\log(1-x)\ge x$. Omitting all exclusions beyond a cutoff changes the proportion in any initial segment by at most the reciprocal tail by the union bound. This proves (1).

Membership in $S_G$ is c.e. uniformly by trying widths and finite tables. The lower bound $4t$ follows by decoding an acyclic set successively from the broadcast with all outside messages fixed. Thus a length-$4t$ code suffices. If $S_G=S(E)$, the excluded primes are decidable in $S_G$ and the partial products in (1) witness right enumerability from above. Density one requires $E=\varnothing$. This proves necessity in Theorem 1.

Conversely, the cited prime spectrum theorem effectively converts an enumeration of a set of primes $P$ into a graph of the required type with thresholds $h_p$ finite precisely for $p\in P$. Its length is $4t$ if $t v_p(b)\ge h_p$ for each prime divisor of $b$, and $4t+1$ otherwise. All thresholds at the finitely many divisors can be met simultaneously exactly when every prime divisor belongs to $P$. Hence it suffices to make $P$ c.e. with the desired properties. The case $D=1$ uses all primes.

## 2. A sparse computable supply of primes

Start above any prescribed prime bound. At stage $k=1,2,\ldots$ read consecutive blocks of $k$ successive unused primes. Retain the first of each block until the sum of reciprocals retained in this stage reaches one, then pass to stage $k+1$. Each stage terminates since the sum of all prime reciprocals diverges and the first reciprocal of each block is at least its average. The sequence of retained primes is computable and increasing, has divergent reciprocal sum, and the gaps in its prime indices tend to infinity. Consequently its count up to $x$ divided by the number of all primes up to $x$ tends to zero.

Partition this sequence computably into countably many columns with divergent reciprocal sums. At round $j$ visit columns $0,\ldots,j$ and for each give it the next consecutive run with reciprocal sum at least one. All rounds terminate and the column of any retained prime is computable.

## 3. Realizing a prescribed Euler product

We first give a uniform construction without degree coding. Given a c.e. set $A$, fix a computable enumeration by stages. Suppose $D_0\in[0,1]$ is given by a program computing a right-c.e. name relative to $A$. We use any computable list of the divergent columns from Section 2 indexed bijectively by all pairs $(n,w)$ of nonnegative integers. There is a co-c.e. subset of their primes with product (1) equal to $D_0$. Membership in its complement is a computable finite disjunction of membership questions to $A$ or a Boolean constant.

Indeed take a nonincreasing $A$-computable sequence $q_n$ of positive rationals with $q_0=1$ and limit $D_0$. This is uniform by truncating the original name to $[0,1]$, taking a running minimum and then the maximum with $2^{-n}$. Fix a deterministic oracle calculation of $q_{n+1}/q_n$. Let $w$ encode a candidate complete finite halting transcript, including the first enumeration stage for every claimed positive answer. Use a canonical encoding with no extra data. Verify ordinary transitions, the consistency of repeated answers, every positive stage certificate by finite simulation, and a rational output $u\in(0,1]$. These finite checks are decidable even for candidates unrelated to a halting computation. A passing candidate is valid precisely when none of its negative queries belongs to $A$. For each $n$ exactly one transcript is valid.

In a passing column, starting with product one, mark each prime $p$ in order just when multiplying the current product by $1-1/p$ leaves it at least $u$, updating the product on every mark. This finite-prefix rule is computable on each prime. The product tends to $u$, for a larger limit would force all sufficiently large primes in the column to be marked, contradicting divergence of its reciprocal sum.

Exclude precisely the marked primes of valid columns. A prime passes into the complement immediately if unmarked or in a failing column. Otherwise the complement test is that at least one listed negative query eventually appears in $A$. This proves the disjunctive assertion and gives a computable enumerator without any oracle. The product over exclusions can be grouped by columns by summing the nonnegative numbers $-\log(1-1/p)$, allowing infinite sum. It is
$$
 \prod_{n\ge0}\frac{q_{n+1}}{q_n}=D_0.
$$
In particular this construction works uniformly at both endpoints.

## 4. Preserving the degree

Suppose $D<1$ and choose a rational $c$ with $D<c<1$. Reserve one divergent column separately. From it choose an increasing computable sequence $p_i$, $i\ge0$, with
$$
 1/p_i\le(1-c)2^{-i-1}.
$$
Exclude $p_i$ exactly when $i\notin A$. Allow all remaining primes of the reserved column. The product $R$ over these reserved exclusions is at least $c$ by the sum bound on their reciprocals. It is a computable real relative to $A$ because the reciprocal tails have an effective geometric bound.

Thus $D/R$ belongs to $[0,1)$ and is right-c.e. in $A$. Explicitly divide upper approximations of $D$ by positive lower approximations of $R$ tending to $R$, using $c$ as a floor for the denominators, and take a running minimum. Use Section 3 on the remaining columns with target $D/R$. The combined product is $D$. Declare every prime outside the supply successful as well.

The map $i\mapsto p_i$ is a computable injection witnessing $i\in A$ if and only if $p_i$ succeeds. All prime success tests are disjunctions of positive queries to $A$ or constants. On a composite base conjoin the tests on its distinct prime divisors. This proves Theorem 1 by Section 1. The choice of $c$ need not be uniform in an arbitrary name of $D$. The construction is uniform given any such rational bound, an index for $A$ and the program for the name.

## 5. Uniform upper-density tests

Write $d_N=|S_G\cap[1,N]|/N$ and let $d_{N,s}$ be its increasing computable stage approximations. For rational $q$ the condition $d^*(S_G)<q$ is equivalent to
$$
 \exists u\in\mathbb Q,\ u<q,\quad
 \exists N_0\ \forall N\ge N_0\ \forall s\quad d_{N,s}\le u .
$$
Indeed a strict gap permits a rational bound strictly below $q$ on a whole tail. This is $\Sigma^0_2$ uniformly. It also enumerates the strict upper cut relative to $0'$ since a counterexample to any proposed tail bound is c.e. Taking finite minima starting at one gives a right-c.e. name in $0'$. Conversely Section 3 with $A=0'$ and Section 1 realize every such name by a graph with converging densities.

The weak inequality $d^*\le \alpha$ amounts to $d^*<\alpha+2^{-j}$ for every $j\ge1$, giving $\Pi^0_3$. Equality adds $d^*\ge\alpha$, in $\Pi^0_2$. At one this latter test suffices.

For hardness the following constructions give computable graph indices from ordinary input indices. A $\Sigma^0_2$ condition $\exists v\,\forall w\,R(v,w)$ with computable $R$ can be recognized by search relative to $0'$, asking for each $v$ whether a counterexample exists. A $\Pi^0_3$ condition can be written $\forall i\,B_i$ for a uniform sequence of such $\Sigma^0_2$ conditions. The original input parameter is suppressed.

* For $0\le\alpha<1$ let $k_s$ be the length of the longest initial segment of $B_0,B_1,\ldots$ verified by stage $s$ of dovetailed searches relative to $0'$, with $k_s\le s$. Use the decreasing name
  $$
  \alpha+(1-\alpha)2^{-1-k_s}.
  $$
  The limit is always at least $\alpha$ and equals $\alpha$ exactly if all $B_i$ hold. This proves hardness for both weak inequality and equality.
* For $0<\alpha\le1$ start the name at $\alpha$ and drop to $\alpha/2$ on recognition of the chosen $\Sigma^0_2$ condition. This proves hardness of strict inequality. At $\alpha=1$ complementation gives hardness of equality to one.

Section 3 converts each program for a name relative to $0'$ into an ordinary enumerator, and Section 1 gives the finite graph. For $\alpha<1$ the names are uniformly bounded by $(1+\alpha)/2<1$, so Section 4 with $c=(3+\alpha)/4$ additionally fixes the degree as claimed. No decision about whether the limit equals one is required.

Finally $d_1>d_2$ for two upper densities holds exactly if some rational $q$ has $d_1\ge q$ and $d_2<q$. This is $\Sigma^0_3$ by the preceding tests. Weak order and equality therefore belong to $\Pi^0_3$, and the reductions with a second graph of fixed rational density $\alpha<1$ give hardness.
