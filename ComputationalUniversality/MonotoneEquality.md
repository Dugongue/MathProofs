# Exact rates for equality under arbitrary monotone promises

A column of letters determines a partition of its positions by equality. Consider a test which must enforce full agreement whenever a specified equality pattern occurs. It can return arbitrary tensors otherwise. For instance, the sunflower test must enforce agreement as soon as **any** two letters coincide. Another test might require agreement only if one of several specified collections of simultaneous coincidences occurs.

There is a common rate formula for all these problems. The lower bound uses disjoint blocks of independently shared labels. For the upper bound we separate head bits, then correct false agreements by subtracting successively stronger tests on the tails. The two tests used in a correction are chosen together by their numerical thresholds. This allows one pattern to require coincidences on both sides of a split.

## 1. Model and theorem

We use the gate model and broadcast theorem of OpenAI, *An exponential bound for sunflowers* (24 November 2026), §§7.1–7.2, with logarithms in base two. Fix a finite site set $S$, a spectral log price $h$ over an algebraically closed field, and normalized widths $w$ so that $w(S)=1$. The price is additive on tensor products, monotone under local linear maps, and a diagonal of size $M$ shared on $A$ costs $w(A)\log M$. Widths lie in $[0,1]$ and are monotone under inclusion. Put $\ell=\log(2|S|)$.

A gate retains basis controls $x$ and maps each term $e_x\otimes Y_x$ of an input sum to $e_x\otimes Y_x\otimes F(x)$. Its gross cost bounds the increase of $h$ for every input sum on the domain, with arbitrary auxiliary registers. A promise restricts only the prescribed values of $F$. A fixed nonzero tensor $Q$ returned along with the desired answer on the promise is called an offset. Subtract $h(Q)$ from the gross cost for the net cost. It makes no difference to cost bounds if the gate returns arbitrary tensors outside the promise, provided the gross estimate holds on the whole domain. We use these rules.

* Composition adds costs. A supplied tensor costs its price. Local operations controlled by basis labels have zero cost.
* For a sum or difference of gates with the same output format, a net bound is $\log\sum_i2^{c_i}$ when the bounds are $c_i$ and the offsets agree. Different offsets can be made identical by supplying all other offsets in each branch, putting the factors in a fixed order. This is the direct sum inequality (7.1).
* If all sites of $A$ hold a common $d$-bit label on a promise, they can extend it to $B\supseteq A$ with a fixed nonzero offset at net cost at most
$$
 (w(B)-w(A))d+C_0\sqrt{d\ell}.
 \tag{1}
$$
The operation admits arbitrary source labels off the promise. This is Lemma 7.2(ii). We also use its exact-domain version (i), which omits the error and has unit offset when source agreement holds throughout the input domain.

Let $P_i\subseteq S$, $i\in I$, be pairwise disjoint nonempty groups of sites. Every site of $P_i$ holds the same letter $x_i$ of $b$ bits throughout the domain. Write $K_J=\bigcup_{i\in J}P_i$, $w_J=w(K_J)$, $m=|I|$ and $W=w_I$. The letter partition $\pi(x)$ puts equal letters in the same block. For a partition $\pi$ of $I$ write
$$
 u(\pi)=\sum_{B\in\pi}w_B .
$$
Let $\mathcal A$ be any nonempty family of partitions closed under merging blocks. A gate is required to return a fixed nonzero $Q$ on constant columns and zero on every nonconstant column with $\pi(x)\in\mathcal A$. The net price infimum is $F_{\mathcal A}(b)$.

**Theorem.** Put $T=\min_{\pi\in\mathcal A}u(\pi)$. Then
$$
 (W-T)b\ \le\ F_{\mathcal A}(b)\
 \le (W-T)b+O\left(m\sqrt{b\ell}+m\log(2m)\right).
 \tag{2}
$$
If every partition in $\mathcal A$ with at least two blocks has weight at least $W+\delta$ for some $0<\delta\le1$, then
$$
 \sup_{b\ge0} F_{\mathcal A}(b)
 \ll m\log(2m)+m^2\ell/\delta.
 \tag{3}
$$
Constants are absolute. For a family consisting of the one-block partition only, the identity gate suffices.

Thus a strict surplus on every proper triggered partition suffices for an alphabet-independent bound. At a zero margin the rate formula alone says only that the cost is sublinear. The statement concerns the cost of the filter, irrespective of whether a particular family of words makes all its zero conditions necessary.

