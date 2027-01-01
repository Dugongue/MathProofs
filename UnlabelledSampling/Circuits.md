# Sharp circuit bounds for naming and choosing at one observation time

How much does a complete invariant help in choosing a representative? We give a relativized example where the invariant is available by direct lookup, almost every description has exactly one partner, and partners always have **equal length**. Even with arbitrary additional exact tests of the original sampling counts, achieving agreement on a constant fraction of pairs costs as much, up to constants, as storing **all** hidden counts by Boolean circuits.

The main ingredient is a direct product theorem for adaptive polynomial zero tests. It permits each query to mix every row of a random array and the entire degree budget to be spent on one row. This makes the lower bounds simultaneous over nonuniform circuits selected after the oracle is fixed.

## 1. The result

Write $K=2^n$. Choose either $b=64n$ or $b=n^2$. At each $n$ take $K$ independent rows of $N=2^b-1$ independent fair bits in a decision oracle $A$, indexed by $x\in\{0,1\}^n$. Rows at different lengths are independent. Let $W_x$ denote the weight of row $x$. A second source of randomness supplies names as specified in §2. Use the joined decision oracle

$$
B=A\oplus E_A\oplus H,
$$

where $E_A$ tests whether a supplied Boolean circuit with $A$ gates accepts exactly a supplied number of inputs, and $H$ gives individual bits of the names. The count tests range over **all** circuits using $A$. They have no internal access to $H$ or to $E_A$. The outer circuit may use all three parts adaptively.

Use a finite basis of ordinary Boolean gates with bounded fan-in. An oracle gate takes an explicitly wired binary query and returns one bit. Charge size for gates, wires, inputs, output positions and random bit positions. All lists are explicit. Exact-count records explicitly describe the input wires and gates of the tested circuit, with at least one bit per gate. Invalid queries return zero.

**Theorem 1.** For either choice of $b$, there is a uniform family of fair-bit preparations using $A$ with the following properties.

* For every fixed $m\ge2$ use the same $2m$ initial fields throughout the family. Observe one vertical velocity at one time. All preparations have identical initial moments of orders below $m$. Different mean readings first differ at order $m$.
* Classes of descriptions with the same reading have size at most two, with equal lengths $\Theta(b)$ within each class. A fraction at least $1-2^{-2b}$ of descriptions at parameter $n$ belong to pairs. Equality is decidable with at most one exact-count query. A complete invariant takes polynomial time with $H$ alone.
* With probability one, the following bounds hold simultaneously for all sufficiently large $n$, all $n\le s\le bK/n$ and all randomized circuits of size at most $s$ with oracle $B$.

For **agreement**, sample a two-element class uniformly. On the two inputs the lists must contain some common member of this class. Allow arbitrary other entries, even invalid ones, and arbitrary coupling of the two runs preserving their marginals. The probability of agreement is at most

$$
O\!\left(\frac{sn}{bK}\right).
\tag{1}
$$

For **order**, predict on uniform $x$ whether the first of two specified preparations has strictly greater calibrated mean. This is precisely the predicate $W_x>N/2$. The probability of success is at most

$$
\frac12+O\!\left(\sqrt{\frac{sn}{K}}\right).
\tag{2}
$$

For every fixed $0<\delta<1$ both bounds are sharp up to constants for $2^{\delta n}\le s\le bK/n$, with the advantage in (2) capped at $1/2$. For (1) the matching circuits can always return a single equivalent description. Perfect canonization costs $\Theta(bK/n)$ and exact order on the specified comparisons costs $\Theta(K/n)$.

Thus, with linear description lengths, a constant fraction of agreement already requires $\Omega(2^n)$ size. With quadratic description lengths the ratio between the two exact size thresholds is of order $n^2$.

