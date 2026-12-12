# A second trace hull from the product of the first one with the pencil

**Research draft.** Let $k=\mathbb F_q$ be fixed, $V=M_n(k)$ and $\langle U,W\rangle=\operatorname{tr}(UW)$. A uniform matrix pencil normalized at a fixed invertible slice has the span $S$ of $I$ and $n-1$ independent uniform draws in $V$. Put
$$
      H=S\cap S^\perp,\quad E=HS=\langle AB:A\in H,\ B\in S\rangle,
                  \quad J=E\cap E^\perp .
$$
All these spaces transform by conjugation under equivalence preserving the marked line. The product and both trace hulls can be computed by linear algebra.

**Theorem.** There are constants $\epsilon,c>0$ depending at most on $q$. For $1\le h\le2\sqrt n$ and $1\le t\le\epsilon n/h$,
$$
 \Pr[\dim H=h,\ I\notin H,\ \dim J\ge t]
 \ \le\ 32q^{-h(h-1)/2}
     \left(q^{-t(t-1)/2}+q^{-hn+2h^2+2h}\right)+q^{-cn^2}.
 \tag{1}
$$
The same assertion holds for $SH$ by transposition. In particular the second radical rarely remains large when the first already has large dimension. The bound concerns one marked point. It does not assert that a small second radical suffices for transporter recovery.

## 1. Two uniform properties of short words

Take $A_1,\ldots,A_h$ independent uniform in $V$. Outside probability $q^{-\Omega(n^2)}$ the following hold.

* The evaluated words in the $A_i$ of lengths one, two and three are jointly linearly independent.
* Every nonzero coefficient array $\Lambda=(\lambda_{ab})$ gives a map
$$
                 Y\longmapsto\sum_{a,b}\lambda_{ab}A_a Y A_b
                 \tag{2}
$$
of rank at least $\epsilon_0 n^2$ on $V$ for an absolute constant $\epsilon_0>0$.

For the first assertion, take any nonzero linear combination of the words, and a monomial of its highest degree $j\le3$ with nonzero coefficient. Choose $j+1$ disjoint coordinate blocks of size $u=\lfloor n/(j+1)\rfloor$. Label the blocks from zero to $j$. For letter position $i$ of this monomial vary in the corresponding matrix the block from $i$ to $i-1$. These are disjoint lists of entries even if some letters agree. Condition on all other entries.

For any subset of density $\rho$ in a product of $j$ finite sets, take two independent samples in each coordinate. The probability that all $2^j$ corners are in the subset is at least $\rho^{2^j}$. Indeed on conditioning on all coordinate pairs except the last, the probability equals the square of the fraction of last coordinates giving all earlier corners. Average, use Cauchy–Schwarz, and induct, using convexity to average the section densities.

Apply this fact to the zeros of the combination. The mixed difference over the $2^j$ corners vanishes if all corners are zeros. In its block from $j$ to zero it equals the coefficient of the chosen monomial times the product of the $j$ independent uniform difference matrices. Every surviving term must use every increment, and the block chain forces their order. Such a product is zero with probability $q^{-\Omega(n^2)}$. Indeed a uniform $u$-square matrix has corank at least $a$ with probability at most $4q^{-a^2}$ by counting kernels, and product corank is at most the sum of the coranks. This bounds the zero probability by $q^{-\Omega(n^2)}$. There are only $q^{O(h^3)}$ combinations.

For (2), use four disjoint coordinate blocks of size $u=\lfloor n/4\rfloor$. Restrict the input to a single block and the output to another using the other two coordinates. The resulting map, up to vectorization, has matrix
$$
                          \sum_{a,b}\lambda_{ab} U_a\otimes W_b
$$
with all these $u$-square matrices independent uniform, since the two families use disjoint entries. Invertible changes of coordinates among each family reduce the sum to $\sum_{i=1}^r U_i\otimes W_i$ with $r\ge1$. Condition on all matrices except $U_1$, with $W_1$ of rank at least $u/2$, an event of probability $1-q^{-\Omega(n^2)}$. If two independent choices for $U_1$ give ranks below $u^2/10$, the difference tensored with $W_1$ has rank below $u^2/5$. Thus the independent uniform difference has rank below $2u/5$, with probability $q^{-\Omega(n^2)}$. Taking square roots and summing over $q^{h^2}$ coefficient arrays proves the claim.

## 2. A product Gram matrix

Fix $A_i$ satisfying both properties and spanning a space $H$ orthogonal to itself and $I$. Let $l=n-1-h$ and take $Y_1,\ldots,Y_l$ independent uniform in $H^\perp$. Consider the following list of products, separated into two groups of sizes $b=h+h^2$ and $m=hl$.
$$
              \mathcal B=(A_a,A_a A_d)_{a,d},\qquad
              \mathcal W=(A_aY_j)_{a,j}.
