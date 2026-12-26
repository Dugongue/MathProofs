# Large sets of dilations with small exceptional sections under every translation

Fix a countable family of sequences $a=(a_i)$ of distinct real numbers. No spacing hypothesis is imposed. Given compact $E\subset[0,1]$, write $D_a(E)$ for the set of real slopes $s$ for which $x+s a_i\in E$ for every $i$ and some $x$. This includes zero when $E$ is nonempty.

**Theorem.** Let $h$ be any Hausdorff gauge, however slowly it tends to zero. There is a null $F_\sigma$ set $P\subset\mathbb R$ with both properties below.

1. For every sequence of bi-Lipschitz homeomorphisms $f_j$ of the line and every nonempty open interval $I$,
$$
 \dim_H\left(I\cap\bigcap_j f_j^{-1}(P)\right)=1.
$$
In particular $P$ contains a translate of every countable subset of the line, with a full-dimensional set of choices of the translation in every interval.
2. For each $\eta>0$ one compact $E\subset[0,1]$ of length greater than $1-\eta$ satisfies, for every $a$ in the family,
$$
 P\cap D_a(E)=\varnothing,\qquad
 \mathcal H^h\big(P\cap (D_a(E)-u)\big)=0\quad\text{for every real }u.
$$

The second assertion holds in the following stronger form. Fix a positive integer $K$ and an arbitrary array of real numbers $z_{ij}$ with $i\ge1$ and $1\le j\le K$. Except for an $\mathcal H^h$-null subset of $P$, every $t\in P$ satisfies
$$
 \forall b_1,\ldots,b_K\in\mathbb R\quad
 \exists\text{ infinitely many }i\quad
 t a_i+z_{ij}+b_j\notin E\quad(1\le j\le K).
 \tag{1}
$$
The null subset can depend on the array. For the zero array there are no exceptions. Taking $z_{i1}=u a_i$ gives the displayed section bound. In particular no translate of $P$ can carry a set of exceptional slopes of positive $h$-measure. This leaves open whether $D_a(E)$ can always be reduced to $\{0\}$.

Compare [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734) on exceptional parameters and the finite configurations in *Arbitrarily slow growth of translated exceptional menus*. We give a direct proof. The distinction here is the control on a continuum of parameters in every translate, together with the size of simultaneous intersections under changes of variable. For instance one may use a gauge tending to zero more slowly than every positive power, making the exceptional intersections zero dimensional even though $P-P=\mathbb R$.

## Finite words

Use the circle $\mathbb R/\mathbb Z$ with distance to zero denoted by $\|\cdot\|$. Fix integers $q\ge 32$ and $K\ge1$. Let
$$
 L=\lceil 4q^K K\log q\rceil .
$$
For any finite number $M$ of labels, for all sufficiently large $n$, there are $M$ arrays $c_{rij}$ of shape $n\times K$ over the circle grid of mesh $1/q$, indexed by labels $r$, with the following properties.

* Every grid vector of length $K$ occurs as a row of each array.
* For any grid array $v_{ij}$, at most $L$ labels admit grid shifts $w_j$ for which **no** row has
$$
 c_{rij}+v_{ij}+w_j=0\qquad(1\le j\le K).
$$

Indeed take all entries independent and uniform. The probability of a missing vector is at most $M q^K e^{-n/q^K}$. The probability of $L$ offending labels is at most
$$
 M^L q^{nK+LK} e^{-nL/q^K}
$$
by choosing the labels, common array and separate shifts for each label. Both bounds tend to zero.

## The restrictions on slopes

We can assume there is a nonempty family of bounded sequences, adjoining a dummy bounded sequence if needed. For an unbounded sequence pass to a subsequence with $|a_i|\to\infty$. For fixed offsets there can be at most $K$ slopes failing (1), even in the entire line. Indeed for $K+1$ such slopes fix witnessing translations. For each sufficiently large index two slopes use the same column to land in $E$, impossible since all pairwise differences times $a_i$ diverge in absolute value. With zero offsets only zero can fail.

At stages $m=1,2,\ldots$ schedule every triple $(a,K,l)$ infinitely often, where $a$ is a bounded sequence in the family and $K,l$ are positive integers. Arrange $K,l\le m$. Put $q=2^{m+6}$ and take $L$ as above. Partition $[-m,m]$ into finitely many equal closed intervals of length $\delta_m<1/m$, overlapping only at endpoints, so that $L h(\delta_m)<2^{-m}$. Use the intervals as labels in the finite construction.

