# Fourier bias of a random tensor and its determinant gradient

**Research draft.** Fix $k=\mathbb F_q$ of characteristic two and use the relative determinant $D$ and gradient $U=\nabla D(T)$ of [the gradient rank theorem](../TensorGradientRanks/Gradient.md). Let $T$ be uniform on tensors of side $n$. Write $\langle\cdot,\cdot\rangle$ for entrywise pairing and $\chi$ for any nontrivial additive character of $k$.

**Theorem.** Uniformly for every nonzero coefficient tensor $A$ and every coefficient tensor $B$,
$$
  \left|\mathbb E\chi(\langle A,U\rangle+\langle B,T\rangle)\right|
      \le O_q(q^{-2n}).
$$
This includes $B=0$. For $A=0$, $B\ne0$ the bias is zero by uniformity of $T$. In particular the gradient remains $O_q(q^{b-2n})$ biased conditional on arbitrary specified values of $b$ independent linear measurements of $T$. This includes any adaptive sequence of entry queries upon fixing a consistent transcript and using the rank of its linear tests.

Thus on that transcript, any $a$ independent linear measurements of $U$ take any prescribed list of values with probability $q^{-a}+O_q(q^{b-2n})$. Without conditioning the error is $O_q(q^{-2n})$. These bounds apply to point probabilities. For example, $a$ independent equations on the gradient with arbitrary affine functions of the original tensor on their right sides hold jointly with probability at most $q^{-a}+O_q(q^{-2n})$.

The proof uses two independent fresh slices and then a family of shears of determinant one. The second step converts many simultaneous equations into an average of tests having low coefficient rank in a single mode.

## 1. A single gradient slice

Let $M$ be one specified slice of $U$ in the first mode. For every nonzero $n$-square matrix $C$,
$$
                |\mathbb E\chi(\langle C,M\rangle)|=O_q(q^{-2n}).
                \tag{1}
$$
When $C$ has rank one, covariance reduces the linear functional to a nonzero multiple of a single entry. That entry is the determinant on a uniform cube of side $n-1$, so (1) follows from [the determinant distribution](../TensorGradientRanks/Gradient.md).

We use the following elementary group average. For $G$ uniform in $\mathrm{GL}_n(k)$ and $H$ a matrix of rank $t$,
$$
        \mathbb E_G\chi(\operatorname{tr}(GH))
                 =\frac{(-1)^t}{\prod_{j=0}^{t-1}(q^{n-j}-1)} .
                 \tag{2}
$$
By left and right invariance take $H$ diagonal with $t$ leading ones. For $t>0$, expose the first $t-1$ columns of $G$ and average the next column, uniform outside their span. The character contribution from its $t$th coordinate averages to zero unless all preceding columns lie in the coordinate hyperplane with $t$th coordinate zero. In that case its average is $-q^{t-1}/(q^n-q^{t-1})$. The hyperplane event has probability $(q^{n-t+1}-1)/(q^n-1)$ by counting independent columns. Conditional on it the old columns are uniform independent-frame columns in that hyperplane. Multiplication gives the recurrence with factor $-1/(q^n-1)$ and parameters $(n-1,t-1)$, proving (2).

The law of $M$ is invariant under arbitrary invertible left multiplication. Indeed $M$ comprises the minors of the independent array obtained by deleting the specified first-mode slice of $T$. A basis change $P$ in the second mode gives the action $\det(P)P^{-\mathsf T}$ on the rows. Multiplying any one of the remaining first-mode slices of the old array by a nonzero scalar multiplies every minor by that scalar, so the determinant multiplier can be removed. We assume $n\ge2$ throughout, absorbing smaller cases in constants.

For $\operatorname{rank}C\ge2$ use this invariance and apply (2) with $H=M C^{\mathsf T}$. Choose two independent columns of $C^{\mathsf T}$. If $H=0$, $M$ kills both, an event of probability $O_q(q^{-2n})$ by [the two-row estimate, §5](../TensorGradientRanks/Gradient.md) with the modes exchanged. If $\operatorname{rank}H\le1$, $M$ kills a nonzero vector in their span. For any one fixed nonzero vector this costs $O_q(q^{-n})$, since the vanishing of its image is precisely the vanishing of all complementary minors along one row, after a change of basis. Explicitly, those minors form the list of order-$(n-1)$ minors of an $(n-1)\times(n-1)\times n$ array. Expand along a fresh slice in one of the short modes. The expected fraction of coefficient vectors killing the resulting list is
$$
               q^{-n}+(1-q^{-n}) f_{n-1}(1)=O_q(q^{-n}),
$$
using the notation and coefficient calculation of the cited §5. This fraction equals the vanishing probability by rank-nullity, since the list is a linear image of the fresh slice. Sum over the $q+1$ lines. The contributions of ranks zero, one, and at least two in (2) are therefore all $O_q(q^{-2n})$. This proves (1).

