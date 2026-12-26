# Powers of general forms for perfect-power generator counts

Let $m,s\ge2$ be integers, put $r=s^m$, and work in $R=K[X_0,\ldots,X_m]$. Write $N_j=\binom{j+m}{m}$ for $j\ge0$, zero otherwise. The following full-series result allows mixed base degrees and exponents provided that all the resulting powers have the same degree $D$. For fixed $m,s$ the numerical conditions on $D$ hold for all sufficiently large $D$.

## Parameters and statement

Put
$$
 n=m(s-1),\qquad b=\left\lceil\frac{(m+1)(s-1)}2\right\rceil.
$$
Assume $D\ge b$ and define
$$
 e_-=\left\lfloor\frac{D-b}{s-1}\right\rfloor,\quad e_+=e_-+1,
 \quad T_\pm=D+e_\pm,\quad h_\pm=D-(s-1)e_\pm .
$$
Thus $h_-\in[b,b+s-2]$, $h_+=h_--(s-1)$ and
$$
 2h_-\ge n+s-1,\qquad 2h_+<n+s-1. \tag{1}
$$
In particular $h_+>0$ and $T_+<2D$.

For $A\in\{0,\ldots,s-1\}^m$ use $|A|=\sum_i A_i$. Write $W(j)$ for the number of such vectors with $|A|\le j$. Put
$$
 k_-=\left\lfloor\frac{n-h_+}{s}\right\rfloor,\qquad
 k_+=\left\lfloor\frac{h_+}{s}\right\rfloor,\qquad
 k_*=\max(1,k_-,k_+).
$$
For the following degree bound use $h=h_+$, $k=k_+$. If $k=0$ set $E=0$. Otherwise define
$$
 a=\sum_{l=1}^k W(h-sl),\qquad L=\sum_{l=1}^k l W(h-sl).
$$
Make a list with $W(n-h-1-sc)$ copies of $c$ for $0\le c<k$. Let $C$ be the sum of its largest $a+m-1$ entries, or all entries if fewer, and put
$$
 E=C+L+(m-2)k-m+1.
$$

**Theorem.** Assume $e_+\ge E$ and $e_\pm\ge\lfloor(n-h_\pm-1)/s\rfloor$. Let $K$ be infinite of characteristic zero or of prime characteristic greater than $T_+$. For $1\le i\le r$ take $p_i d_i=D$ with positive integers $p_i,d_i$ and $d_i\ge k_*$. For general $f_i\in R_{d_i}$ set $F_i=f_i^{p_i}$. Then
$$
 M_T: \bigoplus_{i=1}^r R_{T-D}\longrightarrow R_T,\qquad
 (g_i)\longmapsto\sum_i F_i g_i
$$
is injective through $T_-$ and surjective from $T_+$ onwards. The first vanishing degree is $T_+$ and
$$
 H_{R/(F_i)}(z)=\left[\frac{(1-z^D)^r}{(1-z)^{m+1}}\right]_+ ,
$$
where truncation starts at the first nonpositive coefficient. The first rank assertion holds for every smaller number of such forms by deleting summands. The second holds for every larger number by retaining $r$ summands.

