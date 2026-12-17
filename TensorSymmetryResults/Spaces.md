# Random matrix subspaces down to pencils

Portfolio entry 26 suggests changing just the group on the coefficient slot. Keep two independent standard isometry groups $G_n$ on the row and column factors (symmetric bilinear in either characteristic or Hermitian). Write $Q$ for the field size and $z$ for the scalar isometry count. Put $V=K^n\otimes K^n$, $N=n^2$.

**Claim.** For a uniform $k$-subspace $U$ of $V$ put $l=\min(k,N-k)$. Uniformly for $l\ge2$, the expected number of nonidentity elements stabilizing $U$ in the product modulo scalar pairs is $O(Q^{-\eta nl})$ for an absolute $\eta>0$. Consequently the number of subspace orbits is
$$
 \frac{z^2}{|G_n|^2}{N\brack k}_Q(1+O(Q^{-\eta nl})).
$$
The same estimate on excess symmetry holds after adjoining transposition, with the orbit count divided by two to this accuracy. In either case the proportion of exceptional orbits also has this exponential bound. The Gaussian coefficient counts all $k$-subspaces. No nondegeneracy restriction is placed on $U$.

## Argument

Orthogonal complementation commutes with the groups, so write $k=l\le N/2$. Let $X=P\otimes R$ for a nonscalar pair action. For a uniform matrix $M$ of size $N$ by $k$, full column rank has probability bounded below by an absolute constant by the basis product. Conditional on this event the image is uniform. Preservation of the image is equivalent to $XM=MY$ for a unique $Y\in\mathrm{GL}_k$. Thus we may sum fixed fractions for unconditioned matrices over $P,R,Y$, up to an absolute factor.

Use [the balanced counting bounds](Balanced.md). Put $A=1-D(X)/N^2$, $B=1-D(Y)/k^2$, where $D$ is the full centralizer dimension, and $x,u,v,y$ the normalized eigenspace defects for $X,P,R,Y$ respectively. Put $t=k/N$. The exponent loss divided by $Nk$ in the intertwining equation satisfies
$$
 L\ge(A+B)/2+(A-B)^2/8.
$$
At fixed centralizer dimensions, the costs of $P,R$ together and of $Y$ are at most $NA+O(n)$ and $k^2 B+O(k)$ respectively in base $Q$, by the isometry and full-linear class bounds. Thus the normalized margin before lower-order errors is at least
$$
 (1/2-1/k)A+(1/2-t)B+(A-B)^2/8 .
$$
If $\max(x,y)\ge1/25$, then $\max(A,B)\ge1/25$. For $k\ge3$ the coefficient of $A$ is at least $1/6$. For $k=2$ the coefficient of $B$ is at least $1/4$ for large $n$. In either case the square term gives a fixed positive margin if the variable with that coefficient is less than $1/50$. The errors are uniformly $o(Nk)$.

For $x,y<1/25$ use $L\ge x+y-2xy$. Here the pencil endpoint requires retaining information from both small factors. Since $u,v\le x$, the same Jordan-list bound applied to the eigenspace of $P\otimes R$ at any eigenvalue gives
$$
 x\ge u+v-2uv\ge(24/25)(u+v).
$$
Indeed the eigenspace is an intertwiner space between one matrix and a scalar multiple of the inverse transpose of the other. The dot product of their sorted lists is bounded by the product of the largest entries plus the product of the two tail sums. At fixed supports the isometry pair therefore costs at most $25Nx/24+O(nx+1)$. For $Y$, setting $w=ky$, choose the rational large eigenspace and eigenvalue and then images of a complementary basis freely. This costs $2kw-w^2+O(1)$. The margin is at least
$$
 Nk\left[(1-2y-25/(24k))x+(1-2t)y\right]+w^2-O(nx+1).
$$
The first coefficient exceeds $0.39$ even for pencils, and $x\ge1/n$. Grouping by dimensions and supports costs only $O(\log N)$ in the exponent. These bounds prove the stated rate.

For the transposed coset use the swap bound in [AllOrders](AllOrders.md). The maximum eigenspace dimension of a twisted swap is at most $(N+n)/2$, so $A\ge x\ge(1-1/n)/2$. For $k\ge5$ use the entire pair group at cost $N+O(n)$ in place of $NA$. The margin $A/2-1/k$ is bounded below by a positive constant, and the $B$ term is nonnegative. For $k=2,3,4$ use the stronger bound $x\ge 1-(D(J)+n)/(2N)$ where $J$ is the product of the twists. Triangularizing $Y$ gives $L\ge x$. At fixed $D(J)$ the pair costs at most $N-D(J)/2+O(n)$ and $Y$ costs $O(1)$. The gap is at least $N-D(J)/2-O(n)$ already at $k=2$. This finishes the estimate.

Burnside gives the stated count. Every exceptional orbit contributes at least half the effective group order to the sum of nonidentity fixed counts, giving the orbit assertion. This is a result for independent isometries and a free choice of subspace basis. It makes no transfer to arbitrary row and column changes of basis.
