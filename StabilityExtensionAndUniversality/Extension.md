# Lipschitz extension from Hilbert space into real $\ell_1$ by graph excursions

Let $K$ be the least universal factor with which an $L$-Lipschitz map from a subset of a real Hilbert space to real $\ell_1$ extends to a $KL$-Lipschitz map on the whole space.

**Theorem.** We have

$$
\sqrt2\ \le K\ \le \frac{300}{301}\frac{4\sqrt2}{\pi}<1.795.
$$

The main argument gives $4\sqrt2/\pi$. A separate refinement at the end gives the factor $300/301$. For probability vectors with total variation distance, twice either upper bound suffices.

This is a written proof. The qualitative extension theorem is known from [Assaf Naor's de-Höldering factorization](https://arxiv.org/abs/2609.07564). We use the cut representation underlying [OpenAI's metric Markov cotype argument, §§2–3](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Metric-Markov-Cotype-Two-of-l1-October-5-2026/build/main.tex). See also [Google DeepMind's formalization of that argument](https://github.com/google-deepmind/formal-papers-2026/tree/704d409a167f1834d9c4b31e8c03bba27373ed83/other/openai-math-332-metric-markov-cotype). The bounds here use a first-return calculation. We make no claim of optimality or priority.

## Cuts and conductances

Take a finite set $V$ in the source Hilbert space and a nonempty prescribed subset $S$. Write $x_i=f(i)$ for $i\in S$. There are binary vectors $z_i$ in a finite weighted Euclidean space $H$ with $\|u\|_H^2=\sum_b w_bu_b^2$, and an affine map $T$ into $\ell_1$, with

$$
\|z_i-z_j\|_H^2=\|x_i-x_j\|_1,\quad
Tz_i=x_i,\quad
\|Tu-Tv\|_1\le\sum_b w_b|u_b-v_b|.
$$

In each coordinate sort the distinct values, starting at their minimum. Each gap contributes its length times the indicator of the subset $b$ of indices above it. Group the gaps with the same subset into a nonnegative vector $v_b$ indexed by the original coordinates, and set $w_b=\|v_b\|_1$. Discard zero weights. The total gap length is at most $2\sum_i\|x_i\|_1$. Take $z_i(b)=1_{i\in b}$ and $Tu$ equal to the vector of minima plus $\sum_bu_bv_b$. For a given coordinate all nonzero differences of its cut indicators for a fixed pair have the same sign, proving the distance identity.

Put arbitrary symmetric nonnegative conductances $c_{ij}$ on $V$, with zero diagonal. Sums over $ij$ count both orientations. Let $u_i$ be the harmonic extension of $z_i$ from $S$, so the $u_i$ are in the unit cube. Work on each connected component of positive edges meeting $S$. Components without a prescription can be assigned one constant cube value, and isolated vertices incur no cost.

Write $a(r)=r(1-r)$ and

$$
A(u)=\sum_b w_b a(u_b),\qquad
D_{ij}=\|u_j-u_i\|_H^2,\qquad
u_{ij}(t)=(1-t)u_i+t u_j .
$$

We first prove

$$
2\sum_{ij} c_{ij}D_{ij}\int_0^1 A(u_{ij}(t))\,dt
\ \le\ L^2\sum_{ij}c_{ij}\|i-j\|^2. \tag{1}
$$

## First-return excursions

From every boundary vertex $i\in S$ start with mass $c_i=\sum_j c_{ij}$ and take the walk with probabilities $p_{ij}=c_{ij}/c_i$ until the first return to $S$ at a positive time $\tau$. Omit isolated vertices. Denote the sum of expectations with these masses by $\mathcal E$. The return time has a geometric tail up to a constant factor, since from every interior vertex a path of uniformly bounded length reaches $S$ with uniformly positive probability in this finite component.

Each directed edge $ij$ has expected traversal mass $c_{ij}$. More precisely, the average of the starting vector $e=z_{X_0}$ over traversals of that edge is $u_i$ when $c_{ij}>0$. Indeed, total departure masses $m_j$ equal $c_j$ on the boundary and satisfy $m_j=\sum_i m_i p_{ij}$ in the interior. Weighting all departures by their starting vector gives the same equations with boundary values $c_j z_j$. Symmetry and harmonicity give the solutions $c_j$ and $c_j u_j$ respectively. Uniqueness follows from the geometric tail for the killed walk. Passing from departures at $i$ to traversals of $ij$ multiplies both masses by $p_{ij}$.

Consider $F_e(u)=\|u-e\|_H^4$. For the step from $u_i$ to $u_j$ put $h=\|u_j-e\|_H^2-\|u_i-e\|_H^2$. Expansion gives

$$
F_e(u_j)-F_e(u_i)-DF_e(u_i)[u_j-u_i]
=2D_{ij}\|u_i-e\|_H^2+h^2 .
$$

On the first step the derivative vanishes because $u_i=e$. On every subsequent step it vanishes in conditional expectation by harmonicity. On traversals of edge $ij$, the binary vector $e$ has mean $u_i$, so the mean of $\|u_i-e\|_H^2$ is $A(u_i)$ and the mean of $h$ is $D_{ij}$. Jensen's inequality, telescoping and symmetry give

$$
\mathcal E\|z_{X_\tau}-z_{X_0}\|_H^4
\ \ge\ \sum_{ij} c_{ij}D_{ij}\big(A(u_i)+A(u_j)+D_{ij}\big).
$$

The integral in (1) is $(A(u_i)+A(u_j))/2+D_{ij}/6$, so the right side dominates the left side of (1).

By the cut identity and the boundary Lipschitz bound, the excursion expectation is at most $L^2\mathcal E\|X_\tau-X_0\|^2$. For the harmonic extension $v$ of the boundary positions, telescoping the squared norm centered at the starting position gives

$$
\mathcal E\|X_\tau-X_0\|^2
=\sum_{ij}c_{ij}\|v_i-v_j\|^2
\le\sum_{ij}c_{ij}\|i-j\|^2 .
$$

Here again the derivative vanishes on the first step and in conditional expectation thereafter. The inequality follows by expanding the energy about $v$, since the cross term vanishes by harmonicity and zero boundary difference. This proves (1).

## From energy to Lipschitz extension

Set $J_0=\int_0^1\sqrt{a(r)}\,dr=\pi/8$ and $\phi(r)=J_0^{-1}\int_0^r\sqrt{a(s)}\,ds$. Apply $\phi$ coordinatewise, then apply $T$ to get $y_i=T\phi(u_i)$. The endpoints of $[0,1]$ are fixed, so these values extend the data. On each segment $u=u_{ij}(t)$, Cauchy–Schwarz gives

$$
J_0^2\left\|\frac{d}{dt}T\phi(u)\right\|_1^2
\le\left(\sum_b w_b \sqrt{a(u_b)}\,|u_b'|\right)^2
\le A(u)D_{ij}.
$$

Integrating and using (1) proves

$$
\sum_{ij} c_{ij}\|y_i-y_j\|_1^2
\le C^2 L^2\sum_{ij} c_{ij}\|i-j\|^2,\qquad
C=\frac{1}{\sqrt2\,J_0}=\frac{4\sqrt2}{\pi}. \tag{2}
$$

All these extensions take values in the same compact convex affine image of the cube. The set of vectors dominating the pairwise squared distances of some extension in that image is closed by compactness and convex by convexity of squared norms. If the vector $(C^2 L^2\|i-j\|^2)_{i<j}$ were outside this set, strict separation would supply a functional with nonnegative coefficients by upward closure. Taking these coefficients as conductances contradicts (2). Hence there is a single extension satisfying all the required bounds.

For arbitrary domains fix a prescribed point $s$. At each position $v$ take the closed $\ell_1$ ball centered at $f(s)$ of radius $CL\|v-s\|$. These balls are compact for coordinatewise convergence, since the norm bound is the intersection of the bounds on finite partial sums inside a product of compact intervals. The prescribed values and pairwise inequalities are closed conditions. Every finite list is feasible by including $s$ in the finite argument. Product compactness gives the extension. The empty prescription allows a constant map.

## A lower bound and a consequence for probability vectors

Let $n=2^k$ with $k\ge1$. Delete the constant first column of the Sylvester Hadamard matrix of order $n$. Its rows have pairwise $\ell_1$ distances $n$ and each remaining column is balanced. Map a regular simplex of $n$ vertices and side $n$ to these rows. Its circumradius is $\sqrt{n(n-1)/2}$. Any image of the center has average distance at least $n-1$ to the rows, by summing the balanced-column bounds. This forces loss at least $\sqrt{2(n-1)/n}$, which tends to $\sqrt2$.

For probability vectors, follow the extension by a retraction. Replace entries by positive parts $p$ and put $m=\|p\|_1$. For $m\le1$ add $(1-m)$ times a fixed probability vector, and for $m\ge1$ divide by $m$. Each branch is $2$-Lipschitz by the triangle inequality and $|m-m'|\le\|p-p'\|_1$. Split a segment crossing mass one there to obtain the same bound in the mixed case. Positive part is nonexpansive, and total variation is half the $\ell_1$ distance. This gives loss $2C$ in total variation. For joint laws, all marginals and all fixed stochastic postprocessings of the same extension obey that bound by contraction. There is no requirement of affine dependence on the source.

## A refinement by integration along edges

We improve the choice of $\phi$ while keeping (1). Write $\epsilon=1/10$, $\delta=1/240$ and

$$
R(a)=1+\epsilon(2-10a)-\delta,\qquad
J=\int_0^1\sqrt{a(r)R(a(r))}\,dr,\qquad
\phi(r)=J^{-1}\int_0^r\sqrt{a(s)R(a(s))}\,ds.
$$

Along a segment abbreviate $a_b=a(u_b)$, $A=\sum_b w_ba_b$, $B=\sum_b w_ba_b^2$ and $D=D_{ij}$. We claim

$$
J^2\left\|\frac{d}{dt}T\phi(u)\right\|_1^2
\le AD+\epsilon(2BD+AB''). \tag{3}
$$

When $A=0$, both sides vanish. Otherwise use probabilities $p_b=w_ba_b/A$, their mean $m=\sum_b p_ba_b=B/A$, and $d_b=1+\epsilon(2m+2-12a_b)\ge1-\epsilon$. The right side in (3) is $A\sum_b w_b d_b (u_b')^2$, since $(a(r)^2)''=2-12a(r)$. Weighted Cauchy–Schwarz reduces (3) to $\sum_b p_bR(a_b)/d_b\le1$.

Indeed, let $q_b$ be proportional to $p_b/d_b$. Then

$$
\mathbb E_q a_b-m
=\frac{12\epsilon\,\operatorname{Var}_q(a_b)}{\mathbb E_q d_b}
\le\frac{12\epsilon}{64(1-\epsilon)} .
$$

The identity follows from $m=\mathbb E_q(a_b d_b)/\mathbb E_q d_b$, and the variance bound uses $0\le a_b\le1/4$. Now $R(a_b)-d_b=2\epsilon(a_b-m)-\delta$ and $\delta=24\epsilon^2/(64(1-\epsilon))$. Thus $\mathbb E_q(R(a_b)-d_b)\le0$, as required.

On each segment $A''=-2D$, so $2BD+AB''=(AB'-A'B)'$. The conductance-weighted integrals of this term sum to zero. At prescribed vertices both $A$ and $B$ vanish. At every interior vertex the weighted sum of outgoing slopes of $u$ is zero by harmonicity, hence the same holds for $A$ and $B$ by the chain rule. Consequently (3) yields (2) with $C=1/(\sqrt2\,J)$.

Finally normalize $\sqrt{a(r)}\,dr$ to a probability law by dividing by $J_0$. The beta integrals give $\mathbb E a=3/16$ and $\mathbb E a^2=5/128$. For $x=R(a)-1$ it follows that $\mathbb E x=1/120$ and $\mathbb E x^2<1/200$. Since $x\ge-1/4$, the identity

$$
\sqrt{1+x}=1+\frac{x}{2}-\frac{x^2}{2(1+\sqrt{1+x})^2}
$$

gives $J/J_0\ge1+\mathbb E x/2-\mathbb E x^2/6>301/300$. This proves the stated upper bound.

## Probability data on spaces of lines

For example, on any subset of the real lines in the [hypersurface construction](Rulings.md), suppose a joint law of three four-outcome variables varies $L$-Lipschitzly in total variation for the chordal distance on lines. View a line as a two-plane with orthogonal projector $P$, so the distance is $\|P-Q\|_{\mathrm{HS}}/\sqrt2$. The scaled projectors lie in a real Hilbert space. Hence the laws extend to **all** projective lines of the ambient space with loss at most $2C$, simultaneously for all marginals. In particular on the Segre ruling the projectors have the form $P_u\otimes I_2$ on the hyperplane, extended by zero in its normal direction. Thus the distance on a ruling family is exactly $\|P_u-P_v\|_{\mathrm{HS}}$ for the corresponding rank-one base projectors. The conclusion concerns probability data and imposes no quantum realization requirement.

## Appendix on metric Markov cotype

For this argument we use a different scalar function and restart the equation numbering. The cut method comes from [OpenAI, §§2–3](https://github.com/openai/math/blob/231fff3d84657fd4e36282e32c099d048bbe6b68/preprints/Metric-Markov-Cotype-Two-of-l1-October-5-2026/build/main.tex).

For finitely many $x_i\in\ell_1$, use binary vectors $z_i$ and a weighted Euclidean space $H$ with squared norm $\sum_B w_B u_B^2$ such that
$$
\|z_i-z_j\|_H^2=\|x_i-x_j\|_1,\qquad
Tz_i=x_i,\qquad
\|Tu-Tv\|_1\le\sum_B w_B|u_B-v_B|.
$$
Indeed, in each coordinate sort the distinct values and represent each by its minimum plus the gaps below it. Group gaps according to the subset $B$ of indices above the gap. The sum of the corresponding gap vectors is $b_B\ge0$, with $w_B=\|b_B\|_1$. The total gap sum is finite since it is bounded by $2\sum_i\|x_i\|_1$. Discard zero weights, take $z_i(B)=1_{i\in B}$, and let $Tu$ be the vector of minima plus $\sum_B b_Bu_B$. In a given coordinate the contributing differences all have the same sign.

Use $\phi(r)=2r^2$ on $[0,1/2]$ and $\phi(r)=1-2(1-r)^2$ on $[1/2,1]$. Write $\Phi$ for coordinatewise application and $g=T\Phi$. This map fixes the data in the sense $g(z_i)=x_i$. For a binary $e$ put $F_e(u)=\|u-e\|_H^4$. For all cube points $u,v$,
$$
\|g(v)-g(u)\|_1^2\le 8\big(F_e(v)-F_e(u)-DF_e(u)[v-u]\big). \tag{1}
$$
To see this, set $a=u-e$, $b=v-e$, $D=\|b-a\|^2$, $A=\|a\|^2$, $h=\|b\|^2-A$, using $H$ norms. Since $|\phi'(r)|\le4|r-e_B|$ and both endpoints are on the same side of $e_B$, integration and Cauchy–Schwarz bound the left hand side by
$$
4D\|a+b\|^2=4D(4A+2h-D).
$$
The remainder on the right before multiplying by $8$ equals $2AD+h^2$. The slack after substitution is $4((D-h)^2+h^2)\ge0$.

### A fixed-horizon bound for metric Markov cotype

The same estimate (1) gives a quantitative improvement for the cotype inequality itself. Write $X_s$ for a finite stationary Markov chain with transition matrix $P$, $x_i\in\ell_1$ for real data, $t\ge1$ for an integer, and
$$
D_s=\mathbb E\|x_{X_s}-x_{X_0}\|_1^2,\qquad W=\frac1t\sum_{s=1}^tD_s.
$$
There are $y_i\in\ell_1$ with
$$
\mathbb E\|x_{X_0}-y_{X_0}\|_1^2+t\mathbb E\|y_{X_0}-y_{X_1}\|_1^2\le C^2 W .
$$
One can take $C^2=18$ for reversible chains and $C^2=27$ for arbitrary stationary chains.

Use the cut encoding and map $g$ above. Set $b_r(i)=g((P^rz)_i)$, so $b_0(i)=x_i$. For each $s$, the process $(P^{s-k}z)_{X_k}$ for $0\le k\le s$ is a martingale. Apply (1) with center $z_{X_0}$ and telescope. Stationarity gives
$$
\sum_{r=1}^s E_r\le8D_s,\qquad E_r=\mathbb E\|b_r(X_0)-b_{r-1}(X_1)\|_1^2 .
$$
Also $|\phi(v)-e|\le c|v-e|$ for either bit $e$, with $c=4-2\sqrt2$ by maximizing $\phi(v)/v$. The cut formula followed by Jensen gives $\mathbb E\|b_r(X_0)-x_{X_0}\|_1^2\le c^2 D_r$.

Take $w_r=2(t-r+1)/(t(t+1))$ for $1\le r\le t$. Put $U=\sum_r w_rb_r$, $V=\sum_r w_rb_{r-1}$. Summing the martingale inequality over $s\le t$ and using Jensen gives
$$
\mathbb E\|U(X_0)-V(X_1)\|_1^2\le \sum_r w_r E_r\le\frac{16W}{t+1}.
$$
For reversible chains set $y=(U+V)/2$. By symmetry the same estimate holds with $U,V$ interchanged, hence for $y$ on both ends. For the first cost, the coefficient of $b_r$ in $y$ for $1\le r\le t$ is $(w_r+w_{r+1})/2$, with $w_{t+1}=0$. Minkowski and Cauchy–Schwarz bound this cost by
$$
c^2 W\,t \sum_{r=1}^t ((w_r+w_{r+1})/2)^2
=c^2 W\frac{4t^2-1}{3(t+1)^2}<2W
$$
when $W>0$. The case $W=0$ is immediate. This gives $18W$.

Without reversibility take $y=U$. The same bias estimate works because $t\sum_r w_r^2=2(2t+1)/(3(t+1))<4/3$. Since
$$
U-V=\frac2{t+1}\left(\frac1t\sum_{r=1}^tb_r-b_0\right),
$$
the second cost is at most
$$
W\left(4\sqrt{\frac{t}{t+1}}+\frac{2c\sqrt t}{t+1}\right)^2.
$$
Putting $a=1/\sqrt{t+1}$ bounds the bracket by $4-2a^2+2ca\le4+c^2/2<5$. Thus $27W$ suffices.
