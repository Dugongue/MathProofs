# Entanglement across arbitrary Fourier cuts

Write the normalized Fourier Choi state as

$$
2^{-n}\sum_{x,y}\exp\left(i\pi\sum_{i\le j}2^{i-j}x_i y_j\right)|x,y\rangle ,
\qquad 0\le i,j<n.
$$

Input indices increase in significance and output indices decrease. A cut assigns each of these $2n$ bits to one of two sides. Write $m$ for the number of indices with $x_i,y_i$ separated. Let $t_x,t_y$ count side changes between consecutive indices within the respective strings. For squared Schmidt coefficients $\lambda_i$ in decreasing order define

$$
S_q=\frac{\log_2\sum_i\lambda_i^q}{1-q}
$$

with the usual limits at $1,\infty$. Write $h_q(p)$ for the binary version on $(p,1-p)$.

## Theorem 1. Classification at every positive order

For every fixed $0<q\le\infty$, uniformly in the cut and $n$,

$$
S_q=\Theta_q(m+\max(t_x,t_y)).
$$

More precisely, put $p_d=(1+\cos(\pi/2^{d+1}))/2$. Select crossing pairs $x_i,y_j$ with $i\le j$ in either direction. Require disjoint closed intervals $[i,j]$ **within each direction**. Then for $1\le q\le\infty$,

$$
S_q\ge\sum_{\rm selected} h_q(p_{j-i}).
$$

For $q\ge1/2$ an upper bound is $m+(\pi/\ln 2)\min(t_x,t_y)$. These bounds include the case of zero entropy.

This concerns the distribution of Schmidt mass. For example, an aligned cut after the first $k$ pairs has bounded positive-order entropy for each fixed order, yet exact rank $2^{\min(k,n-k)}$. Removing same-side phases leaves the rectangular matrix $\exp(2\pi i ab/2^n)$ with $0\le a<2^k$, $0\le b<2^{n-k}$ up to repeated rows and columns and normalization. Its leading square minor of maximal possible size is Vandermonde on distinct nodes.

### Two matrix inequalities

Write $\|M\|_p^p=\sum_i\sigma_i(M)^p$ for singular values $\sigma_i$. We include the needed trace arguments. If every product of the largest $k$ entries of one nonnegative list is bounded by the corresponding product for another, the same comparison holds for sums of positive powers. Indeed take logs, allowing $-\infty$ at zero. The sum of positive parts above any level $t$ is the maximum over $k$ of the first $k$ log sums minus $kt$, including $k=0$. Integrate against $p^2 e^{pt}\,dt$ to obtain the assertion.

For positive matrices $X,Y$ and $q\ge1$, the Araki–Lieb–Thirring inequality gives

$$
\operatorname{tr}(X^{1/2}YX^{1/2})^q
\le\operatorname{tr}(X^qY^q).
$$

For a proof take positive definite matrices and $b=\|X^{q/2}Y^qX^{q/2}\|_\infty$. Then $Y^q\le b X^{-q}$ implies $Y\le b^{1/q}X^{-1}$. Indeed powers $0<a<1$ preserve order by the scalar integral representation of $t^a$ as a positive constant times $\int_0^\infty t(t+s)^{-1}s^{a-1}ds$, valid by substitution and spectral calculus, since inversion reverses order. This proves the operator norm comparison. Apply it on all exterior powers, which preserve multiplication and positive powers and have top singular value the product of the leading singular values. The preceding list argument and continuity give the trace inequality.

We also use $\|M+N\|_p^p\le\|M\|_p^p+\|N\|_p^p$ for $0<p\le1$. Concatenate singular decompositions to write $M+N=UV^\dagger$ with columns $\sqrt{b_i}u_i,\sqrt{b_i}v_i$ for unit vectors and the combined singular values $b_i$. Exterior powers and submultiplicativity compare the singular values of the product to the termwise products of singular values of the factors, padding with zeros. The list argument and Cauchy–Schwarz bound the sum of $p$ powers by

$$
\left(\operatorname{tr}[(U^\dagger U)^p]\operatorname{tr}[(V^\dagger V)^p]\right)^{1/2}\le\sum_i b_i^p .
$$

The last step is scalar concavity applied to each diagonal entry in a spectral decomposition.

### Lower bound by triangular blocks

The coefficient matrix across the cut has singular values $\sqrt{\lambda_i}$. Delete same-side phases by local unitaries. Freeze all bits outside the selected pairs. Each normalized block is, up to row and column phases and reorderings, a tensor product of two triangular-phase matrices, one transposed. Indeed the two directions use disjoint variable sets. In each direction disjoint intervals leave no interactions below the diagonal. Use rows indexed by $y$ and columns by $x$. The matrix for $k$ pairs has entries

$$
T_{y,x}=2^{-k}\exp\left(i\sum_{a\le b}\theta_{ab}x_a y_b\right).
$$

