# A square-zero criterion for length-preserving torus reduction

Let $P_n^{\otimes k}$ be the external row permanent over an algebraically closed field $K$. Let a finite scheme of length $r$ in the common first-coordinate chart evaluate it through a coordinate algebra $A$ and a linear functional $\phi$. The anchor coordinate in every row is $1$.

**Theorem.** Suppose that there is a set $G$ of copies with the following property. In each copy in $G$, reserve one row for the anchor. In each of the other $n-1$ rows, choose a linear combination of the non-anchor coordinates that has square zero in $A$. Require the $n-1$ vectors of coefficients in that copy to have nonzero permanent. Then

$$
r\ge \big(2^{n-1}\big)^{|G|}\operatorname{crk}(P_n^{\otimes(k-|G|)}).
$$

In particular, if this condition holds in all copies, the canonical invariant scheme of length $2^{k(n-1)}$ gives a torus reduction with no length increase. In characteristic two, nonzero permanent of the coefficient matrix is equivalent to its rows being linearly independent, so the condition can be checked using the linear space of square-zero combinations in each row.

**Proof.** Write $v_1,\ldots,v_d$ for the selected square-zero elements, where $d=(n-1)|G|$, and $s=v_1\cdots v_d$. Contracting the selected copies with these row functionals and with the anchor in the reserved rows gives a nonzero scalar $c$ times the uncontracted external tensor. Thus $s\ne0$, and the functional $a\mapsto\phi(sa)/c$ on $A/\operatorname{Ann}(s)$ evaluates the remaining tensor, using its original row functions. Its generated coordinate algebra can only have smaller dimension, so $q=\dim_K sA$ is at least the remaining cactus rank.

Let $B=K[z_1,\ldots,z_d]/(z_i^2:1\le i\le d)$. Choose $a_1,\ldots,a_q$ in $A$ so that $sa_1,\ldots,sa_q$ are independent, and use the map $B^q\to A$ sending the $i$th standard vector to $a_i$ and each $z_j$ to multiplication by $v_j$. Any nonzero kernel submodule intersects the socle of $B^q$, by multiplying it by the greatest power of the maximal ideal that still acts nontrivially. That socle has basis $z_1\cdots z_d$ times the standard vectors, whose images are independent. Hence the map is injective, and $\dim_K A\ge q2^d$. $\square$

In characteristic two the square map is additive and gives the square of a scalar on scalar multiples. Its kernel in each row's coefficient space is therefore linear. To find independent representatives from its $n-1$ row subspaces, one can check that the sum of the subspaces indexed by any set of rows has dimension at least the number of those rows. The independent-representative theorem for a linear matroid gives precisely this criterion. [Rado's theorem for independent representatives](https://doi.org/10.1093/qmath/os-13.1.83)

This test only uses the square-zero combinations from the chosen rows. Products of non-anchor coordinates in different copies may be arbitrary. The uncontracted copies retain their own cactus-rank lower bounds, for example the ordinary balanced matrix bound.
