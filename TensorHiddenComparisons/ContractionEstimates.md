# Rank estimates for pairs of contractions

## Detecting a non-diagonal error by two contractions

Let $k=\mathbf F_q$, $p=1/q$ and $w=p(1-p)$. Consider
$$
 T=\sum_{i=1}^h x_i\otimes y_i\otimes z_i+A+B+C
$$
on $X\otimes Y\otimes Z$, with all three families independent, maximum ambient dimension $n\le h+a$, and
$$
 A\in X_E\otimes Y\otimes Z,\qquad
 B\in X\otimes Y_E\otimes Z,\qquad
 C\in X\otimes Y\otimes Z_E,\qquad
 \max(\dim X_E,\dim Y_E,\dim Z_E)\le a .
$$
All presentations can be hidden. For $s\in X^*$ let $M_s:Z^*\to Y$ denote contraction and put
$$
 R(s,t)=\operatorname{rank}
 \begin{pmatrix}M_s\\ M_t\end{pmatrix}.
$$

Select an index set $J$ such that $(x_i+X_E)_{i\in J}$ is a basis of the span of the diagonal vectors modulo $X_E$. Put $m=|J|\ge h-a$. Extend both families in $Y,Z$ to bases and retain the principal submatrix with indices in $J$. For $f\in X_E^*$ let $A_f$ be the resulting $m$-square matrix of the contraction of $A$ by $f$, and put
$$
 D_f=\min_{L\ \mathrm{diagonal}}\operatorname{rank}(A_f-L).
$$
A bound on $D_f$ implies a bound $D_f+4a$ on the rank distance of the full contraction from the span of all $y_i\otimes z_i$, since at most $2a$ rows and $2a$ columns were removed.

Let $P\le X^*$ restrict onto $X_E^*$ and let $P_0=P\cap X_E^\perp$. Suppose every at most four distinct coordinate evaluations $t\mapsto t(x_i)$, $i\in J$, are independent on $P_0$. Write
$$
 \mu_f(P)=\mathbf E[R(s,t)\mid s|_{X_E}=f,\ t|_{X_E}=0]
$$
for independent uniform $s,t$ in $P$ conditioned as indicated.

**Persistence lemma.** With $c_q=pw/\sqrt{3(1+6w)}$,
$$
 \mu_0(P)\le (1-p^2)m+5a,\qquad
 \mu_f(P)\ge (1-p^2)m+c_q\sqrt{D_f}-4a.
$$
These estimates also hold using two different sampling spaces for $s,t$. In the space for $s$ only individual nonzero coordinate evaluations on its clean subspace are required.

**Proof.** Removing the two error terms $B,C$ changes a stacked rank by at most $4a$. In the clean pair with $f=0$ the diagonal stack on $J$ has expected rank $(1-p^2)m$, and the other diagonal entries add at most $a$. This proves the upper bound.

For the lower bound work on $J$ after removing $B,C$. Write $A_*=A_f$. Choose disjoint sets $U,V\subseteq J$ of equal size $r$ with $A_*[U,V]$ invertible and $r$ as large as possible. Then $D_f\le3r$. Indeed when $r=0$ the matrix is diagonal. Otherwise subtract the rank-$r$ matrix
$$
           A_*[:,V]\, A_*[U,V]^{-1}\, A_*[U,:].
$$
The result is zero on rows $U$ and columns $V$. Every off-diagonal entry with both indices outside $U\cup V$ is zero by maximality, since a nonzero entry would enlarge the invertible block by one row and one column. After a diagonal correction the remaining matrix is supported on rows $V$ or columns $U$, of rank at most $2r$.

For fixed $t$ let
$$
 I=\{i\in J:t(x_i)=0\},\qquad d=\operatorname{rank}A_*[J\setminus I,I].
$$
Deleting rows and columns from the invertible block shows that
$$
 d\ge \max(0,L),\qquad L=|V\cap I|-|U\cap I|.
$$
If $r>0$, four-wise independence yields
$$
 \mathbf E L=0,\quad \mathbf E L^2=2rw,\quad
 \mathbf E L^4\le 2rw+12r^2w^2\le 2r^2w(1+6w).
