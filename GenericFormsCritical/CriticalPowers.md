# Powers of general forms at the critical count

Let $m\ge2$, $R=K[X_0,\ldots,X_m]$ and $N_j=\binom{j+m}{m}$ for $j\ge0$, zero otherwise. Write
$$
 h_0=\lfloor m/2\rfloor,\qquad b=h_0+1,\qquad
 k=\lfloor h_0/2\rfloor,\qquad k'=\lfloor(m+1)/4\rfloor .
$$

**Theorem.** Let $D\ge D_*(m)$ as specified below. Assume $K$ infinite of characteristic zero or of prime characteristic greater than $2D-h_0$. Take $2^m$ pairs of positive integers $(d_i,p_i)$ satisfying
$$
 p_i d_i=D,\qquad d_i\ge \max(1,k').
$$
For general $f_i\in R_{d_i}$ put $F_i=f_i^{p_i}$. The map
$$
 M_T: \bigoplus_{i=1}^{2^m} R_{T-D}\longrightarrow R_T,
 \qquad (g_i)\longmapsto\sum_i F_i g_i
$$
is injective through $T=2D-b$ and surjective from $T=2D-h_0$ onwards. The first zero occurs at $2D-h_0$, and
$$
 H_{R/(F_i)}(z)=\left[\frac{(1-z^D)^{2^m}}{(1-z)^{m+1}}\right]_+,
$$
where truncation starts at the first nonpositive coefficient. In particular this gives the **full** series comparison in [L. Nicklasson, Conjecture 2](https://arxiv.org/abs/1502.06762) for a common base degree and exponent in this range. Taking all $p_i=1$ gives the unrestricted comparison. For $r\le2^m$ generators meeting the same conditions the injectivity assertion persists by deleting summands. For $r\ge2^m$ the surjectivity assertion persists by retaining $2^m$ summands. These one-sided statements alone do not determine the entire series away from the critical count.

For $m=2,3$ take $D_*(m)=2$. For $m\ge4$ put
$$
 W(t)=\sum_{0\le j\le t}\binom mj,\qquad
 a=\sum_{l=1}^k W(h_0-2l),\qquad L=\sum_{l=1}^k l W(h_0-2l).
$$
Let $C$ be the sum of the largest $a+m-1$ entries, or all entries if fewer, in the list with $W(m-h_0-1-2c)$ copies of $c$ for $0\le c<k$. Set
$$
 E=C+L+(m-2)k-m+1,\qquad
 D_*(m)=\max\left\{b,\ h_0+E,\ b+\left\lfloor\frac{m-b-1}{2}\right\rfloor\right\}.
$$

| $m$ | Variables | Generators | Minimum base degree | $D_*(m)$ |
|---:|---:|---:|---:|---:|
| 2 | 3 | 4 | 1 | 2 |
| 3 | 4 | 8 | 1 | 2 |
| 4 | 5 | 16 | 1 | 3 |
| 5 | 6 | 32 | 1 | 3 |
| 6 | 7 | 64 | 1 | 9 |
| 7 | 8 | 128 | 2 | 10 |

**Relation to prior work.** D. Ganz, [Fröberg’s Conjecture in Large Degree](https://hexagonmath.org/pdf/2612.06320v1), Theorem 10.1 and equation (44), gives the critical count for unrestricted forms for $m\ge4$. Its sign configuration uses the power construction of [Fröberg, Ottaviani and Shapiro](https://arxiv.org/abs/1112.1371). We use the first variation of Ganz, equation (32), Proposition 12.2 and Corollary 12.3. The original directions up to order $\lfloor(m-1)/2\rfloor$ already lift to powers with base degree at least that number. We shorten the list of directions by studying the Fourier equations modulo a power of an auxiliary variable. This requires nested supports of the successive coefficients. It also shortens the list of shifts in the degree bound. We include the argument in full.

## First variations inside powers

Work over an algebraic closure. Both ranks are open conditions by minors. It suffices to exhibit each separately in its stated degree, since injectivity descends by multiplying a relation by a monomial, and surjectivity persists by generation in degree one. A finite intersection of these nonempty open conditions gives the claim over the infinite ground field.

Index the pairs by $\sigma\in G=\{-1,1\}^m$ and set $L_\sigma=X_0+\sum_j\sigma_j X_j$. For independently chosen homogeneous forms $Q_{\sigma,j}$ in $X'=(X_1,\ldots,X_m)$ of degree $j$, and parameters $t,z$, take
$$
 f_\sigma(t,z)=L_\sigma^{d_\sigma}+
 \frac{t}{p_\sigma}\sum_{j=1}^{k'}z^j L_\sigma^{d_\sigma-j}Q_{\sigma,j}.
$$
This is allowed since $d_\sigma\ge k'$ and $p_\sigma\le D$ is invertible. Consequently
$$
 F_\sigma(t,z)= L_\sigma^D+
 t\sum_{j=1}^{k'} z^j L_\sigma^{D-j}Q_{\sigma,j}+O(t^2). \tag{1}
$$
Only this first variation is needed. Indeed for a matrix $A+tB+O(t^2)$ over $K(z)$, an induced map $\ker A\to\operatorname{coker}A$ of rank $u$ gives rank at least $\operatorname{rank}A+u$ over $K(z,t)$. In bases with $A$ an identity block and zero elsewhere, border the identity block by rows and columns of a nonsingular minor of the induced map. The coefficient of $t^u$ of the resulting determinant is that minor.

For $h=b$ or $h_0$ set $T=2D-h$, $e=D-h$. Use the transpose of $M_T$ and pair forms with dual forms by constant-coefficient differentiation. The factorials through $T$ are units. Identify dual degree-$T$ forms with polynomials $f(y)$ of degree at most $T$ by dehomogenizing at $Y_0=1$. For each $\sigma$ use the fixed basis $(X')^\alpha L_\sigma^{e-|\alpha|}$ of $R_e$, $|\alpha|\le e$. For a generator $L_\sigma^{D-j}Q$ with $Q$ homogeneous of degree $j$ in $X'$, the output at coordinate $\alpha$, divided by $(T-|\alpha|)!\alpha!$, equals
$$
 \frac{(T-|\alpha|-j)!}{(T-|\alpha|)!}
 \frac{\partial_y^\alpha Q(\partial_y) f(\sigma)}{\alpha!}.
 \tag{2}
$$
Indeed the remaining power of $L_\sigma(\partial_Y)$ evaluates the remaining homogeneous polynomial at $(1,\sigma)$ times its degree factorial by the multinomial formula. At $j=0$, $Q=1$, these are Taylor coefficients at $\sigma$ through order $e$.

Use the local coordinates $u_i=y_i^2-1$ at $y=\sigma+v$. The change is invertible in truncated power series since $u_i=2\sigma_i v_i+v_i^2$. For $S\subseteq[m]$ write $\chi_S(\sigma)=\prod_{i\in S}\sigma_i$ and $y^S=\prod_{i\in S}y_i$. Separating parities gives the unique decomposition
$$
 f(y)=\sum_S y^S f_S(u),\qquad
 \deg f_S\le e+\lfloor(h-|S|)/2\rfloor .
$$
Indeed the degree bound before translation in the squares is $\lfloor(T-|S|)/2\rfloor$. Take the sign Fourier transform with coefficients $2^{-m}\chi_J(\sigma)$ on the jets and divide component $J$ by the unit $\prod_{j\in J}(1+u_j)^{1/2}$, with roots of constant term one obtained recursively. Orthogonality of characters makes the transpose at $t=0$ a direct sum of truncations $f_J\mapsto (f_J)_{\le e}$.

Writing $P_v=K[u_1,\ldots,u_m]_v$, its kernel and cokernel are therefore
$$
 \mathcal K_h=\bigoplus_{l\ge1,\,|S|\le h-2l}P_{e+l},
 \qquad
 \mathcal C_h=\bigoplus_{c\ge0,\,|J|\ge h+1+2c}P_{e-c}.
$$
The bounds on $D$ ensure $e\ge0$ and $e\ge\lfloor(m-h-1)/2\rfloor$ for both choices of $h$. In particular $N_T-2^m N_e=\dim\mathcal K_h-\dim\mathcal C_h$.

Define independent symbols for $1\le j\le k'$ by
$$
 H_{A,j}(\xi)=2^{-m}\sum_\sigma\chi_A(\sigma)
 Q_{\sigma,j}(2\sigma_1\xi_1,\ldots,2\sigma_m\xi_m),
$$
and set all other symbols to zero. The changes of variables and Fourier transform are invertible. The block of the induced first variation from $(S,l)$ to $(J,c)$ is divisible by $z^{l+c}$ and the coefficient there is
$$
 \frac{(D-l)!}{(D+c)!}\,
 H_{J\triangle S,l+c}(\partial_u).
$$
Indeed the input $y^SP(u)$ with $P\in P_{e+l}$ begins at order $e+l$ with $\chi_S(\sigma)P(2\sigma_i v_i)$. In (2) for output orders at most $e-c$ nothing contributes for $j<l+c$. At equality only order $e-c$ and the initial input term contribute, so the factorial ratio is the indicated scalar. Substituting $v_i=u_i/(2\sigma_i)$ at leading order gives the displayed differentiation operator after Fourier transformation. Higher coordinate terms and the unit division cannot affect this first nonzero order.

Divide columns by $z^l(D-l)!$ and multiply rows by $(D+c)!/z^c$. The resulting matrix is regular at zero and specializes there to
$$
 \mathcal D_h=\big(H_{J\triangle S,l+c}(\partial_u)\big)_{(J,c),(S,l)}.
$$
By the minor argument it suffices for this operator to be onto at $h=b$ and injective at $h=h_0$, taking transposes into account.

## The earlier test

Set $h=b$. Use only $H_{[m],j}=a_j\xi_1^j$ with $a_j=0$ for $j>k'$. This pairs $S$ only with its complement. For $s=|S|$ the numbers of column and row labels in this pair are respectively
$$
 a(s)=\max(0,\lfloor(h-s)/2\rfloor),\qquad
 b(s)=\max(0,\lfloor(m+1-h-s)/2\rfloor).
$$
We have $a(s)\ge b(s)$ and $b(s)\le k'$. In divided monomial bases fix the exponents on $u_2,\ldots,u_m$ with sum $w$. If any rows occur then $w\le e$, so all columns occur and the rows are $c=0,\ldots,v-1$ for some $v\le b(s)$. The first $v$ columns give the square matrix $(a_{l+c})_{0\le c<v,\ 1\le l\le v}$. Its determinant is a nonzero polynomial because specializing only $a_v$ to one and all other parameters to zero gives an antidiagonal permutation matrix. The product of the required determinants is nonzero, proving surjectivity at one choice.

Moreover each row summand of degree $e-c$ has a distinct strictly larger column summand of degree $e+c+1$ over the complement. If there are no rows, there is still a column over the empty set since $b\ge2$. Hence $N_T>2^m N_e$. For $m=2,3$ the later test is automatic since $h_0=1$ gives zero kernel. In the rest assume $m\ge4$.

## The later test with truncated symbols

Take $h=h_0$, set $H_{A,j}=0$ for $j>k$ and discard all rows with $c\ge k$, which are zero. The matrix of forms
$$
 D(H)(\xi)=\big(H_{J\triangle S,l+c}(\xi)\big)_{(J,c),(S,l)}
$$
has $a$ columns. We show that it has full column rank at every nonzero $\xi$ for a general choice of the symbols.

At one fixed nonzero $\xi$ the symbols of orders $1,\ldots,k$ evaluate to independent scalar parameters $x_{A,j}$ because each individual evaluation is onto. For a nonzero column dependence vector $\lambda=(\lambda_{S,l})$ put
$$
 A_l(\sigma)=\sum_{|S|\le h-2l}\lambda_{S,l}\chi_S(\sigma),\qquad
 U_l=\bigcup_{v=1}^l\operatorname{supp} A_v .
$$
For $U\subseteq G$, denote by $w_j(U)$ the rank on $U$ of all characters with index size at most $j$. Fix a chain $U_1\subseteq\cdots\subseteq U_k$. The dimension of the corresponding projective stratum is at most $v-1$, where
$$
 v=\sum_{l=1}^k (|U_l|-w_{m-h+2l-1}(U_l)).
$$
Indeed $A_l$ is supported on $U_l$ and must be orthogonal under the ordinary bilinear sum to all characters of weight $>h-2l$. Multiplication by the full character changes their weights to at most $m-h+2l-1$ without changing their rank on $U_l$. Fourier inversion identifies the coefficient vector with these functions.

For a fixed dependence vector on this stratum the equations $D(x)\lambda=0$ have rank
$$
 R_*=\sum_{l=1}^k w_{m-h-1-2(k-l)}(U_l). \tag{3}
$$
To see this, take weights $\beta_{J,c}$ on the equations and put $B_c(\sigma)=\sum_{|J|\ge h+1+2c}\beta_{J,c}\chi_J(\sigma)$. Their weighted sum vanishes identically in the scalar parameters exactly when
$$
 \Big(\sum_{l=1}^k A_l(\sigma)z^l\Big)
 \Big(\sum_{c=0}^{k-1}B_c(\sigma)z^c\Big)
 =0\pmod {z^{k+1}}\qquad(\sigma\in G).
$$
Indeed the character coefficient at $A$ and order $j$ of the product is the coefficient of $x_{A,j}$. At a given sign the order of the first factor is the first $l$ with $\sigma\in U_l$, or infinite if none. Thus precisely the restrictions $B_c|_{U_{k-c}}=0$ are required. Complementing character indices as above and summing the restriction ranks gives (3).

We need a uniform excess of equations over parameters. Use a fixed degree-compatible monomial order in $m$ variables. For each $U_l$ retain each monomial whose restriction is independent of its predecessors. Every multiple of a rejected monomial is rejected by multiplying its expression in earlier monomials. Since squares equal one on signs, retained monomials form a downset $\mathcal A_l$ of squarefree monomials, viewed as subsets. Its cardinality is $|U_l|$ by character completeness. Furthermore $\mathcal A_l\subseteq\mathcal A_{l+1}$, since any dependence on a larger set restricts to a dependence on a smaller one.

Write $n_{l,j}$ for the number of size-$j$ members. Then $w_j(U_l)=\sum_{i\le j}n_{l,i}$. Counting adjacent inclusions gives $(j+1)n_{l,j+1}\le(m-j)n_{l,j}$, so $n_{l,m-j}\le n_{l,j}$ for $j\le m/2$ by binomial symmetry. Reflecting the upper levels gives
$$
 v\le\sum_{l=1}^k w_{h-2l}(U_l)
 \le\sum_{l=1}^k w_{h-2(k+1-l)}(U_l).
$$
The last step rearranges degree thresholds into increasing order. Indeed for $u<v'$ the difference $w_{v'}(U_l)-w_u(U_l)$ is nondecreasing in $l$ by nestedness, so swapping an inverted pair cannot decrease the sum.

For each $l$ the threshold in (3) exceeds the rearranged threshold by $m-2h+1\ge1$. Thus $R_*-v\ge n_{k,m-h-1}$. A nonempty stratum has $v>0$, so some $\mathcal A_l$, hence $\mathcal A_k$, contains a set of size at least $m-h+2$. Its subsets show that
$$
 R_*-v\ge \binom{m-h+2}{3}\ge m-1,
$$
where $m-h=\lceil m/2\rceil\ge2$. This is the point of tracking the successive supports.

Consequently for fixed $\xi$ the incidence of scalar parameters with projective dependences has codimension at least $m$ after projection to parameter space. There are only finitely many chains and each costs $R_*$ equations with at most $v-1$ projective parameters. Pulling back by evaluation preserves codimension. Scaling $\xi$ by a nonzero scalar scales each row by its $c$th power and each column by its $l$th power, so the bad directions are projective. The union over dimension $m-1$ is still contained in a proper closed subset of symbol space, by projectivity and the dimension bound. This proves the full rank assertion.

## The degree bound

We give the shift argument to specify exactly how discarding rows affects the bound. Write $B=K[\xi_1,\ldots,\xi_m]$. The transpose of $D(H)$ defines a graded map
$$
 \varphi: \bigoplus_j B(-c_j)\longrightarrow\bigoplus_{i=1}^a B(l_i),
$$
where $B(s)_e=B_{s+e}$, the $c_j$ are precisely the listed shifts defining $C$, and the $l_i$ are the column indices with sum $L$ and maximum $k$. In degree $e=D-h_0$ this is dual to $\mathcal D_{h_0}$ by ordinary differentiation, since every relevant factorial is invertible. Thus it remains to prove surjectivity of $\varphi_e$ when $e\ge E$.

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

We have obtained both required ranks. The strict dimension inequality at $2D-b$ gives a positive quotient piece there. The next piece vanishes, so earlier pieces are positive and all later ones vanish. Since these two tests precede $2D$, the coefficients of the formal series through the first zero are just $N_T-2^mN_{T-D}$. This proves the stated full series. $\square$

For $m=4,5$ the later test uses one column with $l=1$, and for $m=6,7$ it uses $m+1$ columns with $l=1$. In all four cases the retained row shifts are zero, giving the thresholds in the table. For $m=4,5$, $D=2$ also gives the full truncated series, with first zero already at two. Indeed there are at least as many generators as quadrics and the squares of the coordinate forms and of pairwise sums span all quadrics in characteristic different from two. Each square can also be specialized from an unrestricted quadric.
