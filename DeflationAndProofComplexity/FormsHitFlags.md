# A flag interpretation and positivity of finite-field hit numbers

Let $B\subseteq[m]\times[n]$ with $m\le n$. Let $H_d(B,q)$ be the [Lewis–Morales hit numbers, Definition 3.1](https://arxiv.org/pdf/1707.08192#page=7), and $M_d(B,q)$ the number of rank $d$ matrices over $\mathbb F_q$ supported on $B$, divided by $(q-1)^d$.

**Theorem.**

1. On every board and for every prime power, $H_d(B,q)$ is the cardinality of a set of decorated flags. There is a partition of the full-rank matrices with class sizes $(q-1)^m H_d(B,q)$, recovering ordinary hit counts on injections represented by zero-one matrices. This answers [Question 6.1 and Conjecture 6.3 of Lewis and Morales](https://arxiv.org/pdf/1707.08192#page=22).
2. Suppose the row labels admit two linear orders such that every column support is an intersection of initial segments in these orders. Then each $H_d(B,q)$ and $H_d(\overline B,q)$ is a polynomial in $q-1$ with nonnegative integer coefficients. This gives an affirmative answer to [Lewis and Morales, Question 6.7](https://arxiv.org/pdf/1707.08192#page=24) for every permutation.
3. Under the same order hypothesis each $M_d(\overline B,q)$ is a polynomial in $q-1$ with nonnegative integer coefficients. This answers the permutation case of the matrix-count question in [Klein, Lewis and Morales, Remark 3.4](https://arxiv.org/pdf/1203.5804#page=6).

The two orders for a permutation $w$ are the position order and the order by the values $w_i$. In the column indexed by $w_j$ the coinversion diagram uses the rows $i<j$ with $w_i<w_j$. For the inversion diagram reverse the value order. Thus both diagrams meet the hypothesis. The theorem gives positivity after the shift in Question 6.7 and does not assert positivity in $q$ itself. For arbitrary boards the coefficient problem of [Chen and Selover, Conjecture 4.1](https://arxiv.org/pdf/2504.09300#page=9) concerns polynomial congruences and is distinct from the value assertion in part 1.

## 1. A recursion for arbitrary column spaces

Let $V$ be a vector space of dimension $m$ over $\mathbb F_q$, with an ordered list of $n$ subspaces $\mathcal U=(U_1,\ldots,U_n)$. Take $M_i(\mathcal U)$ to be the number of tuples $(v_j)$ with $v_j\in U_j$ spanning dimension $i$, divided by $(q-1)^i$. For a board take $V=\mathbb F_q^m$ and $U_j$ the coordinate subspace on the support of column $j$. Write $[s]=(q^s-1)/(q-1)$ and $[s]!=\prod_{j=1}^s[j]$. Define

$$
Q_i(t)=\prod_{j=0}^{i-1}(tq^{-j}-1),\qquad
P(V,\mathcal U;t)=q^{\binom m2}
\sum_{i=0}^m M_i(\mathcal U)\frac{[n-i]!}{[n-m]!}Q_i(t).
\tag{1}
$$

For a board this is exactly $\sum_d H_d(B,q)t^d$. When $m=0$, set $P=1$ as given by (1).

For $m>0$ put $U=U_n$, $L=\dim U$, $\mathcal U^-=(U_1,\ldots,U_{n-1})$. For each hyperplane $H$ of $V$ let $\mathcal U_H=(U_j\cap H)_{j<n}$. Then, suppressing the common argument $t$,

$$
\begin{aligned}
P(V,\mathcal U)={}&
q^L P(V,\mathcal U^-)
+ q^{n-1+L}\sum_{H\supseteq U} P(H,\mathcal U_H)\\
&+ t q^{L-1}\sum_{H\not\supseteq U}P(H,\mathcal U_H).
\end{aligned}
\tag{2}
$$

Omit the first term for $n=m$, and the last for $L=0$.

To prove (2), fix the first $n-1$ vectors with span $W$, and put $k=\dim W$, $s=\dim(W\cap U)$. There are $q^s$ choices for the last vector preserving the rank and $q^L-q^s$ increasing it. We have $k<n$ since only $n-1$ vectors have been chosen. Factoring out

$$
q^{\binom m2}(q-1)^{-k} Q_k(t)\frac{[n-1-k]!}{[n-m]!}
$$

from their combined contribution to (1) leaves

$$
\begin{aligned}
q^s[n-k]+q^s[L-s]\,(tq^{-k}-1)
&=q^L[n-m]+q^{L+n-m}[m-k-L+s]\\
&\qquad +t q^{-k}([L]-[s]).
\end{aligned}
\tag{3}
$$

The first summand gives exactly the first term of (2), including its disappearance when $n=m$. The second counts hyperplanes containing $W+U$, with weight $q^{L+n-m}$ each. For the third, among hyperplanes containing $W$ the number failing to contain $U$ is

$$
[m-k]-[m-k-L+s]=q^{m-k-L+s}[L-s].
$$

Multiplying by $q^{L-m}$ gives $q^{-k}([L]-[s])$. In either hyperplane sum the first $n-1$ vectors are constrained precisely to the indicated intersections. Replacing $q^{\binom m2}$ by $q^{\binom{m-1}2}$ in the common factor transfers another factor $q^{m-1}$ to the two weights. This proves (2).

All operations in (2) preserve nonnegativity of the coefficients in $t$. In particular the potentially negative exponent $L-1$ occurs only when $L\ge1$.

## 2. Decorated flags and the partition of matrices

At each stage take one of the following options, corresponding in order to (2).

* When $n>m$, discard the last space, recording an element of its dual $U^*$.
* Choose a hyperplane $H\supseteq U$, recording an element of $U^*$ and a vector of $\mathbb F_q^{n-1}$. Continue inside $H$ with the list $\mathcal U_H$.
* Choose a hyperplane $H\not\supseteq U$, recording a vector in $U\cap H$. Count one hit and continue inside $H$ with $\mathcal U_H$.

Stop at dimension zero. The hyperplanes form a complete descending flag with the positions of the discards and the recorded data specified. The set of these objects with $d$ hits has size $H_d(B,q)$ by (2).

We give a bijection from full-rank matrices to the decorated flags together with one nonzero scalar for each dimension drop. Identify the transpose of the matrix with an injection
$A:V\to\mathbb F_q^n$. Write $A=(A',\lambda)$, where the last coordinate $\lambda$ is a linear functional. For each hyperplane fix one nonzero defining functional and one vector outside the hyperplane. Whenever a nonzero functional is recorded by its kernel, retain also its nonzero scalar relative to the chosen defining functional.

**If $A'|_U$ is not injective**, then $\ker A'$ is a line in $U$, since $A$ is injective. The functional $\lambda$ is nonzero there. Take $H=\ker\lambda$, so $U\not\subseteq H$, and continue with the injection $A'|_H$. For this case fix a vector $v\in U\setminus H$ for each such pair $(U,H)$. There is a unique $y\in U\cap H$ satisfying $A'v=A'y$, because $U$ is the direct sum of $U\cap H$ and $\ker A'$. Record $y$. Conversely this datum and the restricted injection define $A'$ by its value on $v$, and the hyperplane and scalar define $\lambda$. This is the hit option.

**If $A'|_U$ is injective**, choose a complement of $U$ containing $\ker A'$ by a fixed rule depending only on $A'$ and $U$. Such a complement exists by disjointness. Record $\alpha=\lambda|_U$ and extend it to $\widetilde\alpha$ by zero on that complement. Put $\mu=\lambda-\widetilde\alpha$. It vanishes on $U$ and agrees with $\lambda$ on $\ker A'$. Thus $(A',\mu)$ is injective.

If $\mu=0$, then $A'$ is injective and $n>m$. This gives the discard option. Otherwise take $H=\ker\mu\supseteq U$, record the value of $A'$ on the fixed vector outside $H$, and continue with $A'|_H$. This gives the second option. Conversely, any such restricted injection and recorded vector define $A'$, which is injective on $U$. The fixed complement rule then reconstructs $\widetilde\alpha$ and hence $\lambda$. In the discard case use $A'$ directly with $\mu=0$. These reconstructions preserve injectivity because $\lambda$ agrees with $\mu$ on $\ker A'$.

The bijection follows by induction. Its partition by hit number has the asserted sizes. For an injection given by distinct standard coordinate vectors, the last output coordinate is either unused or records one source label. In the former case it is discarded. In the latter case the removed label belongs to $U$ exactly in the hit option, and the recursion removes that label by restricting to its coordinate hyperplane. This gives the classical hit statistic.

## 3. The two flags

An increasing flag is a nested sequence of subspaces. Any two flags $(F_a),(G_b)$, including $0$ and the full space, have a common adapted basis in which all their members are coordinate spaces. Moreover the dimensions of $F_a\cap G_b$ determine the pair up to linear isomorphism. Indeed choose in each intersection a complement of

$$
(F_{a-1}\cap G_b)+(F_a\cap G_{b-1}),
$$

starting with $F_0=G_0=0$ and taking $a,b\ge1$. The overlap of the two summands is $F_{a-1}\cap G_{b-1}$. Induction on $a+b$ therefore expresses each intersection as a direct sum of the chosen complements with indices at most $a,b$ respectively. Their dimensions are the mixed successive differences of the intersection dimensions. Taking bases proves both claims. Repetitions in the flags are harmless.

Under the order hypothesis the initial spaces are $U_j=F_{a_j}\cap G_{b_j}$ for the two coordinate flags. On passing to a hyperplane in (2), the new list has the same form for the flags $(F_a\cap H),(G_b\cap H)$. In a common adapted basis, group the hyperplanes by the nonempty support $S$ of a defining functional. For fixed $S$ the number of choices is

$$
(q-1)^{|S|-1}.
$$

Indeed the nonzero entries are arbitrary up to common scaling. The dimension of each intersection $F_a\cap G_b$ drops by one precisely when its basis subset meets $S$. Thus the restricted flags have a common isomorphism type for that support, specified by integer data independent of $q$. The support also determines whether $U\subseteq H$. This argument permits a common adapted basis to be selected afresh at every step, using just the new intersection dimensions.

It follows that the grouped recursion is the same finite tree for every prime power, with each path contributing a term of the form $q^e(q-1)^f t^d$ with nonnegative exponents. Because $q=1+(q-1)$, each $H_d(B,q)$ belongs to $\mathbb N[q-1]$.

### Complementary hit numbers

By [Lewis and Morales, Theorem 3.9](https://arxiv.org/pdf/1707.08192#page=10),

$$
H_{m-d}(\overline B,q)=q^{nd-|B|}H_d(B,q).
\tag{4}
$$

The monomial on the right may have a negative exponent, so we check the exponent on each path separately. Here $n$ is the original number of columns. Index each step by the label $j$ of the last remaining column, so there are $j$ columns at that step. Denote its current dimension by $L_j$ and its initial dimension by $L_j^0$. After stopping take $L_j=0$ for all unprocessed columns. Let $D$ be the set of dimension-drop steps and $T\subseteq D$ the hit steps, so $|T|=d$. From (2), the exponent of $q$ on the path is

$$
e=\sum_j L_j+\sum_{j\in D\setminus T}(j-1)-d.
$$

Every drop at step $j$ reduces the dimensions of each of the $j-1$ earlier column spaces by at most one. Consequently

$$
|B|-\sum_j L_j
=\sum_j (L_j^0-L_j)
\le \sum_{j\in D}(j-1).
$$

We conclude that $e+nd-|B|\ge\sum_{j\in T}(n-j)\ge0$. Equation (4) thus preserves positivity in $q-1$ for the grouped path expansion. This completes the hit-number assertions.

## 4. Reduced matrix counts on complements

In the coordinate basis, the column spaces of the complementary board are sums of two final segments. In particular they are sums of members of two flags. We show that for any such list of spaces $U_j=F_{a_j}+G_{b_j}$ all normalized rank counts belong to $\mathbb N[q-1]$, with the flag intersection dimensions and the index pairs fixed over the different fields. No relation between the numbers of rows and columns is required.

Split according to the last vector. The zero choice contributes $M_i(\mathcal U^-)$ at rank $i$. For a nonzero last vector choose its line $\ell\subset U_n$, write $\pi:V\to V/\ell$, and project the preceding vectors. Their images must span dimension $i-1$. Each tuple has $q^{c(\ell)}$ lifts where $c(\ell)$ counts the indices $j<n$ with $\ell\subseteq U_j$. The last vector has $q-1$ choices, exactly accounting for the difference in normalizations. Thus

$$
M_i(\mathcal U)=M_i(\mathcal U^-)
+\sum_{\ell\subset U_n,\ \dim\ell=1}
q^{c(\ell)} M_{i-1}\big((\pi U_j)_{j<n}\big),
\tag{5}
$$

with negative ranks assigned zero.

Projected sums are sums of projected flag members. In a common adapted basis group the lines by their nonempty support $S$, giving $(q-1)^{|S|-1}$ choices per support. Membership in any coordinate space is simply containment of $S$ in its basis subset. This determines $c(\ell)$ as well as the dimensions of $\pi F_a$, $\pi G_b$ and $\pi(F_a+G_b)$, hence also the dimensions of $\pi F_a\cap\pi G_b$. By the two-flag argument the new isomorphism type is independent of the nonzero entries and specified uniformly over the fields. Induction in (5) from the empty tuple proves the last assertion.
