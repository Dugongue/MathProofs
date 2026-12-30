# Exponential lower bounds with SAT gates on linear projections

This is a restricted circuit lower bound. The restriction concerns how information from different parts of a circuit is combined. The functions constructed here are in $\mathsf P$ and consequently have ordinary polynomial-size unrestricted circuits.

## An estimate for products

For each fixed $r\ge1$ identify $m$ bits with $K=\mathbb F_{2^m}$ in a polynomial basis and define

$$
f_r(x)=\operatorname{Tr}_{K/\mathbb F_2}(x^{2^{r+1}-1}),\qquad F_r(x)=(-1)^{f_r(x)}.
$$

Choose the basis deterministically in polynomial time by [Shoup's construction](https://shoup.net/papers/detirred.pdf) of irreducible polynomials in fixed characteristic. For membership in $\mathsf E$ alone, even lexicographic search by trial division through all possible polynomial factors takes $2^{O(m)}$ time.

**Theorem.** Let $L_1,\ldots,L_r$ be arbitrary binary linear maps of rank at most $m-k$. For any functions $g_i$ valued in $[-1,1]$ on their images and any binary polynomial $Q$ of degree at most $r$ in the input bits,

$$
\left|\mathbb E_x F_r(x)(-1)^{Q(x)}\prod_{i=1}^r g_i(L_i x)\right|
\le \eta,\qquad \eta=\left((2^{r-1}-1+2^{2r})2^{-k}\right)^{1/2^r}.
$$

There is no independence or direct-sum condition on the kernels. Even if each map retains 99 percent of the input dimensions, for fixed $r$ the bound is exponentially small in $m$. Different terms in a sum may use different maps.

The method uses repeated Cauchy–Schwarz as in multiparty communication bounds. For related techniques see [Sherstov on directional derivatives](https://www.cs.ucla.edu/~sherstov/pdf/directional.pdf) and [Gryaznov, Pudlák and Talebanfard on linear branching programs](https://arxiv.org/abs/2201.10997). For the cubic $x^7$, see also [Sharp Entropy Bounds for Polynomial Sumset Extractors](https://hexagonmath.org/2612.03624v1). We give the complete calculation for the estimate.

### Eliminating a factor at each step

Write $\Delta_h P(x)=P(x+h)+P(x)$ in $\mathbb F_2$ and let $U_i=\ker L_i$. For a real function $B$ and a function $g$ bounded by 1 in absolute value and constant on cosets of $U$,

$$
|\mathbb E_x B(x)g(x)|^2
\le \mathbb E_{x\in K}\left|\mathbb E_{u\in U}B(x+u)\right|^2
=\mathbb E_{x\in K,h\in U}B(x)B(x+h).
$$

All variables are uniform and independent. The equality follows by changing variables in two independent translates.

Apply this first with $g_1(L_1x)$. The surviving factor for each $i>1$ is a product of two translates and remains invariant under $U_i$. At later steps square the outer average using Cauchy–Schwarz in the previous shifts, then apply the same inequality in $x$. After $r$ steps the original absolute correlation raised to $2^r$ is bounded by

$$
\mathbb E_{h_i\in U_i}\mathbb E_{x\in K}
(-1)^{\Delta_{h_r}\cdots\Delta_{h_1}(f_r+Q)(x)}.
$$

The derivative of $Q$ here is constant in $x$. The other derivative is affine in $x$ since the power is a product of $r+1$ binary-linear Frobenius powers. A nonconstant affine sign averages to zero. We need only bound the probability of a vanishing linear part.

### Bounding the exceptional shifts

Set $t_0=x$ and $t_j=h_j$ for $1\le j\le r$. In the expansion of the iterated derivative, terms omitting any shift cancel in pairs. A term depending on $x$ must then use each of $t_0,\ldots,t_r$ exactly once in the product of $r+1$ factors. Thus the linear part is

$$
\operatorname{Tr}\det(t_j^{2^i})_{0\le i,j\le r}
=\operatorname{Tr}\left(\sum_{i=0}^r C_i x^{2^i}\right),
$$

where $C_i$ deletes row $i$ and column 0 in the determinant. Signs are immaterial in characteristic two. The Frobenius automorphism $\sigma(x)=x^2$ preserves the trace. By nondegeneracy of the trace pairing the linear part vanishes precisely when $\sum_i \sigma^{-i}(C_i)=0$. Applying $\sigma^r$ converts this condition into

$$
\sum_{i=0}^r C_i^{2^{r-i}}=0.
$$

For completeness, the trace itself is nonzero as a functional because its polynomial is nonzero of degree $2^{m-1}<|K|$. Multiplication by a nonzero element permutes $K$, giving the asserted nondegeneracy.

The probability that $h_1,\ldots,h_{r-1}$ are binary-linearly dependent is at most $\sum_{j=0}^{r-2}2^{j-k}$. Condition on an independent such list. As an ordinary polynomial in $h_r$ the left side has degree exactly $2^{2r}$. The leading term comes only from $C_0^{2^r}$ using row $r$ for $h_r$. Its coefficient is the $2^r$-th power of

$$
\det(h_j^{2^i})_{1\le i,j\le r-1}.
$$

This determinant is 1 for the empty list. Otherwise it is the square of the determinant with exponents $2^0,\ldots,2^{r-2}$, which cannot vanish. A nontrivial dependence of the latter rows would give a nonzero additive polynomial of degree at most $2^{r-2}$ vanishing on the entire span of size $2^{r-1}$.

Thus at most $2^{2r}$ values of $h_r$ can cause vanishing, out of at least $2^k$. Adding the two exceptional probabilities proves the estimate.

## Arbitrary local oracle circuits

For each of $s$ terms allow the intersection of at most $r$ predicates. Each predicate can be an arbitrary circuit, with nested SAT gates, whose only information about $x$ comes from its own linear map of rank at most $m-k$. One may also require a specified value of a global binary polynomial of degree at most $r$ in each term. Such a test is half the sum of 1 and a signed polynomial phase, so each term indicator has absolute correlation at most $\eta$ with $F_r$.

Suppose the union computes $f_r$ exactly. The measure of its positive set is at least $(1-\eta)/2$ by the same estimate with all factors constant. Each term is entirely positive for $f_r$, so its measure is its absolute correlation and is at most $\eta$. Thus

$$
s\ge \frac{1-\eta}{2\eta}.
$$

The same argument applies to the complement. For terms with disjoint accepting sets, even an approximation of accuracy $1/2+\gamma$ under the uniform distribution requires $2\gamma\le (2s+1)\eta$, by expanding the sign of the union as one minus twice the sum of its indicators. More generally any real sum of the displayed products with absolute correlation at least $\gamma$ has sum of absolute weights at least $\gamma/\eta$.

## An unbounded-depth circuit consequence

For $r=2$ the preceding estimate also treats shared circuits of arbitrary depth under a condition on the dimensions of linear spaces. Let the outer circuit use binary AND and OR gates with arbitrary sharing. Its leaves are arbitrary Boolean circuits, including SAT-oracle circuits, on linear maps of rank at most $2m/3$. The chosen map may differ at every leaf.

For a gate $v$, including a leaf, let $S_v$ be the span of all linear forms feeding the leaves below it. Let $C_v$ be the span of the following spaces taken over every path down from the output to $v$. At each AND on the path include the space $S_w$ of the child $w$ off the path. At an OR include nothing. Suppose

$$
\dim(S_v\cap C_v)\le b\qquad\text{at every gate},\qquad b<m/3.
$$

Then any such circuit computing $f_2$ has wire count $w$ satisfying $w+1\ge(1-\eta)/(2\eta)$. Here use $r=2$ and $k=\lceil m/3-b\rceil$ in $\eta$. In particular the lower bound is exponential whenever $b\le(1/3-\delta)m$ for a fixed $\delta>0$. If at most one child of each OR accepts on any input, the approximation bound above holds as well.

To prove this, start at an accepting output and stop as soon as $\dim S_v\le 2m/3$. While above that threshold, follow any accepting child of an OR. At an AND follow the child of larger support dimension, breaking ties by a fixed rule, and require its sibling to accept. A stopping point exists by the leaf condition. Group the successful paths by their final wire $u\to v$ in the direction of descent. Stopping at the output itself gives at most one additional term.

For each final wire the function of $v$ depends only on a basis of $S_v$. The condition that some permitted path down to this wire has all required siblings accepting depends only on the sibling spaces along those paths. Indeed the earlier stopping and larger-child rules are structural, and acceptance of the chosen child at each OR follows backwards from acceptance at $v$ and the sibling tests. These two predicates together characterize the inputs covered by the wire.

If $u$ is an OR, the sibling spaces lie in $C_u$, whose dimension is at most $m-\dim S_u+b<m/3+b$. If $u$ is an AND, then $\dim S_v\ge\dim S_u/2>m/3$, since the two child spaces sum to $S_u$. All required sibling spaces lie in $C_v$, with dimension at most $m-\dim S_v+b<2m/3+b$. In both cases each of the two predicates therefore has a map of rank at most $m-k$. The output-only case uses a constant second predicate. The exact union bound applies. Under the stated OR condition the accepting path is unique, so the pieces are disjoint.

The path argument is related to the balanced rectangle method of [Bova, Capelli, Mengel and Slivovsky](https://ijcai.org/proceedings/2016/147). The use of linear forms here allows overlapping information. For example two rank-$\lfloor 2m/3\rfloor$ maps may both involve every input coordinate. The estimate for products does not require the outer circuit's intersection bound.

Nothing restricts the number or adaptivity of SAT queries **inside** a leaf. The restrictions on information reaching each leaf and on its combination with the rest of the circuit are essential to the proof. In particular the result gives no exponential lower bound for an unrestricted SAT-oracle circuit.

## One language for every fixed number of predicates per term

The product lower bounds can hold simultaneously for a single language in the worst case. On input $1^r0x$ with $1\le r<|x|$ use $f_r(x)$, and reject all other words. This language still lies in $\mathsf P$ since the exponent is evaluated with $O(r)$ squarings and multiplications, followed by a trace.

Fix any constant $r\ge1$ and any $\delta>0$ less than 1. Consider the union-of-intersections model with at most $r$ predicates per term on total length $n$, with each linear map of rank at most $(1-\delta)n$ and optional polynomial tests of degree at most $r$. Fixing the prefix $1^r0$ leaves $m=n-r-1$ bits. The restricted maps are affine with linear rank still at most $(1-\delta)n$, so for all sufficiently large $n$ each kernel on the remaining bits has dimension at least $\delta m/2$. Absorb the constant shifts into the predicate functions. Polynomial degrees do not increase. An exact circuit now gives a representation of $f_r$ to which the preceding estimate applies. Thus one language needs $2^{\Omega_{r,\delta}(n)}$ terms for every such fixed choice, at every sufficiently large length.