## 2. Coefficients supported on two slices

Let the first-mode flattening of $A$ have rank at most two. By changing first-mode basis in the jointly uniform-source law and transforming both coefficients accordingly, we may take $A_i=0$ for $i>2$. The gradient is contragredient up to a nonzero determinant multiplier, which does not change the rank reduction. Suppose $A_1\ne0$.

Expose the first-mode slices $T_3,\ldots,T_n$ and define a linear map $L$ on matrices by
$$
         \langle C,L(X)\rangle=D(C,X,T_3,\ldots,T_n).
$$
Here the arguments on the right are the slices in order. Since determinant signs disappear, $L$ is self-adjoint. Expansion gives $U_1=L(T_2)$ and $U_2=L(T_1)$. Averaging the character over the independent uniform $T_1,T_2$ gives zero unless
$$
                     L(A_1)=B_2,\qquad L(A_2)=B_1 .
                     \tag{3}
$$
If $B_2=0$, the probability of the first equation is exactly $\mathbb E\chi(\langle A_1,U_1\rangle)$ by averaging the uniform $T_2$ alone. Thus (1) bounds it by $O_q(q^{-2n})$. If $B_2\ne0$, alternation gives $\langle B_2,T_i\rangle=0$ for $3\le i\le n$ whenever the first equation holds. The exposed slices are independent, so this costs at most $q^{-(n-2)}$.

This proves a preliminary $O_q(q^{-n})$ bound whenever the first-mode coefficient rank of $A$ is one. We improve the bound to $O_q(q^{-2n})$ in two cases.

**First-mode rank two.** Here $A_1,A_2$ are independent. If $B_1,B_2$ are independent, every exposed slice must be orthogonal to both, costing $q^{-2(n-2)}$. If they are dependent, take the same nontrivial combination of the two equations in (3). It gives $L(C)=0$ with $C\ne0$, at cost $O_q(q^{-2n})$ by (1).

**Rank one in all three modes.** By further basis changes and rescaling we can take $A_1$ to be the first matrix unit. The matrix $L(A_1)$ then has zero first row and column. Its remaining block consists of the complementary minors on the restrictions of $T_3,\ldots,T_n$ obtained by deleting their first rows and columns. In other words it is distributed as a specified gradient slice for a cube of side $n-1$. Its zero probability is $O_q(q^{-2n})$ by the gradient rank theorem. The probability of any fixed nonzero value is also $O_q(q^{-2n})$. Indeed the block law is invariant under independent left and right invertible multiplications by the argument of §1, for $n\ge3$. For side $d=n-1$, the orbit of a rank-$r$ matrix with $r\ge1$ has cardinality
$$
                      \prod_{i=0}^{r-1}
                          \frac{(q^d-q^i)^2}{q^r-q^i}
              \ \ge\  \left(\prod_{j\ge1}(1-q^{-j})\right)^2
                            q^{2dr-r^2}.
$$
The formula follows by factoring through two full-rank rectangular matrices modulo the choice of an intermediate basis. Since $2dr-r^2\ge2d-1$, the asserted point bound follows. This bounds the first equation of (3) for every $B_2$. Bounded small dimensions can be absorbed into the constants.

## 3. Shears for unrestricted coefficients

Write the first-mode lists as columns of matrices and act by $I+P$, where the only entries allowed in $P$ are in rows $j>s$ and columns $i\le s$ for a chosen $s$. Then $P^2=0$ and the determinant is one. In characteristic two the corresponding action on $U$ is $I+P^{\mathsf T}$. Average the character over independent uniform allowed entries of $P$. The source law is unchanged. For each fixed source the average vanishes unless
$$
              \langle A_i,U_j\rangle+\langle B_j,T_i\rangle=0
              \qquad(i\le s,\ j>s).
              \tag{4}
$$
Consequently the absolute bias is bounded by the probability of (4).

By the second case of §2, we may suppose that $A$ has flattening rank at least two in some mode. Use that mode first and order the slices so that $A_1,A_2$ are independent. Set $s=2$. Expand the indicator of (4) by character orthogonality with frequencies indexed by a $2\times(n-2)$ matrix. The gradient coefficient of each character has first-mode rank equal to the rank of the frequency matrix, since its nonzero positions can only be in the last $n-2$ slices and each slice is the corresponding combination of $A_1,A_2$. The tensor coefficients multiplying $T$ need no restrictions.

The zero frequency contributes $q^{-2(n-2)}$. Rank-one frequencies occupy a fraction $O_q(q^{-n})$ by factoring them into a column and a row. Each has bias $O_q(q^{-n})$ by the preliminary estimate in §2. Every remaining frequency has bias $O_q(q^{-2n})$ by the rank-two case of §2. Their weighted sum proves the theorem.

## 4. Conditioning and linear tests

