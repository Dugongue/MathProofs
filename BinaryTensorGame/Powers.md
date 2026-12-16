# Exact amplification and a uniform algorithm for binary symmetric powers

Index a binary array $S$ by nonempty subsets of $[n]$ of size at most $t$, for $n,t\ge1$. A move at $x\in\mathbb F_2^n$ adds $x_A=\prod_{i\in A}x_i$ at $A$. This is $x^{\otimes t}$ with repetitions suppressed. Every array is attainable by triangular elimination using indicators of the indexing sets in decreasing size. Write $L_t(S)$ for the minimum move count. Input lists all nonzero entries, with omitted entries zero and dimension and order in unary.

## An exact formula

Adjoin $h\ge1$ coordinates $H$ and raise the order to $t+h$. Place $S_A$ at $A\cup H$, put a chosen bit $p$ at $H$, and set everything else to zero. Call this array $D_p S$. If $m=L_t(S)$ and $b$ is the binary sum of $p$ and the parity of $m$, then

$$
L_{t+h}(D_p S)=2^h m+(2^h-1)b.
$$

Partition moves $(x,Z)$ by tag value $z\in\mathbb F_2^h$. Multiply the indicator $\prod_{z_i=1}Z_i\prod_{z_i=0}(1+Z_i)$ by $x_A$ for any original index $A$. This fits the degree budget. Summing over moves gives $S_A$ since only the full tag monomial survives. Each part needs at least $m$ moves. For nonzero $z$ the indicator itself has no constant term, so the part also has parity $p$. This proves the lower bound. Repeat a minimum solution identically at all tags. Monomials missing a tag sum to zero, and the full tag product selects one copy. If $b=1$, append $(0,z)$ for every nonzero $z$. These extra moves affect only the pure full tag moment, as required.

## Decision and approximation

Apply [Obozov et al., Theorem A and Proposition 9.1](https://hexagonmath.org/2612.02107v1) at order three. Their graph instances have a polynomially bounded positive lower bound $k=4d$, attained precisely for three-colourable graphs. With $p=0$ the new yes cost is $K=2^h k$, while every no cost is at least $K+2^{h+1}-1$.

* For every fixed final order $T\ge3$, deciding the threshold is NP-complete even with a promised lower bound equal to the threshold. All nonzero supports can be required to contain a fixed set of $T-3$ coordinate labels. Use the original result for order three and the formula above otherwise. Triangular elimination bounds the certificate size.
* For variable order with a unary threshold, distinguishing $L=K$ from $L>K+2K^{1-\epsilon}$ is NP-hard for each fixed $0<\epsilon<1$. Choose an integer $a$ with $(a+1)\epsilon>1$ and $h=\lceil a\log_2(k+2)\rceil+c$. Then $2^h/K^{1-\epsilon}$ tends to infinity. A sufficiently large fixed positive $c$ covers all smaller $k$. The threshold stays polynomial and the order logarithmic in the original instance size. A two-sided estimate within $K^{1-\epsilon}$ would distinguish the cases by comparison with the midpoint of the proved integer gap. This additive result uses sparse input and gives no constant relative gap.

## A kernel independent of the order

For each subset $B$ of size at most $t-1$, including the empty set, form the column $c_B(i)=S_{B\cup\{i\}}$. Each listed $A$ contributes for each $i\in A$ to $B=A\setminus\{i\}$ and also to $B=A$ when allowed. Thus the nonzero columns take polynomial time to build. Let $U$ be their span and $r$ its dimension. Every move contributes a multiple of its vector to each column, so $r\le L_t(S)$.

Choose $r$ coordinates $I$ giving an isomorphism $U\to\mathbb F_2^r$ by restriction, with inverse $J$. Restrict the array to $I$. Any solution restricts, and any restricted solution lifts by applying $J$ to every move. Indeed the projection onto $U$ obtained by restriction followed by $J$ fixes every mode-one fibre of the full order-$t$ tensor, hence fixes every mode by symmetry. Applying it in all modes recovers the original tensor. This proves equality of lengths, including the zero case.

For threshold $k\ge1$, reject $r>k$. Retain moments up to degree $s=\min(t,\lceil\log_2(2k+2)\rceil)$. If $s<t$, at most one set of at most $k$ distinct nonzero moves realizes these moments. Take the symmetric difference of two such sets and add zero if needed to make its size even. The result annihilates all polynomials of degree at most $s$, including constants. A nonempty such set has at least $2^{s+1}$ points. For degree zero this follows by parity. Otherwise split by a coordinate taking both values and multiply test polynomials by each half's linear indicator, obtaining the induction hypothesis on both halves. The bound contradicts size at most $2k+1$.

Enumerate sets of at most $k$ nonzero vectors in dimension $r$ and test the retained moments. Repeated moves cancel. When the cutoff applies, verify the unique candidate, if any, on all restricted moments. This last test can use all $2^r$ subsets. Otherwise the retained test suffices. The time is $2^{O(k^2)}$ times a polynomial in input size, uniformly in order.
