# A sharp asymptotic threshold for the Hadamard bound on immanants

For a Hermitian positive semidefinite matrix with unit diagonal write

$$
d_\lambda(A)=\sum_{\sigma\in S_n}\frac{\chi^\lambda(\sigma)}{\chi^\lambda(1)}
\prod_i A_{i,\sigma(i)},\qquad
b_\lambda=\sup_{A\ne I}\frac{d_\lambda(A)-\det A}{1-\det A}.
$$

Let $k$ count boxes outside the first column of $\lambda$, and set $x=k/n$. Let $\alpha_*$ be the unique root in $(0,1)$ of $\log(1-\alpha)=-2\alpha$, and put $c_*=\alpha_*(1-\alpha_*)$.

**Theorem.**

* For every shape with $k\ge1$ and $n\ge8k^2$ we have $b_\lambda<6/7$.
* For every fixed $c>c_*$, uniformly in the shape as $n$ tends to infinity with $1\le k$ and $n\ge ck^2$,

$$
b_\lambda=e x+O_c(x^2).
$$

* For every $0<c<c_*$, along $n\sim ck^2$ with $k$ tending to infinity, hooks of defect $k$ have $b_\lambda$ exponentially large in $k$.

Thus the threshold constant for a uniform Hadamard bound is sharp, with the boundary case left open. The unit diagonal normalization loses nothing for the inequality $d_\lambda(A)\le\prod_i A_{ii}$ by diagonal scaling and the zero row forced by a zero diagonal entry. The determinant shape itself has $k=0$.

