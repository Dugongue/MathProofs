# The entropy curve for multigraded Betti numbers of toric rings

Fix a field $K$. Let $B_r(i)$ be the largest single multigraded Betti number $\beta_{i,b}$ of a homogeneous toric ring of codimension $r$, over all degree matrices with an all-ones row and all multidegrees $b$. Put $m=2^r$ and use base-two logarithms.

**Theorem.** Uniformly for $0\le i\le m-1$,

$$
\log B_r(i)=\log\binom{m-1}{i}+O\!\left(\frac{m\log r}{r}\right).
$$

In particular, if $i/m\to\alpha\in[0,1]$, then

$$
\frac{\log B_r(i)}{2^r}\longrightarrow
-\alpha\log\alpha-(1-\alpha)\log(1-\alpha),
$$

with $0\log 0=0$. The maximum over all $i$ is $2^{(1-o(1))2^r}$. All statements hold also with the restriction to **distinct binary columns**. The same lower examples work in every characteristic.

The construction uses a Hamming code to expose many large disjoint simplices in a lattice configuration occupying every parity class. At the cost of a slower convergence rate the entropy limit still holds with only $2^r\operatorname{poly}(r)$ columns.

## 1. The parity upper bound

Write $D$ for the integer matrix of degrees, with $N$ columns and $N-\operatorname{rank}D=r$. The ring is the image of the map from $S=K[X_1,\ldots,X_N]$ sending each variable to the Laurent monomial of its given degree. Write $\beta_{i,b}$ for the dimension in degree $b$ of its $i$-th Tor over $S$ with $K$.