In particular there is a length-preserving equivalence relation in $\mathsf{Ker}^B$ without polynomial-size canonical forms, even allowing randomized lists with inverse polynomial agreement. Here $\mathsf{Ker}^B$ means having a polynomial-time complete invariant relative to $B$. Invalid strings can be given disjoint singleton names. Also, **for almost every $A$ alone**, the language $W_x>N/2$ belongs to $\mathsf{PP}^A$ but requires size $\Omega(2^n/n)$ for constant average advantage with $A$ and $E_A$ gates. In particular

$$
\mathsf{PP}^A\not\subseteq \mathsf P^{\mathsf C_{=}\mathsf P^A}/\mathrm{poly}.
$$

Indeed the majority machine samples a $b$-bit address and uses a fair coin on the one unused address. Exact-count records are complete for $\mathsf C_{=}\mathsf P^A$ by [Comparing, naming and reproducing one exact mean, §2](../UniversalSampling/Names.md). Any polynomial-time computation with advice and this complete oracle unrolls to polynomial size. The lower bound without $H$ concerns an event depending only on $A$, so follows also by dropping $H$ from the joint model. The oracle $A$ can be filled with independent fair bits on all unused addresses.

## 2. A hidden translation

Use $Q=2^{3b}$. In each row take descriptions

$$
L(x,i),\quad R(x,j),\qquad 0\le i,j<Q .
$$

Encode the side by one bit, the row by the prefix-free word $\gamma(x)=1^n0x$, and the index by $3b$ bits. The key within the row is

$$
k(L(x,i))=i+W_x,\qquad k(R(x,j))=j.
$$

Let $a$ be the length of $\gamma(x)$ and $c$ its unsigned value. Assign the calibrated mean

$$
p=2^{-a}\left(c+\frac{k+1}{2Q}\right).
$$

The interior intervals for different rows are disjoint by prefix freeness. Within a row the only nontrivial identifications are $L(x,i)\sim R(x,i+W_x)$ when $i+W_x<Q$. There are $Q-W_x$ pairs in the row. Comparing opposite sides amounts to testing $W_x=j-i$ after checking the range. Here the $A$ addresses for a row are the concatenations of $\gamma(x)$ with all $b$-bit words except the all-ones word, so this count has a small circuit.

The sampler never needs to know $W_x$. Draw an $a$-bit integer, accepting below $c$ and rejecting above it. On equality choose uniformly among $2Q$ slots. Give the left description $i+1$ certain acceptances followed by $N$ slots accepting on the corresponding row bit. Give the right description $j+1$ certain acceptances. All other slots reject. The rule uses polynomial time with at most one $A$ query.

For the physical reading use [One time, every order, §§1–2](../ContrastThresholds/Windows.md) and [the two parity laws](../UniversalSampling/Names.md). The cited construction supplies small horizontal initial data for unforced incompressible Navier–Stokes on $\mathbb R^3$ with viscosity one. Choose one field from each pair with coefficient $1/\sqrt m$, uniformly over even choices on acceptance and odd choices on rejection. Their two mean vertical velocities $v_E,v_O$ at the origin at time one are distinct. The resulting mean $v$ satisfies $(v-v_O)/(v_E-v_O)=p$. The moment assertion follows from the parity laws, with the same radial energy spectrum in every trial. The order comparison in (2) uses $L(x,0)$ and $R(x,\lfloor N/2\rfloor)$. All questions concern finite descriptions.

Independently for each row choose a uniform injection

$$
\pi_x\colon\{0,\dots,Q+N-1\}\longrightarrow\{0,\dots,2Q-1\}
$$

independent of $A$. On a description and bit position, $H$ supplies the specified bit of the $(3b+1)$-bit word $\pi_x(k)$. It has no inverse interface. The row and this word form a complete invariant. The random names matter because the numerical key itself would immediately reveal the translation on a left input.

## 3. A direct product bound for adaptive zero tests

Consider $k$ independent rows of $N$ fair bits each, with $N$ odd. A finite decision tree tests real polynomials for zero. The sum of total degrees along every branch is at most $kD$. Coefficients are arbitrary, and independent randomness is allowed. The following bounds hold with an absolute constant $C$.

