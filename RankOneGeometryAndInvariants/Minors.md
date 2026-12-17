# Which linear measurements determine a minor?

Consider a matrix pencil over a commutative ring $R$ with identity,

$$
M(x)=\sum_{i=1}^n x_i u_i v_i^{\mathsf T},
\qquad u_i\in R^a,\quad v_i\in R^b.
$$

Fix any collection of minors of size $k\ge 1$, and let $F(x)$ be the vector of their values. The same analysis works for any fixed linear combinations of these minors. We ask how far the input module can be compressed while preserving the outputs. The answer involves a small set of orders of polarization in positive characteristic. Even over the field of two elements, first order alone can give the wrong answer.

## Coefficients and a finite test

Write $U=[u_1\cdots u_n]$ and $V=[v_1\cdots v_n]$. For every $k$-subset $S$ let $c_S$ have entry

$$
(c_S)_{I,J}=\det U_{I,S}\det V_{J,S}
$$

for the selected row and column sets $I,J$, using increasing index order. Then

$$
F(x)=\sum_{|S|=k}c_S x_S,\qquad x_S=\prod_{i\in S}x_i.
$$

Indeed, expand each determinant by multilinearity in its columns. Repeated choices of an index give repeated columns up to scalar factors and vanish. Summing the remaining terms for one fixed set of indices gives the signed permutation expansion of the second determinant times the first. This is the weighted Cauchy–Binet identity. For $k=n=2$ it gives the determinant of a sum of two outer products as the product of the two oriented areas when both weights are one.

**Theorem 1.** For $h\in R^n$ the following conditions are equivalent.

1. $F(x+h)=F(x)$ for all $x\in R^n$.
2. The same equality holds at the indicator vectors of sets of size at most $k-1$.
3. For every $T\subseteq\{1,\ldots,n\}$ with $|T|<k$,

   $$
   C_T(h):=\sum_{S\supseteq T,\ |S|=k}c_S h_{S\setminus T}=0.
   $$

4. For every commutative $R$-algebra $A$, all $x\in A^n$ and all $t\in A$, one has $F(x+th)=F(x)$ in the extended coefficients.

**Proof.** The difference in condition 1 is multiaffine, of degree at most $k-1$, with coefficient $C_T(h)$ at $x_T$. Evaluation at the indicator of $B$ gives the sum of those coefficients over $T\subseteq B$. Induct on $|B|$ to recover each coefficient by subtraction. This proves $2\Rightarrow 3$. Under scalar extension and multiplication of $h$ by $t$, each coefficient becomes $t^{k-|T|}C_T(h)$, giving $3\Rightarrow 4$. The remaining implications are immediate. $\square$

**Minimal quotient.** Let $P$ consist of the vectors passing the test. Translations compose and invert, and condition 4 permits arbitrary scalar multiples. Thus $P$ is a submodule, even though its equations may be nonlinear. For any linear measurement $Q:R^n\to L$, the outputs are constant on its fibers exactly when $\ker Q\subseteq P$. Consequently the map onto $R^n/P$ determines the outputs and factors uniquely through the image of every sufficient measurement. Over a field the minimum number of scalar linear measurements is $n-\dim P$, attained by choosing coordinates on the quotient. This concerns determination as functions on the image.

For example, the upper triangular pencil with diagonal $(x_1,x_3)$ and upper off-diagonal entry $x_2$ has determinant $x_1x_3$. Two measurements suffice for the determinant while recovering all entries requires three over any field. This illustrates the gap between descent of a minor and descent of its entries.

## Which orders are essential?

Define $D_j f(x)=[t^j]f(x+th)$ for a fixed $h$ and a polynomial $f$, coordinatewise for vectors. The equations of order $j$ in Theorem 1 are those with $|T|=k-j$. They say precisely that $D_j F=0$ as a polynomial.

**Theorem 2.** Over an arbitrary commutative ring it suffices to test order one and the prime powers $p^r\le k$ with $r\ge 1$ for which $p$ is not a unit in $R$. Over a field of characteristic $p$ this leaves only $1,p,p^2,\ldots$ up to $k$. Over a field of characteristic zero the minimal number of measurements is the rank of the explicit linear map

$$
h\longmapsto\left(\sum_{i\notin T} c_{T\cup\{i\}}h_i\right)_{|T|=k-1}.
$$

**Proof.** Comparing coefficients of $s^i t^{j-i}$ in $f(x+(s+t)h)$ gives

$$
D_iD_{j-i}f=\binom ji D_j f.
$$

Assume by induction that $D_m F=0$ for $1\le m<j$, where $j>1$. Every interior binomial coefficient of row $j$ annihilates $D_j F$. If these coefficients generate a proper ideal in $R$, reduce modulo a maximal ideal containing them. The residue field has positive characteristic $p$, since the coefficient $j$ vanishes. Write $j=p^r m$ with $p\nmid m$. In the residue field,

$$
(1+z)^j=(1+z^{p^r})^m.
$$

If $m>1$, the coefficient at $z^{p^r}$ is nonzero and interior, a contradiction. Thus $j=p^r$ and $p$ is a nonunit, so this order was explicitly tested. Otherwise the coefficients generate the unit ideal and $D_j F=0$ follows directly. Induction proves the assertion, and rank-nullity gives the characteristic-zero formula. $\square$

**Sharp failure of first order.** Over $\mathbb F_2$ take $u_i=v_i$ successively equal to $(1,0)^{\mathsf T},(0,1)^{\mathsf T},(1,1)^{\mathsf T}$. The determinant is

$$
F=x_1x_2+x_1x_3+x_2x_3.
$$

The first-order equations say $h_1=h_2=h_3$. For $h=(1,1,1)$, however, $F(x+th)-F(x)=t^2$. The true period subspace is zero. All three measurements are necessary, although the first-order map has rank two.

The rank-one hypothesis matters for the passage from pointwise equality to polynomial equality. Over $\mathbb F_2$ the determinant of $\operatorname{diag}(x,y,x+y)$ vanishes at every rational input, yet translation by $(1,0)$ changes the formal polynomial by $y+y^2$. Here the coefficient matrices have rank two.

## Every prime-power order can be necessary

Fix $q=p^a$ with $a\ge1$, work over $\mathbb F_p$, and sum all principal minors of size $q$ of the diagonal pencil on $2q-1$ variables. This is the elementary symmetric polynomial $E_q$. For the all-ones direction, counting supersets of each surviving monomial gives

$$
D_j E_q=\binom{q-1+j}{j} E_{q-j},\qquad 1\le j\le q,\quad E_0=1.
$$

The coefficient is the coefficient of $z^j$ in $(1+z^q)(1+z)^{j-1}$ in this field. It vanishes for $j<q$ and equals one for $j=q$. Thus deleting order $q$ admits a false period even when all other orders are tested. For any larger degree $k$, multiply by $k-q$ fresh variables with direction zero on them. This still sums principal minors of a diagonal pencil by requiring every fresh index in each minor, and only the order $q$ test fails. This sharpness statement concerns linear combinations of minors.
