# What one transcendental capacity would imply

A single finite graph of transcendental capacity would give a dense family of transcendental excesses over the independence number. All members of any prescribed finite approximation can be hidden from the same initial optimal codes, including mixed codes. This result does not need Schanuel.

## The simultaneous statement

Let $X$ be a finite nonempty simple graph with transcendental Shannon capacity $\lambda$. Fix a positive integer $L$ and a finite list of nonempty open intervals $U_i\subset(0,\infty)$. Then there are positive integers $m_i,R_i$ and a constant $C$ such that for every sufficiently large integer $n$ and every $N\ge n+C$ there exist connected graphs $F_i$ of diameter two on the same $N$ labels with

$$
\alpha(F_i)=n,\qquad
\Theta(F_i)=n+\delta_i,\qquad
\delta_i=m_i\lambda-R_i\in U_i .
$$

Every $\delta_i$ is transcendental. The same labeled independent set $I$ of size $n$ supplies the **unique** maximum code $I^j$ in every strong product of $j\le L$ of the graphs, allowing repetitions and arbitrary order. One can include another graph with excess zero. For any nonzero polynomial with nonnegative integer coefficients, interpreted with disjoint union as addition, strong product as multiplication and one vertex as the unit, the capacity of its graph is the polynomial in the capacities.

For example, one could hide a transcendental excess in any prescribed interval between consecutive integers together with another transcendental excess smaller than any prescribed positive tolerance. The order and independence number needed depend on the intervals and $L$.

## Strictness for partial words

A code of length $j$ is an independent set in the $j$th strong power. Words must be distinguished by distinct nonadjacent letters somewhere. A partial word may also use a wildcard, which never distinguishes letters. Write $r(w)$ for the number of specified positions in $w$. Any partial code $\mathcal A$ over $X$ satisfies

$$
\sum_{w\in\mathcal A}\lambda^{-r(w)}\le1 .
$$

Indeed, for any $0<t<\lambda$ there is a constant $b>0$ with $\alpha(X^k)\ge b t^k$ for all $k\ge0$, by repeating a sufficiently good block and filling the remainder. Concatenate $h$ arbitrary members of the partial code. For each concatenation fill all its wildcard positions jointly with a maximum ordinary code of the corresponding length. Different concatenations retain a distinguishing position. The result has size at least

$$
b\left(t^j\sum_{w\in\mathcal A}t^{-r(w)}\right)^h
$$

and at most $\lambda^{jh}$. Take $h$th roots and let $h$ tend to infinity, then $t$ to $\lambda$.

If the code is nonempty and each word specifies at least one position, equality would make $\lambda$ a root of the monic integer polynomial

$$
Z^j-\sum_{w\in\mathcal A}Z^{j-r(w)} .
$$

Thus equality is impossible even under the weaker hypothesis that $\lambda$ is not an algebraic integer. Since there are only finitely many partial codes through length $L$, there is a positive $s<\lambda$ such that

$$
\sum_{w\in\mathcal A}s^{-r(w)}<1
$$

for all such codes of these lengths.

## From rational approximation to common codes

Write $mX$ for the disjoint union of $m$ labeled copies of $X$, and $E_R$ for the edgeless graph of order $R$. For each interval choose $m_i,R_i$ so that $R_i\ge2$ and

$$
s<R_i/m_i<\lambda,\qquad m_i\lambda-R_i\in U_i .
$$

Indeed choose a bounded subinterval contained strictly between two consecutive integers, with lower integer $a_i$. The fractional parts of $m\lambda$ visit the translated subinterval infinitely often by irrational rotation. For completeness, pigeonholing fractional parts supplies positive multiples with distance $\varepsilon$ to the nearest integer arbitrarily small and nonzero. Successive positive multiples of each such step up to $\lceil1/\varepsilon\rceil$ form a mesh of gaps at most $\varepsilon$ on the circle, in one direction or the other. The same is true after any starting index. Take $m_i$ large and $R_i=\lfloor m_i\lambda\rfloor-a_i$.

Form the join

$$
J_i=E_{R_i}\vee(m_iX)
$$

