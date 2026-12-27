# Weak stationary profiles require increasing numbers of active frequencies

In the setting of [Periodic intensity](PeriodicIntensity.md) let $u^3=f$ have mean one and $v-\alpha u$ be constant. Write $C=C_{\rm LO}$, $U=-e_{\rm UEG}$, $\alpha=4C/3$ and $k_*^2=12\pi/\alpha$ with frequencies in radians per length. Put $d=1-\langle u\rangle$ and $s_k=|k|^2/k_*^2$. For each $\gamma>0$ and finite $M$ there is a $\delta(\gamma,M)>0$ such that
$$
d<\delta(\gamma,M),\qquad
\#\{k:1<s_k<1+\gamma,\ u_k\ne0\}\le M
\quad\Longrightarrow\quad u=1,\quad C=U.
$$
This informal result removes the minimum lattice spacing condition of [Reciprocal spacing](ReciprocalSpacing.md). Inactive frequencies cost nothing and the count is unchanged on passing to larger period cells. No uniform supremum bound is imposed along the sequence. This theorem concerns periodic intensities, with no requirement of periodic configurations.

## An estimate uniform in the period

Assume nonconstant examples with $d\to0$ and the indicated count bound. As in [Reciprocal spacing](ReciprocalSpacing.md), the identity $\langle u^4\rangle+2\langle u\rangle=3U/C$ forces $C=U$ by passage to the limit. Put $\epsilon=\sqrt d$, $w=u-1$, $L=-\Delta/k_*^2-1$. For each example,
$$
Lw=b=w^2+w^3/3,\quad
\langle w\rangle=-d,\quad
2\langle w^3\rangle=-\langle w^4\rangle,\quad
\langle wLw\rangle=-\langle w^4\rangle/6 .
$$
The strict estimate of [Phase and strain](PhaseStrain.md) gives $s_k>1$ for every active nonzero mode and $s_k-1\ge c\min(|3s_kw_k|,t_0)^2$ there. Separating the zero mode now yields
$$
\sum_{k\ne0}(s_k-1)|w_k|^2+\tfrac16\langle w^4\rangle=\epsilon^4 . \tag{1}
$$
Both terms are nonnegative. Also $\langle w^2\rangle=d+\langle w^4\rangle/6$ by averaging the equation.

Pass to a subsequence fixing the number and labels of the active frequencies in the band and taking limits of their squared lengths. Let $S$ consist of the labels tending to $s_k=1$. All other active nonzero modes have $s_k-1$ bounded below by a fixed positive constant. Write $w=\epsilon Y+r$ using the orthogonal projection $\epsilon Y$ onto $S$. By (1) and finiteness of the list, with norms taken in period probability measure,
$$
\|r\|_2=O(\epsilon^2),\quad \|Y\|_\infty=O(1),\quad
\langle Y^2\rangle\to1,\quad \|r\|_4=O(\epsilon).
$$
In particular $\langle |r|^3\rangle=O(\epsilon^4)$ by Cauchy–Schwarz.

## Handling the possibly concentrated remainder

In real orthonormal sine and cosine coordinates $y_i$ for $Y$ let $l_i=s_k-1$ and put $D_i=l_i y_i^2/\epsilon^2$, $D=\sum_iD_i$. We have $0\le D\le1$. The polynomial $P(y)=\langle Y^3\rangle$ can be taken independent of the sequence index by fixing the zero-sum triple relations along a subsequence. Projection of $Lw=b$ gives
$$
\partial_iP=3l_i y_i/\epsilon+O(\epsilon) . \tag{2}
$$
Indeed $\|b-\epsilon^2 Y^2\|_1=O(\epsilon^3)$ by the preceding norm bounds. The identity for $\langle wLw\rangle$ gives
$$
\epsilon^4 D=-\langle w^4\rangle/6-\langle rb\rangle .
$$
Combining with $2\langle w^3\rangle=-\langle w^4\rangle$ yields
$$
\epsilon^3 P-3\epsilon^4D=2\langle r^3\rangle+\langle r^4\rangle+O(\epsilon^5). \tag{3}
$$
In detail, the left side equals $3\langle rb\rangle-3\epsilon^2\langle Y^2 r\rangle-3\epsilon\langle Y r^2\rangle-\langle r^3\rangle$. Expand $b$ in this expression. The cross terms $3\epsilon\langle Yr^2\rangle$ and $\langle r(w^3-r^3)\rangle$ are $O(\epsilon^5)$ by the norm bounds.

The cubic moment of $r$ may be of order $\epsilon^4$. To control its sign, project $r$ onto the frequencies of $Y^2$ together with zero, calling this projection $r_0$ and putting $z=r-r_0$. The number of such frequencies is bounded, so $\|r_0\|_\infty=O(\epsilon^2)$. The spectrum of $z$ consists entirely of modes with $s_k>1$. Since $\langle zY^2\rangle=0$,
$$
0\le\langle z Lz\rangle
=\langle z(b-\epsilon^2Y^2)\rangle
=\langle r^3\rangle+\tfrac13\langle r^4\rangle+O(\epsilon^5).
$$
Here replacing $z$ by $r$ costs at most $\|r_0\|_\infty\|b-\epsilon^2Y^2\|_1$, and expanding gives the last equality. Consequently (3) implies
$$
P\ge3\epsilon D-O(\epsilon^2),\qquad |P|=O(\epsilon).
$$

## Orders along an analytic arc

Take limits of $(y_i,D_i)$ and $p=P/\epsilon$ along a subsequence. Some $y_i$ has nonzero limit and for that index $D_i$ has positive limit by the quantitative single-mode estimate and $|w_k|\ge\epsilon|y_i|/\sqrt2$. Thus $p^*\ge3\sum_i D_i^*>0$, where stars denote limits.

Use the [semialgebraic curve selection lemma](https://arxiv.org/abs/2504.03348) exactly as in [Reciprocal spacing](ReciprocalSpacing.md). The finite system here is
$$
\epsilon>0,\quad l_i\ge0,\quad \epsilon^2D_i=l_i y_i^2,\quad
P(y)=\epsilon p,\quad
|\epsilon\partial_i P-3l_i y_i|\le K\epsilon^2 .
$$
It has the prescribed limit point with $\epsilon=0$, $l_i=0$ in its closure for fixed sufficiently large $K$ by (2). On an analytic arc through this point inside the system for positive parameter $t$, write $a>0$ for the order of $\epsilon$ and $b_i$ for the order of $y_i$, dropping identically zero coordinates. The leading term of $P=\epsilon p$ and the chain rule give
$$
a p^*/3=\lim_{t\downarrow0}\frac t{3\epsilon}\frac{dP}{dt}
=\sum_i b_iD_i^* .
$$
Indeed the error from each derivative bound is $O(t|y_i'|)$ and $ty_i'/y_i\to b_i$. For $D_i^*>0$ the equation $\epsilon^2D_i=l_i y_i^2$ implies $b_i<a$ since $l_i$ vanishes at zero. This contradicts $p^*\ge3\sum_iD_i^*$.

Thus a sequence of nonconstant profiles in this class with $d\to0$ must have a diverging number of active frequencies in every such band. The proof leaves open a growing number of small coefficients, finite contrast and nonstationary profiles.
