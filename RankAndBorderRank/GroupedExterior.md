# A multiplicative exterior flattening for the row permanent

Write $P_n=\sum_{\sigma\in S_n} e_{\sigma(1)}\otimes\cdots\otimes e_{\sigma(n)}$. Each external tensor power $P_n^{\otimes k}$ retains all $nk$ row slots as independent Segre factors. All ranks of schemes below are geometric and may be taken after extending the field to an algebraic closure.

**Theorem.** Fix integers $a,b\ge1$ with $a+b<n$, and $0\le p\le n-a$. Define

$$
L_n(a,b,p)=\frac{1}{\binom{n-a}{p}}\sum_{j=0}^{\min(p,b)}
\binom{n}{p-j}\binom{n-p+j}{b-j}
\binom{n-p-b+2j-a}{j}.
$$

A binomial coefficient is zero when its upper index is negative or smaller than its lower index. Over every characteristic and for every positive $k$,

$$
\operatorname{crk}_{\mathrm{Segre}}(P_n^{\otimes k})
\ \ge\ \big\lceil L_n(a,b,p)^k\big\rceil.
$$

In particular, as $n$ tends to infinity some choices of the three parameters give $L_n(a,b,p)=\Omega(2^n/n^{1/4})$. The usual balanced matrix flattening has multiplicative base $\binom{n}{\lfloor n/2\rfloor}=\Theta(2^n/\sqrt n)$.

## The flattening

Let $V$ have ordered basis $e_1,\ldots,e_n$. Partition the row slots into groups of sizes $a,b,n-a-b$. On the first group use the linear map induced by

$$
v_1\otimes\cdots\otimes v_a\longmapsto D_1v_1\wedge\cdots\wedge D_av_a,
\qquad
D_i e_\ell = z_\ell^{i-1} e_\ell,
$$

where $z_1,\ldots,z_n$ are distinct. On each of the other groups, of size $s$, use the coordinate projection to a vector space with basis indexed by the $s$-subsets:

$$
e_{i_1}\otimes\cdots\otimes e_{i_s}
\longmapsto
\begin{cases}
x_{\{i_1,\ldots,i_s\}}& \text{if }i_1<\cdots<i_s,\\
0&\text{otherwise}.
\end{cases}
$$

Identify the $(n-a-b)$-subset space with the dual of the $(a+b)$-subset space using the complement basis. For a partition $[n]=A\sqcup B\sqcup C$ with the indicated sizes, the grouped tensor has coefficient

$$
d_A=\det(z_\ell^{i-1})_{1\le i\le a,\ \ell\in A}.
$$

The wedge sign gives the determinant when summing all slot orders of $A$. The projections ensure that exactly one slot order survives in each of the other groups, even in positive characteristic.

Apply exterior multiplication in the first group and reshape the other two groups using the subset bases. The resulting map $F$, evaluated at $P_n$, sends

$$
e_S\otimes x_T\ \longmapsto\
\sum_{\substack{|A|=a\\ A\cap(S\cup T)=\varnothing}}
d_A (e_A\wedge e_S)\otimes x_{A\cup T},
$$

where $|S|=p$ and $|T|=b$. The source spaces are $\Lambda^p V$ and the degree-$b$ subset space. The range spaces are $\Lambda^{p+a}V$ and the degree-$(a+b)$ subset space. On any simple input tensor before grouping, the matrix is a tensor product of a rank-at-most-one matrix from the last two groups and exterior multiplication by a decomposable $a$-vector. Its rank is at most $\binom{n-a}{p}$, since wedging by an $a$-vector supported on the first $a$ basis directions preserves exactly the basis $p$-subsets disjoint from those directions.

## Rank on the permanent

Fix the ordered disjoint differences $X=S\setminus T$ and $Y=T\setminus S$. They are unchanged by every summand of $F$. Put $j=|S\cap T|$, so the numbers of labels in $X,Y$ are $p-j,b-j$. On the remaining label space $V_M$, of dimension $m=n-p-b+2j$, the block of $F$ is exterior multiplication by the coordinate projection of the decomposable $a$-vector with Plücker coordinates $d_A$, up to diagonal sign changes of the basis. Indeed $e_A\wedge e_X\wedge e_{S\cap T}$ can be rewritten as $(-1)^{a|X|}e_X\wedge e_A\wedge e_{S\cap T}$ after using the ordered basis with $X$ first. The common scalar has no effect on rank. The unsigned subset basis records the new intersection $(S\cap T)\cup A$. The projected $a$-vector is nonzero if $m\ge a$ by the Vandermonde determinant. Hence the block rank is $\binom{m-a}{j}$. There are $\binom n{p-j}\binom{n-p+j}{b-j}$ choices of $(X,Y)$. Their blocks are independent in both source and range, and summing the ranks yields the numerator of $L_n(a,b,p)$.

