# From the exact formula to the asymptotic coefficient

The exact finite question and the limiting optimization admit different kinds of answers. This note supplies the transfer for the estimates in [Separated.md](Separated.md), [Clipping.md](Clipping.md) and [Reciprocal.md](Reciprocal.md), including a derivation independent of any earlier asymptotic argument.

For fixed $d\ge3$ use $Q_d(n)=Q(n,\ldots,n)$ in the geometric sense of [Theorem 1](Proof.md). For any integral zero-column-sum table $w$ of width $r$, **allowing ties**, use

$$
 P=\{p\in[r]^d\mid \omega(p)\le0\},\qquad
 L(w)=\max_{\varnothing\ne S_i\subseteq[r]}
 \frac{|P\cap\prod_i S_i|}{r^{d-1}\sum_i|S_i|},\qquad
 \lambda_d=\inf_{r,w} L(w).
$$

Then

$$
 \lim_{n\to\infty} Q_d(n)n^{-1/(d-1)}=C_d=\lambda_d^{-1/(d-1)}.
$$

In particular the three-factor estimates in this collection give

$$
 2.897090124173 < C_3 \le \sqrt{2925/347}<2.90335.
$$

The lower endpoint is rounded strictly down from an algebraic construction. We have no proof that its exact algebraic value equals the unrestricted limit.

## 1. Necessity

One has $1/d^2\le\lambda_d\le1/d$. Indeed for $d$ independent uniform labels consider the $d$ cyclic shifts of the corresponding tuple. Their weights sum to zero, so the probability of a nonpositive weight is at least $1/d$. Use the full box. The other inequality uses the zero table.

If $r=Q_d(n)$, take the strict table supplied by the exact formula. For fixed sizes $s_i$, the maximum count on a product of subsets is attained by the lowest $s_i$ weights in each row. Replacing any selected weight by a smaller one can only increase the count. Vanishing of all negative entries in the resulting box is necessary for the dense incidence associated with this table. The flags of lengths $s_i$ have dimension $\sum_i(ns_i-s_i(s_i+1)/2)$. For fixed flags the conditions are independent, so the count of negatives cannot exceed that dimension. There are at most $\min s_i$ positions of weight zero there. Thus $L(w)r^{d-1}\le n$ and $\lambda_d r^{d-1}\le n$.

## 2. Sufficiency with a linear allowance

For **any** table of width $r$, the inequality

$$
 n\ge r^{d-1}L(w)+2r                                                   \tag{1}
$$

suffices for $Q_d(n)\ge r$. Prescribe the diagonal tensor on $P$ and leave the remaining entries free. Once these coefficients are realized after basis changes, diagonal scaling with large positive external weights gives $I_r$.

To prove generic realizability, act on this affine family by changes of bases. The differential at the identity covers all coordinates outside $P$ by free variations. In mode $i$, for each index $a>r$, take the array on the remaining inner indices with this one external index. These arrays are independently free because their positions are disjoint and avoid $P$. Adding an external slice at any internal index gives a differential direction. If the directions fail to span on $P$, a nonzero dual tensor $Z$ supported there annihilates them. At fixed $Z$ with mode ranks $s_i$, the external arrays therefore satisfy exactly $(n-r)\sum s_i$ independent linear conditions. Each array must annihilate the span of the corresponding slices of $Z$.

The projectivized family of possible witnesses in this rank stratum has dimension at most

$$
 \sum_i s_i(r-s_i)+\max_{|S_i|=s_i}|P\cap\prod_i S_i|-1.
$$

Indeed specify their mode image spaces in the respective Grassmannians. A tensor with those images belongs to their tensor product, by using adapted bases. On each image space choose $s_i$ pivot coordinates identifying it with the corresponding coordinate space. The tensor is determined by the product of the pivot coordinates, and vanishes outside $P$. There are finitely many choices. By (1) the dimension bound is strictly less than the number of conditions. Thus for general free arrays no such witness exists. Surjectivity of the differential shows dominance, and constructibility gives a dense open in the image.

## 3. Taking the limit

Replicating each column of a fixed table equally often preserves $L$. In probability units the numerator is the retained mass of nonpositive tuples and the denominator is the sum of retained marginal masses. Fractional retention at any atom is allowed since the resulting inequality after cross multiplication is multiaffine and holds at the zero-one vertices, also for empty rows. This proves replication invariance.

Take a fixed table of width $m$ and cost $A$. Choose the largest multiple $r$ of $m$ with $Ar^{d-1}+2r\le n$ for large $n$. Its ratio to $n^{1/(d-1)}$ tends to $A^{-1/(d-1)}$. Replication and Section 2 give this as a lower bound on the limit inferior. Taking the supremum over fixed tables and using Section 1 proves the limit assertion.

The separated construction gives $\lambda_3\le A_3$ in the notation of [Separated.md](Separated.md). The sharpened clipping inequality gives $\lambda_3\ge347/2925$ directly by using the three equal retained fractions $13/15$. The sharper finite bound there also incorporates the flag dimension terms which were dropped in Section 1. The calculations of these bounds are logically separate from the exact formulas for finite formats.