Taking all $p_i=1$ proves the unrestricted series formula in this range. For common $d_i=d\ge2$, $p_i=p$ this gives the full comparison of [L. Nicklasson, Conjecture 2](https://arxiv.org/abs/1502.06762) in characteristic zero under the displayed conditions. In particular $k_*=1$ for $m=2,3$, so powers of linear forms themselves suffice there. Indeed $h_+$ and $n-h_+$ are both at most $\lceil(m+1)(s-1)/2\rceil$.

We use the roots-of-unity interpolation method of [Fröberg, Ottaviani and Shapiro](https://arxiv.org/abs/1112.1371) and the sign deformation of D. Ganz, [Fröberg’s Conjecture in Large Degree](https://hexagonmath.org/pdf/2612.06320v1), Theorem 10.1, equation (32), Proposition 12.2 and Sections 13–14. The latter treats unrestricted forms at $s=2$. The proof here uses frequency indices modulo $s$, truncates the deformation orders and treats both rank tests by nested supports. For $s>2$ a fixed frequency translation need not take every low weight into a complementary high weight.

## A deformation inside powers

Work over the algebraic closure. Index the pairs by $\sigma\in G=\mu_s^m$, where $\mu_s$ is the group of $s$th roots of unity. These roots are distinct since $T_+\ge D\ge b\ge s$. Write $L_\sigma=X_0+\sum_i\sigma_i X_i$ and $X'=(X_1,\ldots,X_m)$. For either test choose $k'=k_-$ or $k_+$ respectively, and take
$$
 f_\sigma(t,z)=L_\sigma^{d_\sigma}+
 \frac{t}{p_\sigma}\sum_{j=1}^{k'}z^j L_\sigma^{d_\sigma-j}Q_{\sigma,j}(X'),
$$
where each $Q_{\sigma,j}$ is an independent form of degree $j$. All $p_\sigma$ are units, so
$$
 F_\sigma(t,z)= L_\sigma^D+
 t\sum_{j=1}^{k'} z^j L_\sigma^{D-j}Q_{\sigma,j}+O(t^2). \tag{2}
$$
Only this first variation is needed. For a matrix $A+tB+O(t^2)$ over $K(z)$, if the induced map $\ker A\to\operatorname{coker} A$ has rank $u$ the perturbed matrix has rank at least $\operatorname{rank}A+u$ over $K(z,t)$. Indeed in bases with $A$ an identity block and zero elsewhere, border that block by a nonsingular minor of the induced map. The coefficient at $t^u$ of the resulting determinant is the minor.

Use $(T,e,h)$ from either sign, so $T=se+h$. Pair forms with dual forms by constant-coefficient differentiation. The factorials through $T$ are units. Identify dual degree-$T$ forms with polynomials $f(y)$ of degree at most $T$ by dehomogenizing at $Y_0=1$. On summand $\sigma$ use the fixed basis $(X')^\alpha L_\sigma^{e-|\alpha|}$ of $R_e$ with $|\alpha|\le e$. For a generator $L_\sigma^{D-j}Q$ with $Q$ homogeneous of degree $j$ in $X'$, the transpose output at coordinate $\alpha$, divided by $(T-|\alpha|)!\alpha!$, is
$$
 \frac{(T-|\alpha|-j)!}{(T-|\alpha|)!}
 \frac{\partial_y^\alpha Q(\partial_y) f(\sigma)}{\alpha!}.
 \tag{3}
$$
The remaining power of $L_\sigma(\partial_Y)$ evaluates the remaining homogeneous polynomial at $(1,\sigma)$ times its degree factorial by the multinomial formula. For $j=0$, $Q=1$ this gives Taylor coefficients at $\sigma$ through order $e$.

Set $u_i=y_i^s-1$. At $y=\sigma+v$ this is an invertible change of local coordinates with linear part $u_i=s\sigma_i^{-1}v_i$. Write $\chi_A(\sigma)=\prod_i\sigma_i^{A_i}$, with character indices computed modulo $s$ and weights always taken on representatives $0,\ldots,s-1$. Separating monomial exponents by residues gives
$$
 f(y)=\sum_S y^S f_S(u),\qquad
 \deg f_S\le e+\lfloor(h-|S|)/s\rfloor .
$$
Indeed the degree bound in the $s$th powers before translation is $\lfloor(T-|S|)/s\rfloor$. Apply the Fourier transform with coefficients $s^{-m}\chi_{-J}(\sigma)$ on the jets and divide component $J$ by the unit $\prod_i(1+u_i)^{J_i/s}$, using the unique roots with constant term one obtained recursively. Character orthogonality makes the transpose at $t=0$ a direct sum of truncations $f_J\mapsto(f_J)_{\le e}$.

Writing $P_v=K[u_1,\ldots,u_m]_v$, the kernel and cokernel are therefore
$$
 \mathcal K_h=\bigoplus_{l\ge1,\,|S|\le h-sl}P_{e+l},
 \qquad
 \mathcal C_h=\bigoplus_{c\ge0,\,|J|\ge h+1+sc}P_{e-c}.
$$
The bounds on $e_\pm$ ensure the indices are nonnegative. In particular $N_T-r N_e=\dim\mathcal K_h-\dim\mathcal C_h$.

Define the symbols for $1\le j\le k'$ by
$$
 H_{A,j}(\xi)=s^{-m}\sum_\sigma\chi_{-A}(\sigma)
 Q_{\sigma,j}(s\sigma_1^{-1}\xi_1,\ldots,s\sigma_m^{-1}\xi_m),
$$
and set all other symbols to zero. They may be chosen independently by invertibility of the substitutions and Fourier transform. The block of the induced first variation from $(S,l)$ to $(J,c)$ is divisible by $z^{l+c}$ and its coefficient there is
$$
 \frac{(D-l)!}{(D+c)!}\,
 H_{J-S,l+c}(\partial_u).
$$
Indeed the input $y^SP(u)$ with $P\in P_{e+l}$ begins at order $e+l$ with $\chi_S(\sigma)P(s\sigma_i^{-1}v_i)$. In (3) for output orders at most $e-c$ nothing contributes for $j<l+c$. At equality only order $e-c$ and the initial input term contribute, so the factorial ratio is the indicated scalar. Substituting $v_i=\sigma_i u_i/s$ at leading order gives the displayed operator after Fourier transformation. Higher coordinate terms and the unit division cannot affect this order.

Divide columns by $z^l(D-l)!$ and multiply rows by $(D+c)!/z^c$. The resulting matrix is regular at zero and specializes there to
$$
 \mathcal D_h=\big(H_{J-S,l+c}(\partial_u)\big)_{(J,c),(S,l)}.
$$
The minor argument shows that it suffices to obtain surjectivity of $\mathcal D_{h_-}$ and injectivity of $\mathcal D_{h_+}$.

## Ranks on the grid

For $U\subseteq G$ let $w_j(U)$ be the rank of the restrictions of $\chi_{-S}$ with $|S|\le j$. The rank of restrictions of $\chi_J$ with $|J|\ge v$ is $w_{n-v}(U)$, by multiplying by the inverse of the full character with all exponents $s-1$. This convention keeps the same orientation in the two tests.

Use a fixed degree-compatible monomial order on the inverse points $U^{-1}$. Retain each monomial whose restriction is independent of its predecessors. Multiples of rejected monomials are rejected by multiplication of the corresponding relation, and every individual $s$th power agrees with one. Thus the retained exponents form a downset $\mathcal A(U)$ in $\{0,\ldots,s-1\}^m$ of cardinality $|U|$ by character completeness. Its size through level $j$ is $w_j(U)$. If $U\subseteq U'$ then $\mathcal A(U)\subseteq\mathcal A(U')$ since each dependence on the larger set restricts to the smaller one.

We use the reflection bound
$$
 |U|-w_{n-j-1}(U)\le w_j(U)\qquad(0\le j\le n/2). \tag{4}
$$
Indeed a product of finite chains admits a partition into saturated chains whose endpoint ranks add to the top rank. For two chains the rectangle $[0,a]\times[0,b]$ has such a chain along the bottom edge followed by the right edge. The remaining rectangle $[0,a-1]\times[1,b]$ has the same sum of endpoint ranks and can be treated recursively. Induct on the number of factors by taking the product of each chain in a decomposition with the next factor. In every chain a downset contains an initial segment, so reflection takes its upper levels injectively into its lower ones. This proves (4). The same decomposition gives symmetry and unimodality of the full level sizes in any product of chains.

One further consequence used below is that for nested $U_i$ the sum $\sum_i w_{v_i}(U_i)$ can only increase upon sorting the thresholds $v_i$ in increasing order. In fact for $u<v$ the difference $w_v(U_i)-w_u(U_i)$ is nondecreasing in $i$ by nestedness of the retained downsets. Swap inverted adjacent pairs.

## Scalar dependences with truncation

For $k'=k_-$ or $k_+$ consider the scalar matrix
$$
 D(x)_{(J,c),(S,l)}=x_{J-S,l+c}
$$
with independent $x_{A,j}$ for $1\le j\le k'$ and zeros for larger orders. Rows with $c\ge k'$ and columns with $l>k'$ are zero. We describe both possible dependence tests. If $\lambda$ is a column vector and $\beta$ a row vector on the remaining labels, put
$$
 A_l(\sigma)=\sum_{|S|\le h-sl}\lambda_{S,l}\chi_{-S}(\sigma),\qquad
 B_c(\sigma)=\sum_{|J|\ge h+1+sc}\beta_{J,c}\chi_J(\sigma).
$$
Then $\beta D(x)\lambda$ vanishes identically in $x$ exactly when
$$
 \Big(\sum_{l=1}^{k'} A_l(\sigma)z^l\Big)
 \Big(\sum_{c=0}^{k'-1} B_c(\sigma)z^c\Big)
 =0\pmod{z^{k'+1}}\qquad(\sigma\in G). \tag{5}
$$
The coefficient at $\chi_A z^j$ is precisely the coefficient of $x_{A,j}$. The orders of these products account for all coincidences between parameters.

### Earlier degree

Here put $h=h_-$ and $k'=k_-$. The number of possible $c$ values is $k'$, since $\lfloor(n-h-1)/s\rfloor+1=\lfloor(n-h_+)/s\rfloor$. Also $h\ge n-h_+$ by (1), so $h\ge sk'$. If there are no rows the test is automatic. Otherwise consider a nonzero row dependence $\beta$ and define
$$
 U_i=\bigcup_{c=0}^{i-1}\operatorname{supp} B_c,\qquad 1\le i\le k'.
$$
For a fixed chain, the dimension of the projective stratum is at most $v-1$, where
$$
 v=\sum_{i=1}^{k'} (|U_i|-w_{h+s(i-1)}(U_i)).
$$
Indeed $B_{i-1}$ is supported on $U_i$ and must be orthogonal under ordinary bilinear summation to all $\chi_{-J}$ with $|J|\le h+s(i-1)$.

For fixed $\beta$ on this stratum, the equations $\beta D(x)=0$ have rank
$$
 R_*=\sum_{i=1}^{k'}w_{h-s(k'+1-i)}(U_i).
$$
By (5) a vector $\lambda$ describes a dependence among these equations precisely if $A_l$ vanishes on $U_{k'+1-l}$ for every $l$. Indeed at a sign where the first nonzero $B_c$ is at $c=c_0$, the first factor must vanish through order $k'-c_0$. The sum of the restriction ranks gives the formula.

Reflection (4) bounds $v$ above by $\sum_i w_{n-h-1-s(i-1)}(U_i)$. The reflected thresholds are at most $n/2$ by (1), and negative thresholds give zero directly. Rearrangement bounds this sum in turn by
$$
 \sum_{i=1}^{k'} w_{n-h-1-s(k'-i)}(U_i)\le R_*,
$$
since $2h\ge n+s-1$. A projective dependence costs at least $v$ conditions with at most $v-1$ parameters. The finitely many chains thus give generic full row rank.

Take $H_{A,j}=x_{A,j}\xi_1^j$. In divided monomial bases fix the exponents on $u_2,\ldots,u_m$, with sum $w$. Whenever any output exists $w\le e$ and all input columns occur. Differentiation shifts the first exponent down by $l+c$ with unit coefficient for each existing output, so the matrix for these exponents is a row submatrix of $D(x)$. Hence $\mathcal D_h$ is onto. It has nonzero kernel since the empty index with $l=1$ occurs ($h\ge s$), and its monomial $u_2^{e+1}$ is killed. The dimension identity gives $N_T>r N_e$.

### Later degree

Here put $h=h_+$ and $k=k'=k_+$. If $k=0$ the kernel of the unperturbed transpose is zero, so this test needs no deformation. Otherwise every column is present, and rows with $c\ge k$ can be discarded. For a nonzero column dependence put
$$
 U_i=\bigcup_{l=1}^i\operatorname{supp} A_l,\qquad 1\le i\le k .
$$
As before the dimension of the projective stratum of a fixed chain is at most $v-1$, now with
$$
 v=\sum_{i=1}^k(|U_i|-w_{n-h+si-1}(U_i)).
$$
Indeed the annihilating characters for $A_i$ are $\chi_S$ of weights above $h-si$, of the indicated restriction rank by complementation. For fixed $\lambda$, the equations $D(x)\lambda=0$ have rank
$$
 R_*=\sum_{i=1}^k w_{n-h-1-s(k-i)}(U_i).
$$
In (5) their dependences are the $\beta$ for which $B_c$ vanishes on $U_{k-c}$, giving the formula.

Since $h-s<n/2$, reflection and rearrangement give
$$
 v\le\sum_i w_{h-si}(U_i)\le\sum_i w_{h-s(k+1-i)}(U_i).
$$
By (1) each threshold in $R_*$ exceeds the corresponding rearranged threshold by at least one. Hence $R_*-v$ is at least the number of members of $\mathcal A(U_k)$ at level $j=n-h-1$.

For a nonempty stratum $v>0$. Thus this last downset contains a vector $z$ of weight at least $n-h+s$, and it contains the entire box $[0,z]$. The number $u$ of positive entries of $z$ satisfies $u>(m+1)/2$, since $n-h+s>(m+1)(s-1)/2$. Also $|z|-j\ge s+1$. If $j\ge2$, symmetric unimodality in the box shows that level $j$ has at least as many points as level two, hence at least $\binom u2\ge m-1$. For $j<2$ we have $j\ge\lfloor(m-1)(s-1)/2\rfloor$ by (1), so $m\le4$. The case $j=0$ would require $m=s=2$ and then $k=0$. For $j=1$ the level has size $u\ge m-1$. In all cases $R_*-v\ge m-1$.

Consequently the scalar parameters with a nonzero column dependence have codimension at least $m$, by taking the union over finitely many projective strata. At any fixed nonzero direction $\xi$, evaluating the independent forms $H_{A,j}$ at $\xi$ surjects onto the scalar parameters. Thus the bad condition still has codimension at least $m$. Scaling $\xi$ scales rows and columns by the corresponding powers of the scalar, so the bad directions are projective. The closed incidence over $\mathbf P^{m-1}$ has dimension strictly below the parameter dimension. Hence for a general choice of symbols the matrix has full column rank at every nonzero direction.

## The degree bound

We give the shift argument to specify exactly how discarding rows affects the bound. Write $B=K[\xi_1,\ldots,\xi_m]$. The transpose of $D(H)$ defines a graded map
$$
 \varphi: \bigoplus_j B(-c_j)\longrightarrow\bigoplus_{i=1}^a B(l_i),
$$
where $B(s)_e=B_{s+e}$, the $c_j$ are precisely the listed shifts defining $C$, and the $l_i$ are the column indices with sum $L$ and maximum $k$. In degree $e=e_+$ this is dual to $\mathcal D_{h_+}$ by ordinary differentiation, since every relevant factorial is invertible. Thus it remains to prove surjectivity of $\varphi_e$ when $e\ge E$.

On $P=\mathbf P^{m-1}$ put $\mathcal E=\bigoplus_i\mathcal O_P(l_i)$, and let $\pi:Z=\mathbf P_P(\mathcal E)\to P$ parametrize one-dimensional quotients. Write $\mathcal O_Z(v,t)=\mathcal O_Z(1)^{\otimes v}\otimes\pi^*\mathcal O_P(t)$. The source summands give sections of $\mathcal O_Z(1,c_j)$ with no common zero by full rank in every direction. Their Koszul complex is locally contractible, since some section is a unit in a local trivialization. Twist it by $\mathcal O_Z(1,e)$. Its map from term one to term zero on global sections is $\varphi_e$, by $\pi_*\mathcal O_Z(1)=\mathcal E$ and $\pi_*\mathcal O_Z=\mathcal O_P$. By the long exact sequences for the successive images it is enough to have
$$
 H^{j-1}(Z,\mathcal O_Z(1-j,e-c_I))=0
 \qquad(j\ge2,\ |I|=j,\ c_I=\sum_{i\in I}c_i).
$$
Indeed the obstruction in first cohomology of the image of term two injects successively into higher cohomology of the later images under these vanishings.

For $2\le j\le a$ all fiber cohomology vanishes. For $j\ge a+1$ only fiber degree $a-1$ can contribute and the required group equals
$$
 \bigoplus_{\beta_i\ge1,\ \sum_i\beta_i=j-1}
 H^{j-a}\left(P,\mathcal O_P(e-c_I-\sum_i\beta_i l_i)\right).
$$
These formulas follow by the usual projective-space cohomology calculation over the affine base charts. For negative fiber degree the only surviving Laurent monomials have all exponents negative, namely $z_1^{-\beta_1}\cdots z_a^{-\beta_a}$ in the local frames of the quotient line. Their transition factors give the twists $-\sum_i\beta_i l_i$. With one nonzero fiber row the cohomology is that of the base in the indicated degree. This also covers $a=1$.

Base cohomology vanishes except possibly at $j=a+m-1$. Then $c_I\le C$ and $\sum_i\beta_i l_i\le L+(m-2)k$, so the base twist is at least $1-m$ by $e\ge E$. This kills top cohomology as well, proving surjectivity.

We have obtained both required ranks. The strict dimension inequality at $T_-$ gives a positive quotient piece there. The next piece vanishes, so earlier pieces are positive and all later ones vanish. Since these two tests precede $2D$, the coefficients of the formal series through the first zero are just $N_T-rN_{T-D}$. This proves the stated full series. $\square$


## Uniform fat points in projective space

We record the consequence for point interpolation in characteristic zero. For $s^m$ general points of $\mathbf P^m$ with common multiplicity $\mu\ge1$, put $e=\mu-1$ and
$$
 h_{\rm low}=\min(b-1,2s-1),\qquad h_{\rm high}=\max(b,n-s).
$$
Then the evaluation of degree-$T$ forms to the jets of order $e$ is

* injective for $T\le se+h_{\rm low}$ provided $\mu\ge W(h_{\rm low}-s)$,
* surjective for $T\ge se+h_{\rm high}$ for every $\mu$.

In particular for $m=3$ and $\mu\ge\max(1,\binom s3)$ the scheme has the expected Hilbert function in **every degree**,
$$
 \min\left\{\binom{T+3}{3},\ s^3\binom{\mu+2}{3}\right\}.
$$
For comparison, [L. Evain, Theorem 3](https://arxiv.org/abs/math/0407144) proves emptiness through degree $s\mu$ for general $s^m$ points of multiplicity $\mu$ outside the stated exceptions of that theorem. Here the three-dimensional cutoff for emptiness is $s\mu+s-3$ under the displayed multiplicity bound, and surjectivity starts one degree later. In the plane Evain also treated the full Hilbert function for square counts in [Computing limit linear series with infinitesimal methods](https://arxiv.org/abs/math/0407143).

To prove the two bounds we may test the endpoints separately since injectivity descends and surjectivity ascends. Indeed multiplication by a linear form nonvanishing at every point is invertible on local jets under compatible trivializations. For either endpoint $T=se+h$ take $D=T-e$. The transpose of multiplication by $D$th powers of linear forms is exactly the jet evaluation up to the fixed changes of basis in (3), in coordinates where the coefficient of $X_0$ is normalized to one. The changes of basis can be made for each tuple separately when interpreting the resulting rank. Our deformation (2) stays in powers of linear forms when only order one is used.

At $h=h_{\rm high}$ we have $2h\ge n+s-1$ and there is at most the row order $c=0$ since $h\ge n-s$. Apply the earlier test with $k'=\lfloor(n-h-1)/s\rfloor+1$, either zero or one. The proof uses only $2h\ge n+s-1$, the row count and $h\ge s$. At $h=h_{\rm low}$, the later test applies since $2h<n+s-1$ and $\lfloor h/s\rfloor\le1$. If this floor is zero there is no kernel. Otherwise keep only rows with $c=0$. The argument proving injectivity uses no other rows, so the absence of some higher row summands when $e<c$ is immaterial. Now $L=a=W(h-s)$, $C=0$, $k=1$, and $E=a-1\le e$. These facts prove both endpoint ranks. When $m=3$ the two $h$ values are $2s-3$ and $2s-2$, and $W(s-3)=\binom s3$ by stars and bars, interpreted as zero when $s=2$.
