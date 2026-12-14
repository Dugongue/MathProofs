# Entrywise absolute error at an input rank

**Theorem.** Given a rational matrix $A$, an input rank $k$ and a rational threshold $\epsilon>0$, the following problem is $\exists\mathbb R$-complete under deterministic polynomial many-one reductions:
$$
 \exists B\text{ real},\quad \operatorname{rank}B\le k,\qquad
 \sum_{ij}|A_{ij}-B_{ij}|<\epsilon.
$$
This is the $p=1$ case of [Schaefer, Cardinal and Miltzow, A-Open8](https://arxiv.org/pdf/2407.18006#page=85). Their survey records earlier NP-hardness already at rank one. Here the rank varies. Membership follows by quantifying the two matrix factors and entrywise upper bounds on both signs of the errors. We prove hardness using three transformations. The strict inequality is important.

## 1. A strict objective with penalties

By [the quartic construction in §5](Proof.md), it is $\exists\mathbb R$-hard to decide whether a given homogeneous quartic $p$ takes a positive value. By homogeneity it suffices to use the box $[-1,1]^n$. Write
$$
 p(w)=\sum_{i,j,k,l} a_{ijkl} w_i w_j w_k w_l
$$
and, with $T=n+2n^2$, rescale by a positive rational so $\sum |a_{ijkl}|\le 1/[32(T+1)]$. Take two copies $x,y$ of a list of $n+n^2$ real scalars in $[-1,1]$. Each list has singles and ordered pairs as disjoint indices. Adjoin a fixed coordinate $1$ at index zero to each, writing the resulting vectors as $X,Y$. Consider the following bilinear forms $g_t=X^tG_tY$.

* $g_0=\sum a_{ijkl} x_{ij}y_{kl}$.
* Include $x_i-y_i$ for every single, and $x_{ij}-x_i y_j$, $y_{ij}-x_i y_j$ for every pair, as $g_t$ for $1\le t\le T$. Use the constant coordinates as needed.

Write $E=\sum_{t>0}|g_t|$. Then
$$
 |g_0-p(x_{\rm singles})|\le E/[8(T+1)].
$$
Indeed each pair value differs from the corresponding product of the singles of $x$ by at most $2E$ by direct subtraction. A product of two such pair values differs by at most $4E$ since all values have magnitude at most one. Conversely a positive input gives $x,y$ with all pairs truthful and $E=0$. In each $G_t$ for $t>0$ the sum of absolute coefficients is two.

## 2. Realizing the objective in one product with box constraints

Consider an auxiliary optimization with matrices $U,V$. Each entry is either pinned at a rational in $[-1,1]$ or free in that interval. We specify a **fully observed** target $C$ for their product. We claim that
$$
 \|UV-C\|_{1,\mathrm{entry}}<1
 \quad\Longleftrightarrow\quad
 p\text{ takes a positive value}
$$
where the left side asks for some allowed factors.

Use inner coordinates consisting of one shared block indexed by $X$, and one private block for each $t=0,\ldots,T$. The latter has a position for each coordinate of $Y$ and one more position for each nonconstant coordinate of $Y$. List the following rows and columns. Unmentioned entries are pinned zero. Every free entry is a separate variable unless pinned. Equality across occurrences will incur a measured error.

* Row $R$ has $X^t$ on the shared block, with index zero pinned one.
* Column $B_t$ has a free vector $b_t$ on the shared block. In its own private block put $Y_t$ with constant coordinate one and the others free. Put ones at all the extra positions there.
* One fixed row $H_i$ per shared index has the unit row at $i$ on the shared block and row $-G_t[i,-]$ on the $Y$ positions of every private block $t$. Thus $H_i B_t=b_{ti}-(G_tY_t)_i$.
* For each nonconstant index $j$ of $Y$ make row $D_j$ with one on position $j$ of every $Y$ block, and a free value $-r_{jt}$ on the corresponding extra position of each private block. Thus $D_j B_t=y_{tj}-r_{jt}$.
* For $t>0$ and each such $j$ make a fixed column with $1,-1$ on the extra positions for $j$ in blocks $0,t$. This tests $r_{jt}-r_{j0}$ against row $D_j$, and is orthogonal to all the other rows.

Use $C_{R,B_0}=1$ and all other target entries zero. In a truthful assignment take every $Y_t=Y$, all $r_{jt}=y_j$, and $b_t=G_tY$. Every entry of $b_t$ lies in the box. Indeed for the forms listed above the rows are distinct for $x_i-y_i$ and $x_{ij}-x_i y_j$. For $y_{ij}-x_i y_j$ they are the constant row and single row $i$, also distinct. The reward form uses total absolute coefficient sum at most $1/32$. Thus a truthful positive assignment has cost $1-p<1$.

For the reverse implication take $Y=Y_0$ and define
$$
 h_t=\|b_t-G_tY_t\|_1,\quad
 d_t=\sum_j |y_{tj}-r_{jt}|,\quad
 f_t=\sum_j |r_{jt}-r_{j0}|\quad(t>0).
$$
Here $h_t,d_t$ are also defined at zero. Let $A_*$ be the sum of all errors outside the reward entry $(R,B_0)$. If total cost is less than one then
$$
 g_0(X,Y)\ge X^tb_0-h_0>A_*-h_0 .
$$
For each $t>0$ we have
$$
 |g_t(X,Y)|\le |X^tb_t|+h_t+2(d_t+f_t+d_0).
$$
The shared error $d_0$ occurs $T$ times on summing. Hence $E\le 2(T+1)(A_*-h_0)$. By the choice of scaling, $|g_0-p(x_{\rm singles})|\le E/[8(T+1)]$. This forces strict positivity.

## 3. Removing all pins and interval constraints

Here is a general reduction for the boxed product above with $a$ rows, $b$ columns and inner size $k$, all positive. Use $s=1+a+b+k$, $K=10^6s^{10}$, and $J=\binom{I_k}{I_k}$ in the sense of vertical stacking. Make the target
$$
 A=\begin{pmatrix}K^2JJ^t & K V_*\\ K U_* & C\end{pmatrix}.
$$
The two occurrences in $U_*$ of a pinned entry are both its assigned value, and the two occurrences of a free entry are $-1,1$ in that order. Use the same rule for $V_*$ with two stacked copies. With $f$ free entries in the original two factors set $\epsilon=2K f+1$.

Given allowed $U,V$, take the rank-at-most-$k$ product of the vertical stack of $KJ,U$ with the horizontal concatenation of $KJ^t,V$. Its total error is exactly $2K f+\|UV-C\|_{1,\mathrm{entry}}$. We prove that any rank-at-most-$k$ fit beating $\epsilon$ returns a boxed fit of cost less than one. This step requires an exact estimate, as there need not be any polynomial separation from the threshold.

Write the approximating matrix as
$$
 B=\begin{pmatrix}P & K W\\ K Z & B_{22}\end{pmatrix},\qquad
 e=\|P-K^2JJ^t\|_{1,\mathrm{entry}} .
$$
In the rest of the proof $\|\cdot\|_1$ denotes the **entrywise** sum, also for rectangular blocks. It is submultiplicative. The total error is less than $2Kf+1\le 3Ks^2$, giving $e<3Ks^2$ and $\|W\|_1,\|Z\|_1\le 5s^2$ by comparison to the side targets. Write $Z=[Z_1,Z_2]$ and $W=[W_1;W_2]$ in block notation. Put $D=P_{11}/K^2$ for the first $k$-square pivot divided by $K^2$. Since $\|D-I\|_1\le e/K^2<1/2$, it is invertible with
$$
 \|D^{-1}-I\|_1\le 2e/K^2,\qquad \|D^{-1}\|_1\le 2s
$$
by the geometric series. All other entries of $B$ are forced by its pivot rows and columns since the rank is at most $k$. In particular
$$
 Z_2=Z_1D^{-1}P_{12}/K^2,\qquad
 W_2=(P_{21}/K^2)D^{-1}W_1,\qquad
 B_{22}=Z_1D^{-1}W_1.
$$
Subtracting the first copies and using the pivot error gives
$$
 \|Z_2-Z_1\|_1+\|W_2-W_1\|_1\le 40s^3 e/K^2 .
$$
Indeed $\|P_{12}/K^2-D\|_1,\|P_{21}/K^2-D\|_1\le 2e/K^2$.

Project $Z_1,W_1$ entrywise onto the allowed intervals or singleton pins, obtaining $U,V$ with total change $r$. For each entry $v$ and target endpoints $l\le h$, the sum of the two distances is $h-l+2\operatorname{dist}(v,[l,h])$. Thus the error of the two side blocks is at least
$$
 2K f+2Kr-40s^3 e/K.
$$
Finally
$$
 \|B_{22}-UV\|_1\le 50s^4 e/K^2+5s^2 r
$$
by inserting $Z_1W_1$ and using $\|U\|_1\le s^2$. Adding the pivot, sides and last block shows the overall error is at least
$$
 2Kf+\|UV-C\|_1
 +(1-40s^3/K-50s^4/K^2)e+(2K-5s^2)r .
$$
Both coefficients are positive. This proves the reverse implication. The output dimensions and bit lengths are polynomial. All thresholds are rational and strict. No assertion for fixed $k$ or other positive exponents is needed. $\square$

## 4. Scope of the decision reduction

This answers the mathematical decision formulation of [Entrywise L1 low-rank approximation, Q015](https://codingthrust.github.io/problem-reductions/open-questions/entrywise-l1-low-rank-approximation.html). The current [formal problem specification](https://github.com/reduction-zoo/entrywise-l1-low-rank-approximation/blob/main/campaigns/entrywise-l1-low-rank-approximation/formal/README.md) explicitly supersedes the earlier witness-recovery task. On legal inputs parse the existential formula, apply the standard reduction to homogeneous quadrics cited in the companion proof, then its sign construction and §§1–3 above. All constructed expressions after conversion to quadrics have bounded degree and polynomially many variables, monomials and bits per coefficient. In particular the tiny quantities used in the proof of positivity are never written as constants in the reduction. Serializing the resulting matrix and threshold with explicit binary lengths takes polynomial time. The factors are quantified over the reals. A rational fit also exists on YES instances by continuity of the strict inequality in the factors, without any polynomial bound claimed on its bit length. This proof supplies neither a formal Lean term nor a search-to-search reduction producing short algebraic witnesses.
