# Sharp finite rank for two simultaneous errors

Chapter 8 of [Arithmetic Tensor Geometry Done Right](https://perelmanai.github.io/atg/book.pdf) gives a determinant obstruction for dyadic errors and a geometric progression attaining the rank-one case. Here a product of elementary matrices attains the rounded determinant bound in the prescribed dimension, including when the precision ratio does not divide the dimension evenly. The construction works in every integer base. This is a direct mathematical proof. No formal verification or claim of priority is intended.

## Theorem

Fix integers $m \ge 2$, $n \ge 1$, $q \ge 1$ and $b \ge 0$. Consider decompositions

$$
I_n=Z+G+L,\qquad m^b Z\in M_n(\mathbb Z),\qquad G\in m^q M_n(\mathbb Z).
$$

Write $R=\lceil nq/(b+q)\rceil$, $k=n-R$, $d=\min(R,k)$ and $t=d m^{-\lfloor q/R\rfloor}$. Use the Euclidean operator norm.

* Every decomposition with $\|L\|<2^{1/n}-1$ has $\operatorname{rank}_{\mathbb Q} Z\ge R$.
* There exists a decomposition of rank exactly $R$ with $L$ strictly upper triangular and $\|L\|\le \sum_{h=1}^k t^h$.

Consequently, at any fixed tolerance $0<\epsilon<2^{1/n}-1$, the minimum rank under $\|L\|\le\epsilon$ equals $R$ whenever $n m^{-\lfloor q/n\rfloor}\le\epsilon/(1+\epsilon)$. This precision condition works simultaneously for every denominator budget $b$. In the construction the maximum absolute entry of $L$ is also at most the stated norm bound, and its Frobenius norm is at most $\sqrt n$ times that bound.

## Proof

Set $B=I_n-L$. In the first assertion, $B$ is invertible since $\|L\|<1$, and $|\det B|\le (1+\|L\|)^n<2$. If $Z$ has rank $r$, expansion of $\det(Z+G)$ by multilinearity in the rows leaves at most $r$ rows from $Z$ in each nonzero term. Thus $\det B$ belongs to $m^{qn-(q+b)r}\mathbb Z$. For $r<R$ the exponent is positive, contradicting $0<|\det B|<2$.

For the construction assume $k>0$, since otherwise $Z=I_n$ suffices. Give index $j$ the integer weight $w_j=\lfloor jq/R\rfloor$. Two facts govern the two errors.

$$
w_{j+R}-w_j=q,\qquad w_{j+k}-w_j\le\lceil kq/R\rceil\le b.
$$

The last inequality follows from $Rb\ge kq$. Let $E_{a,c}$ denote the matrix unit. Define

$$
U_j=I_n+m^{w_j-w_{j+1}} E_{j,j+1},\qquad
C_i=U_i U_{i+1}\cdots U_{i+k-1},\qquad
B=C_R C_{R-1}\cdots C_1.
$$

In the product expansion a nonidentity step moves one index to the right. A path from $j$ to $j+h$ contributes exactly $m^{w_j-w_{j+h}}$. If its first step occurs in $C_i$, then $i\le j$ and no subsequent block can take it beyond $i+k$. Thus $h\le k$ and $A=m^b B$ is integral. For $h=k$ the only possible path starts in $C_j$ and takes all its steps there, since every later block ends strictly earlier. Hence

$$
B_{j,j+k}=m^{w_j-w_{j+k}}\quad(1\le j\le R).
$$

The inverse of each block is upper bidiagonal. Indeed the inverse factors occur in descending order, so all cross terms vanish. Thus $B^{-1}$ has upper bandwidth at most $R$, and its entries at distance $h$ are integer multiples of $m^{w_j-w_{j+h}}$. It follows that $m^q B^{-1}=m^{q+b}A^{-1}$ is integral.

The submatrix of $B$ on rows $1,\ldots,R$ and columns $k+1,\ldots,n$ is lower triangular. Its determinant is $m^{-kq}$ because

$$
\sum_{j=1}^R(w_{j+k}-w_j)=\sum_{j=1}^k(w_{j+R}-w_j)=kq.
$$

Take a Smith decomposition $A=P\operatorname{diag}(s_1,\ldots,s_n)Q$ with integral unimodular $P,Q$ and positive invariant factors in divisibility order. Each $s_j$ divides $m^{q+b}$ by integrality of the scaled inverse. The product of the first $R$ factors divides the displayed minor after scaling, namely $m^{bR-kq}$, by the minor expansion of the Smith decomposition. But $\prod s_j=m^{bn}$ by unitriangularity of $B$. Therefore the last $k$ factors have product at least $m^{k(q+b)}$, forcing every one to equal $m^{q+b}$. This argument also covers composite $m$.

Replace the last $k$ diagonal entries by zeros to obtain $A_0$ in the original bases. Then $Z=m^{-b}A_0$, $G=m^{-b}(A-A_0)$ and $L=I_n-B$ have the required arithmetic properties and rank.

Finally each step $j\to j+1$ occurs in at most $d$ blocks and has weight at most $m^{-\lfloor q/R\rfloor}$. At distance $h$ there are at most $d^h$ choices of step occurrences. The corresponding superdiagonal therefore has entries bounded by $t^h$ and, as a weighted shift, operator norm at most $t^h$. Summing proves the bound. The uniform precision assertion follows from $t\le n m^{-\lfloor q/n\rfloor}$ and the geometric series.

## Example

Take $n=5$, $m=2$, $q=21$ and $b=32$. Then $R=2$ and $k=3$. The norm bound is $\sum_{h=1}^3(1/512)^h<1/500$. At tolerance $1/500$ the exact minimum rank is therefore 2. A direct sum of two rank-one progressions of step $2^{21}$ covers at most four coordinates under this denominator budget, since a progression of length three would need 42 denominator bits.