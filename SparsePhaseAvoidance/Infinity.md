# Two parameters at infinity

This section adapts the anchor and random phases of [Yip, Lemma 2.1](https://arxiv.org/abs/2611.14056). The conclusion concerns unbounded inputs. It cannot be transferred to a bounded null sequence by inversion because inversion changes the family of affine maps and the density requirement.

Call a closed set in $\mathbb R^d$ large at infinity with tolerance $\epsilon>0$ if the missing volume in every translated unit cube is at most $\epsilon$ and tends uniformly to zero as the cube recedes to infinity.

## 10. Varying changes of variable

**Theorem 10.** Let $|u_i|\to\infty$ and $v_i/u_i\to0$ with distinct ratios and nonzero $u_i$. Let $F_i$ be strictly monotone locally absolutely continuous real functions on the line. Suppose on every compact box $B$ of $(\lambda,t)$ with $\lambda\ne0$,
$$
\inf_B |F_i(\lambda u_i+t v_i)|\to\infty.
$$
For every tolerance there is one set large at infinity missing infinitely many terms of each such sequence, simultaneously over the parameters. Countably many prescribed systems can use the same set.

**Proof.** Exhaust parameters by compact rectangles on either side of zero and schedule every rectangle of every system infinitely often. In a task with budget $0<\delta<\min(1,\epsilon)$ choose an anchor indexed by 0 beyond all previously used indices of its system. Enclose its output range in a bounded open interval $I_0$ beyond the previous tasks in absolute value. Fix $h=\delta/100$ and $J>2/h$ an integer. Choose $k$ so large that
$$
|I_0|J(1-2h)^k<\delta.
$$
Choose $k$ subsequent probes with bounded open output intervals $I_i$ successively farther out, all intervals separated by more than two from each other and earlier tasks. This uses uniform escape and connectedness of the output ranges.

Write $z_i=F_i^{-1}(y_i)$ on the output range. With $D_i=v_i-u_iv_0/u_0\ne0$ and $f_i=L/D_i$,
$$
f_i z_i=f_i(u_i/u_0)z_0+Lt .
$$
Delete from each probe interval, restricted to the open image of $F_i$, the open set $\|f_iF_i^{-1}(y)-\theta_i\|<2h$, with independent uniform circular shifts. For large $L$ the deletion in every unit interval costs less than $\delta$ uniformly in the shifts. Indeed we can take the closures of the $I_i$ inside the respective images. On each of finitely many integer unit cells intersected with $I_i$, change variables to the input, with integrable weight $|F_i'|$. Approximate this weight in $L^1$ by step functions. Counting periods on each step gives convergence to $4h$ times the cell intersection length uniformly in the shift. Any unit interval meets at most two such cells up to endpoints.

In $I_0$ delete the open set of $y$ for which some $j=0,\ldots,J-1$ satisfies
$$
\| f_i(u_i/u_0)F_0^{-1}(y)+j/J-\theta_i\|>h
\quad\text{for all probes }i .
$$
By independence and integration its expected length is below $\delta$. Fix shifts achieving that bound. If all probes survive, round $Lt$ modulo one to this grid. Every distance remains greater than $h$, so the anchor is deleted. The intervals are disjoint even after allowing unit windows. Let the budgets tend to zero along the schedule and take the closed complement of all deletions. $\square$

## 11. Nonlinear growth families

**Theorem 11.** For any positive sequence $x_i\to\infty$ one set large at infinity misses infinitely many terms of each of the following sequences, for every allowed parameter choice,
$$
x_i^\lambda(\log x_i)^t,\qquad
\exp(\lambda x_i^p+t x_i^q),\qquad
\lambda x_i^p+t x_i^q+w_i .
$$
Here $\lambda>0$ in the first two families, $\lambda\ne0$ in the last, $t$ is real, and $p>q\ge0$ come from any prescribed countable list of pairs. The offsets $w_i=o(x_i^p)$ may be prescribed separately for each pair.

**Proof.** Pass to a strictly increasing subsequence above $e^e$. Use $(\log x_i,\log\log x_i)$ or $(x_i^p,x_i^q)$ as the two columns. Their ratios strictly decrease to zero. Use the exponential in the first two cases and translation by $w_i$ in the last. Uniform escape follows from the positive lower bound for $|\lambda|$ on each box. $\square$

## 12. All unbounded linear images of planar sets

**Theorem 12.** Given an unbounded $Z\subset\mathbb R^2$ and any $d\ge1$, there is a set large at infinity in $\mathbb R^d$ missing points of $MZ$ of arbitrarily large norm for **every** linear map $M$ with $MZ$ unbounded. The conclusion holds simultaneously for a countable collection of $Z$, including prescribed translates of the inputs.

**Proof.** Select $z_i\in Z$ escaping in a limiting unit direction $e$. In the basis $e,e^\perp$ write $z_i=(u_i,v_i)$. If $Me\ne0$, choose a coordinate $j$ where $(Me)_j\ne0$. Its output has the form of Theorem 10 with identity change of variable. Pass to distinct ratios, or to an infinite constant-ratio subsequence whose ratio must be zero. In the latter case use the artificial second column $1$ with coefficient zero and strictly increasing $u_i$.

For $Me=0$ the output is $vMe^\perp$ at input $(u,v)$. If unbounded, select inputs with strictly increasing $|v|\to\infty$ and use columns $v,1$ with second coefficient zero in a nonzero output coordinate. In either case there is an integer $B$ with $\|Mz_i\|_\infty<B|(Mz_i)_j|$ eventually.

For each system, coordinate and integer $B$ use the open deletions of Theorem 10 in coordinate $j$, restricted to the open cone $\|y\|_\infty<B|y_j|$. Assign positive tolerances summing to less than $\epsilon$. Each deletion costs at most its tolerance per cube by slicing. For a fixed cone any remote cube meeting it has its $j$-coordinate interval escaping to infinity. A finite initial sum and the summable tail therefore give uniform decay. The repeated misses in the selected coordinate eventually lie in its cone. $\square$