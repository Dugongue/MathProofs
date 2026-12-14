# One marker for completely positive matrices and diagonal symmetric states

Here a completely positive (CP) matrix is a finite sum of $xx^t$ with $x$ entrywise nonnegative. This is a matrix cone, distinct from complete positivity of a linear map. We give direct strong Karp hardness for exact and inverse-polynomial weak CP membership from 3-COLOR. The weak result uses an entire ball in the space of real symmetric matrices on both sides of the promise. Compare the oracle reductions of [Dickinson and Gijben](https://optimization-online.org/2011/05/3041/). The construction also gives robust Karp hardness of separability on bipartite diagonal symmetric states using the CP correspondence of [Tura, Aloy, Quesada, Lewenstein and Sanpera](https://arxiv.org/abs/1706.09423). We make no claim about membership in NP or priority.

## A nonnegative second moment

Let $G$ have $n\ge1$ vertices. Use a marker coordinate $g$ and $m=3n$ label coordinates $x_{ia}$ for vertex $i$ with proposed color $a$. Distinct labels conflict if they prescribe different colors to the same vertex or the same color to adjacent vertices. Use the symmetric matrix $B$ defined by
$$
 B_{gg}=1,\quad B_{gu}=1/3,\quad B_{uu}=2m,\qquad
 B_{uv}=\begin{cases}0&\text{conflict},\\1&\text{otherwise}\end{cases}
$$
for labels $u\ne v$. Append one coordinate per vertex by the linear map $T$ retaining the old coordinates and setting
$$
 s_i=\sum_a x_{ia}-g .
$$
Output $M=TBT^t$ of size $D=1+m+n$. This is always doubly nonnegative. Indeed the label principal block dominates $(m+1)I$ by diagonal dominance and the Schur correction from $g$ has norm $m/9$. Each slack pairs to zero with $g$, to a nonnegative number with any label (each vertex has at least one label compatible with it, counting itself), and distinct slacks pair to at least $6-1=5$ by summing the label pairs. Diagonal entries are nonnegative by positivity.

Given a proper coloring, randomize its three colors by a uniform permutation. Use the expected outer product with $g=1$ and exactly the selected labels equal to one, all others zero. The marker entries are correct and all slacks vanish. For each compatible pair add a term with both labels one and every other old coordinate zero, weighted by one minus the pair's current off-diagonal entry. Every such term has nonnegative slacks. This fixes the label off-diagonals independently. The diagonal entries so far are at most $1/3+(m-1)$. Complete to $2m$ by singleton terms with marker zero. Applying $T$ gives a CP decomposition of $M$.

Conversely suppose some CP matrix $C$ satisfies
$$
 \|C-M\|_F\le\delta=1/(1000m^2).
$$
In a decomposition into nonnegative outer products use on each summand vector the nonnegative penalty
$$
 \sum_i (s_i-\sum_a x_{ia}+g)^2+\sum_{u,v\ \mathrm{conflicting},\ u<v}x_u x_v .
$$
Its sum is at most $(5n+m^2)\delta$ since each linear form has squared norm five, all squared expectations vanish on $M$, and every conflict entry in $M$ vanishes. Meanwhile the sum of $g^2$ is at least $1-\delta$. Some vector with positive marker therefore has penalty below $0.01$ after scaling to $g=1$. At each vertex the sum of labels exceeds $0.9$ by nonnegativity of the slack. Choose a label greater than $0.3$. No two such choices conflict, since their product would exceed $0.09$. This gives a proper coloring.


For a two-sided ball of radius $\lambda=\delta/(8D^2)$ add $\lambda(2D I+\mathbf 1\mathbf 1^t)$ to $M$. The shift has norm at most $\delta/2$. The matrix $2D I+\mathbf 1\mathbf 1^t$ has a CP ball of radius one around it. Indeed a symmetric Frobenius perturbation of norm at most one leaves all entries nonnegative, the diagonals at least $2D$ and the off-diagonals at most two. Symmetric nonnegative diagonally dominant matrices are CP by first allocating the off-diagonal entries to multiples of $(e_i+e_j)(e_i+e_j)^t$ and then filling the remaining diagonal. Thus the shifted YES ball is CP and the shifted NO ball disjoint. All data including reciprocal radius are polynomially bounded. In particular the shifted input has strictly positive entries and is positive definite.

## Diagonal symmetric states

Apply the following map to the original $M$, using $L=\sum_{ij} M_{ij}$ and $P(u)=uu^*$.
$$
 \rho=\frac1L\left(\sum_i M_{ii}P(|ii\rangle)
   +\sum_{i<j}M_{ij}P(|ij\rangle+|ji\rangle)\right).
$$
This is a state diagonal in the symmetric Dicke basis. It is positive under partial transpose since that operation produces a principal block $M/L$ plus nonnegative diagonal terms. For a CP summand $xx^t$ set $u_i=\sqrt{x_i}$ with independent random unit phases. The average of $P(u\otimes u)$ is exactly the displayed unnormalized contribution, so YES states are separable.

Suppose a separable state $\sigma$ lies within Frobenius distance $e$ of $\rho$. In a decomposition of $\sigma$ into normalized products $a\otimes b$, the mean of $(1-|a^*b|^2)/2$ is the expectation of the antisymmetric projector. This expectation is zero on $\rho$, hence at most $D e$ on $\sigma$. Replacing each $P(a\otimes b)$ by $P(a\otimes a)$ costs at most $2\sqrt{D e}$ in Frobenius norm on average by Cauchy–Schwarz. The computational-basis diagonal of the replaced mixture, reshaped as a $D$-by-$D$ matrix, is CP since each factor gives the outer product of the vector $(|a_i|^2)_i$. The diagonal of $\rho$ reshapes to $M/L$. Thus the CP distance of $M$ is at most $L(e+2\sqrt{D e})$. Taking $e=(\delta/(4DL))^2$ forces a coloring, giving an inverse-polynomial gap against **all** separable states.

This last statement uses an exact YES membership promise, since the antisymmetric projector witnesses a boundary. If the ball is taken only in the trace-one diagonal symmetric subspace, using the shifted CP input instead gives a two-sided promise as well. Indeed the reshaped diagonal is contractive in Frobenius norm, so radius $\lambda/L'$ works with $L'$ the sum of the shifted entries. Every matrix in that subspace is determined by its computational diagonal. The same arguments with $e=0$ give the CP equivalence there.
