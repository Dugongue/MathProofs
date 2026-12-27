# Arbitrarily delayed subrank separation in equal local dimensions

We give concise three-tensors in format $r\times r\times r$ whose extraction data agree through an arbitrarily long prescribed initial segment, even though their asymptotic subranks differ by a polynomial factor. The construction uses direct sums of single edges arranged around a triangle. The triangle matters because no party is a common center.

## Theorem

Fix an integer $L\ge2$ and put

$$
\alpha=1/L,\qquad \beta=1/[L(L-1)],\qquad \eta=1/L^2.
$$

For an unbounded sequence of $r$ there are two concise zero-one tensors $U,V$ of format $r\times r\times r$ over every field with these properties.

* All three flattening ranks are $r$. The ordinary tensor ranks agree and are less than $3r/2$.
* For $1\le k\le L$, the subranks, slice ranks and partition ranks of the grouped $k$th powers all agree, including across the two tensors.
* At the first differing power the ratio $Q(U^{\otimes(L+1)})/Q(V^{\otimes(L+1)})$ is $\Theta_L(r^\eta)$.
* The ratio of asymptotic subranks $\widetilde Q(U)/\widetilde Q(V)$ is

$$
\Theta_L\left(r^{\,1/(L^2+1)-1/(L^2+L+1)}\right).
$$

In addition, using the external rectangular multiplication bound $\omega(1,1,1/2)=2$, both asymptotic tensor ranks equal $r$. None of the subrank results uses that bound.

For the unequal-dimension predecessor see *Sharp loss of subrank information in all bipartition ranks*, Section 7. In that construction the largest local dimension can grow as a power $L-1$ of the smallest. Here all three dimensions are equal, including for the first separating power. The dimension grows along the construction.

## Three families of summands

A wire of size $d$ is an identity matrix of size $d$ on the indicated pair of parties with a scalar leg at the third. All direct sums give separate summand labels to all parties, even at scalar legs. Denote the three edge positions by $A,B,C$. Take $M$ to be the power with exponent $L^2(L-1)$ of an integer tending to infinity and set

$$
m_\lambda=(M-1)/(M^\lambda-1)
\quad(\lambda=\alpha,\beta,\eta).
$$

These counts are integers by the geometric series, and $m_\lambda=\Theta_L(M^{1-\lambda})$. Write $a=m_\alpha$, $b=m_\eta$, $c=m_\beta$.

Both tensors contain $a$ wires of size $M^\alpha$ at $A$ and one wire of size $M$ at $C$. At $B$ the tensor $U$ contains $b$ wires of size $M^\eta$. The tensor $V$ contains $c$ wires of size $M^\beta$ and $b-c$ wires of size one. For each edge position the sum of the sizes minus one per wire equals $M-1$. Thus, with $s=a+b+1$, each local dimension and corresponding flattening rank is

$$
r=s+2(M-1)=\Theta_L(M).
$$

Each wire has rank its size. Their ranks add here. For one summand of size $d$, choose a nonscalar leg carrying its own $d$-dimensional coordinate space. In any tensor rank decomposition, select $d$ terms whose vectors project onto a basis of that space. Quotient this leg by their span. The remaining summands of the original direct sum are unchanged up to an injective map on that leg, and their sum is recovered by killing the chosen summand on a different leg. This costs at least $d$ terms. The same argument applies when $d=1$. Induction gives ordinary rank $s+3(M-1)$.

## The initial powers

A power is a direct sum over words of wires. In one word combine all copies on each edge into a single wire, obtaining a product of three wires of sizes $x,y,z$, including empty products of size one. If $x\ge yz$, then its subrank and slice rank equal $yz$. The flattening at the vertex opposite $x$ has rank $yz$. For extraction, use $yz$ coordinates of the large edge indexed by pairs $(i,j)$ of the other two indices. At each of its two endpoints retain a pair only when the relevant entry agrees with the incident smaller edge. This gives a diagonal of size $yz$. The argument also covers ties and permutations.

