# The first improvement for a product with a grid factor

We prove a delay bound for ordinary Shannon capacity with a matching upper bound on the first improving length. The lower estimate survives mixed products and gives uniqueness. For the upper estimate we stop a component pattern at a late return of a simple random walk, then fill the remaining coordinates with independent letters.

Use the [grid construction and its two certificates](Grid.md). Let $F$ be a nonempty disjoint union of $m$ such grid blocks and any number of isolated vertices, with $\lambda=\Theta(F)$. We allow zero grid blocks if $F$ has at least one vertex.

## 1. The graph and theorem

On the even-weight subspace of $\mathbb F_2^7$ the dot product is alternating and nondegenerate since the all-ones vector spanning its orthogonal complement has odd weight. On the 63 nonzero vectors let $G$ join distinct orthogonal pairs and $H$ join pairs with dot product one. This complementary pair is discussed in [Mergen's note](https://www.gokhanmergen.com/agentic-information-theory/papers/shannon-union-antiflag.html). Set

$$
Y=63G+64H,\qquad X=Y\boxtimes F,\qquad T=1008\lambda .
$$

Here sums and multiples mean disjoint union. For an integer $2\le R<T$, form $J=E_R\vee X$ by joining an independent set $I$ of size $R$ completely to $X$. Write $\delta=T/R-1$.

**Theorem 1.** The capacity of $J$ is $T$. The first length $n_*$ with $\alpha(J^{n_*})>R^{n_*}$ satisfies, for absolute positive $c,C$,

$$
c/\delta < n_*\le C\left(1+\delta^{-1}+\lambda\log(2+m)\right).
$$

At all lengths $n\le c/\delta$ the unique maximum code is $I^n$. More generally, for any list of such graphs, repetitions allowed, capacities multiply exactly on their strong product. Its unique maximum code is the product of the respective independent sides if $n\max_i\delta_i\le c$, where $n$ is the list length.

## 2. Two bounds for partial words

The graph $G$ has a binary fitting matrix of rank at most seven, with entries $1+x\cdot y$, the Gram matrix of the vectors $\mathbf1+x$ in seven coordinates. For the adjacency matrix $A$ of $H$, one has $A^2=16I+16J$ by counting solutions to two binary linear equations, and row sum 32. Thus $I+A/4\succeq J/7$ by decomposing into constants and their orthogonal complement. Here the matrix letter $J$ denotes all ones. This is the real certificate of price seven for $H$. Both graphs have random cliques covering each vertex with probability $1/9$. Indeed each has a seven-clique, from a totally isotropic three-space for $G$ and the vectors $\mathbf1+e_i$ for $H$, and symplectic transformations are transitive by extension to symplectic bases.

For a product with $g$ copies of $G$, $h$ copies of $H$ and any grid factors $F_i$, the two bounds from the grid proof therefore give upper prices

$$
7^g9^h\prod_i\lambda_i,\qquad 9^g7^h\prod_i\lambda_i .
$$

These apply to capacity by repetition. A pair $GH$ has a 63-word diagonal code by complementarity.

We need a partial-word version. Suppose the positions have fixed graphs $Z_i$, each with positive price $t_i$, and all subproducts have capacity at most the product of their prices. Permit blanks in a word, never distinguishing two letters. In a partial code each pair must be distinguished by distinct nonadjacent letters at some position specified by both. If $S(w)$ is the set of specified positions then

$$
\sum_w \prod_{i\in S(w)}t_i^{-1}\le1. \tag{1}
$$

Here the price hypothesis is required also for products with repeated factors. To prove this, concatenate $k$ partial words and group by the vector $a$ counting uses of each original position. Each class has size at most $\Theta(\prod_i Z_i^{a_i})$. Indeed remove unused positions and add blank slots so there are exactly $M a_i$ slots of each retained kind, with $M\ge2$. Repeat this class $\ell$ times, and fill blanks in order within each kind using an optimal code on $U^{(M-1)\ell}$ where $U=\prod_i Z_i^{a_i}$. Distinct outer words remain distinguished and distinct fillings distinguish copies of the same word. Thus the class size to power $\ell$ times $\alpha(U^{(M-1)\ell})$ is at most $\alpha(U^{M\ell})$. Take roots and pass to the limit. Each class now contributes at most one to the $k$th power of the sum in (1), and there are only polynomially many classes for fixed list length. Taking roots proves (1).

## 3. A strict estimate by changing the law of labels

Consider a partial code on $X_i=Y\boxtimes F_i$ at positions $1,\ldots,n$. Independently choose a labeled component of $Y$ at each position. Give each copy of $G$ probability $8/1008$ and each copy of $H$ probability $(63/8)/1008$. The signs $d_i$ equal to $+1$ for $G$ and $-1$ for $H$ are fair. Retain words whose specified labels agree with the choices.

Apply (1) to the retained words using each of the two product prices, assigning $F_i$ its price $\lambda_i$ in either case. Put $u=\log(8/7)$, $v=\log(9/8)$ and $\eta=v/(u+v)$. Combine the two inequalities with weights $\eta,1-\eta$ and take expectations. A word contributes

$$
B(D)\prod_{i\in S(w)}T_i^{-1},\qquad
D=\sum_{i\in S(w)}d_i,\qquad B(D)=\eta e^{uD}+(1-\eta)e^{-vD}.
$$

Here $D$ is determined by the specified labels. We have $B(0)=1$, $B'(0)=0$ and strict convexity. Thus $B(D)\ge1+\gamma$ on nonzero integers for an absolute $\gamma>0$.

Now change the probability density relative to independent choices to

$$
1+\beta\left(\operatorname{Re}\prod_{i=1}^n(1+\mathrm i z d_i)-1\right),
\quad z=1/(10\sqrt n),\quad
\beta=\min(1/10,\gamma/(10+10\gamma)).
$$

The product has modulus at most $\exp(nz^2/2)<2$, and expectation one. Thus the density is positive of mean one. On fixing specified labels, the same formula with the product restricted to them is the conditional mean of the density. For nonzero $D$ this factor is at least $1-3\beta$, so the corrected multiplier is at least $1+\gamma/2$. For $D=0$ the restricted product is $(1+z^2)^{|S(w)|/2}$, at least $1+|S(w)|z^2/2$ by the binomial theorem. For an absolute $\epsilon>0$ this gives

$$
\sum_w(1+\epsilon |S(w)|/n)\prod_{i\in S(w)}T_i^{-1}\le1. \tag{2}
$$

Choose $c=\min(1/4,\epsilon/4)$. If $n\max_i\delta_i\le c$ then for every nonempty $S$,

$$
\prod_{i\in S}(T_i/R_i)\le e^{c|S|/n}<1+\epsilon|S|/n .
$$

Thus the sum in (1) for prices $R_i$ is strictly below one in any nonempty partial code with at least one specified position per word.

## 4. Returning to complete words

Fix $y\in\prod I_i$. In a code on the product of joins keep words agreeing with $y$ wherever they use an independent side, then turn the independent positions into blanks. This gives an injective partial code because distinctions must occur on the $X$ sides. A word with $X$ positions $S$ survives for exactly $\prod_{i\in S}R_i$ choices of $y$. Summing (2) without its extra gain over all $y$ gives

$$
\sum_w\prod_{i\in S(w)}(R_i/T_i)\le\prod_i R_i.
$$

Each summand is at least $\prod_i(R_i/T_i)$, proving the capacity upper bound after repetition. In the short range use the strict estimate at prices $R_i$ instead. A partial code containing an all-blank word consists only of that word, contributing one. If any complete word uses an $X_i$, some choice of $y$ gives strictness. Only the full product of independent sides can maximize.

For the opposite capacity bound expand $Y^{2j}$, take patterns with $j$ occurrences of each kind and pair the $G,H$ positions diagonally. The size obtained is

$$
\binom{2j}{j}63^j64^j63^j=1008^{2j}\binom{2j}{j}2^{-2j}.
$$

The last factor has root limit one. Thus each $X_i$ supplies capacity at least $T_i$. Concatenation proves the matching product bound.

## 5. An improving code from late returns

For a fair sign string of length $n$, stop at its first return to partial sum zero in $[\lceil n/2\rceil,n]$, discarding strings with no such return. For all large $n$ the probability of stopping is at least an absolute $\zeta>0$. Indeed the expected number of returns in the window is at least $c_1\sqrt n$, by the central binomial estimate at even times. Conditional on the first such return and its time, the expected number including it is at most $1+C_1\sqrt n$, by independence of future steps and the same estimate from above.

For every stopping prefix of length $r$, use all compatible component labels of $Y$, pair its positive and negative positions diagonally and use an optimal $F^r$ code. Finish with arbitrary letters of $I$ in the remaining $n-r$ positions. Distinct stopping prefixes are incomparable by extension and differ at a common specified sign. Different component labels always distinguish. Thus all these words combine into one code. Per sign prefix their number is

$$
(63\cdot64\cdot63)^{r/2}\alpha(F^r)R^{n-r}
=2^{-r} T^r\,\frac{\alpha(F^r)}{\lambda^r}R^{n-r}.
$$

For $n\ge C_2\lambda\log(2+m)$ the [uniform grid estimate](Grid.md) makes the fraction at least $1/2$ throughout the window. Hence the size is at least

$$
R^n(\zeta/2)(1+\delta)^{n/2}.
$$

This exceeds $R^n$ once $n\ge C_3(1+\delta^{-1})$ for a sufficiently large absolute constant. This proves Theorem 1. Using all the late stopping times avoids the factor of order $n^{-1/2}$ that would arise from insisting on balance exactly at the last position.
