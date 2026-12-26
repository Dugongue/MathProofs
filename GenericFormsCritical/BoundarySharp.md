# Effective injectivity before the first Koszul degree

Let $m\ge2$, let $k$ be any infinite field, and put $R=k[x_0,\dots,x_m]$, $N_s(j)=\binom{j+s}{s}$ for $j\ge0$ and $N_s(j)=0$ otherwise. Write $N=N_m$.

**Theorem 1.** For general homogeneous forms $f_i$ of prescribed degrees $d_i\ge d\ge1$, the maps
$$
 M_T: \bigoplus_{i=1}^r R_{T-d_i}\longrightarrow R_T,
 \qquad (g_i)\longmapsto\sum_i f_i g_i
$$
are simultaneously injective for $0\le T<2d$ if
$$
 r<2^m,\qquad d\ge 16m(m-1)2^m. \tag{1}
$$
More precisely, it suffices that there be a real $L$ with
$$
 \max(r,m-1)\le L<2^m,\qquad
 \min\left(\frac{16m(m-1)}d,\frac{2L(m-1)^2}{d+m-1}\right)\le\min(1/2,1-L^2/4^m). \tag{2}
$$
In particular for $m-1\le r\le 2^m/\sqrt 2$, the bound $d+m-1\ge4r(m-1)^2$ suffices. The quotient Hilbert series agrees with $\prod_i(1-z^{d_i})/(1-z)^{m+1}$ through degree $2d-1$.

The dependence on $m$ in (1) is optimal up to an absolute constant for uniform injectivity. In common degree with $r=2^m-1$ the dimension requirement at $T=2d-1$ is
$$
 1-2^{-m}\le \frac{N(2d-1)}{2^mN(d-1)}
 =\prod_{j=0}^{m-1}\left(1-\frac{j}{2(d+j)}\right)
 \le \exp\left(-\frac{m(m-1)}{4(d+m-1)}\right).
$$
Hence necessarily $d+m-1\ge m(m-1)(2^m-1)/4$ by $-\log(1-u)\le u/(1-u)$.

