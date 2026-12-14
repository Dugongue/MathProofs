# Three-factor bounds and maximal border subrank in long formats

Let $Q(n_1,\ldots,n_d)$ denote generic border subrank over an algebraically closed field. The flag criterion of the accompanying proof is used in three ways.

1. If $Q\ge r$, there is a table of $r$ labels in each mode with diagonal weight sums zero, no off-diagonal ties and distinct weights in each mode. The entries of negative weight must vanish in suitable coordinates. Their number cannot exceed the dimension of the product of the corresponding flag varieties. The same bound applies to a subcollection of negative entries using only initial segments in the orders of increasing weight.
2. Conversely, for a fixed such table, a general tensor admitting these zeros and nonzero diagonal entries after basis changes degenerates to the diagonal. This direction follows directly by giving external coordinates large positive weights and normalizing the diagonal.
3. Existence of a successful table for a general tensor is independent of the characteristic via the integral flag intersection calculation. This permits small binary witnesses.

In particular a length-$s$ flag of independent covectors in dimension $n$, taking only the nested spans, contributes $sn-s(s+1)/2$ parameters. For the subcollection in item 1, take **all** negative entries within the specified initial segments. They define independent linear conditions for each fixed flag. Changing the representative covectors by earlier ones preserves the conditions, so the dimension estimate follows by incidence.

## 1. A finite upper bound in order three

Write $N$ for the set of negative positions. For each unordered pair of labels, the six triples using both labels are matched in three pairs by interchanging the labels. Each pair has weight sums adding to zero, hence exactly three of the six triples are negative. For three distinct labels, the six arrangements split into two cyclic triples, each with total weight zero and thus at least one negative member. Consequently

$$
 |N|\ge 3\binom r2+2\binom r3
 =\frac{2r^3+3r^2-5r}{6}.
$$

This counting bound is attained. Number labels $j=0,\ldots,r-1$. In column $j$ choose any one special mode and give it weight $-2\cdot 5^j$, with $5^j$ in each other mode. The largest label present decides the sign for distinct labels. Each cyclic triple has one negative entry. With exactly two equal labels, the largest level contributes a nonzero coefficient even if it appears twice, since any two weights in its column sum to a nonzero multiple of its power. Lower levels cannot cancel it.

The flag dimension bound now implies

$$
 r^2+6r+2\le3(n_1+n_2+n_3),\qquad
 Q(n_1,n_2,n_3)\le
 \min\left(\min_i n_i,\ \left\lfloor\sqrt{3(n_1+n_2+n_3)+7}-3\right\rfloor\right).
$$

Attainment of the count alone does not imply attainment of this upper bound.

## 2. A way to certify the lower bound

For a fixed table take the linear subspace of tensors zero on $N$, and a member $T$ with diagonal entries equal to one. On the open subset with nonzero diagonal, apply arbitrary invertible changes of bases. A sufficient condition for dominance is that the following matrix at $T$ have full row rank.

* Rows are the negative positions $q$.
* The column $(i,j,e)$ adds slice $e$ to slice $j$ in mode $i$. Take $1\le j\le r$ in one-based indexing, and either $e$ external or $e$ internal of higher weight than $j$.
* If $q_i=j$ the entry is the coefficient of $T$ at $q$ with index $i$ replaced by $e$. Otherwise it is zero.

These are directions of the differential of the action at the identity. The free tensor coordinates already cover all positions outside $N$, so full row rank gives a surjective differential from a smooth source to affine space and hence dominance. The image is constructible, hence contains a nonempty open. This argument is valid in any characteristic.

## 3. Equal-format exact evaluations

For $1\le n\le63$ apart from the seven values $21,44,49,53,54,58,59$ one has

$$
 \boxed{Q(n,n,n)=\lfloor\sqrt{9n+7}-3\rfloor.}
$$

At each of the seven unreported values the same floor and one less give upper and lower bounds, respectively. No claim that the upper bound fails there is made.

Here are the witnesses for the lower bounds. A row of the table records the smallest tested side for its target and the number of derivative rows. Larger sides follow by restricting the tensor to the tested subformat, since this linear projection is surjective. The case $n=1$ is immediate.

| $r$ | side tested | derivative rows | proven interval of equality |
|---|---|---|---|
|2|2|3|2–3|
|3|4|11|4|
|4|5|26|5–6|
|5|7|50|7–8|
|6|9|85|9–10|
|7|11|133|11–12|
|8|13|196|13–15|
|9|16|276|16–17|
|10|18|375|18–20|
|11|22|495|22–24|
|12|25|638|25–27|
|13|28|806|28–31|
|14|32|1001|32–35|
|15|36|1225|36–39|
|16|40|1480|40–43|
|17|45|1768|45–48|
|18|50|2091|50–52|
|19|55|2451|55–57|
|20|60|2850|60–63|

