# Additivity of the optimal target dimension

This companion to [the matrix quotient proof](Proof.md) uses the same notation for projectors, circles and the rank-one cone.

For $i=1,\ldots,p$, $p\ge1$, take any of the matrix quotients $X_i$ with $r_i\ge1$, $n_i\ge2$, and field dimensions $b_i\in\{1,2,4\}$. Put $N_i=n_i+b_i\binom{n_i}2$. Give

$$
Y=\mathbb R^a\times\prod_{i=1}^p X_i
$$

the square-sum product metric, with $a\ge0$. Its optimal Hilbert distortion is $\sqrt2$, and its minimum real target dimension at that distortion equals

$$
a+\sum_{i=1}^p N_i.
$$

The result applies to the product of the rank-at-most-one cones as well. The upper bounds follow by using the square-root Gram map on each factor and the identity on $\mathbb R^a$. One rank-one factor forces the distortion lower bound. It remains to prove that an optimal map cannot share coordinates to reduce the total dimension.

## Angular separation

Restrict a normalized optimal map $F$ into $\mathbb R^m$ to the product of rank-one cones with all radii positive. Fix the parameter $x=(z,t_1,\ldots,t_p)\in\mathbb R^a\times(0,\infty)^p$. Write $F_x(u)$ for its value on the tuple of directions $u=(u_1,\ldots,u_p)$. The angular circle argument of §2 of the matrix quotient proof applies when several circles move simultaneously, at equal angular speed with either sign in each factor. Indeed the squared distances add, so division by the square root of the sum of the moving radii squared gives exactly the same opposite-pair lower bound and speed upper bound as for one circle.

Consequently $F_x$ has zero mixed rectangular differences in any pair of directions. To see this, restrict two angular variables to circles through the desired pairs of lines, keeping the others fixed. By the single-variable result the function on the two-torus is a trigonometric polynomial with frequencies $(k,l)$ satisfying $|k|,|l|\le1$, as is seen by Fourier expansion in succession. Its restrictions to $(\theta,\theta)$ and $(\theta,-\theta)$ have no second harmonics. The first rules out $(1,1),(-1,-1)$ and the second rules out $(1,-1),(-1,1)$. Thus the two-variable function is a sum of separate terms.

Changing one direction at a time now shows that each increment is independent of the other directions. Apply the centered Gram representation of §2 in each variable. We obtain

$$
F_x(u)=c(x)+\sum_i t_i U_i(x) Q_{i,u_i},
\qquad Q_{i,u_i}=u_i u_i^*-I/n_i,
\tag{1}
$$

where $c(x)$ is the average over the product of coordinate bases and $U_i(x)$ is a real linear isometry from the traceless Hermitian space of factor $i$. Each of these functions of $x$ is locally Lipschitz by finite evaluation, since the traceless projectors span and the $t_i$ are positive.

The ranges of the $U_i(x)$ are pairwise orthogonal. Indeed choose an orthogonal pair of lines in factor $i$ and another pair in factor $j$. Call their image increments $A,B$. The squared lengths are $2t_i^2$ and $2t_j^2$. The two diagonals of the resulting rectangle have image increments $A+B$ and $A-B$, both of squared length at least $2t_i^2+2t_j^2$. Hence $\langle A,B\rangle=0$. Orthogonal-pair differences span every traceless space, because summing the differences from one line to the others in a basis yields $n_i Q_{i,u_i}$.

## A lower bound for the moving center

For two parameter values $x=(z,t)$, $y=(w,s)$ choose independently in each coordinate a uniformly random ordered pair $(u_i,v_i)$ of distinct coordinate basis vectors. The source squared distance is always $\|z-w\|^2+\sum_i(t_i^2+s_i^2)$. In the image, different indices contribute no cross terms in expectation, since the projectors are centered. Write $q_i=1-1/n_i$. For each index,

$$
\mathbb E[Q_{i,v_i}\mid u_i]=-\frac{Q_{i,u_i}}{n_i-1},\qquad
\mathbb E\langle U_i(x)Q_{i,u_i},U_i(y)Q_{i,v_i}\rangle
\ge-\frac{q_i}{n_i-1}=-\frac1{n_i}.
$$

Thus by (1) the expected squared image distance is at most

$$
\|c(x)-c(y)\|^2+\sum_i\left(q_i(t_i^2+s_i^2)+\frac{2t_is_i}{n_i}\right).
$$

Comparison proves

$$
\|c(x)-c(y)\|^2\ge\|z-w\|^2+\sum_i\frac{(t_i-s_i)^2}{n_i}.
\tag{2}
$$

In particular the center differential has rank $a+p$ wherever it exists.

## The center needs its own directions

Choose a joint differentiability point $x$ of $c$ and all $U_i$ by Rademacher's theorem. For any parameter velocity $h=(h_z,h_1,\ldots,h_p)$ and tuple $u$, change only $u_i$ to a line $v_i\perp u_i$, producing the tuple $v$. The difference of squared image and source distances from $(x+\tau h,u)$ to $(x,v)$ is nonnegative and vanishes at $\tau=0$. Differentiation, followed by division by $2t_i$, gives

$$
\langle D F_x(u)[h], U_i(x)(Q_{i,u_i}-Q_{i,v_i})\rangle=h_i.
$$

Sum over a basis of $u_i^\perp$ and divide by $n_i$. Then average the remaining $u_j$, $j\ne i$, over their coordinate bases. We get

$$
\left\langle Dc(x)[h]+h_i U_i(x)Q_{i,u_i}
  +t_i D U_i(x)[h]Q_{i,u_i},\,U_i(x)Q_{i,u_i}\right\rangle=q_i h_i.
$$

The middle term accounts for the whole right side, and the last inner product vanishes by constant norm. Thus the range of $Dc(x)$ is orthogonal to every angular range. By (2) and the mutual orthogonality proved above,

$$
m\ge a+p+\sum_i(N_i-1)=a+\sum_i N_i.
$$

This establishes additivity for this family. For example, independent real sign changes on blocks of lengths $n_i$ force exactly $\sum_i\binom{n_i+1}2$ coordinates at distortion $\sqrt2$ if all $n_i\ge2$. The proof does not assert additivity for unrelated metric spaces.