**Lower bound.** Choose a minimizing partition, supply independent size-$2^b$ shared diagonals on the unions for its blocks and retain their labels. All equality patterns are coarsenings of this partition. Therefore the gate produces the full shared diagonal times $Q$. Subtracting the input and offset prices gives $(W-T)b$.

## 2. A correction by nested thresholds

For a partition $\pi$ of a nonempty $J\subseteq I$ define
$$
 p_J(\pi)=\min_{\sigma\text{ coarsens }\pi}u(\sigma).
$$
This is nondecreasing under further merging and lies in $[0,w_J]$. We build gates for the promises $p_J(\pi)\ge t$, $0\le t\le w_J$. The promise at $t=0$ means that every column must be treated correctly. The promise with $t=T$ on $I$ contains $\mathcal A$.

If the head bit splits a column into two nonempty classes $J,L$, then
$$
 p_I(\pi)\le p_J(\pi|_J)+p_L(\pi|_L).
 \tag{4}
$$
Indeed the two minimizing coarsenings together give a coarsening on $I$, since no original block crosses the split. If $\pi\in\mathcal A$ and the strict margin in (3) holds, the sum on the right is at least $W+\delta$ by the same construction. The combined partition is still proper.

Fix a class $J$ and a $d$-bit tail length with $d\ge1$. Use levels $j=0,\ldots,\lfloor dw_J\rfloor$. At level $j$, apply the shorter group test with threshold $j/d$ on $J$, then broadcast its common tail to $K_I$ using (1). Add a fixed public shift $z\in\{0,1\}^d$ at each site of $K_I$ by bitwise addition. This last operation takes $z$ as an extra control, supplied later. The shifted output is a basis tensor with the same mask value at all these sites. On the promise $p_J\ge j/d$ the output, before offsets, is exactly
$$
 E_J(z)=
 \begin{cases}
 \text{the shared basis value }v+z\text{ on }K_I,&\text{if all tails in }J\text{ equal }v,\\
 0,&\text{otherwise}.
 \end{cases}
$$
Here $p_J$ is evaluated on the partition of the tails within the class. On unpromised inputs every operation still has its cost bound. The broadcast uses the original retained tails, even when they disagree.

Make the offsets identical across levels by padding, obtaining maps $A_j$ with common offset $Q_J$. Write $A_{1+\lfloor dw_J\rfloor}=0$ and $\Delta_j=A_j-A_{j+1}$. For a given input,
$$
 \sum_j\Delta_j=E_J(z)\otimes Q_J,\qquad
 \Delta_j=0\quad\text{if }j<\lfloor dp_J\rfloor .
 \tag{5}
$$
The second assertion follows because both levels then work correctly. Terms above this threshold can be arbitrary. Equation (5) is a tensor identity, including on those inputs where the promised exact output is zero.

Form the same differences on $L$. If $p_J+p_L\ge R$, the tensor product of the two exact outputs with their offsets is precisely
$$
 \sum_{j+k\ge dR-2}\Delta_j^{J}\otimes\Delta_k^{L}.
 \tag{6}
$$
Every omitted term is zero separately, by (5). This calculation neither guesses which equality pattern holds nor computes a threshold from the input.

## 3. Turning the correction into a gate

For a letter of length $d+1$, write $x_i=(a_i,v_i)$ with $a_i$ its head bit. Supply and retain two full shared $d$-bit masks $m_0,m_1$ on $K_I$. Apply the length-$d$ gate for the same promise to the labels $v_i+m_{a_i}$, erasing temporary controls afterwards. Masking can merge equality blocks and cannot split one. Consequently the shorter gate is always on its promise when the original input was. The output on a constant column is both full masks times the shorter gate's offset. For equal heads and unequal tails it is zero.

For each ordered mixed split check every head bit locally. Supply $z$ shared on $K_I$ at cost $Wd$. Use (6) for the two mask outputs and erase $z$. On the promise, a mask pair survives the shorter test exactly when each class has a constant tail and there is a $z$ with both shifted tails equal to $z$. The surviving pair determines this $z$ uniquely. Thus on the corresponding split, (6) recreates precisely the unwanted mask pairs with coefficient one. Subtract the correction. Choose $R=t$ for threshold $t$ by (4), or $R=W+\delta$ for the original strict-margin promise. When $d=0$ use a single level zero in each class, with empty labels and no broadcast. In this case take the level pair without a restriction.

