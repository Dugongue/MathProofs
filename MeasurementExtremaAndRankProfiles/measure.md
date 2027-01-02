# One weighted norm test controls all cycles and the full compatibility region

For a tuple of $k$ projective measurements with $n$ outcomes each, a single near-extremal weighted selected-sum bound controls every symmetrized cycle in normalized Hilbert–Schmidt norm. The estimates apply in any finite tracial von Neumann algebra, without hypotheses on the outcome traces. At exact equality they determine the entire region of simultaneous generalized visibilities. After an affine change of coordinates this is also the region for independent amounts of white noise, with explicit parents for all positive supporting directions.

## Setting and statements

Let $K=\{1,\ldots,k\}$, with $k,n\ge2$. Use a faithful normal tracial state $\tau$ on a von Neumann algebra $\mathcal M$, and $\|B\|_2^2=\tau(B^*B)$. In particular finite-dimensional matrices with normalized trace are allowed. The projections $P_{ia}$ for $a\in[n]$ sum to $1$ for each $i$, and zeros are allowed. A string $s$ chooses one outcome in each setting. Abbreviate $P_i=P_{i,s_i}$. For $A\subseteq K$ put

$$
 S_A=\sum_{i\in A}w_iP_i,\qquad
 \mu_A(t)=\prod_{i\in A}(1-w_i\partial_t/n)t^n,\qquad
 g_A(t)=\frac{\mu'_A(t)}{n\mu_A(t)}.
$$

The weights $w_i$ are positive unless specified. Let $\lambda_A(w)$ be the largest zero of $\mu_A$ and write $\lambda(w)=\lambda_K(w)$. For $i\notin B$, define $C_{i,B}$ by summing

$$
 P_i P_{j_1}\cdots P_{j_b}P_i
$$

over all orderings of $B$, with $b=|B|$ and $C_{i,\varnothing}=P_i$. The unbiased cycle equations are $C_{i,B}=b!n^{-b}P_i$. These are the hereditary algebraic $k$-UM relations of [Designolle and Farkas](https://arxiv.org/abs/2609.20728v1), Definition 1 and Theorem 3.

**Theorem 1 (stability).** Set $L=\max_s\|S_K\|$. One always has $L\ge\lambda(w)$. If $L\le\lambda(w)+\epsilon$ with $0\le\epsilon\le1$, then for every string,

$$
 \max_{i,B}\|C_{i,B}-|B|!n^{-|B|}P_i\|_2\le c\sqrt\epsilon.
 \tag{1}
$$

Here $c$ depends only on $n,k,w$. In fact $|\tau(P_{ia})-1/n|\le c'\epsilon$. In ambient matrix dimension $d$ not divisible by $n$, this gives $L-\lambda(w)\ge c''/d$ for a strictly positive constant. For any fixed other positive weights $v$, the same tuple satisfies

$$
 \left\|\mu_K^{v}\left(\sum_i v_iP_i\right)\right\|_2\le c_v\sqrt\epsilon
 \tag{2}
$$

for every string, where the superscript indicates which weights define the polynomial. Thus one norm test controls a continuum of spectral laws. Neither closeness to an exact representation in operator norm nor a dimension-independent rounding theorem is required.

For a tuple obeying the cycle equations, define its **generalized visibility region** $\mathcal V$ by the existence of positive $G_s\in\mathcal M$ summing to $1$ with

$$
 M_{ia}:=\sum_{s:s_i=a}G_s\ \ge\ u_iP_{ia},\qquad u\in[0,1]^k .
$$

Define $\mathcal D$ by requiring instead $M_{ia}=d_iP_{ia}+(1-d_i)1/n$ with $d\in[0,1]^k$.

**Theorem 2 (simultaneous noise tradeoffs).** Equality $L=\lambda(w)$ in any single positive direction is equivalent to all the cycle equations and implies equality in every positive direction. For such a tuple,

$$
 \mathcal V=\{u\in[0,1]^k: \ w\cdot u\le\lambda(w)\text{ for every }w>0\},
 \qquad
 \mathcal D=\{d\in[0,1]^k: \ (1+(n-1)d)/n\in\mathcal V\}.
 \tag{3}
$$

The affine expression acts coordinatewise. In every positive direction the unique maximizing visibility vector is $u=\nabla\lambda(w)$, realized by the parent $n^{1-k}\mathbf 1_{\{\lambda(w)\}}(S_K)$ indexed by $s$. Its marginals are precisely the white-noise marginals corresponding to this vector.

Designolle and Farkas treat equal-setting visibilities, including arbitrary-outcome triples. The Omega Institute's [all-order equivalence and parent argument](https://github.com/the-omega-institute/trureturing-source-theories/blob/1dc9a0f6aac8269d8bc104549920416e618b450f/docs/develop/theory/MUB_DESIGNOLLE_FARKAS_ALL_ORDER_UNBIASED_EQUIVALENCE.md) gives an all-order unweighted parent for unbiased tuples. We use their simple-path principle and the weighted resolvent comparison in [the selected-sum theorem](Minimax.md). The arguments below include the details needed here. The tradeoffs apply to an existing unbiased tuple. They do not assert existence at all parameters or minimize generalized visibility over all measurements.

## 1. Trace comparison with a variance remainder

The empty polynomial is $t^n$. Applying $1-w\partial_t/n$ to a real-rooted polynomial with nonnegative roots preserves this property and creates a simple new largest zero strictly above the previous one. Indeed its logarithmic derivative decreases from $+\infty$ to zero above the previous largest root, and from $+\infty$ to $-\infty$ in each gap, with each old multiplicity reduced by one. Thus every proper subset has strictly smaller largest zero. For $i\in A$, with $T=A\setminus\{i\}$, we have

$$
 1-w_i g_T=\mu_A/\mu_T,\qquad
 t g_A=1+\frac1n\sum_{i\in A}w_i\frac{g_{A\setminus\{i\}}}{1-w_i g_{A\setminus\{i\}}}.
 \tag{4}
$$

The second identity follows by Euler homogeneity in $t$ and the weights, since $\partial_{w_i}\mu_A=-\mu_T'/n$.

Fix $t\ge L$. For every proper $A$, the residual $t-S_A$ is at least $\sum_{j\notin A}w_j/n$ times the identity, by averaging omitted outcomes. Write $R_A=(t-S_A)^{-1}$ and $r_A=\mathbb E\tau R_A$, with independent uniform labels. For $i\notin T$ put $X_{ia,T}=P_{ia}R_TP_{ia}$. The inequality $t-S_T\ge w_iP_{ia}$ gives $w_i X_{ia,T}\le P_{ia}$ by conjugation and the equality of the squared norms of an operator and its adjoint. In particular $w_i r_T\le1$.

Whenever $A=T\cup\{i\}$ is proper, $1-w_iX_{ia,T}$ is invertible in the corner $P_{ia}\mathcal M P_{ia}$, with $P_{ia}$ interpreted as its identity. Indeed $t-S_T\ge w_iP_{ia}+\delta 1$ for $\delta=\sum_{j\notin A} w_j/n>0$, giving $X_{ia,T}\le (w_i+\delta)^{-1}P_{ia}$. The resolvent identity gives

$$
 P_{ia}R_A=(P_{ia}-w_i X_{ia,T})^{-1}P_{ia}R_T
 \tag{5}
$$

when $s_i=a$. Zero corners contribute zero. Taking traces in $tR_A=1+S_AR_A$ and using (5) yields

$$
 t r_A=1+\frac1n\sum_{i\in A}w_i\,\mathbb E_T\sum_a\tau f_i(X_{ia,T}),
 \qquad f_i(x)=x/(1-w_ix),
 \tag{6}
$$

where $T=A\setminus\{i\}$ in each term. For each $i$ the averaged corner spectral measures sum to a probability measure with mean $r_T$.

First take $t>\max(L,\lambda(w))$. Jensen's inequality, monotonicity and (4) give $r_A\ge g_A$ inductively for proper subsets. If $L<\lambda(w)$, the same comparison for $t$ just below $\lambda(w)$ holds for proper subsets since their largest zeros are strictly smaller. But $g_{K\setminus\{i\}}(\lambda(w))=1/w_i$ and this function is strictly decreasing, contradicting $w_i r_{K\setminus\{i\}}\le1$. This proves the bound.

Now take $t=\lambda(w)+\epsilon\ge L$. Write $D_T=r_T-g_T\ge0$ and

$$
 V_{i,T}=\mathbb E_T\sum_a\|X_{ia,T}-g_TP_{ia}\|_2^2 .
$$

For $T=K\setminus\{i\}$,

$$
 0\le D_T\le 1/w_i-g_T=O(\epsilon),\qquad
 V_{i,T}\le (1/w_i)(1/w_i-g_T)=O(\epsilon).
$$

The first estimate uses smoothness on the compact interval $[\lambda(w),\lambda(w)+1]$. For the second let $b=1/w_i$. Since $0\le X_{ia,T}\le b P_{ia}$, we have $V_{i,T}\le (b-2g_T)r_T+g_T^2$. At the two endpoints $r_T=g_T,b$ this is $g_T(b-g_T)$ or $(b-g_T)^2$, respectively.

For a proper $A$, $f'_i\ge1$ and $f''_i\ge2w_i$ on the relevant nonnegative interval. Applying the tangent inequality at $g_T$ in (6) and subtracting (4) gives

$$
 tD_A\ge\frac1n\sum_{i\in A}w_i(D_{A\setminus\{i\}}+w_i V_{i,A\setminus\{i\}}).
 \tag{7}
$$

Descending from $|T|=k-1$ now shows $D_T,V_{i,T}=O(\epsilon)$ for all indicated pairs. Since there are only $n^{|T|}$ equally likely strings of $T$, every individual corner differs from its scalar target in $2$-norm by $O(\sqrt\epsilon)$, uniformly in dimension.

## 2. Recovering all cycles

For any set $B$ put $w_B=\prod_{j\in B}w_j$ and let $W_B$ sum the ordered products of its selected projections over all permutations, with $W_\varnothing=1$. Define

$$
 H_A(t)=\sum_{B\subseteq A}
 \frac{w_B\mu_{A\setminus B}(t)}{t^{|B|+1}\mu_A(t)} W_B .
 \tag{8}
$$

Grouping words by their first letter gives

$$
 tH_A=1+\sum_{i\in A} w_i\frac{\mu_{A\setminus\{i\}}}{\mu_A} P_i H_{A\setminus\{i\}}.
 \tag{9}
$$

For proper $A$, (5) and the $2$-norm compression estimates prove $R_A-H_A=O(\sqrt\epsilon)$ in $2$-norm by induction on $|A|$. Indeed the inverse corner in (5) differs from $(1-w_i g_T)^{-1}P_{ia}$ by $O(\sqrt\epsilon)$ by the inverse difference identity, since both inverses are bounded by $1+w_i/\delta$. Multiplying by $P_{ia}R_T$ preserves this estimate up to a fixed constant. Apply $tR_A=1+\sum_{i\in A}w_iP_iR_A$ and (9), starting at $R_\varnothing=H_\varnothing=1/t$.

The scalar identity corresponding to (8) is

$$
 g_A(t)=\sum_{B\subseteq A}
 \frac{w_B\mu_{A\setminus B}(t)}{t^{|B|+1}\mu_A(t)}\,\frac{|B|!}{n^{|B|}}.
 \tag{10}
$$

To verify it, multiply through by $t\mu_A$. For a squarefree weight monomial of degree $a$, the coefficients agree by

$$
 \sum_{b=0}^a\binom ab b!(-1)^{a-b}(n)_{a-b}
  =(-1)^a(n-1)_a ,
$$

where $(n)_j$ denotes a falling factorial. These are the coefficients of $(1-z)^n/(1-z)$ multiplied by $a!$. Terms of degree above $n$ therefore cancel as well.

For $i\notin A$, compress (8) by $P_i$ and subtract (10) times $P_i$. The result is $O(\sqrt\epsilon)$ in $2$-norm by the compression estimates and the comparison with $R_A$. This is a triangular system in the errors $C_{i,B}-|B|!n^{-|B|}P_i$ for $B\subseteq A$. The coefficient of $B=A$ is $w_A t^{n-|A|-1}/\mu_A(t)$, strictly positive and bounded away from zero on the indicated interval. All other coefficients are bounded. Induction gives (1).
For outcomes $P,Q$ in different settings the support projection $E$ of $PQP$ is dominated by $P$ and has trace at most $\tau(Q)$, by polar decomposition of $QP$. On $P-E$ the error $PQP-P/n$ acts as $-1/n$, so

$$
 \tau(P)-\tau(Q)\le \tau(P-E)\le n^2\|PQP-P/n\|_2^2=O(\epsilon).
$$

Interchange $P,Q$, then average over the outcomes $Q$ to obtain the claimed trace estimate. When $n$ does not divide $d$, the normalized trace of any matrix projection differs from $1/n$ by at least $1/(nd)$. Apply the estimate with $\epsilon=L-\lambda(w)$ when this is at most one, decreasing $c''$ if necessary for the remaining case.

## 3. Changing the weights and controlling the spectrum

Fix new positive weights $v$. In this section use (4), (8) and (9) with $v$ in place of $w$. Use a complex variable $z$ on a fixed circle $|z|=R$ with $R$ larger than $\sum_i v_i$ and the absolute values of all polynomial roots. The same formulas show, uniformly on this circle,

$$
 \|(z-S_A)^{-1}-H_A(z)\|_2=O(\sqrt\epsilon)
 \tag{11}
$$

for **every** $A$, now including $K$. Indeed (1), (8) and (10) first imply that every $P_iH_TP_i$ for $i\notin T$ differs from $g_TP_i$ by $O(\sqrt\epsilon)$. Assuming (11) for smaller sets, we obtain the same estimate for the compressed actual resolvent on $T$. Then (5) and (9) give (11). The inverses in this step are uniformly bounded. For example take $R>2\sum_i v_i$ so the actual corners invert by a geometric series. The scalar inverses are bounded on the circle by (4).

For every $A$ we also have

$$
 r_A(z)=g_A(z)+O(\epsilon).
 \tag{12}
$$

In fact, apply (6) on this circle. In each corner expand $f_i$ about $g_T$. The linear term after averaging and summing is $f_i'(g_T)(r_T-g_T)$. The remainder is $O(\epsilon)$ by the squared compression estimate, since

$$
 f_i(x)-f_i(g)-f_i'(g)(x-g)
 =\frac{v_i(x-g)^2}{(1-v_i x)(1-v_i g)^2}.
$$

Here products with two $2$-norm errors have trace bounded by their product of norms, by tracial Cauchy–Schwarz, and the remaining factors are bounded in operator norm. Subtract (4) and induct from the empty set.

For every fixed polynomial $F$, integrate (12) for $A=K$ against $F(z)\,dz/(2\pi i)$ counterclockwise. The actual resolvent gives the averaged trace and the ideal logarithmic derivative counts zeros with multiplicity. Hence

$$
 \mathbb E_s \tau F(S_K)
 =\frac1n\sum_{\mu_K(\alpha)=0}F(\alpha)+O_F(\epsilon).
 \tag{13}
$$

Choosing $F=\mu_K^2$ proves (2) by positivity, since the number of strings is fixed. In fact the same proof with $F$ the square of the product over **distinct** roots gives mean squared distance of the spectral measures to the root set $O(\epsilon)$, by compactness of the spectral interval and simplicity of those factors.

One operational consequence holds even before exact equality. For every fixed positive direction $v$ and every feasible generalized visibility vector $u$,

$$
 v\cdot u\le\lambda(v)+O_v(\sqrt\epsilon).
$$

Indeed, testing the marginals against their respective projections gives $v\cdot u\le\sum_s\tau(S_KG_s)$. As $0\le G_s\le1$, the excess above $\lambda(v)$ is bounded by $\sum_s\tau((S_K-\lambda(v))_+)$, which has the claimed order by the spectral distance estimate and Cauchy–Schwarz. No bound in the opposite direction for approximate tuples is needed.

In the exact case the proof of (11)–(13) used only the cycle identities. Formula (2) then forces the spectrum of every selected sum to be contained in the roots by faithfulness, and (13) gives positive average mass at the largest one. This proves the converse and the assertion about all positive directions in Theorem 2.

## 4. A parent for every supporting direction

Suppose all cycle equations hold. Revert to weights $w$, and write $\lambda=\lambda(w)$. For each string $\Pi_s$ denotes the spectral projection of $S_K$ at $\lambda$. By the exact resolvent formula (8), it is the residue of $H_K(z)$ at $\lambda$. Indeed the identity on the large circle continues to the resolvent set off the finite collection of roots, or follows directly there from the polynomial spectral identity. In particular $\Pi_s$ is a real linear combination of words using each setting at most once, with coefficients independent of the outcomes.

Averaging over strings replaces each $P_i$ in such a word by $1/n$. Thus $\mathbb E_s\Pi_s$ is scalar, and (13) gives its trace $1/n$ because $\lambda$ is simple as a root of $\mu_K$. It follows that $G_s=n^{1-k}\Pi_s$ is a parent. Its marginal at $i,a$ is the conditional average of $\Pi_s$ given $s_i=a$. It therefore has the form

$$
 M_{ia}=\alpha_i P_{ia}+\beta_i(1-P_{ia}),\qquad
 \alpha_i+(n-1)\beta_i=1 .
$$

Here the coefficients depend only on the setting and weights, and both are nonnegative since all outcome traces are $1/n$. In particular the parent attains $u_i=\alpha_i$.

For any parent with visibilities $u$, positivity and traciality imply

$$
 w\cdot u\le\sum_{i,a}w_i\tau(P_{ia}M_{ia})
 =\sum_s\tau(S_KG_s)\le\lambda .
$$

Both inequalities are equalities for the constructed parent and $u=\alpha$. The support function of $\mathcal V$ on the positive orthant is therefore $\lambda$. This region is convex, downward closed in the positive cube and compact, since the parent effects lie in ultraweakly compact order intervals and all constraints are ultraweakly closed. The largest root is simple, so $\lambda$ is differentiable on that orthant. Any maximizing vector is its gradient, by varying one weight in either direction. The positive supporting halfspaces suffice to recover $\mathcal V$: given a separating normal replace negative coordinates by zero, which preserves its support value by downward closure and cannot decrease its pairing with a nonnegative point. Approximate nonnegative normals by positive ones.

Every maximizing gradient has $\alpha_i\ge 1/n$. Otherwise randomly discarding the $i$th parent label and replacing it by an independent uniform one makes $M_{ia}=1/n$ and strictly improves the positive objective. The displayed marginals are thus white-noise marginals with $d_i=(n\alpha_i-1)/(n-1)$. Write $\mathcal B$ for the image of $\mathcal D$ under $d\mapsto(1+(n-1)d)/n$. This compact convex set contains all these gradients and is downward closed **above** the floor vector $(1/n,\ldots,1/n)$ by independent random replacement of labels. Its ordinary downward closure in the positive cube is compact and has the same positive support values as $\mathcal V$, hence equals $\mathcal V$. Intersecting with the cube above the floor gives precisely $\mathcal B$, proving (3).

For equal weights, symmetry and homogeneity recover $\alpha_i=\lambda(1,\ldots,1)/k$. For three settings the unequal-weight surface uses the largest positive root after removing the zero factors from

$$
 t^3-\left(\sum_i w_i\right)t^2
 +(1-1/n)\left(\sum_{i<j}w_iw_j\right)t
 -(1-1/n)(1-2/n)w_1w_2w_3 .
$$

This gives the full tradeoff even when the three allowed noise levels are unrelated. For $n=4$ it applies, for example, to the eight-dimensional triples of Designolle and Farkas, whose equal-visibility global optimality is proved by [Ganz](https://hexagonmath.org/2612.00398v1).
