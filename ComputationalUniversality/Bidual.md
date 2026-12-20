# A linear exclusion estimate for the Lindenstrauss bidual quotient problem

Rui Liu and Jie Shen, [Finite-dimensional $\ell_1$ geometry and degrees of non-reflexivity](https://arxiv.org/pdf/2612.21526), pp. 1–5, credit GPT-6.3 Astra with a construction answering Lindenstrauss's Question 5. We give a variant of their proof. We keep their interval construction and final sign obstruction, change the norm, and replace the scale cutoff in Lemma 1 by a moment estimate. This yields a sharp order of decay for the sign deficit of the modified spaces.

For a nonzero real Banach space $E$ put
$$
d_m(E)=1-\sup_{v_i\in S_E}\min_{\sigma\in\{\pm1\}^m}
\Big\|m^{-1}\sum_i\sigma_i v_i\Big\|,
\qquad R(E)=E^{**}/J_E E.
$$
Then $d_m(E)=0$ exactly when $\ell_1^m$ is finitely representable in $E$. Indeed a functional norming a signed sum of norm greater than $m-\epsilon$ takes value greater than $1-\epsilon$ on each signed vector, giving the lower estimate for all coefficients of that sign. Conversely normalize the images of the coordinate vectors under almost isometries.

**Theorem.** If $m\ge2$ and $d_m(E)>0$, there is a fixed $0<\delta<1/2$ such that for $p>1$ sufficiently close to one the spaces below satisfy
$$
E\hookrightarrow R(Y_{p,\delta}(E))\ \text{isometrically},\qquad
d_{2m-1}(Y_{p,\delta}(E))\asymp_{E,m} p-1 .
$$
The lower estimate is for the modified norm. No estimate for an equivalent norm follows by equivalence alone.

## The norm

Write $h=p-1\in(0,1)$ and $\alpha=h/2$. For $t>0$ put
$$
\phi_t(s)=(s-t)_+-\delta t^\alpha(s^{1-\alpha}-t^{1-\alpha})_+ .
$$
This increasing convex function lies between $(1-\delta)(s-t)_+$ and $(s-t)_+$. For $x\in c_{00}(E)$ write $\Delta_I x=x_b-x_a$ for $I=[a,b)$ with positive integer endpoints. Define
$$
V_t(x)=\max_{\mathcal F}\sum_{I\in\mathcal F}\phi_t(\|\Delta_I x\|),\qquad
\|x\|_Y^p=\int_0^\infty V_t(x)\,d\mu(t),
\quad d\mu(t)=c\, t^{h-1}dt ,
$$
over disjoint interval families. Endpoints need only run through the first index after the support. Normalize $c$ by $\int\phi_t(1)d\mu=1$. Scaling gives $\int\phi_t(s)d\mu=s^p$, so the right side defining the norm power is convex, homogeneous of degree $p$, and dominates $\|x\|_\infty^p$. Its unit sublevel set defines the stated norm. Take the completion.

The initial segments $\mathbf1_{[1,n]}e$ have norm $\|e\|$. A fixed free ultrafilter gives a linear weak-star limit $Te$ in the bidual of norm at most $\|e\|$. Every coordinate of $Te$ equals $J_Ee$, whereas coordinates of $y\in Y$ tend to zero. Contractivity of coordinates gives $\|Te-J_Yy\|\ge\|e\|$, proving the embedding.

For $N=2m-1$, take $N$ single spikes of height $2^{-1/p}$ times a fixed unit vector at distinct even positions. Each has norm one, and disjoint up and down increments give every signed sum norm at least $N^{1/p}$. Thus $d_N(Y)\le1-N^{1/p-1}=O_N(h)$.

## A single moment bound

If the asserted lower bound fails for every fixed $\delta$, choose $\delta\downarrow0$, $h\downarrow0$ and unit vectors $x_i\in c_{00}(E)$ such that every $y_\sigma=N^{-1}\sum_i\sigma_i x_i$ satisfies $1-\|y_\sigma\|_Y^p=o(\delta h)$. This follows by choosing $d_N(Y)/h<\delta^2$ and approximating by normalized finite sequences. Write
$$
A=N^{-1}\sum_i V_t(x_i),\quad W_\sigma=V_t(y_\sigma)\le A .
$$
For each sign choose a maximizing family of positive terms, breaking ties in a fixed order. In sums over these families count occurrences separately. Write $a=\|\Delta_I y_\sigma\|>t$, $b_i=\|\Delta_I x_i\|$. Call an occurrence bad if $\min b_i<a/2$.

For one sign and $\lambda\ge1$,
$$
\sum_{a>\lambda t} a\le4V_{\lambda t/2}(y_\sigma).
$$
Indeed each selected interval contributes at least $a/4$ at that scale. Integration gives a bound $4(2/\lambda)^h$. Integrating once more against $\alpha\lambda^{\alpha-1}d\lambda$ on $[1,\infty)$ and adding the bound at one yields
$$
\int\sum a(a/t)^\alpha\,d\mu\le 4\cdot 2^h(1+\alpha/(h-\alpha))\le16 .
$$
Moreover $\phi_{t/2}(a)-\phi_t(a)\ge t/2-\delta a$. Summing and integrating gives $\int\sum t\,d\mu=O(h+\delta)$ by scaling.

On a bad interval with $a\ge2t$, Jensen's gap satisfies
$$
N^{-1}\sum_i\phi_t(b_i)-\phi_t(a)
\ \ge\ \frac{\delta\alpha(1-\alpha)}{8N}\,a(t/a)^\alpha .
$$
Indeed the mean of the $b_i$ is at least $a$, and one tangent remainder at $a$ is at least the remainder at $a/2$. On $[a/2,a]$ the second derivative is at least $\delta\alpha(1-\alpha)t^\alpha a^{-1-\alpha}$ in the interior. The sum of gaps is bounded by $A-W_\sigma$, of integral $o(\delta h)$. Cauchy–Schwarz against the preceding moment bound gives $\int\sum_{\rm bad}a\,d\mu=o(1)$, including $a<2t$ by the count estimate.

Since $\int A\,d\mu=1$, averaging the sum of these nonnegative errors over all signs and rescaling $x_i,t$ by the same factor gives a single scale with
$$
A=1,\qquad \sum_\sigma(1-W_\sigma)+t\,\#\mathcal I+\sum_{\rm bad}a=o(1),
$$
where $\mathcal I$ is the list of all selected intervals. The remaining argument uses only this scale.

## Extracting the sign obstruction

Partition the span of the endpoints into consecutive cells $P$. For each sign use on $P$ a common norming functional $g_{\sigma,P}$ of $\Delta_I y_\sigma$ throughout its selected interval $I$, and zero off that family. Set
$$
u(P)=N^{-1}\sum_i\|\Delta_P x_i\|,\qquad
D(P)=\sum_\sigma[u(P)-g_{\sigma,P}(\Delta_P y_\sigma)] .
$$
Extend both additively over cells. There are at most $2\#\mathcal I$ cells, so $\sum_P u(P)\le(1-\delta)^{-1}A+2t\#\mathcal I=1+o(1)$. For $H=2^N$, telescoping gives
$$
0\le\sum_P D(P)=H\sum_P u(P)-\sum_{\mathcal I}a=o(1),
\qquad 0\le u(I)-a\le D(I).
$$

Give each occurrence depth equal to the longest chain of strict containments from a maximal interval down to it. Depth is bounded by $H$ since each cell lies in at most $H$ occurrences. Pass to a subsequence on which total $u$-mass at each depth converges. At the deepest depth with positive limiting mass, bad intervals have negligible mass and all deeper levels have negligible mass. Thus some good interval satisfies
$$
D(I)+\sum_{J\subsetneq I}u(J)=o(u(I)).
$$
Indeed summing the numerators at that depth counts each cell defect and each deeper interval at most $H$ times.

Discard cells inside strict subintervals from the list within $I$. For each $i$ the remaining sum of $\|\Delta_P x_i\|$ is at least $b_i-o(u(I))\ge(1/2-o(1))u(I)$. Choose a remaining $P_i$ with $q_i=\|\Delta_{P_i}x_i\|>0$ and $D(P_i)=o(q_i)$. For $v_i=\Delta_{P_i}x_i/q_i$ each sign satisfies
$$
1-g_{\sigma,P_i}(\sigma_i v_i)\le ND(P_i)/q_i=o(1).
$$
Order by the cells, permuting the sign coordinates too. For each sign, intervals covering the chosen cells must touch the first or last cell of $I$, hence there are at most two. Thus some cut splits the signed vectors into two consecutive blocks, each with sum of norm at least its length minus $o(1)$.

Choose signs on the first and last $m$ vectors giving norm at most $m(1-d_m(E))$ on each. Flip the last group together if needed to agree on their single shared vector. Every cut leaves one of these groups intact on one side, contradicting the block estimate by the triangle inequality. This proves the theorem.

## The original endpoint

Starting with $\mathbb R$ and iterating $k$ times gives separable $X_k$ with $d_{2^k+1}(X_k)>0$ and $R^k(X_k)\ne0$. Indeed $R$ preserves isomorphic embeddings. For a closed inclusion $U\subset V$ and $z\in U^{**}=U^{\perp\perp}$, Hahn–Banach gives $\operatorname{dist}(v,U)\le\|J_Vv-z\|$, hence $\operatorname{dist}(z,J_U U)\le2\operatorname{dist}(z,J_V V)$. Factor a general embedding through its range.

For $k=2$, $X_2^{**}/X_2$ is nonreflexive but $\ell_1^5$ is not finitely representable in $X_2$. This is the negative answer to Question 5. Davis and Lindenstrauss, *The $\ell_1^n$ problem and degrees of non-reflexivity (II)*, Studia Mathematica 58 (1976), Corollary 1, give the complementary positive assertion for $\ell_1^4$.