## Why the simple rank bound applies to cactus schemes

The general fact that flattenings lower-bound cactus rank is due to the usual tensor rank method. Here is an evaluation-algebra proof even when a flattening's rank varies on the Segre variety. Let a length-$r$ scheme span a tensor $T$, and choose affine charts containing its support. Its coordinate algebra $A_0$ has vector-space dimension $r$, and $T$ is obtained by an evaluation functional $\lambda:A_0\to K$ applied to the coordinate tensor of a simple product over $A_0$.

Suppose a linear flattening has maximal rank $c$ on simple products. All its minors of size $c+1$ vanish as polynomials on the parameters of a simple product, so they also vanish when evaluated over $A_0$. Perturb the row vectors of the simple product over $A_0[t]$ by adding $t$ times scalar row vectors. Choose these perturbations so that on every residue point of $A_0$ the perturbed simple product has matrix rank $c$ over $K(t)$. This is possible because the set of perturbations achieving rank $c$ at each point contains a nonempty Zariski open, as can be checked by evaluating at $t=1$. After extending scalars to $K(t)$, each local factor of $A_0$ has a unit $c$-minor. Block elimination using that unit minor factors the matrix over the local algebra through $c$ columns. Combining the local factorizations gives an $A_0\otimes_K K(t)$-linear factorization through the free module of rank $c$. Applying $\lambda$ to entries makes a scalar matrix factoring through a $K(t)$-space of dimension $cr$, since each pairing $(x,y)\mapsto\lambda(xy)$ factors through the underlying vector space of $A_0$. Specializing $t=0$ retains the rank bound, which proves $\operatorname{rank}F(T)\le cr$. This is also the cactus-rank setting of the generalized flattening bounds in the literature. [Ballico, Bernardi, Gesmundo, Oneto and Ventura](https://arxiv.org/abs/1909.03811)

For $F^{\otimes k}$ the target rank is $(\operatorname{rank}F(P_n))^k$, while the maximal rank on the external Segre variety is at most $\binom{n-a}{p}^k$. Applying the preceding fact proves the lower bound for $P_n^{\otimes k}$. This is the tensor-product behavior of generalized flattenings. [Christandl, Jensen and Zuiddam](https://arxiv.org/abs/1705.09379)

## Size of the bound

Take $t=\lceil n/4\rceil$, and put $p=b=t,\ a=n-2t$ for sufficiently large $n$. With $u=t-j$, the rank quotient becomes

$$
\sum_{u=0}^{t}\binom n{2u}\,
\frac{\binom{2u}{u}\binom{2(t-u)}{t-u}}{\binom{2t}{t}}.
$$

Retain integers $u$ in the interval from $n/4-\sqrt n$ to $n/4-\frac12\sqrt n$. There are $\Omega(\sqrt n)$ such integers and $t-u=\Theta(\sqrt n)$ throughout that interval. Stirling's estimates give $\binom n{2u}=\Theta(2^n/\sqrt n)$ uniformly there, and the ratio of the three central binomial coefficients is $\Theta\!\left(\sqrt{t/(u(t-u))}\right)=\Theta(n^{-1/4})$. Summing these terms gives the stated $\Omega(2^n/n^{1/4})$ base.

For $n=3$, $a=b=p=1$ gives the exact base $4$. The upper bound $4^k$ follows by taking products of the Boolean finite evaluation scheme of length four per copy. Its algebra is $K[z_2,z_3]/(z_2^2,z_3^2)$, and each of the three row vectors has normalized coordinates $(1,z_2,z_3)$. Extracting the coefficient of $z_2z_3$ gives $P_3$. For $n\ge4$, the exterior bound above gives a family of proved bases and leaves the proposed base $2^{n-1}$ open.