**Lemma 2.** The probability of predicting every majority correctly is at most, for each $\lambda>0$,

$$
\left[e^{\lambda D}\left(\frac12+\frac{C}{\lambda\sqrt N}\right)\right]^k .
\tag{3}
$$

If the output is a list of at most $L$ integers for each row, the probability of hitting every row weight is at most

$$
\left[\frac{C(D+L+1)}{\sqrt N}\right]^k .
\tag{4}
$$

For integral $D$ and $L\ge1$, independent tests of $D$ central weights per row followed on failure by listing the next $L$ central weights match (4) up to absolute factors in the base, capped at one. This uses the binomial formula on the central $\lfloor\sqrt N\rfloor$ layers.

**Proof.** Fix the coins. In the argument of [the single-row zero-test lemma, §4](../UniversalSampling/Names.md), order the leaves with zero branches first. The product $p_u$ of queried polynomials answered nonzero on the path to leaf $u$ vanishes on every earlier leaf and nowhere on its own leaf. We change the space in which to count independent functions.

For an integer $r$ between $0$ and $N$, let $F(r,t)$ be spanned by squarefree monomials whose degrees $j_1,\dots,j_k$ in the respective rows satisfy

$$
\sum_{i=1}^k (j_i-r)_+\le t.
$$

If $C_u$ is the correct set in leaf $u$ and the path budget is $kD'$, then