Select $n$ fresh indices $i_s$ of $a$ beyond $m$ and a limit point $a_*$ such that the nonzero distances $|a_{i_s}-a_*|$ increase with successive ratios at least $(100q)^{K+1}$. This is possible by selecting in reverse order. Set
$$
 B=100q,\qquad \lambda_j=\lambda B^{j-1},\qquad
 u_{sj}=\lambda_j(a_{i_s}-a_*).
$$
The common factor $\lambda\ge1$ will be chosen arbitrarily large. Write $U,V$ for the least and greatest absolute values of the $u_{sj}$. Consecutive absolute values have ratio at least $B$. Define $R_m$ as the union over labels $r$ of the closed sets of $t$ in the corresponding interval satisfying
$$
 \|u_{sj}t-c_{rsj}\|\le 1/q\qquad\text{for every }s,j.
 \tag{2}
$$
Take $U\delta_m>100$. The length of $R_m$ is at most $8m/q$, by using only the first constraint and counting periods on each interval.

Every interval of length $8/U$ in $[-m,m]$ contains a closed interval of length $1/(qV)$ in $R_m$. First take a subinterval of length $4/U$ inside one label. For each frequency $u$ in increasing absolute value retain an interval of length $1/(q|u|)$ centered at a solution of the exact grid equation. The available length is always at least two periods, so this works.

Define
$$
 P=\bigcup_{l,N\ge1}\ \bigcap_{\substack{m\ge N\\\text{stage with index }l}} R_m .
$$
This is null and $F_\sigma$. Zero belongs to no $R_m$, by the occurrence of every grid vector.

For $E$ remove from $[0,1]$ the open tests $\|\lambda_j y\|<4/q$ at every sufficiently late stage and every $j$. Their cost per stage is at most $16K/q$, summable. Choose the starting stage to obtain the claimed length.

At a stage with a fixed triple, round $\lambda_j z_{i_s j}$ to the nearest grid point $v_{sj}$. Round $\lambda_j(b_j+t a_*)$ likewise to $w_j$. If $t\in R_m$ and a row of the shifted grid array is zero, (2) puts all $K$ entries of that row inside the respective periodic tests, hence outside $E$. Consequently apart from at most $L$ entire label intervals, every $t\in R_m$ has a missed row for every choice of translations. With zero offsets this holds for every label. The exceptional intervals at the stages of this triple have summable total $h$-cost and diameters tending to zero, so their limsup has zero $\mathcal H^h$ measure. Taking the countable union over $l$ proves (1), since all row indices exceed $m$.

## Simultaneous intersections

Here are the choices of the free factors ensuring the dimension assertion. Write
$$
 d_m=8m/U,\qquad e_m=1/(mqV),\qquad C_m=d_m/e_m.
$$
The ratio $C_m$ is known before fixing the common factor. Starting with $e_0=1$, choose $\lambda$ so large that
$$
 d_m< e_{m-1}/100,\qquad
 \log(1/d_m)>m\left(1+\sum_{k=1}^m\log(4 C_k)\right).
 \tag{3}
$$
These choices precede all the maps.

Start with a closed interval $J\subset I$ of positive length at most one. Assign to each $f_j$ a distinct integer $l$ so large that its bi-Lipschitz constant is at most $l$ and $f_j(J)\subset[-l,l]$. Use the identity for unused indices, starting the construction late enough that $J\subset[-m,m]$. At each stage impose the inverse image of $R_m$ under the map assigned to that stage's $l$. Every interval in $J$ of length $d_m$ contains an interval in this inverse image of length $e_m$, by the interval property and the two Lipschitz bounds.

Begin at $m_0$ with $100d_{m_0}<|J|$. In each parent of length $b$ keep $\lfloor b/(2d_m)\rfloor$ children of length $e_m$, one in the first half of each successive block of length $2d_m$. Siblings are separated by at least $d_m$. Split mass equally at every step. The resulting probability on the nested intersection gives each stage $m$ interval mass at most
$$
 |J|^{-1} e_m \prod_{k=m_0}^m (4C_k)
$$
by multiplying the bounds $4d_k/b$. For every $0<s<1$ this is at most a constant times $e_m^s$ by (3).

For a test interval of length $r$ between $e_m$ and the parent length $b$, it meets at most one parent because of the preceding gaps. If $r<d_m$ it meets at most one child. Otherwise it meets at most $2r/d_m$ children and receives mass at most $8r/b$ times the parent mass. Either bound is $O_s(r^s)$ with the initial interval fixed. This gives Hausdorff dimension one by the mass distribution principle. Each map was assigned an index used infinitely often, so the intersection is contained in all $f_j^{-1}(P)$ as claimed.