by putting all edges between its two sides. We prove the product formula and uniqueness directly. In a product of $j$ such joins write $R_\nu,m_\nu$ for the parameters at position $\nu$, and put $T_\nu=m_\nu\lambda$. First take a partial code on the $m_\nu X$ sides. Select one copy independently and uniformly at each position, retaining only words compatible at every specified position. Forgetting copy labels on the retained words gives an injective projection to an $X$ partial code. Taking expectations gives, for $S(w)$ the specified positions,

$$
\sum_w\prod_{\nu\in S(w)} T_\nu^{-1}\le1 .
$$

For $j\le L$ this holds strictly with $R_\nu$ in place of $T_\nu$ whenever the code is nonempty and has no all-wildcard word. Indeed, use the strict estimate at $s$ for each nonempty retained code, which occurs with positive probability. Then $m_\nu s<R_\nu$.

Now take an ordinary code in the product of joins. For each word $y$ on the independent sides keep the codewords agreeing with $y$ at their own independent positions. Replace these positions by wildcards. This gives an injective partial code since the join prevents any distinction across sides. Sum the preceding inequality over $y$. Writing $S(w)$ now for the positions in the $m_\nu X$ sides gives

$$
\sum_w\prod_{\nu\in S(w)}(R_\nu/T_\nu)\le\prod_\nu R_\nu .
$$

Every summand is at least $\prod_\nu(R_\nu/T_\nu)$, so the code has size at most $\prod_\nu T_\nu$. This remains true for repetitions of the product. The opposite capacity bound follows by using the $m_\nu X$ sides throughout, which give exactly $(\prod_\nu m_\nu) X^j$ in disjoint copies. Here $\Theta(mX^j)=m\lambda^j$ follows immediately by taking powers. At lengths through $L$, use the strict estimate with $R_\nu$ instead. Any word using an $X$ side survives for some $y$ and forces strictness there, since an all-wildcard word cannot coexist with it. Hence only the full product of independent sides can maximize.

## Finishing and scope

For $n>\max_i R_i$ set $F_i=E_{n-R_i}\sqcup J_i$ before padding. A product of these graphs splits into disjoint blocks according to the positions using isolated vertices and their labels. The preceding upper bound on each block sums to the product of the proposed capacities. For the reverse bound in a long power of any fixed such product, use only the $m_i X$ sides and the isolated letters. Each block with $k$ positions using $X$ has at least $b t^k$ words per choice of copy labels, with the same $b,t$ as before. Summing and taking roots gives the proposed product with $t$ in place of $\lambda$. Let $t$ increase to $\lambda$. Exactly the same block argument proves the polynomial assertion, expanding products over sums before taking powers. At lengths through $L$ uniqueness on each block gives the asserted common code after identifying the independent labels.

The order before padding is $n+m_i|V(X)|$. Include $E_n$ for excess zero if desired. Take $C=1+\max_i m_i|V(X)|$ and pad every graph with universal vertices to order $N$. Replacing every new letter by any old letter preserves all original distinctions. This preserves capacities in arbitrary products and unions. If a maximum code at a tested length used a universal letter, replacing that occurrence in two different ways with old letters, and fixing all other replacements, would produce two distinct maximum codes before padding. This contradicts uniqueness. The padding guarantees connectivity and diameter two. This proves the simultaneous statement.

**Independent starting values.** Given finitely many algebraically independent capacities $\lambda_i$ instead, use the single-graph proof separately on each with the desired interval. Take common $n,N$ and the same labels. Then their capacities $n+m_i\lambda_i-R_i$ remain algebraically independent by invertible rational affine changes of variables. Individual powers through $L$ still have the common unique maximum codes. The mixed-product assertion above used a single common $X$ and is not asserted for unrelated starting graphs.

The proof shows an equivalence. A transcendental capacity exists for a finite graph if and only if transcendental excesses of connected diameter-two graphs are dense in the positive real axis, even after requiring any prescribed finite length of agreement with the pure independent codes. For the converse, subtracting the integer independence number preserves algebraicity.