We recall the [squarefree divisor complex formula](https://doi.org/10.1016/S0022-4049(97)00051-0) and the parity argument behind the [Peeva–Sturmfels bound](https://doi.org/10.1007/PL00004645). For $b\ne0$ with nonempty fiber $\{u\in\mathbb N^N:Du=b\}$, $\beta_{i,b}$ is the reduced Betti number in degree $i-1$ of the union of simplices on the supports of the factorizations. This follows by reading the Koszul complex in degree $b$. Two distinct maximal supports cannot have representatives in the same class modulo twice the integral kernel lattice. Their midpoint would be a factorization with the union as support. There are at most $m$ classes, so the nerve on maximal supports has at most $m$ vertices and is homotopy equivalent to the complex. Its cycles in degree $i-1$ form a subspace of those of the full simplex. The dimension there is $\binom{m-1}{i}$ by exactness of the augmented chains. Thus

$$
B_r(i)\le \binom{m-1}{i}.
$$

The empty and zero fibers satisfy the same bound in the indicated range, and there are no nonzero Betti numbers above order $m-1$.

## 2. Two layers over a binary cube

Take $d=2^a-1\le r-1$ with $a\ge3$. Index the first $d$ coordinates of $x\in\{0,1\}^{r-1}$ by the nonzero letters of $\mathbb F_2^a$. Write $\sigma(x)=\sum_u x_u u$ for the syndrome, ignoring all further coordinates. Fix a nonzero letter $t$ and set

$$
f(x)=
\begin{cases}
1 & \sigma(x)=0,\\
-1 & \sigma(x)=t,\\
0 & \text{otherwise}.
\end{cases}
$$

Take the $m$ lattice points

$$
(x,y),\qquad y=1+f(x)\ \text{or}\ 2+f(x).
$$

Call these the lower and upper layers. Points with syndrome zero or $t$ are special. We partition all ordinary points into blocks of size

$$
s=(d-1)/2.
$$

The letters other than $0,t$ are paired by $u\leftrightarrow u+t$. Split them into two sets of size $s$, putting paired letters in opposite sets. For each lower center $c$ of syndrome zero, take two blocks of lower-layer neighbors obtained by flipping one bit in the respective sets. Every ordinary lower point belongs to exactly one block, since the bit to flip to reach syndrome zero is its syndrome. For the upper layer use centers of syndrome $t$ with the same two sets of directions. The correcting bit is now the syndrome plus $t$. Thus the number of blocks is

$$
h=\frac{2m}{d+1},\qquad hs=m-h,
$$

since each syndrome is equally frequent and there are $h$ special points.

## 3. Exposing arbitrary subsets of blocks

Choose an integer $1\le l_j\le s$ in each block $j$. Our target forbidden sets are every $l_j$-subset of block $j$ and each singleton special point.

For a cube vertex $c$, let $D_i(x,c)$ be $x_i$ when $c_i=0$ and $1-x_i$ otherwise. A nonempty subset of a lower block corresponds to a set $U$ of directions at a lower center $c$. Use the integral affine form

$$
3(y-1)+2\sum_{i\in U}D_i(x,c)
+6\sum_{i\notin U}D_i(x,c)-2.
$$

It vanishes exactly at the specified lower neighbors and is positive elsewhere on the configuration. Indeed it suffices first to check lower points. At the center its value is one. Any difference outside $U$ or at least three differences within $U$ gives value at least one even if $f=-1$. With two differences in $U$ the new syndrome cannot be $t$ by the pairing rule, so $f\ge0$. A single difference in $U$ gives precisely the desired zero. The upper point at the same $x$ has value larger by three.

For upper blocks use $3(2-y)$ in place of $3(y-1)$. The same check applies since the syndrome now starts at $t$, two selected flips cannot give zero syndrome, and the height contribution on the upper layer is $-3f(x)$. To expose a lower special singleton at $c$ use $y-(1+f(c))+4\sum_iD_i(x,c)$ and for an upper one use $2+f(c)-y+4\sum_iD_i(x,c)$.

Use one form per target forbidden set. Include the basic forms $x_i,1-x_i,y,3-y$. Every basic form has a zero set containing a special point. For a labeled bit, the zero-syndrome code contains a word with that bit equal to one by taking three distinct nonzero letters summing to zero and including its label. The ignored bits are free. The two extreme heights also occur at special points.

The nonnegative integral solutions of these inequalities are exactly the listed $m$ points. The basic forms constrain $x$ to the binary cube. At every $x$, some lower form is tight at the prescribed lower point and has strictly positive coefficient of $y$, and similarly some upper form is tight at the upper point and has negative coefficient. Thus $y$ is confined to two consecutive integers.

## 4. Passing to a homogeneous toric fiber

Use each affine form as a coordinate of a factorization vector. For completeness we recall the binary realization from [Polynomial space in a single toric Betti number](ToricSyzygies.md). The basic pairs have fixed sums one or three. For each additional form add a nonnegative integral combination of basic forms canceling its linear part, and set the resulting sum equal to its constant. These equations describe the affine image exactly, since $x_i,y$ occur as coordinates. Its dimension is $r$.

Make at least three copies of each coordinate and strictly more copies than its largest multiplicity in any equation. Add further copies of basic forms to cancel the linear part of the total sum of all copies. In each equation choose distinct copies for its summands. Include also the rows obtained by replacing any one selected copy by any unused copy of the same coordinate in that equation. Subtracting rows forces all copies equal, since the complete bipartite graph between selected and unused copies is connected. Finally include the all-ones row with the constant total. This gives a binary matrix $D$ with solution space of dimension $r$. The columns are distinct because a nonzero vector in its kernel varies in at least three positions. Integral solutions have integral parameters, so the nonnegative fiber comprises exactly our $m$ points. The number of columns is at most $m2^s\operatorname{poly}(r)$ by the number of forms and their coefficients.

Let $J$ on the ground set of these $m$ points be the complex avoiding all target forbidden sets. The nerve of all the support simplices consists of the subsets whose complement contains a coordinate zero set. By construction these are precisely the subsets whose complement contains a target forbidden set. Thus the nerve is the combinatorial Alexander dual of $J$. This description allows special points to be absent as vertices of $J$.

## 5. The product formula and the entropy limit

The complex $J$ is the join over blocks of the complexes of subsets of size at most $l_j-1$ on $s$ vertices. Each factor is a simplex skeleton with reduced cohomology concentrated in degree $l_j-2$, of dimension $\binom{s-1}{l_j-1}$ by exactness of the augmented simplex chains. For $l_j=1$ use the complex consisting only of the empty face with reduced cohomology in degree $-1$. Put $R=\sum_j(l_j-1)$. The join has reduced cohomology in degree $R-1$. By [combinatorial Alexander duality](https://arxiv.org/abs/0710.1172) this gives

$$
\beta_{m-1-R,b}=\prod_{j=1}^h \binom{s-1}{l_j-1}.
$$

In particular taking all $l_j=1$ gives a nonzero Betti number of order $m-1$. Thus $B_r(i)\ge1$ at every order from zero to $m-1$ because a minimal free resolution has no gaps. Explicitly, if the free module at an intermediate order were zero, exactness and minimality would force the next free module to equal its product with the homogeneous maximal ideal, hence to vanish as well.

Put $M=h(s-1)=m-2h$. Whenever $R=m-1-i$ lies in $[0,M]$, sum the displayed products over choices with this $R$. The sum is $\binom{M}{R}$ by the binomial theorem, and there are at most $s^h$ choices. Hence

$$
\log B_r(i)\ge \log\binom{M}{R}-h\log s.
$$

For $0\le R\le M$ the ratio $\binom{m-1}{R}/\binom{M}{R}$ is increasing in $R$ and is at most $\binom{m-1}{2h-1}$. For $M<R\le m-1$, $\binom{m-1}{R}$ itself is at most $\binom{m-1}{2h-1}$ once $d$ is large. The log of this bound is $O(h\log d)$. Taking the largest $d=2^a-1\le r-1$ proves the uniform estimate. The entropy limit follows by the standard binomial asymptotics. Choosing instead $d=\Theta(\log r)$ of the required form gives the same limit with at most $m\operatorname{poly}(r)$ columns.
