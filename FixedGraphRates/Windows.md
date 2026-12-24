# Incremental rates and the Turing degree of Shannon capacity

Let $`G`$ be a nonempty finite simple graph. Write $`G^n`$ for the $`n`$-fold strong power, $`G^0=K_1`$, and $`\alpha`$ for the independence number. Put

```math
a_n=\log_2\alpha(G^n),\qquad
c=\log_2\Theta(G)=\sup_{n\ge1}a_n/n.
```

Concatenation gives superadditivity of $`a_n`$. The terms are uniformly computable reals, $`a_0=0`$, and $`0\le a_n\le Mn`$ with $`M=|V(G)|`$. These properties suffice for the first two results. In the abstract setting we take $`M`$ to be any given positive integer upper bound on the rates. By superadditivity, $`a_n/n`$ tends to $`c`$.

The incremental rate for $`k`$ uses with $`j`$ auxiliary uses is

```math
r(j,k)=\frac{a_{j+k}-a_j}{k}
=\frac1k\log_2\frac{\alpha(G^k\boxtimes G^j)}{\alpha(G^j)}.
```

This rate can exceed $`c`$. For instance, the pentagon has $`\alpha(G)=2`$, $`\alpha(G^2)=5`$ and $`\Theta(G)=\sqrt5`$, so $`r(1,1)>c`$. The capacity formula is due to [Lovász, *On the Shannon capacity of a graph*](https://doi.org/10.1109/TIT.1979.1055985).

## One large increment per scale

Fix a computable nonincreasing rational sequence $`0<w(n)\le1`$ such that $`\sqrt n\,w(n)`$ is nondecreasing and

```math
\sum_{n\ge1}\frac{w(n)}n=\infty.
```

For example, $`w(n)=4/(4+\sum_{i=1}^n1/i)`$ gives widths of order $`N/\log N`$. At scale $`N`$ call a pair of integers $`(j,k)`$ admissible if $`j\ge0`$, $`k\ge Nw(N)`$ and $`j+k\le N`$. A dyadic scale is a positive integer power of two, including $`1`$.

**Theorem 1.** For any oracle $`X`$ the following are equivalent.

1. $`X`$ computes $`c`$ to arbitrary prescribed absolute precision.
2. $`X`$ computes a function $`p\mapsto L_p`$ of positive integer cutoffs such that at every dyadic scale $`N\ge L_p`$ some admissible pair satisfies $`r(j,k)\ge c-2^{-p}`$.

The second condition asks only for cutoffs. The oracle need neither exhibit a pair nor control the amount by which its rate might exceed $`c`$. For graphs $`c`$ and $`\Theta(G)`$ have the same Turing degree by the computability of exponentiation and of the logarithm on positive reals.

**Proof.** Given $`c`$ and $`\delta=2^{-p}`$, find $`b\ge1`$ with $`a_b/b>c-\delta/2`$ by testing strict inequalities to increasing precision in parallel. For $`N\ge 2bM/\delta`$, superadditivity and nonnegativity give

```math
a_N/N\ge \lfloor N/b\rfloor a_b/N\ge a_b/b-bM/N>c-\delta.
```

Take $`(j,k)=(0,N)`$.

For the converse let $`h(0)=64`$ and $`h(t)=64+\sum_{i=1}^t w(i)/i`$. The following estimate also works for any nondecreasing $`h`$ starting at $`64`$ with increments at most $`w(i)/i`$. Put $`e(t)=t(c-\delta)-a_t`$, a subadditive function with $`e(0)=0`$. Call $`T\ge1`$ a positive record if $`e(T)h(T)/T`$ is positive and at least all the corresponding values for $`1\le s\le T`$. For such $`s`$,

```math
h(T)-h(s)\le w(T)\sqrt T\sum_{i>s}i^{-3/2}
\le 2w(T)\sqrt{T/s}.
```

At a positive record this implies

```math
e(s)\le e(T)\frac{s h(T)}{T h(s)}
\le e(T)\left(\frac{s}{T}+\frac{w(T)}{32}\right).
```

The last bound also holds at $`s=0`$. Subadditivity at the split $`T=(j+k)+(T-j-k)`$ now gives

```math
e(j+k)-e(j)\ge e(T)-e(T-j-k)-e(j)
\ge e(T)\left(\frac kT-\frac{w(T)}{16}\right).
```

Choose the largest dyadic $`N\le T`$. For every admissible pair at $`N`$ we have $`k/T\ge w(T)/2`$. Consequently all these pairs obey

```math
r(j,k)\le c-\delta-\frac78\frac{e(T)}T. \tag{1}
```

Hence the cutoff condition excludes positive records at $`T\ge 2L_p`$. Every positive running maximum is thus bounded above by $`M h(2L_p)`$. Rearranging gives, for every $`t\ge1`$,

```math
\frac{a_t}{t}\le c\le \frac{a_t}{t}+2^{-p}+\frac{M h(2L_p)}{h(t)}.
```

The function $`h`$ is computable and unbounded. We may make each error term arbitrarily small by first choosing $`p`$ and then $`t`$. This proves the equivalence. $`\square`$

## Simultaneous losses at infinitely many scales

**Corollary 2.** Suppose $`c`$ is noncomputable. For every computable nonincreasing sequence of positive rationals $`\epsilon(N)\to0`$, infinitely many dyadic scales $`N`$ satisfy

```math
r(j,k)<c-\epsilon(N)
```

for every admissible pair at once.

**Proof.** Take $`\delta=0`$ and replace $`h`$ by the sequence starting at $`64`$ with

```math
h(t)=\min\left\{h(t-1)+w(t)/t,\ 
64+1/\epsilon(\max(1,\lfloor t/2\rfloor))\right\}.
```

It is computable and nondecreasing. It is unbounded because the second entry tends to infinity and the allowed increments have divergent sum. If $`e(t)h(t)/t`$ had any finite upper bound, an integer larger than that bound could be fixed in an approximation procedure for $`c`$ using $`0\le c-a_t/t\le B/h(t)`$ with that integer $`B`$. Thus the positive records are unbounded. For the dyadic $`N`$ associated to $`T`$ in (1),

```math
h(T)\epsilon(N)\le 64\epsilon(1)+1.
```

At all records with $`e(T)h(T)/T>(8/7)(64\epsilon(1)+1)`$, inequality (1) gives the claim. Such records yield arbitrarily large scales. $`\square`$

For ordinary graphs the same simultaneous loss holds for every auxiliary graph $`B`$ that is a nonempty finite disjoint union of powers $`G^j`$ with $`j+k\le N`$, for each $`Nw(N)\le k\le N`$. Indeed, if each power occurs $`m_j`$ times, distributivity over disjoint unions gives

```math
\frac{\alpha(G^k\boxtimes B)}{\alpha(B)}
=\sum_j\frac{m_j\alpha(G^j)}{\sum_i m_i\alpha(G^i)}
\,2^{k r(j,k)}<2^{k(c-\epsilon(N))}.
```

## Sharpness for abstract superadditive sequences

**Theorem 3.** Let $`w`$ be computable, rational, nonincreasing and valued in $`(0,1]`$. Suppose $`\sum_n w(n)/n<\infty`$. There is a computable superadditive integer sequence $`a_0=0,a_1,\ldots`$ with increments in $`\{1,2,3\}`$ for which $`c=\lim_n a_n/n<2`$ has the Turing degree of the halting set, yet every sufficiently large integer $`N`$ admits an admissible pair with $`r(j,k)\ge2`$.

**Proof.** We first construct sets of marked positive integers. For a sequence of strictly increasing dyadic periods $`D`$, mark the final $`m_D`$ positions in each successive block of length $`D`$ starting with the block $`1,\ldots,D`$. Here $`0\le m_D\le D/2`$. Retain all earlier marks when adding a period.

In any finite union of these periodic sets, the prefix of each length contains the fewest marks among intervals of that length. To prove this, start with the empty set. On introducing a period $`D`$, the previous pattern has period dividing $`D`$. For lengths at most $`D-m_D`$ the prefix gains no marks and all other intervals can only gain. For lengths between $`D-m_D`$ and $`D`$ the prefix contains every unmarked position of the first period, and no interval of length at most $`D`$ contains more unmarked positions. Longer intervals decompose into full periods and a remainder. This proves the assertion by induction.

Only periods $`D\le 2n`$ can affect the first $`n`$ positions, so the assertion passes to the infinite union. Its prefix count $`F`$ satisfies $`F(n+\ell)-F(n)\ge F(\ell)`$, hence is superadditive. Its limiting density is the supremum of the densities of the finite unions. Indeed, the infinite union contains each finite union, and for any $`n`$ its prefix agrees with a finite union whose prefix density is at most its period density by the minimum property.

Construct two sets independently, with prefix counts $`P(n)`$ and $`Q(n)`$. For the first, use every dyadic $`D`$ starting at a sufficiently large fixed dyadic $`D_0`$ with

```math
m_D=\lceil 2D w(D)\rceil.
```

By monotonicity and dyadic grouping, $`\sum_{r\ge0} w(2^r)<\infty`$. We can therefore fix $`D_0`$ so that $`\sum_{D\ge D_0}m_D/D<1/4`$ over dyadic $`D`$. This also ensures $`m_D\le D/2`$. No uniform choice of $`D_0`$ from an index of $`w`$ is needed. The set is decidable and its density $`d_P`$ is less than $`1/4`$.

For the second, enumerate the halting set $`K\subseteq\{0,1,\ldots\}`$ without repetitions, with at most one output at each stage $`s`$. When $`e`$ appears, choose the least dyadic period $`D`$ larger than the preceding period and at least $`2^s`$ such that $`m_D=Dq_e`$ is an integer multiple of the preceding period, where $`q_e=4^{-(e+2)}`$. Use $`1`$ as the initial preceding period. Such a choice always exists. This set is decidable since stages with $`2^s>2n`$ cannot affect the first $`n`$ positions. Each new suffix covers whole periods of the old pattern, multiplying the unmarked fraction by $`1-q_e`$. Thus

```math
d_Q=1-\prod_{e\in K}(1-q_e)\le\sum_{e\ge0}q_e=1/12.
```

Knowing $`d_Q`$ determines $`K`$ inductively. Divide $`1-d_Q`$ by the factors corresponding to previously decided members below $`e`$. The deficit of the resulting product from $`1`$ is at least $`q_e`$ if $`e\in K`$ and at most $`\sum_{i>e}q_i=q_e/3`$ otherwise. The strict gap allows a decision at finite precision.

Set $`a_n=n+P(n)+Q(n)`$. Superadditivity and the increment bounds follow from the construction, and $`c=1+d_P+d_Q<2`$. Both densities have computable increasing rational approximations given by finite unions. Their sum computes each, since an approximation to the sum bounds the combined error in the two lower approximations. Hence $`c`$ computes $`K`$. Conversely $`K`$ computes $`c`$ by deciding, for rational $`u`$, whether some $`a_n/n>u`$ with $`n\ge1`$, and bisecting a bounded interval.

Finally, take the largest dyadic $`D\le N`$ with $`N\ge D_0`$. Put $`k=m_D`$ and $`j=D-k`$. Then $`k\ge2Dw(D)\ge Nw(N)`$ and all $`k`$ positions in this suffix are marked for $`P`$. Therefore $`a_{j+k}-a_j\ge2k`$. $`\square`$

## Exact realization on each finite window

Fix $`T\ge1`$ and the sequence from Theorem 3. Put $`b_T=\max_{1\le n\le T} a_n/n`$. By [David Ganz, *Universal Inequalities for Zero-Error Codes, Shannon Capacity and Field Bounds*](https://hexagonmath.org/2612.03090v1), [Theorem 9.1](https://hexagonmath.org/pdf/2612.03090v1#page=35), there is a connected finite graph $`Z_T`$ of diameter two and an integer $`R_T>1`$ satisfying

```math
\alpha(Z_T^n)=R_T^n2^{a_n}\quad(0\le n\le T),
\qquad \Theta(Z_T)=R_T2^{b_T}.
```

Indeed, $`E=\{0,\ldots,T\}`$ is downward closed and contains $`1`$. Use $`f(n)=a_n`$ and $`g(n)=nb_T`$. Both vanish at zero, $`f`$ is integral and superadditive as required by (2.3) of that preprint, and $`g`$ is rational and dominates $`f`$. For $`\sum_v\lambda_v v=n`$ the identity $`\sum_v\lambda_v g(v)=g(n)`$ verifies (9.1). This checks all hypotheses of the cited realization theorem.

For every $`D_0\le N\le T`$ some admissible incremental rate of $`Z_T`$ therefore exceeds $`\log_2\Theta(Z_T)`$ by at least $`2-b_T\ge 2-c>0`$. The common shift cancels from this difference. The graphs and shifts may depend on $`T`$. These finite realizations leave open whether a single finite graph has ordinary Shannon capacity of halting degree.