It factors as $(A\otimes I)D(I\otimes T')$, where $A=\tfrac{1}{2}\left(\begin{smallmatrix}1&1\\1&e^{i\theta_{11}}\end{smallmatrix}\right)$, $T'$ drops the first pair and $D$ is diagonal on $x_1$ and later $y$ bits with the remaining first-row phases. Apply the trace inequality with $X=A^\dagger A\otimes I$ and $Y=D(I\otimes T'T'^\dagger)D^\dagger$. Polar decomposition gives

$$
\|T\|_{2q}^{2q}\le
\operatorname{tr}[(A^\dagger A)^q]\ \|T'\|_{2q}^{2q}.
$$

Only diagonal entries contribute on the right since the two tensor factors act on different indices and $D$ is diagonal. The squared singular values of $A$ are $p_d,1-p_d$ at distance $d$. Induct and multiply over directions.

For block rows $M_r$ and blocks $M_{rs}$, the Schatten $q$ triangle inequality applied first to $M^\dagger M$ and then to $M_r M_r^\dagger$ gives

$$
\|M\|_{2q}^2\le\sum_r\|M_r\|_{2q}^2\le\sum_{r,s}\|M_{rs}\|_{2q}^2.
$$

The squared normalization factors of all blocks sum to one. Thus the same bound holds for the full matrix. Take logarithms for $q>1$ and limits at $1,\infty$.

Select the $m$ separated diagonal pairs, then every adjacent transition of the more variable string whose endpoints both have aligned pairs. Consecutive transitions have opposite directions, so this is allowed. At least $(\max(t_x,t_y)-2m)_+$ such transitions survive. The resulting lower bound at infinity suffices for all orders by monotonicity of Rényi entropy, which follows from convexity of the log power sum.

### Upper bound by crossing phases

First align the pairs by moving output bits. In the aligned cut a distance $d\ge1$ has at most $dt_x$ crossings since each crossing spans a transition. Starting with a product of plus states, each crossing phase of angle $\theta=\pi 2^{-d}$ is, up to local phases, $\cos(\theta/4)I+i\sin(\theta/4)Z\otimes Z$. For $p=2q\le1$ the preceding sum inequality bounds the multiplier of $\|M\|_p^p$ by $\cos^p(\theta/4)+\sin^p(\theta/4)$. Thus for $0<q\le1/2$ the aligned entropy is at most

$$
\frac{t_x}{1-q}\sum_{d\ge1}d\log_2\left(\cos^{2q}(\pi/2^{d+2})+\sin^{2q}(\pi/2^{d+2})\right).
$$

This converges by geometric decay. At $q=1/2$ use $\ln(\cos u+\sin u)\le u$ and $\sum d2^{-d}=2$ to obtain $\pi t_x/\ln 2$.

Moving one bit back splits each unit Schmidt term into at most two product terms with squared norms summing to one. Concavity and the same sum inequality give multiplier at most $2^{1-q}$ for the power sum, adding at most one bit of entropy. Move all $m$ bits and repeat aligning inputs instead. Monotonicity covers $q>1/2$.

## Theorem 2. Approximation and local circuits

For $0<\delta<1$ let $R_\delta$ be the least Schmidt rank of a unit vector of squared overlap at least $1-\delta$. For $q>1$,

$$
S_q+\frac q{q-1}\log_2(1-\delta)\le\log_2 R_\delta
\le S_{1/2}+\log_2(1/\delta)+1 .
$$

Indeed a rank $R$ vector has overlap squared at most $\sum_{i\le R}\lambda_i$ by projecting onto its left support and maximizing the trace in an eigenbasis. Normalized truncation attains this. Apply Hölder to the leading sum. Conversely $\sqrt{\lambda_i}\le\sum_j\sqrt{\lambda_j}/i$ gives tail mass at most $2^{S_{1/2}}/R$ by summing $i^{-2}$ beyond $R$. Round up. This approximation concerns the Choi vector on a specified cut.

Prepare Bell pairs locally at the input sites. Start additional ancillas locally with no shared entanglement. Allow local operations and classical communication. In a branch, a crossing gate of operator Schmidt rank $r$ multiplies the vector Schmidt rank by at most $r$ by expanding it as a sum of product operators. Local measurements including refinements of discards cannot increase branch rank. Hence a uniform budget $B$ on the sum of $\log_2 r$ across the cut must satisfy

$$
B\ge \sum_{\rm selected} h_q(p_{j-i})+\frac q{q-1}\log_2(1-\varepsilon/2)
$$

for diamond error $\varepsilon<2$. Indeed the overlap bound holds in every branch, and the average fidelity is at least $1-\varepsilon/2$. Use the limit at infinity as well.

* With ordinary fixed input and output order on a line, the cut after site $k$ separates $2\min(k,n-k)$ diagonal pairs. For a fixed nearest-neighbor CNOT schedule, summing the infinity bound gives at least $\lfloor n^2/2\rfloor+(n-1)\log_2(1-\varepsilon/2)$ CNOTs. A CNOT has operator Schmidt rank two.
* With aligned pairs and alternating sides all $n-1$ adjacent intervals qualify. For fixed error below two the asymptotic lower rate per transition is at least $h_1(p_1)$, taking the large-width limit before $q\downarrow1$.

For context see [Tyson on operator Schmidt decompositions](https://arxiv.org/abs/quant-ph/0306144), [Chen, Stoudenmire and White on Fourier entanglement](https://arxiv.org/abs/2210.08468), and [Dong and Fan on exact synthesis](https://arxiv.org/abs/2612.20597).

