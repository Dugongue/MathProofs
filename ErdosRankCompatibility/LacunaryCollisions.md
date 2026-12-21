# Simultaneous separation at lacunary logarithmic depths

Let $k_1\ge1$, $k_{i+1}\ge q k_i$ with **any** fixed $q>1$. Put $a_i=2^{-k_i}$ and $Y_i=x+a_i t$. The $k_i$ may be real, without arithmetic assumptions. Set $\gamma=1-1/q$ and $\eta=\gamma/8$.

**Theorem.** For nonnegative measurable functions $f_n$ indexed by a countable set of real labels and any $r>0$,
$$
 \int_{\mathbb R}\int_{-r}^r\sum_{i<j}
 \sum_{|(m-n)-(k_j-k_i)|\le\eta k_i}
 f_n(Y_i) f_m(Y_j)\,\frac{dt}{2r}\,dx
 \le C_q\left\|\sum_n f_n\right\|_2^2 .                   \tag{1}
$$
In particular the left side with $f_n=(\mathcal M1_{H_n})^2$ for disjoint measurable $H_n$ is at most $C_q|\bigcup_n H_n|$ by Section 3 of [Summable collisions](DepthSeparation.md). The fourth moment theorem of [One dominant row per scale](Oscillation.md) extends to these exponents with tolerance $\eta k_i/2$.

The key is to use the Fourier transform of a finite Riesz product smoothed by a tent in the difference variable. Removing one factor can be paid for by increasing the width of the tent. This yields positive semidefinite kernels increasing pointwise with a fixed jump at the desired differences.

## Summation

Truncate the rows and labels. As in Section 2 of [Summable collisions](DepthSeparation.md), after the change of variables $(x,t)\mapsto(Y_i,Y_j)$ the pair integral is at most
$$
 C_q\sum_{\rm grids}\int(E_i f_n)(E_i f_m).
$$
Indeed $a_j/a_i\le2^{-(q-1)}$ and $E_i$ averages over cells of dyadic length in $[8r a_i,16r a_i)$ on one of three translated grids. These partitions refine as $i$ increases.

Split the pairs into boundedly many families depending on $q$. Within one family order the distinct first rows increasingly. At each step we need kernels before and after the step, consecutive kernels agreeing between steps. Each kernel $F$ must take values in $[0,1]$ with $(F(m-n))_{m,n}$ positive semidefinite. The pointwise increase at the step must be nonnegative everywhere and at least $c_q>0$ on the indicated label differences for that first row.

For fixed $i,s=m-n$ at most one $j$ qualifies, by the gap between successive $k_j$. The pair sum is therefore bounded by the sum of integrated quadratic forms of kernel increments at their respective partitions, times a constant. This telescopes to at most a constant times $\|\sum f_n\|_2^2$, since refining the partition only increases the integrated form for each fixed intermediate kernel.

## Splitting into families

Choose an even integer $L$ with $q^{L/2}>100/\gamma$. Fix the ordered residues of $i,j$ modulo $L$. When the residues differ, pair each occurrence of the first residue with the nearest occurrence in index distance of the second, resolving ties in a fixed direction. Use the bi-infinite integer index set for this matching and then intersect blocks with the finite list. When the residues agree take singleton blocks. Each block contains at most one possible first row. The gap in indices between blocks is at least $L/2$.

Pairs within one block are handled separately. For such a pair let $D=k_j-k_i$. Use as after kernel $T_{4D}(s)=(1-|s|/(4D))_+$ and as before kernel the previous after kernel, starting from zero. These tents are positive semidefinite by the autocorrelation of an interval. Consecutive $D$ increase by a factor exceeding $100$, since $\gamma k_j\le D\le k_j$. On the required interval $|s-D|\le D/8$, the increase is at least $1/2$.

## Kernels for different blocks

Order the nonempty blocks $1,\ldots,B$ by index. Write $M_b$ for the largest exponent in block $b$. Choose $M_0>0$ so small that the least exponent of the first block exceeds $100M_0/\gamma$. At block $b$ allow a digit equal to zero or either sign of any exponent in that block. The weight of zero is one and that of each nonzero choice is $\lambda=1/4$. Set
$$
 F_b(s)=\sum_{\text{digits }u_c,\ c>b}
       \left(\prod_{c>b}w(u_c)\right)
       T_{4M_b}\left(s-\sum_{c>b}u_c\right)
       \qquad(0\le b\le B).
$$
These are positive semidefinite. Indeed the Fourier representation of the tent has nonnegative density. The shifts multiply it by the product over $c>b$ of
$$
 1+2\lambda\sum_{l\in c}\cos(2\pi k_l\xi)\ge0.
$$

The tents in $F_b$ have disjoint interiors. At the largest differing digit $c$ two choices differ by at least $\gamma\min_{l\in c} k_l>100M_{c-1}$. The earlier differences contribute at most $2\sum_{h=1}^{c-1}M_h\le3M_{c-1}$. This proves separation and the bound one.

We have $F_{b-1}\le F_b$. For a point of positive old value keep the unique contributing digits after block $b$. If its block $b$ digit was zero, the wider tent dominates the old one. Otherwise its distance from the retained center is at most $M_b+4M_{b-1}\le1.04M_b$, so the new tent there is larger than $1/2$, while the old relative contribution was at most $\lambda$.

For $i$ in block $b$ and $j$ in a later block, at an indicated $s$ use the digit $+k_j$ alone in $F_b$. Its contribution is at least
$$
           \lambda(1-(1+\eta)/4)>\lambda/2.
$$
Any nonzero old contribution must have the same retained center, by domination and disjointness. Its digit in block $b$ cannot be zero, since $|s-k_j|\ge(1-\eta) k_i>4M_{b-1}$. Hence it is at most $\lambda^2$. This gives the uniform jump. Blocks with no first row can be skipped by adding their nonnegative increments to the next step. The summation rule and monotone convergence prove (1).

## Moving averages

In the notation of [One dominant row per scale](Oscillation.md), choose mesh $h=1/N\le\eta/2$ with $N$ the least possible positive integer. Give row $i$ at depth $d$ the label $n=d+h\lfloor k_i/h\rfloor$, and put $f_n=(B_{\lfloor n\rfloor}+B_{\lfloor n\rfloor+1})^2$ at all mesh points. Then $c_{i,d}^2\le f_n(Y_i)$, and the error in the signed difference of two labels is at most $h$. The extra factor $N^2$ in the squared norm is absorbed into $C_q$. This proves the stated extension. The estimates control close encounters, without settling avoidance of isolated encounters.