$$
Indeed expand in the centered indicators with signs. Only fourth powers and paired squares contribute to the fourth moment. By Hölder's inequality
$$
 \mathbf E d\ge\tfrac12\mathbf E|L|
 \ge\frac{(\mathbf E L^2)^{3/2}}{2\sqrt{\mathbf E L^4}}
 \ge \frac{w\sqrt r}{\sqrt{1+6w}} .
$$
The last bound is also true for $r=0$.

The bottom block gives $m-|I|$ pivots on columns outside $I$. In the remaining top block take $d$ pivots using rows outside $I$ and columns $J'\subseteq I$. For the rows and columns indexed by $I\setminus J'$ the resulting square matrix is a fixed matrix plus the diagonal with entries $s(x_i)$. Indeed the pivot block and both off-diagonal rectangles used in this elimination have disjoint row and column indices. In particular the correction is independent of $s$.

The expected rank of this last matrix is at least $(1-p)(|I|-d)$. To see this, use affine coordinates on the fiber of $s$ and form the determinant. Its top term of degree $|I|-d$ is the product of nonzero linear forms by the assumption on individual evaluations. At each point the multiplicity of vanishing is at least the corank, by constant row operations zeroing that many rows at the point. The mean multiplicity of a nonzero polynomial of degree $l$ on a uniform field grid is at most $l/q$. Indeed for the last variable of degree $e$, the leading coefficient has degree at most $l-e$. At a fixed choice of preceding variables expand in their increments. A coefficient at the multiplicity of the leading coefficient gives a univariate polynomial of degree $e$ in the last variable. At each last coordinate the total multiplicity is at most that preceding multiplicity plus the root multiplicity of this univariate polynomial. Average and induct, starting with the univariate root bound.

Thus the mean rank conditional on $t$, before restoring the errors, is at least
$$
            m-|I|+d+(1-p)(|I|-d)=m-p|I|+pd .
$$
Average over $t$ using $\mathbf E|I|=pm$, insert the estimate on $d$ and restore the errors. This proves the lemma. $\square$

## Uniform sampling and the location of large Fourier coefficients

When $s,t$ are sampled in the full space $X^*$ with the same conditioning, the persistence bound improves to
$$
 \mu_f(X^*)\ge (1-p^2)m+\frac{p^2(1-p)}3 D_f -4a .
$$
Indeed the evaluations on $J$ are jointly independent under uniform sampling on $X_E^\perp$. In the proof keep the rows $U\setminus I$ of the invertible block $A_*[U,V]$. Conditional on these rows, choose pivot columns in $V$ giving rank $|U\setminus I|$. Membership in $I$ for each such column is independent of the row choices and has probability $p$. The retained pivot columns stay independent, giving
$$
             \mathbf E d\ge p\mathbf E|U\setminus I|=p(1-p)r.
$$
The rest of the proof is unchanged.

Fix a nontrivial additive character $\chi:k\to\mathbf C^\times$. Write
$$
 \widehat R(x,y)=\mathbf E_{s,t\in X^*}
         R(s,t)\overline{\chi(s(x)+t(y))}.
$$
Then
$$
 |\widehat R(x,y)|\le 3a+1
 \quad\text{if }(x,y)\notin X_E\times X_E.
$$
Suppose $x\notin X_E$. Complete the independent vectors $x_i+X_E$, $i\in J$, to a basis of $X/X_E$. Some coordinate of $x+X_E$ is nonzero. Let $h_*$ be the pullback of that coordinate functional. Translating $s$ by $c h_*$ preserves its restriction to $X_E$ and changes at most one diagonal coefficient in $J$. There are at most $a$ other diagonal terms and the contracted errors from $B,C$ each have rank at most $a$. By the triangle inequality for rank this changes $R(s,t)$ by at most $3a+1$, uniformly for $c\in k$.
 Replace $R(s,t)$ in the coefficient by $R(s,t)-\mathbf E_c R(s+c h_*,t)$. The subtracted term contributes zero by character orthogonality, since $h_*(x)\ne0$. This proves the bound. When $y\notin X_E$ translate $t$ instead.

Let $d_E=\dim X_E$ and $D=\max_f D_f$. If $d_E\ge1$, Fourier inversion on the pair of restrictions gives
$$
 \max_{(x,y)\in (X_E\times X_E)\setminus\{(0,0)\}}
 |\widehat R(x,y)|
 \ \ge\
 \frac{p^2(1-p)D/3-9a}{2(q^{2d_E}-1)} .