$$
\sum_u \dim(F(r,0)|_{C_u})
\le \dim F(r,kD')
\le\left[e^{\lambda D'}\sum_{j=0}^N\binom Nj e^{-\lambda(j-r)_+}\right]^k .
\tag{5}
$$

Indeed, for each leaf take functions in $F(r,0)$ independent on its correct set up to the displayed rank. Multiply each by $p_u$. They remain independent within the leaf, and jointly by triangularity. Reduction on the Boolean cube puts each product in $F(r,kD')$, since an added monomial can increase total excess by at most its total degree. The second bound weights each admissible monomial by at least one using the exponential of $\lambda$ times the unused budget.

For majority use $r=(N-1)/2$ and $D'=D$. Polynomials of degree at most $r$ interpolate arbitrary functions on each majority side. On the lower side, evaluating squarefree monomials on the subset indicators of size at most $r$ gives a triangular inclusion matrix with unit diagonal. For the upper side complement the bits. Products of these interpolants work on the product of prescribed sides, so the left side of (5) counts all correct inputs. Divide by $2^{Nk}$. The lower half has mass $1/2$, and the rest of the weighted sum is bounded by the largest binomial mass $O(1/\sqrt N)$ times $1/(e^\lambda-1)$. This proves (3).

For lists, refine the leaves by testing each proposed weight individually, so $D'=D+L$. Each nonempty correct set now lies in a product of fixed weight slices. Put $d=D'+1$. We may assume $d\le\sqrt N$ and $N$ sufficiently large, increasing $C$ for the remaining cases. Take

$$
r=\left\lfloor\frac N2-\frac{N}{8d}\right\rfloor,\qquad
M=\binom N{\lfloor N/2\rfloor}.
$$

On a single slice of weight $w$, the rank of degree at most $r$ is at least $\min(\binom Nw,\binom Nr)$. If $w<r$ or $N-w<r$, use indicators of the ones or zeros of each point. Otherwise the degree $r$ squarefree monomials are independent there. To see this, suppose a linear combination vanishes. Exchange the values $1,0$ in two coordinates and subtract. The differences of coefficients for $r$-sets exchanging those coordinates give a vanishing combination of degree $r-1$ on the weight $w-1$ slice in $N-2$ coordinates. Induction from constants shows these differences vanish. All coefficients are therefore equal, and their common value times $\binom wr$ is zero.

Ranks multiply on a product of slices by tensoring evaluation matrices. The ratio of rank to number of points is at least $(\binom Nr/M)^k$. The same lower bound holds on **every subset** of that product. Choose a maximal independent set of point evaluations on the product and permute coordinates uniformly and independently within each row. The resulting evaluations stay independent, while transitivity gives expected intersection with the subset equal to its size times the original rank fraction. Thus the left side of (5) is at least $(\binom Nr/M)^k\sum_u |C_u|$.

Set $\gamma=\log((N-r+1)/r)$. The choice of $r$ gives $\gamma=\Theta(1/d)$ since $1\le d\le\sqrt N$. Decreasing successive ratios of binomial coefficients give

$$
\binom Nj\le\binom Nr e^{\gamma(j-r)}
$$

on both sides of $r$. Take $\lambda=2\gamma$ in (5). The exponential prefactor in the brackets is bounded, and the sum there is at most $\binom Nr\sum_{h\in\mathbb Z} e^{-\gamma |h|}=O(d)\binom Nr$. Cancel $\binom Nr$ and use $M/2^N=O(1/\sqrt N)$ to obtain (4). Averaging over the coins completes the proof. $\square$

## 4. Simulating many inputs together

Fix a circuit before sampling the oracle. For the order task let $h_x$ be its conditional probability of correctness on row $x$, given the entire oracle. For the list task choose a side and an index uniformly and independently in the row. Each opposite-side description of the same row in the output list suggests a weight, namely the right index minus the left index. Let $h_x$ be the conditional probability that these suggestions include $W_x$, averaging over the input choice and the coins.

**Lemma 3.** For either task and every set $T$ of $k\ge1$ rows at parameter $n$,

$$
\mathbb E\prod_{x\in T} h_x\le q^k,
\qquad
q=
\begin{cases}
2^{-b/3} & \text{for lists},\\
1/2+2^{-b/8} & \text{for order},
\end{cases}
\tag{6}
$$

for all sufficiently large $n$, uniformly for $s\le bK/n$.

**Proof.** Run the circuit once per row in $T$, with independent choices for each run. Given the oracle, the probability of simultaneous success is the product on the left. Fix all row bits and injections outside $T$ and all unused oracle bits. Simulate the entire batch by a single randomized zero-test tree in the $kN$ remaining row bits.

An $A$ query costs at most one degree. At a gate for $E_A$ the query word is already determined along the current path. For each fixed input of the specified inner circuit, expand its evaluation into a decision tree of $A$ queries. Each accepting path has indicator a product of at most $s$ bit or complemented-bit factors. Summing these indicators over paths and inputs and subtracting the target yields a polynomial of degree at most $s$. Its zero test gives the desired answer. This expansion is used only for its degree.

For $H$, share a record of all queried descriptions and their name words across the batch. In each active row draw an independent random ordering of the $2Q$ possible words. A new description is compared with earlier descriptions of this row. On the same side this requires only an index comparison. On opposite sides it costs one linear test of the weight per comparison. If a key has been seen, reuse its word. Otherwise give it the next unused word. Return the requested bit. For every fixed array of row bits this has the joint law of the random injections, even under adaptive choices, by uniform sampling without replacement. The random orderings are independent of the bits. In particular the simulation never needs to evaluate the numerical key.

The total degree is at most $ks+ks^2+(ks)^2$, so we may take $D\le 3ks^2$ in Lemma 2. Also $L\le s$. For either choice of $b$, eventually $D+L+1\le2^{4n}$ and $b\ge64n$. Equation (4) gives the list bound. Taking $\lambda=N^{-1/4}$ in (3) gives the order bound. $\square$

## 5. From simultaneous success to circuit size

Although the $h_x$ can depend on all rows, (6) gives for each $t>0$

$$
\mathbb E\exp\!\left(t\sum_x h_x\right)
\le \mathbb E\prod_x(1+(e^t-1)h_x)
\le (1+q(e^t-1))^K .
\tag{7}
$$

Use convexity on $[0,1]$ and expand the product. For lists take $t=b(\log 2)/4$. The right side is at most $\exp(K2^{-b/12})\le2$ eventually. Hence for a constant $a>0$

$$
\Pr\!\left(\sum_x h_x>a\,sn/b\right)\le 2^{1-asn/4}.
$$

For order, the logarithm of $1+q(e^t-1)$ has value zero and derivative $q$ at zero, with second derivative at most $1/4$ everywhere. By (7) with $t=4u$,

$$
\Pr\!\left(K^{-1}\sum_x h_x>q+u\right)\le e^{-2Ku^2}.
$$

Take $u=a\sqrt{sn/K}$. The excess of $q$ over $1/2$ is negligible at this scale.

There are at most $2^{O(s\log(2s))}=2^{O(sn)}$ circuits through size $s$, by listing gates and ordered wires, including the designated outputs. Taking $a$ sufficiently large and summing the failure bounds over circuits and all eligible $s,n$ gives a convergent series. Almost surely only finitely many lengths fail. This proves (2) and the bound on the total list hit probability simultaneously for circuits with arbitrary nonuniform choices.

On a pair, a common representative in the class requires at least one list to contain the opposite input. This remains true for every coupling. Summing the two endpoint probabilities over all pairs gives at most $2Q\sum_x h_x$, since the single-input hit event contains each corresponding partner event. Divide by at least $K(Q-N)$ pairs to prove (1).

## 6. Matching upper bounds on the required size

A table on $\ell$ input bits with $t$ output bits has Boolean circuits of size $O(t2^\ell/\ell)$ for $\ell\ge 1$. For large $\ell$, split off $r$ suffix bits with $\ell/4\le 2^r\le\ell/2$. Build all prefix indicators by successively extending shorter indicators at total size $O(2^{\ell-r})$. Build every Boolean function of the suffix from its minterms at cost $O(2^r2^{2^r})$. For each output bit, each prefix selects a known suffix function. Take the disjunction of those functions gated by their prefix indicators. This proves the bound, absorbing small $\ell$ in the constant.

Store $W_x$ on a block of $q=2^\ell$ rows with a fixed leading prefix, using a table on their free suffix. Return every left input unchanged. For a right input in the block return the corresponding left input when the subtraction $j-W_x$ is nonnegative. Otherwise return the input, as also outside the block. This always gives an equivalent description. The size is $O(bq/\ell+b+n)$, and agreement holds on at least $q(Q-N)/(KQ)$ of the pairs. When $s\ge2^{\delta n}$ take $q$ a power of two comparable to $sn/b$ with a sufficiently small constant depending on $\delta$. Then $\ell=\Theta_\delta(n)$, and the size fits $s$. Storing all rows gives perfect canonization. Storing the majority table alone gives exact order in size $O(K/n)$.

For the matching advantage in (2), divide the $K$ rows into $q=2^\ell$ equal groups by the first $\ell$ bits. Store the more frequent majority answer in each group, resolving ties arbitrarily. With $S_i$ the sum of the true majority signs in group $i$, the advantage is

$$
\frac{1}{2K}\sum_{i=1}^q |S_i|.
$$

Each group has $h=K/q$ independent fair signs since $N$ is odd. Thus $\mathbb E S_i^2=h$ and $\mathbb E S_i^4=3h^2-2h$. By Cauchy–Schwarz applied on $\{S_i^2\ge h/2\}$, this event has probability at least $1/12$. By independence and the variance bound for a sum of indicators, except with probability $O(1/q)$ at least $q/24$ groups have this property. Summing over all powers of two $2^{\delta n/2}\le q\le K$ and all $n$ shows that almost surely the advantage is eventually $\Omega(\sqrt{q/K})$ for every such choice. A sufficiently small constant times $\min(sn,K)$ rounded down to a power of two gives a table fitting size $s$ and the claimed order of advantage. Intersecting over rational choices of $\delta$ suffices for all fixed $\delta>0$. This concludes Theorem 1. $\square$