The indicator of $b$ prescribed independent linear tests of $T$ is an average of $q^b$ characters up to phases of absolute value one. Multiply it by $\chi(\langle A,U\rangle)$ for $A\ne0$ and apply the mixed estimate term by term. Divide by the event probability $q^{-b}$. This proves the conditional bias bound. On an adaptive transcript the tests and their values are fixed, and the source is uniform on their affine solution space after fixing any independent coins of the measurement rule.

The same character expansion for $a$ independent tests of $U$ gives the displayed point estimates. With affine right sides in $T$, each nonzero frequency still gives a nonzero gradient coefficient and some tensor coefficient, so the mixed estimate applies directly. $\square$

## 5. Bilinear contractions

For independent linear forms $L_1,\ldots,L_d$ on the original tensor space and independent linear forms $M_1,\ldots,M_d$ on the gradient space,
$$
     \mathbb E\chi\left(\sum_{i=1}^d L_i(T)M_i(U)\right)
                   = q^{-d}+O_q(q^{d-2n}).
                   \tag{5}
$$
Indeed, for $x,y\in k^d$,
$$
             \chi(x\cdot y)=
             q^{-d}\sum_{a,b\in k^d}
                    \chi(-a\cdot b+a\cdot x+b\cdot y)
$$
by summing first over $b$. Apply the theorem to every nonconstant term. This argument also works for the comparison with independent uniform tensor and gradient inputs after adding arbitrary affine terms to the phase. The contribution from each constant frequency agrees with its independent-input value, and the remaining total error is $O_q(q^{d-2n})$.

For prescribed nonzero labels $x,u$ in the first two modes define an $n$-square matrix
$$
                 F_{ij}=\sum_{s=1}^n T(x,u,e_s)U_{ijs},
$$
where $T(x,u,e_s)$ denotes contraction against the indicated labels. Every nonzero linear test of $F$ has the form (5) with $d=n$. The two lists of forms are independent within each list since they use disjoint third coordinates. Thus every affine subspace of codimension $a$ contains $F$ with probability $q^{-a}+O_q(q^{-n})$. The exponent in this uniform error is sharp. The matrix is zero whenever $T(x,u,-)=0$, of probability $q^{-n}$. Expanding the zero indicator shows that some nonzero Fourier coefficient has absolute value at least $q^{-n}-q^{-n^2}$.

## 6. A matrix product at transverse labels

Write $T_x=\sum_i x_i T_i$ and $U_y=\sum_j y_j U_j$ for slices in the first mode, using mutually dual label coordinates. Consider a single product
$$
                    P=T_x U_y^{\mathsf T}
$$
of the type used in [matrix generation](Generate.md). If $x^{\mathsf T}y\ne0$, the matrix $T_x$ is uniform and independent of $U_y$. Indeed one can change the first basis so both labels become multiples of the first coordinate in their respective bases. The first gradient slice depends only on the other first-mode slices of the source.

For a nonzero test matrix $C$ this independence gives
$$
 \mathbb E\chi(\langle C,P\rangle)=\Pr[C U_y=0]
    =\begin{cases}
          q^{-n}+O_q(q^{-2n}) & \operatorname{rank}C=1,\\
          O_q(q^{-2n}) & \operatorname{rank}C\ge2 .
      \end{cases}
$$
These are the one-row and two-row estimates used in §1. Thus for any affine system of $a$ independent linear tests of $P$, with $R$ rank-one matrices in the span of its coefficients, the probability of satisfying it is at most
$$
                         q^{-a}+R q^{-a-n}+O_q(q^{-2n}).
                         \tag{6}
$$

In particular this is $O_q(q^{-2n})$ for $a\ge2n$. To see this it suffices to retain exactly $2n$ independent equations. In a space $W$ of their coefficient matrices define
$$
                  d_z=\dim\{v:zv^{\mathsf T}\in W\}
$$
for each projective column direction $[z]$. For any $j\ge1$, the directions with $d_z\ge j$ span dimension at most $\min(n,\lfloor2n/j\rfloor)$, since the subspaces associated with independent columns have direct sum in $W$. Hence
$$
               R\le \sum_{j=1}^n q^{j+\min(n,\lfloor 2n/j\rfloor)}
                          = O_q(q^n).
$$
For the last bound the first two terms cost $O_q(q^n)$. For $3\le j\le n/2$ convexity of $j+2n/j$ bounds it by the larger of $3+2n/3$ and $n/2+4$, leaving exponential slack. For $j>n/2$ sum the geometric bound $q^{j+4}$. Substitution in (6) proves the assertion.

The transverse hypothesis matters. For orthogonal labels one has $\operatorname{tr}(T_x U_y^{\mathsf T})=0$ identically by cofactor expansion. The estimates concern prescribed products and do not prove noncommutation of two intrinsic operators formed by summing many products.