The earlier result of D. Ganz, [Fröberg’s Conjecture in Large Degree](https://hexagonmath.org/pdf/2612.06320v1), gives a longer interval for fixed $m\ge4$ and sufficiently large $d$, in every characteristic for subcritical counts and unequal degrees. Its subcritical argument uses the Freiman–Bilu theorem and marked exponents. Here we give explicit bounds as $m$ and $d$ vary by estimating products of arbitrary pairs of subspaces of equal codimension. We also give a weighted test allowing more than $2^m$ generators and an application to fixed complete intersections. We do not treat new Koszul relations at or beyond $2d$ in general.

## An estimate for products

**Lemma.** Let $0\le e<D$ and $U\subseteq R_e$, $V\subseteq R_D$ have the same codimension. Suppose $L\ge m-1$ and
$$
 \delta=\min\left(\frac{16m(m-1)}D,\frac{2L(m-1)^2}{D+m-1}\right)\le\min(1/2,1-L^2/4^m).
 \tag{3}
$$
Then $\dim UV\ge L\dim U$, where $UV$ is the span of all products.

Choose bases with distinct leading monomials in a fixed monomial order. The dimension of the product space is at least the cardinality of the sumset of the two exponent sets. For each pair of labels $i<j$, fix the other exponents and replace the possible exponents of $x_j$ in each set by an initial interval of the same size, adjusting the exponent of $x_i$ to preserve total degree. This cannot increase the sumset. Indeed at each fixed choice of other output exponents the original contribution from any two nonempty fibers of sizes $a,b$ contained at least $a+b-1$ exponents by an increasing path. After compression these contributions are initial intervals of the indicated sizes and their union has the maximum size. Every strict change lowers the total of all variable indices counted with multiplicities, so iteration gives sets closed under replacing a variable by any earlier one.

Drop the exponent of $x_0$. We have downsets $A,B$ of nonnegative integer $m$-tuples with coordinate sums at most $e,D$ respectively. Transferring a unit of coordinate $m$ to any earlier coordinate preserves membership. Put
$$
 a=|A|,\quad C=A+B,\quad P=N_{m-1}(D),\qquad Q=N_{m-2}(D).
$$
The set $C$ is a downset by splitting a decrease among the two summands. Equal codimensions imply
$$
 |B|=a+N(D)-N(e)\ge a+P,\qquad Q/P=(m-1)/(D+m-1). \tag{4}
$$

Suppose $A'\subseteq A$ and $B'\subseteq B$ are nonempty and every vector of $A'+B'$ is positive in every coordinate. Then
$$
 |C|\ge (|A'|^{1/m}+|B'|^{1/m})^m
 \ge 2^m\sqrt{|A'||B'|}. \tag{5}
$$
Indeed apply the classical Brunn–Minkowski inequality to $A'+[0,1]^m$ and $B'+[-1,0]^m$. Their volumes are the respective cardinalities. Their sum is covered by $C+[0,1]^m$, because one can subtract any zero-one vector from a positive sum while staying in $C$. The last bound is arithmetic-geometric mean.

Assume $a>0$ and $|C|<La$. Let $s$ be the number of elements of $B$ with last coordinate zero. We choose the faces to remove from each set according to $s$.

We give two estimates on the relative loss. Use the one giving the minimum in (3). For the first one assume
$$
 \delta=\delta_1=\frac{16m(m-1)}D\le\frac12.
$$
In particular $D\ge32m(m-1)$.

**First estimate, $s\ge P/2$.** Take $B'$ to be the points with last coordinate positive. Since $s\le P$ this retains at least $a$ points. To make the other coordinates positive in every sum we bound the cost of removing the corresponding faces from $A$.

Fix $1\le j<m$. For each $i$ let $q_i$ count points of $A$ at coordinates $x_m=i$, $x_j=0$, where coordinates denote exponents. For each $t$ let $b_t$ count points of $B$ at $x_m=0$, $x_j=t$ with every other retained coordinate positive. We have
$$
 q_i,b_t\le Q,\qquad
 \sum_t b_t\ge s-(m-2)Q\ge P/4.
$$
Indeed each discarded face within the last-coordinate zero layer costs at most $Q$. In the slice of $C$ at $x_m=i$, $x_j=t$ these two sets contribute at least
$$
 2^{m-2}\sqrt{q_i b_t}\ge 2^{m-2} q_i b_t/Q.
$$
For nonempty sets this is the argument of (5) in the other $m-2$ coordinates, since this slice is a downset in those coordinates. For $m=2$ both counts are zero or one and the statement is immediate. The slices are disjoint over $i,t$, so $|C|<La<2^m a$ gives
$$
 \sum_i q_i\le16 Q a/P.
$$
Removing all $m-1$ faces from $A$ therefore leaves a set $A'$ of size at least $a(1-16(m-1)Q/P)\ge(1-\delta_1)a$.

**First estimate, $s<P/2$.** Set $A'=A$. Remove from $B$ the points with last coordinate zero, leaving $b=|B|-s\ge a+P/2$ points. Divide their monomials by $x_m$ and call the resulting set $F$. It is still closed under replacing a label by an earlier label, since the same replacement before division leaves the reserved copy of $x_m$ intact.

Fix $1\le j<m$, put $k=m-j$ and consider the face of $F$ missing $x_j$. Fix exponents of $x_0,\ldots,x_{j-1}$ and let $t$ be the remaining degree. If there are $q$ points on this face in the fiber, the entire fiber in $F$ has size at least
$$
 q\sum_{u=0}^t\frac{N_{k-1}(u)}{N_{k-1}(t)}
 =q\frac{t+k}{k}. \tag{7}
$$
Indeed distributing $t$ units on $k$ later labels uniformly and deleting a uniformly chosen occurrence gives a uniform distribution at degree $t-1$. At a given output of exponents $v_i$ the incoming deletion multiplicities sum to $\sum_i(v_i+1)=t-1+k$. Iteration gives uniform degree $u$ for each $0\le u\le t$. The descendants of the $q$ allowed points thus have relative size at least $q/N_{k-1}(t)$ at every degree $u$. Moving the deleted units to $x_j$ gives points of $F$ by closure, proving (7).

For $t\ge kD/(16m)$, (7) bounds the contribution to the face by $16m b/D$ after summing over fibers. For smaller $t$ we count even the monomials outside $F$. Put $v=\lfloor kD/(16m)\rfloor$. There are at most
$$
 N_{m-k-1}(D)\binom{v+k}{k}
 \le P\left(\frac{m-1}{D}\,3\left(1+\frac D{16m}\right)\right)^k
 \le P(3/16)^k
$$
such monomials on the face. Indeed the earlier variables have prescribed total $D-1-t$, and the later variables have total at most $v$. The first inequality uses $N_{m-k-1}(D)/P\le((m-1)/D)^k$ and $\binom{v+k}{k}\le(3(1+v/k))^k$. The last uses $D\ge32m(m-1)$.

Since $\sum_{k\ge1}(3/16)^k=3/13<1/4$, deleting all these faces and restoring $x_m$ leaves $B'$ with
$$
 |B'|\ge (1-\delta_1)b-P/4\ge (1-\delta_1)a.
$$

For the second estimate assume
$$
 \delta=\delta_2=\frac{2L(m-1)^2}{D+m-1}\le\frac12.
$$

**Second estimate, $s\ge P/2$.** Let $B'$ consist of the points with last coordinate positive, so $|B'|\ge a$ by $s\le P$. Let $l$ be the number of last coordinates occurring in $A$. Translating the zero layer of $B$ by one point of $A$ in each such layer gives $ls\le |C|$. In each layer of $A$, at most $Q$ points have a given one of the first $m-1$ coordinates zero. Retaining only points positive in all these coordinates gives
$$
 |A'|\ge a-(m-1)Ql\ge a-2(m-1)QLa/P=(1-\delta)a.
$$

**Second estimate, $s<P/2$.** Take $A'=A$. First discard the last-coordinate zero layer of $B$, leaving $b=|B|-s\ge a+P/2$ points. For each $j<m$, count the remaining points with coordinate $j$ zero by fixing all coordinates except $j,m$. For each fixed tuple $v$ the possible positive last coordinates with coordinate $j$ zero form an interval $1,\ldots,t_v$. By transferring units from the last coordinate to $j$, the same fiber contains at least $t_v(t_v+1)/2$ points with positive last coordinate. There are at most $Q$ fibers, so $\sum_v t_v\le\sqrt{2Qb}$ by Cauchy–Schwarz. Discarding all remaining coordinate faces leaves
$$
 |B'|\ge b-(m-1)\sqrt{2Qb}\ge(1-\delta)a.
$$
For the second inequality, (3) gives $\delta(1-\delta)\ge L(m-1)Q/P\ge(m-1)^2 Q/P$. Consequently
$$
 b-(1-\delta)a\ge\delta b+(1-\delta)P/2
 \ge\sqrt{2\delta(1-\delta)Pb}\ge(m-1)\sqrt{2Qb}.
$$

Using the estimate corresponding to the smaller loss, in both cases (5) gives $|C|\ge2^m\sqrt{1-\delta}\,a\ge La$, a contradiction. This proves the lemma.

## A weighted test and the rank argument

**Theorem 2.** Fix $d\le T<2d$. Keep only active indices $d_i\le T$ and put $e_i=T-d_i$. For each index choose a positive real $L_i$ by any one of the following rules.

* Take any $L_i\ge m-1$ satisfying (3) with $D=d_i$.
* Take $L_i=N(T)/N(e_i)$ if $e_i(m+1-2h_i)\le h_i(h_i-1)$, where $h_i=d_i-e_i$.
* Take $L_i=1$.

If $\sum_i 1/L_i\le1$ then $M_T$ is injective for general forms. For example, at $T=2d-1$ with the degree bound of (1), one can take $2^m-2$ generators of degree $d$ and up to $\lfloor N(T)/(2^m-1)\rfloor$ additional generators of degree $T$.

Work over an algebraic closure and consider $0\ne\lambda\in R_T^*$. Denote by $K_j$ the left kernel of the pairing $\lambda(uv)$ between degrees $j,T-j$. The two kernels $K_{e_i},K_{d_i}$ have equal codimension $q_i$ by transposition. We claim
$$
 \dim K_{e_i}K_{d_i}\ge L_i(N(e_i)-q_i). \tag{6}
$$
For the first rule this is the lemma. For the last, $N(d_i)>N(e_i)\ge q_i$, so multiplication by one nonzero element of $K_{d_i}$ suffices.

For completeness we prove the scalar comparison in the second rule. Suppress $i$ and write $e=e_i$, $h=h_i$, $T=2e+h$. Since $K_eR_h\subseteq K_{e+h}$ it suffices to bound $K_e^2R_h$. Leading monomials and the same pair compressions apply to the triple sumset with the entire degree-$h$ simplex as third summand. Three nonempty fibers contribute at least the sum of their sizes minus two, with equality for initial intervals. Encode a monomial of degree $v$ by its $m$ weakly increasing cumulative counts of labels $0$ through $j-1$ for $j=1,\ldots,m$. These are exactly the weakly increasing tuples in $[0,v]$. The compressed set of degree $e$ is an upset in these coordinates, since increasing cumulative counts only lowers labels in the ordered list.

On a uniform tuple $c$ of degree $T$ put $p_j=\min(e,\lfloor c_j/2\rfloor)$. This tuple $p$ stochastically dominates a uniform degree-$e$ tuple in coordinatewise order. Indeed, writing $F_s(v)=N_s(2v+h)/N_s(v)$, the hypothesis gives $F_s(v)\le F_s(v-1)$ for $1\le s\le m$, $1\le v\le e$, by cancellation of binomial coefficients, equivalently $v(s+1-2h)\le h(h-1)$. For a tuple of length $s$ at degree $2v+h$ the probability that the first projected entry is at least $j\le v$ is
$$
 N_s(2(v-j)+h)/N_s(2v+h)\ge N_s(v-j)/N_s(v).
$$
Couple the first entries by common quantiles, obtaining projected value $u$ at least the uniform target value $w$. If $u=v$ the remaining projected entries are maximal. Otherwise the source first entry is $2u$ or $2u+1$. Its suffix is uniform weakly above that entry and therefore dominates a uniform suffix weakly above $2u$. Here uniform weak tuples with a larger lower endpoint dominate those with a smaller one and the same upper endpoint, by coupling the first entry under conditioning on the larger lower bound and then inducting on length. Subtract $2u$ and apply the projected comparison inductively at length $s-1$ and degree parameter $v-u$. On restoring $u$ the result dominates a uniform suffix weakly above $u$, hence also one weakly above $w$. Length zero or degree parameter zero starts the induction.

Whenever $p$ belongs to the compressed set, allocating the first $2e$ labels of the sorted degree-$T$ word alternately to two blocks puts both blocks in that set, since each cumulative count is at least the projected count. The remaining $h$ labels supply the third summand. This proves (6) for the second rule.

Stratify nonzero functionals by all the ranks $q_i$. If $c$ is the dimension of such a nonempty affine stratum, then
$$
 N(T)-c\ge\dim K_{e_i}K_{d_i}
$$
for every active index at a point of a component of maximal dimension. Indeed every tangent direction annihilates this product. In bases displaying the pairing as an invertible block with remaining rows and columns zero, differentiate the minor obtained by bordering that block by any kernel row and column. This gives the corresponding entry of the variation times the nonzero block determinant. The tangent dimension bounds local dimension from above. Hence
$$
 \sum_i(N(e_i)-q_i)\le (N(T)-c)\sum_i1/L_i\le N(T)-c.
$$

Let $a_0$ be the dimension of tuple space. Each projective functional in the stratum imposes $\sum_i q_i$ independent linear conditions on a tuple for it to annihilate $M_T$. The incidence thus has dimension at most
$$
 a_0+c-1-\sum_i q_i\le a_0+N(T)-1-\sum_i N(e_i).
$$
Also $\sum_i N(e_i)\le N(T)$ because $L_i\le N(T)/N(e_i)$, for the first rule by applying the lemma to the two full spaces. With finitely many strata the fiber dimension theorem gives general projective annihilator dimension at most $N(T)-1-\sum_i N(e_i)$, with a negative bound meaning empty. This proves injectivity. Openness by minors gives the conclusion over the original infinite field.

Under (2) the first rule applies at every active index with $L_i=L$. For (1) take $L=2^m-1$ and use
$$
 2^{-m}\le \min(1/2,1-(2^m-1)^2/4^m).
$$
All the finitely many opens intersect. Below $2d$ the formal numerator has no terms from pairs of different indices, proving the series assertion of Theorem 1.

## Modules and fixed equations

Let $S$ be a standard graded $k$-algebra, $M$ a nonnegatively graded $S$-module with finite-dimensional pieces, and $y_0,\ldots,y_m\in S_1$ an $M$-regular sequence. Under (2), general $f_i\in S_{d_i}$ induce injective maps $\bigoplus_i M_{T-d_i}\to M_T$ through degree $2d-1$. The weighted test at a single $T$ likewise gives injectivity through $T$.

Indeed send $x_i$ to $y_i$ and choose homogeneous lifts of a graded basis of $M/(y_0,\ldots,y_m)M$. These yield a graded surjection from a direct sum of shifted copies of $R$ onto $M$ by induction on degree. Regularity gives the Hilbert series of the residual module as $(1-z)^{m+1}H_M(z)$, so the surjection is an isomorphism in every degree. Specialize the $f_i$ to images of a single general tuple in $R$. On each summand the maps are the previously proved maps in degrees shifted down by the basis degree. Injectivity at a single $T$ over $R$ implies injectivity in earlier degrees by multiplying any relation by a nonzero monomial. Openness proves the assertion.

For example, take any fixed homogeneous regular sequence $G_1,\ldots,G_c$ of positive degrees $a_j$ in $m+1+c$ variables. Its quotient $S$ is Cohen–Macaulay of dimension $m+1$ and admits a linear system of parameters over the infinite field, a regular sequence. Taking $M=S$ shows that under (2) the quotient by these fixed equations and the additional general forms agrees through degree $2d-1$ with
$$
 \frac{\prod_{j=1}^c(1-z^{a_j})\prod_{i=1}^r(1-z^{d_i})}
 {(1-z)^{m+1+c}}.
$$
Indeed injectivity gives the coefficients before pair terms from the new equations appear. All relations in these degrees are generated by Koszul relations. Reduce any relation modulo the fixed ideal. Injectivity forces each coefficient of a new equation into that ideal. Subtract the corresponding mixed Koszul relations and use exactness for the fixed regular sequence. This allows the degrees of the fixed equations to be arbitrarily small.