For $k\le L$ any word containing $C$ meets this condition with $C$ the large edge. The remaining at most $L-1$ letters have total exponent at most $(L-1)\alpha<1$. For words without $C$ but containing $A$, use $A$ since $(L-1)\beta=\alpha$. In an all-$B$ word the value is one. Summing the lower bounds is possible using independent coordinates in each summand. Summing the upper bounds works by subadditivity of slice rank, which bounds subrank by the [diagonal theorem](https://arxiv.org/abs/1701.04475) and equals partition rank in order three.

Put $X=M-1+a$ and $Y=M-1+b$, the sums of the sizes at $A,B$. In the three cases above, respectively, the contributions to the common value are

$$
(1+X+Y)^k-(X+Y)^k,\qquad (a+Y)^k-Y^k,\qquad b^k.
$$

## The first separation

Take $k=L+1$. The words with at least one $C$ contribute at most $O_L(M^L)$ to a slice-rank upper bound by using the cut opposite $C$. The words with no $C$ and at least two copies of $A$ contribute at most $O_L(M^{k-2\alpha})$ by the cut opposite $A$. The all-$B$ words contribute exactly

$$
b^k=\Theta_L(M^{k-\alpha-\eta})
$$

to both the diagonal lower bound and the slice upper bound.

It remains to count the words with one $A$ and $L$ copies of $B$. For $U$ the two active products have equal size, since $L\eta=\alpha$. Such words contribute exactly $k a Y^L=\Theta_L(M^{k-\alpha})$. For $V$ the words with no size-one choices among these copies of $B$ contribute at most $k a c^L M^\alpha=O_L(M^{k-L\beta})$ by the cut opposite $B$. For the other words use the cut opposite $A$, giving at most

$$
k a \left(Y^L-(cM^\beta)^L\right)
=O_L(M^{k-\alpha-\eta})
$$

since $Y-cM^\beta=b-c=O_L(M^{1-\eta})$. Now $L\beta=\alpha+\beta>\alpha+\eta$ and $2\alpha>\alpha+\eta$. This proves the first separation. In fact the difference is exactly $k a c^L(M^{L\beta}-M^\alpha)$. For words containing $C$ the remaining $L$ letters have total exponent at most one, so the cut opposite $C$ is still attained. With at least two copies of $A$ and no $C$ the other product has exponent at most $(L-1)\beta=\alpha$, and the same holds for one $A$ when there is a size-one choice. Thus only the all-large choices with one $A$ affect the difference.

## Exponential rates

For clarity, the direct-sum formula used here for a list of wires indexed by $i$, with edge position $e(i)$ and size $d_i$, is

$$
\widetilde Q=\min_{\lambda_A+\lambda_B+\lambda_C=1,\ \lambda\ge0}
\sum_i d_i^{\,1-\lambda_{e(i)}}.
$$

The parameters are probabilities on the three cuts opposite the named edges. See also [The eñe product, the big Witt ring and the asymptotic spectrum of tensors](https://hexagonmath.org/pdf/2612.01557v1). For the upper bound, take the smallest cut separately on each word as above and bound the minimum by the weighted geometric mean. For the lower bound take all words with fixed rational frequencies $p_i$. In multiples of their common denominator these are copies of powers of one graph tensor up to relabeling. The [min-cut extraction of Vrana and Christandl](https://arxiv.org/abs/1603.03964) gives exponential rate in natural logarithms $\min_e\sum_{e(i)\ne e} p_i\log d_i$ within each word. This holds in arbitrary characteristic. Their integer-weight degeneration to a diagonal can be converted to coordinate extraction on powers by fixing the most frequent vector of local weight sums among diagonal words. This retains an inverse-polynomial fraction for each fixed degeneration. Every surviving term has total weight zero and hence minimum weight in every copy. Arbitrary sizes reduce to binary labels by truncating powers to powers of two at bounded loss in log size per edge. The number of words adds the Shannon entropy of $p$ to the rate. Continuity and convex minimax over the two probability simplices, followed by the entropy variational formula, give the stated expression.

For $U$ the three contributions are, uniformly in the weights, of orders

$$
M^{1-\alpha\lambda_A},\qquad M^{1-\eta\lambda_B},\qquad M^{1-\lambda_C}.
$$

Maximizing the smallest of $\alpha\lambda_A,\eta\lambda_B,\lambda_C$ means equating them, with common value $1/(L^2+L+1)$. For $V$ the same computation on the nonscalar choices replaces $\eta$ by $\beta$ and the common value by $1/(L^2+1)$. The extra $b-c$ terms are harmless since $\eta>1/(L^2+1)$. This proves the asserted rate ratio.

## Optional rank comparison

We use [Strassen duality](https://arxiv.org/abs/1709.07851) and the [rectangular exponent bound](https://github.com/openai/math/blob/main/lean/docs/107.md). For a normalized spectral point its value on a size-$d$ wire at edge $i$ is $d^{z_i}$ for some $0\le z_i\le1$. Indeed these values are multiplicative and increasing in $d$ by restriction, so comparing powers of $d$ and two gives the claim. As in *MaxCut in direct sums of single wires*, the product of wires of sizes $2^{2l},2^{2l},2^l$ is rectangular multiplication, giving

$$
z_i+z_j+z_k/2\le2
$$

for each permutation. For $d\ge8$ and $0\le z\le1$, the ratio $(d^z-1)/(d-1)$ is nonincreasing in $d$ by concavity. For large $M$ all nonscalar sizes are at least eight. Thus the spectral value of either sum is at most

$$
s+(M-1)\sum_i (8^{z_i}-1)/7.
$$

Order the coordinates $x\ge y\ge z$. The constraints reduce to $1\ge x\ge y\ge z\ge0$ and $x+y+z/2\le2$. The ordered simplex with vertices $(0,0,0),(1,0,0),(1,1,0),(1,1,1)$ has only its last vertex removed by this halfspace. The two new vertices are $(4/5,4/5,4/5)$ and $(1,2/3,2/3)$. At all remaining and new vertices the displayed sum of ratios is at most two, hence everywhere by convexity. Every spectral value is bounded by $r$, attained by a flattening. This proves the rank comparison.

[Integer checks](balanced_check.py) compare the formulas with direct word enumeration in small cases and check the exponent inequalities. They do not establish the asymptotic theorems.