$$
Each single letter occurs just once in $\mathcal B$. Write the trace Gram matrix on this list as
$$
                         G=\begin{pmatrix}G_0&D\\ D^{\mathsf t}&G_1\end{pmatrix}.
$$
Here $G_0$ is fixed and the entries of $D$ are independent uniform scalars. Indeed for each $Y_j$ the normals defining its entries are the words $B A_a$, $B\in\mathcal B$. They are independent modulo $H$ by the first property of §1. In characteristic two $G_1$ is alternating because $\operatorname{tr}(A_a Y_j)=0$ and $\operatorname{tr}(X^2)=\operatorname{tr}(X)^2$.

We compare any small list of linear observations on $(D,G_1)$ to a model with $D$ uniform and $G_1$ independently uniform symmetric, alternating in characteristic two. If $s\le\epsilon_1 n^2$ observations are linearly independent on the model space, each joint value occurs with probability at most $2q^{-s}$, for some absolute $\epsilon_1>0$.

Indeed expand the point indicator in additive characters. A nonzero frequency involving only $D$ has zero average. Otherwise the quadratic phase from $G_1$ has polar rank $\Omega(n^2)$. For two distinct seed indices $i,j$, a nonzero coefficient block yields the bilinear expression
$$
                \sum_{a,b}\lambda_{ab}\operatorname{tr}(A_a Y_i A_b Y_j) .
$$
Before restriction this has rank at least $\epsilon_0 n^2$ by (2). For a diagonal seed block the polarization symmetrizes the off-diagonal coefficients and doubles the diagonal entries, so a nonzero block of allowed coefficients still gives a nonzero array. In characteristic two only off-diagonal entries are used. Restricting both arguments to $H^\perp$ costs at most $2h$ in rank. A single such block lower bounds the full polar rank by restriction of the two arguments. The normalized character sum is bounded by $q^{-R/2}$ for polar rank $R$ by squaring the modulus and averaging over differences. Choosing $\epsilon_1$ small enough pays for all $q^s$ frequencies, proving the comparison.

## 3. The radical tail

A nonzero radical vector of $G$ confined to the first $b$ coordinates requires $D^{\mathsf t}v=0$ for a nonzero $v$. By the exact uniform law for $D$ the probability is at most $q^{b-m}$. Otherwise every $t$-space in the radical projects injectively to the final $m$ coordinates.

Fix a proposed $t$-space of the latter kind. In the uniform comparison model its annihilation imposes at least
$$
                       bt+mt-t(t+1)/2
$$
independent affine equations. To see this, the first block prescribes $D$ on its projected $t$-space, imposing $bt$ independent equations. With $D$ fixed the second prescribes $G_1$ there. In a basis beginning with the projected space the first $t$ columns of a symmetric matrix have $mt-t(t-1)/2$ independent entries, and those of an alternating matrix have $mt-t(t+1)/2$. The latter count suffices. Inconsistency would only lower the probability.

Choose $\epsilon$ small enough that $(b+m)t\le\epsilon_1 n^2$ in the indicated range. By §2 and a union bound over at most $4q^{t(b+m-t)}$ proposed spaces, we obtain
$$
                   \Pr[\dim\ker G\ge t]\le
                       q^{b-m}+8q^{-t(t-1)/2}.
$$
The list need not be assumed independent. In its linear span the radical dimension is bounded above by the Gram nullity, since each radical element lifts to a vector of the Gram kernel.

## 4. Returning to the original random pencil

The original list containing $I$ is independent except with probability at most $q^{n-n^2}$ by counting relations. On independence a hull of dimension $h$ disjoint from $kI$ corresponds to an $h$-space of coefficient vectors disjoint from the coordinate line of $I$. Fix such a space and use an adapted basis beginning with $I$, its $h$ chosen generators $A_a$, then $l$ remaining generators. Before imposing constraints the last $n-1$ draws in this new basis are independent uniform. The exception of §1 costs $q^{-\Omega(n^2)}$ even summed over at most $4q^{h(n-h)}$ coefficient spaces.

The necessary constraints on the $A_a$ are orthogonality to $I$ and to one another. On independence with $I$ their probability is at most $q^{-h-h(h-1)/2}$, by imposing each successive collection of linear constraints and ignoring diagonal constraints. The remaining $l$ draws must be orthogonal to the $A_a$, costing $q^{-hl}$. Conditional on those equations they are precisely the uniform $Y_j$ of §2. No conditioning on the exact final radical or on independence of the entire final list is needed for this upper bound.

On the specified hull event the product list spans $HS$. Applying §3 and summing over coefficient spaces therefore gives the bound
$$
             4 q^{-h(h-1)/2}
                \left(q^{-hn+2h^2+2h}+8q^{-t(t-1)/2}\right)
                     +q^{-\Omega(n^2)}.
$$
This proves (1) with the stated absolute multiplicative constant. $\square$