In every correction include the shorter main gate's offset. In the main branch supply all correction offsets. In different split branches supply the unused split offsets as well. The final return on a constant column consists of all these fixed factors and the two full masks. The full masks are recreated in the correction by (6), so their price $2Wd$ is subtracted in measuring every branch. The main branch has exactly the preceding length's net cost bound. This argument acts on basis controls and hence works with arbitrary auxiliary inputs and over every characteristic.

## 4. Uniform accounting

We prove (2) first for threshold promises by induction on $m$, simultaneously for all subsets and thresholds. For one group the cost is zero. For an $a$-group threshold test at length $d$, write
$$
 D_a(d)=C(a-1)\sqrt{(d+1)\ell}+2\log(a!)
$$
with a sufficiently large absolute constant $C$. Our inductive upper bound is $(w_J-t)d+D_a(d)$ for $a=|J|$. At length zero take zero cost.

By the induction hypothesis and (1), the net cost for level $j$ on a proper class $J$ is at most
$$
 Wd-j+D_{|J|}(d)+C_0\sqrt{d\ell}.
$$
Passing to $\Delta_j$ adds at most one by the sum inequality. For a fixed split with $a$ and $m-a$ groups, (6) has at most $(d+1)^2$ terms. Add $Wd$ for $z$ and subtract $2Wd$ for the two masks. The net correction costs at most
$$
 (W-R)d+D_a(d)+D_{m-a}(d)
 +2C_0\sqrt{d\ell}+4+2\log(d+1).
$$
This holds for $d=0$ as well. There are $\binom ma$ ordered splits with this first class size, and
$$
 \sum_{a=1}^{m-1}\binom ma (a!)^2((m-a)!)^2
 =(m!)^2\sum_{a=1}^{m-1}\binom ma^{-1}\le(m!)^2 .
$$
Thus the logarithmic cost of the sum of corrections is bounded by
$$
 (W-R)d+C(m-2)\sqrt{(d+1)\ell}+2\log(m!)
 +2C_0\sqrt{d\ell}+4+2\log(d+1).
 \tag{7}
$$
After exponentiation the main branch simply carries the previous bound forward. Hence the cost through length $b$ is bounded by the logarithm of one plus the sum of the exponentials of (7) for $0\le d<b$. For $R=t\le W$ use the maximum of the bounds with $d$ replaced by $b$ and add $\log(b+1)$. Since $\log(b+1)=O(\sqrt{b+1})$, enlarging $C$ once gives precisely $(W-t)b+D_m(b)$. This closes the induction. For a general $\mathcal A$, apply the threshold result with $t=T$.

Finally run the same recursion on the original promise with $R=W+\delta$ in (7), using the proved threshold results for proper classes. The term $(W-R)d=-\delta d$ dominates the length-dependent error. More precisely the sum of all terms apart from $2\log(m!)$ is at most
$$
 -\delta d/2+O(m^2\ell/\delta)
$$
by completing a square in $\sqrt d$. The logarithm of the resulting geometric sum adds $O(\log(2/\delta))$. This proves (3). $\square$

## 5. Consequence for sunflower and other coincidence tests

For the ordinary sunflower test, $\mathcal A$ consists of the partitions with at least one nonsingleton block. The rate vanishes exactly when every such partition has total block width at least $W$. Strict inequality for every proper such partition suffices for bounded cost. If also $W>\sum_i w(P_i)$, then applying the bounded gates to the $k$ coordinates of a sunflower-free word family of size $N$ gives
$$
 (W-\sum_i w(P_i))\log N
 \ll k\left(m\log(2m)+m^2\ell/\delta\right).
$$
Indeed independent word diagonals become one common diagonal times the offsets. Every nondiagonal tuple has a column with a partial repetition. This application explains the role of the strict inequalities. Its dependence on the number of petals is generally weaker than the quantitative construction of the cited paper.

More generally one may specify any list of patterns of simultaneous equalities. Take all coarsenings of the listed patterns as the promise family. For instance a rule can be activated by $x_1=x_2$ and $x_3=x_4$ together, or alternatively by $x_2=x_5=x_6$. The theorem computes the exact limiting price per bit even when no single equality suffices to activate any rule.