$$
Indeed $\mu_f(X^*)-\mu_0(X^*)$ is the sum of
$\widehat R(x,y)(\chi(f(x))-1)$ over these frequencies. Apply the preceding lower and upper bounds at a maximizing $f$. This estimate is useful when the right side exceeds the bound for frequencies outside $X_E\times X_E$.

## A rank bound from coordinatewise products

Let $U,V$ be disjoint sets of size $r\ge1$, let $A$ be an invertible matrix with rows $U$ and columns $V$ over $k=\mathbf F_q$, and let $G\le k^{U\cup V}$. Write $G^l$ for the span of coordinatewise products of $l$ members of $G$. For uniform $z\in G$ put $I=\{i:z_i=0\}$ and define
$$
 \delta(z)=\operatorname{rank} A[U\setminus I,V\cap I]
          +\operatorname{rank} A[U\cap I,V\setminus I].
$$

**Lemma.** If $G^l=k^{U\cup V}$ for $l\ge1$, then
$$
          \mathbf E\delta(z)
         \ \ge\ \frac r q\frac{2^{1/l}-1}{2^{1/l}+1}
         \ \ge\ \frac{r\log 2}{3ql}.
$$
In particular the bound holds with
$$
                   l=\left\lceil\log_{q/(q-1)}(2r)\right\rceil
$$
when any two coordinate evaluations are independent on $G$.

To see the last assertion, fix one coordinate and take $l$ independent members of $G$ conditioned on value one at this coordinate. The expected number of other coordinates where their product is nonzero is $(2r-1)(1-1/q)^l<1$. Some product therefore gives the desired coordinate vector.

### A subspace growth argument

