# Counting products by a single comparison

Let $s_i$ be one plus the number of true GI bits in row $i$. Take $N\ge2$ at least the number of rows and the maximum row length plus one. Write $P=\prod_i s_i$ and $U=N^N$. We construct a monotone logarithmic-depth circuit for $P\ge K$. Assume $2\le K\le U$, since other thresholds are immediate.

## Two precisions

The bits $b_{ij}=[s_i\ge j]$ for $2\le j\le N$ are monotone sorting outputs. In natural logarithms,

$$
\log P=\sum_{i,j} b_{ij}\log(j/(j-1)).
$$

Take $Q=100(N+1)^3$. Compute integers $c_j$ and $t$ within one unit of $Q\log(j/(j-1))$ and $Q\log(K-1/2)$ respectively. Put $R=\sum_{i,j} c_j b_{ij}$ and $e=N^2+2$. The error in the scaled difference is at most $N^2+1$. Thus below $t-e$ the product is less than $K$ and at or above $t+e$ it is at least $K$. Turning one original row bit on adds exactly one $c_j$, exceeding $2e$ since $\log(j/(j-1))\ge1/j$. The coarse coefficients have polynomial sum, so thresholds on $R$ use repetition and another sorting network.

For the unrestricted exact circuit repeat this approximation with $Q'=16(N^2+2)U$. As $P$ is integral,

$$
|\log P-\log(K-1/2)|\ge1/(2U)
$$

by the mean value theorem. The fine scaled gap exceeds the entire rounding error. The constants still have polynomial bit length. Use carry-save addition and comparison as in the [boundary lemma](Boundary.md). All constants are polynomial-time computable. Reduce arguments by powers of two to $1\le z\le2$, and use $\log z=2\sum_{a\ge0}u^{2a+1}/(2a+1)$ with $u=(z-1)/(z+1)\le1/3$, including for $\log 2$. Geometric convergence gives error below $1/4$ after scaling and range restoration using polynomially many terms and polynomial-bit rationals. Round to a nearest integer.

The boundary lemma applied to the original row bits now proves the claim. To allow an arbitrary logarithmic-depth test on these bits at $P=K$, center the coarse estimate at $Q\log K$ instead and run both exact tests $P\ge K$ and $P\ge K+1$ in the unrestricted circuit, using constants at the endpoints.

## Graph applications

For a tuple of distinct vertices $(v_1,\ldots,v_l)$ put $G_0=\operatorname{Aut}(X)$ and let $G_i$ fix its first $i$ entries pointwise. In row $i$ take one test per vertex $y\ne v_i$ asking if some element of $G_{i-1}$ maps $v_i$ to $y$. These are GI tests by matched individual colors for the prefix and extra image. An image already used in the prefix gives a constant zero. The identity supplies the implicit one. Thus

$$
s_i=[G_{i-1}:G_i],\qquad P=[G_0:G_l]=|G_0(v_1,\ldots,v_l)|.
$$

Repeated entries can first be removed without changing the stabilizer. This uses the classical stabilizer calculation described by [Booth and Colbourn](https://cs.uwaterloo.ca/research/tr/1977/CS-77-04.pdf#page=6). The circuit and [graph compilation](../GraphIsomorphismAndOrderBits/Order.md) give one comparison.

For hardness adjoin a universal root to each input graph. Give the two roots a shared private color and take the disjoint union. The first root has orbit size at least two exactly for isomorphic inputs. To remove colors attach three private paths of lengths $1,2,3+c$ to each old vertex of positive color $c$. Old vertices have degree at least three and the paths extend each allowed map uniquely.

For $|\operatorname{Iso}(X,Y)|\ge K$ use all vertices of $X$ for the tuple and conjoin the result with $X\cong Y$. A nonempty transporter has size $|\operatorname{Aut}(X)|$. The reverse reduction uses $K=1$. Even large thresholds are possible by appending $t$ separately colored pairs of interchangeable vertices to each graph, using fresh colors, and testing against $2^t$. This multiplies the transporter size by exactly $2^t$, including when it was zero.

These reductions give the [stated equivalences](README.md). Complementing both sides of a many-one reduction handles the strict lower tails.