The determinant interpolation question goes back to [Grone and Merris](https://doi.org/10.1016/0021-8693(87)90220-1). See also their [hook bounds](https://doi.org/10.1080/03081088708817793) and the [two-column results with Watkins](https://doi.org/10.1080/03081088608817713). [Sra's recent preprint](https://arxiv.org/abs/2612.21528) concerns the permanent as upper bound. The proof below is independent of that comparison.

## 1. Deleting coordinates

For a correlation matrix $B$ of size $m$ set $t=\|B-I\|_F$ and $F(t)=1-(1+t)e^{-t}$. We will use

$$
1-\det B\ge F(t).
$$

Indeed the eigenvalue shifts $\delta_i$ sum to zero and have sum of squares $t^2$. For $z>-1$ the quotient $(z-\log(1+z))/z^2=\int_0^1 u/(1+uz)\,du$ decreases, so summing the resulting lower bounds at $z\le t$ proves the claim. Singular matrices follow by continuity. Also $F(t)/t^2=\int_0^1 u e^{-ut}\,du$ decreases.

If a uniformly chosen coordinate is removed, the mean increase in determinant is at most $e(1-\det B)/m$. In fact $f(u)=\det(I+u(B-I))$ is the expected determinant upon independent retention with probability $u$, by multilinearity. The mean increase is $-f'(1)/m$, and

$$
-f'(u)=u\sum_i\delta_i^2\prod_{j\ne i}(1+u\delta_j)
\ \ge\ u e^{u-1}(-f'(1)).
$$

For $0\le u<1$ the ratio $(1+\delta_j)/(1+u\delta_j)$ is at most $\exp((1-u)\delta_j)$, since $\delta_j/(1+u\delta_j)\le\delta_j$. Multiply for $j\ne i$ and use $\delta_i\ge-1$. Integrating proves the assertion. Determinants increase weakly under deletion by the Gram volume formula. Thus for a uniform $k$-set $I$,

$$
\mathbb E\det A_{I^c}-\det A\le\frac{ek}{n-k+1}(1-\det A). \tag{1}
$$

## 2. Isolating a shape

Write $\lambda'=(n-k,\mu)$. Induce the product of the sign character on $n-k$ letters with $\chi^{\mu'}$ on $k$ letters. Its normalized immanant is

$$
D=\mathbb E_I\det A_{I^c}\,d_{\mu'}(A_I),
$$

by summing over invariant $k$-sets. By the Pieri rule after conjugating partitions the constituents are obtained from $\mu$ by adding a horizontal strip of size $n-k$. The rows below the first are bounded by the respective rows of $\mu$ by interlacing. Thus our shape occurs once and every other shape has smaller defect. Its weight in this convex combination, by the hook formula applied to the first row of $\lambda'$, is

$$
p=\prod_{j\le\mu_1}\left(1+\frac{\mu'_j}{n-k-j+1}\right)^{-1}
\ge 1-\frac{k}{n-2k+1}
$$

when $n\ge2k$. Schur's determinantal inequality gives $d_\nu(A)\ge\det A$ for each constituent. To recall the proof, realize the Gram vectors in triangular order and take their tensor product. Its projection by the central character idempotent has squared norm $d_\nu(A)\chi^\nu(1)^2/n!$. Among words with distinct indices only the diagonal word can occur before projection. Its squared coefficient is $\det A$, and its projected squared norm gains the factor $\chi^\nu(1)^2/n!$. Repeated-index words stay orthogonal to this part.

Using the absolute character bound, we get

$$
p(d_\lambda-\det A)\le\mathbb E\det A_{I^c}-\det A+
\mathbb E\left[\det A_{I^c}(\operatorname{per}|A_I|-1)\right]. \tag{2}
$$

Absolute values inside permanents are entrywise. For a correlation matrix $B$ of size $N$ define

$$
W_r(B)=\sum_{|S|=r}\operatorname{per}((|B-I|)_S)\det B_{S^c}.
$$

Sort permutations by their moved set $S$ and sum first over the remaining deleted set $T=I\setminus S$. The last term of (2) becomes

$$
\sum_{r=2}^k\frac{(k)_r}{(n-k+r)_r}\ \mathbb E_{|T|=k-r}W_r(A_{T^c}), \tag{3}
$$

where factorials are falling. The coefficient is $\binom n{k-r}/\binom nk$.

## 3. A finite estimate

Dropping the determinant gives $W_r(B)\le t^r$. Indeed sum over derangements of $r$ positions and injections into the $N$ indices, dividing by $r!$. Dropping injectivity bounds each cycle of length $j$ by $\operatorname{tr}(|B-I|^j)\le t^j$ by the Frobenius norm.

Write $s=\|B_{S^c}-I\|_F$. The cross block has squared norm at most $r(1+s)$ by applying the frame operator of the remaining Gram vectors to each deleted unit vector. Hence $t^2\le s^2+2r(1+s)+r(r-1)\le(s+r+1)^2$. For $t\ge3r$ each complementary determinant is at most $(t-r)e^{1+r-t}$, and its bound times $t^r$ decreases there by logarithmic differentiation. For $t\le3r$, $t^r/F(t)$ increases. Since $F(6)>19/20$, together these show

$$
W_r(B)\le (20/19)(3r)^r(1-\det B).
$$

For $n\ge8k^2$ and $k\ge2$ we have $x\le1/16$, and $3rx/(1-x)\le2/5$. Bounding the coefficient in (3) by $(x/(1-x))^r$, the error divided by $1-\det A$ is at most

$$
\frac{20}{19}\,9(16/15)^2 x^2\sum_{r\ge2}r^2(2/5)^{r-2}<150 x^2
$$

by geometric differentiation (the sum is $370/27$). Thus $b_\lambda\le (ex/(1-x)+150x^2)/(1-x/(1-2x))<6/7$ by $e<3$. For $k=1$ the error is zero and (1) gives $e/(n-1)$ after division by $p$.

## 4. The factorial bound

Uniformly for $N=O(r^2)$ as $r\to\infty$ we claim

$$
W_r(B)\le r!\exp(o(r)). \tag{4}
$$

For $t\ge10r$ the decreasing bound from Section 3 gives $o(r!)$ by Stirling. Assume $t\le10r$. Split $B=X+R$ spectrally, with $X$ the part above $\sqrt r$. Write $L=\operatorname{tr}X$, $q=\operatorname{rank}X\le L/\sqrt r$, $d_i=X_{ii}$ and $h=1/N$. For $C=S^c$,

$$
\det B_C\le(1+N^2)^q\det(R_C+hI)
\le e(1+N^2)^q\prod_{i\in C}(1-v_i),\qquad v_i=d_i/(1+h).
$$

Indeed adding $hI$ increases determinant. After factoring out $R_C+hI$, the remaining positive perturbation of the identity has rank at most $q$ and norm of the perturbation at most $N/h$. Apply Hadamard. If $L\ge10r$ the log of the bound is at most $1+q\log(1+N^2)-(L-r)/(1+h)\le-8r$ for large $r$. Multiplication by $(10r)^r$ gives $o(r!)$.

Now $L\le10r$, so $q=O(\sqrt r)$. Let $Z$ be entrywise $|R|$ with the diagonal removed, $z=\|Z\|_F$. If $z>r^{7/8}$ then the off-diagonal squared norm remaining on $C$ is at least $r^{7/4}-2r\sqrt r$, since $R^2\le\sqrt r R$. For $0<u\le\sqrt r+h$,

$$
\log u\le u-1-\frac{(u-1)^2}{2(\sqrt r+h)}
$$

by integration. Apply this to $R_C+hI$, whose trace exceeds $|C|$ by at most one. The determinant bound is $\exp(-\Omega(r^{5/4}))$ even after the rank factor. This again suffices.

It remains that $z\le r^{7/8}$. Replace each edge weight in the derangement sum by $\sqrt{d_i d_j}+Z_{ij}$ using positivity of $X$. For a fixed derangement mark the $m$ edges choosing $Z$, with $a$ incident vertices. For fixed images of those vertices, the other $r-a$ vertices contribute a factor $d_i$ each. Summing their injections together with the complementary determinant costs at most

$$
(r-a)!\,(1+h)^{r-a}e(1+N^2)^q .
$$

Indeed after taking out the displayed factors, summing over the remaining image sets gives at most one by independent Bernoulli probabilities with parameters $v_i$ outside the fixed images.

The marked edges are paths and cycles. Drop injectivity for their vertices. A path of length $j$ has endpoint weights $\sqrt{d_i}$ from the unmarked edges and costs at most $L z^j$ by the matrix norm. A cycle costs at most $z^j$ by trace. There are $a-m$ paths. Since $m\le a\le2m$ and $(r)_a\ge(r/e)^a$ by integration of the logarithm,

$$
(r-a)!\,L^{a-m}z^m\le r!(10e^2 r^{-1/8})^m .
$$

Summing the choices of marked edges costs a factor at most $(1+10e^2 r^{-1/8})^r=\exp(o(r))$. The other factors outside the factorial are $\exp(o(r))$ as well. The derangements average with total weight at most one. This proves (4).

## 5. The sharp constant and the lower examples

It suffices for the remaining upper bound to take $ck^2\le n<8k^2$ with $k$ growing. For $r\le\eta k$ the argument of Section 3 gives total error $O_c(x^2)(1-\det A)$ by choosing fixed $\eta>0$ so small that $3rx/(1-x)\le1/2$. For larger $r$, (4) applies. It holds also with a factor $1-\det A$ on the right, up to an absolute constant, since if $t<1$ we have $W_r(B)\le t^2\le(1-\det B)/F(1)$ and otherwise $1-\det A\ge F(1)$.

For $\alpha=r/k\in[\eta,1]$ Stirling bounds the logarithm of the coefficient in (3) times $r!$, divided by $k$, by

$$
\Psi_c(\alpha)+o(1),\qquad
\Psi_c(\alpha)=\alpha\log(\alpha/c)-2\alpha-(1-\alpha)\log(1-\alpha),
$$

uniformly, interpreting $0\log0=0$. The maximum of $\Psi_c(\alpha)/\alpha$ on $(0,1]$ occurs at $\alpha_*$ since its derivative is $(2\alpha+\log(1-\alpha))/\alpha^2$. Its value is $\log(c_*/c)$. Thus these terms are exponentially small for $c>c_*$. Equations (1) and (2) give $b_\lambda\le ex+O_c(x^2)$.

For the reverse interpolation bound use the regular simplex Gram matrix $A=n(I-J/n)/(n-1)$ with $J$ all ones. Its determinant vanishes. Every complementary minor has determinant $x(n/(n-1))^{n-k}=ex+O(x^2)$, and every deleted block has determinant $(1-x)(n/(n-1))^k\ge(1-x)e^x=1-O(x^2)$. Schur's bound gives $D\ge ex-O(x^2)$. All other constituents have smaller defect, hence value $O_c(x)$ by the upper bound just proved, and combined weight $O(x)$. This proves the claimed uniform lower bound.

Finally take $\lambda=(k+1,1^{n-k-1})$ and $A=J_{r+1}\oplus I$. The normalized sum over $S_{r+1}$ equals

$$
(r+1)!\frac{\binom{n-r-1}{k-r}}{\binom{n-1}k}
=(r+1)!\frac{(k)_r}{(n-1)_r}
$$

by branching to the trivial shape, since the remaining row and column form two independent chains. Take $r=\lfloor\alpha_*k\rfloor$. The logarithm divided by $k$ tends to $\Psi_c(\alpha_*)>0$ for $c<c_*$. This gives the counterexamples.
