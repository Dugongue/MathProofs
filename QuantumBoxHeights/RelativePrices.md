# Simultaneous relative tensor prices and four-point gaps

Let $K$ be any field, and fix $d\ge2$ parties. All tensors are finite dimensional over $K$. Write $AB$ for the grouped tensor product, $\Delta_m$ for the shared diagonal of size $m$, and $1$ for $\Delta_1$. An ordinary spectral point $f$ takes nonnegative real values, sends $0,1$ to $0,1$, adds on direct sums, multiplies on products and is monotone under arbitrary local linear maps. Such points exist, for instance matrix rank across a fixed bipartition. Every point satisfies
$$
 1\le f(A)\le\operatorname{rank}(A) \quad(A\ne0),
$$
by selecting one entry and decomposing into pure tensors. Folding direct sums gives subadditivity for ordinary sums.

We give a sum-of-images interpretation of the largest simultaneous **relative** gain. There are no auxiliary shared diagonals in the criterion. An application is the strict four-point condition from the anonymous project *gln*, [Functional.lean, lines 244–246](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/Functional.lean#L244-L246). The interpretation is exact for ordinary tensor spectra, and gives the same criterion for a class of weighted box spectra described in Section 4.

## 1. A finite certificate for simultaneous inequalities

Take any family of ordered pairs $(A_i,B_i)$ of nonzero tensors and real numbers $\lambda_i\ge1$, at least one strictly larger than one. Indices used in a product are always finitely supported. For integer vectors $k\ge0$ use the notation $A^k=\prod_i A_i^{k_i}$, and similarly for $B$ and $\lambda$.

**Relative criterion.** A single spectral point $f$ with
$$
 f(A_i)\ge\lambda_i f(B_i) \qquad\text{for every } i
 \tag{1}
$$
exists if and only if every finite identity
$$
 A^k=\sum_j M_j\big(A^{k-u_j} B^{u_j}\big),
 \qquad 0\le u_j\le k
 \tag{2}
$$
satisfies
$$
 \sum_j \lambda^{-u_j}\ge 1 .
 \tag{3}
$$
Here $M_j$ is any product of local linear maps, with target the shape on the left. Different terms may replace different numbers and different kinds of factors. There is no dependence on heights, border degenerations or choices of bases.

Necessity follows by applying $f$ and dividing by $f(A^k)$. Crucially, the replacements are permitted on only **part** of the available product. This permits a converse using a function on all tensors and forces the correct exponent on the shared diagonals after a final renormalization.

## 2. Proof of the relative criterion

Assume (3). Define
$$
 p(T)=\inf\left\{\sum_j\lambda^{-u_j}:
 T A^k=\sum_j M_j(A^{k-u_j}B^{u_j}),\quad 0\le u_j\le k\right\}.
$$
Allow the empty sum for zero. This function is finite by taking $k=0$ and expanding $T$ into pure tensors. It has $p(1)=1$ by assumption. It is monotone under local maps by composition, and invariant under reordering products. Multiplying two identities gives submultiplicativity. Increasing $k$ coordinatewise is always allowed, by adjoining untouched $A$ factors on both sides. Thus two identities can be brought to the same $k$, proving subadditivity for ordinary sums.

Most importantly,
$$
 \lambda_i p(TB_i)\le p(TA_i)\qquad\text{for every }T .
 \tag{4}
$$
Indeed multiply an identity for $TA_i$ by $B_i$. Regard the displayed $A_i$ in the target as part of $A^{k+e_i}$, where $e_i$ is the $i$-th unit vector, and increase every $u_j$ by $e_i$. This divides every cost by $\lambda_i$.

Take a pointwise minimal nonnegative function $q\le p$ normalized at $1$, monotone, subadditive for ordinary sums, submultiplicative, and satisfying (4) in place of $p$. Such a function exists by Zorn's lemma. Pointwise infima of descending chains retain these properties, using that two infima can be approximated simultaneously along a chain. Every allowed function is at least one on nonzero tensors by entry selection.

First $q$ has exact powers. Replace it by
$$
 q_\infty(T)=\lim_{n\to\infty}q(T^n)^{1/n}=\inf_{n\ge1}q(T^n)^{1/n}.
$$
This is no larger, and retains the properties. For subadditivity, given $a>q_\infty(T)$ and $b>q_\infty(U)$, bound $q(T^n)$ and $q(U^n)$ by $C a^n$ and $C b^n$ for all $n\ge0$ using submultiplicativity. Expand $(T+U)^n$ to bound its cost by $C^2(a+b)^n$. For (4), apply the replacement inequality $n$ times before taking roots. Thus $q=q_\infty$ by minimality, giving $q(T^n)=q(T)^n$.

Next fix any nonzero $U$ and replace $q$ by
$$
 T\longmapsto\lim_{n\to\infty}\frac{q(TU^n)}{q(U)^n}.
$$
The ratios decrease, have positive denominator, start at $q(T)$ and are one at $T=1$. For the product inequality use $q(TVU^{2n})\le q(TU^n)q(VU^n)$. For (4) simply include $U^n$ in $T$. Again minimality forces equality. Shifting the index gives $q(TU)=q(T)q(U)$, proving multiplicativity. These two steps are related to the pinning of multipliers in [the logarithmic bounds of *gln*](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/GaussianModel/AbcAndZeta/NonTreeFunctional/Tensor/LogBounds.lean).

Now $q(\Delta_m)=m^s$ for some $0\le s\le1$. Indeed $q(\Delta_2)\in[1,2]$ by selection and ordinary subadditivity. Compare $\Delta_{m^n}$ with diagonals at the adjacent powers of two and take $n$-th roots. If $s=0$ then $q$ is one on all nonzero tensors since they are local images of diagonals. This contradicts (4) at a strict index.

Set $f=q^{1/s}$. For $D=T\oplus U$ and
$$
 c_j=\binom nj f(T)^j f(U)^{n-j}
$$
we have
$$
 \max_{0\le j\le n} c_j^s \le q(D)^n
 \le \sum_{j=0}^n c_j^s \le (n+1)\max_{0\le j\le n} c_j^s .
$$
Indeed group the direct summands of $D^n$ by their counts of $T$. The $j$-th group is $\Delta_{\binom nj}T^jU^{n-j}$ up to local permutations. Project onto one group for the lower bound, and embed all groups by zeros and add for the upper bound. Taking roots and using the binomial theorem proves additivity of $f$. The remaining properties are immediate, including
$$
 f(A_i)\ge\lambda_i^{1/s} f(B_i)\ge\lambda_i f(B_i).
$$
This is where the lower bound one on every requested ratio is used. This proves the criterion. $\square$

## 3. The best common rate

Take a nonzero $X$ and a finite nonempty family of nonzero $Y_i$. Let $m_n$ be the minimum number of summands in
$$
 X^n=\sum_{j=1}^{m_n} M_j\big(Y_{i_{j,1}}Y_{i_{j,2}}\cdots Y_{i_{j,n}}\big).
$$
A different word can be used in every term. Put $m_0=1$. Each $m_n$ is finite since a pure tensor can be obtained from any nonzero tensor. The numbers are submultiplicative by tensoring.

**Rate formula.**
$$
 \boxed{\displaystyle
 \lim_n m_n^{1/n}=\inf_{n\ge1}m_n^{1/n}
  =\max\left(1,\max_f\min_i\frac{f(X)}{f(Y_i)}\right).
 }\tag{5}
$$
The inner maximum exists by compactness of the closed set of spectral points in the product of intervals $[0,\operatorname{rank}(T)]$, taking one standard coordinate space per dimension tuple.

Write $\rho$ for the limit. The lower bound on $\rho$ follows by applying any spectral point. If $\rho>1$, apply Section 1 with $A_i=X$, $B_i=Y_i$, $\lambda_i=\rho$. Failure of (3) gives an identity
$$
 X^k=\sum_j M_j (X^{k-l_j} W_j),\qquad
 \sum_j \rho^{-l_j}<1 ,
$$
where $k$ now denotes the total number of copies of $X$ and $W_j$ is a word of length $l_j$ in the $Y_i$. All $l_j$ must be positive. Hence
$$
 m_n\le \sum_j m_{n-l_j}\qquad(n\ge k)
$$
by using the identity on $k$ copies and expanding each remaining $X^{n-l_j}$. Choose $1<\mu<\rho$ sufficiently close to $\rho$ that $\sum_j\mu^{-l_j}<1$. Inductively $m_n\le C\mu^n$, taking $C$ to cover $n<k$. This contradicts the definition of $\rho$. Thus (3) holds, yielding (5).

The same formula measures the best simultaneous gain on any finite list of pairs by taking $X=\prod_i A_i$ and $Y_i=B_i\prod_{j\ne i} A_j$. The common factors divide out on the spectral side. More generally a desired finite list of linear inequalities with integer coefficients in the logarithms of spectral values and nonnegative right sides can be written as (1) by grouping positive and negative coefficients on opposite sides. If at least one right side is positive, Section 1 provides a finite tensor identity certifying infeasibility whenever the list fails.

## 4. Alternating pairs on four sites

Let $E_{ij}$ denote the size-two identity wire on parties $i,j$ with scalar factors elsewhere. Take
$$
 X=E_{02} E_{13},\qquad
 Y=E_{01} E_{23},\qquad
 Z=E_{03} E_{12}.
$$
For $d_{ij}=\log_2 f(E_{ij})$, the quantity
$$
 d_{02}+d_{13}-\max(d_{01}+d_{23},d_{03}+d_{12})\tag{6}
$$
has maximum $\log_2\rho$, where $m_n$ uses $X$ against $Y,Z$. The clipping in (5) is unnecessary since any singleton flattening rank gives zero gap.

By [Interpolation of tensor spectral values, Sections 4–5](ValuedInterpolation.md), this also computes the maximum of (6) for the weighted box functionals of *gln* with $F(\Delta_2)=2^r$, $r>0$, setting $d_{ij}=r^{-1}\log_2 F(E_{ij})$, in the following situation.

* The coefficient domain has fraction field $K$ with nonarchimedean absolute value trivial on its prime field.
* The height admits a fixed bound $C$ such that each finite subset of $K$ can be scaled by one nonzero scalar into elements of the domain of height at most $C$.

Indeed the joint wire values on either side are exactly the ordinary spectral values over the prime field. In particular $\rho$ is unchanged by field extension. Without the height hypothesis, the ordinary maximum is still an upper bound in this setting, by the same normalization argument. The formula for the maximum does not decide whether $\rho>1$.

## 5. The first two crossing numbers

Over every field one has $m_1=2$ and $m_2=4$. For the upper bounds let $a,b,c,d$ be the local indices in order. When each ranges over two values,
$$
 \delta_{ac}\delta_{bd}=\delta_{ad}\delta_{bc}+\epsilon_{ab}\epsilon_{cd},
 \qquad \epsilon=\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
$$
The second summand is a local image of $Y$. Thus $m_1\le2$ and $m_2\le4$. Flattening across the two different pair cuts $01|23$ and $03|12$ gives $m_1\ge2$.

We use the following elementary bound. For $D\times D$ matrices $U,V$ and the swap $P$ on $K^D\otimes K^D$,
$$
 \operatorname{rank}(I-(U\otimes V)P)\ge\binom D2.
 \tag{7}
$$
Extend scalars to an algebraic closure and put $R=(U\otimes V)P$. A vector fixed by $R$ belongs to the stable image of $R^2=UV\otimes VU$, namely $L\otimes M$ for the stable images $L,M$ of $UV,VU$. The maps $U:M\to L$ and $V:L\to M$ are isomorphisms, since their two compositions are invertible there. Let the common dimension be $h$. Identifying $M$ with $L$ by $U$, the operator becomes $(I\otimes UV)P$ on $L\otimes L$.

Choose a basis making $UV$ upper triangular on $L$. Order the unordered pairs of basis indices by increasing sum of indices, breaking ties arbitrarily. The operator is block upper triangular in these pairs, with scalar diagonal blocks for equal indices and off-diagonal two-by-two blocks for distinct indices. Each block has a fixed space of dimension at most one, over every characteristic. By the induced filtration the full fixed space has dimension at most $h(h+1)/2\le D(D+1)/2$. This proves (7).

For two copies use $D=4$. Flatten $X^2$ across $01|23$ with matching coordinate order to get the identity of size sixteen. A local image of $Y^2$ has rank at most one there, one of $YZ$ has rank at most four, and one of $Z^2$ has form $(U\otimes V)P$. The other cut $03|12$ interchanges the roles of $Y$ and $Z$.

If three or fewer summands suffice, one of each pure type $Y^2,Z^2$ is necessary since $3\cdot4<16$. Some pure type occurs exactly once. Use the cut in which this unique term has the swap form. After its subtraction the rank is at least six by (7), whereas the remaining terms have rank at most $1+4=5$. This proves $m_2=4$.

In particular the gap (6) is at most one. These two exact finite values give no positive asymptotic lower bound for the gap. All arguments are informal.
