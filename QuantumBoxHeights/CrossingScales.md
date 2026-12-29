# Rank bounds across all scales for a crossing of two wires

Let $K$ be any field. Use four sites $A,B,C,D$ and let $E_{UV}(d)$ be the identity of size $d$ on the indicated two sites, with scalar axes elsewhere. Write products for grouped tensor products. Define
$$
 X=E_{AC}(2)E_{BD}(2),\qquad
 Y=E_{AB}(2)E_{CD}(2),\qquad
 Z=E_{AD}(2)E_{BC}(2).
$$
Write $m_n$ for the least number of ordinary summands expressing $X^n$ as a sum of local linear images of tensors $Y^{n-j}Z^j$, where $j$ may vary from term to term. Local maps are arbitrary and signs and cancellation are allowed. We prove
$$
 m_n\ \ge\ \frac{51}{49}(n+1)-O(1)
 \qquad\text{and}\qquad m_3\ge5.
 \tag{1}
$$
The absolute constant is independent of the field. The proof actually gives constraints on the number of summands of every type and on a version with arbitrary rectangular edge sizes.

The [relative price formula](RelativePrices.md) identifies the exponential rate of $m_n$ with the largest four-point gap in the ordinary tensor spectrum, after taking a logarithm. That gap is the strict comparison asked for in the anonymous project *gln*, [Functional.lean, lines 244–246](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean#L244-L246), for the normalization and hypotheses discussed in the linked proof. The argument here is elementary, gives a finite lower bound and does not establish a strictly positive exponential gap.

## 1. A subspace test

Consider the tensor of two crossing wires $E_{AC}(N)E_{BD}(N)$. Suppose it is a sum of local images of
$$
 E_{AD}(r) E_{BC}(r) E_{AB}(s) E_{CD}(s)
 \tag{2}
$$
with varying positive integers $r,s$, even allowing $rs\ne N$. For any integer $1\le L\le N$ put
$$
 b_L(r,s)=\min\left(\frac{r^2}{LN},\frac{L s^2}{N}\right).
$$
Then
$$
 1\le \sum_{\text{terms}} b_L(r,s).
 \tag{3}
$$
Moreover **one term of choice** can be charged only
$$
 \min\left(1,\frac{k}{r}\right)\frac{r^2}{LN}
 \quad\text{or}\quad
 \frac{k s}{N},\qquad
 k=\min\left(r,\max\left(0,\left\lceil\frac{L+rs-N}{s}\right\rceil\right)\right),
 \tag{4}
$$
whichever is smaller, retaining also the option of its original bound.

To prove this, use the flattening from $C,D$ to $A,B$, identifying spaces with their coordinate duals. The target flattening is the identity. Restrict its first input to an $L$-dimensional subspace $W$ of $K^N$. Each term (2) has the form
$$
 \sum_{a,b\le r,\ c,d\le s}
 A_{ac}\otimes B_{bc}\otimes C_{bd}\otimes D_{ad},
 \tag{5}
$$
where each letter with subscripts is a vector on its corresponding site. Indices start at one.

Choose separately for every term one of the following treatments.

* Count its rank, at most $r^2$ by grouping along $a,b$ in (5).
* Kill it by quotienting the $B$ output. Indeed all its possible $B$ vectors after contraction with $W$ are spanned by
$$
 \sum_b B_{bc}\langle C_{bd},w\rangle
 \qquad(c,d\le s,\ w\in W),
$$
so killing them requires quotienting by a subspace of dimension at most $L s^2$.

Take the common quotient by the sum of the chosen subspaces on $B$. The target rank is now at least $L(N-\sum_{\rm killed} Ls^2)$, and the remaining terms have total rank at most $\sum_{\rm counted}r^2$. Rearranging, dividing by $LN$ and optimizing proves (3).

To get (4), choose $W$ for the particular indicated term so that
$$
 \langle C_{bd},w\rangle=0\quad (b>k,\ d\le s,\ w\in W).
$$
This is possible since $(r-k)s\le N-L$. In this term only $b\le k$ now contribute. Its rank is at most $rk$, and the needed quotient dimension is at most $ks$ by simply killing the vectors $B_{bc}$ with $b\le k$. The alternatives for all other terms remain valid. No nonsingularity of any local map is required.

## 2. Dyadic scales

Now $N=2^n$ and $r=2^j,s=2^{n-j}$ in a term of type $j$. Write $m_j'$ for the number of terms of this type in a given expression. For each $0\le i\le n$ we get
$$
 1\le\sum_{j=0}^n 4^{-|i-j|}m_j'.
 \tag{6}
$$
For $i\ge n/2$ take $L=2^{2i-n}$ in (3). For $i<n/2$ interchange $B,D$, so $i,j$ are replaced by $n-i,n-j$.

In addition, any one term of type $|j-i|\le1$ may have its contribution to the right side of (6) replaced by
$$
 \eta_i=2^{-2\min(i,n-i)}+2^{1-\max(i,n-i)} .
 \tag{7}
$$
Indeed, using the orientation with $i\ge n/2$, (4) allows $ks/N$ with $k=\lceil L/s\rceil$. Thus
$$
 \frac{ks}{N}\le\frac{L+s}{N}
   \le 2^{-2(n-i)}+2^{1-i}.
$$
In particular $\sum_i\eta_i$ is bounded by an absolute constant, even using the weaker estimate $\eta_i\le 3\cdot 2^{-\min(i,n-i)}$.

## 3. Counting the sparse scales

Let $P=n+1$, $m=\sum m_j'$, and let $H$ denote the set of types with at least two terms. Put $h=|H|$ and let $z$ be the number of absent types. Write
$$
 t_i=\sum_{j\ne i}4^{-|i-j|}m_j' .
$$
We use (6) at every $i\notin H$.

* If $m_i'=1$, remove the sole term there using (7), giving $t_i\ge1-\eta_i$.
* If $m_i'=0$ with some term at distance one, remove such a term instead. This gives $t_i\ge5/4-\eta_i$.
* If there is no term within distance one, (6) gives $t_i\ge1$. Call these indices $J$.

Consequently
$$
 P-h+\frac z4-O(1)
 \le\sum_{i\notin H}t_i+\frac14\sum_{i\in J}t_i .
 \tag{8}
$$
Summing off the center of a single term over all scales gives at most $2/3$. Summing over $J$ gives at most $1/6$, since distances are at least two. Also
$$
 \sum_{i\in H}t_i\ge \frac{10h-3P}{16}-O(1).
$$
Indeed, consecutive members of $H$ with separation $g$ give at least $4\cdot4^{-g}$ to this sum by counting both directions. For every positive integer $g$,
$$
 4\cdot4^{-g}\ge\frac{10-3g}{16},
$$
with equality for $g=2,3$. Sum over the at least $h-1$ gaps, whose total length is at most $P$.

Since $m\ge P-z+h$, inequality (8) yields
$$
 \frac54 P-\frac34 h-\frac14 m
 \le \frac{17}{24}m-\frac{10h-3P}{16}+O(1).
$$
Rearranging and using $h\le m/2$ gives
$$
 \frac{17}{16}P
 \le \frac{23}{24}m+\frac18 h+O(1)
 \le \frac{49}{48}m+O(1).
$$
This proves the first assertion in (1). Even without the selective reduction (7), summing (6) directly would give $m\ge3P/5$ with no additive error.

## 4. Three copies

Let $N=8$ and suppose at most four terms suffice. Across $AB|CD$ the target has rank $64$ and terms of types $0,1,2,3$ have ranks at most $1,4,16,64$ respectively. Across $AD|BC$ these bounds reverse. Both extreme types must occur, since otherwise one cut requires four terms of rank $16$ there, which fail at the other cut.

If an extreme type occurs exactly once, subtract it in the cut in which its rank bound is $64$. Its matrix there has the form $(U\otimes V)P_{\rm swap}$, so the residual has rank at least $\binom82=28$ by [the swap bound in Section 5](RelativePrices.md#5-the-first-two-crossing-numbers). If the other extreme occurs at least twice, the remaining ranks sum to at most $2+16<28$. If both extremes are unique, use both cuts and subtract the corresponding unique extreme in each. The two lower bounds sum to $56$, while the available ranks sum to at most $2+2(16+4)=42$.

The last case has two terms of each extreme type. In Section 1 take $L=2$. Count the two terms with $r=1$, and kill the two with $s=1$. The rank requirement becomes $2(8-2\cdot2)\le2$, a contradiction. Thus $m_3\ge5$. $\square$

These are informal proofs. The bounds concern finite linear decompositions over fields, with no positivity or metric hypothesis on the maps.
