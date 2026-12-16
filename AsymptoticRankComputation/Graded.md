# Prescribing the growth of a graded family of binary tensors

An unprojected tensor power and a tensor power with compatible coordinate deletions have different universality properties. We give a fixed-cutoff obstruction for the first model. In the second model we prescribe a whole decreasing sequence of upper bounds, up to explicit errors at fixed lengths. The coordinate rule uses logarithmic working space. A graph specialization transfers uniform approximation of Shannon capacity to uniform approximation of the rank growth rate.

## 1. Where the distinction enters

For a fixed complex three-way tensor $A$ write $\widetilde R(A)=\lim_n R(A^{[n]})^{1/n}$, grouping corresponding modes in the tensor powers. Christandl, Hoeberechts, Nieuwboer, Vrana and Zuiddam prove that the sublevel sets of asymptotic rank are Zariski closed and that its values are well ordered in [*Asymptotic tensor rank is characterized by polynomials*](https://arxiv.org/abs/2411.15789).

In particular, for a fixed polynomial pencil $A(z)$ in one variable and any fixed real $c$, the set of integers $e$ such that $\widetilde R(A(e))\le c$ is finite or all of $\mathbb Z$. Indeed the inverse image of the sublevel set is closed on the complex affine line. The conclusion applies separately at each cutoff. It does not supply a uniform algorithm for finding the exceptional integers. Well-ordering also rules out realizing an entire real interval as ordinary asymptotic tensor ranks.

We now allow projections governed by one rule on words. A binary language $L$ is factorial if every contiguous subword of a member belongs to $L$. Assume that $0^n\in L$ for all $n$. Set $L_n=L\cap\{0,1\}^n$ and use the tensors

$$
D_n=\sum_{w\in L_n} e_w\otimes e_w\otimes e_w.
$$

Here $e_w$ is a coordinate vector in dimension $2^n$. Under concatenation of indices $D_{m+n}$ is obtained from $D_m\otimes D_n$ by projecting onto the coordinates in $L_{m+n}$. Every bracketing of successive projections gives the same result. A word surviving the final test survives every intermediate test by factoriality. Equivalently these supports are the nonzero word bases of the successive degrees of the free associative algebra on two letters modulo the monomial ideal of all forbidden words.

Over every field the ordinary rank, geometric border rank and subrank of $D_n$ all equal $|L_n|$, by diagonality and flattening. The ordinary integral rank has the same value. Define

$$
h_n=\frac{\log_2 |L_n|}{n},\qquad h=\lim_{n\to\infty}h_n=\inf_{n\ge1}h_n,\qquad \rho=2^h.
$$

The limit follows by subadditivity of the logarithm, since a word is determined by its prefix of length $m$ and suffix of length $n$ at total length $m+n$. For decidable $L$, the numbers $|L_n|$ can be found by finite enumeration. Hence $h$ and $\rho$ are upper semicomputable, meaning they admit computable decreasing rational upper approximations.

## 2. Realizing a schedule of bounds

The entropy realization principle for binary shifts with polynomial-time decidable languages is due to [Hertling and Spandl, *Shifts with decidable language and non-computable entropy*](https://dmtcs.episciences.org/articles/425). We give the construction below to control the intermediate ranks, the work space and the amount of an input computation visible at each length.

**Theorem.** Let $q_0=1$ and let $q_j\in[0,1]$ be a nonincreasing rational sequence. Suppose that on input $j$ its numerator and denominator are computable in $O(j^2)$ working bits, each having $O(j^2)$ bits. There is a factorial language $L$ with deterministic logarithmic-space membership such that, for

$$
p_j=2^{j(j+3)/2},\qquad j\ge1,
$$

one has

$$
q_j\ \le\ h_{p_j}\ \le\ q_j+2^{-j}+\frac{\log_2 p_j}{p_j},
\qquad
h=\lim_j q_j .
$$

The language through length $p_j$ depends only on $q_1,\ldots,q_j$. The same construction therefore realizes every upper semicomputable real in $[1,2]$ as $\rho$. Given an enumerator of rational upper bounds tending to the desired logarithm, take the least bound printed during its first $j$ computation steps, including 1 as a default and ignoring invalid outputs. This respects the space and bit bounds. The computable increasing functions $\log_2$ and $2^x$ transfer upper semicomputability on these intervals by rational upper approximation.

### Proof

A template is a word in a zero symbol and a free symbol. Its language comprises all binary words that fit somewhere in its periodic repetition, with a free symbol accepting either bit. Start with $P_0$ a single free symbol, $p_0=1$, and let $r_j$ denote the fraction of free symbols in $P_j$. At step $j\ge1$ put

$$
B_j=2^{j+1},\qquad
a_j=\max\left(2,\left\lceil B_j q_j/r_{j-1}\right\rceil\right),
\qquad
P_j=P_{j-1}^{a_j}\,0^{(B_j-a_j)p_{j-1}}.
$$

Inductively $r_{j-1}>0$ and $q_j\le q_{j-1}\le r_{j-1}$, so $2\le a_j\le B_j$. The length is $p_j=B_jp_{j-1}$. Rounding or keeping two live copies gives

$$
q_j\le r_j=\frac{a_j}{B_j}r_{j-1}\le q_j+2/B_j .
$$

The periodic languages decrease by inclusion. No word through length $p_{j-1}$ is lost at step $j$, since two adjacent copies of the old template realize all starting phases for those lengths. Take $L$ to be the intersection of all these languages. Membership through length $p_j$ is exactly the test for $P_j$. Every template language is factorial and contains every all-zero word.

At length $p_j$ each phase gives exactly $2^{p_j r_j}$ words and there are $p_j$ phases. Their union has size between $2^{p_jr_j}$ and $p_j2^{p_jr_j}$. This proves the checkpoint bounds. The full sequence $h_n$ has a limit, so the subsequence determines it.

For an input word of length $n\ge2$, choose the least $j$ with $p_j\ge n$. Then $j^2=O(\log n)$ and $\log p_j=O(\log n)$. Compute the counts of free symbols successively by multiplying the preceding count by $a_i$. Store the $a_i$ in order using $O(\sum_{i\le j}(i+2))=O(\log n)$ bits. All arithmetic in the defining formula uses $O(\log n)$ bits, including intermediate products and integer divisions. At a given position, its digits in the mixed radices $B_1,\ldots,B_j$, least significant first, specify the copy at each level. It is free exactly when every digit is less than the corresponding $a_i$. Enumerate the $p_j$ phases and check each position of the input by modular addition and these digit tests. This uses logarithmic working space. Lengths zero and one are immediate. Equality of three indices and this word test therefore decide each entry of $D_n$ within the same space.

## 3. Decision complexity and graph capacity

Use the uniform indexing in which program $e$ runs for $j$ steps to supply the bounds at stage $j$. For each fixed index the rule above uses logarithmic space in the word length. The index set $\{e\mid \rho_e=1\}$ is $\Pi^0_2$-complete. Indeed the condition says that for each $k\ge1$ some printed bound is below $1/k$. For hardness, given a computable predicate $P(i,u,v)$, run a program searching in turn for a witness $v$ for $u=0,1,\ldots$. After $m$ successful searches print $2^{-m}$. Its limit is zero exactly when $\forall u\,\exists v\,P(i,u,v)$. Even under the promise $\rho\in\{1,2\}$ deciding the endpoint is impossible, by printing zero only on halting.

For a nonempty graph $G$ of order $g$, the independence numbers of the strong powers $G^{\boxtimes m}$ give the Shannon capacity

$$
\Theta(G)=\sup_{m\ge1}\alpha(G^{\boxtimes m})^{1/m}.
$$

For this standard formula see [Alon and Lubetzky, *The Shannon capacity of a graph and the independence numbers of its powers*](https://arxiv.org/abs/cs/0608021). Use a program giving upper bounds tending to $1-\Theta(G)/g$, obtained by finite independence tests and increasingly accurate rational lower bounds for the roots. Uniformly in $G$ the construction gives

$$
\rho_G=2^{1-\Theta(G)/g},\qquad
\Theta(G)=g(1-\log_2\rho_G).
$$

Thus uniform computation of these graph-indexed growth rates is equivalent to uniform computation of Shannon capacity. The same is true of a computable function $J(G,k)$ guaranteeing $h_{p_j}-h\le2^{-k}$ for every $j\ge J(G,k)$. Such a bound suffices by finite counting. Conversely, given $h$ uniformly computable, search for a stage with $q_j-h<2^{-k-1}$ and with the explicit error term in the theorem below $2^{-k-1}$. The first strict inequality can be certified by increasing precision, the second term decreases to zero, and all later stages then satisfy the requested bound.

The computation is encoded in the coordinate deletions. The finite tensors are diagonal, and the limiting invariant is their graded growth rate. In particular $D_1$ always has ordinary asymptotic rank two even when $\rho=1$. This graded construction gives no noncomputability theorem for the ordinary asymptotic rank of a single tensor or for Shannon capacity.

[Overview and companion proofs](README.md)
