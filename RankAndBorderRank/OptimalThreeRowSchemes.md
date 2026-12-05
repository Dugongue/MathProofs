# Diagonal rigidity for optimal schemes on three-row powers

Let $P_3^{\otimes k}$ be the external power with its $3k$ row factors separate. Work over an algebraically closed field of arbitrary characteristic.

**Theorem.** Every length-$4^k$ apolar scheme for $P_3^{\otimes k}$ lies scheme-theoretically on the small diagonal within each copy. This is the minimum possible length. The assertion allows nonreduced schemes and correlations between the copies.

**Proof.** Let $A$ be the finite coordinate algebra and let $\lambda:A\to K$ evaluate the permanent tensor. In each copy choose a common unit chart covector for the three rows, nonvanishing at their finitely many support projections. In a common basis of that chart write the normalized row vectors as $a,b,c\in A^3$, each with first coordinate one.

Consider the Koszul flattening that sends $\psi\otimes w\in V^*\otimes V$ to $\psi(b)c\otimes(a\wedge w)$ on a simple product. Over $A$ it factors through $A^2$. Take its first map to be

$$
V_{a,b}(\psi\otimes w)
=\psi(b)\,(w_2-a_2w_1,\ w_3-a_3w_1).
$$

The second map inserts these two components as the $12$ and $13$ exterior coefficients, inserts $a_2$ times the second minus $a_3$ times the first as the $23$ coefficient, and tensors with $c$.

The rank of this flattening on $P_3$ is eight in every characteristic. In the original coordinate basis, the six source basis vectors $e_p^*\otimes e_q$ with $p\ne q$ give six isolated nonzero pivots. The block on the remaining three source vectors and their output positions is

$$
\begin{pmatrix}0&-1&1\\-1&0&1\\-1&1&0\end{pmatrix}.
$$

It has rank two since its row sums vanish and a two-square minor is a unit. Changing the common basis preserves the rank. Taking the tensor product of the factorizations over $A$ and applying $\lambda$ to the output gives a scalar map of rank $8^k$ through the $K$-space $A^{2^k}$. This gives $\dim_K A\ge4^k$. The Boolean square-zero scheme with two variables per copy attains this bound.

At equality, the second map after applying $\lambda$ is injective on the entire intermediate space, by rank and dimension. Consequently the first map kills every vector in the kernel of the tensor product Koszul flattening on the permanent.

In any one selected copy, its Koszul map at $P_3$ kills the canonical tensor $J=\sum_{p=1}^3 e_p^*\otimes e_p$. Indeed this contraction wedges the first two symmetric factors, which cancels in every characteristic. In each other copy take the source vector $e_1^*\otimes e_2$. Its first-map image over $A$ is the unit vector $(1,0)$, since $b_1=1$. The tensor with $J$ in the selected copy and these vectors elsewhere is in the kernel. Its first-map image is the vector $V_{a,b}(J)$ inserted in two positions of $A^{2^k}$. By injectivity of the second map it is zero. But

$$
V_{a,b}(J)=(b_2-a_2,\ b_3-a_3).
$$

Thus the two selected rows have equal normalized coordinates as elements of the scheme algebra. Permuting the three rows allows any pair, and choosing any copy proves the assertion. $\square$
