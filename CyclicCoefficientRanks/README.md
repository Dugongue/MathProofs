# A cyclic commutator bound for matrix polynomial completions

Let $F(z)$ be an $r$ by $r$ polynomial matrix over any field $k$, or a formal power series matrix with rank $q$ over $k((z))$. Let $F_i$ be its coefficient at $z^i$, taking negative-index coefficients to be zero. Suppose for $m\ge0$ and $s\ge1$ that
$$
F_m=I_r,\qquad F_{m+j}=0\quad(0<|j|<s).
$$
The coefficients outside this interval are arbitrary. Write $m=as+t$ with $0\le t<s$.

**Theorem 1.** In every characteristic,
$$
sr\le q\bigl(m+s-\min\{t,s-t\}\bigr). \tag{1}
$$
In particular, if $2t\le s$, the minimum possible rank is exactly
$$
\left\lceil\frac{r}{a+1}\right\rceil. \tag{2}
$$
The same sharp answer holds for matrices of homogeneous binary forms of degree $2m$ with the indicated central coefficient constraints, taking $z=x/y$ and dehomogenizing at $y=1$.

A dimension count on the first $m+s$ coefficients gives only $sr\le q(m+s)$. The improvement comes from simultaneous shifts of the two factors and an extra rank requirement at the ends of the coefficient interval. We also give exact inner ranks for families of matrices over truncated polynomial rings.

## 1. Two shifted factors

There is a factorization $F=UV$ over $k[[z]]$ with $q$ inner coordinates. Indeed the module spanned by the columns is free of rank $q$ over this discrete valuation ring. Write $U_i,V_i$ for the two coefficient lists, zero at negative indices.

Let $n=m+s$. Form block matrices $A$ of size $sr$ by $nq$ and $B$ of size $nq$ by $sr$, indexed by $0\le i<s$ and $0\le j<n$, by
$$
A_{i,j}=V_{m+i-j}^{\mathsf T},\qquad
B_{j,i}=U_{j-i}^{\mathsf T}.
$$
Here the superscript denotes ordinary transpose. The $(i,l)$ block of $AB$ is $F_{m+i-l}^T$ by convolution. All indices contributing to this coefficient occur since $j$ ranges from zero to $m+s-1$. Thus $AB=I_{sr}$.

For the argument below use $Y=(BA)^T$. Its blocks are
$$
Y_{j,k}=\sum_{i=0}^{s-1} V_{m+i-j} U_{k-i}.
$$
It is an idempotent of rank $sr$. Consequently $Z=I_{nq}-Y$ has rank $\delta=nq-sr$. We will prove
$$
\delta\ge q\min\{t,s-t\}.
$$


## 2. Grouping by residues

For an $n$ by $n$ block matrix $X$ with $q$ by $q$ blocks, introduce an indeterminate $w$ and define the $s$ by $s$ block matrix
$$
\mathcal C(X)_{\alpha,\beta}
=\sum_{\substack{0\le j,k<n\\ j\equiv\alpha,\ k\equiv\beta\pmod s}}
w^{j-k}X_{j,k}.
$$
It is obtained by left and right matrix multiplication over $k(w)$, weighting block rows by $w^j$ and columns by $w^{-k}$ before collecting residues. Its rank is therefore at most $\operatorname{rank}X$.

Let $\Pi$ shift the residue indices cyclically, acting trivially on the $q$ internal coordinates. All coefficients of nonnegative powers of $w$ in $\mathcal C(Y)$ are invariant under conjugation by $\Pi$. To check this fix $d=j-k\ge0$. The nonzero summands have $k\ge i$ and $j\le m+i$, hence they are exactly the possible contributions
$$
V_{m-d-l}U_l,\qquad
k=l+i,\quad j=l+d+i,\quad
0\le l\le m-d,\quad 0\le i<s .
$$
For each fixed $l$ the indices $i$ give a complete cycle of residue pairs with the same summand. When $d>m$ there are none. Negative differences need no such invariance.

Meanwhile $\mathcal C(I_{nq})$ is constant and block diagonal. Since $n=(a+1)s+t$, it has diagonal blocks $(a+2)I_q$ on the first $t$ residues and $(a+1)I_q$ elsewhere. Write this diagonal matrix as $D$. The difference
$$
\mathcal C(Z)-\Pi^t\mathcal C(Z)\Pi^{-t}
$$
has rank at most $2\delta$. It contains no positive powers of $w$, and at $w^{-1}=0$ its value is $D-\Pi^t D\Pi^{-t}$. The latter has rank $2q\min\{t,s-t\}$ since the first $t$ residues and their translate by $t$ have symmetric difference of size $2\min\{t,s-t\}$. Every nonzero difference of the diagonal counts is $1$ or $-1$, including after reduction in positive characteristic. Specialization at zero cannot increase rank by the minor criterion. This proves (1).

## 3. Sharpness when $2t\le s$

In this range (1) gives $r\le q(a+1)$. Partition the $r$ coordinates into groups of at most $a+1$. Within a group of size $b$ use the rank-one matrix
$$
F_{ij}(z)=z^{m+s(i-j)}\qquad(0\le i,j<b).
$$
The exponents lie between zero and $2m$ because $s(b-1)\le m$. The diagonal has coefficient one at $m$, while the other entries avoid the prescribed interval. The block diagonal sum attains (2). Homogenizing each entry to degree $2m$ preserves fraction-field rank. The lower bound already holds for all power series, proving the homogeneous statement as well. $\square$

## 4. A family of exact free ranks

Let $h\ge2s+3$ and work over $R=k[x,y]/(x,y)^h$. Define
$$
H_s=
\begin{pmatrix}
x^{2s+1}&y^{2s+1}&x^{s+1}y^{s+1}\\
0&x^{h-1}&0\\
-y^{h-1}&0&0
\end{pmatrix}.
$$
Put $m=h+s$ and take $a,t$ as in Theorem 1. If $2t\le s$, then
$$
\operatorname{irank}_R(H_s^{\oplus r})
=2r+\left\lceil\frac{r}{1+\lfloor(h+s)/s\rfloor}\right\rceil. \tag{3}
$$

Indeed apply Theorem 2 of [constant directional rank and polynomial completion](../SmithRankCompletion/README.md) with first pivot order $2s+1$ and second order $h-1$. In that formula the leading minor order is $h+2s$, and the homogeneous completion degree is $2h+2s=2m$. The prescribed matrix in the middle is $x^m y^m I_r$ modulo $(x^{h+2s},y^{h+2s})$. The required coefficients are exactly the interval from $m-s+1$ through $m+s-1$. The completion cost in addition to $2r$ is therefore (2).

All of these matrices have directional Smith rank two per copy. For example if $s\ge3$ and $h=3s$, their asymptotic inner rank per copy is $2+1/5$ even as the truncation length grows. Taking any fixed integer $c\ge3$ and $h=cs$ with $(c-2)s\ge3$ gives $2+1/(c+2)$. These families use only monomial entries and hold over arbitrary fields.