We give the needed linear form of the Plünnecke argument, related to [dimension estimates for products of subspaces](https://arxiv.org/abs/1109.0134). Here the algebra may have zero divisors. In a finite-dimensional commutative algebra over a field, write $BC$ for the span of all products with factors in the respective subspaces. Fix a subspace $B$ and a nonzero subspace $C$. Take $S\le C$ nonzero minimizing
$$
                           \lambda=\frac{\dim BS}{\dim S}.
$$
Then $\dim B^l S\le\lambda^l\dim S$ for all positive integers $l$.

Indeed for any subspace with basis $b_1,\ldots,b_h$, compare the successive sums of $b_i S$ and of $b_i B S$. Set
$$
                 S_i=\{v\in S:b_i v\in\sum_{j<i}b_j S\}.
$$
Adding $b_i S$ increases the dimension by exactly $\dim S-\dim S_i$. Adding $b_i BS$ increases it by at most $\dim BS-\dim B S_i$, since $b_i B S_i$ is already contained in the preceding sum by commutativity. By minimality this is at most $\lambda(\dim S-\dim S_i)$. Summing and applying the comparison to the subspace $B^{l-1}$ gives the claim by induction.

### Proof of the rank bound

Use basis coordinates on $G$ and let $z$ now denote the generic member over the field $K$ of rational functions in those coordinates. Consider
$$
 H(z)=\operatorname{diag}(z_U^{q-1})A-
                    A\operatorname{diag}(z_V^{q-1}),
$$
where powers are coordinatewise. For a $k$-point its rank is exactly $\delta(z)$ by the two off-diagonal blocks. Write $d$ for its rank over $K$. A nonzero order-$d$ minor has degree at most $(q-1)d$ and at any $k$-point has multiplicity at least $d-\delta(z)$. The grid multiplicity bound from the persistence proof gives $\mathbf E\delta(z)\ge d/q$.

We show $d\ge r(2^{1/l}-1)/(2^{1/l}+1)$. We can suppose $d<r$. Put $N=\ker H(z)$ and $W=\operatorname{im} H(z)$ over $K$. Every directional derivative of $H$ sends $N$ into $W$. Indeed for any direction $s\in G$, $H(z+t s)$ has rank at most $d$ over $K(t)$ by the vanishing of all larger minors. Use constant row and column operations over $K$ reducing $H(z)$ to an identity block and a zero block. The coefficient of $t$ in each minor adjoining one row and column to the identity block gives the corresponding entry of the lower right block of the derivative, so that block vanishes.

As $q-1\ne0$ in $K$, it follows that
$$
       (\operatorname{diag}(b_U)A-A\operatorname{diag}(b_V))N
                  \subseteq W
       \qquad\text{for all } b\in B=z^{q-2}(G\otimes_k K).
$$
Every coordinate of the generic $z$ is nonzero because $G^l$ is full. Thus $B^l=K^{U\cup V}$.

Take $C=\{(Av,v):v\in N\}$. Its dimension is $r-d$. The map $(u,v)\mapsto u-Av$ has kernel of dimension $r$ and sends $B C$ into $W$ by the preceding inclusion. Hence $\dim B C\le r+d$. The subspace growth argument supplies a nonzero $S\le C$ with
$$
             \dim B^l S\le
                   \left(\frac{r+d}{r-d}\right)^l\dim S .
$$
On the other hand $B^l S$ is the entire coordinate space supported on the union of the supports of $S$. The projections of $S$ on each of the two blocks are injective since $A$ is invertible. Thus its support contains at least $\dim S$ coordinates from each block. The resulting inequality $2\le((r+d)/(r-d))^l$ gives the desired estimate. The final numerical bound follows from $2^{1/l}-1\ge(\log 2)/l$ and $2^{1/l}+1\le3$. $\square$

### Application to the two-contraction statistic

In the persistence lemma replace $R(s,t)$ by
$$
      R_+(s,t)=R(s,t)+\operatorname{rank}[\,M_s\ \ M_t\,].
$$
Use the same conditioning and let $\mu_f^+$ be the corresponding conditional mean. Suppose only pairwise independence of the coordinate evaluations of $t$ on the clean sampling space and individually nonzero coordinate evaluations on the clean sampling space for $s$. Then
$$
 \begin{aligned}
 \mu_0^+ &\le 2(1-p^2)m+10a,\\
 \mu_f^+ &\ge 2(1-p^2)m-8a+
          \frac{D_f\log 2}{9q^2 l},
 \qquad l=\left\lceil\log_{q/(q-1)}(2\max(1,D_f))\right\rceil .
 \end{aligned}
$$
Indeed take the maximal disjoint invertible block of $A_f$ from that proof. Its size $r$ satisfies $D_f/3\le r\le D_f$, the upper bound following because any diagonal correction leaves the block unchanged. For $r=0$ the extra term vanishes. Otherwise apply the lemma to the restriction of the clean sampling space to the $2r$ selected coordinates. Apply the pivot and multiplicity estimate once to the original matrices and once to their transposes. The two off-diagonal pivot counts together are at least $\delta(z)$ for this block. The resulting gain is at least $p\mathbf E\delta(z)$, which proves the lower bound. The upper bound for the clean pair follows as before. If a smaller positive $l$ suffices to give full coordinatewise products on the selected block, the same conclusion holds with that $l$.

## Deterministic Fourier estimation when the first error is close to diagonal

Under the presentation of the persistence lemma suppose a bound $D\ge\max_f D_f$ is supplied. Then the entire Fourier table of $R$ to absolute error $\epsilon$, including the guarantee on omitted entries, can be obtained deterministically in time
$$
       q^{O_q((a+D+1+\log(1/\epsilon))^4)}(n+1)^{O_q(1)}
       \qquad (0<\epsilon\le 1/2).
$$
No hidden coordinates, error spaces, diagonal corrections or rank factorizations are supplied. In particular a bound $D=q^{O_q(a+1)}$ suffices for deterministic fixed-parameter tractability of this step. The bound has a larger dependence on $a$ than in the randomized construction.

### A linear decision tree for the correction to diagonal rank

We first describe a decision tree for analysis. Write $s,t$ for the two contraction labels and $w=(s,t)$. Read both restrictions to $X_E$ by at most $2a$ field-valued linear queries. Use the hidden $Y,Z$ bases, pad with zeros to $n$ rows and columns in each matrix, and group corresponding rows into pairs. On each branch the stacked matrix has the form
$$
    M(w)=\operatorname{diag}(d_1,\ldots,d_n)+U(w)V(w)^{\mathsf T},
    \qquad d_i\in k^2,
$$
where the diagonal has one two-entry block in each column. For $i\in J$ the block is $(s(x_i),t(x_i))^{\mathsf T}$ plus a constant vector determined by the restrictions. Every other block is zero. Conditional on the restrictions, the $2m$ entries of the $J$ blocks are independent uniform field elements.

The matrices $U,V$ have $r=2D+14a+1$ columns and affine entries on the branch. Indeed, retain diagonal corrections on the principal block for the two fixed contractions of $A$. Each remaining fixed contraction has rank at most $D+4a$ after restoring the omitted rows and columns. The omitted diagonal terms cost at most $a$ further rank-one terms per matrix. Each contraction of $B$ or $C$ is a sum of at most $a$ rank-one matrices with one side fixed and the other linear. Embed these factorizations into the stacked matrix and pad with zero columns.

Put $W_0(w)=|\{i:d_i\ne0\}|$. We have $|R-W_0|\le r$. We show that outside an overflow event of probability at most $\delta$, the correction $R-W_0$ is computed exactly by a linear decision tree of depth
$$
                   O_q((r+\log(1/\delta))^4).
$$
The overflow indicator is computed by the same tree. All probabilities in the analysis of this tree are for uniform $w$. A linear read means an affine form in $w$ selected using only earlier answers. Thus at each reachable node the conditional distribution is uniform on an affine space $L$.

Write $U_i$ for row pair $i$ of $U$ and $v_i$ for the transpose of row $i$ of $V$. For a vector $z$ in the kernel put $u=V^{\mathsf T}z$. The equations are
$$
              d_i z_i=-U_i u,\qquad u=\sum_i v_i z_i .
$$

Start with $K=k^r$. Whenever possible choose an index $i$, a vector $u_0\in K$ and a point in $L$ witnessing $U_i u_0\notin k d_i$. Read $d_i,U_i$ and impose $U_i u\in k d_i$ on $K$ at the values just read. Use fixed tie breaking throughout. With conditional probability at least $q^{-4}$ this strictly shrinks $K$, since a witnessing value of the four affine coordinates $(d_i,U_i u_0)$ has at least that probability. When no witness exists, $K$ is exactly the set satisfying all row-pair compatibility conditions for every remaining input in $L$.

Start a second scan with $W=0$. Whenever possible choose an index $i$ and a point in $L$ witnessing $d_i=0$ and $v_i\notin W$. Read $d_i,v_i$ and adjoin $v_i$ to $W$ if $d_i=0$. The conditional probability of strict growth is at least $q^{-3}$, by considering the two entries of $d_i$ together with one linear functional on $v_i$ vanishing on $W$ and nonzero at the witness. At termination $W$ is the exact span of the $v_i$ on the zero blocks.

Allow each scan
$$
         l=\left\lceil16q^4(r+1+\log(2/\delta))\right\rceil
$$
steps. Declare overflow if another step is required. Each scan has at most $r$ strict changes. Extending its success indicators by ones after termination gives a sum stochastically dominating $\operatorname{Bin}(l,q^{-4})$ by coupling each step to a fresh uniform random number. The binomial lower tail bound gives overflow probability at most $\delta/2$ for each scan.

On the remaining affine space $L$ after the scans consider each $i$ for which $d_i$ ranges over all of $k^2$. For each $u\in K$ the affine map $U_i u$ vanishes on the fiber $d_i=0$. Hence it factors linearly through $d_i$. The induced linear endomorphism of $k^2$ preserves every line, so it is scalar, as seen by applying it to two basis vectors and their sum. Thus there is a fixed linear form $c_i$ on $K$ with
$$
                      -U_i u=d_i c_i(u)
$$
throughout $L$. Linearity in $u$ follows by evaluation at any point with $d_i\ne0$.

The number of remaining indices is at most $2a+(4+3r)l$. Indeed $n-m\le2a$. For each exceptional $i\in J$ an additional nonzero linear equation in its two coordinates holds on $L$. These equations are independent modulo the original restrictions because the $2m$ coordinates are jointly independent there. The two scans made at most $(4+3r)l$ further reads. Read $d_i,U_i$ on these remaining indices, and take $c_i$ to give the forced value of $z_i$ on a nonzero block and to be zero on a zero block.

Now read the at most $r^2$ entries of the map $u\mapsto\sum_i v_i c_i(u)$ on $K$. They are affine in $w$ because the $c_i$ are already fixed. Form
$$
            K'=\{u\in K:u-\sum_i v_i c_i(u)\in W\}.
$$
For every such $u$ the possible $z$ form an affine space of dimension $n-W_0-\dim W$, by freely adjusting the zero-block coordinates subject to their vector sum. Each $z$ determines $u$. Rank-nullity therefore gives
$$
                         R-W_0=\dim W-\dim K'.
$$
This completes the decision tree and proves the depth bound.

### Recovering frequencies without knowing the tree

Set $\delta=\epsilon/(100r)$. Replace the correction by zero on overflow and write $G$ for the resulting approximation to $R$, including $W_0$. Thus $|G-R|$ is bounded pointwise by $r$ times the overflow indicator.

Let $D_*$ be an explicit integer upper bound on the tree depth, for instance
$$
    D_*=2a+(4+3r)l+(2+2r)(2a+(4+3r)l)+r^2.
$$
There is an unknown set $\mathcal B$ of at most
$$
                  B=q^{2D_*}+1+n q^{2a+2}
$$
frequencies containing the Fourier support of $G$ and the overflow indicator. Indeed there are at most $q^{D_*}$ leaves and each is an affine subspace of codimension at most $D_*$. Its indicator has Fourier support of size at most $q^{D_*}$ by character orthogonality. Each term of $W_0$ depends only on the two original restrictions and the two evaluations at $x_i$, so its Fourier support has size at most $q^{2a+2}$. Include zero in $\mathcal B$.

Use visible coordinates on the label pair space of dimension $N=2\dim X$, with $N\ge1$ since the other case is immediate. Choose an extension $E/k$ of smallest size larger than $8NB^2$. For each $\beta\in E$ restrict the labels by
$$
      U_\beta(\alpha)=\big(\operatorname{Tr}_{E/k}(\alpha\beta^j)\big)_{0\le j<N},
                 \qquad \alpha\in E.
$$
For more than three quarters of the choices of $\beta$, the induced dual map is injective on $\mathcal B$. Indeed for any nonzero difference the failure means a fixed nonzero polynomial of degree less than $N$ vanishes at $\beta$, by nondegeneracy of the trace pairing. Take the union bound on the pairs.

For a good $\beta$ and **every** translate $b+U_\beta(\alpha)$, the overflow probability is unchanged, as the zero frequency is separated from all other frequencies of its indicator. Thus replacing $G$ by $R$ changes any restricted Fourier coefficient on any translate by at most $r\delta$. The same bound holds on the unrestricted space. Moreover each restricted coefficient of $G$ is either zero or precisely one coefficient $\widehat G(v)$ multiplied by $\chi(v(b))$, by injectivity on $\mathcal B$.

Compute all restricted coefficients of $R$ by enumeration, using the zero translate and all translates by $c e_i$ for each basis vector $e_i$ and $c\in k$. Each coefficient can be computed to accuracy at most $\epsilon/100$ using polynomial bit precision, since the field is fixed and ranks are bounded by $n$. Retain restricted frequencies whose zero-translate estimate has magnitude greater than $\epsilon/2$. For each retained frequency and each $i$ take the normalized Fourier transform in $c$ of the corresponding estimates. On a good restriction the unique largest magnitude occurs at $v(e_i)$, since that term has magnitude at least $\epsilon/2-4\epsilon/100$ and the errors are at most $2\epsilon/100$ plus rounding of this last transform. Recover $v$ coordinate by coordinate.

Associate to each recovered frequency the estimate on the zero translate and take the other entries to be zero. On ambiguous restrictions make arbitrary choices within the stated list sizes. On a good restriction each recovered value is within $3\epsilon/100$ of the true coefficient. An unrecovered frequency has true magnitude at most $\epsilon/2+3\epsilon/100$. Taking coordinatewise medians of the real and imaginary parts over $\beta$ therefore gives simultaneous error less than $\epsilon$, including for omitted entries. Only the union of the recovered lists needs to be stored. The extension and all enumerations cost polynomial time in $n,B,1/\epsilon$ by trial division for an irreducible polynomial. This proves the asserted deterministic bound. $\square$