[CubeChecks.py](CubeChecks.py) reproduces these finite certificates using binary row elimination. It uses the table of Section 1 with special mode $j\bmod 3$ numbered from zero, except that for $r=10$ the special modes are $(0,0,0,2,2,1,1,2,0,1)$. A seeded generator chooses binary values for free coordinates. A coefficient used more than once is fixed at its first selection. Unused external entries may be taken as zero. The test computes every pivot exactly. Randomness is used only to specify a witness, and the proof uses no estimate of a success probability. The full ranks over the two-element field imply dominance over its algebraic closure by Section 2. The characteristic independence in item 3 above then gives the asserted result over all algebraically closed fields.

## 4. A long final mode in every order

Let $d\ge3$ be fixed and $r\ge2$. Let $m_d(r)$ be the smallest final dimension $m$ such that $Q(r,\ldots,r,m)=r$. Then

$$
 m_d(r)\le 1+\sum_{j=1}^r(j^{d-2}-1)
$$

and

$$
 m_d(r)=\frac{r^{d-1}}{d-1}+
 \begin{cases}
 O(r^{3/2}) & d=3,\\
 O_d(r^{d-2}) & d\ge4 .
 \end{cases}
$$

Thus the leading threshold is a factor $d-1$ smaller than for ordinary generic subrank. The latter needs $m\ge r^{d-1}-(d-1)(r-1)$ by [Pielasa, Šafránek and Shatsila, Theorem 3.7](https://arxiv.org/pdf/2408.07550#page=10).

### Construction

Put $s=d-1$. Use labels $1,\ldots,r$. In the first $s$ modes take weights $-(s-1)B^j,B^j,\ldots,B^j$ in column $j$, with $B>2s^2$. Give the last mode weights $\epsilon j$ and subtract $\epsilon j$ from the first weight of column $j$, where $0<\epsilon<1/(2r)$ is rational. Clear denominators at the end.

For a nonconstant tuple in the first $s$ modes, the largest label decides the sign. If the first mode carries the maximum $j$, it occurs in at most $s-2$ of the other positions and the total is negative. Otherwise it is positive. Indeed the top coefficient has absolute value at least one and the smaller powers contribute in absolute value at most $2(s-1)B^{j-1}$ before perturbation. The small adjustment preserves the sign. There are

$$
 U=\sum_{j=1}^r(j^{s-1}-1)
$$

negative nonconstant tuples in those modes for each fixed last label $k$. A constant tuple $j,\ldots,j$ in the first $s$ modes has total weight $\epsilon(k-j)$ including the last mode, so is negative exactly when $k<j$.

Choose $T$ on its inner box to be the diagonal tensor and consider the matrix in Section 2. All negative entries differing from a diagonal position in exactly one index can be reached separately by internal slice additions. Each is a unit column with just that one nonzero entry since the inner box is diagonal and $d\ge3$. This covers the negative constant tuples just described. Among the $U$ nonconstant tuples for fixed $k$, it also covers exactly

$$
 (r-k)+(s-1)(k-1)\ge r-1
$$

positions. These change the first mode of $(k,\ldots,k)$ to a larger index or another of the first $s$ modes to a smaller one.

At most $U-r+1$ positions remain per last label. For $m\ge U+1$ there are at least this many external last-mode slices. Choose their entries so that projection onto any of the remaining position sets has full rank. For example assign distinct scalars to the first-$s$ tuples and take the successive powers from zero through $m-r-1$ of these scalars as the external slices. The Vandermonde minors give the assertion over any infinite field. If $m=r$ no external slices are needed. Each external slice can be added independently at each target $k$, hence the derivative has full row rank. The flattening bound gives equality $Q=r$.

### Necessity

Sort the labels so that the last weights increase. For $1\le t\le r$ use the first $t$ last-mode covectors and the full flags elsewhere. Choose any $k\le t$ in the last mode. Among the first $s$ modes consider ordered tuples from $\{t,\ldots,r\}$. The sum of the weights of all $s$ cyclic shifts with $k$ fixed, counting repetitions, equals $s$ times the last weight at $k$ minus the sum of last weights at the chosen labels. This is strictly negative unless all chosen labels equal $k=t$. Every other shift family contains a negative member. Summing over starting tuples counts each negative member $s$ times and gives at least $((r-t+1)^s-1)/s$ negative positions for this $k$. The restricted flag dimension therefore gives

$$
 m_d(r)\ge \frac{(r-t+1)^s-1}{s}
 -\frac{s\,r(r-1)}{2t}+\frac{t+1}{2}.
$$

Use $t=\lceil\sqrt r\rceil$ for $s=2$ and $t=1$ for $s\ge3$. Together with the power sum in the construction this proves the asymptotics.

For example in order three, $m\ge\binom r2+1$ suffices for the **exact** value $Q(r,r,m)=r$, and the threshold itself is $(1/2+o(1))r^2$. The exact minimal $m$ need not be inferred from that sufficient inequality.
